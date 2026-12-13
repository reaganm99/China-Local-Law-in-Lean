import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第五十三条（节选）　经相关领域专家论证、项目主管部门同意，可以给予项目结题且不影响其再次申请。
可选办理方式
-/
def check_b5e8166d7f08_53 : Rule := ⟨"经相关领域专家论证、项目主管部门同意，", some "经相关领域专家论证、项目主管部门同意", none, .method, "给予", "项目结题且不影响其再次申请"⟩
theorem rule_b5e8166d7f08_53 (e : Evidence) (c : Claim) :
    review check_b5e8166d7f08_53 e c = .supported ↔ supported check_b5e8166d7f08_53 e c :=
  supported_iff check_b5e8166d7f08_53 e c
example : tests check_b5e8166d7f08_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
