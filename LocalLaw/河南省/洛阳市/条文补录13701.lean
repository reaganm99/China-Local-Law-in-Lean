import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第四十五条（节选）　违反本条例第十二条第三款规定，侵占城市规划确定的城市公共交通设施用地或者擅自改变土地用途的，由规划或者国土资源部门责令改正；拒不改正的，依照有关法律法规规定给予行政处罚。
责令事项及前提核对
-/
def check_f26ccb379476_45 : Rule :=
  ⟨"违反本条例第十二条第三款规定，侵占城市规划确定的城市公共交通设施用地或者擅自改变土地用途的", "由规划或者国土资源部门责令改正", .rectify⟩
theorem rule_f26ccb379476_45 (e : Evidence) :
    inspectCase check_f26ccb379476_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f26ccb379476_45.situation = .yes ∧ e.responseScope check_f26ccb379476_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f26ccb379476_45.branch e = .yes ∧
    e.record check_f26ccb379476_45.branch check_f26ccb379476_45.response = .yes :=
  documented_iff check_f26ccb379476_45 e
example : tests check_f26ccb379476_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十七条（节选）　因市政设施养护、维修和管理单位的责任，造成公民、法人或其他组织人身或财产损失的，市政设施养护、维修和管理单位应承担赔偿责任。
赔偿和致损归属核对
-/
def check_9ed1898c7425_37 : Rule :=
  ⟨"因市政设施养护、维修和管理单位的责任，造成公民、法人或其他组织人身或财产损失的", "市政设施养护、维修和管理单位应承担赔偿责任", .compensate⟩
theorem rule_9ed1898c7425_37 (e : Evidence) :
    inspectCase check_9ed1898c7425_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ed1898c7425_37.situation = .yes ∧ e.responseScope check_9ed1898c7425_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ed1898c7425_37.branch e = .yes ∧
    e.record check_9ed1898c7425_37.branch check_9ed1898c7425_37.response = .yes :=
  documented_iff check_9ed1898c7425_37 e
example : tests check_9ed1898c7425_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第二十二条（节选）　对没有按照规定进行村级道路管理养护造成其失养和严重损坏的，由市、县（市、区）、乡（镇）人民政府追究主管人员和直接责任人的责任。
追责前提及认定核对
-/
def check_51c67d151935_22 : Rule :=
  ⟨"对没有按照规定进行村级道路管理养护造成其失养和严重损坏的", "由市、县（市、区）、乡（镇）人民政府追究主管人员和直接责任人的责任", .liability⟩
theorem rule_51c67d151935_22 (e : Evidence) :
    inspectCase check_51c67d151935_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51c67d151935_22.situation = .yes ∧ e.responseScope check_51c67d151935_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51c67d151935_22.branch e = .yes ∧
    e.record check_51c67d151935_22.branch check_51c67d151935_22.response = .yes :=
  documented_iff check_51c67d151935_22 e
example : tests check_51c67d151935_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第二十六条（节选）　有本《办法》第二十条、第二十一条、第二十二条、第二十四条、第二十五条规定行为之一，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_9c37f08165b3_26 : Rule :=
  ⟨"有本《办法》第二十条、第二十一条、第二十二条、第二十四条、第二十五条规定行为之一，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9c37f08165b3_26 (e : Evidence) :
    inspectCase check_9c37f08165b3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c37f08165b3_26.situation = .yes ∧ e.responseScope check_9c37f08165b3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c37f08165b3_26.branch e = .yes ∧
    e.record check_9c37f08165b3_26.branch check_9c37f08165b3_26.response = .yes :=
  documented_iff check_9c37f08165b3_26 e
example : tests check_9c37f08165b3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第二十一条（节选）　邙山陵墓群所在地各级人民政府及其有关职能部门，由于工作失职造成邙山陵墓群严重破坏的，对责任人依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_662c775b5d3c_21 : Rule :=
  ⟨"邙山陵墓群所在地各级人民政府及其有关职能部门，由于工作失职造成邙山陵墓群严重破坏的", "对责任人依法给予行政处分", .discipline⟩
theorem rule_662c775b5d3c_21 (e : Evidence) :
    inspectCase check_662c775b5d3c_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_662c775b5d3c_21.situation = .yes ∧ e.responseScope check_662c775b5d3c_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_662c775b5d3c_21.branch e = .yes ∧
    e.record check_662c775b5d3c_21.branch check_662c775b5d3c_21.response = .yes :=
  documented_iff check_662c775b5d3c_21 e
example : tests check_662c775b5d3c_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第二十条（节选）　隋唐洛阳城遗址所在地各级人民政府及其有关职能部门，由于工作失职造成遗址严重破坏的，对责任人给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8c0e0afa0314_20 : Rule :=
  ⟨"隋唐洛阳城遗址所在地各级人民政府及其有关职能部门，由于工作失职造成遗址严重破坏的", "对责任人给予行政处分", .discipline⟩
theorem rule_8c0e0afa0314_20 (e : Evidence) :
    inspectCase check_8c0e0afa0314_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c0e0afa0314_20.situation = .yes ∧ e.responseScope check_8c0e0afa0314_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c0e0afa0314_20.branch e = .yes ∧
    e.record check_8c0e0afa0314_20.branch check_8c0e0afa0314_20.response = .yes :=
  documented_iff check_8c0e0afa0314_20 e
example : tests check_8c0e0afa0314_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
