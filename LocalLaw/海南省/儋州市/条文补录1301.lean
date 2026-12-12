import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第二十六条（节选）　推动日常监督检查合并进行，严禁多头执法、越权执法、过度执法。
直接禁止行为
-/
def check_ad6a04e1e67a_26 : Rule := ⟨.direct, "推动日常监督检查合并进行，", "", "多头执法、越权执法、过度执法"⟩
theorem rule_ad6a04e1e67a_26 (e : Evidence) :
    review check_ad6a04e1e67a_26 e = .conflict ↔ conflictFacts check_ad6a04e1e67a_26 e :=
  conflict_iff check_ad6a04e1e67a_26 e
example : tests check_ad6a04e1e67a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十九条（节选）　矿山生态修复不得对矿区以及周边生态环境造成新的破坏。
直接禁止行为
-/
def check_8287cffa24ff_19 : Rule := ⟨.direct, "矿山生态修复", "", "对矿区以及周边生态环境造成新的破坏"⟩
theorem rule_8287cffa24ff_19 (e : Evidence) :
    review check_8287cffa24ff_19 e = .conflict ↔ conflictFacts check_8287cffa24ff_19 e :=
  conflict_iff check_8287cffa24ff_19 e
example : tests check_8287cffa24ff_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
