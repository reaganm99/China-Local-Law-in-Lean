import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当根据仰韶文化遗址的保护等级制定保护工作应急预案。
层级履行核对
-/
def check_249386732b22_21 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据仰韶文化遗址的保护等级制定保护工作应急预案"⟩
theorem rule_249386732b22_21 (e : Evidence) :
    review check_249386732b22_21 e = .differentLevel ↔
    (e check_249386732b22_21).area = .yes ∧ ∃ k, (e check_249386732b22_21).category = some k ∧
      k ∉ check_249386732b22_21.named := other_level_iff check_249386732b22_21 e
example : tests check_249386732b22_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第八条（节选）　市、县（市、区）人民政府应当不断加强环境卫生法律、法规和科学知识的宣传教育，增强市民自觉维护环境卫生的意识。
层级履行核对
-/
def check_82213b7c4ea9_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "不断加强环境卫生法律、法规和科学知识的宣传教育，增强市民自觉维护环境卫生的意识"⟩
theorem rule_82213b7c4ea9_8 (e : Evidence) :
    review check_82213b7c4ea9_8 e = .differentLevel ↔
    (e check_82213b7c4ea9_8).area = .yes ∧ ∃ k, (e check_82213b7c4ea9_8).category = some k ∧
      k ∉ check_82213b7c4ea9_8.named := other_level_iff check_82213b7c4ea9_8 e
example : tests check_82213b7c4ea9_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十九条（节选）　市、县（市、区）人民政府应当采取有效措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，鼓励、支持采取清洁低碳能源、集中供热替代等措施防治燃用散煤造成大气污染。
层级履行核对
-/
def check_6706978b09b5_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取有效措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，鼓励、支持采取清洁低碳能源、集中供热替代等措施防治燃用散煤造成大气污染"⟩
theorem rule_6706978b09b5_19 (e : Evidence) :
    review check_6706978b09b5_19 e = .differentLevel ↔
    (e check_6706978b09b5_19).area = .yes ∧ ∃ k, (e check_6706978b09b5_19).category = some k ∧
      k ∉ check_6706978b09b5_19.named := other_level_iff check_6706978b09b5_19 e
example : tests check_6706978b09b5_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当转变农业发展方式，将农业结构调整与农田生态建设相结合，引导城镇周边种植优质林果花卉等经济作物，建设生态涵养区，形成绿色保护圈，减少农田耕作、换茬过程中的扬尘污染。
层级履行核对
-/
def check_6706978b09b5_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "转变农业发展方式，将农业结构调整与农田生态建设相结合，引导城镇周边种植优质林果花卉等经济作物，建设生态涵养区，形成绿色保护圈，减少农田耕作、换茬过程中的扬尘污染"⟩
theorem rule_6706978b09b5_35 (e : Evidence) :
    review check_6706978b09b5_35 e = .differentLevel ↔
    (e check_6706978b09b5_35).area = .yes ∧ ∃ k, (e check_6706978b09b5_35).category = some k ∧
      k ∉ check_6706978b09b5_35.named := other_level_iff check_6706978b09b5_35 e
example : tests check_6706978b09b5_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第八条（节选）　市、县（市）、区人民政府有关部门应当对在居家社区养老服务工作中成绩显著的组织、家庭或者个人，按照国家和本省有关规定给予表彰或者奖励。
层级履行核对
-/
def check_5af196fa6a08_8 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "对在居家社区养老服务工作中成绩显著的组织、家庭或者个人，按照国家和本省有关规定给予表彰或者奖励"⟩
theorem rule_5af196fa6a08_8 (e : Evidence) :
    review check_5af196fa6a08_8 e = .differentLevel ↔
    (e check_5af196fa6a08_8).area = .yes ∧ ∃ k, (e check_5af196fa6a08_8).category = some k ∧
      k ∉ check_5af196fa6a08_8.named := other_level_iff check_5af196fa6a08_8 e
example : tests check_5af196fa6a08_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十四条（节选）　县（市、区）人民政府自然资源主管部门负责监督、指导责任单位实施山体修复治理方案，并会同有关部门进行竣工验收。
层级职责核对
-/
def check_1f33dbecf7bf_24 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "自然资源主管部门"), false, .assignment, "监督、指导责任单位实施山体修复治理方案，并会同有关部门进行竣工验收"⟩
theorem rule_1f33dbecf7bf_24 (e : Evidence) :
    review check_1f33dbecf7bf_24 e = .differentLevel ↔
    (e check_1f33dbecf7bf_24).area = .yes ∧ ∃ k, (e check_1f33dbecf7bf_24).category = some k ∧
      k ∉ check_1f33dbecf7bf_24.named := other_level_iff check_1f33dbecf7bf_24 e
example : tests check_1f33dbecf7bf_24 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当明确山体保护的计划、目标、任务和措施，定期对山体保护专项规划实施情况以及山体资源保护状况进行监督检查，每年向同级人民代表大会或者其常务委员会报告山体保护情况，依法接受监督。
层级履行核对
-/
def check_1f33dbecf7bf_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "明确山体保护的计划、目标、任务和措施，定期对山体保护专项规划实施情况以及山体资源保护状况进行监督检查，每年向同级人民代表大会或者其常务委员会报告山体保护情况，依法接受监督"⟩
theorem rule_1f33dbecf7bf_27 (e : Evidence) :
    review check_1f33dbecf7bf_27 e = .differentLevel ↔
    (e check_1f33dbecf7bf_27).area = .yes ∧ ∃ k, (e check_1f33dbecf7bf_27).category = some k ∧
      k ∉ check_1f33dbecf7bf_27.named := other_level_iff check_1f33dbecf7bf_27 e
example : tests check_1f33dbecf7bf_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当完善扶持政策，支持革命老区加强红色资源保护传承，利用红色资源发展红色旅游、文化创意等产业。
层级履行核对
-/
def check_481235dcac19_27 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善扶持政策，支持革命老区加强红色资源保护传承，利用红色资源发展红色旅游、文化创意等产业"⟩
theorem rule_481235dcac19_27 (e : Evidence) :
    review check_481235dcac19_27 e = .differentLevel ↔
    (e check_481235dcac19_27).area = .yes ∧ ∃ k, (e check_481235dcac19_27).category = some k ∧
      k ∉ check_481235dcac19_27.named := other_level_iff check_481235dcac19_27 e
example : tests check_481235dcac19_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
