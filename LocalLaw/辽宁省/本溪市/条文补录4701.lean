import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十条（节选）　市、区人民政府应当根据中心城区山体保护专项规划确定的保护范围设立保护标志或边界标识，标明保护范围和责任单位。
层级履行核对
-/
def check_3672ba66ac04_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据中心城区山体保护专项规划确定的保护范围设立保护标志或边界标识，标明保护范围和责任单位"⟩
theorem rule_3672ba66ac04_10 (e : Evidence) :
    review check_3672ba66ac04_10 e = .differentLevel ↔
    (e check_3672ba66ac04_10).area = .yes ∧ ∃ k, (e check_3672ba66ac04_10).category = some k ∧
      k ∉ check_3672ba66ac04_10.named := other_level_iff check_3672ba66ac04_10 e
example : tests check_3672ba66ac04_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十九条（节选）　市、区人民政府应当按照管辖权限开展山体保护范围内既有建设情况的调查和建档工作，根据山体保护专项规划，对不符合相关规划要求的既有建筑物、构筑物、坟墓以及其它设施采取分类处置措施，组织迁出、拆除。
层级履行核对
-/
def check_3672ba66ac04_19 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照管辖权限开展山体保护范围内既有建设情况的调查和建档工作，根据山体保护专项规划，对不符合相关规划要求的既有建筑物、构筑物、坟墓以及其它设施采取分类处置措施，组织迁出、拆除"⟩
theorem rule_3672ba66ac04_19 (e : Evidence) :
    review check_3672ba66ac04_19 e = .differentLevel ↔
    (e check_3672ba66ac04_19).area = .yes ∧ ∃ k, (e check_3672ba66ac04_19).category = some k ∧
      k ∉ check_3672ba66ac04_19.named := other_level_iff check_3672ba66ac04_19 e
example : tests check_3672ba66ac04_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第七条（节选）　市、县（区）人民政府司法行政部门负责本行政区域内法治宣传教育工作的协调、指导、监督和考核，组织制定法治宣传教育规划、年度计划和普法责任制清单，形成法治宣传教育工作合力。
层级职责核对
-/
def check_8e2d0f0f9375_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "司法行政部门"), false, .assignment, "本行政区域内法治宣传教育工作的协调、指导、监督和考核，组织制定法治宣传教育规划、年度计划和普法责任制清单，形成法治宣传教育工作合力"⟩
theorem rule_8e2d0f0f9375_7 (e : Evidence) :
    review check_8e2d0f0f9375_7 e = .differentLevel ↔
    (e check_8e2d0f0f9375_7).area = .yes ∧ ∃ k, (e check_8e2d0f0f9375_7).category = some k ∧
      k ∉ check_8e2d0f0f9375_7.named := other_level_iff check_8e2d0f0f9375_7 e
example : tests check_8e2d0f0f9375_7 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十七条（节选）　市、县（区）人民政府应当向本级人民代表大会常务委员会专项报告法治宣传教育规划执行情况，督促本级人民政府有关部门和下级人民政府依法履行法治宣传教育职责。
层级履行核对
-/
def check_8e2d0f0f9375_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "向本级人民代表大会常务委员会专项报告法治宣传教育规划执行情况，督促本级人民政府有关部门和下级人民政府依法履行法治宣传教育职责"⟩
theorem rule_8e2d0f0f9375_17 (e : Evidence) :
    review check_8e2d0f0f9375_17 e = .differentLevel ↔
    (e check_8e2d0f0f9375_17).area = .yes ∧ ∃ k, (e check_8e2d0f0f9375_17).category = some k ∧
      k ∉ check_8e2d0f0f9375_17.named := other_level_iff check_8e2d0f0f9375_17 e
example : tests check_8e2d0f0f9375_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十八条（节选）　市、县（区）人民政府及有关部门应当把法治宣传教育纳入法治政府绩效考核以及精神文明建设、平安建设等考核体系评价内容，对在法治宣传教育工作中作出突出贡献或者成绩显著的单位和个人，按照有关规定给予表彰和奖励。
层级履行核对
-/
def check_8e2d0f0f9375_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "把法治宣传教育纳入法治政府绩效考核以及精神文明建设、平安建设等考核体系评价内容，对在法治宣传教育工作中作出突出贡献或者成绩显著的单位和个人，按照有关规定给予表彰和奖励"⟩
theorem rule_8e2d0f0f9375_18 (e : Evidence) :
    review check_8e2d0f0f9375_18 e = .differentLevel ↔
    (e check_8e2d0f0f9375_18).area = .yes ∧ ∃ k, (e check_8e2d0f0f9375_18).category = some k ∧
      k ∉ check_8e2d0f0f9375_18.named := other_level_iff check_8e2d0f0f9375_18 e
example : tests check_8e2d0f0f9375_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十二条（节选）　市、县（区）人民政府应当遵循保护为主、抢救第一、尊重原貌、最小干预的修缮原则，编制本行政区域内红色资源保护实施方案，明确分类、分级、分期、分批保护以及维修维护、环境整治、安全防护等内容。
层级履行核对
-/
def check_1358dffe842e_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "遵循保护为主、抢救第一、尊重原貌、最小干预的修缮原则，编制本行政区域内红色资源保护实施方案，明确分类、分级、分期、分批保护以及维修维护、环境整治、安全防护等内容"⟩
theorem rule_1358dffe842e_12 (e : Evidence) :
    review check_1358dffe842e_12 e = .differentLevel ↔
    (e check_1358dffe842e_12).area = .yes ∧ ∃ k, (e check_1358dffe842e_12).category = some k ∧
      k ∉ check_1358dffe842e_12.named := other_level_iff check_1358dffe842e_12 e
example : tests check_1358dffe842e_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第五条（节选）　市、县人民政府应当将饮用水水源保护纳入国民经济和社会发展规划、加大对饮用水水源保护的投入，合理调整水源保护地区的产业结构，建立健全目标责任制和考核评价机制，加强水源保护宣传教育，增强公众水源保护意识，促进经济建设和水源保护协调发展。
层级履行核对
-/
def check_ddc9b75de941_5 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "将饮用水水源保护纳入国民经济和社会发展规划、加大对饮用水水源保护的投入，合理调整水源保护地区的产业结构，建立健全目标责任制和考核评价机制，加强水源保护宣传教育，增强公众水源保护意识，促进经济建设和水源保护协调发展"⟩
theorem rule_ddc9b75de941_5 (e : Evidence) :
    review check_ddc9b75de941_5 e = .differentLevel ↔
    (e check_ddc9b75de941_5).area = .yes ∧ ∃ k, (e check_ddc9b75de941_5).category = some k ∧
      k ∉ check_ddc9b75de941_5.named := other_level_iff check_ddc9b75de941_5 e
example : tests check_ddc9b75de941_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
