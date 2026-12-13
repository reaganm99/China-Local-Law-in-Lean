import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十八条（节选）　禁止在农业耕种、收获季节和大风天气焚烧秸秆、麦茬。
直接禁止行为
-/
def check_a2e0db76f97d_38 : Rule := ⟨.direct, "", "", "在农业耕种、收获季节和大风天气焚烧秸秆、麦茬"⟩
theorem rule_a2e0db76f97d_38 (e : Evidence) :
    review check_a2e0db76f97d_38 e = .conflict ↔ conflictFacts check_a2e0db76f97d_38 e :=
  conflict_iff check_a2e0db76f97d_38 e
example : tests check_a2e0db76f97d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十八条（节选）　禁止非法采集、出售、收购麻黄草。
直接禁止行为
-/
def check_2931ddd6b3a4_18 : Rule := ⟨.direct, "", "", "非法采集、出售、收购麻黄草"⟩
theorem rule_2931ddd6b3a4_18 (e : Evidence) :
    review check_2931ddd6b3a4_18 e = .conflict ↔ conflictFacts check_2931ddd6b3a4_18 e :=
  conflict_iff check_2931ddd6b3a4_18 e
example : tests check_2931ddd6b3a4_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
