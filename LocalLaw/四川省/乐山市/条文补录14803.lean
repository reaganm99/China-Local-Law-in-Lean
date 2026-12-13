import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第二十一条（节选）　禁止擅自挖掘、拆除、改动、侵占、损毁海绵城市设施及其配套监测设备。
擅自行为限制
-/
def check_0388459e1c40_21 : Rule := ⟨.unilateral, "", "擅自", "挖掘、拆除、改动、侵占、损毁海绵城市设施及其配套监测设备"⟩
theorem rule_0388459e1c40_21 (e : Evidence) :
    review check_0388459e1c40_21 e = .conflict ↔ conflictFacts check_0388459e1c40_21 e :=
  conflict_iff check_0388459e1c40_21 e
example : tests check_0388459e1c40_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
