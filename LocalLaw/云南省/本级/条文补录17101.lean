import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第二十三条（节选）　用人单位招用劳动者，向劳动者收取或者变相收取定金、保证金（物）或者抵押金（物）以及扣留个人证件的，责令限期退还劳动者；
明列前提下的责令事项及前提核对
-/
def check_3721f41a2614_23 : Rule :=
  ⟨"用人单位招用劳动者，向劳动者收取或者变相收取定金、保证金（物）或者抵押金（物）以及扣留个人证件的", "责令限期退还劳动者", .rectify⟩
theorem rule_3721f41a2614_23 (e : Evidence) :
    inspectCase check_3721f41a2614_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3721f41a2614_23.situation = .yes ∧ e.responseScope check_3721f41a2614_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3721f41a2614_23.branch e = .yes ∧
    e.record check_3721f41a2614_23.branch check_3721f41a2614_23.response = .yes :=
  documented_iff check_3721f41a2614_23 e
example : tests check_3721f41a2614_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第三十六条（节选）　外事部门、公安机关及公安边防部门或者其他有关行政部门的工作人员，在边境管理工作中，违反规定发放证件、违反规定审核验放不符合规定条件的人员或者交通工具出境入境、利用职权非法谋取利益、不履行法定职责或者有其他违法行为的，依法给予处分；
明列前提下的处分对象及认定核对
-/
def check_7c834a18e29e_36 : Rule :=
  ⟨"外事部门、公安机关及公安边防部门或者其他有关行政部门的工作人员，在边境管理工作中，违反规定发放证件、违反规定审核验放不符合规定条件的人员或者交通工具出境入境、利用职权非法谋取利益、不履行法定职责或者有其他违法行为的", "依法给予处分", .discipline⟩
theorem rule_7c834a18e29e_36 (e : Evidence) :
    inspectCase check_7c834a18e29e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c834a18e29e_36.situation = .yes ∧ e.responseScope check_7c834a18e29e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c834a18e29e_36.branch e = .yes ∧
    e.record check_7c834a18e29e_36.branch check_7c834a18e29e_36.response = .yes :=
  documented_iff check_7c834a18e29e_36 e
example : tests check_7c834a18e29e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十二条（节选）　非机动车之间、非机动车与行人之间发生交通事故的，由有过错的一方承担损害赔偿责任；
明列前提下的追责前提及认定核对
-/
def check_3448b42a8954_62 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故的", "由有过错的一方承担损害赔偿责任", .liability⟩
theorem rule_3448b42a8954_62 (e : Evidence) :
    inspectCase check_3448b42a8954_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3448b42a8954_62.situation = .yes ∧ e.responseScope check_3448b42a8954_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3448b42a8954_62.branch e = .yes ∧
    e.record check_3448b42a8954_62.branch check_3448b42a8954_62.response = .yes :=
  documented_iff check_3448b42a8954_62 e
example : tests check_3448b42a8954_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第八十四条（节选）　在限速60公里以下的道路上行驶超过规定时速50%以上（不含）未达100%的，处300元罚款；
明列前提下的处罚条件及认定核对
-/
def check_3448b42a8954_84 : Rule :=
  ⟨"在限速60公里以下的道路上行驶超过规定时速50%以上（不含）未达100%的", "处300元罚款", .impose⟩
theorem rule_3448b42a8954_84 (e : Evidence) :
    inspectCase check_3448b42a8954_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3448b42a8954_84.situation = .yes ∧ e.responseScope check_3448b42a8954_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3448b42a8954_84.branch e = .yes ∧
    e.record check_3448b42a8954_84.branch check_3448b42a8954_84.response = .yes :=
  documented_iff check_3448b42a8954_84 e
example : tests check_3448b42a8954_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第九十三条（节选）　对能够确认驾驶人的，依法予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_3448b42a8954_93 : Rule :=
  ⟨"对能够确认驾驶人的", "依法予以处罚", .impose⟩
theorem rule_3448b42a8954_93 (e : Evidence) :
    inspectCase check_3448b42a8954_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3448b42a8954_93.situation = .yes ∧ e.responseScope check_3448b42a8954_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3448b42a8954_93.branch e = .yes ∧
    e.record check_3448b42a8954_93.branch check_3448b42a8954_93.response = .yes :=
  documented_iff check_3448b42a8954_93 e
example : tests check_3448b42a8954_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
