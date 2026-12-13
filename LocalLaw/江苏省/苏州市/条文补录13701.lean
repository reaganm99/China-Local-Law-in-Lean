import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二十三条（节选）　违反本条例第十五条第（四）项规定的，由园林主管部门会同有关部门予以制止，责令改正；造成损失的，对有关责任人处以损失金额一至三倍的罚款。
责令事项及前提核对
-/
def check_86ca08137400_23 : Rule :=
  ⟨"违反本条例第十五条第（四）项规定的", "由园林主管部门会同有关部门予以制止，责令改正", .rectify⟩
theorem rule_86ca08137400_23 (e : Evidence) :
    inspectCase check_86ca08137400_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86ca08137400_23.situation = .yes ∧ e.responseScope check_86ca08137400_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86ca08137400_23.branch e = .yes ∧
    e.record check_86ca08137400_23.branch check_86ca08137400_23.response = .yes :=
  documented_iff check_86ca08137400_23 e
example : tests check_86ca08137400_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二十五条（节选）　违反本条例第十九条规定的，责令改正；造成损失的，对直接责任人处以损失金额一至三倍的罚款。
责令事项及前提核对
-/
def check_86ca08137400_25 : Rule :=
  ⟨"违反本条例第十九条规定的", "责令改正", .rectify⟩
theorem rule_86ca08137400_25 (e : Evidence) :
    inspectCase check_86ca08137400_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86ca08137400_25.situation = .yes ∧ e.responseScope check_86ca08137400_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86ca08137400_25.branch e = .yes ∧
    e.record check_86ca08137400_25.branch check_86ca08137400_25.response = .yes :=
  documented_iff check_86ca08137400_25 e
example : tests check_86ca08137400_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十六条（节选）　专业技术人员所在单位违反本条例第十二条第（二）项规定的，由人事行政主管部门对主要负责人和其他直接责任人员进行批评教育，并责令限期改正。
责令事项及前提核对
-/
def check_2a212e78adea_16 : Rule :=
  ⟨"专业技术人员所在单位违反本条例第十二条第（二）项规定的", "由人事行政主管部门对主要负责人和其他直接责任人员进行批评教育，并责令限期改正", .rectify⟩
theorem rule_2a212e78adea_16 (e : Evidence) :
    inspectCase check_2a212e78adea_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a212e78adea_16.situation = .yes ∧ e.responseScope check_2a212e78adea_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a212e78adea_16.branch e = .yes ∧
    e.record check_2a212e78adea_16.branch check_2a212e78adea_16.response = .yes :=
  documented_iff check_2a212e78adea_16 e
example : tests check_2a212e78adea_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十五条（节选）　违反本条例规定的行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_c99da1dd989b_35 : Rule :=
  ⟨"违反本条例规定的行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_c99da1dd989b_35 (e : Evidence) :
    inspectCase check_c99da1dd989b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c99da1dd989b_35.situation = .yes ∧ e.responseScope check_c99da1dd989b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c99da1dd989b_35.branch e = .yes ∧
    e.record check_c99da1dd989b_35.branch check_c99da1dd989b_35.response = .yes :=
  documented_iff check_c99da1dd989b_35 e
example : tests check_c99da1dd989b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第五十五条（节选）　机动车驾驶人在设置禁止停车标志标线的区域停车的，按照违反禁令标志、禁止标线的规定处罚。
处理依据转引核对
-/
def check_8c99fac24514_55 : Rule :=
  ⟨"机动车驾驶人在设置禁止停车标志标线的区域停车的", "按照违反禁令标志、禁止标线的规定处罚", .refer⟩
theorem rule_8c99fac24514_55 (e : Evidence) :
    inspectCase check_8c99fac24514_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c99fac24514_55.situation = .yes ∧ e.responseScope check_8c99fac24514_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c99fac24514_55.branch e = .yes ∧
    e.record check_8c99fac24514_55.branch check_8c99fac24514_55.response = .yes :=
  documented_iff check_8c99fac24514_55 e
example : tests check_8c99fac24514_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
