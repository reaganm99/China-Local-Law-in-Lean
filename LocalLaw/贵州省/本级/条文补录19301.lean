import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第二十七条（节选）　伪造、变造、涂改技防产品或者技防系统有关证书，尚不构成犯罪的，由县级以上公安机关处以1000元以上1万元以下罚款，有违法所得的，没收违法所得。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_5f40d56fd4fe_27 : Rule :=
  ⟨"伪造、变造、涂改技防产品或者技防系统有关证书，尚不构成犯罪的，由县级以上公安机关处以1000元以上1万元以下罚款，有违法所得的", "没收违法所得", .impose⟩
theorem rule_5f40d56fd4fe_27 (e : Evidence) :
    inspectCase check_5f40d56fd4fe_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f40d56fd4fe_27.situation = .yes ∧ e.responseScope check_5f40d56fd4fe_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f40d56fd4fe_27.branch e = .yes ∧
    e.record check_5f40d56fd4fe_27.branch check_5f40d56fd4fe_27.response = .yes :=
  documented_iff check_5f40d56fd4fe_27 e
example : tests check_5f40d56fd4fe_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第六十二条（节选）　国家机关和法律法规授权的具有管理公共事务职能的组织及其工作人员，在民营经济促进工作中，未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，由有权机关责令改正，造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_8717252db81a_62 : Rule :=
  ⟨"国家机关和法律法规授权的具有管理公共事务职能的组织及其工作人员，在民营经济促进工作中，未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，尚不构成犯罪的，由有权机关责令改正，造成不良后果或者影响的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_8717252db81a_62 (e : Evidence) :
    inspectCase check_8717252db81a_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8717252db81a_62.situation = .yes ∧ e.responseScope check_8717252db81a_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8717252db81a_62.branch e = .yes ∧
    e.record check_8717252db81a_62.branch check_8717252db81a_62.response = .yes :=
  documented_iff check_8717252db81a_62 e
example : tests check_8717252db81a_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十五条（节选）　执法人员滥用职权、徇私舞弊、诬陷报复，尚不构成犯罪的，视情节轻重，给予批评教育或者依法给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_75633743746a_25 : Rule :=
  ⟨"执法人员滥用职权、徇私舞弊、诬陷报复，尚不构成犯罪的", "视情节轻重，给予批评教育或者依法给予行政处分", .discipline⟩
theorem rule_75633743746a_25 (e : Evidence) :
    inspectCase check_75633743746a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75633743746a_25.situation = .yes ∧ e.responseScope check_75633743746a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75633743746a_25.branch e = .yes ∧
    e.record check_75633743746a_25.branch check_75633743746a_25.response = .yes :=
  documented_iff check_75633743746a_25 e
example : tests check_75633743746a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十一条（节选）　规划设计单位因规划设计不当，使造林成活率达不到要求的，责令退还设计费，并赔偿经济损失；
本项后果与明列前提下的责令事项及前提核对
-/
def check_e9f8a6ff89a5_31 : Rule :=
  ⟨"规划设计单位因规划设计不当，使造林成活率达不到要求的", "责令退还设计费，并赔偿经济损失", .rectify⟩
theorem rule_e9f8a6ff89a5_31 (e : Evidence) :
    inspectCase check_e9f8a6ff89a5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9f8a6ff89a5_31.situation = .yes ∧ e.responseScope check_e9f8a6ff89a5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9f8a6ff89a5_31.branch e = .yes ∧
    e.record check_e9f8a6ff89a5_31.branch check_e9f8a6ff89a5_31.response = .yes :=
  documented_iff check_e9f8a6ff89a5_31 e
example : tests check_e9f8a6ff89a5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十二条（节选）　公安机关交通管理部门及其交通警察对道路交通违法行为，应当及时纠正，并依法予以处罚；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_38af5d638033_62 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察对道路交通违法行为", "应当及时纠正，并依法予以处罚", .impose⟩
theorem rule_38af5d638033_62 (e : Evidence) :
    inspectCase check_38af5d638033_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_62.situation = .yes ∧ e.responseScope check_38af5d638033_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_62.branch e = .yes ∧
    e.record check_38af5d638033_62.branch check_38af5d638033_62.response = .yes :=
  documented_iff check_38af5d638033_62 e
example : tests check_38af5d638033_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十三条（节选）　违反本条例第六条第一款规定，汽车处以500元罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_38af5d638033_63 : Rule :=
  ⟨"违反本条例第六条第一款规定", "汽车处以500元罚款", .impose⟩
theorem rule_38af5d638033_63 (e : Evidence) :
    inspectCase check_38af5d638033_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_63.situation = .yes ∧ e.responseScope check_38af5d638033_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_63.branch e = .yes ∧
    e.record check_38af5d638033_63.branch check_38af5d638033_63.response = .yes :=
  documented_iff check_38af5d638033_63 e
example : tests check_38af5d638033_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
