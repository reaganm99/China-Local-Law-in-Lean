import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二十七条（节选）　禁止违法占用、损害自然岸线。
直接禁止行为
-/
def check_aa6d0d64f364_27 : Rule := ⟨.direct, "", "", "违法占用、损害自然岸线"⟩
theorem rule_aa6d0d64f364_27 (e : Evidence) :
    review check_aa6d0d64f364_27 e = .conflict ↔ conflictFacts check_aa6d0d64f364_27 e :=
  conflict_iff check_aa6d0d64f364_27 e
example : tests check_aa6d0d64f364_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第三条（节选）　禁止任何单位和个人以任何手段侵占或者破坏温泉资源。
直接禁止行为
-/
def check_5aebaae81f5b_3 : Rule := ⟨.direct, "", "", "任何单位和个人以任何手段侵占或者破坏温泉资源"⟩
theorem rule_5aebaae81f5b_3 (e : Evidence) :
    review check_5aebaae81f5b_3 e = .conflict ↔ conflictFacts check_5aebaae81f5b_3 e :=
  conflict_iff check_5aebaae81f5b_3 e
example : tests check_5aebaae81f5b_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
