import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十七条（节选）　一级管控区实行最严格的管控措施，禁止经营性项目的开发建设活动。
直接禁止行为
-/
def check_10e42e71b973_17 : Rule := ⟨.direct, "一级管控区实行最严格的管控措施，", "", "经营性项目的开发建设活动"⟩
theorem rule_10e42e71b973_17 (e : Evidence) :
    review check_10e42e71b973_17 e = .conflict ↔ conflictFacts check_10e42e71b973_17 e :=
  conflict_iff check_10e42e71b973_17 e
example : tests check_10e42e71b973_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
