import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十条（节选）　任何单位和个人不得擅自拆除、迁移或者损坏信息基础设施；
擅自行为限制
-/
def check_bc6261e59dc5_20 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "拆除、迁移或者损坏信息基础设施"⟩
theorem rule_bc6261e59dc5_20 (e : Evidence) :
    review check_bc6261e59dc5_20 e = .conflict ↔ conflictFacts check_bc6261e59dc5_20 e :=
  conflict_iff check_bc6261e59dc5_20 e
example : tests check_bc6261e59dc5_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
