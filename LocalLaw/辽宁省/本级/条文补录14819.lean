import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十四条（节选）　已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
直接禁止行为
-/
def check_444f7ceef8f3_14 : Rule := ⟨.direct, "已在户籍所在村或者居住村登记参加选举的村民，", "", "再参加其他地方村民委员会的选举"⟩
theorem rule_444f7ceef8f3_14 (e : Evidence) :
    review check_444f7ceef8f3_14 e = .conflict ↔ conflictFacts check_444f7ceef8f3_14 e :=
  conflict_iff check_444f7ceef8f3_14 e
example : tests check_444f7ceef8f3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
