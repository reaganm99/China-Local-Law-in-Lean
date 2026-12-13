import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十九条（节选）　台湾同胞投资者因维护其合法权益，而受到行政机关及其工作人员打击报复的，投诉受理机构可提请有关主管部门对其直接责任人追究行政责任；
明列前提下的追责前提及认定核对
-/
def check_5c8eb3e0c3f6_19 : Rule :=
  ⟨"台湾同胞投资者因维护其合法权益，而受到行政机关及其工作人员打击报复的", "投诉受理机构可提请有关主管部门对其直接责任人追究行政责任", .liability⟩
theorem rule_5c8eb3e0c3f6_19 (e : Evidence) :
    inspectCase check_5c8eb3e0c3f6_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c8eb3e0c3f6_19.situation = .yes ∧ e.responseScope check_5c8eb3e0c3f6_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c8eb3e0c3f6_19.branch e = .yes ∧
    e.record check_5c8eb3e0c3f6_19.branch check_5c8eb3e0c3f6_19.response = .yes :=
  documented_iff check_5c8eb3e0c3f6_19 e
example : tests check_5c8eb3e0c3f6_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十七条（节选）　未经水行政主管部门同意和同级人民政府批准，擅自修建水工程的，依照《中华人民共和国防洪法》第五十四条规定处罚。
明列前提下的处理依据转引核对
-/
def check_934be0f954a0_17 : Rule :=
  ⟨"未经水行政主管部门同意和同级人民政府批准，擅自修建水工程的", "依照《中华人民共和国防洪法》第五十四条规定处罚", .refer⟩
theorem rule_934be0f954a0_17 (e : Evidence) :
    inspectCase check_934be0f954a0_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_934be0f954a0_17.situation = .yes ∧ e.responseScope check_934be0f954a0_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_934be0f954a0_17.branch e = .yes ∧
    e.record check_934be0f954a0_17.branch check_934be0f954a0_17.response = .yes :=
  documented_iff check_934be0f954a0_17 e
example : tests check_934be0f954a0_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十九条（节选）　未经水行政主管部门批准，擅自填堵、占用或者毁坏原有的防洪工程设施的，依照《中华人民共和国防洪法》第六十条规定处罚。
明列前提下的处理依据转引核对
-/
def check_934be0f954a0_19 : Rule :=
  ⟨"未经水行政主管部门批准，擅自填堵、占用或者毁坏原有的防洪工程设施的", "依照《中华人民共和国防洪法》第六十条规定处罚", .refer⟩
theorem rule_934be0f954a0_19 (e : Evidence) :
    inspectCase check_934be0f954a0_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_934be0f954a0_19.situation = .yes ∧ e.responseScope check_934be0f954a0_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_934be0f954a0_19.branch e = .yes ∧
    e.record check_934be0f954a0_19.branch check_934be0f954a0_19.response = .yes :=
  documented_iff check_934be0f954a0_19 e
example : tests check_934be0f954a0_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二十条（节选）　侵占、毁坏和其他危害防洪工程及有关设施的，依照《中华人民共和国防洪法》第六十一条规定处罚。
明列前提下的处理依据转引核对
-/
def check_934be0f954a0_20 : Rule :=
  ⟨"侵占、毁坏和其他危害防洪工程及有关设施的", "依照《中华人民共和国防洪法》第六十一条规定处罚", .refer⟩
theorem rule_934be0f954a0_20 (e : Evidence) :
    inspectCase check_934be0f954a0_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_934be0f954a0_20.situation = .yes ∧ e.responseScope check_934be0f954a0_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_934be0f954a0_20.branch e = .yes ∧
    e.record check_934be0f954a0_20.branch check_934be0f954a0_20.response = .yes :=
  documented_iff check_934be0f954a0_20 e
example : tests check_934be0f954a0_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二十一条（节选）　未经批准擅自围垦河道进行滩地开发利用的，依照《中华人民共和国防洪法》第五十七条规定处罚。
明列前提下的处理依据转引核对
-/
def check_934be0f954a0_21 : Rule :=
  ⟨"未经批准擅自围垦河道进行滩地开发利用的", "依照《中华人民共和国防洪法》第五十七条规定处罚", .refer⟩
theorem rule_934be0f954a0_21 (e : Evidence) :
    inspectCase check_934be0f954a0_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_934be0f954a0_21.situation = .yes ∧ e.responseScope check_934be0f954a0_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_934be0f954a0_21.branch e = .yes ∧
    e.record check_934be0f954a0_21.branch check_934be0f954a0_21.response = .yes :=
  documented_iff check_934be0f954a0_21 e
example : tests check_934be0f954a0_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第二十条（节选）　统计机构和有关部门的工作人员在行使统计检查、处罚职权中有失职、违纪、违法行为尚未构成犯罪的，视情节轻重予以行政处分。
明列前提下的处分对象及认定核对
-/
def check_92a800910462_20 : Rule :=
  ⟨"统计机构和有关部门的工作人员在行使统计检查、处罚职权中有失职、违纪、违法行为尚未构成犯罪的", "视情节轻重予以行政处分", .discipline⟩
theorem rule_92a800910462_20 (e : Evidence) :
    inspectCase check_92a800910462_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92a800910462_20.situation = .yes ∧ e.responseScope check_92a800910462_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92a800910462_20.branch e = .yes ∧
    e.record check_92a800910462_20.branch check_92a800910462_20.response = .yes :=
  documented_iff check_92a800910462_20 e
example : tests check_92a800910462_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
