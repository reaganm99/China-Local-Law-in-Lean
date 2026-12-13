import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第三十二条（节选）　违反本条例第二十一条的规定，未经批准或者超越批准期限占用城市绿地的，由综合行政执法部门责令限期退还，恢复原状，可以按占用面积每平方米一百元以上二百元以下并处罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_5beb8b9688e2_32 : Rule :=
  ⟨"违反本条例第二十一条的规定，未经批准或者超越批准期限占用城市绿地的", "由综合行政执法部门责令限期退还，恢复原状，可以按占用面积每平方米一百元以上二百元以下并处罚款", .rectify⟩
theorem rule_5beb8b9688e2_32 (e : Evidence) :
    inspectCase check_5beb8b9688e2_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5beb8b9688e2_32.situation = .yes ∧ e.responseScope check_5beb8b9688e2_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5beb8b9688e2_32.branch e = .yes ∧
    e.record check_5beb8b9688e2_32.branch check_5beb8b9688e2_32.response = .yes :=
  documented_iff check_5beb8b9688e2_32 e
example : tests check_5beb8b9688e2_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十七条（节选）　民宿有关监督管理部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_81b656b923e3_27 : Rule :=
  ⟨"民宿有关监督管理部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_81b656b923e3_27 (e : Evidence) :
    inspectCase check_81b656b923e3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81b656b923e3_27.situation = .yes ∧ e.responseScope check_81b656b923e3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81b656b923e3_27.branch e = .yes ∧
    e.record check_81b656b923e3_27.branch check_81b656b923e3_27.response = .yes :=
  documented_iff check_81b656b923e3_27 e
example : tests check_81b656b923e3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第二十二条（节选）　违反本条例第七条规定，非经依法批准，在禁止开采区开采矿产资源的，由县（区）人民政府矿产资源行政主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处违法所得百分之五十以下的罚款；对违法开采矿产资源的采矿设备，责令限期拆除；拒不停止开采，造成矿产资源严重破坏，构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_acc68d3d4573_22 : Rule :=
  ⟨"违反本条例第七条规定，非经依法批准，在禁止开采区开采矿产资源的", "由县（区）人民政府矿产资源行政主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处违法所得百分之五十以下的罚款", .rectify⟩
theorem rule_acc68d3d4573_22 (e : Evidence) :
    inspectCase check_acc68d3d4573_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_acc68d3d4573_22.situation = .yes ∧ e.responseScope check_acc68d3d4573_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_acc68d3d4573_22.branch e = .yes ∧
    e.record check_acc68d3d4573_22.branch check_acc68d3d4573_22.response = .yes :=
  documented_iff check_acc68d3d4573_22 e
example : tests check_acc68d3d4573_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第三十三条（节选）　违反本条例第二十一条的规定，在重点历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施,破坏重点历史文化街区传统格局和历史风貌或者危及重点历史文化街区核心保护范围内的建筑安全的，由市、县人民政府城乡规划主管部门依照《中华人民共和国城乡规划法》的规定予以处罚。
处罚条件及认定核对
-/
def check_8ac48433caf4_33 : Rule :=
  ⟨"违反本条例第二十一条的规定，在重点历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施,破坏重点历史文化街区传统格局和历史风貌或者危及重点历史文化街区核心保护范围内的建筑安全的", "由市、县人民政府城乡规划主管部门依照《中华人民共和国城乡规划法》的规定予以处罚", .impose⟩
theorem rule_8ac48433caf4_33 (e : Evidence) :
    inspectCase check_8ac48433caf4_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ac48433caf4_33.situation = .yes ∧ e.responseScope check_8ac48433caf4_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ac48433caf4_33.branch e = .yes ∧
    e.record check_8ac48433caf4_33.branch check_8ac48433caf4_33.response = .yes :=
  documented_iff check_8ac48433caf4_33 e
example : tests check_8ac48433caf4_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
