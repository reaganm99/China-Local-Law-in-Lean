import Std

/- 地方条文的局部翻译。只核对本条明列条件，不对个人作法律或医学判断。
   确认权利状态、不能行使权利及主管机关决定均取自外部查证。未明不等同否定，不能只看诊断名称或仅凭羁押作结论。
   涉及村民年龄时以原条所定截止日的实足周岁为准。二元组第一项为选举权，第二项为被选举权。
   羁押期间的分支以原条限定的案件、对象及程序阶段均满足为前提，不推及其他羁押情形。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十九条（节选）　经人民检察院或者人民法院决定，在被羁押期间停止行使选举权利
停止行使选举权利的决定来源和时间
-/
def suspension_da67b11b6fa3_19 (coveredCase duringCustody procuratorDecision courtDecision : Bool) : Bool :=
  coveredCase && duringCustody && (procuratorDecision || courtDecision)
theorem rule_da67b11b6fa3_19 (a p c : Bool) : suspension_da67b11b6fa3_19 a false p c = false := by simp [suspension_da67b11b6fa3_19]
example : suspension_da67b11b6fa3_19 true true true false = true := by decide
example : suspension_da67b11b6fa3_19 true true false true = true := by decide
example : suspension_da67b11b6fa3_19 true true false false = false := by decide
example : suspension_da67b11b6fa3_19 false true true true = false := by decide

end LocalLaw.Supplement
