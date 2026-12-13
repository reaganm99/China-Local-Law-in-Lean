import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四十二条（节选）　履行库尔勒香梨产业高质量发展相关职责的工作人员，未按照本条例履行职责，或者滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4649d597b744_42 : Rule :=
  ⟨"履行库尔勒香梨产业高质量发展相关职责的工作人员，未按照本条例履行职责，或者滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_4649d597b744_42 (e : Evidence) :
    inspectCase check_4649d597b744_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4649d597b744_42.situation = .yes ∧ e.responseScope check_4649d597b744_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4649d597b744_42.branch e = .yes ∧
    e.record check_4649d597b744_42.branch check_4649d597b744_42.response = .yes :=
  documented_iff check_4649d597b744_42 e
example : tests check_4649d597b744_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四十三条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_4649d597b744_43 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_4649d597b744_43 (e : Evidence) :
    inspectCase check_4649d597b744_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4649d597b744_43.situation = .yes ∧ e.responseScope check_4649d597b744_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4649d597b744_43.branch e = .yes ∧
    e.record check_4649d597b744_43.branch check_4649d597b744_43.response = .yes :=
  documented_iff check_4649d597b744_43 e
example : tests check_4649d597b744_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第三十一条（节选）　县级以上人民政府文化旅游主管部门和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8d5572ddccb9_31 : Rule :=
  ⟨"县级以上人民政府文化旅游主管部门和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_8d5572ddccb9_31 (e : Evidence) :
    inspectCase check_8d5572ddccb9_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d5572ddccb9_31.situation = .yes ∧ e.responseScope check_8d5572ddccb9_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d5572ddccb9_31.branch e = .yes ∧
    e.record check_8d5572ddccb9_31.branch check_8d5572ddccb9_31.response = .yes :=
  documented_iff check_8d5572ddccb9_31 e
example : tests check_8d5572ddccb9_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第三十二条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_8d5572ddccb9_32 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_8d5572ddccb9_32 (e : Evidence) :
    inspectCase check_8d5572ddccb9_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d5572ddccb9_32.situation = .yes ∧ e.responseScope check_8d5572ddccb9_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d5572ddccb9_32.branch e = .yes ∧
    e.record check_8d5572ddccb9_32.branch check_8d5572ddccb9_32.response = .yes :=
  documented_iff check_8d5572ddccb9_32 e
example : tests check_8d5572ddccb9_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十七条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规的规定执行。
处罚条件及认定核对
-/
def check_c0fb7ef6d5ce_47 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规的规定执行", .impose⟩
theorem rule_c0fb7ef6d5ce_47 (e : Evidence) :
    inspectCase check_c0fb7ef6d5ce_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c0fb7ef6d5ce_47.situation = .yes ∧ e.responseScope check_c0fb7ef6d5ce_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c0fb7ef6d5ce_47.branch e = .yes ∧
    e.record check_c0fb7ef6d5ce_47.branch check_c0fb7ef6d5ce_47.response = .yes :=
  documented_iff check_c0fb7ef6d5ce_47 e
example : tests check_c0fb7ef6d5ce_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十七条（节选）　县级以上人民政府房地产行政主管部门、街道办事处或者乡镇人民政府，以及其他有关行政主管部门及其工作人员，未履行监督管理职责，或者在工作中玩忽职守、滥用职权、徇私舞弊的，由所在单位、上级机关责令改正；情节严重的，对主管人员和直接责任人员予以行政处分；给当事人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_7544b42e8e33_37 : Rule :=
  ⟨"县级以上人民政府房地产行政主管部门、街道办事处或者乡镇人民政府，以及其他有关行政主管部门及其工作人员，未履行监督管理职责，或者在工作中玩忽职守、滥用职权、徇私舞弊的", "由所在单位、上级机关责令改正", .rectify⟩
theorem rule_7544b42e8e33_37 (e : Evidence) :
    inspectCase check_7544b42e8e33_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7544b42e8e33_37.situation = .yes ∧ e.responseScope check_7544b42e8e33_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7544b42e8e33_37.branch e = .yes ∧
    e.record check_7544b42e8e33_37.branch check_7544b42e8e33_37.response = .yes :=
  documented_iff check_7544b42e8e33_37 e
example : tests check_7544b42e8e33_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十六条（节选）　县级以上人民政府红枣产业主管部门和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_81d2a4ff27d0_36 : Rule :=
  ⟨"县级以上人民政府红枣产业主管部门和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_81d2a4ff27d0_36 (e : Evidence) :
    inspectCase check_81d2a4ff27d0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81d2a4ff27d0_36.situation = .yes ∧ e.responseScope check_81d2a4ff27d0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81d2a4ff27d0_36.branch e = .yes ∧
    e.record check_81d2a4ff27d0_36.branch check_81d2a4ff27d0_36.response = .yes :=
  documented_iff check_81d2a4ff27d0_36 e
example : tests check_81d2a4ff27d0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十七条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_81d2a4ff27d0_37 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_81d2a4ff27d0_37 (e : Evidence) :
    inspectCase check_81d2a4ff27d0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81d2a4ff27d0_37.situation = .yes ∧ e.responseScope check_81d2a4ff27d0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81d2a4ff27d0_37.branch e = .yes ∧
    e.record check_81d2a4ff27d0_37.branch check_81d2a4ff27d0_37.response = .yes :=
  documented_iff check_81d2a4ff27d0_37 e
example : tests check_81d2a4ff27d0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十六条（节选）　违反本条例第三十四条规定，在流域内进行旅游景区（点）和设施建设，损害自然生态环境和景观的，县级以上人民政府生态环境主管部门或兵团第二师生态环境主管部门应当责令其限期整改。
责令事项及前提核对
-/
def check_573fad5025a7_36 : Rule :=
  ⟨"违反本条例第三十四条规定，在流域内进行旅游景区（点）和设施建设，损害自然生态环境和景观的", "县级以上人民政府生态环境主管部门或兵团第二师生态环境主管部门应当责令其限期整改", .rectify⟩
theorem rule_573fad5025a7_36 (e : Evidence) :
    inspectCase check_573fad5025a7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_573fad5025a7_36.situation = .yes ∧ e.responseScope check_573fad5025a7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_573fad5025a7_36.branch e = .yes ∧
    e.record check_573fad5025a7_36.branch check_573fad5025a7_36.response = .yes :=
  documented_iff check_573fad5025a7_36 e
example : tests check_573fad5025a7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
