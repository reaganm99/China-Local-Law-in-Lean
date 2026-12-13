import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十九条（节选）　鼓励建立人才中介服务行业组织，协调行业内部活动，规范职业道德，促进公平竞争，提高服务质量，维护行业成员的合法权益。
地方行动与政策成效分开记录
-/
def check_e0cc60f4ad96_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "建立人才中介服务行业组织，协调行业内部活动，规范职业道德，促进公平竞争，提高服务质量，维护行业成员的合法权益"⟩
theorem rule_e0cc60f4ad96_19 (e : Evidence) (f : String → Fact) :
    ((review check_e0cc60f4ad96_19 e).1 = .recorded ↔
      check_e0cc60f4ad96_19.verbs ≠ [] ∧ e.scope check_e0cc60f4ad96_19.context = .yes ∧
      e.sameSubject check_e0cc60f4ad96_19.subject = .yes ∧
      ∀ v ∈ check_e0cc60f4ad96_19.verbs, e.measure v check_e0cc60f4ad96_19.subject = .yes) ∧
    review check_e0cc60f4ad96_19 {e with outcome := f} = ((review check_e0cc60f4ad96_19 e).1, f check_e0cc60f4ad96_19.subject) :=
  ⟨recorded_iff check_e0cc60f4ad96_19 e, outcome_independent check_e0cc60f4ad96_19 e f⟩
example : tests check_e0cc60f4ad96_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四条（节选）　代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
地方行动与政策成效分开记录
-/
def check_0e2a86c0d302_4 : Rule :=
  ⟨"代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_0e2a86c0d302_4 (e : Evidence) (f : String → Fact) :
    ((review check_0e2a86c0d302_4 e).1 = .recorded ↔
      check_0e2a86c0d302_4.verbs ≠ [] ∧ e.scope check_0e2a86c0d302_4.context = .yes ∧
      e.sameSubject check_0e2a86c0d302_4.subject = .yes ∧
      ∀ v ∈ check_0e2a86c0d302_4.verbs, e.measure v check_0e2a86c0d302_4.subject = .yes) ∧
    review check_0e2a86c0d302_4 {e with outcome := f} = ((review check_0e2a86c0d302_4 e).1, f check_0e2a86c0d302_4.subject) :=
  ⟨recorded_iff check_0e2a86c0d302_4 e, outcome_independent check_0e2a86c0d302_4 e f⟩
example : tests check_0e2a86c0d302_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第二条（节选）　建立集体合同制度的企业，均应遵守本条例。
地方行动与政策成效分开记录
-/
def check_ba35a0ef2261_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "集体合同制度的企业，均应遵守本条例"⟩
theorem rule_ba35a0ef2261_2 (e : Evidence) (f : String → Fact) :
    ((review check_ba35a0ef2261_2 e).1 = .recorded ↔
      check_ba35a0ef2261_2.verbs ≠ [] ∧ e.scope check_ba35a0ef2261_2.context = .yes ∧
      e.sameSubject check_ba35a0ef2261_2.subject = .yes ∧
      ∀ v ∈ check_ba35a0ef2261_2.verbs, e.measure v check_ba35a0ef2261_2.subject = .yes) ∧
    review check_ba35a0ef2261_2 {e with outcome := f} = ((review check_ba35a0ef2261_2 e).1, f check_ba35a0ef2261_2.subject) :=
  ⟨recorded_iff check_ba35a0ef2261_2 e, outcome_independent check_ba35a0ef2261_2 e f⟩
example : tests check_ba35a0ef2261_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第二十七条（节选）　劳动行政部门协调处理因签订集体合同发生的争议，应组织同级工会代表、企业方面代表以及其他有关方面的代表共同进行。
地方行动与政策成效分开记录
-/
def check_ba35a0ef2261_27 : Rule :=
  ⟨"劳动行政部门", ["协调"], "处理因签订集体合同发生的争议，应组织同级工会代表、企业方面代表以及其他有关方面的代表共同进行"⟩
theorem rule_ba35a0ef2261_27 (e : Evidence) (f : String → Fact) :
    ((review check_ba35a0ef2261_27 e).1 = .recorded ↔
      check_ba35a0ef2261_27.verbs ≠ [] ∧ e.scope check_ba35a0ef2261_27.context = .yes ∧
      e.sameSubject check_ba35a0ef2261_27.subject = .yes ∧
      ∀ v ∈ check_ba35a0ef2261_27.verbs, e.measure v check_ba35a0ef2261_27.subject = .yes) ∧
    review check_ba35a0ef2261_27 {e with outcome := f} = ((review check_ba35a0ef2261_27 e).1, f check_ba35a0ef2261_27.subject) :=
  ⟨recorded_iff check_ba35a0ef2261_27 e, outcome_independent check_ba35a0ef2261_27 e f⟩
example : tests check_ba35a0ef2261_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第二十条（节选）　开展备案审查工作，采取主动审查、依申请审查、移送审查、专项审查和联合审查等方式进行。
地方行动与政策成效分开记录
-/
def check_53cb005f1437_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "备案审查工作，采取主动审查、依申请审查、移送审查、专项审查和联合审查等方式进行"⟩
theorem rule_53cb005f1437_20 (e : Evidence) (f : String → Fact) :
    ((review check_53cb005f1437_20 e).1 = .recorded ↔
      check_53cb005f1437_20.verbs ≠ [] ∧ e.scope check_53cb005f1437_20.context = .yes ∧
      e.sameSubject check_53cb005f1437_20.subject = .yes ∧
      ∀ v ∈ check_53cb005f1437_20.verbs, e.measure v check_53cb005f1437_20.subject = .yes) ∧
    review check_53cb005f1437_20 {e with outcome := f} = ((review check_53cb005f1437_20 e).1, f check_53cb005f1437_20.subject) :=
  ⟨recorded_iff check_53cb005f1437_20 e, outcome_independent check_53cb005f1437_20 e f⟩
example : tests check_53cb005f1437_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第二十四条（节选）　鼓励和支持有条件的医疗卫生机构、科研院所、高等学校等开展地方病病因、防治药品的研究和防治新方法、新技术的推广。
同一事项的两项地方行动记录
-/
def check_cc6f32264b6f_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "有条件的医疗卫生机构、科研院所、高等学校等开展地方病病因、防治药品的研究和防治新方法、新技术的推广"⟩
theorem rule_cc6f32264b6f_24 (e : Evidence) (f : String → Fact) :
    ((review check_cc6f32264b6f_24 e).1 = .recorded ↔
      check_cc6f32264b6f_24.verbs ≠ [] ∧ e.scope check_cc6f32264b6f_24.context = .yes ∧
      e.sameSubject check_cc6f32264b6f_24.subject = .yes ∧
      ∀ v ∈ check_cc6f32264b6f_24.verbs, e.measure v check_cc6f32264b6f_24.subject = .yes) ∧
    review check_cc6f32264b6f_24 {e with outcome := f} = ((review check_cc6f32264b6f_24 e).1, f check_cc6f32264b6f_24.subject) :=
  ⟨recorded_iff check_cc6f32264b6f_24 e, outcome_independent check_cc6f32264b6f_24 e f⟩
example : tests check_cc6f32264b6f_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十九条（节选）　加强对客运车辆乱停乱靠、非法营运、拒载等不文明行为的管理，维护正常的客运市场秩序；
地方行动与政策成效分开记录
-/
def check_6a364033d690_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对客运车辆乱停乱靠、非法营运、拒载等不文明行为的管理，维护正常的客运市场秩序"⟩
theorem rule_6a364033d690_39 (e : Evidence) (f : String → Fact) :
    ((review check_6a364033d690_39 e).1 = .recorded ↔
      check_6a364033d690_39.verbs ≠ [] ∧ e.scope check_6a364033d690_39.context = .yes ∧
      e.sameSubject check_6a364033d690_39.subject = .yes ∧
      ∀ v ∈ check_6a364033d690_39.verbs, e.measure v check_6a364033d690_39.subject = .yes) ∧
    review check_6a364033d690_39 {e with outcome := f} = ((review check_6a364033d690_39 e).1, f check_6a364033d690_39.subject) :=
  ⟨recorded_iff check_6a364033d690_39 e, outcome_independent check_6a364033d690_39 e f⟩
example : tests check_6a364033d690_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十七条（节选）　鼓励其他生产经营单位投保安全生产责任保险。
地方行动与政策成效分开记录
-/
def check_d5ea0dcba52e_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其他生产经营单位投保安全生产责任保险"⟩
theorem rule_d5ea0dcba52e_27 (e : Evidence) (f : String → Fact) :
    ((review check_d5ea0dcba52e_27 e).1 = .recorded ↔
      check_d5ea0dcba52e_27.verbs ≠ [] ∧ e.scope check_d5ea0dcba52e_27.context = .yes ∧
      e.sameSubject check_d5ea0dcba52e_27.subject = .yes ∧
      ∀ v ∈ check_d5ea0dcba52e_27.verbs, e.measure v check_d5ea0dcba52e_27.subject = .yes) ∧
    review check_d5ea0dcba52e_27 {e with outcome := f} = ((review check_d5ea0dcba52e_27 e).1, f check_d5ea0dcba52e_27.subject) :=
  ⟨recorded_iff check_d5ea0dcba52e_27 e, outcome_independent check_d5ea0dcba52e_27 e f⟩
example : tests check_d5ea0dcba52e_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第三十四条（节选）　本省建立党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的城乡基层社会治理体系，提高平安建设的基层组织、基础工作、基本能力建设水平。
地方行动与政策成效分开记录
-/
def check_2398f0b83a2f_34 : Rule :=
  ⟨"本省", ["建立"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的城乡基层社会治理体系，提高平安建设的基层组织、基础工作、基本能力建设水平"⟩
theorem rule_2398f0b83a2f_34 (e : Evidence) (f : String → Fact) :
    ((review check_2398f0b83a2f_34 e).1 = .recorded ↔
      check_2398f0b83a2f_34.verbs ≠ [] ∧ e.scope check_2398f0b83a2f_34.context = .yes ∧
      e.sameSubject check_2398f0b83a2f_34.subject = .yes ∧
      ∀ v ∈ check_2398f0b83a2f_34.verbs, e.measure v check_2398f0b83a2f_34.subject = .yes) ∧
    review check_2398f0b83a2f_34 {e with outcome := f} = ((review check_2398f0b83a2f_34 e).1, f check_2398f0b83a2f_34.subject) :=
  ⟨recorded_iff check_2398f0b83a2f_34 e, outcome_independent check_2398f0b83a2f_34 e f⟩
example : tests check_2398f0b83a2f_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三十二条（节选）　鼓励银行业金融机构健全民营企业和个体工商户金融服务体系，开发信贷产品，增加信贷投入，完善授信制度，加大信用贷款、中长期贷款投放力度，扩大无还本续贷业务规模，简化贷款审批条件和程序，降低民营企业和个体工商户融资门槛和融资成本。
地方行动与政策成效分开记录
-/
def check_f5bc3fadea96_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "银行业金融机构健全民营企业和个体工商户金融服务体系，开发信贷产品，增加信贷投入，完善授信制度，加大信用贷款、中长期贷款投放力度，扩大无还本续贷业务规模，简化贷款审批条件和程序，降低民营企业和个体工商户融资门槛和融资成本"⟩
theorem rule_f5bc3fadea96_32 (e : Evidence) (f : String → Fact) :
    ((review check_f5bc3fadea96_32 e).1 = .recorded ↔
      check_f5bc3fadea96_32.verbs ≠ [] ∧ e.scope check_f5bc3fadea96_32.context = .yes ∧
      e.sameSubject check_f5bc3fadea96_32.subject = .yes ∧
      ∀ v ∈ check_f5bc3fadea96_32.verbs, e.measure v check_f5bc3fadea96_32.subject = .yes) ∧
    review check_f5bc3fadea96_32 {e with outcome := f} = ((review check_f5bc3fadea96_32 e).1, f check_f5bc3fadea96_32.subject) :=
  ⟨recorded_iff check_f5bc3fadea96_32 e, outcome_independent check_f5bc3fadea96_32 e f⟩
example : tests check_f5bc3fadea96_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十七条（节选）　优化水资源配置，兼顾上下游、左右岸和有关地区之间的利益，推进河湖连通，实现多源互补，恢复流域生态功能。
地方行动与政策成效分开记录
-/
def check_900383ee45fc_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "水资源配置，兼顾上下游、左右岸和有关地区之间的利益，推进河湖连通，实现多源互补，恢复流域生态功能"⟩
theorem rule_900383ee45fc_17 (e : Evidence) (f : String → Fact) :
    ((review check_900383ee45fc_17 e).1 = .recorded ↔
      check_900383ee45fc_17.verbs ≠ [] ∧ e.scope check_900383ee45fc_17.context = .yes ∧
      e.sameSubject check_900383ee45fc_17.subject = .yes ∧
      ∀ v ∈ check_900383ee45fc_17.verbs, e.measure v check_900383ee45fc_17.subject = .yes) ∧
    review check_900383ee45fc_17 {e with outcome := f} = ((review check_900383ee45fc_17 e).1, f check_900383ee45fc_17.subject) :=
  ⟨recorded_iff check_900383ee45fc_17 e, outcome_independent check_900383ee45fc_17 e f⟩
example : tests check_900383ee45fc_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十条（节选）　本省开展信用城市、信用乡镇(街道)、示范村（居）民委员会、示范社区等创建活动，推动诚信社会建设。
地方行动与政策成效分开记录
-/
def check_6a9c7b1d79ed_10 : Rule :=
  ⟨"本省", ["开展"], "信用城市、信用乡镇(街道)、示范村（居）民委员会、示范社区等创建活动，推动诚信社会建设"⟩
theorem rule_6a9c7b1d79ed_10 (e : Evidence) (f : String → Fact) :
    ((review check_6a9c7b1d79ed_10 e).1 = .recorded ↔
      check_6a9c7b1d79ed_10.verbs ≠ [] ∧ e.scope check_6a9c7b1d79ed_10.context = .yes ∧
      e.sameSubject check_6a9c7b1d79ed_10.subject = .yes ∧
      ∀ v ∈ check_6a9c7b1d79ed_10.verbs, e.measure v check_6a9c7b1d79ed_10.subject = .yes) ∧
    review check_6a9c7b1d79ed_10 {e with outcome := f} = ((review check_6a9c7b1d79ed_10 e).1, f check_6a9c7b1d79ed_10.subject) :=
  ⟨recorded_iff check_6a9c7b1d79ed_10 e, outcome_independent check_6a9c7b1d79ed_10 e f⟩
example : tests check_6a9c7b1d79ed_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
