import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第二十五条（节选）　在城市公共绿地内未经批准不得有行驶或者停放车辆、露营、踩踏、采摘花果枝叶、设置商业经营服务摊点等行为。
须事先取得批准
-/
def check_977cd93c1be2_25 : Rule := ⟨.prior .approval, "在城市公共绿地内未经批准", "未经批准", "有行驶或者停放车辆、露营、踩踏、采摘花果枝叶、设置商业经营服务摊点等行为"⟩
theorem rule_977cd93c1be2_25 (e : Evidence) :
    review check_977cd93c1be2_25 e = .conflict ↔ conflictFacts check_977cd93c1be2_25 e :=
  conflict_iff check_977cd93c1be2_25 e
example : tests check_977cd93c1be2_25 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
