import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第十八条（节选）　禁止在商业经营活动中使用高音广播喇叭、大功率音响器材或者采用其他持续反复发出高噪声的方法招揽顾客或者进行广告宣传。
直接禁止行为
-/
def check_c131f019448e_18 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭、大功率音响器材或者采用其他持续反复发出高噪声的方法招揽顾客或者进行广告宣传"⟩
theorem rule_c131f019448e_18 (e : Evidence) :
    review check_c131f019448e_18 e = .conflict ↔ conflictFacts check_c131f019448e_18 e :=
  conflict_iff check_c131f019448e_18 e
example : tests check_c131f019448e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第十九条（节选）　不得违反规定使用大音量音响器材。
直接禁止行为
-/
def check_c131f019448e_19 : Rule := ⟨.direct, "", "", "违反规定使用大音量音响器材"⟩
theorem rule_c131f019448e_19 (e : Evidence) :
    review check_c131f019448e_19 e = .conflict ↔ conflictFacts check_c131f019448e_19 e :=
  conflict_iff check_c131f019448e_19 e
example : tests check_c131f019448e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
