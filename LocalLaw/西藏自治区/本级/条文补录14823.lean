import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十三条（节选）　禁止擅自移动或者损坏森林保护标志和保护设施。
擅自行为限制
-/
def check_e48b5233847f_23 : Rule := ⟨.unilateral, "", "擅自", "移动或者损坏森林保护标志和保护设施"⟩
theorem rule_e48b5233847f_23 (e : Evidence) :
    review check_e48b5233847f_23 e = .conflict ↔ conflictFacts check_e48b5233847f_23 e :=
  conflict_iff check_e48b5233847f_23 e
example : tests check_e48b5233847f_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第十九条（节选）　禁止非法引水、截水和侵占、破坏、污染水源。
直接禁止行为
-/
def check_cc96109000b4_19 : Rule := ⟨.direct, "", "", "非法引水、截水和侵占、破坏、污染水源"⟩
theorem rule_cc96109000b4_19 (e : Evidence) :
    review check_cc96109000b4_19 e = .conflict ↔ conflictFacts check_cc96109000b4_19 e :=
  conflict_iff check_cc96109000b4_19 e
example : tests check_cc96109000b4_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
