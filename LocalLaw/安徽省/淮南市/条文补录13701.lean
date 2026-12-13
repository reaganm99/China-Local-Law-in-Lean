import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十四条（节选）　违反本条例第五条第二款、第九条规定的，按照管理权限，由市或县、区人民政府责令其限期改正，对有关责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_e1c557807f48_14 : Rule :=
  ⟨"违反本条例第五条第二款、第九条规定的", "按照管理权限，由市或县、区人民政府责令其限期改正，对有关责任人员依法给予行政处分", .rectify⟩
theorem rule_e1c557807f48_14 (e : Evidence) :
    inspectCase check_e1c557807f48_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e1c557807f48_14.situation = .yes ∧ e.responseScope check_e1c557807f48_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e1c557807f48_14.branch e = .yes ∧
    e.record check_e1c557807f48_14.branch check_e1c557807f48_14.response = .yes :=
  documented_iff check_e1c557807f48_14 e
example : tests check_e1c557807f48_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第十九条（节选）　业主委员会作出的决定违反有关物业管理法律法规的，街道办事处、乡镇人民政府应当责令限期改正或者予以撤销，并在物业管理区域内显著位置通告全体业主，县区住房和城乡建设管理部门应当做好监督指导工作。
责令事项及前提核对
-/
def check_07db8bafcc31_19 : Rule :=
  ⟨"业主委员会作出的决定违反有关物业管理法律法规的", "街道办事处、乡镇人民政府应当责令限期改正或者予以撤销，并在物业管理区域内显著位置通告全体业主，县区住房和城乡建设管理部门应当做好监督指导工作", .rectify⟩
theorem rule_07db8bafcc31_19 (e : Evidence) :
    inspectCase check_07db8bafcc31_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07db8bafcc31_19.situation = .yes ∧ e.responseScope check_07db8bafcc31_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07db8bafcc31_19.branch e = .yes ∧
    e.record check_07db8bafcc31_19.branch check_07db8bafcc31_19.response = .yes :=
  documented_iff check_07db8bafcc31_19 e
example : tests check_07db8bafcc31_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第三十一条（节选）　城乡规划、城乡建设、城市管理行政执法、质量技术监督等管理部门，公园管理单位及其工作人员，在公园规划、建设、保护和管理工作中，不履行监管职责、利用管理职权谋取私利或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法追究其责任。
追责前提及认定核对
-/
def check_418d09fd4e43_31 : Rule :=
  ⟨"城乡规划、城乡建设、城市管理行政执法、质量技术监督等管理部门，公园管理单位及其工作人员，在公园规划、建设、保护和管理工作中，不履行监管职责、利用管理职权谋取私利或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "依法追究其责任", .liability⟩
theorem rule_418d09fd4e43_31 (e : Evidence) :
    inspectCase check_418d09fd4e43_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_418d09fd4e43_31.situation = .yes ∧ e.responseScope check_418d09fd4e43_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_418d09fd4e43_31.branch e = .yes ∧
    e.record check_418d09fd4e43_31.branch check_418d09fd4e43_31.response = .yes :=
  documented_iff check_418d09fd4e43_31 e
example : tests check_418d09fd4e43_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第五十七条（节选）　违反本条例城市管理规定的行为，按照《淮南市城市市容和环境卫生管理条例》《淮南市城市绿化条例》《淮南市市政设施管理条例》《淮南市道路交通安全管理条例》予以处罚。
处理依据转引核对
-/
def check_46977e581c83_57 : Rule :=
  ⟨"违反本条例城市管理规定的行为", "按照《淮南市城市市容和环境卫生管理条例》《淮南市城市绿化条例》《淮南市市政设施管理条例》《淮南市道路交通安全管理条例》予以处罚", .refer⟩
theorem rule_46977e581c83_57 (e : Evidence) :
    inspectCase check_46977e581c83_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46977e581c83_57.situation = .yes ∧ e.responseScope check_46977e581c83_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46977e581c83_57.branch e = .yes ∧
    e.record check_46977e581c83_57.branch check_46977e581c83_57.response = .yes :=
  documented_iff check_46977e581c83_57 e
example : tests check_46977e581c83_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十五条（节选）　违反本条例文明行为促进规定，情节严重的，行政执法部门可以将行政处罚决定告知行为人所在单位或者居民委员会、村民委员会。
处罚条件及认定核对
-/
def check_8331c10064b1_35 : Rule :=
  ⟨"违反本条例文明行为促进规定，情节严重的", "行政执法部门可以将行政处罚决定告知行为人所在单位或者居民委员会、村民委员会", .impose⟩
theorem rule_8331c10064b1_35 (e : Evidence) :
    inspectCase check_8331c10064b1_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8331c10064b1_35.situation = .yes ∧ e.responseScope check_8331c10064b1_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8331c10064b1_35.branch e = .yes ∧
    e.record check_8331c10064b1_35.branch check_8331c10064b1_35.response = .yes :=
  documented_iff check_8331c10064b1_35 e
example : tests check_8331c10064b1_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第二十八条（节选）　爱卫会工作人员、爱国卫生监督管理人员在工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门通报批评，依法给予处分。
处分对象及认定核对
-/
def check_0af7a851c4f7_28 : Rule :=
  ⟨"爱卫会工作人员、爱国卫生监督管理人员在工作中滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门通报批评，依法给予处分", .discipline⟩
theorem rule_0af7a851c4f7_28 (e : Evidence) :
    inspectCase check_0af7a851c4f7_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0af7a851c4f7_28.situation = .yes ∧ e.responseScope check_0af7a851c4f7_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0af7a851c4f7_28.branch e = .yes ∧
    e.record check_0af7a851c4f7_28.branch check_0af7a851c4f7_28.response = .yes :=
  documented_iff check_0af7a851c4f7_28 e
example : tests check_0af7a851c4f7_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
