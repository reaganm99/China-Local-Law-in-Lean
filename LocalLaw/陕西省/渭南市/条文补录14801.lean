import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第二十一条（节选）　潼关肉夹馍生产经营主体，可以要求参加潼关肉夹馍协会，
可选申请及提议
-/
def check_8836b28851b8_21 : Rule := ⟨"潼关肉夹馍生产经营主体，", none, none, .request, "要求", "参加潼关肉夹馍协会"⟩
theorem rule_8836b28851b8_21 (e : Evidence) (c : Claim) :
    review check_8836b28851b8_21 e c = .supported ↔ supported check_8836b28851b8_21 e c :=
  supported_iff check_8836b28851b8_21 e c
example : tests check_8836b28851b8_21 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
