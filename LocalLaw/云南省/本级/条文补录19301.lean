import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第二十七条（节选）　离退休人员死亡后，其亲属继续冒领基本养老金的，应通过教育使其退回，教育无效的，由人力资源和社会保障行政部门如数追回冒领金额，并可处以冒领金额1至2倍的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b22d08aeb300_27 : Rule :=
  ⟨"离退休人员死亡后，其亲属继续冒领基本养老金的，应通过教育使其退回，教育无效的", "由人力资源和社会保障行政部门如数追回冒领金额，并可处以冒领金额1至2倍的罚款", .impose⟩
theorem rule_b22d08aeb300_27 (e : Evidence) :
    inspectCase check_b22d08aeb300_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b22d08aeb300_27.situation = .yes ∧ e.responseScope check_b22d08aeb300_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b22d08aeb300_27.branch e = .yes ∧
    e.record check_b22d08aeb300_27.branch check_b22d08aeb300_27.response = .yes :=
  documented_iff check_b22d08aeb300_27 e
example : tests check_b22d08aeb300_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十七条（节选）　除不可抗力外，供电企业、用户或者第三人造成供用电事故，导致停电或者财产损失的，过错方应当依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_84dfb87b5f1a_37 : Rule :=
  ⟨"除不可抗力外，供电企业、用户或者第三人造成供用电事故，导致停电或者财产损失的", "过错方应当依法承担赔偿责任", .compensate⟩
theorem rule_84dfb87b5f1a_37 (e : Evidence) :
    inspectCase check_84dfb87b5f1a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84dfb87b5f1a_37.situation = .yes ∧ e.responseScope check_84dfb87b5f1a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84dfb87b5f1a_37.branch e = .yes ∧
    e.record check_84dfb87b5f1a_37.branch check_84dfb87b5f1a_37.response = .yes :=
  documented_iff check_84dfb87b5f1a_37 e
example : tests check_84dfb87b5f1a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第四十条（节选）　违反本条例第十七条第一款、第二十七条规定的，视情节轻重，给予警告、没收违法所得、责令停业整顿或者吊销许可证。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_2599469c35d0_40 : Rule :=
  ⟨"违反本条例第十七条第一款、第二十七条规定的", "视情节轻重，给予警告、没收违法所得、责令停业整顿或者吊销许可证", .impose⟩
theorem rule_2599469c35d0_40 (e : Evidence) :
    inspectCase check_2599469c35d0_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2599469c35d0_40.situation = .yes ∧ e.responseScope check_2599469c35d0_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2599469c35d0_40.branch e = .yes ∧
    e.record check_2599469c35d0_40.branch check_2599469c35d0_40.response = .yes :=
  documented_iff check_2599469c35d0_40 e
example : tests check_2599469c35d0_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第三十一条（节选）　情节严重的，并处动物、动物产品货值金额百分之三十以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_423421a802a5_31 : Rule :=
  ⟨"情节严重的", "并处动物、动物产品货值金额百分之三十以下罚款", .impose⟩
theorem rule_423421a802a5_31 (e : Evidence) :
    inspectCase check_423421a802a5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_423421a802a5_31.situation = .yes ∧ e.responseScope check_423421a802a5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_423421a802a5_31.branch e = .yes ∧
    e.record check_423421a802a5_31.branch check_423421a802a5_31.response = .yes :=
  documented_iff check_423421a802a5_31 e
example : tests check_423421a802a5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第二十二条（节选）　违反本条例的行政违法行为，除第二十条、第二十一条已有规定的外，按照水资源管理、矿产资源管理的相关法律、法规进行处罚。
本项后果与明列前提下的处理依据转引核对
-/
def check_edc736bcaab6_22 : Rule :=
  ⟨"违反本条例的行政违法行为", "除第二十条、第二十一条已有规定的外，按照水资源管理、矿产资源管理的相关法律、法规进行处罚", .refer⟩
theorem rule_edc736bcaab6_22 (e : Evidence) :
    inspectCase check_edc736bcaab6_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edc736bcaab6_22.situation = .yes ∧ e.responseScope check_edc736bcaab6_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edc736bcaab6_22.branch e = .yes ∧
    e.record check_edc736bcaab6_22.branch check_edc736bcaab6_22.response = .yes :=
  documented_iff check_edc736bcaab6_22 e
example : tests check_edc736bcaab6_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十八条（节选）　除本办法已有具体规定的处罚条款外，违反本办法其他条款的，依照《水土保持法》、《实施条例》的有关规定处理。
本项后果与明列前提下的处理依据转引核对
-/
def check_0ce113956418_28 : Rule :=
  ⟨"除本办法已有具体规定的处罚条款外，违反本办法其他条款的", "依照《水土保持法》、《实施条例》的有关规定处理", .refer⟩
theorem rule_0ce113956418_28 (e : Evidence) :
    inspectCase check_0ce113956418_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ce113956418_28.situation = .yes ∧ e.responseScope check_0ce113956418_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ce113956418_28.branch e = .yes ∧
    e.record check_0ce113956418_28.branch check_0ce113956418_28.response = .yes :=
  documented_iff check_0ce113956418_28 e
example : tests check_0ce113956418_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第三十八条（节选）　违反本条例规定的其他违法行为，依照《中华人民共和国种子法》等有关法律法规的规定予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b940776861cd_38 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "依照《中华人民共和国种子法》等有关法律法规的规定予以处罚", .impose⟩
theorem rule_b940776861cd_38 (e : Evidence) :
    inspectCase check_b940776861cd_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b940776861cd_38.situation = .yes ∧ e.responseScope check_b940776861cd_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b940776861cd_38.branch e = .yes ∧
    e.record check_b940776861cd_38.branch check_b940776861cd_38.response = .yes :=
  documented_iff check_b940776861cd_38 e
example : tests check_b940776861cd_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三十八条（节选）　买卖、出租或者以其他形式转让矿产资源的，没收违法所得，并处1万元以上10万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_6f9021159113_38 : Rule :=
  ⟨"买卖、出租或者以其他形式转让矿产资源的", "没收违法所得，并处1万元以上10万元以下罚款", .impose⟩
theorem rule_6f9021159113_38 (e : Evidence) :
    inspectCase check_6f9021159113_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f9021159113_38.situation = .yes ∧ e.responseScope check_6f9021159113_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f9021159113_38.branch e = .yes ∧
    e.record check_6f9021159113_38.branch check_6f9021159113_38.response = .yes :=
  documented_iff check_6f9021159113_38 e
example : tests check_6f9021159113_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
