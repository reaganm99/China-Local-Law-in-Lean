import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第二十二条（节选）　法律、法规对文物保护事项已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_cc4364dfccc8_22 : Rule :=
  ⟨"", "法律、法规对文物保护事项已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_cc4364dfccc8_22 (e : Evidence) :
    review check_cc4364dfccc8_22 e = branch check_cc4364dfccc8_22 ↔ matched check_cc4364dfccc8_22 e :=
  branch_iff check_cc4364dfccc8_22 e
example : tests check_cc4364dfccc8_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第二条（节选）　法律、法规对农产品保护、种质资源保护、中医药保护等已有规定的，依照其规定。
另有规定援引核对
-/
def check_4ea9200a929a_2 : Rule :=
  ⟨"", "法律、法规对农产品保护、种质资源保护、中医药保护等已有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_4ea9200a929a_2 (e : Evidence) :
    review check_4ea9200a929a_2 e = branch check_4ea9200a929a_2 ↔ matched check_4ea9200a929a_2 e :=
  branch_iff check_4ea9200a929a_2 e
example : tests check_4ea9200a929a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_4ea9200a929a_23 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_4ea9200a929a_23 (e : Evidence) :
    review check_4ea9200a929a_23 e = branch check_4ea9200a929a_23 ↔ matched check_4ea9200a929a_23 e :=
  branch_iff check_4ea9200a929a_23 e
example : tests check_4ea9200a929a_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a5538cdc7801_49 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_a5538cdc7801_49 (e : Evidence) :
    review check_a5538cdc7801_49 e = branch check_a5538cdc7801_49 ↔ matched check_a5538cdc7801_49 e :=
  branch_iff check_a5538cdc7801_49 e
example : tests check_a5538cdc7801_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_d193f1f3c781_27 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_d193f1f3c781_27 (e : Evidence) :
    review check_d193f1f3c781_27 e = branch check_d193f1f3c781_27 ↔ matched check_d193f1f3c781_27 e :=
  branch_iff check_d193f1f3c781_27 e
example : tests check_d193f1f3c781_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
