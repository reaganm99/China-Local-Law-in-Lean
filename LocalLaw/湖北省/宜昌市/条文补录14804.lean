import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第十七条（节选）　禁止转借、冒用、伪造、变造、买卖养犬登记证、犬牌。
直接禁止行为
-/
def check_6274aa828133_17 : Rule := ⟨.direct, "", "", "转借、冒用、伪造、变造、买卖养犬登记证、犬牌"⟩
theorem rule_6274aa828133_17 (e : Evidence) :
    review check_6274aa828133_17 e = .conflict ↔ conflictFacts check_6274aa828133_17 e :=
  conflict_iff check_6274aa828133_17 e
example : tests check_6274aa828133_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
