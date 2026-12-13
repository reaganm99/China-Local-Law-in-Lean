import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十五条（节选）　有条件的地方在农村公路设计时可以结合旅游等需求设置小型服务区、停车区、休息区、新能源充电桩、观景台等设施。
可选组织及规划
-/
def check_2cee74f49287_15 : Rule := ⟨"有条件的地方在农村公路设计时", none, some "结合旅游等需求", .organization, "设置", "小型服务区、停车区、休息区、新能源充电桩、观景台等设施"⟩
theorem rule_2cee74f49287_15 (e : Evidence) (c : Claim) :
    review check_2cee74f49287_15 e c = .supported ↔ supported check_2cee74f49287_15 e c :=
  supported_iff check_2cee74f49287_15 e c
example : tests check_2cee74f49287_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
