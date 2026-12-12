import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第五条（节选）　市、县（市、区）人民政府应当将人才科技融合发展纳入国民经济和社会发展规划纲要，统筹产业发展、科技创新和人才集聚工作，编制人才科技融合发展的专项规划，加大人才科技投入，对人才科技支出予以优先保障，建立和完善有利于人才科技融合发展的政策制度体系。
层级履行核对
-/
def check_c473d4a755b9_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将人才科技融合发展纳入国民经济和社会发展规划纲要，统筹产业发展、科技创新和人才集聚工作，编制人才科技融合发展的专项规划，加大人才科技投入，对人才科技支出予以优先保障，建立和完善有利于人才科技融合发展的政策制度体系"⟩
theorem rule_c473d4a755b9_5 (e : Evidence) :
    review check_c473d4a755b9_5 e = .differentLevel ↔
    (e check_c473d4a755b9_5).area = .yes ∧ ∃ k, (e check_c473d4a755b9_5).category = some k ∧
      k ∉ check_c473d4a755b9_5.named := other_level_iff check_c473d4a755b9_5 e
example : tests check_c473d4a755b9_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第八条（节选）　市、县（市、区）人民政府应当立足本地既有基础和比较优势，推动产业发展融入全省建设全球先进制造业基地战略布局，提升改造传统产业，培育发展战略性新兴产业，前瞻布局未来产业，聚焦现代化生态经济体系，形成主导产业集群。
层级履行核对
-/
def check_c473d4a755b9_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "立足本地既有基础和比较优势，推动产业发展融入全省建设全球先进制造业基地战略布局，提升改造传统产业，培育发展战略性新兴产业，前瞻布局未来产业，聚焦现代化生态经济体系，形成主导产业集群"⟩
theorem rule_c473d4a755b9_8 (e : Evidence) :
    review check_c473d4a755b9_8 e = .differentLevel ↔
    (e check_c473d4a755b9_8).area = .yes ∧ ∃ k, (e check_c473d4a755b9_8).category = some k ∧
      k ∉ check_c473d4a755b9_8.named := other_level_iff check_c473d4a755b9_8 e
example : tests check_c473d4a755b9_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十六条（节选）　市、县（市、区）人民政府应当开展人才科创平台建设评价工作，对运行成效突出的产业平台、研发平台、公共服务平台适当给予补助或者奖励。
层级履行核对
-/
def check_c473d4a755b9_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "开展人才科创平台建设评价工作，对运行成效突出的产业平台、研发平台、公共服务平台适当给予补助或者奖励"⟩
theorem rule_c473d4a755b9_16 (e : Evidence) :
    review check_c473d4a755b9_16 e = .differentLevel ↔
    (e check_c473d4a755b9_16).area = .yes ∧ ∃ k, (e check_c473d4a755b9_16).category = some k ∧
      k ∉ check_c473d4a755b9_16.named := other_level_iff check_c473d4a755b9_16 e
example : tests check_c473d4a755b9_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当创造有利于企业家健康成长和企业创新发展的环境，鼓励企业加大对人才引育和科技创新的投入，开展常态化的企业经营管理人才培训，建立企业家交流学习合作平台，培养优秀企业家和职业经理人。
层级履行核对
-/
def check_c473d4a755b9_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "创造有利于企业家健康成长和企业创新发展的环境，鼓励企业加大对人才引育和科技创新的投入，开展常态化的企业经营管理人才培训，建立企业家交流学习合作平台，培养优秀企业家和职业经理人"⟩
theorem rule_c473d4a755b9_20 (e : Evidence) :
    review check_c473d4a755b9_20 e = .differentLevel ↔
    (e check_c473d4a755b9_20).area = .yes ∧ ∃ k, (e check_c473d4a755b9_20).category = some k ∧
      k ∉ check_c473d4a755b9_20.named := other_level_iff check_c473d4a755b9_20 e
example : tests check_c473d4a755b9_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当设立犬只收容留检场所，负责收容、留检和处理流浪、被遗弃、因养犬人违反本规定被没收和养犬人自愿送交的犬只。
层级履行核对
-/
def check_839a5fcdf7d8_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立犬只收容留检场所，负责收容、留检和处理流浪、被遗弃、因养犬人违反本规定被没收和养犬人自愿送交的犬只"⟩
theorem rule_839a5fcdf7d8_26 (e : Evidence) :
    review check_839a5fcdf7d8_26 e = .differentLevel ↔
    (e check_839a5fcdf7d8_26).area = .yes ∧ ∃ k, (e check_839a5fcdf7d8_26).category = some k ∧
      k ∉ check_839a5fcdf7d8_26.named := other_level_iff check_839a5fcdf7d8_26 e
example : tests check_839a5fcdf7d8_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当选择水质良好和水量稳定的河流、湖库等建设备用饮用水水源，并根据实际情况，按照饮用水水源保护区的有关规定划定保护范围并实施管理，保障应急状态下的饮用水供应。
层级履行核对
-/
def check_e73df4ca2105_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "选择水质良好和水量稳定的河流、湖库等建设备用饮用水水源，并根据实际情况，按照饮用水水源保护区的有关规定划定保护范围并实施管理，保障应急状态下的饮用水供应"⟩
theorem rule_e73df4ca2105_21 (e : Evidence) :
    review check_e73df4ca2105_21 e = .differentLevel ↔
    (e check_e73df4ca2105_21).area = .yes ∧ ∃ k, (e check_e73df4ca2105_21).category = some k ∧
      k ∉ check_e73df4ca2105_21.named := other_level_iff check_e73df4ca2105_21 e
example : tests check_e73df4ca2105_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
