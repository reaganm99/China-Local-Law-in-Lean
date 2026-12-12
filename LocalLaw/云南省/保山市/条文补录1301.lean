import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十五条（节选）　集中式饮用水水源保护区一经划定，不得擅自调整或者撤销。
擅自行为限制
-/
def check_98ccfe2faed2_15 : Rule := ⟨.unilateral, "集中式饮用水水源保护区一经划定，", "擅自", "调整或者撤销"⟩
theorem rule_98ccfe2faed2_15 (e : Evidence) :
    review check_98ccfe2faed2_15 e = .conflict ↔ conflictFacts check_98ccfe2faed2_15 e :=
  conflict_iff check_98ccfe2faed2_15 e
example : tests check_98ccfe2faed2_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
