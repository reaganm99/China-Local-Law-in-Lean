import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十四条（节选）　学校接收确有困难的，由居住地县（市、区）人民政府教育行政部门按照相对就近入学原则统筹安排在公办学校就读。
明示前提的承办核对
-/
def check_98ff8c4e68c3_14 : Rule :=
  ⟨"学校接收确有困难的", .ifCase, "居住地县（市、区）人民政府教育行政部门按照相对就近入学原则统筹安排在公办学校就读"⟩
theorem rule_98ff8c4e68c3_14 (e : Evidence) :
    review check_98ff8c4e68c3_14 e = .recorded ↔ e.scope check_98ff8c4e68c3_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_98ff8c4e68c3_14 e = .yes ∧ e.office check_98ff8c4e68c3_14.handling = .yes ∧
      e.action check_98ff8c4e68c3_14.handling = .yes :=
  recorded_iff check_98ff8c4e68c3_14 e
example : tests check_98ff8c4e68c3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十一条（节选）　在每届省人民代表大会第一次会议上，由计划预算审查委员会依照本规则的有关规定，审查国民经济和社会发展计划以及财政预算，并根据各代表团的审查意见，向主席团提出审查结果的报告。
明列事项的承办核对
-/
def check_54d1c01650ec_41 : Rule :=
  ⟨"在每届省人民代表大会第一次会议上", .matter, "计划预算审查委员会依照本规则的有关规定，审查国民经济和社会发展计划以及财政预算，并根据各代表团的审查意见，向主席团提出审查结果的报告"⟩
theorem rule_54d1c01650ec_41 (e : Evidence) :
    review check_54d1c01650ec_41 e = .recorded ↔ e.scope check_54d1c01650ec_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_54d1c01650ec_41 e = .yes ∧ e.office check_54d1c01650ec_41.handling = .yes ∧
      e.action check_54d1c01650ec_41.handling = .yes :=
  recorded_iff check_54d1c01650ec_41 e
example : tests check_54d1c01650ec_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十一条（节选）　省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，大会通过。
明列事项的承办核对
-/
def check_54d1c01650ec_51 : Rule :=
  ⟨"省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名，大会通过"⟩
theorem rule_54d1c01650ec_51 (e : Evidence) :
    review check_54d1c01650ec_51 e = .recorded ↔ e.scope check_54d1c01650ec_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_54d1c01650ec_51 e = .yes ∧ e.office check_54d1c01650ec_51.handling = .yes ∧
      e.action check_54d1c01650ec_51.handling = .yes :=
  recorded_iff check_54d1c01650ec_51 e
example : tests check_54d1c01650ec_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第八条（节选）　企业技术改造项目核准、备案手续，由核准机关、备案机关以及其他有关部门统一使用国家投资项目在线审批监管平台办理。
明列事项的承办核对
-/
def check_c5d6378a7c8d_8 : Rule :=
  ⟨"企业技术改造项目核准、备案手续", .matter, "核准机关、备案机关以及其他有关部门统一使用国家投资项目在线审批监管平台办理"⟩
theorem rule_c5d6378a7c8d_8 (e : Evidence) :
    review check_c5d6378a7c8d_8 e = .recorded ↔ e.scope check_c5d6378a7c8d_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c5d6378a7c8d_8 e = .yes ∧ e.office check_c5d6378a7c8d_8.handling = .yes ∧
      e.action check_c5d6378a7c8d_8.handling = .yes :=
  recorded_iff check_c5d6378a7c8d_8 e
example : tests check_c5d6378a7c8d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第四条（节选）　乡（镇）集体经济组织不健全的，由乡（镇）人民政府指定的机构负责管理。
明示前提的承办核对
-/
def check_d4b877a29718_4 : Rule :=
  ⟨"乡（镇）集体经济组织不健全的", .ifCase, "乡（镇）人民政府指定的机构负责管理"⟩
theorem rule_d4b877a29718_4 (e : Evidence) :
    review check_d4b877a29718_4 e = .recorded ↔ e.scope check_d4b877a29718_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d4b877a29718_4 e = .yes ∧ e.office check_d4b877a29718_4.handling = .yes ∧
      e.action check_d4b877a29718_4.handling = .yes :=
  recorded_iff check_d4b877a29718_4 e
example : tests check_d4b877a29718_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十九条（节选）　因南水北调工程建设的跨河（渠）交通桥、生产桥和输变电线路等非水利工程设施，由所在地设区的市、县（市、区）人民政府明确管理主体，落实管理责任。
明列事项的承办核对
-/
def check_fc34e37477a7_49 : Rule :=
  ⟨"因南水北调工程建设的跨河（渠）交通桥、生产桥和输变电线路等非水利工程设施", .matter, "所在地设区的市、县（市、区）人民政府明确管理主体，落实管理责任"⟩
theorem rule_fc34e37477a7_49 (e : Evidence) :
    review check_fc34e37477a7_49 e = .recorded ↔ e.scope check_fc34e37477a7_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fc34e37477a7_49 e = .yes ∧ e.office check_fc34e37477a7_49.handling = .yes ∧
      e.action check_fc34e37477a7_49.handling = .yes :=
  recorded_iff check_fc34e37477a7_49 e
example : tests check_fc34e37477a7_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十一条（节选）　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿。
明列事项的承办核对
-/
def check_0a3ad8d73c99_31 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议", .matter, "法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿"⟩
theorem rule_0a3ad8d73c99_31 (e : Evidence) :
    review check_0a3ad8d73c99_31 e = .recorded ↔ e.scope check_0a3ad8d73c99_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a3ad8d73c99_31 e = .yes ∧ e.office check_0a3ad8d73c99_31.handling = .yes ∧
      e.action check_0a3ad8d73c99_31.handling = .yes :=
  recorded_iff check_0a3ad8d73c99_31 e
example : tests check_0a3ad8d73c99_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十一条（节选）　调查委员会的组成人员，由主席团在本级人民代表大会代表中提名，提请大会全体会议通过。
明列事项的承办核对
-/
def check_23bea56af515_21 : Rule :=
  ⟨"调查委员会的组成人员", .matter, "主席团在本级人民代表大会代表中提名，提请大会全体会议通过"⟩
theorem rule_23bea56af515_21 (e : Evidence) :
    review check_23bea56af515_21 e = .recorded ↔ e.scope check_23bea56af515_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_23bea56af515_21 e = .yes ∧ e.office check_23bea56af515_21.handling = .yes ∧
      e.action check_23bea56af515_21.handling = .yes :=
  recorded_iff check_23bea56af515_21 e
example : tests check_23bea56af515_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第六十三条（节选）　省、设区的市的人民代表大会代表暂时停止执行代表职务和在任期内恢复执行代表职务，由该级人民代表大会常务委员会书面通知代表的原选举单位和代表本人。
明列事项的承办核对
-/
def check_23bea56af515_63 : Rule :=
  ⟨"省、设区的市的人民代表大会代表暂时停止执行代表职务和在任期内恢复执行代表职务", .matter, "该级人民代表大会常务委员会书面通知代表的原选举单位和代表本人"⟩
theorem rule_23bea56af515_63 (e : Evidence) :
    review check_23bea56af515_63 e = .recorded ↔ e.scope check_23bea56af515_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_23bea56af515_63 e = .yes ∧ e.office check_23bea56af515_63.handling = .yes ∧
      e.action check_23bea56af515_63.handling = .yes :=
  recorded_iff check_23bea56af515_63 e
example : tests check_23bea56af515_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十六条（节选）　国有土地租赁，按照本办法第二十四条规定的权限经批准后，由市、县人民政府土地行政主管部门与土地使用者签订租赁合同。
所列节点之后的承办核对
-/
def check_feb9c044a4c4_36 : Rule :=
  ⟨"国有土地租赁，按照本办法第二十四条规定的权限经批准后", .later, "市、县人民政府土地行政主管部门与土地使用者签订租赁合同"⟩
theorem rule_feb9c044a4c4_36 (e : Evidence) :
    review check_feb9c044a4c4_36 e = .recorded ↔ e.scope check_feb9c044a4c4_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_feb9c044a4c4_36 e = .yes ∧ e.office check_feb9c044a4c4_36.handling = .yes ∧
      e.action check_feb9c044a4c4_36.handling = .yes :=
  recorded_iff check_feb9c044a4c4_36 e
example : tests check_feb9c044a4c4_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第三条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处、乡镇人民政府提出，报县（市、区）人民政府批准。
明列事项的承办核对
-/
def check_4af06e34dada_3 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "街道办事处、乡镇人民政府提出，报县（市、区）人民政府批准"⟩
theorem rule_4af06e34dada_3 (e : Evidence) :
    review check_4af06e34dada_3 e = .recorded ↔ e.scope check_4af06e34dada_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4af06e34dada_3 e = .yes ∧ e.office check_4af06e34dada_3.handling = .yes ∧
      e.action check_4af06e34dada_3.handling = .yes :=
  recorded_iff check_4af06e34dada_3 e
example : tests check_4af06e34dada_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十六条（节选）　按照所从事的工种，由管理矿山企业的主管部门或者主管部门委托的有培训能力的矿山企业进行安全技术培训，管理矿山企业的主管部门考核合格，发给资格证书后上岗作业。
明列事项的承办核对
-/
def check_79f283f17670_26 : Rule :=
  ⟨"按照所从事的工种", .matter, "管理矿山企业的主管部门或者主管部门委托的有培训能力的矿山企业进行安全技术培训，管理矿山企业的主管部门考核合格，发给资格证书后上岗作业"⟩
theorem rule_79f283f17670_26 (e : Evidence) :
    review check_79f283f17670_26 e = .recorded ↔ e.scope check_79f283f17670_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_79f283f17670_26 e = .yes ∧ e.office check_79f283f17670_26.handling = .yes ∧
      e.action check_79f283f17670_26.handling = .yes :=
  recorded_iff check_79f283f17670_26 e
example : tests check_79f283f17670_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第八条（节选）　其他河道、河段的规划治导线，由水行政主管部门按照本办法第五条防洪规划编制权限拟定，报本级人民政府批准。
明列事项的承办核对
-/
def check_765f52c60101_8 : Rule :=
  ⟨"其他河道、河段的规划治导线", .matter, "水行政主管部门按照本办法第五条防洪规划编制权限拟定，报本级人民政府批准"⟩
theorem rule_765f52c60101_8 (e : Evidence) :
    review check_765f52c60101_8 e = .recorded ↔ e.scope check_765f52c60101_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_765f52c60101_8 e = .yes ∧ e.office check_765f52c60101_8.handling = .yes ∧
      e.action check_765f52c60101_8.handling = .yes :=
  recorded_iff check_765f52c60101_8 e
example : tests check_765f52c60101_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十二条（节选）　在地方标准制定、实施过程中出现争议的，由省或者设区的市人民政府标准化行政主管部门组织协商解决。
明示前提的承办核对
-/
def check_9a2c971c9263_32 : Rule :=
  ⟨"在地方标准制定、实施过程中出现争议的", .ifCase, "省或者设区的市人民政府标准化行政主管部门组织协商解决"⟩
theorem rule_9a2c971c9263_32 (e : Evidence) :
    review check_9a2c971c9263_32 e = .recorded ↔ e.scope check_9a2c971c9263_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9a2c971c9263_32 e = .yes ∧ e.office check_9a2c971c9263_32.handling = .yes ∧
      e.action check_9a2c971c9263_32.handling = .yes :=
  recorded_iff check_9a2c971c9263_32 e
example : tests check_9a2c971c9263_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第二十三条（节选）　物业服务区域内业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行业主大会职责。
明示前提的承办核对
-/
def check_4a45af942e52_23 : Rule :=
  ⟨"物业服务区域内业主人数较少且经全体业主一致同意决定不成立业主大会的", .ifCase, "全体业主共同履行业主大会职责"⟩
theorem rule_4a45af942e52_23 (e : Evidence) :
    review check_4a45af942e52_23 e = .recorded ↔ e.scope check_4a45af942e52_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4a45af942e52_23 e = .yes ∧ e.office check_4a45af942e52_23.handling = .yes ∧
      e.action check_4a45af942e52_23.handling = .yes :=
  recorded_iff check_4a45af942e52_23 e
example : tests check_4a45af942e52_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十七条（节选）　旧住宅区的范围，由设区的市、县（市、区）人民政府划定。
明列事项的承办核对
-/
def check_4a45af942e52_77 : Rule :=
  ⟨"旧住宅区的范围", .matter, "设区的市、县（市、区）人民政府划定"⟩
theorem rule_4a45af942e52_77 (e : Evidence) :
    review check_4a45af942e52_77 e = .recorded ↔ e.scope check_4a45af942e52_77.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4a45af942e52_77 e = .yes ∧ e.office check_4a45af942e52_77.handling = .yes ∧
      e.action check_4a45af942e52_77.handling = .yes :=
  recorded_iff check_4a45af942e52_77 e
example : tests check_4a45af942e52_77 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第四十条（节选）　车辆通行费的收费标准，由高速公路经营企业提出方案，报省政府交通主管部门会同省物价部门审查批准。
明列事项的承办核对
-/
def check_f7c97ebb36e0_40 : Rule :=
  ⟨"车辆通行费的收费标准", .matter, "高速公路经营企业提出方案，报省政府交通主管部门会同省物价部门审查批准"⟩
theorem rule_f7c97ebb36e0_40 (e : Evidence) :
    review check_f7c97ebb36e0_40 e = .recorded ↔ e.scope check_f7c97ebb36e0_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f7c97ebb36e0_40 e = .yes ∧ e.office check_f7c97ebb36e0_40.handling = .yes ∧
      e.action check_f7c97ebb36e0_40.handling = .yes :=
  recorded_iff check_f7c97ebb36e0_40 e
example : tests check_f7c97ebb36e0_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第四十一条（节选）　高速公路经营企业车辆通行费票据，由省地方税务部门监制管理。
明列事项的承办核对
-/
def check_f7c97ebb36e0_41 : Rule :=
  ⟨"高速公路经营企业车辆通行费票据", .matter, "省地方税务部门监制管理"⟩
theorem rule_f7c97ebb36e0_41 (e : Evidence) :
    review check_f7c97ebb36e0_41 e = .recorded ↔ e.scope check_f7c97ebb36e0_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f7c97ebb36e0_41 e = .yes ∧ e.office check_f7c97ebb36e0_41.handling = .yes ∧
      e.action check_f7c97ebb36e0_41.handling = .yes :=
  recorded_iff check_f7c97ebb36e0_41 e
example : tests check_f7c97ebb36e0_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
