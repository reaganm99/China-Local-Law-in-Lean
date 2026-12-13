import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二条（节选）　凡在本自治区行政区域内的公共道路和露天公共场所举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
适用地域与法定责任主体
-/
-- 只核本款所列地点和活动是否同时落入两项遵守要求。
def publicVenue_3bc7113b5e5a_2 (inRegion coveredActivity publicRoad publicOpenSpace : Bool) : Bool :=
  inRegion && coveredActivity && (publicRoad || publicOpenSpace)
theorem rule_3bc7113b5e5a_2 : publicVenue_3bc7113b5e5a_2 true true true false = true ∧ publicVenue_3bc7113b5e5a_2 true true false false = false := by decide
example : publicVenue_3bc7113b5e5a_2 true true true false = true := by decide
example : publicVenue_3bc7113b5e5a_2 true true false false = false := by decide
example : publicVenue_3bc7113b5e5a_2 false true true true = false := by decide
example : publicVenue_3bc7113b5e5a_2 true false true true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第三条（节选）　公民行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
适用地域与法定责任主体
-/
-- 所核的是政府依法保障义务的主体及公民行使权利这一前提。
def protectedExercise_3bc7113b5e5a_3 (citizen exercisingRight localGovernment : Bool) : Bool :=
  citizen && exercisingRight && localGovernment
theorem rule_3bc7113b5e5a_3 : protectedExercise_3bc7113b5e5a_3 true true true = true ∧ protectedExercise_3bc7113b5e5a_3 true true false = false := by decide
example : protectedExercise_3bc7113b5e5a_3 true true true = true := by decide
example : protectedExercise_3bc7113b5e5a_3 true true false = false := by decide
example : protectedExercise_3bc7113b5e5a_3 false true true = false := by decide
example : protectedExercise_3bc7113b5e5a_3 true false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，
适用地域与法定责任主体
-/
-- 限于本款的公民行使权利情形。只核前两项遵守要求。
def dualCompliance_3bc7113b5e5a_4 (constitutional statutory : Bool) : Bool :=
  constitutional && statutory
theorem rule_3bc7113b5e5a_4 : dualCompliance_3bc7113b5e5a_4 true true = true ∧ dualCompliance_3bc7113b5e5a_4 true false = false := by decide
example : dualCompliance_3bc7113b5e5a_4 true true = true := by decide
example : dualCompliance_3bc7113b5e5a_4 true false = false := by decide
example : dualCompliance_3bc7113b5e5a_4 false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十五条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维护交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
适用地域与法定责任主体
-/
-- 在活动依法举行、主体已经确定的前提下，只核法定职责同时覆盖两类秩序。
def dualOrder_3bc7113b5e5a_15 (trafficOrder socialOrder : Bool) : Bool :=
  trafficOrder && socialOrder
theorem rule_3bc7113b5e5a_15 : dualOrder_3bc7113b5e5a_15 true true = true ∧ dualOrder_3bc7113b5e5a_15 true false = false := by decide
example : dualOrder_3bc7113b5e5a_15 true true = true := by decide
example : dualOrder_3bc7113b5e5a_15 true false = false := by decide
example : dualOrder_3bc7113b5e5a_15 false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十九条（节选）　集会、游行、示威的负责人必须负责维持集会、游行、示威的秩序，保证集会、游行、示威按照主管机关许可的事项进行。
适用地域与法定责任主体
-/
-- 已核实主体为负责人且存在许可，分别核对秩序责任和许可范围。
def organizerDuties_3bc7113b5e5a_19 (maintainsOrder withinPermit : Bool) : Bool :=
  maintainsOrder && withinPermit
theorem rule_3bc7113b5e5a_19 : organizerDuties_3bc7113b5e5a_19 true true = true ∧ organizerDuties_3bc7113b5e5a_19 true false = false := by decide
example : organizerDuties_3bc7113b5e5a_19 true true = true := by decide
example : organizerDuties_3bc7113b5e5a_19 true false = false := by decide
example : organizerDuties_3bc7113b5e5a_19 false true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十五条（节选）　举行集会、游行、示威违反《中华人民共和国集会游行示威法》和本办法的，依法追究集会、游行、示威负责人和直接责任人的法律责任。
适用地域与法定责任主体
-/
-- 仅核已认定违反所引规定后列举的两类对象，具体责任另核。
def accountableRole_3bc7113b5e5a_25 (breachEstablished leader directlyResponsible : Bool) : Bool :=
  breachEstablished && (leader || directlyResponsible)
theorem rule_3bc7113b5e5a_25 : accountableRole_3bc7113b5e5a_25 true false true = true ∧ accountableRole_3bc7113b5e5a_25 true false false = false := by decide
example : accountableRole_3bc7113b5e5a_25 true false true = true := by decide
example : accountableRole_3bc7113b5e5a_25 true false false = false := by decide
example : accountableRole_3bc7113b5e5a_25 false true true = false := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十八条（节选）　本办法具体应用中的问题，由自治区人民政府负责解释。
适用地域与法定责任主体
-/
-- 解释事项限定为本办法的具体应用，核对解释机关身份。
def interpretation_3bc7113b5e5a_28 (specificApplication regionalGovernment : Bool) : Bool :=
  specificApplication && regionalGovernment
theorem rule_3bc7113b5e5a_28 : interpretation_3bc7113b5e5a_28 true true = true ∧ interpretation_3bc7113b5e5a_28 true false = false := by decide
example : interpretation_3bc7113b5e5a_28 true true = true := by decide
example : interpretation_3bc7113b5e5a_28 true false = false := by decide
example : interpretation_3bc7113b5e5a_28 false true = false := by decide

end LocalLaw.Supplement
