output "vpc_cni_addon_version" {
  description = "VPC CNI addon version deployed"
  value       = aws_eks_addon.vpc_cni.addon_version
}

output "alb_controller_status" {
  description = "ALB controller Helm release status"
  value       = helm_release.alb_controller.status
}
