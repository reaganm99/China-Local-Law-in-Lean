import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十九条（节选）　根据国家授权，符合规定的国际集装箱班轮公司可以利用其全资或者控股拥有的非五星旗国际航行船舶，
可选办理方式
-/
def check_61edc11408c6_19 : Rule := ⟨"根据国家授权，符合规定的国际集装箱班轮公司", none, none, .method, "利用", "其全资或者控股拥有的非五星旗国际航行船舶"⟩
theorem rule_61edc11408c6_19 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_19 e c = .supported ↔ supported check_61edc11408c6_19 e c :=
  supported_iff check_61edc11408c6_19 e c
example : tests check_61edc11408c6_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
