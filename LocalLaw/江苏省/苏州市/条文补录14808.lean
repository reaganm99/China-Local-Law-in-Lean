import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十八条（节选）　禁止机动车辆在公路路肩上行驶。
直接禁止行为
-/
def check_730129860432_28 : Rule := ⟨.direct, "", "", "机动车辆在公路路肩上行驶"⟩
theorem rule_730129860432_28 (e : Evidence) :
    review check_730129860432_28 e = .conflict ↔ conflictFacts check_730129860432_28 e :=
  conflict_iff check_730129860432_28 e
example : tests check_730129860432_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十八条（节选）　禁止在本市行政区域内销售、燃放孔明灯等产生明火且不可控制的空中飘移物。
直接禁止行为
-/
def check_cc9c866624d6_28 : Rule := ⟨.direct, "", "", "在本市行政区域内销售、燃放孔明灯等产生明火且不可控制的空中飘移物"⟩
theorem rule_cc9c866624d6_28 (e : Evidence) :
    review check_cc9c866624d6_28 e = .conflict ↔ conflictFacts check_cc9c866624d6_28 e :=
  conflict_iff check_cc9c866624d6_28 e
example : tests check_cc9c866624d6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
