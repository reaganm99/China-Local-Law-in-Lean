import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五十条（节选）　违反本条例的其他规定，规划、绿线、园林绿化、治安、环保、环卫、文物、特种设备设施等有关法律、法规已规定法律责任的，按照相关规定处理。
明示条件分句·处理依据转引核对
-/
def check_91a3e2e534f7_50 : Rule :=
  ⟨"违反本条例的其他规定，规划、绿线、园林绿化、治安、环保、环卫、文物、特种设备设施等有关法律、法规已规定法律责任的", "按照相关规定处理", .refer⟩
theorem rule_91a3e2e534f7_50 (e : Evidence) :
    inspectCase check_91a3e2e534f7_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91a3e2e534f7_50.situation = .yes ∧ e.responseScope check_91a3e2e534f7_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91a3e2e534f7_50.branch e = .yes ∧
    e.record check_91a3e2e534f7_50.branch check_91a3e2e534f7_50.response = .yes :=
  documented_iff check_91a3e2e534f7_50 e
example : tests check_91a3e2e534f7_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第三十八条（节选）　本条例规定的违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_46551f9efa12_38 : Rule :=
  ⟨"本条例规定的违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_46551f9efa12_38 (e : Evidence) :
    inspectCase check_46551f9efa12_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46551f9efa12_38.situation = .yes ∧ e.responseScope check_46551f9efa12_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46551f9efa12_38.branch e = .yes ∧
    e.record check_46551f9efa12_38.branch check_46551f9efa12_38.response = .yes :=
  documented_iff check_46551f9efa12_38 e
example : tests check_46551f9efa12_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第四十三条（节选）　违反本条例规定，在重点管理区内养犬未经登记或者未办理养犬登记延续手续的，由公安机关责令限期改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_46551f9efa12_43 : Rule :=
  ⟨"违反本条例规定，在重点管理区内养犬未经登记或者未办理养犬登记延续手续的", "由公安机关责令限期改正，给予警告", .impose⟩
theorem rule_46551f9efa12_43 (e : Evidence) :
    inspectCase check_46551f9efa12_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46551f9efa12_43.situation = .yes ∧ e.responseScope check_46551f9efa12_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46551f9efa12_43.branch e = .yes ∧
    e.record check_46551f9efa12_43.branch check_46551f9efa12_43.response = .yes :=
  documented_iff check_46551f9efa12_43 e
example : tests check_46551f9efa12_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第四十四条（节选）　违反本条例规定，未办理养犬登记变更手续的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_46551f9efa12_44 : Rule :=
  ⟨"违反本条例规定，未办理养犬登记变更手续的", "由公安机关责令限期改正", .rectify⟩
theorem rule_46551f9efa12_44 (e : Evidence) :
    inspectCase check_46551f9efa12_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46551f9efa12_44.situation = .yes ∧ e.responseScope check_46551f9efa12_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46551f9efa12_44.branch e = .yes ∧
    e.record check_46551f9efa12_44.branch check_46551f9efa12_44.response = .yes :=
  documented_iff check_46551f9efa12_44 e
example : tests check_46551f9efa12_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十条（节选）　违反本条例规定，发生突发事件时未依法履行相关应急责任，不采取应急措施以及不配合供水、排水管制的，由水行政主管部门责令改正，处五千元以上三万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e7d249ff2f7c_80 : Rule :=
  ⟨"违反本条例规定，发生突发事件时未依法履行相关应急责任，不采取应急措施以及不配合供水、排水管制的", "由水行政主管部门责令改正，处五千元以上三万元以下罚款", .impose⟩
theorem rule_e7d249ff2f7c_80 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_80.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_80.branch e = .yes ∧
    e.record check_e7d249ff2f7c_80.branch check_e7d249ff2f7c_80.response = .yes :=
  documented_iff check_e7d249ff2f7c_80 e
example : tests check_e7d249ff2f7c_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十二条（节选）　本条例规定的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_e7d249ff2f7c_82 : Rule :=
  ⟨"本条例规定的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_e7d249ff2f7c_82 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_82.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_82.branch e = .yes ∧
    e.record check_e7d249ff2f7c_82.branch check_e7d249ff2f7c_82.response = .yes :=
  documented_iff check_e7d249ff2f7c_82 e
example : tests check_e7d249ff2f7c_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第四十条（节选）　经营者违反本条例后拒不接受处罚的，市公交客运管理机构可以暂扣其车辆运营证等相关证件，签发待理证，等接受处罚后交还。
明示条件分句·处罚条件及认定核对
-/
def check_11d0d8697cc2_40 : Rule :=
  ⟨"经营者违反本条例后拒不接受处罚的", "市公交客运管理机构可以暂扣其车辆运营证等相关证件，签发待理证，等接受处罚后交还", .impose⟩
theorem rule_11d0d8697cc2_40 (e : Evidence) :
    inspectCase check_11d0d8697cc2_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11d0d8697cc2_40.situation = .yes ∧ e.responseScope check_11d0d8697cc2_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11d0d8697cc2_40.branch e = .yes ∧
    e.record check_11d0d8697cc2_40.branch check_11d0d8697cc2_40.response = .yes :=
  documented_iff check_11d0d8697cc2_40 e
example : tests check_11d0d8697cc2_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第二十四条（节选）　本条例规定的违法行为，依法决定由综合行政执法部门或者镇人民政府、街道办事处实施处罚的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_53b99561f587_24 : Rule :=
  ⟨"本条例规定的违法行为，依法决定由综合行政执法部门或者镇人民政府、街道办事处实施处罚的", "从其规定", .refer⟩
theorem rule_53b99561f587_24 (e : Evidence) :
    inspectCase check_53b99561f587_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53b99561f587_24.situation = .yes ∧ e.responseScope check_53b99561f587_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53b99561f587_24.branch e = .yes ∧
    e.record check_53b99561f587_24.branch check_53b99561f587_24.response = .yes :=
  documented_iff check_53b99561f587_24 e
example : tests check_53b99561f587_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三十四条（节选）　违反本办法规定，对建筑施工或者贮存易产生扬尘的物料未采取有效防尘措施受到罚款处罚，被责令改正，拒不改正的，综合行政执法部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
明示条件分句·处罚条件及认定核对
-/
def check_11e05a88ce23_34 : Rule :=
  ⟨"违反本办法规定，对建筑施工或者贮存易产生扬尘的物料未采取有效防尘措施受到罚款处罚，被责令改正，拒不改正的", "综合行政执法部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .impose⟩
theorem rule_11e05a88ce23_34 (e : Evidence) :
    inspectCase check_11e05a88ce23_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11e05a88ce23_34.situation = .yes ∧ e.responseScope check_11e05a88ce23_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11e05a88ce23_34.branch e = .yes ∧
    e.record check_11e05a88ce23_34.branch check_11e05a88ce23_34.response = .yes :=
  documented_iff check_11e05a88ce23_34 e
example : tests check_11e05a88ce23_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第二十七条（节选）　本条例规定的违法行为，依法决定由综合行政执法部门或者镇人民政府、街道办事处实施处罚的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_12485d76007f_27 : Rule :=
  ⟨"本条例规定的违法行为，依法决定由综合行政执法部门或者镇人民政府、街道办事处实施处罚的", "从其规定", .refer⟩
theorem rule_12485d76007f_27 (e : Evidence) :
    inspectCase check_12485d76007f_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12485d76007f_27.situation = .yes ∧ e.responseScope check_12485d76007f_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12485d76007f_27.branch e = .yes ∧
    e.record check_12485d76007f_27.branch check_12485d76007f_27.response = .yes :=
  documented_iff check_12485d76007f_27 e
example : tests check_12485d76007f_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
