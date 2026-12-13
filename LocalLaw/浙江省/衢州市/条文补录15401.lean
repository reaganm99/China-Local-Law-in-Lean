import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第十七条（节选）　革除滥食野生动物陋习，全面禁止食用下列野生动物：（一）国家重点保护的陆生、水生野生动物和浙江省重点保护的陆生野生动物；（二）国务院野生动物保护主管部门公布的有重要生态、科学、社会价值的陆生野生动物；（三）浙江省一般保护的陆生野生动物；（四）其他陆生野生动物。
连续编号分项核对·列举禁令的行为命中
-/
def check_96feec3a0e45_17 : Rule :=
  ⟨"革除滥食野生动物陋习，全面禁止食用下列野生动物：", .prohibited, ["国家重点保护的陆生、水生野生动物和浙江省重点保护的陆生野生动物", "国务院野生动物保护主管部门公布的有重要生态、科学、社会价值的陆生野生动物", "浙江省一般保护的陆生野生动物", "其他陆生野生动物"]⟩
theorem rule_96feec3a0e45_17 (e : Evidence) :
    confirmed check_96feec3a0e45_17 e = true ↔ e.sameCase = true ∧ e.common check_96feec3a0e45_17.head = .yes ∧
      (∃ s ∈ check_96feec3a0e45_17.items, matched check_96feec3a0e45_17 e s = true) ∧
      (requiresAll check_96feec3a0e45_17.mode = true → ∀ s ∈ check_96feec3a0e45_17.items, accounted check_96feec3a0e45_17 e s = true) :=
  confirmed_iff check_96feec3a0e45_17 e
set_option maxRecDepth 4096 in
example : tests check_96feec3a0e45_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第十二条（节选）　建设项目应当按照下列要求开展海绵城市设施建设：（一）建筑与小区建设因地制宜采取屋顶绿化、雨水花园、下沉式绿地，配套建设雨水收集利用设施，提高雨水积存、滞蓄和利用能力；（二）道路、广场和停车场采用透水铺装、生物滞留、雨水调蓄等设施，增强雨水消纳能力；（三）城市公园和绿地建设统筹考虑周边雨水消纳，因地制宜采用雨水花园、下沉式绿地、雨水湿地等设施，增强公园和绿地系统城市海绵体功能，提升周边区域雨水滞蓄能力；（四）城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力；（五）海绵城市设施建设的其他要求。
连续编号分项核对·列举事项的分项归属
-/
def check_bf81089d071e_12 : Rule :=
  ⟨"建设项目应当按照下列要求开展海绵城市设施建设：", .candidate, ["建筑与小区建设因地制宜采取屋顶绿化、雨水花园、下沉式绿地，配套建设雨水收集利用设施，提高雨水积存、滞蓄和利用能力", "道路、广场和停车场采用透水铺装、生物滞留、雨水调蓄等设施，增强雨水消纳能力", "城市公园和绿地建设统筹考虑周边雨水消纳，因地制宜采用雨水花园、下沉式绿地、雨水湿地等设施，增强公园和绿地系统城市海绵体功能，提升周边区域雨水滞蓄能力", "城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力", "海绵城市设施建设的其他要求"]⟩
theorem rule_bf81089d071e_12 (e : Evidence) :
    confirmed check_bf81089d071e_12 e = true ↔ e.sameCase = true ∧ e.common check_bf81089d071e_12.head = .yes ∧
      (∃ s ∈ check_bf81089d071e_12.items, matched check_bf81089d071e_12 e s = true) ∧
      (requiresAll check_bf81089d071e_12.mode = true → ∀ s ∈ check_bf81089d071e_12.items, accounted check_bf81089d071e_12 e s = true) :=
  confirmed_iff check_bf81089d071e_12 e
set_option maxRecDepth 4096 in
example : tests check_bf81089d071e_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第二十三条（节选）　下列数据由项目建设单位依法向碳账户提供：（一）项目节能审查后的能效碳效水平等承诺数据；（二）项目试生产阶段的能效碳效验收报告数据；（三）项目建成投产后的能源计量器具监测数据。
连续编号分项核对·列举事项的分项归属
-/
def check_4d16a80d1738_23 : Rule :=
  ⟨"下列数据由项目建设单位依法向碳账户提供：", .candidate, ["项目节能审查后的能效碳效水平等承诺数据", "项目试生产阶段的能效碳效验收报告数据", "项目建成投产后的能源计量器具监测数据"]⟩
theorem rule_4d16a80d1738_23 (e : Evidence) :
    confirmed check_4d16a80d1738_23 e = true ↔ e.sameCase = true ∧ e.common check_4d16a80d1738_23.head = .yes ∧
      (∃ s ∈ check_4d16a80d1738_23.items, matched check_4d16a80d1738_23 e s = true) ∧
      (requiresAll check_4d16a80d1738_23.mode = true → ∀ s ∈ check_4d16a80d1738_23.items, accounted check_4d16a80d1738_23 e s = true) :=
  confirmed_iff check_4d16a80d1738_23 e
set_option maxRecDepth 4096 in
example : tests check_4d16a80d1738_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
