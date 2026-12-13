import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第三十二条（节选）　自治州、县（市）人民政府及有关部门可以组建公共文明引导员队伍，
可选组织及规划
-/
def check_14bbec03dc81_32 : Rule := ⟨"自治州、县（市）人民政府及有关部门", none, none, .organization, "组建", "公共文明引导员队伍"⟩
theorem rule_14bbec03dc81_32 (e : Evidence) (c : Claim) :
    review check_14bbec03dc81_32 e c = .supported ↔ supported check_14bbec03dc81_32 e c :=
  supported_iff check_14bbec03dc81_32 e c
example : tests check_14bbec03dc81_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十六条（节选）　高火险区内，自治州、县（市）人民政府可以根据需要发布禁火令，
可选办理方式
-/
def check_16a9b8ecc40f_16 : Rule := ⟨"高火险区内，自治州、县（市）人民政府", none, some "根据需要", .method, "发布", "禁火令"⟩
theorem rule_16a9b8ecc40f_16 (e : Evidence) (c : Claim) :
    review check_16a9b8ecc40f_16 e c = .supported ↔ supported check_16a9b8ecc40f_16 e c :=
  supported_iff check_16a9b8ecc40f_16 e c
example : tests check_16a9b8ecc40f_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
