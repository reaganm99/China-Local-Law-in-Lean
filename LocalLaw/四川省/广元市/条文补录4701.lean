import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立健全重大突发事件市场主体纾困救助机制，对因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体经营困难的，实施救助、安置等措施。
层级履行核对
-/
def check_d8e580e6f49d_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立健全重大突发事件市场主体纾困救助机制，对因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体经营困难的，实施救助、安置等措施"⟩
theorem rule_d8e580e6f49d_22 (e : Evidence) :
    review check_d8e580e6f49d_22 e = .differentLevel ↔
    (e check_d8e580e6f49d_22).area = .yes ∧ ∃ k, (e check_d8e580e6f49d_22).category = some k ∧
      k ∉ check_d8e580e6f49d_22.named := other_level_iff check_d8e580e6f49d_22 e
example : tests check_d8e580e6f49d_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十三条（节选）　市、县（区）人民政府及其有关部门应当构建亲清新型政商关系，建立与市场主体面对面恳谈交流、背靠背满意度监测等常态化沟通联系机制，发挥12345政务服务便民热线作用，倾听和回应市场主体的合理诉求，保障市场主体正常开展生产经营活动。
层级履行核对
-/
def check_d8e580e6f49d_33 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "构建亲清新型政商关系，建立与市场主体面对面恳谈交流、背靠背满意度监测等常态化沟通联系机制，发挥12345政务服务便民热线作用，倾听和回应市场主体的合理诉求，保障市场主体正常开展生产经营活动"⟩
theorem rule_d8e580e6f49d_33 (e : Evidence) :
    review check_d8e580e6f49d_33 e = .differentLevel ↔
    (e check_d8e580e6f49d_33).area = .yes ∧ ∃ k, (e check_d8e580e6f49d_33).category = some k ∧
      k ∉ check_d8e580e6f49d_33.named := other_level_iff check_d8e580e6f49d_33 e
example : tests check_d8e580e6f49d_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十条（节选）　市、县（区）人民政府及其有关部门应当整合律师、公证、司法鉴定、仲裁、调解、基层法律服务等公共法律资源，引进和培养紧缺法律人才，推进公共法律服务体系建设和能力建设，在环境保护、金融、民商事等领域创新公共法律服务形式，完善公共法律服务便民机制。
层级履行核对
-/
def check_d8e580e6f49d_40 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "整合律师、公证、司法鉴定、仲裁、调解、基层法律服务等公共法律资源，引进和培养紧缺法律人才，推进公共法律服务体系建设和能力建设，在环境保护、金融、民商事等领域创新公共法律服务形式，完善公共法律服务便民机制"⟩
theorem rule_d8e580e6f49d_40 (e : Evidence) :
    review check_d8e580e6f49d_40 e = .differentLevel ↔
    (e check_d8e580e6f49d_40).area = .yes ∧ ∃ k, (e check_d8e580e6f49d_40).category = some k ∧
      k ∉ check_d8e580e6f49d_40.named := other_level_iff check_d8e580e6f49d_40 e
example : tests check_d8e580e6f49d_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十七条（节选）　市、县（区）人民政府文化旅游和体育主管部门应当整合剑门蜀道旅游资源，打造旅游品牌，完善旅游基础设施，开发旅游产品，推出一批有特色的研学旅游、体验旅游、休闲旅游项目和精品旅游线路，促进剑门蜀道保护和文旅融合发展。
层级履行核对
-/
def check_d683bfa29475_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化旅游和体育主管部门"), false, .duty, "整合剑门蜀道旅游资源，打造旅游品牌，完善旅游基础设施，开发旅游产品，推出一批有特色的研学旅游、体验旅游、休闲旅游项目和精品旅游线路，促进剑门蜀道保护和文旅融合发展"⟩
theorem rule_d683bfa29475_27 (e : Evidence) :
    review check_d683bfa29475_27 e = .differentLevel ↔
    (e check_d683bfa29475_27).area = .yes ∧ ∃ k, (e check_d683bfa29475_27).category = some k ∧
      k ∉ check_d683bfa29475_27.named := other_level_iff check_d683bfa29475_27 e
example : tests check_d683bfa29475_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第七条（节选）　市、县（区）人民政府应当推广运用先进技术装备和管理方式，将城市市容和环境卫生工作纳入城市智慧化管理系统，推行网格化管理，提高智能化管理水平。
层级履行核对
-/
def check_76ff025e8a28_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推广运用先进技术装备和管理方式，将城市市容和环境卫生工作纳入城市智慧化管理系统，推行网格化管理，提高智能化管理水平"⟩
theorem rule_76ff025e8a28_7 (e : Evidence) :
    review check_76ff025e8a28_7 e = .differentLevel ↔
    (e check_76ff025e8a28_7).area = .yes ∧ ∃ k, (e check_76ff025e8a28_7).category = some k ∧
      k ∉ check_76ff025e8a28_7.named := other_level_iff check_76ff025e8a28_7 e
example : tests check_76ff025e8a28_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第二十条（节选）　市、县（区）人民政府应当科学规划集贸市场建设，完善配套设施，引导农产品、日用小商品经营者进入集贸市场经营。
层级履行核对
-/
def check_76ff025e8a28_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学规划集贸市场建设，完善配套设施，引导农产品、日用小商品经营者进入集贸市场经营"⟩
theorem rule_76ff025e8a28_20 (e : Evidence) :
    review check_76ff025e8a28_20 e = .differentLevel ↔
    (e check_76ff025e8a28_20).area = .yes ∧ ∃ k, (e check_76ff025e8a28_20).category = some k ∧
      k ∉ check_76ff025e8a28_20.named := other_level_iff check_76ff025e8a28_20 e
example : tests check_76ff025e8a28_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十四条（节选）　市、县（区）人民政府应当优化海绵城市建设项目审批流程，推行并联审批、多图联审、联合竣工验收等方式，简化审批手续，提高办事效率。
层级履行核对
-/
def check_f0810309e45a_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "优化海绵城市建设项目审批流程，推行并联审批、多图联审、联合竣工验收等方式，简化审批手续，提高办事效率"⟩
theorem rule_f0810309e45a_24 (e : Evidence) :
    review check_f0810309e45a_24 e = .differentLevel ↔
    (e check_f0810309e45a_24).area = .yes ∧ ∃ k, (e check_f0810309e45a_24).category = some k ∧
      k ∉ check_f0810309e45a_24.named := other_level_iff check_f0810309e45a_24 e
example : tests check_f0810309e45a_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
