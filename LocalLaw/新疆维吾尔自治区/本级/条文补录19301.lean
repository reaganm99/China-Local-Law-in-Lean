import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十八条（节选）　情节严重的，处以1000元以上30000元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_06d78f834f30_18 : Rule :=
  ⟨"情节严重的", "处以1000元以上30000元以下罚款", .impose⟩
theorem rule_06d78f834f30_18 (e : Evidence) :
    inspectCase check_06d78f834f30_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06d78f834f30_18.situation = .yes ∧ e.responseScope check_06d78f834f30_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06d78f834f30_18.branch e = .yes ∧
    e.record check_06d78f834f30_18.branch check_06d78f834f30_18.response = .yes :=
  documented_iff check_06d78f834f30_18 e
example : tests check_06d78f834f30_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十四条（节选）　对违反本条例其他规定，应当受到行政处罚的行为，由有关行政管理部门分别依照有关法律、法规规定予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_d1a373923578_44 : Rule :=
  ⟨"对违反本条例其他规定", "应当受到行政处罚的行为，由有关行政管理部门分别依照有关法律、法规规定予以处罚", .impose⟩
theorem rule_d1a373923578_44 (e : Evidence) :
    inspectCase check_d1a373923578_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d1a373923578_44.situation = .yes ∧ e.responseScope check_d1a373923578_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d1a373923578_44.branch e = .yes ∧
    e.record check_d1a373923578_44.branch check_d1a373923578_44.response = .yes :=
  documented_iff check_d1a373923578_44 e
example : tests check_d1a373923578_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十七条（节选）　情节严重的，处一万元以上五万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_63e1be03f22c_37 : Rule :=
  ⟨"情节严重的", "处一万元以上五万元以下罚款", .impose⟩
theorem rule_63e1be03f22c_37 (e : Evidence) :
    inspectCase check_63e1be03f22c_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63e1be03f22c_37.situation = .yes ∧ e.responseScope check_63e1be03f22c_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63e1be03f22c_37.branch e = .yes ∧
    e.record check_63e1be03f22c_37.branch check_63e1be03f22c_37.response = .yes :=
  documented_iff check_63e1be03f22c_37 e
example : tests check_63e1be03f22c_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十四条（节选）　公安机关交通管理部门及其交通警察对道路交通安全违法行为，应当及时纠正并依法予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bed1f4886268_64 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察对道路交通安全违法行为", "应当及时纠正并依法予以处罚", .impose⟩
theorem rule_bed1f4886268_64 (e : Evidence) :
    inspectCase check_bed1f4886268_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed1f4886268_64.situation = .yes ∧ e.responseScope check_bed1f4886268_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed1f4886268_64.branch e = .yes ∧
    e.record check_bed1f4886268_64.branch check_bed1f4886268_64.response = .yes :=
  documented_iff check_bed1f4886268_64 e
example : tests check_bed1f4886268_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十二条（节选）　有下列行为之一的，县级以上河道主管机关可以按照《中华人民共和国河道管理条例》第四十四条、第四十五条的规定，除责令其纠正违法行为、赔偿损失、采取补救措施外，可以视违法损害情节分别给予警告、1万元以下罚款、没收违法所得的处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_4345d7e6c99b_32 : Rule :=
  ⟨"有下列行为之一的", "县级以上河道主管机关可以按照《中华人民共和国河道管理条例》第四十四条、第四十五条的规定，除责令其纠正违法行为、赔偿损失、采取补救措施外，可以视违法损害情节分别给予警告、1万元以下罚款、没收违法所得的处罚", .impose⟩
theorem rule_4345d7e6c99b_32 (e : Evidence) :
    inspectCase check_4345d7e6c99b_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4345d7e6c99b_32.situation = .yes ∧ e.responseScope check_4345d7e6c99b_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4345d7e6c99b_32.branch e = .yes ∧
    e.record check_4345d7e6c99b_32.branch check_4345d7e6c99b_32.response = .yes :=
  documented_iff check_4345d7e6c99b_32 e
example : tests check_4345d7e6c99b_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十九条（节选）　其他个体工商户有第一款行为之一的，处警告或者五百元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_a2e0db76f97d_69 : Rule :=
  ⟨"其他个体工商户有第一款行为之一的", "处警告或者五百元以下罚款", .impose⟩
theorem rule_a2e0db76f97d_69 (e : Evidence) :
    inspectCase check_a2e0db76f97d_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2e0db76f97d_69.situation = .yes ∧ e.responseScope check_a2e0db76f97d_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2e0db76f97d_69.branch e = .yes ∧
    e.record check_a2e0db76f97d_69.branch check_a2e0db76f97d_69.response = .yes :=
  documented_iff check_a2e0db76f97d_69 e
example : tests check_a2e0db76f97d_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十二条（节选）　违反本条例规定，有下列行为之一的，责令改正，并处一千元以上一万元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_a2e0db76f97d_72 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "责令改正，并处一千元以上一万元以下罚款", .impose⟩
theorem rule_a2e0db76f97d_72 (e : Evidence) :
    inspectCase check_a2e0db76f97d_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2e0db76f97d_72.situation = .yes ∧ e.responseScope check_a2e0db76f97d_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2e0db76f97d_72.branch e = .yes ∧
    e.record check_a2e0db76f97d_72.branch check_a2e0db76f97d_72.response = .yes :=
  documented_iff check_a2e0db76f97d_72 e
example : tests check_a2e0db76f97d_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十九条（节选）　拒不改正的，吊销其资质证书。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_da3c012ad40b_59 : Rule :=
  ⟨"拒不改正的", "吊销其资质证书", .impose⟩
theorem rule_da3c012ad40b_59 (e : Evidence) :
    inspectCase check_da3c012ad40b_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da3c012ad40b_59.situation = .yes ∧ e.responseScope check_da3c012ad40b_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da3c012ad40b_59.branch e = .yes ∧
    e.record check_da3c012ad40b_59.branch check_da3c012ad40b_59.response = .yes :=
  documented_iff check_da3c012ad40b_59 e
example : tests check_da3c012ad40b_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
