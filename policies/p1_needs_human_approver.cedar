// Only the human approver (on-call lead) may open a P1 ticket.
permit(
  principal == AgentCore::IamEntity::"arn:aws:sts::ACCOUNT_ID:assumed-role/HelpdeskApproverRole",
  action == AgentCore::Action::"HelpdeskTools___create_ticket",
  resource == AgentCore::Gateway::"arn:aws:bedrock-agentcore:eu-west-2:ACCOUNT_ID:gateway/helpdesk-gw-tmoqozlqva"
)
when {
  context.input.priority == "P1"
};
