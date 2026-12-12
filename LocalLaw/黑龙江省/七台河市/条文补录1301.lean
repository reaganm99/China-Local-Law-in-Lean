import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文节选
第五条（节选）　禁止任何单位和个人转让、买卖医疗废物；
直接禁止行为
-/
def check_a2e226b1d298_5 : Rule := ⟨.direct, "", "", "任何单位和个人转让、买卖医疗废物"⟩
theorem rule_a2e226b1d298_5 (e : Evidence) :
    review check_a2e226b1d298_5 e = .conflict ↔ conflictFacts check_a2e226b1d298_5 e :=
  conflict_iff check_a2e226b1d298_5 e
example : tests check_a2e226b1d298_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第二十二条（节选）　公园管理用房不得用于商业经营。
直接禁止行为
-/
def check_8541475737e4_22 : Rule := ⟨.direct, "公园管理用房", "", "用于商业经营"⟩
theorem rule_8541475737e4_22 (e : Evidence) :
    review check_8541475737e4_22 e = .conflict ↔ conflictFacts check_8541475737e4_22 e :=
  conflict_iff check_8541475737e4_22 e
example : tests check_8541475737e4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十七条（节选）　附属绿化工程完成时间不得晚于主体工程竣工后的下一个绿化季节。
直接禁止行为
-/
def check_3394170469fc_17 : Rule := ⟨.direct, "附属绿化工程完成时间", "", "晚于主体工程竣工后的下一个绿化季节"⟩
theorem rule_3394170469fc_17 (e : Evidence) :
    review check_3394170469fc_17 e = .conflict ↔ conflictFacts check_3394170469fc_17 e :=
  conflict_iff check_3394170469fc_17 e
example : tests check_3394170469fc_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第十条（节选）　本市行政区域内禁止制造、销售违反法律法规或者违背公序良俗的祭祀用品。
直接禁止行为
-/
def check_5e45bb5eadd5_10 : Rule := ⟨.direct, "本市行政区域内", "", "制造、销售违反法律法规或者违背公序良俗的祭祀用品"⟩
theorem rule_5e45bb5eadd5_10 (e : Evidence) :
    review check_5e45bb5eadd5_10 e = .conflict ↔ conflictFacts check_5e45bb5eadd5_10 e :=
  conflict_iff check_5e45bb5eadd5_10 e
example : tests check_5e45bb5eadd5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第十七条（节选）　禁止任何单位和个人露天筛分、焙烧煤矸石。
直接禁止行为
-/
def check_2a112754cd8e_17 : Rule := ⟨.direct, "", "", "任何单位和个人露天筛分、焙烧煤矸石"⟩
theorem rule_2a112754cd8e_17 (e : Evidence) :
    review check_2a112754cd8e_17 e = .conflict ↔ conflictFacts check_2a112754cd8e_17 e :=
  conflict_iff check_2a112754cd8e_17 e
example : tests check_2a112754cd8e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
