import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二十二条（节选）　违反本条例第四条第二款和第十条规定，或不执行法定的价格调控措施，责令其改正，并可以通报批评。
本项后果与明列前提下的责令事项及前提核对
-/
def check_888be99381b8_22 : Rule :=
  ⟨"违反本条例第四条第二款和第十条规定", "或不执行法定的价格调控措施，责令其改正，并可以通报批评", .rectify⟩
theorem rule_888be99381b8_22 (e : Evidence) :
    inspectCase check_888be99381b8_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_888be99381b8_22.situation = .yes ∧ e.responseScope check_888be99381b8_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_888be99381b8_22.branch e = .yes ∧
    e.record check_888be99381b8_22.branch check_888be99381b8_22.response = .yes :=
  documented_iff check_888be99381b8_22 e
example : tests check_888be99381b8_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十七条（节选）　对非法批准占用土地的单位主管人员或国家工作人员，由所在单位或其上级机关、行政监察机关视情节轻重给予行政处分，收受贿赂构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_358088361cfc_27 : Rule :=
  ⟨"对非法批准占用土地的单位主管人员或国家工作人员，由所在单位或其上级机关、行政监察机关视情节轻重给予行政处分，收受贿赂构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_358088361cfc_27 (e : Evidence) :
    inspectCase check_358088361cfc_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_358088361cfc_27.situation = .yes ∧ e.responseScope check_358088361cfc_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_358088361cfc_27.branch e = .yes ∧
    e.record check_358088361cfc_27.branch check_358088361cfc_27.response = .yes :=
  documented_iff check_358088361cfc_27 e
example : tests check_358088361cfc_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七十六条（节选）　运输单位的车辆有《中华人民共和国道路交通安全法》第九十二条第一款、第二款规定情形之一，经处罚不改的，对直接负责的主管人员处以五千元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_cfc84faa2a5f_76 : Rule :=
  ⟨"运输单位的车辆有《中华人民共和国道路交通安全法》第九十二条第一款、第二款规定情形之一，经处罚不改的", "对直接负责的主管人员处以五千元罚款", .impose⟩
theorem rule_cfc84faa2a5f_76 (e : Evidence) :
    inspectCase check_cfc84faa2a5f_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cfc84faa2a5f_76.situation = .yes ∧ e.responseScope check_cfc84faa2a5f_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cfc84faa2a5f_76.branch e = .yes ∧
    e.record check_cfc84faa2a5f_76.branch check_cfc84faa2a5f_76.response = .yes :=
  documented_iff check_cfc84faa2a5f_76 e
example : tests check_cfc84faa2a5f_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十三条（节选）　使用无效的或者非法购买的木材运输证件运输木材的，重复使用木材运输证件运输木材的，没收木材，并处木材价款百分之十至百分之三十的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_16e65e9f344c_43 : Rule :=
  ⟨"使用无效的或者非法购买的木材运输证件运输木材的，重复使用木材运输证件运输木材的", "没收木材，并处木材价款百分之十至百分之三十的罚款", .impose⟩
theorem rule_16e65e9f344c_43 (e : Evidence) :
    inspectCase check_16e65e9f344c_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16e65e9f344c_43.situation = .yes ∧ e.responseScope check_16e65e9f344c_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16e65e9f344c_43.branch e = .yes ∧
    e.record check_16e65e9f344c_43.branch check_16e65e9f344c_43.response = .yes :=
  documented_iff check_16e65e9f344c_43 e
example : tests check_16e65e9f344c_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第九条（节选）　认为行政执法机关及其行政执法人员的行政执法行为违法或者侵害其合法权益的，可以依法向县级以上人民政府和有关部门投诉、举报，并有权要求获得赔偿。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_10af3cef6da8_9 : Rule :=
  ⟨"认为行政执法机关及其行政执法人员的行政执法行为违法或者侵害其合法权益的", "可以依法向县级以上人民政府和有关部门投诉、举报，并有权要求获得赔偿", .compensate⟩
theorem rule_10af3cef6da8_9 (e : Evidence) :
    inspectCase check_10af3cef6da8_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10af3cef6da8_9.situation = .yes ∧ e.responseScope check_10af3cef6da8_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10af3cef6da8_9.branch e = .yes ∧
    e.record check_10af3cef6da8_9.branch check_10af3cef6da8_9.response = .yes :=
  documented_iff check_10af3cef6da8_9 e
example : tests check_10af3cef6da8_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
