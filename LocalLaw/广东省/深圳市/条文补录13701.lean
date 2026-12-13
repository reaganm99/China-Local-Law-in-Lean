import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十五条（节选）　有关当事人涉嫌诈骗、伪造公文印章、贿赂等构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_7257f4aa1490_55 : Rule :=
  ⟨"有关当事人涉嫌诈骗、伪造公文印章、贿赂等构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7257f4aa1490_55 (e : Evidence) :
    inspectCase check_7257f4aa1490_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7257f4aa1490_55.situation = .yes ∧ e.responseScope check_7257f4aa1490_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7257f4aa1490_55.branch e = .yes ∧
    e.record check_7257f4aa1490_55.branch check_7257f4aa1490_55.response = .yes :=
  documented_iff check_7257f4aa1490_55 e
example : tests check_7257f4aa1490_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第四十四条（节选）　违反本条例有关停车场规划、建设、价格的规定的，由市交通运输、住房建设、市场监管部门按照有关法律、法规的规定给予处罚。
处罚条件及认定核对
-/
def check_e77d893e5646_44 : Rule :=
  ⟨"违反本条例有关停车场规划、建设、价格的规定的", "由市交通运输、住房建设、市场监管部门按照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_e77d893e5646_44 (e : Evidence) :
    inspectCase check_e77d893e5646_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e77d893e5646_44.situation = .yes ∧ e.responseScope check_e77d893e5646_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e77d893e5646_44.branch e = .yes ∧
    e.record check_e77d893e5646_44.branch check_e77d893e5646_44.response = .yes :=
  documented_iff check_e77d893e5646_44 e
example : tests check_e77d893e5646_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十三条（节选）　经营者违反本条例规定，依照有关法律、法规和规章的规定予以处罚。
处理依据转引核对
-/
def check_0549520b35d8_53 : Rule :=
  ⟨"经营者违反本条例规定", "依照有关法律、法规和规章的规定予以处罚", .refer⟩
theorem rule_0549520b35d8_53 (e : Evidence) :
    inspectCase check_0549520b35d8_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0549520b35d8_53.situation = .yes ∧ e.responseScope check_0549520b35d8_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0549520b35d8_53.branch e = .yes ∧
    e.record check_0549520b35d8_53.branch check_0549520b35d8_53.response = .yes :=
  documented_iff check_0549520b35d8_53 e
example : tests check_0549520b35d8_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十七条（节选）　在活动举行前未能整改合格的，责令暂停举行活动；拒不整改的，责令停止举行活动。
责令事项及前提核对
-/
def check_622b7411ad0a_37 : Rule :=
  ⟨"在活动举行前未能整改合格的", "责令暂停举行活动", .rectify⟩
theorem rule_622b7411ad0a_37 (e : Evidence) :
    inspectCase check_622b7411ad0a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_622b7411ad0a_37.situation = .yes ∧ e.responseScope check_622b7411ad0a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_622b7411ad0a_37.branch e = .yes ∧
    e.record check_622b7411ad0a_37.branch check_622b7411ad0a_37.response = .yes :=
  documented_iff check_622b7411ad0a_37 e
example : tests check_622b7411ad0a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第七十条（节选）　监理单位违反本条例第四十条规定，对违反规定使用建筑材料、建筑构配件和设备的行为未采取措施予以制止或者报告的，责令改正，处二万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_0fff5969e256_70 : Rule :=
  ⟨"监理单位违反本条例第四十条规定，对违反规定使用建筑材料、建筑构配件和设备的行为未采取措施予以制止或者报告的", "责令改正，处二万元以上三万元以下罚款", .rectify⟩
theorem rule_0fff5969e256_70 (e : Evidence) :
    inspectCase check_0fff5969e256_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fff5969e256_70.situation = .yes ∧ e.responseScope check_0fff5969e256_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fff5969e256_70.branch e = .yes ∧
    e.record check_0fff5969e256_70.branch check_0fff5969e256_70.response = .yes :=
  documented_iff check_0fff5969e256_70 e
example : tests check_0fff5969e256_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第八十一条（节选）　其他违反本条例规定的行为，依照法律、法规的有关规定给予处罚。
处理依据转引核对
-/
def check_0fff5969e256_81 : Rule :=
  ⟨"其他违反本条例规定的行为", "依照法律、法规的有关规定给予处罚", .refer⟩
theorem rule_0fff5969e256_81 (e : Evidence) :
    inspectCase check_0fff5969e256_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fff5969e256_81.situation = .yes ∧ e.responseScope check_0fff5969e256_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fff5969e256_81.branch e = .yes ∧
    e.record check_0fff5969e256_81.branch check_0fff5969e256_81.response = .yes :=
  documented_iff check_0fff5969e256_81 e
example : tests check_0fff5969e256_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二十八条（节选）　违反本条例第十二条规定进行农产品生产活动的，由市场监管部门依照有关法律法规规定处罚。
处罚条件及认定核对
-/
def check_cff8faa8eba1_28 : Rule :=
  ⟨"违反本条例第十二条规定进行农产品生产活动的", "由市场监管部门依照有关法律法规规定处罚", .impose⟩
theorem rule_cff8faa8eba1_28 (e : Evidence) :
    inspectCase check_cff8faa8eba1_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cff8faa8eba1_28.situation = .yes ∧ e.responseScope check_cff8faa8eba1_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cff8faa8eba1_28.branch e = .yes ∧
    e.record check_cff8faa8eba1_28.branch check_cff8faa8eba1_28.response = .yes :=
  documented_iff check_cff8faa8eba1_28 e
example : tests check_cff8faa8eba1_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
