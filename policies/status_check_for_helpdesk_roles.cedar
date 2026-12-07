// Both helpdesk roles may check a service's status.
permit(
  principal is AgentCore::IamEntity,
  action == AgentCore::Action::"HelpdeskTools___check_service_status",
  resource == AgentCore::Gateway::"arn:aws:bedrock-agentcore:eu-west-2:ACCOUNT_ID:gateway/helpdesk-gw-tmoqozlqva"
)
when {
  principal == AgentCore::IamEntity::"arn:aws:sts::ACCOUNT_ID:assumed-role/HelpdeskAgentRole" ||
  principal == AgentCore::IamEntity::"arn:aws:sts::ACCOUNT_ID:assumed-role/HelpdeskApproverRole"
};
