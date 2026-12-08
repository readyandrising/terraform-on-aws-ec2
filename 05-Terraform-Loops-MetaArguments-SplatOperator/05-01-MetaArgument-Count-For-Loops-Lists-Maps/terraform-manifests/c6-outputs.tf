# Out for For Loop with Lists
output "for_output_list" {
  description = "for loop with list"
  value = [for instance in aws_instance.myec2vm : instance.public_dns]
}

# Out for For Loop with Maps
output "for_out_map1" {
  description = "for loop with map"
  value = {for instance in aws_instance.myec2vm : instance.id => instance.public_dns}
  
}

#Out for Output Advance
output "for_out_map2" {
  description = "for loop with map - Advanced"
  value = {for c, instance in aws_instance.myec2vm: c => instance.public_dns}
  
}

# Out Legacy Splat Operator
output "legacy_splat_instance_public_dns" {
  description = "Legacy Splat Operator"
  value = aws_instance.myec2vm.*.public_dns
  
}

#Later Generalalized Splat Operator
output "latest_splat_operator" {
  description = "Latest Splat Operator"
  value = aws_instance.myec2vm[*].public_dns 
  
}