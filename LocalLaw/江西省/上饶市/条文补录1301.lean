import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十五条（节选）　禁止在噪声敏感建筑物集中区域从事经营性的产生噪声污染的切割作业。
直接禁止行为
-/
def check_8a2ee72a6d2a_15 : Rule := ⟨.direct, "", "", "在噪声敏感建筑物集中区域从事经营性的产生噪声污染的切割作业"⟩
theorem rule_8a2ee72a6d2a_15 (e : Evidence) :
    review check_8a2ee72a6d2a_15 e = .conflict ↔ conflictFacts check_8a2ee72a6d2a_15 e :=
  conflict_iff check_8a2ee72a6d2a_15 e
example : tests check_8a2ee72a6d2a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三十四条（节选）　禁止将批准建成或者投入使用的停车场挪作他用。
直接禁止行为
-/
def check_b173d151d448_34 : Rule := ⟨.direct, "", "", "将批准建成或者投入使用的停车场挪作他用"⟩
theorem rule_b173d151d448_34 (e : Evidence) :
    review check_b173d151d448_34 e = .conflict ↔ conflictFacts check_b173d151d448_34 e :=
  conflict_iff check_b173d151d448_34 e
example : tests check_b173d151d448_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第五十三条（节选）　禁止在城市道路、公共场所搭设灵棚、停放遗体、摆设花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品以及沿街游丧。
直接禁止行为
-/
def check_b173d151d448_53 : Rule := ⟨.direct, "", "", "在城市道路、公共场所搭设灵棚、停放遗体、摆设花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品以及沿街游丧"⟩
theorem rule_b173d151d448_53 (e : Evidence) :
    review check_b173d151d448_53 e = .conflict ↔ conflictFacts check_b173d151d448_53 e :=
  conflict_iff check_b173d151d448_53 e
example : tests check_b173d151d448_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第六条（节选）　新设砂石土类采矿权不得以自然山脊为界设置。
直接禁止行为
-/
def check_b3860ac16f17_6 : Rule := ⟨.direct, "新设砂石土类采矿权", "", "以自然山脊为界设置"⟩
theorem rule_b3860ac16f17_6 (e : Evidence) :
    review check_b3860ac16f17_6 e = .conflict ↔ conflictFacts check_b3860ac16f17_6 e :=
  conflict_iff check_b3860ac16f17_6 e
example : tests check_b3860ac16f17_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
