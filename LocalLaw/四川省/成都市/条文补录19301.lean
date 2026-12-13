import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第四十四条（节选）　对违反本条例第三十九条、第四十条和第四十一条规定，处以警告或1O元以上50元以下罚款的行政处罚，城市管理行政执法部门可以委托依法成立的管理公园事务的事业性管理机构实施。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_150ddaea0c1c_44 : Rule :=
  ⟨"对违反本条例第三十九条、第四十条和第四十一条规定", "处以警告或1O元以上50元以下罚款的行政处罚，城市管理行政执法部门可以委托依法成立的管理公园事务的事业性管理机构实施", .impose⟩
theorem rule_150ddaea0c1c_44 (e : Evidence) :
    inspectCase check_150ddaea0c1c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_150ddaea0c1c_44.situation = .yes ∧ e.responseScope check_150ddaea0c1c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_150ddaea0c1c_44.branch e = .yes ∧
    e.record check_150ddaea0c1c_44.branch check_150ddaea0c1c_44.response = .yes :=
  documented_iff check_150ddaea0c1c_44 e
example : tests check_150ddaea0c1c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五十六条（节选）　行政机关及其工作人员不履行本条例规定职责、造成严重后果的，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_dcffcea8d02f_56 : Rule :=
  ⟨"行政机关及其工作人员不履行本条例规定职责、造成严重后果的，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_dcffcea8d02f_56 (e : Evidence) :
    inspectCase check_dcffcea8d02f_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcffcea8d02f_56.situation = .yes ∧ e.responseScope check_dcffcea8d02f_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcffcea8d02f_56.branch e = .yes ∧
    e.record check_dcffcea8d02f_56.branch check_dcffcea8d02f_56.response = .yes :=
  documented_iff check_dcffcea8d02f_56 e
example : tests check_dcffcea8d02f_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十九条（节选）　国家机关及其工作人员在社区发展治理工作中，未依法实施监督管理的，未依法及时受理检举、投诉和控告或者未及时处理的，以及有其他玩忽职守、滥用职权、徇私舞弊行为之一的，由有权机关责令改正、通报批评，对直接负责的主管人员和其他责任人员依法予以处理。
本项后果与明列前提下的责令事项及前提核对
-/
def check_67152250d4cb_49 : Rule :=
  ⟨"国家机关及其工作人员在社区发展治理工作中，未依法实施监督管理的，未依法及时受理检举、投诉和控告或者未及时处理的，以及有其他玩忽职守、滥用职权、徇私舞弊行为之一的", "由有权机关责令改正、通报批评，对直接负责的主管人员和其他责任人员依法予以处理", .rectify⟩
theorem rule_67152250d4cb_49 (e : Evidence) :
    inspectCase check_67152250d4cb_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67152250d4cb_49.situation = .yes ∧ e.responseScope check_67152250d4cb_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67152250d4cb_49.branch e = .yes ∧
    e.record check_67152250d4cb_49.branch check_67152250d4cb_49.response = .yes :=
  documented_iff check_67152250d4cb_49 e
example : tests check_67152250d4cb_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十八条（节选）　拒不改正的，责令停止招生，并追究其直接责任人的行政责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_76cf1a8fa0d1_48 : Rule :=
  ⟨"拒不改正的", "责令停止招生，并追究其直接责任人的行政责任", .liability⟩
theorem rule_76cf1a8fa0d1_48 (e : Evidence) :
    inspectCase check_76cf1a8fa0d1_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76cf1a8fa0d1_48.situation = .yes ∧ e.responseScope check_76cf1a8fa0d1_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76cf1a8fa0d1_48.branch e = .yes ∧
    e.record check_76cf1a8fa0d1_48.branch check_76cf1a8fa0d1_48.response = .yes :=
  documented_iff check_76cf1a8fa0d1_48 e
example : tests check_76cf1a8fa0d1_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
