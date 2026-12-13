import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十七条（节选）　台湾同胞投资企业较多的市，可以成立台湾同胞投资企业协会，
可选组织及规划
-/
def check_8c060a090c18_17 : Rule := ⟨"台湾同胞投资企业较多的市，", none, none, .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_8c060a090c18_17 (e : Evidence) (c : Claim) :
    review check_8c060a090c18_17 e c = .supported ↔ supported check_8c060a090c18_17 e c :=
  supported_iff check_8c060a090c18_17 e c
example : tests check_8c060a090c18_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
