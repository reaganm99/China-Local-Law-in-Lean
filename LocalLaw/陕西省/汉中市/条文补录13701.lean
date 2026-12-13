import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第三十三条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_a28afd057b94_33 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_a28afd057b94_33 (e : Evidence) :
    inspectCase check_a28afd057b94_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a28afd057b94_33.situation = .yes ∧ e.responseScope check_a28afd057b94_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a28afd057b94_33.branch e = .yes ∧
    e.record check_a28afd057b94_33.branch check_a28afd057b94_33.response = .yes :=
  documented_iff check_a28afd057b94_33 e
example : tests check_a28afd057b94_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三十七条（节选）　违反本条例第十二条规定，新建、改建、扩建的公共建筑、商业街区、住宅小区、大（中）型建筑等，未按规定最低数量配建、增建停车场的，由自然资源主管部门依照有关法律、法规处罚，并责令其补建。
责令事项及前提核对
-/
def check_81c89f070323_37 : Rule :=
  ⟨"违反本条例第十二条规定，新建、改建、扩建的公共建筑、商业街区、住宅小区、大（中）型建筑等，未按规定最低数量配建、增建停车场的", "由自然资源主管部门依照有关法律、法规处罚，并责令其补建", .rectify⟩
theorem rule_81c89f070323_37 (e : Evidence) :
    inspectCase check_81c89f070323_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81c89f070323_37.situation = .yes ∧ e.responseScope check_81c89f070323_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81c89f070323_37.branch e = .yes ∧
    e.record check_81c89f070323_37.branch check_81c89f070323_37.response = .yes :=
  documented_iff check_81c89f070323_37 e
example : tests check_81c89f070323_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第二十五条（节选）　非国标的电动三轮车、电动四轮车驾驶人违反道路交通安全法律、法规道路通行规定的，按照同类型机动车违法处罚的规定依法予以处罚。
处理依据转引核对
-/
def check_9a52990f049d_25 : Rule :=
  ⟨"非国标的电动三轮车、电动四轮车驾驶人违反道路交通安全法律、法规道路通行规定的", "按照同类型机动车违法处罚的规定依法予以处罚", .refer⟩
theorem rule_9a52990f049d_25 (e : Evidence) :
    inspectCase check_9a52990f049d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a52990f049d_25.situation = .yes ∧ e.responseScope check_9a52990f049d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a52990f049d_25.branch e = .yes ∧
    e.record check_9a52990f049d_25.branch check_9a52990f049d_25.response = .yes :=
  documented_iff check_9a52990f049d_25 e
example : tests check_9a52990f049d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第二十六条（节选）　市、县、镇人民政府及其有关部门的工作人员在青木川名镇保护过程中，滥用职权、玩忽职守、徇私舞弊的，依法追究责任。
追责前提及认定核对
-/
def check_eba5f5834ae0_26 : Rule :=
  ⟨"市、县、镇人民政府及其有关部门的工作人员在青木川名镇保护过程中，滥用职权、玩忽职守、徇私舞弊的", "依法追究责任", .liability⟩
theorem rule_eba5f5834ae0_26 (e : Evidence) :
    inspectCase check_eba5f5834ae0_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eba5f5834ae0_26.situation = .yes ∧ e.responseScope check_eba5f5834ae0_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eba5f5834ae0_26.branch e = .yes ∧
    e.record check_eba5f5834ae0_26.branch check_eba5f5834ae0_26.response = .yes :=
  documented_iff check_eba5f5834ae0_26 e
example : tests check_eba5f5834ae0_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
