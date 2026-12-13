import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第六条（节选）　举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。但依照《中华人民共和国集会游行示威法》有关规定不需申请的除外。
行政申请、例外和通知
-/
-- 只核常规申请分支。外部已确认免申请时退出该分支，不判为违法。
def applicationBranch_3bc7113b5e5a_6 (covered exempt filedWithAuthority permissionGranted : Bool) : Bool :=
  covered && !exempt && filedWithAuthority && permissionGranted
theorem rule_3bc7113b5e5a_6 : applicationBranch_3bc7113b5e5a_6 true false true true = true ∧ applicationBranch_3bc7113b5e5a_6 true true true true = false := by decide
example : applicationBranch_3bc7113b5e5a_6 true false true true = true := by decide
example : applicationBranch_3bc7113b5e5a_6 true true true true = false := by decide
example : applicationBranch_3bc7113b5e5a_6 true false false true = false := by decide
example : applicationBranch_3bc7113b5e5a_6 true false true false = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第九条（节选）　主管机关接到集会、游行、示威申请书后，应当在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人。不许可的，应当说明理由。
行政申请、例外和通知
-/
-- 按普通程序已决定的申请。时限由外部按所列日期核实，拒绝决定另需说明理由，未译逾期与送达例外。
def writtenReply_3bc7113b5e5a_9 (received timely written toOrganizer permitted explained : Bool) : Bool :=
  received && timely && written && toOrganizer && (permitted || explained)
theorem rule_3bc7113b5e5a_9 : writtenReply_3bc7113b5e5a_9 true true true true false true = true ∧ writtenReply_3bc7113b5e5a_9 true true true true false false = false := by decide
example : writtenReply_3bc7113b5e5a_9 true true true true false true = true := by decide
example : writtenReply_3bc7113b5e5a_9 true true true true false false = false := by decide
example : writtenReply_3bc7113b5e5a_9 true true false true true true = false := by decide
example : writtenReply_3bc7113b5e5a_9 true false true true true true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位同申请集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
行政申请、例外和通知
-/
-- 仅核启动协商通知的权限条件。协商不是必经程序，本项不计算推迟期限。
def mayConsult_3bc7113b5e5a_10 (specificIssue received competentAuthority : Bool) : Bool :=
  specificIssue && received && competentAuthority
theorem rule_3bc7113b5e5a_10 : mayConsult_3bc7113b5e5a_10 true true true = true ∧ mayConsult_3bc7113b5e5a_10 false true true = false := by decide
example : mayConsult_3bc7113b5e5a_10 true true true = true := by decide
example : mayConsult_3bc7113b5e5a_10 false true true = false := by decide
example : mayConsult_3bc7113b5e5a_10 true false true = false := by decide
example : mayConsult_3bc7113b5e5a_10 true true false = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十四条（节选）　集会、游行、示威的负责人在提出申请后接到主管机关通知前，可以撤回申请；
行政申请、例外和通知
-/
-- 只核负责人在本条规定时间段内撤回申请的权利。
def withdrawal_3bc7113b5e5a_14 (organizer submitted notified : Bool) : Bool :=
  organizer && submitted && !notified
theorem rule_3bc7113b5e5a_14 : withdrawal_3bc7113b5e5a_14 true true false = true ∧ withdrawal_3bc7113b5e5a_14 true true true = false := by decide
example : withdrawal_3bc7113b5e5a_14 true true false = true := by decide
example : withdrawal_3bc7113b5e5a_14 true true true = false := by decide
example : withdrawal_3bc7113b5e5a_14 true false false = false := by decide
example : withdrawal_3bc7113b5e5a_14 false true false = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十七条（节选）　外国人未经主管机关批准，不得参加中国公民在本自治区行政区域内举行的集会、游行、示威。
行政申请、例外和通知
-/
-- 只核参加所列活动的禁止条件，批准状态必须已核实。
def attendanceBan_3bc7113b5e5a_27 (foreignPerson heldByCitizens inRegion approved : Bool) : Bool :=
  foreignPerson && heldByCitizens && inRegion && !approved
theorem rule_3bc7113b5e5a_27 : attendanceBan_3bc7113b5e5a_27 true true true false = true ∧ attendanceBan_3bc7113b5e5a_27 true true true true = false := by decide
example : attendanceBan_3bc7113b5e5a_27 true true true false = true := by decide
example : attendanceBan_3bc7113b5e5a_27 true true true true = false := by decide
example : attendanceBan_3bc7113b5e5a_27 true true false false = false := by decide
example : attendanceBan_3bc7113b5e5a_27 false true true false = false := by decide

end LocalLaw.Supplement
