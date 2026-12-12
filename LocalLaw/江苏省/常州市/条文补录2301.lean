import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十五条（节选）　金坛区人民政府应当在保护范围设置保护界桩，在保护区域设置标牌，并公示保护区域平面图。
并列行为核对
-/
def check_2b711e4313dd_15 : Rule := ⟨"金坛区人民政府", "在保护范围设置保护界桩，在保护区域设置标牌", .none, "公示保护区域平面图"⟩
theorem rule_2b711e4313dd_15 (e : Evidence) :
    review check_2b711e4313dd_15 e = .met ↔ fulfilled check_2b711e4313dd_15 e :=
  met_iff check_2b711e4313dd_15 e
example : tests check_2b711e4313dd_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第二十条（节选）　筹备组应当核查参选人的资格，确定业主委员会成员候选人名单，并报社区（村）党组织。
并列行为核对
-/
def check_b8e68550ffb2_20 : Rule := ⟨"筹备组", "核查参选人的资格，确定业主委员会成员候选人名单", .none, "报社区（村）党组织"⟩
theorem rule_b8e68550ffb2_20 (e : Evidence) :
    review check_b8e68550ffb2_20 e = .met ↔ fulfilled check_b8e68550ffb2_20 e :=
  met_iff check_b8e68550ffb2_20 e
example : tests check_b8e68550ffb2_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十三条（节选）　提出地方性法规案，应当在市人民代表大会、常务委员会会议举行的三十日前，按照格式和数量要求，向常务委员会提交地方性法规草案文本及其说明、立法对照表，并提供其他必要的参阅资料。
并列行为核对
-/
def check_35f278c2ae71_23 : Rule := ⟨"提出地方性法规案，", "在市人民代表大会、常务委员会会议举行的三十日前，按照格式和数量要求，向常务委员会提交地方性法规草案文本及其说明、立法对照表", .none, "提供其他必要的参阅资料"⟩
theorem rule_35f278c2ae71_23 (e : Evidence) :
    review check_35f278c2ae71_23 e = .met ↔ fulfilled check_35f278c2ae71_23 e :=
  met_iff check_35f278c2ae71_23 e
example : tests check_35f278c2ae71_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十条（节选）　历史文化名城保护管理中的执法信息，应当记入相关主体的信用档案，并纳入行业监管体系和社会信用信息系统。
并列行为核对
-/
def check_b939f66f4944_50 : Rule := ⟨"历史文化名城保护管理中的执法信息，", "记入相关主体的信用档案", .none, "纳入行业监管体系和社会信用信息系统"⟩
theorem rule_b939f66f4944_50 (e : Evidence) :
    review check_b939f66f4944_50 e = .met ↔ fulfilled check_b939f66f4944_50 e :=
  met_iff check_b939f66f4944_50 e
example : tests check_b939f66f4944_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十三条（节选）　对可能影响既有地下管线安全的建设工程，建设单位应当在建设工程开工前与相应管线权属单位签订保护协议，辨识危险因素，并采取相应的安全保护措施。
并列行为核对
-/
def check_365cc74902ec_23 : Rule := ⟨"对可能影响既有地下管线安全的建设工程，建设单位", "在建设工程开工前与相应管线权属单位签订保护协议，辨识危险因素", .none, "采取相应的安全保护措施"⟩
theorem rule_365cc74902ec_23 (e : Evidence) :
    review check_365cc74902ec_23 e = .met ↔ fulfilled check_365cc74902ec_23 e :=
  met_iff check_365cc74902ec_23 e
example : tests check_365cc74902ec_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第十五条（节选）　重要保护区和一般保护区的水质应当达到国家规定的《地表水环境质量标准》中Ⅲ类标准，并保证核心保护区的水质能满足规定要求。
并列行为核对
-/
def check_766cd8f4d8c7_15 : Rule := ⟨"重要保护区和一般保护区的水质", "达到国家规定的《地表水环境质量标准》中Ⅲ类标准", .none, "保证核心保护区的水质能满足规定要求"⟩
theorem rule_766cd8f4d8c7_15 (e : Evidence) :
    review check_766cd8f4d8c7_15 e = .met ↔ fulfilled check_766cd8f4d8c7_15 e :=
  met_iff check_766cd8f4d8c7_15 e
example : tests check_766cd8f4d8c7_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十四条（节选）　市、县级市（区）人民政府及其有关部门应当围绕新能源产业链，制定并实施年度重大项目引进计划，
并列行为核对
-/
def check_5e1a84009411_14 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "围绕新能源产业链，制定", .none, "实施年度重大项目引进计划"⟩
theorem rule_5e1a84009411_14 (e : Evidence) :
    review check_5e1a84009411_14 e = .met ↔ fulfilled check_5e1a84009411_14 e :=
  met_iff check_5e1a84009411_14 e
example : tests check_5e1a84009411_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十二条（节选）　市、县级市（区）人民政府应当组织生态环境等部门建立并完善生态环境风险防控、风险预警和报告机制，
并列行为核对
-/
def check_16696d088346_52 : Rule := ⟨"市、县级市（区）人民政府", "组织生态环境等部门建立", .none, "完善生态环境风险防控、风险预警和报告机制"⟩
theorem rule_16696d088346_52 (e : Evidence) :
    review check_16696d088346_52 e = .met ↔ fulfilled check_16696d088346_52 e :=
  met_iff check_16696d088346_52 e
example : tests check_16696d088346_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十三条（节选）　市城市管理主管部门应当会同自然资源和规划、住房城乡建设、市场监督管理等部门，根据国家、省有关规定制定市生活垃圾分类收集设施设备配置规范，并向社会公布。
并列公开核对
-/
def check_677d81819e91_13 : Rule := ⟨"市城市管理主管部门", "会同自然资源和规划、住房城乡建设、市场监督管理等部门，根据国家、省有关规定制定市生活垃圾分类收集设施设备配置规范", .audience "向社会", "公布"⟩
theorem rule_677d81819e91_13 (e : Evidence) :
    review check_677d81819e91_13 e = .met ↔ fulfilled check_677d81819e91_13 e :=
  met_iff check_677d81819e91_13 e
example : tests check_677d81819e91_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十四条（节选）　从事生活垃圾收集、运输和处理应当确保安全，并符合环境保护的要求。
并列行为核对
-/
def check_677d81819e91_24 : Rule := ⟨"从事生活垃圾收集、运输和处理", "确保安全", .none, "符合环境保护的要求"⟩
theorem rule_677d81819e91_24 (e : Evidence) :
    review check_677d81819e91_24 e = .met ↔ fulfilled check_677d81819e91_24 e :=
  met_iff check_677d81819e91_24 e
example : tests check_677d81819e91_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第八条（节选）　租赁厂房的生产经营项目应当符合所在区域的规划要求和产业定位，并符合生产安全、消防安全、环境保护等要求。
并列行为核对
-/
def check_ea3d823dac28_8 : Rule := ⟨"租赁厂房的生产经营项目", "符合所在区域的规划要求和产业定位", .none, "符合生产安全、消防安全、环境保护等要求"⟩
theorem rule_ea3d823dac28_8 (e : Evidence) :
    review check_ea3d823dac28_8 e = .met ↔ fulfilled check_ea3d823dac28_8 e :=
  met_iff check_ea3d823dac28_8 e
example : tests check_ea3d823dac28_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第八条（节选）　市、辖市（区）人民政府应当依据道路交通安全法律、法规，制定并组织实施道路交通安全管理规划。
并列行为核对
-/
def check_924585373bff_8 : Rule := ⟨"市、辖市（区）人民政府", "依据道路交通安全法律、法规，制定", .none, "组织实施道路交通安全管理规划"⟩
theorem rule_924585373bff_8 (e : Evidence) :
    review check_924585373bff_8 e = .met ↔ fulfilled check_924585373bff_8 e :=
  met_iff check_924585373bff_8 e
example : tests check_924585373bff_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
