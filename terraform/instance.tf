resource "oci_core_instance" "reverse_proxy" {
  availability_domain = data.oci_identity_availability_domain.ad.name
  compartment_id      = var.compartment_ocid
  display_name        = "reverse-proxy"
  shape               = "VM.Standard.E2.1.Micro"

  source_details {
    source_type = "image"
    // ubuntu 24.04
    source_id   = "ocid1.image.oc1.eu-frankfurt-1.aaaaaaaa4ypfpfiyiipc4ruhign4dn7da6vsxr5ippirynajclxnsqvmxqxq"
  }

  create_vnic_details {
    assign_public_ip = true
    display_name     = "primaryVnic"
    subnet_id        = oci_core_subnet.reverse_proxy.id
    hostname_label   = "reverse-proxy"
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_keys
  }
}

output "public_ip" {
  value = oci_core_instance.reverse_proxy.public_ip
}
