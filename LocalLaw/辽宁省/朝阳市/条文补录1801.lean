import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十七条（节选）　提案人、起草责任单位应当根据年度立法计划，作出法规草案起草时间安排，
依明示要求办理
-/
def check_a4c7a87c16d3_17 : Rule := ⟨"提案人、起草责任单位", .instruction, "根据年度立法计划", "作出法规草案起草时间安排"⟩
theorem rule_a4c7a87c16d3_17 (e : Evidence) :
    review check_a4c7a87c16d3_17 e = .missing ↔ gap check_a4c7a87c16d3_17 e :=
  gap_iff check_a4c7a87c16d3_17 e
example : tests check_a4c7a87c16d3_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第七条（节选）　市、县（市）区供热主管部门应当根据供热专项规划制定供热方案，统筹安排热源建设和管网布局，
依明示要求办理
-/
def check_61d3247671f5_7 : Rule := ⟨"市、县（市）区供热主管部门", .instruction, "根据供热专项规划制定供热方案", "统筹安排热源建设和管网布局"⟩
theorem rule_61d3247671f5_7 (e : Evidence) :
    review check_61d3247671f5_7 e = .missing ↔ gap check_61d3247671f5_7 e :=
  gap_iff check_61d3247671f5_7 e
example : tests check_61d3247671f5_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第八条（节选）　供热主管部门应当根据供热专项规划，统筹安排热源建设和管网布局。
依明示要求办理
-/
def check_61d3247671f5_8 : Rule := ⟨"供热主管部门", .instruction, "根据供热专项规划", "统筹安排热源建设和管网布局"⟩
theorem rule_61d3247671f5_8 (e : Evidence) :
    review check_61d3247671f5_8 e = .missing ↔ gap check_61d3247671f5_8 e :=
  gap_iff check_61d3247671f5_8 e
example : tests check_61d3247671f5_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第二十二条（节选）　实行政府定价的经营性公共停车场，应当按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段的原则，制定科学、合理的收费标准，
依明示要求办理
-/
def check_5464e99e9e12_22 : Rule := ⟨"实行政府定价的经营性公共停车场，", .instruction, "按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段的原则", "制定科学、合理的收费标准"⟩
theorem rule_5464e99e9e12_22 (e : Evidence) :
    review check_5464e99e9e12_22 e = .missing ↔ gap check_5464e99e9e12_22 e :=
  gap_iff check_5464e99e9e12_22 e
example : tests check_5464e99e9e12_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第八条（节选）　户外广告设置专项规划应当按照城市不同区域功能要求，划定户外广告禁设区、严控区、展示区。
依明示要求办理
-/
def check_7f7d1a29a307_8 : Rule := ⟨"户外广告设置专项规划", .instruction, "按照城市不同区域功能要求", "划定户外广告禁设区、严控区、展示区"⟩
theorem rule_7f7d1a29a307_8 (e : Evidence) :
    review check_7f7d1a29a307_8 e = .missing ↔ gap check_7f7d1a29a307_8 e :=
  gap_iff check_7f7d1a29a307_8 e
example : tests check_7f7d1a29a307_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十一条（节选）　市、县（市）区人民政府应当根据本级气象灾害防御规划和本行政区域的实际情况，组织气象主管机构和有关部门依法制定气象灾害应急预案，
根据实际情况办理
-/
def check_5f9258328499_11 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据本级气象灾害防御规划和本行政区域的实际情况", "组织气象主管机构和有关部门依法制定气象灾害应急预案"⟩
theorem rule_5f9258328499_11 (e : Evidence) :
    review check_5f9258328499_11 e = .missing ↔ gap check_5f9258328499_11 e :=
  gap_iff check_5f9258328499_11 e
example : tests check_5f9258328499_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十八条（节选）　市、县（市）区人民政府应当根据气象主管机构所属气象台站提供的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况，及时作出启动相应级别应急预案的决定，
根据实际情况办理
-/
def check_5f9258328499_28 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据气象主管机构所属气象台站提供的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况", "及时作出启动相应级别应急预案的决定"⟩
theorem rule_5f9258328499_28 (e : Evidence) :
    review check_5f9258328499_28 e = .missing ↔ gap check_5f9258328499_28 e :=
  gap_iff check_5f9258328499_28 e
example : tests check_5f9258328499_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
