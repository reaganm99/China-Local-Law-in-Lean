import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第五条（节选）　乡镇人民政府应当结合农村农闲季节、集市庙会、传统节日等重要节点开展农村道路交通安全知识宣传。
层级履行核对
-/
def check_76077ec60450_5 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "结合农村农闲季节、集市庙会、传统节日等重要节点开展农村道路交通安全知识宣传"⟩
theorem rule_76077ec60450_5 (e : Evidence) :
    review check_76077ec60450_5 e = .differentLevel ↔
    (e check_76077ec60450_5).area = .yes ∧ ∃ k, (e check_76077ec60450_5).category = some k ∧
      k ∉ check_76077ec60450_5.named := other_level_iff check_76077ec60450_5 e
example : tests check_76077ec60450_5 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当落实农村道路交通安全责任主体、目标任务和工作措施等责任制。
层级履行核对
-/
def check_76077ec60450_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "落实农村道路交通安全责任主体、目标任务和工作措施等责任制"⟩
theorem rule_76077ec60450_26 (e : Evidence) :
    review check_76077ec60450_26 e = .differentLevel ↔
    (e check_76077ec60450_26).area = .yes ∧ ∃ k, (e check_76077ec60450_26).category = some k ∧
      k ∉ check_76077ec60450_26.named := other_level_iff check_76077ec60450_26 e
example : tests check_76077ec60450_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建设犬留置所，用于收容、留置、处理无主犬、遗弃犬、走失犬。
层级履行核对
-/
def check_3a41ff4b21d5_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设犬留置所，用于收容、留置、处理无主犬、遗弃犬、走失犬"⟩
theorem rule_3a41ff4b21d5_29 (e : Evidence) :
    review check_3a41ff4b21d5_29 e = .differentLevel ↔
    (e check_3a41ff4b21d5_29).area = .yes ∧ ∃ k, (e check_3a41ff4b21d5_29).category = some k ∧
      k ∉ check_3a41ff4b21d5_29.named := other_level_iff check_3a41ff4b21d5_29 e
example : tests check_3a41ff4b21d5_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十二条（节选）　市、县（市）人民政府城市绿化主管部门应当根据当地气候、土壤等自然条件，依据城市绿地系统规划，编制树种目录。
层级履行核对
-/
def check_30543a89d603_12 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], (some "城市绿化主管部门"), false, .duty, "根据当地气候、土壤等自然条件，依据城市绿地系统规划，编制树种目录"⟩
theorem rule_30543a89d603_12 (e : Evidence) :
    review check_30543a89d603_12 e = .differentLevel ↔
    (e check_30543a89d603_12).area = .yes ∧ ∃ k, (e check_30543a89d603_12).category = some k ∧
      k ∉ check_30543a89d603_12.named := other_level_iff check_30543a89d603_12 e
example : tests check_30543a89d603_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十三条（节选）　市、县（市、区）人民政府应当转变经济发展方式，调整优化产业布局、结构，推进循环经济发展和清洁生产，提高绿化率和森林覆盖率，从源头上防治大气污染。
层级履行核对
-/
def check_ccb20c851112_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "转变经济发展方式，调整优化产业布局、结构，推进循环经济发展和清洁生产，提高绿化率和森林覆盖率，从源头上防治大气污染"⟩
theorem rule_ccb20c851112_13 (e : Evidence) :
    review check_ccb20c851112_13 e = .differentLevel ↔
    (e check_ccb20c851112_13).area = .yes ∧ ∃ k, (e check_ccb20c851112_13).category = some k ∧
      k ∉ check_ccb20c851112_13.named := other_level_iff check_ccb20c851112_13 e
example : tests check_ccb20c851112_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当制定和实施农村改厕规划和年度工作计划，按照国家和省市有关技术规范要求，推进农村改厕工作，逐步实现农村无害化卫生厕所全覆盖。
层级履行核对
-/
def check_a3af22f897c6_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定和实施农村改厕规划和年度工作计划，按照国家和省市有关技术规范要求，推进农村改厕工作，逐步实现农村无害化卫生厕所全覆盖"⟩
theorem rule_a3af22f897c6_23 (e : Evidence) :
    review check_a3af22f897c6_23 e = .differentLevel ↔
    (e check_a3af22f897c6_23).area = .yes ∧ ∃ k, (e check_a3af22f897c6_23).category = some k ∧
      k ∉ check_a3af22f897c6_23.named := other_level_iff check_a3af22f897c6_23 e
example : tests check_a3af22f897c6_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当贯彻落实《中华人民共和国大气污染防治法》，建立以空气质量改善为核心的大气污染防治目标责任考核体系，制定重污染天气应急预案；
层级履行核对
-/
def check_a3af22f897c6_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "贯彻落实《中华人民共和国大气污染防治法》，建立以空气质量改善为核心的大气污染防治目标责任考核体系，制定重污染天气应急预案"⟩
theorem rule_a3af22f897c6_24 (e : Evidence) :
    review check_a3af22f897c6_24 e = .differentLevel ↔
    (e check_a3af22f897c6_24).area = .yes ∧ ∃ k, (e check_a3af22f897c6_24).category = some k ∧
      k ∉ check_a3af22f897c6_24.named := other_level_iff check_a3af22f897c6_24 e
example : tests check_a3af22f897c6_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十九条（节选）　市、县（市、区）人民政府应当采取相应的政策措施，通过政府和社会资本合作、投资补助、政府购买服务、特许经营、承包经营、租赁经营等方式，鼓励和引导社会资本参与生活垃圾分类收集、分类运输和分类处理。
层级履行核对
-/
def check_ce6447a3e0bb_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取相应的政策措施，通过政府和社会资本合作、投资补助、政府购买服务、特许经营、承包经营、租赁经营等方式，鼓励和引导社会资本参与生活垃圾分类收集、分类运输和分类处理"⟩
theorem rule_ce6447a3e0bb_19 (e : Evidence) :
    review check_ce6447a3e0bb_19 e = .differentLevel ↔
    (e check_ce6447a3e0bb_19).area = .yes ∧ ∃ k, (e check_ce6447a3e0bb_19).category = some k ∧
      k ∉ check_ce6447a3e0bb_19.named := other_level_iff check_ce6447a3e0bb_19 e
example : tests check_ce6447a3e0bb_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十八条（节选）　市、县（市、区）人民政府应当根据保护饮用水水源的实际需要，采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水体，确保饮用水水源安全。
层级履行核对
-/
def check_b01c60b5529a_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据保护饮用水水源的实际需要，采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水体，确保饮用水水源安全"⟩
theorem rule_b01c60b5529a_18 (e : Evidence) :
    review check_b01c60b5529a_18 e = .differentLevel ↔
    (e check_b01c60b5529a_18).area = .yes ∧ ∃ k, (e check_b01c60b5529a_18).category = some k ∧
      k ∉ check_b01c60b5529a_18.named := other_level_iff check_b01c60b5529a_18 e
example : tests check_b01c60b5529a_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
