import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十七条（节选）　违反本办法规定，有下列行为之一的，由矿山安全监管部门责令改正，可以并处五百元至一万元罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ff68e9000a86_37 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的", "由矿山安全监管部门责令改正，可以并处五百元至一万元罚款", .impose⟩
theorem rule_ff68e9000a86_37 (e : Evidence) :
    inspectCase check_ff68e9000a86_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff68e9000a86_37.situation = .yes ∧ e.responseScope check_ff68e9000a86_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff68e9000a86_37.branch e = .yes ∧
    e.record check_ff68e9000a86_37.branch check_ff68e9000a86_37.response = .yes :=
  documented_iff check_ff68e9000a86_37 e
example : tests check_ff68e9000a86_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第九十条（节选）　未取得摩托车驾驶证驾驶摩托车的，或者将摩托车交由未取得摩托车驾驶证的人驾驶的，处五百元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_618dfc6ecd17_90 : Rule :=
  ⟨"未取得摩托车驾驶证驾驶摩托车的，或者将摩托车交由未取得摩托车驾驶证的人驾驶的", "处五百元罚款", .impose⟩
theorem rule_618dfc6ecd17_90 (e : Evidence) :
    inspectCase check_618dfc6ecd17_90 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_90.situation = .yes ∧ e.responseScope check_618dfc6ecd17_90.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_90.branch e = .yes ∧
    e.record check_618dfc6ecd17_90.branch check_618dfc6ecd17_90.response = .yes :=
  documented_iff check_618dfc6ecd17_90 e
example : tests check_618dfc6ecd17_90 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第九十一条（节选）　未取得机动车驾驶证驾驶机动车的，或者将机动车交由未取得机动车驾驶证的人驾驶的，处一千元罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_618dfc6ecd17_91 : Rule :=
  ⟨"未取得机动车驾驶证驾驶机动车的，或者将机动车交由未取得机动车驾驶证的人驾驶的", "处一千元罚款", .impose⟩
theorem rule_618dfc6ecd17_91 (e : Evidence) :
    inspectCase check_618dfc6ecd17_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_91.situation = .yes ∧ e.responseScope check_618dfc6ecd17_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_91.branch e = .yes ∧
    e.record check_618dfc6ecd17_91.branch check_618dfc6ecd17_91.response = .yes :=
  documented_iff check_618dfc6ecd17_91 e
example : tests check_618dfc6ecd17_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第四十条（节选）　林业主管部门及其林业防治机构和其他相关单位的工作人员有下列行为之一的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_bbfd0346473f_40 : Rule :=
  ⟨"林业主管部门及其林业防治机构和其他相关单位的工作人员有下列行为之一的", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_bbfd0346473f_40 (e : Evidence) :
    inspectCase check_bbfd0346473f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbfd0346473f_40.situation = .yes ∧ e.responseScope check_bbfd0346473f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbfd0346473f_40.branch e = .yes ∧
    e.record check_bbfd0346473f_40.branch check_bbfd0346473f_40.response = .yes :=
  documented_iff check_bbfd0346473f_40 e
example : tests check_bbfd0346473f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十二条（节选）　生产、销售、进口产品或者提供服务不符合强制性标准的，或者企业生产的产品、提供的服务不符合其公开标准的技术要求的，依法承担民事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_21da0d8f9015_42 : Rule :=
  ⟨"生产、销售、进口产品或者提供服务不符合强制性标准的，或者企业生产的产品、提供的服务不符合其公开标准的技术要求的", "依法承担民事责任", .liability⟩
theorem rule_21da0d8f9015_42 (e : Evidence) :
    inspectCase check_21da0d8f9015_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21da0d8f9015_42.situation = .yes ∧ e.responseScope check_21da0d8f9015_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21da0d8f9015_42.branch e = .yes ∧
    e.record check_21da0d8f9015_42.branch check_21da0d8f9015_42.response = .yes :=
  documented_iff check_21da0d8f9015_42 e
example : tests check_21da0d8f9015_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第二十五条（节选）　逾期不改正的，建议有关机关对负有责任的人员给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_cfff438c4e64_25 : Rule :=
  ⟨"逾期不改正的", "建议有关机关对负有责任的人员给予行政处分", .discipline⟩
theorem rule_cfff438c4e64_25 (e : Evidence) :
    inspectCase check_cfff438c4e64_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cfff438c4e64_25.situation = .yes ∧ e.responseScope check_cfff438c4e64_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cfff438c4e64_25.branch e = .yes ∧
    e.record check_cfff438c4e64_25.branch check_cfff438c4e64_25.response = .yes :=
  documented_iff check_cfff438c4e64_25 e
example : tests check_cfff438c4e64_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十六条（节选）　在消防监督检查中，消防救援机构对发现的依法应当责令限期改正或者责令改正的消防安全违法行为，应当当场制作责令改正通知书，并依法予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_af7a4912421b_66 : Rule :=
  ⟨"在消防监督检查中，消防救援机构对发现的依法应当责令限期改正或者责令改正的消防安全违法行为", "应当当场制作责令改正通知书，并依法予以处罚", .impose⟩
theorem rule_af7a4912421b_66 (e : Evidence) :
    inspectCase check_af7a4912421b_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af7a4912421b_66.situation = .yes ∧ e.responseScope check_af7a4912421b_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af7a4912421b_66.branch e = .yes ∧
    e.record check_af7a4912421b_66.branch check_af7a4912421b_66.response = .yes :=
  documented_iff check_af7a4912421b_66 e
example : tests check_af7a4912421b_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
