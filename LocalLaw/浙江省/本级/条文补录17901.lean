import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三条（节选）　推进自贸试验区建设以油品和天然气（以下简称油气）为核心的大宗商品资源配置基地、新型国际贸易中心、国际航运和物流枢纽、数字经济发展示范区和先进制造业集聚区，探索建设中国特色自由贸易港。
制度和政策行动的记录与成效分核
-/
def check_908c937e56f6_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "自贸试验区建设以油品和天然气（以下简称油气）为核心的大宗商品资源配置基地、新型国际贸易中心、国际航运和物流枢纽、数字经济发展示范区和先进制造业集聚区，探索建设中国特色自由贸易港"⟩
theorem rule_908c937e56f6_3 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_3 e).1 = .recorded ↔
      check_908c937e56f6_3.verbs ≠ [] ∧ e.scope check_908c937e56f6_3.context = .yes ∧
      e.sameSubject check_908c937e56f6_3.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_3.verbs, e.measure v check_908c937e56f6_3.subject = .yes) ∧
    review check_908c937e56f6_3 {e with outcome := f} = ((review check_908c937e56f6_3 e).1, f check_908c937e56f6_3.subject) :=
  ⟨recorded_iff check_908c937e56f6_3 e, outcome_independent check_908c937e56f6_3 e f⟩
example : tests check_908c937e56f6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六条（节选）　健全自贸试验区联动创新机制，推进自贸试验区与省人民政府确定的联动创新区政策联动、功能互补、优势叠加，引领全省高质量发展，形成省域全面开放新格局。
制度和政策行动的记录与成效分核
-/
def check_908c937e56f6_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "自贸试验区联动创新机制，推进自贸试验区与省人民政府确定的联动创新区政策联动、功能互补、优势叠加，引领全省高质量发展，形成省域全面开放新格局"⟩
theorem rule_908c937e56f6_6 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_6 e).1 = .recorded ↔
      check_908c937e56f6_6.verbs ≠ [] ∧ e.scope check_908c937e56f6_6.context = .yes ∧
      e.sameSubject check_908c937e56f6_6.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_6.verbs, e.measure v check_908c937e56f6_6.subject = .yes) ∧
    review check_908c937e56f6_6 {e with outcome := f} = ((review check_908c937e56f6_6 e).1, f check_908c937e56f6_6.subject) :=
  ⟨recorded_iff check_908c937e56f6_6 e, outcome_independent check_908c937e56f6_6 e f⟩
example : tests check_908c937e56f6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十七条（节选）　支持自贸试验区建立政府储备和企业储备相结合的粮食储备体系，增强粮食安全保障能力。
制度和政策行动的记录与成效分核
-/
def check_908c937e56f6_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区建立政府储备和企业储备相结合的粮食储备体系，增强粮食安全保障能力"⟩
theorem rule_908c937e56f6_27 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_27 e).1 = .recorded ↔
      check_908c937e56f6_27.verbs ≠ [] ∧ e.scope check_908c937e56f6_27.context = .yes ∧
      e.sameSubject check_908c937e56f6_27.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_27.verbs, e.measure v check_908c937e56f6_27.subject = .yes) ∧
    review check_908c937e56f6_27 {e with outcome := f} = ((review check_908c937e56f6_27 e).1, f check_908c937e56f6_27.subject) :=
  ⟨recorded_iff check_908c937e56f6_27 e, outcome_independent check_908c937e56f6_27 e f⟩
example : tests check_908c937e56f6_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十五条（节选）　支持国内外知名高校、科研机构和高新技术企业在自贸试验区内设立研发机构，建立离岸研发、就地转化的产学研合作机制，推动科研成果转化和制造业优化升级。
制度和政策行动的记录与成效分核
-/
def check_908c937e56f6_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "国内外知名高校、科研机构和高新技术企业在自贸试验区内设立研发机构，建立离岸研发、就地转化的产学研合作机制，推动科研成果转化和制造业优化升级"⟩
theorem rule_908c937e56f6_55 (e : Evidence) (f : String → Fact) :
    ((review check_908c937e56f6_55 e).1 = .recorded ↔
      check_908c937e56f6_55.verbs ≠ [] ∧ e.scope check_908c937e56f6_55.context = .yes ∧
      e.sameSubject check_908c937e56f6_55.subject = .yes ∧
      ∀ v ∈ check_908c937e56f6_55.verbs, e.measure v check_908c937e56f6_55.subject = .yes) ∧
    review check_908c937e56f6_55 {e with outcome := f} = ((review check_908c937e56f6_55 e).1, f check_908c937e56f6_55.subject) :=
  ⟨recorded_iff check_908c937e56f6_55 e, outcome_independent check_908c937e56f6_55 e f⟩
example : tests check_908c937e56f6_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十八条（节选）　推进义乌国际陆港和宁波舟山港一体化发展，探索内陆新型海关监管制度，建立与义乌试验区相适应的跨关区快速通关模式。
制度和政策行动的记录与成效分核
-/
def check_f257573178d3_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "义乌国际陆港和宁波舟山港一体化发展，探索内陆新型海关监管制度，建立与义乌试验区相适应的跨关区快速通关模式"⟩
theorem rule_f257573178d3_18 (e : Evidence) (f : String → Fact) :
    ((review check_f257573178d3_18 e).1 = .recorded ↔
      check_f257573178d3_18.verbs ≠ [] ∧ e.scope check_f257573178d3_18.context = .yes ∧
      e.sameSubject check_f257573178d3_18.subject = .yes ∧
      ∀ v ∈ check_f257573178d3_18.verbs, e.measure v check_f257573178d3_18.subject = .yes) ∧
    review check_f257573178d3_18 {e with outcome := f} = ((review check_f257573178d3_18 e).1, f check_f257573178d3_18.subject) :=
  ⟨recorded_iff check_f257573178d3_18 e, outcome_independent check_f257573178d3_18 e f⟩
example : tests check_f257573178d3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三条（节选）　实施“千万工程”工作坚持中国共产党的领导，贯彻新发展理念，遵循规划统筹、因地制宜、循序渐进、塑形铸魂、共建共享的原则，完善党建引领、政府主导、农民主体、社会参与的工作体系。
制度和政策行动的记录与成效分核
-/
def check_d8a1775960fc_3 : Rule :=
  ⟨"实施“千万工程”工作", ["坚持"], "中国共产党的领导，贯彻新发展理念，遵循规划统筹、因地制宜、循序渐进、塑形铸魂、共建共享的原则，完善党建引领、政府主导、农民主体、社会参与的工作体系"⟩
theorem rule_d8a1775960fc_3 (e : Evidence) (f : String → Fact) :
    ((review check_d8a1775960fc_3 e).1 = .recorded ↔
      check_d8a1775960fc_3.verbs ≠ [] ∧ e.scope check_d8a1775960fc_3.context = .yes ∧
      e.sameSubject check_d8a1775960fc_3.subject = .yes ∧
      ∀ v ∈ check_d8a1775960fc_3.verbs, e.measure v check_d8a1775960fc_3.subject = .yes) ∧
    review check_d8a1775960fc_3 {e with outcome := f} = ((review check_d8a1775960fc_3 e).1, f check_d8a1775960fc_3.subject) :=
  ⟨recorded_iff check_d8a1775960fc_3 e, outcome_independent check_d8a1775960fc_3 e f⟩
example : tests check_d8a1775960fc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第十六条（节选）　加强中医药应急物资、设备、设施、技术与人才资源储备和基地建设。
制度和政策行动的记录与成效分核
-/
def check_baf7d672ccde_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "中医药应急物资、设备、设施、技术与人才资源储备和基地建设"⟩
theorem rule_baf7d672ccde_16 (e : Evidence) (f : String → Fact) :
    ((review check_baf7d672ccde_16 e).1 = .recorded ↔
      check_baf7d672ccde_16.verbs ≠ [] ∧ e.scope check_baf7d672ccde_16.context = .yes ∧
      e.sameSubject check_baf7d672ccde_16.subject = .yes ∧
      ∀ v ∈ check_baf7d672ccde_16.verbs, e.measure v check_baf7d672ccde_16.subject = .yes) ∧
    review check_baf7d672ccde_16 {e with outcome := f} = ((review check_baf7d672ccde_16 e).1, f check_baf7d672ccde_16.subject) :=
  ⟨recorded_iff check_baf7d672ccde_16 e, outcome_independent check_baf7d672ccde_16 e f⟩
example : tests check_baf7d672ccde_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第五条（节选）　本省与上海市、江苏省、安徽省集约建设长三角政务服务“一网通办”线上平台并保障运行，推动更多政务服务事项实现跨省域网上办理。
制度和政策行动的记录与成效分核
-/
def check_37a56fd84efd_5 : Rule :=
  ⟨"本省与上海市、江苏省、安徽省集约建设长三角政务服务“一网通办”线上平台并保障运行，", ["推动"], "更多政务服务事项实现跨省域网上办理"⟩
theorem rule_37a56fd84efd_5 (e : Evidence) (f : String → Fact) :
    ((review check_37a56fd84efd_5 e).1 = .recorded ↔
      check_37a56fd84efd_5.verbs ≠ [] ∧ e.scope check_37a56fd84efd_5.context = .yes ∧
      e.sameSubject check_37a56fd84efd_5.subject = .yes ∧
      ∀ v ∈ check_37a56fd84efd_5.verbs, e.measure v check_37a56fd84efd_5.subject = .yes) ∧
    review check_37a56fd84efd_5 {e with outcome := f} = ((review check_37a56fd84efd_5 e).1, f check_37a56fd84efd_5.subject) :=
  ⟨recorded_iff check_37a56fd84efd_5 e, outcome_independent check_37a56fd84efd_5 e f⟩
example : tests check_37a56fd84efd_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十五条（节选）　本省与上海市、江苏省共同推进示范区基础设施互联互通，加强示范区电力、水利、燃气、供排水、交通、通信网络等基础设施建设，建立跨区域一体化基础设施网络体系。
制度和政策行动的记录与成效分核
-/
def check_e6b96dfa6709_25 : Rule :=
  ⟨"本省与上海市、江苏省共同", ["推进"], "示范区基础设施互联互通，加强示范区电力、水利、燃气、供排水、交通、通信网络等基础设施建设，建立跨区域一体化基础设施网络体系"⟩
theorem rule_e6b96dfa6709_25 (e : Evidence) (f : String → Fact) :
    ((review check_e6b96dfa6709_25 e).1 = .recorded ↔
      check_e6b96dfa6709_25.verbs ≠ [] ∧ e.scope check_e6b96dfa6709_25.context = .yes ∧
      e.sameSubject check_e6b96dfa6709_25.subject = .yes ∧
      ∀ v ∈ check_e6b96dfa6709_25.verbs, e.measure v check_e6b96dfa6709_25.subject = .yes) ∧
    review check_e6b96dfa6709_25 {e with outcome := f} = ((review check_e6b96dfa6709_25 e).1, f check_e6b96dfa6709_25.subject) :=
  ⟨recorded_iff check_e6b96dfa6709_25 e, outcome_independent check_e6b96dfa6709_25 e f⟩
example : tests check_e6b96dfa6709_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三条（节选）　公共法律服务工作坚持中国共产党的领导，坚持统筹协调、改革创新，以覆盖城乡、便捷高效、均等普惠、智能精准为目标，整合优化各类法律服务资源，促进资源共建共享。
制度和政策行动的记录与成效分核
-/
def check_27f7e175cdb4_3 : Rule :=
  ⟨"公共法律服务工作", ["坚持"], "中国共产党的领导，坚持统筹协调、改革创新，以覆盖城乡、便捷高效、均等普惠、智能精准为目标，整合优化各类法律服务资源，促进资源共建共享"⟩
theorem rule_27f7e175cdb4_3 (e : Evidence) (f : String → Fact) :
    ((review check_27f7e175cdb4_3 e).1 = .recorded ↔
      check_27f7e175cdb4_3.verbs ≠ [] ∧ e.scope check_27f7e175cdb4_3.context = .yes ∧
      e.sameSubject check_27f7e175cdb4_3.subject = .yes ∧
      ∀ v ∈ check_27f7e175cdb4_3.verbs, e.measure v check_27f7e175cdb4_3.subject = .yes) ∧
    review check_27f7e175cdb4_3 {e with outcome := f} = ((review check_27f7e175cdb4_3 e).1, f check_27f7e175cdb4_3.subject) :=
  ⟨recorded_iff check_27f7e175cdb4_3 e, outcome_independent check_27f7e175cdb4_3 e f⟩
example : tests check_27f7e175cdb4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十七条（节选）　职工基本医疗保险、城乡居民基本医疗保险和大病保险分别以设区的市为统筹地区实行基金统筹，逐步推进省级统筹。
制度和政策行动的记录与成效分核
-/
def check_52971fd3a364_17 : Rule :=
  ⟨"职工基本医疗保险、城乡居民基本医疗保险和大病保险分别以设区的市为统筹地区", ["实行"], "基金统筹，逐步推进省级统筹"⟩
theorem rule_52971fd3a364_17 (e : Evidence) (f : String → Fact) :
    ((review check_52971fd3a364_17 e).1 = .recorded ↔
      check_52971fd3a364_17.verbs ≠ [] ∧ e.scope check_52971fd3a364_17.context = .yes ∧
      e.sameSubject check_52971fd3a364_17.subject = .yes ∧
      ∀ v ∈ check_52971fd3a364_17.verbs, e.measure v check_52971fd3a364_17.subject = .yes) ∧
    review check_52971fd3a364_17 {e with outcome := f} = ((review check_52971fd3a364_17 e).1, f check_52971fd3a364_17.subject) :=
  ⟨recorded_iff check_52971fd3a364_17 e, outcome_independent check_52971fd3a364_17 e f⟩
example : tests check_52971fd3a364_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二十六条（节选）　各选区设立选民登记站，办理选民登记。
制度和政策行动的记录与成效分核
-/
def check_9ec180083ac7_26 : Rule :=
  ⟨"各选区", ["设立"], "选民登记站，办理选民登记"⟩
theorem rule_9ec180083ac7_26 (e : Evidence) (f : String → Fact) :
    ((review check_9ec180083ac7_26 e).1 = .recorded ↔
      check_9ec180083ac7_26.verbs ≠ [] ∧ e.scope check_9ec180083ac7_26.context = .yes ∧
      e.sameSubject check_9ec180083ac7_26.subject = .yes ∧
      ∀ v ∈ check_9ec180083ac7_26.verbs, e.measure v check_9ec180083ac7_26.subject = .yes) ∧
    review check_9ec180083ac7_26 {e with outcome := f} = ((review check_9ec180083ac7_26 e).1, f check_9ec180083ac7_26.subject) :=
  ⟨recorded_iff check_9ec180083ac7_26 e, outcome_independent check_9ec180083ac7_26 e f⟩
example : tests check_9ec180083ac7_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第二条（节选）　本省落实男女平等基本国策，保障妇女享有同男子平等的权利，保护妇女依法享有的特殊权益。
制度和政策行动的记录与成效分核
-/
def check_a5c2b52a8d2a_2 : Rule :=
  ⟨"本省", ["落实"], "男女平等基本国策，保障妇女享有同男子平等的权利，保护妇女依法享有的特殊权益"⟩
theorem rule_a5c2b52a8d2a_2 (e : Evidence) (f : String → Fact) :
    ((review check_a5c2b52a8d2a_2 e).1 = .recorded ↔
      check_a5c2b52a8d2a_2.verbs ≠ [] ∧ e.scope check_a5c2b52a8d2a_2.context = .yes ∧
      e.sameSubject check_a5c2b52a8d2a_2.subject = .yes ∧
      ∀ v ∈ check_a5c2b52a8d2a_2.verbs, e.measure v check_a5c2b52a8d2a_2.subject = .yes) ∧
    review check_a5c2b52a8d2a_2 {e with outcome := f} = ((review check_a5c2b52a8d2a_2 e).1, f check_a5c2b52a8d2a_2.subject) :=
  ⟨recorded_iff check_a5c2b52a8d2a_2 e, outcome_independent check_a5c2b52a8d2a_2 e f⟩
example : tests check_a5c2b52a8d2a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第三条（节选）　坚持中国共产党对妇女权益保障工作的领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
制度和政策行动的记录与成效分核
-/
def check_a5c2b52a8d2a_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对妇女权益保障工作的领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_a5c2b52a8d2a_3 (e : Evidence) (f : String → Fact) :
    ((review check_a5c2b52a8d2a_3 e).1 = .recorded ↔
      check_a5c2b52a8d2a_3.verbs ≠ [] ∧ e.scope check_a5c2b52a8d2a_3.context = .yes ∧
      e.sameSubject check_a5c2b52a8d2a_3.subject = .yes ∧
      ∀ v ∈ check_a5c2b52a8d2a_3.verbs, e.measure v check_a5c2b52a8d2a_3.subject = .yes) ∧
    review check_a5c2b52a8d2a_3 {e with outcome := f} = ((review check_a5c2b52a8d2a_3 e).1, f check_a5c2b52a8d2a_3.subject) :=
  ⟨recorded_iff check_a5c2b52a8d2a_3 e, outcome_independent check_a5c2b52a8d2a_3 e f⟩
example : tests check_a5c2b52a8d2a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第五条（节选）　学前教育实行省、设区的市人民政府统筹协调，县（市、区）人民政府为主，乡（镇）人民政府、街道办事处参与的管理体制。
制度和政策行动的记录与成效分核
-/
def check_0c1cdcfae74b_5 : Rule :=
  ⟨"学前教育", ["实行"], "省、设区的市人民政府统筹协调，县（市、区）人民政府为主，乡（镇）人民政府、街道办事处参与的管理体制"⟩
theorem rule_0c1cdcfae74b_5 (e : Evidence) (f : String → Fact) :
    ((review check_0c1cdcfae74b_5 e).1 = .recorded ↔
      check_0c1cdcfae74b_5.verbs ≠ [] ∧ e.scope check_0c1cdcfae74b_5.context = .yes ∧
      e.sameSubject check_0c1cdcfae74b_5.subject = .yes ∧
      ∀ v ∈ check_0c1cdcfae74b_5.verbs, e.measure v check_0c1cdcfae74b_5.subject = .yes) ∧
    review check_0c1cdcfae74b_5 {e with outcome := f} = ((review check_0c1cdcfae74b_5 e).1, f check_0c1cdcfae74b_5.subject) :=
  ⟨recorded_iff check_0c1cdcfae74b_5 e, outcome_independent check_0c1cdcfae74b_5 e f⟩
example : tests check_0c1cdcfae74b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二条（节选）　体育工作坚持以开展全民健身活动为基础，实行普及与提高相结合，促进群众体育与竞技体育协调发展的方针。
制度和政策行动的记录与成效分核
-/
def check_f0cabe18ee21_2 : Rule :=
  ⟨"体育工作", ["坚持"], "以开展全民健身活动为基础，实行普及与提高相结合，促进群众体育与竞技体育协调发展的方针"⟩
theorem rule_f0cabe18ee21_2 (e : Evidence) (f : String → Fact) :
    ((review check_f0cabe18ee21_2 e).1 = .recorded ↔
      check_f0cabe18ee21_2.verbs ≠ [] ∧ e.scope check_f0cabe18ee21_2.context = .yes ∧
      e.sameSubject check_f0cabe18ee21_2.subject = .yes ∧
      ∀ v ∈ check_f0cabe18ee21_2.verbs, e.measure v check_f0cabe18ee21_2.subject = .yes) ∧
    review check_f0cabe18ee21_2 {e with outcome := f} = ((review check_f0cabe18ee21_2 e).1, f check_f0cabe18ee21_2.subject) :=
  ⟨recorded_iff check_f0cabe18ee21_2 e, outcome_independent check_f0cabe18ee21_2 e f⟩
example : tests check_f0cabe18ee21_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第三条（节选）　平安建设工作坚持中国共产党的领导，坚持以人民为中心，贯彻落实总体国家安全观，坚持统筹发展和安全，坚持和发展新时代“枫桥经验”，坚持系统治理、综合治理、源头治理和专项治理相结合，坚持与法治浙江建设一体推进。
制度和政策行动的记录与成效分核
-/
def check_444d655d7443_3 : Rule :=
  ⟨"平安建设工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，贯彻落实总体国家安全观，坚持统筹发展和安全，坚持和发展新时代“枫桥经验”，坚持系统治理、综合治理、源头治理和专项治理相结合，坚持与法治浙江建设一体推进"⟩
theorem rule_444d655d7443_3 (e : Evidence) (f : String → Fact) :
    ((review check_444d655d7443_3 e).1 = .recorded ↔
      check_444d655d7443_3.verbs ≠ [] ∧ e.scope check_444d655d7443_3.context = .yes ∧
      e.sameSubject check_444d655d7443_3.subject = .yes ∧
      ∀ v ∈ check_444d655d7443_3.verbs, e.measure v check_444d655d7443_3.subject = .yes) ∧
    review check_444d655d7443_3 {e with outcome := f} = ((review check_444d655d7443_3 e).1, f check_444d655d7443_3.subject) :=
  ⟨recorded_iff check_444d655d7443_3 e, outcome_independent check_444d655d7443_3 e f⟩
example : tests check_444d655d7443_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第五条（节选）　本省依托长三角区域合作机制，与上海市、江苏省、安徽省共同研究长三角一卡通相关重大事项，完善各领域配套措施，推进跨区域业务协同，统一应用场景，实现应用互通。
制度和政策行动的记录与成效分核
-/
def check_5b730631ccdc_5 : Rule :=
  ⟨"本省依托长三角区域合作机制，与上海市、江苏省、安徽省共同研究长三角一卡通相关重大事项，", ["完善"], "各领域配套措施，推进跨区域业务协同，统一应用场景，实现应用互通"⟩
theorem rule_5b730631ccdc_5 (e : Evidence) (f : String → Fact) :
    ((review check_5b730631ccdc_5 e).1 = .recorded ↔
      check_5b730631ccdc_5.verbs ≠ [] ∧ e.scope check_5b730631ccdc_5.context = .yes ∧
      e.sameSubject check_5b730631ccdc_5.subject = .yes ∧
      ∀ v ∈ check_5b730631ccdc_5.verbs, e.measure v check_5b730631ccdc_5.subject = .yes) ∧
    review check_5b730631ccdc_5 {e with outcome := f} = ((review check_5b730631ccdc_5 e).1, f check_5b730631ccdc_5.subject) :=
  ⟨recorded_iff check_5b730631ccdc_5 e, outcome_independent check_5b730631ccdc_5 e f⟩
example : tests check_5b730631ccdc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第三条（节选）　旅游业发展坚持中国共产党的领导，坚持守正创新、提质增效、融合发展，统筹政府与市场、供给与需求、保护与开发、国内与国际、发展与安全，实现社会效益、经济效益和生态效益相统一。
制度和政策行动的记录与成效分核
-/
def check_41aaf2065c3f_3 : Rule :=
  ⟨"旅游业发展", ["坚持"], "中国共产党的领导，坚持守正创新、提质增效、融合发展，统筹政府与市场、供给与需求、保护与开发、国内与国际、发展与安全，实现社会效益、经济效益和生态效益相统一"⟩
theorem rule_41aaf2065c3f_3 (e : Evidence) (f : String → Fact) :
    ((review check_41aaf2065c3f_3 e).1 = .recorded ↔
      check_41aaf2065c3f_3.verbs ≠ [] ∧ e.scope check_41aaf2065c3f_3.context = .yes ∧
      e.sameSubject check_41aaf2065c3f_3.subject = .yes ∧
      ∀ v ∈ check_41aaf2065c3f_3.verbs, e.measure v check_41aaf2065c3f_3.subject = .yes) ∧
    review check_41aaf2065c3f_3 {e with outcome := f} = ((review check_41aaf2065c3f_3 e).1, f check_41aaf2065c3f_3.subject) :=
  ⟨recorded_iff check_41aaf2065c3f_3 e, outcome_independent check_41aaf2065c3f_3 e f⟩
example : tests check_41aaf2065c3f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十二条（节选）　完善残疾未成年人的康复服务体系和多层次医疗保障体系。
制度和政策行动的记录与成效分核
-/
def check_ccccba7c81f0_52 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "残疾未成年人的康复服务体系和多层次医疗保障体系"⟩
theorem rule_ccccba7c81f0_52 (e : Evidence) (f : String → Fact) :
    ((review check_ccccba7c81f0_52 e).1 = .recorded ↔
      check_ccccba7c81f0_52.verbs ≠ [] ∧ e.scope check_ccccba7c81f0_52.context = .yes ∧
      e.sameSubject check_ccccba7c81f0_52.subject = .yes ∧
      ∀ v ∈ check_ccccba7c81f0_52.verbs, e.measure v check_ccccba7c81f0_52.subject = .yes) ∧
    review check_ccccba7c81f0_52 {e with outcome := f} = ((review check_ccccba7c81f0_52 e).1, f check_ccccba7c81f0_52.subject) :=
  ⟨recorded_iff check_ccccba7c81f0_52 e, outcome_independent check_ccccba7c81f0_52 e f⟩
example : tests check_ccccba7c81f0_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十三条（节选）　主要江河、溪流两侧，铁路、公路两旁，湖泊水库周围，水土流失严重地区等宜封山育林地方实行封山育林。
制度和政策行动的记录与成效分核
-/
def check_1c112990b7c6_23 : Rule :=
  ⟨"主要江河、溪流两侧，铁路、公路两旁，湖泊水库周围，水土流失严重地区等宜封山育林地方", ["实行"], "封山育林"⟩
theorem rule_1c112990b7c6_23 (e : Evidence) (f : String → Fact) :
    ((review check_1c112990b7c6_23 e).1 = .recorded ↔
      check_1c112990b7c6_23.verbs ≠ [] ∧ e.scope check_1c112990b7c6_23.context = .yes ∧
      e.sameSubject check_1c112990b7c6_23.subject = .yes ∧
      ∀ v ∈ check_1c112990b7c6_23.verbs, e.measure v check_1c112990b7c6_23.subject = .yes) ∧
    review check_1c112990b7c6_23 {e with outcome := f} = ((review check_1c112990b7c6_23 e).1, f check_1c112990b7c6_23.subject) :=
  ⟨recorded_iff check_1c112990b7c6_23 e, outcome_independent check_1c112990b7c6_23 e f⟩
example : tests check_1c112990b7c6_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三条（节选）　殡葬管理工作坚持推行火葬，改革土葬，革除殡葬陋习，倡导文明、节俭办丧事的原则。
制度和政策行动的记录与成效分核
-/
def check_a5d48e7916ba_3 : Rule :=
  ⟨"殡葬管理工作", ["坚持"], "推行火葬，改革土葬，革除殡葬陋习，倡导文明、节俭办丧事的原则"⟩
theorem rule_a5d48e7916ba_3 (e : Evidence) (f : String → Fact) :
    ((review check_a5d48e7916ba_3 e).1 = .recorded ↔
      check_a5d48e7916ba_3.verbs ≠ [] ∧ e.scope check_a5d48e7916ba_3.context = .yes ∧
      e.sameSubject check_a5d48e7916ba_3.subject = .yes ∧
      ∀ v ∈ check_a5d48e7916ba_3.verbs, e.measure v check_a5d48e7916ba_3.subject = .yes) ∧
    review check_a5d48e7916ba_3 {e with outcome := f} = ((review check_a5d48e7916ba_3 e).1, f check_a5d48e7916ba_3.subject) :=
  ⟨recorded_iff check_a5d48e7916ba_3 e, outcome_independent check_a5d48e7916ba_3 e f⟩
example : tests check_a5d48e7916ba_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第三条（节选）　民生实事项目人大代表票决制工作，坚持中国共产党的领导，坚持全过程人民民主，坚持依法办事。
制度和政策行动的记录与成效分核
-/
def check_c7aa86c76a68_3 : Rule :=
  ⟨"民生实事项目人大代表票决制工作，", ["坚持"], "中国共产党的领导，坚持全过程人民民主，坚持依法办事"⟩
theorem rule_c7aa86c76a68_3 (e : Evidence) (f : String → Fact) :
    ((review check_c7aa86c76a68_3 e).1 = .recorded ↔
      check_c7aa86c76a68_3.verbs ≠ [] ∧ e.scope check_c7aa86c76a68_3.context = .yes ∧
      e.sameSubject check_c7aa86c76a68_3.subject = .yes ∧
      ∀ v ∈ check_c7aa86c76a68_3.verbs, e.measure v check_c7aa86c76a68_3.subject = .yes) ∧
    review check_c7aa86c76a68_3 {e with outcome := f} = ((review check_c7aa86c76a68_3 e).1, f check_c7aa86c76a68_3.subject) :=
  ⟨recorded_iff check_c7aa86c76a68_3 e, outcome_independent check_c7aa86c76a68_3 e f⟩
example : tests check_c7aa86c76a68_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第四条（节选）　水土保持工作以县（市、区）人民政府属地管理为主，实行水土保持目标责任制和水土流失责任终身追究制。
制度和政策行动的记录与成效分核
-/
def check_db26658be02c_4 : Rule :=
  ⟨"水土保持工作以县（市、区）人民政府属地管理为主，", ["实行"], "水土保持目标责任制和水土流失责任终身追究制"⟩
theorem rule_db26658be02c_4 (e : Evidence) (f : String → Fact) :
    ((review check_db26658be02c_4 e).1 = .recorded ↔
      check_db26658be02c_4.verbs ≠ [] ∧ e.scope check_db26658be02c_4.context = .yes ∧
      e.sameSubject check_db26658be02c_4.subject = .yes ∧
      ∀ v ∈ check_db26658be02c_4.verbs, e.measure v check_db26658be02c_4.subject = .yes) ∧
    review check_db26658be02c_4 {e with outcome := f} = ((review check_db26658be02c_4 e).1, f check_db26658be02c_4.subject) :=
  ⟨recorded_iff check_db26658be02c_4 e, outcome_independent check_db26658be02c_4 e f⟩
example : tests check_db26658be02c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十二条（节选）　对有条件的场所，推广使用自动灭火设施。
制度和政策行动的记录与成效分核
-/
def check_3c86310b273e_32 : Rule :=
  ⟨"对有条件的场所，", ["推广"], "使用自动灭火设施"⟩
theorem rule_3c86310b273e_32 (e : Evidence) (f : String → Fact) :
    ((review check_3c86310b273e_32 e).1 = .recorded ↔
      check_3c86310b273e_32.verbs ≠ [] ∧ e.scope check_3c86310b273e_32.context = .yes ∧
      e.sameSubject check_3c86310b273e_32.subject = .yes ∧
      ∀ v ∈ check_3c86310b273e_32.verbs, e.measure v check_3c86310b273e_32.subject = .yes) ∧
    review check_3c86310b273e_32 {e with outcome := f} = ((review check_3c86310b273e_32 e).1, f check_3c86310b273e_32.subject) :=
  ⟨recorded_iff check_3c86310b273e_32 e, outcome_independent check_3c86310b273e_32 e f⟩
example : tests check_3c86310b273e_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十三条（节选）　对省内重要渔业资源实行重点保护。
制度和政策行动的记录与成效分核
-/
def check_1ff1733f35b3_43 : Rule :=
  ⟨"对省内重要渔业资源", ["实行"], "重点保护"⟩
theorem rule_1ff1733f35b3_43 (e : Evidence) (f : String → Fact) :
    ((review check_1ff1733f35b3_43 e).1 = .recorded ↔
      check_1ff1733f35b3_43.verbs ≠ [] ∧ e.scope check_1ff1733f35b3_43.context = .yes ∧
      e.sameSubject check_1ff1733f35b3_43.subject = .yes ∧
      ∀ v ∈ check_1ff1733f35b3_43.verbs, e.measure v check_1ff1733f35b3_43.subject = .yes) ∧
    review check_1ff1733f35b3_43 {e with outcome := f} = ((review check_1ff1733f35b3_43 e).1, f check_1ff1733f35b3_43.subject) :=
  ⟨recorded_iff check_1ff1733f35b3_43 e, outcome_independent check_1ff1733f35b3_43 e f⟩
example : tests check_1ff1733f35b3_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四条（节选）　爱国卫生工作实行政府组织、部门协作、全民参与、属地管理、科学治理、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_798d0aa54709_4 : Rule :=
  ⟨"爱国卫生工作", ["实行"], "政府组织、部门协作、全民参与、属地管理、科学治理、社会监督的原则"⟩
theorem rule_798d0aa54709_4 (e : Evidence) (f : String → Fact) :
    ((review check_798d0aa54709_4 e).1 = .recorded ↔
      check_798d0aa54709_4.verbs ≠ [] ∧ e.scope check_798d0aa54709_4.context = .yes ∧
      e.sameSubject check_798d0aa54709_4.subject = .yes ∧
      ∀ v ∈ check_798d0aa54709_4.verbs, e.measure v check_798d0aa54709_4.subject = .yes) ∧
    review check_798d0aa54709_4 {e with outcome := f} = ((review check_798d0aa54709_4 e).1, f check_798d0aa54709_4.subject) :=
  ⟨recorded_iff check_798d0aa54709_4 e, outcome_independent check_798d0aa54709_4 e f⟩
example : tests check_798d0aa54709_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第三条（节选）　生活垃圾管理遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类体系，推动生活垃圾减量化、资源化、无害化。
制度和政策行动的记录与成效分核
-/
def check_8356279fe0f8_3 : Rule :=
  ⟨"生活垃圾管理", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类体系，推动生活垃圾减量化、资源化、无害化"⟩
theorem rule_8356279fe0f8_3 (e : Evidence) (f : String → Fact) :
    ((review check_8356279fe0f8_3 e).1 = .recorded ↔
      check_8356279fe0f8_3.verbs ≠ [] ∧ e.scope check_8356279fe0f8_3.context = .yes ∧
      e.sameSubject check_8356279fe0f8_3.subject = .yes ∧
      ∀ v ∈ check_8356279fe0f8_3.verbs, e.measure v check_8356279fe0f8_3.subject = .yes) ∧
    review check_8356279fe0f8_3 {e with outcome := f} = ((review check_8356279fe0f8_3 e).1, f check_8356279fe0f8_3.subject) :=
  ⟨recorded_iff check_8356279fe0f8_3 e, outcome_independent check_8356279fe0f8_3 e f⟩
example : tests check_8356279fe0f8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第四条（节选）　社会养老服务实行政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则。
制度和政策行动的记录与成效分核
-/
def check_cc537830a43c_4 : Rule :=
  ⟨"社会养老服务", ["实行"], "政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则"⟩
theorem rule_cc537830a43c_4 (e : Evidence) (f : String → Fact) :
    ((review check_cc537830a43c_4 e).1 = .recorded ↔
      check_cc537830a43c_4.verbs ≠ [] ∧ e.scope check_cc537830a43c_4.context = .yes ∧
      e.sameSubject check_cc537830a43c_4.subject = .yes ∧
      ∀ v ∈ check_cc537830a43c_4.verbs, e.measure v check_cc537830a43c_4.subject = .yes) ∧
    review check_cc537830a43c_4 {e with outcome := f} = ((review check_cc537830a43c_4 e).1, f check_cc537830a43c_4.subject) :=
  ⟨recorded_iff check_cc537830a43c_4 e, outcome_independent check_cc537830a43c_4 e f⟩
example : tests check_cc537830a43c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十九条（节选）　对社会面吸毒人员实行风险分类评估管理制度，根据其染毒种类、染毒程度、行为特征、戒毒次数、戒断时限、家庭环境、就业情况等因素进行风险评估，并根据评估结果实施差别化管理；
制度和政策行动的记录与成效分核
-/
def check_45cded9256a2_39 : Rule :=
  ⟨"对社会面吸毒人员", ["实行"], "风险分类评估管理制度，根据其染毒种类、染毒程度、行为特征、戒毒次数、戒断时限、家庭环境、就业情况等因素进行风险评估，并根据评估结果实施差别化管理"⟩
theorem rule_45cded9256a2_39 (e : Evidence) (f : String → Fact) :
    ((review check_45cded9256a2_39 e).1 = .recorded ↔
      check_45cded9256a2_39.verbs ≠ [] ∧ e.scope check_45cded9256a2_39.context = .yes ∧
      e.sameSubject check_45cded9256a2_39.subject = .yes ∧
      ∀ v ∈ check_45cded9256a2_39.verbs, e.measure v check_45cded9256a2_39.subject = .yes) ∧
    review check_45cded9256a2_39 {e with outcome := f} = ((review check_45cded9256a2_39 e).1, f check_45cded9256a2_39.subject) :=
  ⟨recorded_iff check_45cded9256a2_39 e, outcome_independent check_45cded9256a2_39 e f⟩
example : tests check_45cded9256a2_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十一条（节选）　监事会根据需要配备必要的工作力量，设立专职、兼职的监事。
制度和政策行动的记录与成效分核
-/
def check_2f95ac4c9517_11 : Rule :=
  ⟨"监事会根据需要配备必要的工作力量，", ["设立"], "专职、兼职的监事"⟩
theorem rule_2f95ac4c9517_11 (e : Evidence) (f : String → Fact) :
    ((review check_2f95ac4c9517_11 e).1 = .recorded ↔
      check_2f95ac4c9517_11.verbs ≠ [] ∧ e.scope check_2f95ac4c9517_11.context = .yes ∧
      e.sameSubject check_2f95ac4c9517_11.subject = .yes ∧
      ∀ v ∈ check_2f95ac4c9517_11.verbs, e.measure v check_2f95ac4c9517_11.subject = .yes) ∧
    review check_2f95ac4c9517_11 {e with outcome := f} = ((review check_2f95ac4c9517_11 e).1, f check_2f95ac4c9517_11.subject) :=
  ⟨recorded_iff check_2f95ac4c9517_11 e, outcome_independent check_2f95ac4c9517_11 e f⟩
example : tests check_2f95ac4c9517_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第七条（节选）　本省按照国家对外开放总体部署，加强绿色低碳领域相关人才、技术和项目等的国际交流合作，推进碳足迹等规则的国际衔接互认。
制度和政策行动的记录与成效分核
-/
def check_d7b78ac9e847_7 : Rule :=
  ⟨"本省按照国家对外开放总体部署，", ["加强"], "绿色低碳领域相关人才、技术和项目等的国际交流合作，推进碳足迹等规则的国际衔接互认"⟩
theorem rule_d7b78ac9e847_7 (e : Evidence) (f : String → Fact) :
    ((review check_d7b78ac9e847_7 e).1 = .recorded ↔
      check_d7b78ac9e847_7.verbs ≠ [] ∧ e.scope check_d7b78ac9e847_7.context = .yes ∧
      e.sameSubject check_d7b78ac9e847_7.subject = .yes ∧
      ∀ v ∈ check_d7b78ac9e847_7.verbs, e.measure v check_d7b78ac9e847_7.subject = .yes) ∧
    review check_d7b78ac9e847_7 {e with outcome := f} = ((review check_d7b78ac9e847_7 e).1, f check_d7b78ac9e847_7.subject) :=
  ⟨recorded_iff check_d7b78ac9e847_7 e, outcome_independent check_d7b78ac9e847_7 e f⟩
example : tests check_d7b78ac9e847_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第十六条（节选）　本省按照国家规划布局，积极安全有序发展核电，推进核电项目核准程序和建设进度，开展核能综合利用示范，推动核能在区域供暖、工业供热（冷）、同位素生产、海水淡化、制氢等领域的综合利用。
制度和政策行动的记录与成效分核
-/
def check_d7b78ac9e847_16 : Rule :=
  ⟨"本省按照国家规划布局，积极安全有序发展核电，", ["推进"], "核电项目核准程序和建设进度，开展核能综合利用示范，推动核能在区域供暖、工业供热（冷）、同位素生产、海水淡化、制氢等领域的综合利用"⟩
theorem rule_d7b78ac9e847_16 (e : Evidence) (f : String → Fact) :
    ((review check_d7b78ac9e847_16 e).1 = .recorded ↔
      check_d7b78ac9e847_16.verbs ≠ [] ∧ e.scope check_d7b78ac9e847_16.context = .yes ∧
      e.sameSubject check_d7b78ac9e847_16.subject = .yes ∧
      ∀ v ∈ check_d7b78ac9e847_16.verbs, e.measure v check_d7b78ac9e847_16.subject = .yes) ∧
    review check_d7b78ac9e847_16 {e with outcome := f} = ((review check_d7b78ac9e847_16 e).1, f check_d7b78ac9e847_16.subject) :=
  ⟨recorded_iff check_d7b78ac9e847_16 e, outcome_independent check_d7b78ac9e847_16 e f⟩
example : tests check_d7b78ac9e847_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三条（节选）　艾滋病防治工作坚持预防为主、防治结合的方针，建立健全政府组织领导、部门各负其责、全社会共同参与的机制，加强宣传教育，采取行为干预和关怀救助等措施，实行综合防治。
制度和政策行动的记录与成效分核
-/
def check_c27d52a2c860_3 : Rule :=
  ⟨"艾滋病防治工作", ["坚持"], "预防为主、防治结合的方针，建立健全政府组织领导、部门各负其责、全社会共同参与的机制，加强宣传教育，采取行为干预和关怀救助等措施，实行综合防治"⟩
theorem rule_c27d52a2c860_3 (e : Evidence) (f : String → Fact) :
    ((review check_c27d52a2c860_3 e).1 = .recorded ↔
      check_c27d52a2c860_3.verbs ≠ [] ∧ e.scope check_c27d52a2c860_3.context = .yes ∧
      e.sameSubject check_c27d52a2c860_3.subject = .yes ∧
      ∀ v ∈ check_c27d52a2c860_3.verbs, e.measure v check_c27d52a2c860_3.subject = .yes) ∧
    review check_c27d52a2c860_3 {e with outcome := f} = ((review check_c27d52a2c860_3 e).1, f check_c27d52a2c860_3.subject) :=
  ⟨recorded_iff check_c27d52a2c860_3 e, outcome_independent check_c27d52a2c860_3 e f⟩
example : tests check_c27d52a2c860_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三条（节选）　防汛防台抗旱工作坚持生命至上、安全第一，预防为主、防抗救相结合，确保重点、统筹兼顾。
制度和政策行动的记录与成效分核
-/
def check_95084866da84_3 : Rule :=
  ⟨"防汛防台抗旱工作", ["坚持"], "生命至上、安全第一，预防为主、防抗救相结合，确保重点、统筹兼顾"⟩
theorem rule_95084866da84_3 (e : Evidence) (f : String → Fact) :
    ((review check_95084866da84_3 e).1 = .recorded ↔
      check_95084866da84_3.verbs ≠ [] ∧ e.scope check_95084866da84_3.context = .yes ∧
      e.sameSubject check_95084866da84_3.subject = .yes ∧
      ∀ v ∈ check_95084866da84_3.verbs, e.measure v check_95084866da84_3.subject = .yes) ∧
    review check_95084866da84_3 {e with outcome := f} = ((review check_95084866da84_3 e).1, f check_95084866da84_3.subject) :=
  ⟨recorded_iff check_95084866da84_3 e, outcome_independent check_95084866da84_3 e f⟩
example : tests check_95084866da84_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
