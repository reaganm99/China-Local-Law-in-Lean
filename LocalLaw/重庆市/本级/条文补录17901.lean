import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十四条（节选）　继续教育经费实行政府、社会、用人单位和个人共同投入机制，鼓励社会组织和个人资助继续教育事业。
制度和政策行动的记录与成效分核
-/
def check_a0da3fb73045_14 : Rule :=
  ⟨"继续教育经费", ["实行"], "政府、社会、用人单位和个人共同投入机制，鼓励社会组织和个人资助继续教育事业"⟩
theorem rule_a0da3fb73045_14 (e : Evidence) (f : String → Fact) :
    ((review check_a0da3fb73045_14 e).1 = .recorded ↔
      check_a0da3fb73045_14.verbs ≠ [] ∧ e.scope check_a0da3fb73045_14.context = .yes ∧
      e.sameSubject check_a0da3fb73045_14.subject = .yes ∧
      ∀ v ∈ check_a0da3fb73045_14.verbs, e.measure v check_a0da3fb73045_14.subject = .yes) ∧
    review check_a0da3fb73045_14 {e with outcome := f} = ((review check_a0da3fb73045_14 e).1, f check_a0da3fb73045_14.subject) :=
  ⟨recorded_iff check_a0da3fb73045_14 e, outcome_independent check_a0da3fb73045_14 e f⟩
example : tests check_a0da3fb73045_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十三条（节选）　本市向中小企业开放医疗、政务、交通、教育、城市管理等领域的应用场景，支持中小企业新技术、新产品、新模式开展应用示范。
制度和政策行动的记录与成效分核
-/
def check_01a011b1d5d0_33 : Rule :=
  ⟨"本市向中小企业开放医疗、政务、交通、教育、城市管理等领域的应用场景，", ["支持"], "中小企业新技术、新产品、新模式开展应用示范"⟩
theorem rule_01a011b1d5d0_33 (e : Evidence) (f : String → Fact) :
    ((review check_01a011b1d5d0_33 e).1 = .recorded ↔
      check_01a011b1d5d0_33.verbs ≠ [] ∧ e.scope check_01a011b1d5d0_33.context = .yes ∧
      e.sameSubject check_01a011b1d5d0_33.subject = .yes ∧
      ∀ v ∈ check_01a011b1d5d0_33.verbs, e.measure v check_01a011b1d5d0_33.subject = .yes) ∧
    review check_01a011b1d5d0_33 {e with outcome := f} = ((review check_01a011b1d5d0_33 e).1, f check_01a011b1d5d0_33.subject) :=
  ⟨recorded_iff check_01a011b1d5d0_33 e, outcome_independent check_01a011b1d5d0_33 e f⟩
example : tests check_01a011b1d5d0_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十一条（节选）　建立健全农业农村工作干部队伍的培养、配备、使用、管理机制，选拔优秀干部充实农业农村工作干部队伍，逐步提高农村基层干部相关待遇保障，采取培训轮训、实地考察、跟班实训等措施提高农村基层干部的政治素质、法治意识和治理能力，建设懂农业、爱农村、爱农民的农业农村工作干部队伍。
制度和政策行动的记录与成效分核
-/
def check_50f12768379e_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "农业农村工作干部队伍的培养、配备、使用、管理机制，选拔优秀干部充实农业农村工作干部队伍，逐步提高农村基层干部相关待遇保障，采取培训轮训、实地考察、跟班实训等措施提高农村基层干部的政治素质、法治意识和治理能力，建设懂农业、爱农村、爱农民的农业农村工作干部队伍"⟩
theorem rule_50f12768379e_41 (e : Evidence) (f : String → Fact) :
    ((review check_50f12768379e_41 e).1 = .recorded ↔
      check_50f12768379e_41.verbs ≠ [] ∧ e.scope check_50f12768379e_41.context = .yes ∧
      e.sameSubject check_50f12768379e_41.subject = .yes ∧
      ∀ v ∈ check_50f12768379e_41.verbs, e.measure v check_50f12768379e_41.subject = .yes) ∧
    review check_50f12768379e_41 {e with outcome := f} = ((review check_50f12768379e_41 e).1, f check_50f12768379e_41.subject) :=
  ⟨recorded_iff check_50f12768379e_41 e, outcome_independent check_50f12768379e_41 e f⟩
example : tests check_50f12768379e_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十九条（节选）　公民有生育的权利，也有依法实行计划生育的义务。
制度和政策行动的记录与成效分核
-/
def check_300e74380f35_19 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务"⟩
theorem rule_300e74380f35_19 (e : Evidence) (f : String → Fact) :
    ((review check_300e74380f35_19 e).1 = .recorded ↔
      check_300e74380f35_19.verbs ≠ [] ∧ e.scope check_300e74380f35_19.context = .yes ∧
      e.sameSubject check_300e74380f35_19.subject = .yes ∧
      ∀ v ∈ check_300e74380f35_19.verbs, e.measure v check_300e74380f35_19.subject = .yes) ∧
    review check_300e74380f35_19 {e with outcome := f} = ((review check_300e74380f35_19 e).1, f check_300e74380f35_19.subject) :=
  ⟨recorded_iff check_300e74380f35_19 e, outcome_independent check_300e74380f35_19 e f⟩
example : tests check_300e74380f35_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十一条（节选）　实行计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务。
制度和政策行动的记录与成效分核
-/
def check_300e74380f35_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务"⟩
theorem rule_300e74380f35_31 (e : Evidence) (f : String → Fact) :
    ((review check_300e74380f35_31 e).1 = .recorded ↔
      check_300e74380f35_31.verbs ≠ [] ∧ e.scope check_300e74380f35_31.context = .yes ∧
      e.sameSubject check_300e74380f35_31.subject = .yes ∧
      ∀ v ∈ check_300e74380f35_31.verbs, e.measure v check_300e74380f35_31.subject = .yes) ∧
    review check_300e74380f35_31 {e with outcome := f} = ((review check_300e74380f35_31 e).1, f check_300e74380f35_31.subject) :=
  ⟨recorded_iff check_300e74380f35_31 e, outcome_independent check_300e74380f35_31 e f⟩
example : tests check_300e74380f35_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十九条（节选）　常委会会议运用现代信息技术，推进会议文件资料数字化，采用网络视频等方式为常委会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_e4757f3902c2_19 : Rule :=
  ⟨"常委会会议运用现代信息技术，", ["推进"], "会议文件资料数字化，采用网络视频等方式为常委会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_e4757f3902c2_19 (e : Evidence) (f : String → Fact) :
    ((review check_e4757f3902c2_19 e).1 = .recorded ↔
      check_e4757f3902c2_19.verbs ≠ [] ∧ e.scope check_e4757f3902c2_19.context = .yes ∧
      e.sameSubject check_e4757f3902c2_19.subject = .yes ∧
      ∀ v ∈ check_e4757f3902c2_19.verbs, e.measure v check_e4757f3902c2_19.subject = .yes) ∧
    review check_e4757f3902c2_19 {e with outcome := f} = ((review check_e4757f3902c2_19 e).1, f check_e4757f3902c2_19.subject) :=
  ⟨recorded_iff check_e4757f3902c2_19 e, outcome_independent check_e4757f3902c2_19 e f⟩
example : tests check_e4757f3902c2_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十六条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_d51fe30272d4_26 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_d51fe30272d4_26 (e : Evidence) (f : String → Fact) :
    ((review check_d51fe30272d4_26 e).1 = .recorded ↔
      check_d51fe30272d4_26.verbs ≠ [] ∧ e.scope check_d51fe30272d4_26.context = .yes ∧
      e.sameSubject check_d51fe30272d4_26.subject = .yes ∧
      ∀ v ∈ check_d51fe30272d4_26.verbs, e.measure v check_d51fe30272d4_26.subject = .yes) ∧
    review check_d51fe30272d4_26 {e with outcome := f} = ((review check_d51fe30272d4_26 e).1, f check_d51fe30272d4_26.subject) :=
  ⟨recorded_iff check_d51fe30272d4_26 e, outcome_independent check_d51fe30272d4_26 e f⟩
example : tests check_d51fe30272d4_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第三条（节选）　供销合作社坚持中国共产党的领导，坚持为农服务根本宗旨，遵循自愿、互利、民主、平等的合作制原则。
制度和政策行动的记录与成效分核
-/
def check_b6d4c568f101_3 : Rule :=
  ⟨"供销合作社", ["坚持"], "中国共产党的领导，坚持为农服务根本宗旨，遵循自愿、互利、民主、平等的合作制原则"⟩
theorem rule_b6d4c568f101_3 (e : Evidence) (f : String → Fact) :
    ((review check_b6d4c568f101_3 e).1 = .recorded ↔
      check_b6d4c568f101_3.verbs ≠ [] ∧ e.scope check_b6d4c568f101_3.context = .yes ∧
      e.sameSubject check_b6d4c568f101_3.subject = .yes ∧
      ∀ v ∈ check_b6d4c568f101_3.verbs, e.measure v check_b6d4c568f101_3.subject = .yes) ∧
    review check_b6d4c568f101_3 {e with outcome := f} = ((review check_b6d4c568f101_3 e).1, f check_b6d4c568f101_3.subject) :=
  ⟨recorded_iff check_b6d4c568f101_3 e, outcome_independent check_b6d4c568f101_3 e f⟩
example : tests check_b6d4c568f101_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四条（节选）　坚持以科学发展观统领扩大开放，坚持以思想大解放推动大开放，坚持以开放促改革促发展，坚持走内陆开放型经济道路。
制度和政策行动的记录与成效分核
-/
def check_6021afe05ab6_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "以科学发展观统领扩大开放，坚持以思想大解放推动大开放，坚持以开放促改革促发展，坚持走内陆开放型经济道路"⟩
theorem rule_6021afe05ab6_4 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_4 e).1 = .recorded ↔
      check_6021afe05ab6_4.verbs ≠ [] ∧ e.scope check_6021afe05ab6_4.context = .yes ∧
      e.sameSubject check_6021afe05ab6_4.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_4.verbs, e.measure v check_6021afe05ab6_4.subject = .yes) ∧
    review check_6021afe05ab6_4 {e with outcome := f} = ((review check_6021afe05ab6_4 e).1, f check_6021afe05ab6_4.subject) :=
  ⟨recorded_iff check_6021afe05ab6_4 e, outcome_independent check_6021afe05ab6_4 e f⟩
example : tests check_6021afe05ab6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十条（节选）　建设电子政务，推行企业网上申报、年检、备案、咨询和投诉。
制度和政策行动的记录与成效分核
-/
def check_6021afe05ab6_30 : Rule :=
  ⟨"建设电子政务，", ["推行"], "企业网上申报、年检、备案、咨询和投诉"⟩
theorem rule_6021afe05ab6_30 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_30 e).1 = .recorded ↔
      check_6021afe05ab6_30.verbs ≠ [] ∧ e.scope check_6021afe05ab6_30.context = .yes ∧
      e.sameSubject check_6021afe05ab6_30.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_30.verbs, e.measure v check_6021afe05ab6_30.subject = .yes) ∧
    review check_6021afe05ab6_30 {e with outcome := f} = ((review check_6021afe05ab6_30 e).1, f check_6021afe05ab6_30.subject) :=
  ⟨recorded_iff check_6021afe05ab6_30 e, outcome_independent check_6021afe05ab6_30 e f⟩
example : tests check_6021afe05ab6_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三条（节选）　养犬管理实行政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_94ba3c592b64_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_94ba3c592b64_3 (e : Evidence) (f : String → Fact) :
    ((review check_94ba3c592b64_3 e).1 = .recorded ↔
      check_94ba3c592b64_3.verbs ≠ [] ∧ e.scope check_94ba3c592b64_3.context = .yes ∧
      e.sameSubject check_94ba3c592b64_3.subject = .yes ∧
      ∀ v ∈ check_94ba3c592b64_3.verbs, e.measure v check_94ba3c592b64_3.subject = .yes) ∧
    review check_94ba3c592b64_3 {e with outcome := f} = ((review check_94ba3c592b64_3 e).1, f check_94ba3c592b64_3.subject) :=
  ⟨recorded_iff check_94ba3c592b64_3 e, outcome_independent check_94ba3c592b64_3 e f⟩
example : tests check_94ba3c592b64_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第十一条（节选）　本市历史文化名城、名镇、名村、街区，传统风貌区和历史建筑保护实行保护名录制度。
制度和政策行动的记录与成效分核
-/
def check_ddf2fb5a196c_11 : Rule :=
  ⟨"本市历史文化名城、名镇、名村、街区，传统风貌区和历史建筑保护", ["实行"], "保护名录制度"⟩
theorem rule_ddf2fb5a196c_11 (e : Evidence) (f : String → Fact) :
    ((review check_ddf2fb5a196c_11 e).1 = .recorded ↔
      check_ddf2fb5a196c_11.verbs ≠ [] ∧ e.scope check_ddf2fb5a196c_11.context = .yes ∧
      e.sameSubject check_ddf2fb5a196c_11.subject = .yes ∧
      ∀ v ∈ check_ddf2fb5a196c_11.verbs, e.measure v check_ddf2fb5a196c_11.subject = .yes) ∧
    review check_ddf2fb5a196c_11 {e with outcome := f} = ((review check_ddf2fb5a196c_11 e).1, f check_ddf2fb5a196c_11.subject) :=
  ⟨recorded_iff check_ddf2fb5a196c_11 e, outcome_independent check_ddf2fb5a196c_11 e f⟩
example : tests check_ddf2fb5a196c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第五条（节选）　本市按照成渝地区双城经济圈建设等国家战略部署，推动川渝地区反不正当竞争工作协作，加强川渝地区反不正当竞争重大政策协同，促进市场环境优化。
制度和政策行动的记录与成效分核
-/
def check_1e0c451093a7_5 : Rule :=
  ⟨"本市按照成渝地区双城经济圈建设等国家战略部署，", ["推动"], "川渝地区反不正当竞争工作协作，加强川渝地区反不正当竞争重大政策协同，促进市场环境优化"⟩
theorem rule_1e0c451093a7_5 (e : Evidence) (f : String → Fact) :
    ((review check_1e0c451093a7_5 e).1 = .recorded ↔
      check_1e0c451093a7_5.verbs ≠ [] ∧ e.scope check_1e0c451093a7_5.context = .yes ∧
      e.sameSubject check_1e0c451093a7_5.subject = .yes ∧
      ∀ v ∈ check_1e0c451093a7_5.verbs, e.measure v check_1e0c451093a7_5.subject = .yes) ∧
    review check_1e0c451093a7_5 {e with outcome := f} = ((review check_1e0c451093a7_5 e).1, f check_1e0c451093a7_5.subject) :=
  ⟨recorded_iff check_1e0c451093a7_5 e, outcome_independent check_1e0c451093a7_5 e f⟩
example : tests check_1e0c451093a7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十八条（节选）　市人民政府及有关部门会同国务院金融管理部门在渝机构支持服务实体经济和西部金融中心建设的金融改革创新，促进金融机构和地方金融组织数字化转型，推动金融科技创新，深化科创金融改革，加快绿色金融改革创新试验区建设，构建服务高质量发展的金融创新体系。
制度和政策行动的记录与成效分核
-/
def check_c676c9272f7e_38 : Rule :=
  ⟨"市人民政府及有关部门会同国务院金融管理部门在渝机构", ["支持"], "服务实体经济和西部金融中心建设的金融改革创新，促进金融机构和地方金融组织数字化转型，推动金融科技创新，深化科创金融改革，加快绿色金融改革创新试验区建设，构建服务高质量发展的金融创新体系"⟩
theorem rule_c676c9272f7e_38 (e : Evidence) (f : String → Fact) :
    ((review check_c676c9272f7e_38 e).1 = .recorded ↔
      check_c676c9272f7e_38.verbs ≠ [] ∧ e.scope check_c676c9272f7e_38.context = .yes ∧
      e.sameSubject check_c676c9272f7e_38.subject = .yes ∧
      ∀ v ∈ check_c676c9272f7e_38.verbs, e.measure v check_c676c9272f7e_38.subject = .yes) ∧
    review check_c676c9272f7e_38 {e with outcome := f} = ((review check_c676c9272f7e_38 e).1, f check_c676c9272f7e_38.subject) :=
  ⟨recorded_iff check_c676c9272f7e_38 e, outcome_independent check_c676c9272f7e_38 e f⟩
example : tests check_c676c9272f7e_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第九条（节选）　有关部门、单位或组织可根据各自的实际，设立相应的妇女权益保障机构。
制度和政策行动的记录与成效分核
-/
def check_9d665c54bbbc_9 : Rule :=
  ⟨"有关部门、单位或组织可根据各自的实际，", ["设立"], "相应的妇女权益保障机构"⟩
theorem rule_9d665c54bbbc_9 (e : Evidence) (f : String → Fact) :
    ((review check_9d665c54bbbc_9 e).1 = .recorded ↔
      check_9d665c54bbbc_9.verbs ≠ [] ∧ e.scope check_9d665c54bbbc_9.context = .yes ∧
      e.sameSubject check_9d665c54bbbc_9.subject = .yes ∧
      ∀ v ∈ check_9d665c54bbbc_9.verbs, e.measure v check_9d665c54bbbc_9.subject = .yes) ∧
    review check_9d665c54bbbc_9 {e with outcome := f} = ((review check_9d665c54bbbc_9 e).1, f check_9d665c54bbbc_9.subject) :=
  ⟨recorded_iff check_9d665c54bbbc_9 e, outcome_independent check_9d665c54bbbc_9 e f⟩
example : tests check_9d665c54bbbc_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三条（节选）　安全生产工作坚持中国共产党的领导。
制度和政策行动的记录与成效分核
-/
def check_a76a38920ba6_3 : Rule :=
  ⟨"安全生产工作", ["坚持"], "中国共产党的领导"⟩
theorem rule_a76a38920ba6_3 (e : Evidence) (f : String → Fact) :
    ((review check_a76a38920ba6_3 e).1 = .recorded ↔
      check_a76a38920ba6_3.verbs ≠ [] ∧ e.scope check_a76a38920ba6_3.context = .yes ∧
      e.sameSubject check_a76a38920ba6_3.subject = .yes ∧
      ∀ v ∈ check_a76a38920ba6_3.verbs, e.measure v check_a76a38920ba6_3.subject = .yes) ∧
    review check_a76a38920ba6_3 {e with outcome := f} = ((review check_a76a38920ba6_3 e).1, f check_a76a38920ba6_3.subject) :=
  ⟨recorded_iff check_a76a38920ba6_3 e, outcome_independent check_a76a38920ba6_3 e f⟩
example : tests check_a76a38920ba6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十八条（节选）　市和区县（自治县）人民政府设立母婴保健医学技术鉴定委员会，其成员由卫生行政部门提名，同级人民政府聘任。
制度和政策行动的记录与成效分核
-/
def check_e957d3c4857e_28 : Rule :=
  ⟨"市和区县（自治县）人民政府", ["设立"], "母婴保健医学技术鉴定委员会，其成员由卫生行政部门提名，同级人民政府聘任"⟩
theorem rule_e957d3c4857e_28 (e : Evidence) (f : String → Fact) :
    ((review check_e957d3c4857e_28 e).1 = .recorded ↔
      check_e957d3c4857e_28.verbs ≠ [] ∧ e.scope check_e957d3c4857e_28.context = .yes ∧
      e.sameSubject check_e957d3c4857e_28.subject = .yes ∧
      ∀ v ∈ check_e957d3c4857e_28.verbs, e.measure v check_e957d3c4857e_28.subject = .yes) ∧
    review check_e957d3c4857e_28 {e with outcome := f} = ((review check_e957d3c4857e_28 e).1, f check_e957d3c4857e_28.subject) :=
  ⟨recorded_iff check_e957d3c4857e_28 e, outcome_independent check_e957d3c4857e_28 e f⟩
example : tests check_e957d3c4857e_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会以及其他社会组织，协助人民政府开展促进就业工作。
制度和政策行动的记录与成效分核
-/
def check_e3ea40d64a96_8 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会以及其他社会组织，协助人民政府", ["开展"], "促进就业工作"⟩
theorem rule_e3ea40d64a96_8 (e : Evidence) (f : String → Fact) :
    ((review check_e3ea40d64a96_8 e).1 = .recorded ↔
      check_e3ea40d64a96_8.verbs ≠ [] ∧ e.scope check_e3ea40d64a96_8.context = .yes ∧
      e.sameSubject check_e3ea40d64a96_8.subject = .yes ∧
      ∀ v ∈ check_e3ea40d64a96_8.verbs, e.measure v check_e3ea40d64a96_8.subject = .yes) ∧
    review check_e3ea40d64a96_8 {e with outcome := f} = ((review check_e3ea40d64a96_8 e).1, f check_e3ea40d64a96_8.subject) :=
  ⟨recorded_iff check_e3ea40d64a96_8 e, outcome_independent check_e3ea40d64a96_8 e f⟩
example : tests check_e3ea40d64a96_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第四条（节选）　本市以设计赋能产城乡融合提升为导向，聚焦工业设计、工程设计、时尚设计等领域，推进联合国教科文组织创意城市网络设计之都建设。
制度和政策行动的记录与成效分核
-/
def check_0603ba94536e_4 : Rule :=
  ⟨"本市以设计赋能产城乡融合提升为导向，聚焦工业设计、工程设计、时尚设计等领域，", ["推进"], "联合国教科文组织创意城市网络设计之都建设"⟩
theorem rule_0603ba94536e_4 (e : Evidence) (f : String → Fact) :
    ((review check_0603ba94536e_4 e).1 = .recorded ↔
      check_0603ba94536e_4.verbs ≠ [] ∧ e.scope check_0603ba94536e_4.context = .yes ∧
      e.sameSubject check_0603ba94536e_4.subject = .yes ∧
      ∀ v ∈ check_0603ba94536e_4.verbs, e.measure v check_0603ba94536e_4.subject = .yes) ∧
    review check_0603ba94536e_4 {e with outcome := f} = ((review check_0603ba94536e_4 e).1, f check_0603ba94536e_4.subject) :=
  ⟨recorded_iff check_0603ba94536e_4 e, outcome_independent check_0603ba94536e_4 e f⟩
example : tests check_0603ba94536e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第三条（节选）　市容环境卫生管理工作实行统一领导、分级管理和公众参与、社会监督以及教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_2d3be3925d68_3 : Rule :=
  ⟨"市容环境卫生管理工作", ["实行"], "统一领导、分级管理和公众参与、社会监督以及教育与处罚相结合的原则"⟩
theorem rule_2d3be3925d68_3 (e : Evidence) (f : String → Fact) :
    ((review check_2d3be3925d68_3 e).1 = .recorded ↔
      check_2d3be3925d68_3.verbs ≠ [] ∧ e.scope check_2d3be3925d68_3.context = .yes ∧
      e.sameSubject check_2d3be3925d68_3.subject = .yes ∧
      ∀ v ∈ check_2d3be3925d68_3.verbs, e.measure v check_2d3be3925d68_3.subject = .yes) ∧
    review check_2d3be3925d68_3 {e with outcome := f} = ((review check_2d3be3925d68_3 e).1, f check_2d3be3925d68_3.subject) :=
  ⟨recorded_iff check_2d3be3925d68_3 e, outcome_independent check_2d3be3925d68_3 e f⟩
example : tests check_2d3be3925d68_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第四十六条（节选）　船舶垃圾、粪便、污水的收集、运输和处理实行有偿服务。
制度和政策行动的记录与成效分核
-/
def check_2d3be3925d68_46 : Rule :=
  ⟨"船舶垃圾、粪便、污水的收集、运输和处理", ["实行"], "有偿服务"⟩
theorem rule_2d3be3925d68_46 (e : Evidence) (f : String → Fact) :
    ((review check_2d3be3925d68_46 e).1 = .recorded ↔
      check_2d3be3925d68_46.verbs ≠ [] ∧ e.scope check_2d3be3925d68_46.context = .yes ∧
      e.sameSubject check_2d3be3925d68_46.subject = .yes ∧
      ∀ v ∈ check_2d3be3925d68_46.verbs, e.measure v check_2d3be3925d68_46.subject = .yes) ∧
    review check_2d3be3925d68_46 {e with outcome := f} = ((review check_2d3be3925d68_46 e).1, f check_2d3be3925d68_46.subject) :=
  ⟨recorded_iff check_2d3be3925d68_46 e, outcome_independent check_2d3be3925d68_46 e f⟩
example : tests check_2d3be3925d68_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十三条（节选）　建设工程勘察、设计依法实行招标发包或者直接发包。
制度和政策行动的记录与成效分核
-/
def check_5bd4a108cdc1_13 : Rule :=
  ⟨"建设工程勘察、设计依法", ["实行"], "招标发包或者直接发包"⟩
theorem rule_5bd4a108cdc1_13 (e : Evidence) (f : String → Fact) :
    ((review check_5bd4a108cdc1_13 e).1 = .recorded ↔
      check_5bd4a108cdc1_13.verbs ≠ [] ∧ e.scope check_5bd4a108cdc1_13.context = .yes ∧
      e.sameSubject check_5bd4a108cdc1_13.subject = .yes ∧
      ∀ v ∈ check_5bd4a108cdc1_13.verbs, e.measure v check_5bd4a108cdc1_13.subject = .yes) ∧
    review check_5bd4a108cdc1_13 {e with outcome := f} = ((review check_5bd4a108cdc1_13 e).1, f check_5bd4a108cdc1_13.subject) :=
  ⟨recorded_iff check_5bd4a108cdc1_13 e, outcome_independent check_5bd4a108cdc1_13 e f⟩
example : tests check_5bd4a108cdc1_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十三条（节选）　市和区县（自治县）人民政府在分配专项资金、扶贫资金、民族经费和物资时，对经济发展水平较低的民族乡和少数民族人口较多的乡（镇）、村给予必要的照顾，扶持少数民族发展经济。
制度和政策行动的记录与成效分核
-/
def check_e64bb3ae9cd4_13 : Rule :=
  ⟨"市和区县（自治县）人民政府在分配专项资金、扶贫资金、民族经费和物资时，对经济发展水平较低的民族乡和少数民族人口较多的乡（镇）、村给予必要的照顾，", ["扶持"], "少数民族发展经济"⟩
theorem rule_e64bb3ae9cd4_13 (e : Evidence) (f : String → Fact) :
    ((review check_e64bb3ae9cd4_13 e).1 = .recorded ↔
      check_e64bb3ae9cd4_13.verbs ≠ [] ∧ e.scope check_e64bb3ae9cd4_13.context = .yes ∧
      e.sameSubject check_e64bb3ae9cd4_13.subject = .yes ∧
      ∀ v ∈ check_e64bb3ae9cd4_13.verbs, e.measure v check_e64bb3ae9cd4_13.subject = .yes) ∧
    review check_e64bb3ae9cd4_13 {e with outcome := f} = ((review check_e64bb3ae9cd4_13 e).1, f check_e64bb3ae9cd4_13.subject) :=
  ⟨recorded_iff check_e64bb3ae9cd4_13 e, outcome_independent check_e64bb3ae9cd4_13 e f⟩
example : tests check_e64bb3ae9cd4_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十八条（节选）　本市实行数据安全责任制，按照“谁管业务、谁管业务数据、谁管数据安全”的原则确定数据安全管理责任。
制度和政策行动的记录与成效分核
-/
def check_6bd4072b5580_18 : Rule :=
  ⟨"本市", ["实行"], "数据安全责任制，按照“谁管业务、谁管业务数据、谁管数据安全”的原则确定数据安全管理责任"⟩
theorem rule_6bd4072b5580_18 (e : Evidence) (f : String → Fact) :
    ((review check_6bd4072b5580_18 e).1 = .recorded ↔
      check_6bd4072b5580_18.verbs ≠ [] ∧ e.scope check_6bd4072b5580_18.context = .yes ∧
      e.sameSubject check_6bd4072b5580_18.subject = .yes ∧
      ∀ v ∈ check_6bd4072b5580_18.verbs, e.measure v check_6bd4072b5580_18.subject = .yes) ∧
    review check_6bd4072b5580_18 {e with outcome := f} = ((review check_6bd4072b5580_18 e).1, f check_6bd4072b5580_18.subject) :=
  ⟨recorded_iff check_6bd4072b5580_18 e, outcome_independent check_6bd4072b5580_18 e f⟩
example : tests check_6bd4072b5580_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第九条（节选）　村镇供水工程建设以政府投入为主，鼓励社会资本和受益群众投资、捐资、投劳建设村镇供水工程。
制度和政策行动的记录与成效分核
-/
def check_c4c5ea623b58_9 : Rule :=
  ⟨"村镇供水工程建设以政府投入为主，", ["鼓励"], "社会资本和受益群众投资、捐资、投劳建设村镇供水工程"⟩
theorem rule_c4c5ea623b58_9 (e : Evidence) (f : String → Fact) :
    ((review check_c4c5ea623b58_9 e).1 = .recorded ↔
      check_c4c5ea623b58_9.verbs ≠ [] ∧ e.scope check_c4c5ea623b58_9.context = .yes ∧
      e.sameSubject check_c4c5ea623b58_9.subject = .yes ∧
      ∀ v ∈ check_c4c5ea623b58_9.verbs, e.measure v check_c4c5ea623b58_9.subject = .yes) ∧
    review check_c4c5ea623b58_9 {e with outcome := f} = ((review check_c4c5ea623b58_9 e).1, f check_c4c5ea623b58_9.subject) :=
  ⟨recorded_iff check_c4c5ea623b58_9 e, outcome_independent check_c4c5ea623b58_9 e f⟩
example : tests check_c4c5ea623b58_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第三条（节选）　殡葬管理工作坚持实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事的方针。
制度和政策行动的记录与成效分核
-/
def check_30103694f75a_3 : Rule :=
  ⟨"殡葬管理工作", ["坚持"], "实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事的方针"⟩
theorem rule_30103694f75a_3 (e : Evidence) (f : String → Fact) :
    ((review check_30103694f75a_3 e).1 = .recorded ↔
      check_30103694f75a_3.verbs ≠ [] ∧ e.scope check_30103694f75a_3.context = .yes ∧
      e.sameSubject check_30103694f75a_3.subject = .yes ∧
      ∀ v ∈ check_30103694f75a_3.verbs, e.measure v check_30103694f75a_3.subject = .yes) ∧
    review check_30103694f75a_3 {e with outcome := f} = ((review check_30103694f75a_3 e).1, f check_30103694f75a_3.subject) :=
  ⟨recorded_iff check_30103694f75a_3 e, outcome_independent check_30103694f75a_3 e f⟩
example : tests check_30103694f75a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向。
制度和政策行动的记录与成效分核
-/
def check_b9136bcbbbc2_3 : Rule :=
  ⟨"促进民营经济发展工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向"⟩
theorem rule_b9136bcbbbc2_3 (e : Evidence) (f : String → Fact) :
    ((review check_b9136bcbbbc2_3 e).1 = .recorded ↔
      check_b9136bcbbbc2_3.verbs ≠ [] ∧ e.scope check_b9136bcbbbc2_3.context = .yes ∧
      e.sameSubject check_b9136bcbbbc2_3.subject = .yes ∧
      ∀ v ∈ check_b9136bcbbbc2_3.verbs, e.measure v check_b9136bcbbbc2_3.subject = .yes) ∧
    review check_b9136bcbbbc2_3 {e with outcome := f} = ((review check_b9136bcbbbc2_3 e).1, f check_b9136bcbbbc2_3.subject) :=
  ⟨recorded_iff check_b9136bcbbbc2_3 e, outcome_independent check_b9136bcbbbc2_3 e f⟩
example : tests check_b9136bcbbbc2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五条（节选）　本市实行河长制，各级河长分级分段组织领导、统筹协调本行政区域内相应江河湖库的水资源保护、水域岸线管理、水污染防治、水生态环境治理等工作，依法监督相关单位履行职责。
制度和政策行动的记录与成效分核
-/
def check_a2ce1adef102_5 : Rule :=
  ⟨"本市", ["实行"], "河长制，各级河长分级分段组织领导、统筹协调本行政区域内相应江河湖库的水资源保护、水域岸线管理、水污染防治、水生态环境治理等工作，依法监督相关单位履行职责"⟩
theorem rule_a2ce1adef102_5 (e : Evidence) (f : String → Fact) :
    ((review check_a2ce1adef102_5 e).1 = .recorded ↔
      check_a2ce1adef102_5.verbs ≠ [] ∧ e.scope check_a2ce1adef102_5.context = .yes ∧
      e.sameSubject check_a2ce1adef102_5.subject = .yes ∧
      ∀ v ∈ check_a2ce1adef102_5.verbs, e.measure v check_a2ce1adef102_5.subject = .yes) ∧
    review check_a2ce1adef102_5 {e with outcome := f} = ((review check_a2ce1adef102_5 e).1, f check_a2ce1adef102_5.subject) :=
  ⟨recorded_iff check_a2ce1adef102_5 e, outcome_independent check_a2ce1adef102_5 e f⟩
example : tests check_a2ce1adef102_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第四条（节选）　河长制坚持生态优先、绿色发展，河长领导、部门联动，综合治理、公众参与的原则，构建责任明确、协调有序、监管严格、保护有力的河流管理保护体制机制。
制度和政策行动的记录与成效分核
-/
def check_f39c581669da_4 : Rule :=
  ⟨"河长制", ["坚持"], "生态优先、绿色发展，河长领导、部门联动，综合治理、公众参与的原则，构建责任明确、协调有序、监管严格、保护有力的河流管理保护体制机制"⟩
theorem rule_f39c581669da_4 (e : Evidence) (f : String → Fact) :
    ((review check_f39c581669da_4 e).1 = .recorded ↔
      check_f39c581669da_4.verbs ≠ [] ∧ e.scope check_f39c581669da_4.context = .yes ∧
      e.sameSubject check_f39c581669da_4.subject = .yes ∧
      ∀ v ∈ check_f39c581669da_4.verbs, e.measure v check_f39c581669da_4.subject = .yes) ∧
    review check_f39c581669da_4 {e with outcome := f} = ((review check_f39c581669da_4 e).1, f check_f39c581669da_4.subject) :=
  ⟨recorded_iff check_f39c581669da_4 e, outcome_independent check_f39c581669da_4 e f⟩
example : tests check_f39c581669da_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三条（节选）　消防工作坚持中国共产党的领导。
制度和政策行动的记录与成效分核
-/
def check_e044c29a15fc_3 : Rule :=
  ⟨"消防工作", ["坚持"], "中国共产党的领导"⟩
theorem rule_e044c29a15fc_3 (e : Evidence) (f : String → Fact) :
    ((review check_e044c29a15fc_3 e).1 = .recorded ↔
      check_e044c29a15fc_3.verbs ≠ [] ∧ e.scope check_e044c29a15fc_3.context = .yes ∧
      e.sameSubject check_e044c29a15fc_3.subject = .yes ∧
      ∀ v ∈ check_e044c29a15fc_3.verbs, e.measure v check_e044c29a15fc_3.subject = .yes) ∧
    review check_e044c29a15fc_3 {e with outcome := f} = ((review check_e044c29a15fc_3 e).1, f check_e044c29a15fc_3.subject) :=
  ⟨recorded_iff check_e044c29a15fc_3 e, outcome_independent check_e044c29a15fc_3 e f⟩
example : tests check_e044c29a15fc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十七条（节选）　市消防救援机构会同有关部门将消防安全纳入本市社会信用体系建设，完善消防安全信用监管制度和评价标准，推动消防安全守信激励、失信惩戒。
制度和政策行动的记录与成效分核
-/
def check_e044c29a15fc_67 : Rule :=
  ⟨"市消防救援机构会同有关部门将消防安全纳入本市社会信用体系建设，", ["完善"], "消防安全信用监管制度和评价标准，推动消防安全守信激励、失信惩戒"⟩
theorem rule_e044c29a15fc_67 (e : Evidence) (f : String → Fact) :
    ((review check_e044c29a15fc_67 e).1 = .recorded ↔
      check_e044c29a15fc_67.verbs ≠ [] ∧ e.scope check_e044c29a15fc_67.context = .yes ∧
      e.sameSubject check_e044c29a15fc_67.subject = .yes ∧
      ∀ v ∈ check_e044c29a15fc_67.verbs, e.measure v check_e044c29a15fc_67.subject = .yes) ∧
    review check_e044c29a15fc_67 {e with outcome := f} = ((review check_e044c29a15fc_67 e).1, f check_e044c29a15fc_67.subject) :=
  ⟨recorded_iff check_e044c29a15fc_67 e, outcome_independent check_e044c29a15fc_67 e f⟩
example : tests check_e044c29a15fc_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第四条（节选）　湿地保护遵循严格保护、分级管理、科学利用、多方参与的原则。
制度和政策行动的记录与成效分核
-/
def check_9640681e89ec_4 : Rule :=
  ⟨"湿地保护", ["遵循"], "严格保护、分级管理、科学利用、多方参与的原则"⟩
theorem rule_9640681e89ec_4 (e : Evidence) (f : String → Fact) :
    ((review check_9640681e89ec_4 e).1 = .recorded ↔
      check_9640681e89ec_4.verbs ≠ [] ∧ e.scope check_9640681e89ec_4.context = .yes ∧
      e.sameSubject check_9640681e89ec_4.subject = .yes ∧
      ∀ v ∈ check_9640681e89ec_4.verbs, e.measure v check_9640681e89ec_4.subject = .yes) ∧
    review check_9640681e89ec_4 {e with outcome := f} = ((review check_9640681e89ec_4 e).1, f check_9640681e89ec_4.subject) :=
  ⟨recorded_iff check_9640681e89ec_4 e, outcome_independent check_9640681e89ec_4 e f⟩
example : tests check_9640681e89ec_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十二条（节选）　区县（自治县）人民政府应按照国家和市的卫生城市标准，制订创建规划，加强卫生基础设施建设，提高社会卫生管理和总体卫生水平，按期达到卫生城市的目标。
制度和政策行动的记录与成效分核
-/
def check_bd80839530a4_12 : Rule :=
  ⟨"区县（自治县）人民政府应按照国家和市的卫生城市标准，制订创建规划，", ["加强"], "卫生基础设施建设，提高社会卫生管理和总体卫生水平，按期达到卫生城市的目标"⟩
theorem rule_bd80839530a4_12 (e : Evidence) (f : String → Fact) :
    ((review check_bd80839530a4_12 e).1 = .recorded ↔
      check_bd80839530a4_12.verbs ≠ [] ∧ e.scope check_bd80839530a4_12.context = .yes ∧
      e.sameSubject check_bd80839530a4_12.subject = .yes ∧
      ∀ v ∈ check_bd80839530a4_12.verbs, e.measure v check_bd80839530a4_12.subject = .yes) ∧
    review check_bd80839530a4_12 {e with outcome := f} = ((review check_bd80839530a4_12 e).1, f check_bd80839530a4_12.subject) :=
  ⟨recorded_iff check_bd80839530a4_12 e, outcome_independent check_bd80839530a4_12 e f⟩
example : tests check_bd80839530a4_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三条（节选）　生态环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_35b3ceb95a12_3 : Rule :=
  ⟨"生态环境保护", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_35b3ceb95a12_3 (e : Evidence) (f : String → Fact) :
    ((review check_35b3ceb95a12_3 e).1 = .recorded ↔
      check_35b3ceb95a12_3.verbs ≠ [] ∧ e.scope check_35b3ceb95a12_3.context = .yes ∧
      e.sameSubject check_35b3ceb95a12_3.subject = .yes ∧
      ∀ v ∈ check_35b3ceb95a12_3.verbs, e.measure v check_35b3ceb95a12_3.subject = .yes) ∧
    review check_35b3ceb95a12_3 {e with outcome := f} = ((review check_35b3ceb95a12_3 e).1, f check_35b3ceb95a12_3.subject) :=
  ⟨recorded_iff check_35b3ceb95a12_3 e, outcome_independent check_35b3ceb95a12_3 e f⟩
example : tests check_35b3ceb95a12_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第八条（节选）　本市根据国家区域协调发展战略和区域重大战略，加强生态文明宣传教育合作，推进生态文明宣传教育协同发展。
制度和政策行动的记录与成效分核
-/
def check_37dd5b3ab33a_8 : Rule :=
  ⟨"本市根据国家区域协调发展战略和区域重大战略，", ["加强"], "生态文明宣传教育合作，推进生态文明宣传教育协同发展"⟩
theorem rule_37dd5b3ab33a_8 (e : Evidence) (f : String → Fact) :
    ((review check_37dd5b3ab33a_8 e).1 = .recorded ↔
      check_37dd5b3ab33a_8.verbs ≠ [] ∧ e.scope check_37dd5b3ab33a_8.context = .yes ∧
      e.sameSubject check_37dd5b3ab33a_8.subject = .yes ∧
      ∀ v ∈ check_37dd5b3ab33a_8.verbs, e.measure v check_37dd5b3ab33a_8.subject = .yes) ∧
    review check_37dd5b3ab33a_8 {e with outcome := f} = ((review check_37dd5b3ab33a_8 e).1, f check_37dd5b3ab33a_8.subject) :=
  ⟨recorded_iff check_37dd5b3ab33a_8 e, outcome_independent check_37dd5b3ab33a_8 e f⟩
example : tests check_37dd5b3ab33a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三十八条（节选）　矿山地质环境保护与土地复垦，坚持预防为主、防治结合，边开采边治理，谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则。
制度和政策行动的记录与成效分核
-/
def check_6a8481b08d26_38 : Rule :=
  ⟨"矿山地质环境保护与土地复垦，", ["坚持"], "预防为主、防治结合，边开采边治理，谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则"⟩
theorem rule_6a8481b08d26_38 (e : Evidence) (f : String → Fact) :
    ((review check_6a8481b08d26_38 e).1 = .recorded ↔
      check_6a8481b08d26_38.verbs ≠ [] ∧ e.scope check_6a8481b08d26_38.context = .yes ∧
      e.sameSubject check_6a8481b08d26_38.subject = .yes ∧
      ∀ v ∈ check_6a8481b08d26_38.verbs, e.measure v check_6a8481b08d26_38.subject = .yes) ∧
    review check_6a8481b08d26_38 {e with outcome := f} = ((review check_6a8481b08d26_38 e).1, f check_6a8481b08d26_38.subject) :=
  ⟨recorded_iff check_6a8481b08d26_38 e, outcome_independent check_6a8481b08d26_38 e f⟩
example : tests check_6a8481b08d26_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二十条（节选）　国有和集体企业实行厂务公开，其职工代表大会应加强对企业财务收支的监督，重大的赞助、捐赠等开支项目应经职工代表大会审议。
制度和政策行动的记录与成效分核
-/
def check_e2af3ded93f5_20 : Rule :=
  ⟨"国有和集体企业", ["实行"], "厂务公开，其职工代表大会应加强对企业财务收支的监督，重大的赞助、捐赠等开支项目应经职工代表大会审议"⟩
theorem rule_e2af3ded93f5_20 (e : Evidence) (f : String → Fact) :
    ((review check_e2af3ded93f5_20 e).1 = .recorded ↔
      check_e2af3ded93f5_20.verbs ≠ [] ∧ e.scope check_e2af3ded93f5_20.context = .yes ∧
      e.sameSubject check_e2af3ded93f5_20.subject = .yes ∧
      ∀ v ∈ check_e2af3ded93f5_20.verbs, e.measure v check_e2af3ded93f5_20.subject = .yes) ∧
    review check_e2af3ded93f5_20 {e with outcome := f} = ((review check_e2af3ded93f5_20 e).1, f check_e2af3ded93f5_20.subject) :=
  ⟨recorded_iff check_e2af3ded93f5_20 e, outcome_independent check_e2af3ded93f5_20 e f⟩
example : tests check_e2af3ded93f5_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第三条（节选）　禁毒工作实行预防为主、综合治理和禁种、禁制、禁贩、禁吸并举的方针。
制度和政策行动的记录与成效分核
-/
def check_ed1e06f43f4a_3 : Rule :=
  ⟨"禁毒工作", ["实行"], "预防为主、综合治理和禁种、禁制、禁贩、禁吸并举的方针"⟩
theorem rule_ed1e06f43f4a_3 (e : Evidence) (f : String → Fact) :
    ((review check_ed1e06f43f4a_3 e).1 = .recorded ↔
      check_ed1e06f43f4a_3.verbs ≠ [] ∧ e.scope check_ed1e06f43f4a_3.context = .yes ∧
      e.sameSubject check_ed1e06f43f4a_3.subject = .yes ∧
      ∀ v ∈ check_ed1e06f43f4a_3.verbs, e.measure v check_ed1e06f43f4a_3.subject = .yes) ∧
    review check_ed1e06f43f4a_3 {e with outcome := f} = ((review check_ed1e06f43f4a_3 e).1, f check_ed1e06f43f4a_3.subject) :=
  ⟨recorded_iff check_ed1e06f43f4a_3 e, outcome_independent check_ed1e06f43f4a_3 e f⟩
example : tests check_ed1e06f43f4a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第四条（节选）　禁毒工作实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_ed1e06f43f4a_4 : Rule :=
  ⟨"禁毒工作", ["实行"], "政府统一领导，有关部门各负其责，社会广泛参与的工作机制"⟩
theorem rule_ed1e06f43f4a_4 (e : Evidence) (f : String → Fact) :
    ((review check_ed1e06f43f4a_4 e).1 = .recorded ↔
      check_ed1e06f43f4a_4.verbs ≠ [] ∧ e.scope check_ed1e06f43f4a_4.context = .yes ∧
      e.sameSubject check_ed1e06f43f4a_4.subject = .yes ∧
      ∀ v ∈ check_ed1e06f43f4a_4.verbs, e.measure v check_ed1e06f43f4a_4.subject = .yes) ∧
    review check_ed1e06f43f4a_4 {e with outcome := f} = ((review check_ed1e06f43f4a_4 e).1, f check_ed1e06f43f4a_4.subject) :=
  ⟨recorded_iff check_ed1e06f43f4a_4 e, outcome_independent check_ed1e06f43f4a_4 e f⟩
example : tests check_ed1e06f43f4a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第二十八条（节选）　戒毒工作坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等措施帮助吸毒成瘾人员戒除毒瘾，教育和挽救吸毒人员。
制度和政策行动的记录与成效分核
-/
def check_ed1e06f43f4a_28 : Rule :=
  ⟨"戒毒工作", ["坚持"], "以人为本、科学戒毒、综合矫治、关怀救助的原则，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等措施帮助吸毒成瘾人员戒除毒瘾，教育和挽救吸毒人员"⟩
theorem rule_ed1e06f43f4a_28 (e : Evidence) (f : String → Fact) :
    ((review check_ed1e06f43f4a_28 e).1 = .recorded ↔
      check_ed1e06f43f4a_28.verbs ≠ [] ∧ e.scope check_ed1e06f43f4a_28.context = .yes ∧
      e.sameSubject check_ed1e06f43f4a_28.subject = .yes ∧
      ∀ v ∈ check_ed1e06f43f4a_28.verbs, e.measure v check_ed1e06f43f4a_28.subject = .yes) ∧
    review check_ed1e06f43f4a_28 {e with outcome := f} = ((review check_ed1e06f43f4a_28 e).1, f check_ed1e06f43f4a_28.subject) :=
  ⟨recorded_iff check_ed1e06f43f4a_28 e, outcome_independent check_ed1e06f43f4a_28 e f⟩
example : tests check_ed1e06f43f4a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第三条（节选）　科协坚持科学技术是第一生产力的思想，贯彻国家科学技术的方针政策，促进科教兴渝战略和可持续发展战略的实施，促进科学技术的繁荣和发展，促进科学技术的普及和推广，促进科学技术人才的成长和提高，促进科学技术与经济的结合，为社会主义物质文明和精神文明建设服务。
制度和政策行动的记录与成效分核
-/
def check_0f5af2aa51fa_3 : Rule :=
  ⟨"科协", ["坚持"], "科学技术是第一生产力的思想，贯彻国家科学技术的方针政策，促进科教兴渝战略和可持续发展战略的实施，促进科学技术的繁荣和发展，促进科学技术的普及和推广，促进科学技术人才的成长和提高，促进科学技术与经济的结合，为社会主义物质文明和精神文明建设服务"⟩
theorem rule_0f5af2aa51fa_3 (e : Evidence) (f : String → Fact) :
    ((review check_0f5af2aa51fa_3 e).1 = .recorded ↔
      check_0f5af2aa51fa_3.verbs ≠ [] ∧ e.scope check_0f5af2aa51fa_3.context = .yes ∧
      e.sameSubject check_0f5af2aa51fa_3.subject = .yes ∧
      ∀ v ∈ check_0f5af2aa51fa_3.verbs, e.measure v check_0f5af2aa51fa_3.subject = .yes) ∧
    review check_0f5af2aa51fa_3 {e with outcome := f} = ((review check_0f5af2aa51fa_3 e).1, f check_0f5af2aa51fa_3.subject) :=
  ⟨recorded_iff check_0f5af2aa51fa_3 e, outcome_independent check_0f5af2aa51fa_3 e f⟩
example : tests check_0f5af2aa51fa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三条（节选）　科技创新工作坚持党的领导，发挥政府的促进和保障作用，激发各类创新主体活力；
制度和政策行动的记录与成效分核
-/
def check_5d8cb914bc4c_3 : Rule :=
  ⟨"科技创新工作", ["坚持"], "党的领导，发挥政府的促进和保障作用，激发各类创新主体活力"⟩
theorem rule_5d8cb914bc4c_3 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_3 e).1 = .recorded ↔
      check_5d8cb914bc4c_3.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_3.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_3.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_3.verbs, e.measure v check_5d8cb914bc4c_3.subject = .yes) ∧
    review check_5d8cb914bc4c_3 {e with outcome := f} = ((review check_5d8cb914bc4c_3 e).1, f check_5d8cb914bc4c_3.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_3 e, outcome_independent check_5d8cb914bc4c_3 e f⟩
example : tests check_5d8cb914bc4c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三条（节选）　精神卫生工作坚持预防为主的方针，遵循预防、治疗和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制。
制度和政策行动的记录与成效分核
-/
def check_a2c7177e9fd0_3 : Rule :=
  ⟨"精神卫生工作", ["坚持"], "预防为主的方针，遵循预防、治疗和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制"⟩
theorem rule_a2c7177e9fd0_3 (e : Evidence) (f : String → Fact) :
    ((review check_a2c7177e9fd0_3 e).1 = .recorded ↔
      check_a2c7177e9fd0_3.verbs ≠ [] ∧ e.scope check_a2c7177e9fd0_3.context = .yes ∧
      e.sameSubject check_a2c7177e9fd0_3.subject = .yes ∧
      ∀ v ∈ check_a2c7177e9fd0_3.verbs, e.measure v check_a2c7177e9fd0_3.subject = .yes) ∧
    review check_a2c7177e9fd0_3 {e with outcome := f} = ((review check_a2c7177e9fd0_3 e).1, f check_a2c7177e9fd0_3.subject) :=
  ⟨recorded_iff check_a2c7177e9fd0_3 e, outcome_independent check_a2c7177e9fd0_3 e f⟩
example : tests check_a2c7177e9fd0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十二条（节选）　行政事业性收费实行收缴分离。
制度和政策行动的记录与成效分核
-/
def check_c7cd60342733_22 : Rule :=
  ⟨"行政事业性收费", ["实行"], "收缴分离"⟩
theorem rule_c7cd60342733_22 (e : Evidence) (f : String → Fact) :
    ((review check_c7cd60342733_22 e).1 = .recorded ↔
      check_c7cd60342733_22.verbs ≠ [] ∧ e.scope check_c7cd60342733_22.context = .yes ∧
      e.sameSubject check_c7cd60342733_22.subject = .yes ∧
      ∀ v ∈ check_c7cd60342733_22.verbs, e.measure v check_c7cd60342733_22.subject = .yes) ∧
    review check_c7cd60342733_22 {e with outcome := f} = ((review check_c7cd60342733_22 e).1, f check_c7cd60342733_22.subject) :=
  ⟨recorded_iff check_c7cd60342733_22 e, outcome_independent check_c7cd60342733_22 e f⟩
example : tests check_c7cd60342733_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第三十五条（节选）　用材林实行小面积皆伐或择伐，采伐后应在两年内完成更新造林。
制度和政策行动的记录与成效分核
-/
def check_57f5748c07d4_35 : Rule :=
  ⟨"用材林", ["实行"], "小面积皆伐或择伐，采伐后应在两年内完成更新造林"⟩
theorem rule_57f5748c07d4_35 (e : Evidence) (f : String → Fact) :
    ((review check_57f5748c07d4_35 e).1 = .recorded ↔
      check_57f5748c07d4_35.verbs ≠ [] ∧ e.scope check_57f5748c07d4_35.context = .yes ∧
      e.sameSubject check_57f5748c07d4_35.subject = .yes ∧
      ∀ v ∈ check_57f5748c07d4_35.verbs, e.measure v check_57f5748c07d4_35.subject = .yes) ∧
    review check_57f5748c07d4_35 {e with outcome := f} = ((review check_57f5748c07d4_35 e).1, f check_57f5748c07d4_35.subject) :=
  ⟨recorded_iff check_57f5748c07d4_35 e, outcome_independent check_57f5748c07d4_35 e f⟩
example : tests check_57f5748c07d4_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三条（节选）　食品小作坊和食品摊贩的食品安全监督管理实行属地原则，坚持预防为主、风险管理、综合治理、规范引导、社会共治。
制度和政策行动的记录与成效分核
-/
def check_979be1d2888f_3 : Rule :=
  ⟨"食品小作坊和食品摊贩的食品安全监督管理", ["实行"], "属地原则，坚持预防为主、风险管理、综合治理、规范引导、社会共治"⟩
theorem rule_979be1d2888f_3 (e : Evidence) (f : String → Fact) :
    ((review check_979be1d2888f_3 e).1 = .recorded ↔
      check_979be1d2888f_3.verbs ≠ [] ∧ e.scope check_979be1d2888f_3.context = .yes ∧
      e.sameSubject check_979be1d2888f_3.subject = .yes ∧
      ∀ v ∈ check_979be1d2888f_3.verbs, e.measure v check_979be1d2888f_3.subject = .yes) ∧
    review check_979be1d2888f_3 {e with outcome := f} = ((review check_979be1d2888f_3 e).1, f check_979be1d2888f_3.subject) :=
  ⟨recorded_iff check_979be1d2888f_3 e, outcome_independent check_979be1d2888f_3 e f⟩
example : tests check_979be1d2888f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
