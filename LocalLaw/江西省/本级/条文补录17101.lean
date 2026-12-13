import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十三条（节选）　利用宗教进行危害国家安全、公共安全，侵犯公民人身权利、民主权利，妨害社会管理秩序，侵犯公私财产等违法活动，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_6d7e5fd787dc_33 : Rule :=
  ⟨"利用宗教进行危害国家安全、公共安全，侵犯公民人身权利、民主权利，妨害社会管理秩序，侵犯公私财产等违法活动，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6d7e5fd787dc_33 (e : Evidence) :
    inspectCase check_6d7e5fd787dc_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d7e5fd787dc_33.situation = .yes ∧ e.responseScope check_6d7e5fd787dc_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d7e5fd787dc_33.branch e = .yes ∧
    e.record check_6d7e5fd787dc_33.branch check_6d7e5fd787dc_33.response = .yes :=
  documented_iff check_6d7e5fd787dc_33 e
example : tests check_6d7e5fd787dc_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第九十二条（节选）　饮酒后驾驶机动车的，处一千五百元罚款；
明列前提下的处罚条件及认定核对
-/
def check_618dfc6ecd17_92 : Rule :=
  ⟨"饮酒后驾驶机动车的", "处一千五百元罚款", .impose⟩
theorem rule_618dfc6ecd17_92 (e : Evidence) :
    inspectCase check_618dfc6ecd17_92 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_92.situation = .yes ∧ e.responseScope check_618dfc6ecd17_92.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_92.branch e = .yes ∧
    e.record check_618dfc6ecd17_92.branch check_618dfc6ecd17_92.response = .yes :=
  documented_iff check_618dfc6ecd17_92 e
example : tests check_618dfc6ecd17_92 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第一百零二条（节选）　机动车安全技术检验机构不按照机动车国家安全技术标准进行检验，出具虚假检验结果的，由质量技术监督主管部门依照有关法律、法规予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_618dfc6ecd17_102 : Rule :=
  ⟨"机动车安全技术检验机构不按照机动车国家安全技术标准进行检验，出具虚假检验结果的", "由质量技术监督主管部门依照有关法律、法规予以处罚", .impose⟩
theorem rule_618dfc6ecd17_102 (e : Evidence) :
    inspectCase check_618dfc6ecd17_102 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_102.situation = .yes ∧ e.responseScope check_618dfc6ecd17_102.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_102.branch e = .yes ∧
    e.record check_618dfc6ecd17_102.branch check_618dfc6ecd17_102.response = .yes :=
  documented_iff check_618dfc6ecd17_102 e
example : tests check_618dfc6ecd17_102 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十七条（节选）　科学技术主管部门及其工作人员从事或者参与技术贸易及其有关经营活动的，依法给予处分；
明列前提下的处分对象及认定核对
-/
def check_36dcc2842532_27 : Rule :=
  ⟨"科学技术主管部门及其工作人员从事或者参与技术贸易及其有关经营活动的", "依法给予处分", .discipline⟩
theorem rule_36dcc2842532_27 (e : Evidence) :
    inspectCase check_36dcc2842532_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36dcc2842532_27.situation = .yes ∧ e.responseScope check_36dcc2842532_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36dcc2842532_27.branch e = .yes ∧
    e.record check_36dcc2842532_27.branch check_36dcc2842532_27.response = .yes :=
  documented_iff check_36dcc2842532_27 e
example : tests check_36dcc2842532_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
