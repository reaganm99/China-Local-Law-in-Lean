import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第十九条（节选）　在重点保护名录山体范围内，经依法批准，可以进行交通、水利、林业、电力、消防、通信、气象、地震监测等公共设施以及旅游开发基础设施建设活动。
可选办理方式
-/
def check_5feb71f4ca71_19 : Rule := ⟨"在重点保护名录山体范围内，经依法批准，", some "经依法批准", none, .method, "进行", "交通、水利、林业、电力、消防、通信、气象、地震监测等公共设施以及旅游开发基础设施建设活动"⟩
theorem rule_5feb71f4ca71_19 (e : Evidence) (c : Claim) :
    review check_5feb71f4ca71_19 e c = .supported ↔ supported check_5feb71f4ca71_19 e c :=
  supported_iff check_5feb71f4ca71_19 e c
example : tests check_5feb71f4ca71_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
