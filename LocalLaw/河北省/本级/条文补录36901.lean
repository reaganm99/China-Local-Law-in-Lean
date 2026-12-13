import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第十九条（节选）　技术合同认定登记机构及其工作人员对涉及国家秘密及约定了保密义务的技术合同，承担保密义务。
技术合同认定登记的保密义务主体
-/
-- 仅判定负有保密义务的主体范围。该技术合同是否满足原文保密条件整体作为前提。
def contractActors_e3ca36c8df5f_19 (registrationBody staffMember coveredContract : Bool) : Bool :=
  (registrationBody || staffMember) && coveredContract
theorem rule_e3ca36c8df5f_19 : contractActors_e3ca36c8df5f_19 true false true = true ∧ contractActors_e3ca36c8df5f_19 false false true = false := by decide
example : contractActors_e3ca36c8df5f_19 true false true = true := by decide
example : contractActors_e3ca36c8df5f_19 false false true = false := by decide
example : contractActors_e3ca36c8df5f_19 false true false = false := by decide
example : contractActors_e3ca36c8df5f_19 true false false = false := by decide

end LocalLaw.Supplement
