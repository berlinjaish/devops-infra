output "jenkins_url" { value = "http://${aws_eip.jenkins.public_ip}:8080" }
output "jenkins_ip" { value = aws_eip.jenkins.public_ip }
output "ecr_repository" { value = aws_ecr_repository.app.repository_url }
output "cluster_name" { value = module.eks.cluster_name }
output "kubeconfig_command" {
  value = "aws eks update-kubeconfig --region ${var.region} --name ${module.eks.cluster_name}"
}
