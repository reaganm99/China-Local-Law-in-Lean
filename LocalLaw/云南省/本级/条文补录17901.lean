import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第六条（节选）　赋予自贸试验区充分的改革自主权，推动跨区域、跨部门协同创新，深化首创性、集成性、差别化改革探索，不断提高自贸试验区改革开放水平。
制度和政策行动的记录与成效分核
-/
def check_91637a509686_6 : Rule :=
  ⟨"赋予自贸试验区充分的改革自主权，", ["推动"], "跨区域、跨部门协同创新，深化首创性、集成性、差别化改革探索，不断提高自贸试验区改革开放水平"⟩
theorem rule_91637a509686_6 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_6 e).1 = .recorded ↔
      check_91637a509686_6.verbs ≠ [] ∧ e.scope check_91637a509686_6.context = .yes ∧
      e.sameSubject check_91637a509686_6.subject = .yes ∧
      ∀ v ∈ check_91637a509686_6.verbs, e.measure v check_91637a509686_6.subject = .yes) ∧
    review check_91637a509686_6 {e with outcome := f} = ((review check_91637a509686_6 e).1, f check_91637a509686_6.subject) :=
  ⟨recorded_iff check_91637a509686_6 e, outcome_independent check_91637a509686_6 e f⟩
example : tests check_91637a509686_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十九条（节选）　对海关特殊监管区域实施一线放开、二线安全高效管住、区内自由流转的监管模式，对海关特殊监管区域外符合条件的“两头在外”检测、维修等业态实行保税监管。
制度和政策行动的记录与成效分核
-/
def check_91637a509686_29 : Rule :=
  ⟨"对海关特殊监管区域实施一线放开、二线安全高效管住、区内自由流转的监管模式，对海关特殊监管区域外符合条件的“两头在外”检测、维修等业态", ["实行"], "保税监管"⟩
theorem rule_91637a509686_29 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_29 e).1 = .recorded ↔
      check_91637a509686_29.verbs ≠ [] ∧ e.scope check_91637a509686_29.context = .yes ∧
      e.sameSubject check_91637a509686_29.subject = .yes ∧
      ∀ v ∈ check_91637a509686_29.verbs, e.measure v check_91637a509686_29.subject = .yes) ∧
    review check_91637a509686_29 {e with outcome := f} = ((review check_91637a509686_29 e).1, f check_91637a509686_29.subject) :=
  ⟨recorded_iff check_91637a509686_29 e, outcome_independent check_91637a509686_29 e f⟩
example : tests check_91637a509686_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十四条（节选）　支持自贸试验区与经济技术开发区、综合保税区、跨境经济合作区、边境经济合作区、境外经贸合作区等联动发展，开展跨境农业、跨境能源等国际产能合作，推动将本省产能优势、园区经验与共建“一带一路”国家的资源禀赋、市场要素相结合，实现互利共赢。
制度和政策行动的记录与成效分核
-/
def check_91637a509686_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区与经济技术开发区、综合保税区、跨境经济合作区、边境经济合作区、境外经贸合作区等联动发展，开展跨境农业、跨境能源等国际产能合作，推动将本省产能优势、园区经验与共建“一带一路”国家的资源禀赋、市场要素相结合，实现互利共赢"⟩
theorem rule_91637a509686_44 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_44 e).1 = .recorded ↔
      check_91637a509686_44.verbs ≠ [] ∧ e.scope check_91637a509686_44.context = .yes ∧
      e.sameSubject check_91637a509686_44.subject = .yes ∧
      ∀ v ∈ check_91637a509686_44.verbs, e.measure v check_91637a509686_44.subject = .yes) ∧
    review check_91637a509686_44 {e with outcome := f} = ((review check_91637a509686_44 e).1, f check_91637a509686_44.subject) :=
  ⟨recorded_iff check_91637a509686_44 e, outcome_independent check_91637a509686_44 e f⟩
example : tests check_91637a509686_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十六条（节选）　在具备条件的边境地区，开展边境旅游试验区、跨境旅游合作区建设，与周边国家共建跨境旅游走廊。
制度和政策行动的记录与成效分核
-/
def check_91637a509686_46 : Rule :=
  ⟨"在具备条件的边境地区，", ["开展"], "边境旅游试验区、跨境旅游合作区建设，与周边国家共建跨境旅游走廊"⟩
theorem rule_91637a509686_46 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_46 e).1 = .recorded ↔
      check_91637a509686_46.verbs ≠ [] ∧ e.scope check_91637a509686_46.context = .yes ∧
      e.sameSubject check_91637a509686_46.subject = .yes ∧
      ∀ v ∈ check_91637a509686_46.verbs, e.measure v check_91637a509686_46.subject = .yes) ∧
    review check_91637a509686_46 {e with outcome := f} = ((review check_91637a509686_46 e).1, f check_91637a509686_46.subject) :=
  ⟨recorded_iff check_91637a509686_46 e, outcome_independent check_91637a509686_46 e f⟩
example : tests check_91637a509686_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十八条（节选）　支持有条件的片区深化智能网联汽车道路测试、示范应用，开展民用无人驾驶航空试验基地（试验区）建设。
制度和政策行动的记录与成效分核
-/
def check_91637a509686_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "有条件的片区深化智能网联汽车道路测试、示范应用，开展民用无人驾驶航空试验基地（试验区）建设"⟩
theorem rule_91637a509686_48 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_48 e).1 = .recorded ↔
      check_91637a509686_48.verbs ≠ [] ∧ e.scope check_91637a509686_48.context = .yes ∧
      e.sameSubject check_91637a509686_48.subject = .yes ∧
      ∀ v ∈ check_91637a509686_48.verbs, e.measure v check_91637a509686_48.subject = .yes) ∧
    review check_91637a509686_48 {e with outcome := f} = ((review check_91637a509686_48 e).1, f check_91637a509686_48.subject) :=
  ⟨recorded_iff check_91637a509686_48 e, outcome_independent check_91637a509686_48 e f⟩
example : tests check_91637a509686_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十三条（节选）　推行信用承诺制度，推进信用分级分类监管，施行守信激励和失信惩戒机制；
制度和政策行动的记录与成效分核
-/
def check_91637a509686_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "信用承诺制度，推进信用分级分类监管，施行守信激励和失信惩戒机制"⟩
theorem rule_91637a509686_53 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_53 e).1 = .recorded ↔
      check_91637a509686_53.verbs ≠ [] ∧ e.scope check_91637a509686_53.context = .yes ∧
      e.sameSubject check_91637a509686_53.subject = .yes ∧
      ∀ v ∈ check_91637a509686_53.verbs, e.measure v check_91637a509686_53.subject = .yes) ∧
    review check_91637a509686_53 {e with outcome := f} = ((review check_91637a509686_53 e).1, f check_91637a509686_53.subject) :=
  ⟨recorded_iff check_91637a509686_53 e, outcome_independent check_91637a509686_53 e f⟩
example : tests check_91637a509686_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第十四条（节选）　开展智慧中医医院建设，鼓励中医医疗机构应用互联网开展中医咨询、诊疗、药事等服务。
制度和政策行动的记录与成效分核
-/
def check_e0158d0e7f7b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "智慧中医医院建设，鼓励中医医疗机构应用互联网开展中医咨询、诊疗、药事等服务"⟩
theorem rule_e0158d0e7f7b_14 (e : Evidence) (f : String → Fact) :
    ((review check_e0158d0e7f7b_14 e).1 = .recorded ↔
      check_e0158d0e7f7b_14.verbs ≠ [] ∧ e.scope check_e0158d0e7f7b_14.context = .yes ∧
      e.sameSubject check_e0158d0e7f7b_14.subject = .yes ∧
      ∀ v ∈ check_e0158d0e7f7b_14.verbs, e.measure v check_e0158d0e7f7b_14.subject = .yes) ∧
    review check_e0158d0e7f7b_14 {e with outcome := f} = ((review check_e0158d0e7f7b_14 e).1, f check_e0158d0e7f7b_14.subject) :=
  ⟨recorded_iff check_e0158d0e7f7b_14 e, outcome_independent check_e0158d0e7f7b_14 e f⟩
example : tests check_e0158d0e7f7b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十七条（节选）　云龙水库保护区实行封山育林、种植水源涵养林，增强森林植被水源涵养功能，防治水土流失，改善生态环境。
制度和政策行动的记录与成效分核
-/
def check_59a511bca632_17 : Rule :=
  ⟨"云龙水库保护区", ["实行"], "封山育林、种植水源涵养林，增强森林植被水源涵养功能，防治水土流失，改善生态环境"⟩
theorem rule_59a511bca632_17 (e : Evidence) (f : String → Fact) :
    ((review check_59a511bca632_17 e).1 = .recorded ↔
      check_59a511bca632_17.verbs ≠ [] ∧ e.scope check_59a511bca632_17.context = .yes ∧
      e.sameSubject check_59a511bca632_17.subject = .yes ∧
      ∀ v ∈ check_59a511bca632_17.verbs, e.measure v check_59a511bca632_17.subject = .yes) ∧
    review check_59a511bca632_17 {e with outcome := f} = ((review check_59a511bca632_17 e).1, f check_59a511bca632_17.subject) :=
  ⟨recorded_iff check_59a511bca632_17 e, outcome_independent check_59a511bca632_17 e f⟩
example : tests check_59a511bca632_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_b8a7c30951b7_30 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_b8a7c30951b7_30 (e : Evidence) (f : String → Fact) :
    ((review check_b8a7c30951b7_30 e).1 = .recorded ↔
      check_b8a7c30951b7_30.verbs ≠ [] ∧ e.scope check_b8a7c30951b7_30.context = .yes ∧
      e.sameSubject check_b8a7c30951b7_30.subject = .yes ∧
      ∀ v ∈ check_b8a7c30951b7_30.verbs, e.measure v check_b8a7c30951b7_30.subject = .yes) ∧
    review check_b8a7c30951b7_30 {e with outcome := f} = ((review check_b8a7c30951b7_30 e).1, f check_b8a7c30951b7_30.subject) :=
  ⟨recorded_iff check_b8a7c30951b7_30 e, outcome_independent check_b8a7c30951b7_30 e f⟩
example : tests check_b8a7c30951b7_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第四条（节选）　基本养老保险实行统一制度、统一标准、统一管理和统一调剂使用基金的省级社会统筹。
制度和政策行动的记录与成效分核
-/
def check_b22d08aeb300_4 : Rule :=
  ⟨"基本养老保险", ["实行"], "统一制度、统一标准、统一管理和统一调剂使用基金的省级社会统筹"⟩
theorem rule_b22d08aeb300_4 (e : Evidence) (f : String → Fact) :
    ((review check_b22d08aeb300_4 e).1 = .recorded ↔
      check_b22d08aeb300_4.verbs ≠ [] ∧ e.scope check_b22d08aeb300_4.context = .yes ∧
      e.sameSubject check_b22d08aeb300_4.subject = .yes ∧
      ∀ v ∈ check_b22d08aeb300_4.verbs, e.measure v check_b22d08aeb300_4.subject = .yes) ∧
    review check_b22d08aeb300_4 {e with outcome := f} = ((review check_b22d08aeb300_4 e).1, f check_b22d08aeb300_4.subject) :=
  ⟨recorded_iff check_b22d08aeb300_4 e, outcome_independent check_b22d08aeb300_4 e f⟩
example : tests check_b22d08aeb300_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十条（节选）　乡（镇）农业机械管理服务站实行县农业机械管理部门和乡（镇）人民政府双重领导的管理体制。
制度和政策行动的记录与成效分核
-/
def check_98bcad48424e_10 : Rule :=
  ⟨"乡（镇）农业机械管理服务站", ["实行"], "县农业机械管理部门和乡（镇）人民政府双重领导的管理体制"⟩
theorem rule_98bcad48424e_10 (e : Evidence) (f : String → Fact) :
    ((review check_98bcad48424e_10 e).1 = .recorded ↔
      check_98bcad48424e_10.verbs ≠ [] ∧ e.scope check_98bcad48424e_10.context = .yes ∧
      e.sameSubject check_98bcad48424e_10.subject = .yes ∧
      ∀ v ∈ check_98bcad48424e_10.verbs, e.measure v check_98bcad48424e_10.subject = .yes) ∧
    review check_98bcad48424e_10 {e with outcome := f} = ((review check_98bcad48424e_10 e).1, f check_98bcad48424e_10.subject) :=
  ⟨recorded_iff check_98bcad48424e_10 e, outcome_independent check_98bcad48424e_10 e f⟩
example : tests check_98bcad48424e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第十二条（节选）　全省性出版行业的社会团体，按照其章程在省新闻出版行政部门指导下，实行自律管理。
制度和政策行动的记录与成效分核
-/
def check_2599469c35d0_12 : Rule :=
  ⟨"全省性出版行业的社会团体，按照其章程在省新闻出版行政部门指导下，", ["实行"], "自律管理"⟩
theorem rule_2599469c35d0_12 (e : Evidence) (f : String → Fact) :
    ((review check_2599469c35d0_12 e).1 = .recorded ↔
      check_2599469c35d0_12.verbs ≠ [] ∧ e.scope check_2599469c35d0_12.context = .yes ∧
      e.sameSubject check_2599469c35d0_12.subject = .yes ∧
      ∀ v ∈ check_2599469c35d0_12.verbs, e.measure v check_2599469c35d0_12.subject = .yes) ∧
    review check_2599469c35d0_12 {e with outcome := f} = ((review check_2599469c35d0_12 e).1, f check_2599469c35d0_12.subject) :=
  ⟨recorded_iff check_2599469c35d0_12 e, outcome_independent check_2599469c35d0_12 e f⟩
example : tests check_2599469c35d0_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第三条（节选）　统筹兼顾，推进城乡之间、区域之间协调发展；
制度和政策行动的记录与成效分核
-/
def check_d41f376829e3_3 : Rule :=
  ⟨"统筹兼顾，", ["推进"], "城乡之间、区域之间协调发展"⟩
theorem rule_d41f376829e3_3 (e : Evidence) (f : String → Fact) :
    ((review check_d41f376829e3_3 e).1 = .recorded ↔
      check_d41f376829e3_3.verbs ≠ [] ∧ e.scope check_d41f376829e3_3.context = .yes ∧
      e.sameSubject check_d41f376829e3_3.subject = .yes ∧
      ∀ v ∈ check_d41f376829e3_3.verbs, e.measure v check_d41f376829e3_3.subject = .yes) ∧
    review check_d41f376829e3_3 {e with outcome := f} = ((review check_d41f376829e3_3 e).1, f check_d41f376829e3_3.subject) :=
  ⟨recorded_iff check_d41f376829e3_3 e, outcome_independent check_d41f376829e3_3 e f⟩
example : tests check_d41f376829e3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第三条（节选）　县级以上的人民代表大会常务委员会设立代表资格审查委员会，其任期同本届常务委员会任期相同。
制度和政策行动的记录与成效分核
-/
def check_123ccfc81673_3 : Rule :=
  ⟨"县级以上的人民代表大会常务委员会", ["设立"], "代表资格审查委员会，其任期同本届常务委员会任期相同"⟩
theorem rule_123ccfc81673_3 (e : Evidence) (f : String → Fact) :
    ((review check_123ccfc81673_3 e).1 = .recorded ↔
      check_123ccfc81673_3.verbs ≠ [] ∧ e.scope check_123ccfc81673_3.context = .yes ∧
      e.sameSubject check_123ccfc81673_3.subject = .yes ∧
      ∀ v ∈ check_123ccfc81673_3.verbs, e.measure v check_123ccfc81673_3.subject = .yes) ∧
    review check_123ccfc81673_3 {e with outcome := f} = ((review check_123ccfc81673_3 e).1, f check_123ccfc81673_3.subject) :=
  ⟨recorded_iff check_123ccfc81673_3 e, outcome_independent check_123ccfc81673_3 e f⟩
example : tests check_123ccfc81673_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第三条（节选）　城市民族工作坚持民族平等、团结、互助和促进各民族共同繁荣的原则。
制度和政策行动的记录与成效分核
-/
def check_68a1d5296313_3 : Rule :=
  ⟨"城市民族工作", ["坚持"], "民族平等、团结、互助和促进各民族共同繁荣的原则"⟩
theorem rule_68a1d5296313_3 (e : Evidence) (f : String → Fact) :
    ((review check_68a1d5296313_3 e).1 = .recorded ↔
      check_68a1d5296313_3.verbs ≠ [] ∧ e.scope check_68a1d5296313_3.context = .yes ∧
      e.sameSubject check_68a1d5296313_3.subject = .yes ∧
      ∀ v ∈ check_68a1d5296313_3.verbs, e.measure v check_68a1d5296313_3.subject = .yes) ∧
    review check_68a1d5296313_3 {e with outcome := f} = ((review check_68a1d5296313_3 e).1, f check_68a1d5296313_3.subject) :=
  ⟨recorded_iff check_68a1d5296313_3 e, outcome_independent check_68a1d5296313_3 e f⟩
example : tests check_68a1d5296313_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三条（节选）　大气污染防治坚持统筹规划、源头防控、分类管理、社会共治，强化多污染物控制协同、区域治理协同，加强全过程监督管理，实现减污降碳协同增效，改善生态环境质量，保障公众健康。
制度和政策行动的记录与成效分核
-/
def check_7174976d2d29_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "统筹规划、源头防控、分类管理、社会共治，强化多污染物控制协同、区域治理协同，加强全过程监督管理，实现减污降碳协同增效，改善生态环境质量，保障公众健康"⟩
theorem rule_7174976d2d29_3 (e : Evidence) (f : String → Fact) :
    ((review check_7174976d2d29_3 e).1 = .recorded ↔
      check_7174976d2d29_3.verbs ≠ [] ∧ e.scope check_7174976d2d29_3.context = .yes ∧
      e.sameSubject check_7174976d2d29_3.subject = .yes ∧
      ∀ v ∈ check_7174976d2d29_3.verbs, e.measure v check_7174976d2d29_3.subject = .yes) ∧
    review check_7174976d2d29_3 {e with outcome := f} = ((review check_7174976d2d29_3 e).1, f check_7174976d2d29_3.subject) :=
  ⟨recorded_iff check_7174976d2d29_3 e, outcome_independent check_7174976d2d29_3 e f⟩
example : tests check_7174976d2d29_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十一条（节选）　建设工程勘察、设计依法实行招标发包或者直接发包。
制度和政策行动的记录与成效分核
-/
def check_15849bb47fa9_11 : Rule :=
  ⟨"建设工程勘察、设计依法", ["实行"], "招标发包或者直接发包"⟩
theorem rule_15849bb47fa9_11 (e : Evidence) (f : String → Fact) :
    ((review check_15849bb47fa9_11 e).1 = .recorded ↔
      check_15849bb47fa9_11.verbs ≠ [] ∧ e.scope check_15849bb47fa9_11.context = .yes ∧
      e.sameSubject check_15849bb47fa9_11.subject = .yes ∧
      ∀ v ∈ check_15849bb47fa9_11.verbs, e.measure v check_15849bb47fa9_11.subject = .yes) ∧
    review check_15849bb47fa9_11 {e with outcome := f} = ((review check_15849bb47fa9_11 e).1, f check_15849bb47fa9_11.subject) :=
  ⟨recorded_iff check_15849bb47fa9_11 e, outcome_independent check_15849bb47fa9_11 e f⟩
example : tests check_15849bb47fa9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三条（节选）　抚仙湖流域生态保护和高质量发展，坚持党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理，优化、调整流域经济社会发展与流域生态系统和资源环境承载能力相适应。
制度和政策行动的记录与成效分核
-/
def check_825220ef7a38_3 : Rule :=
  ⟨"抚仙湖流域生态保护和高质量发展，", ["坚持"], "党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理，优化、调整流域经济社会发展与流域生态系统和资源环境承载能力相适应"⟩
theorem rule_825220ef7a38_3 (e : Evidence) (f : String → Fact) :
    ((review check_825220ef7a38_3 e).1 = .recorded ↔
      check_825220ef7a38_3.verbs ≠ [] ∧ e.scope check_825220ef7a38_3.context = .yes ∧
      e.sameSubject check_825220ef7a38_3.subject = .yes ∧
      ∀ v ∈ check_825220ef7a38_3.verbs, e.measure v check_825220ef7a38_3.subject = .yes) ∧
    review check_825220ef7a38_3 {e with outcome := f} = ((review check_825220ef7a38_3 e).1, f check_825220ef7a38_3.subject) :=
  ⟨recorded_iff check_825220ef7a38_3 e, outcome_independent check_825220ef7a38_3 e f⟩
example : tests check_825220ef7a38_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三条（节选）　星云湖流域生态保护和高质量发展，坚持党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理。
制度和政策行动的记录与成效分核
-/
def check_ca9129c41251_3 : Rule :=
  ⟨"星云湖流域生态保护和高质量发展，", ["坚持"], "党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理"⟩
theorem rule_ca9129c41251_3 (e : Evidence) (f : String → Fact) :
    ((review check_ca9129c41251_3 e).1 = .recorded ↔
      check_ca9129c41251_3.verbs ≠ [] ∧ e.scope check_ca9129c41251_3.context = .yes ∧
      e.sameSubject check_ca9129c41251_3.subject = .yes ∧
      ∀ v ∈ check_ca9129c41251_3.verbs, e.measure v check_ca9129c41251_3.subject = .yes) ∧
    review check_ca9129c41251_3 {e with outcome := f} = ((review check_ca9129c41251_3 e).1, f check_ca9129c41251_3.subject) :=
  ⟨recorded_iff check_ca9129c41251_3 e, outcome_independent check_ca9129c41251_3 e f⟩
example : tests check_ca9129c41251_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十一条（节选）　生活垃圾实行袋装收集，并逐步做到减量化、分类化、无害化。
制度和政策行动的记录与成效分核
-/
def check_1b5e79f708cb_21 : Rule :=
  ⟨"生活垃圾", ["实行"], "袋装收集，并逐步做到减量化、分类化、无害化"⟩
theorem rule_1b5e79f708cb_21 (e : Evidence) (f : String → Fact) :
    ((review check_1b5e79f708cb_21 e).1 = .recorded ↔
      check_1b5e79f708cb_21.verbs ≠ [] ∧ e.scope check_1b5e79f708cb_21.context = .yes ∧
      e.sameSubject check_1b5e79f708cb_21.subject = .yes ∧
      ∀ v ∈ check_1b5e79f708cb_21.verbs, e.measure v check_1b5e79f708cb_21.subject = .yes) ∧
    review check_1b5e79f708cb_21 {e with outcome := f} = ((review check_1b5e79f708cb_21 e).1, f check_1b5e79f708cb_21.subject) :=
  ⟨recorded_iff check_1b5e79f708cb_21 e, outcome_independent check_1b5e79f708cb_21 e f⟩
example : tests check_1b5e79f708cb_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十五条（节选）　城市绿地系统在坚持节约和集约用地的原则下，实施绿化绿线管理制度。
制度和政策行动的记录与成效分核
-/
def check_1b5e79f708cb_35 : Rule :=
  ⟨"城市绿地系统在", ["坚持"], "节约和集约用地的原则下，实施绿化绿线管理制度"⟩
theorem rule_1b5e79f708cb_35 (e : Evidence) (f : String → Fact) :
    ((review check_1b5e79f708cb_35 e).1 = .recorded ↔
      check_1b5e79f708cb_35.verbs ≠ [] ∧ e.scope check_1b5e79f708cb_35.context = .yes ∧
      e.sameSubject check_1b5e79f708cb_35.subject = .yes ∧
      ∀ v ∈ check_1b5e79f708cb_35.verbs, e.measure v check_1b5e79f708cb_35.subject = .yes) ∧
    review check_1b5e79f708cb_35 {e with outcome := f} = ((review check_1b5e79f708cb_35 e).1, f check_1b5e79f708cb_35.subject) :=
  ⟨recorded_iff check_1b5e79f708cb_35 e, outcome_independent check_1b5e79f708cb_35 e f⟩
example : tests check_1b5e79f708cb_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三条（节选）　杞麓湖流域生态保护和高质量发展，坚持党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理。
制度和政策行动的记录与成效分核
-/
def check_3987c82b6028_3 : Rule :=
  ⟨"杞麓湖流域生态保护和高质量发展，", ["坚持"], "党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理"⟩
theorem rule_3987c82b6028_3 (e : Evidence) (f : String → Fact) :
    ((review check_3987c82b6028_3 e).1 = .recorded ↔
      check_3987c82b6028_3.verbs ≠ [] ∧ e.scope check_3987c82b6028_3.context = .yes ∧
      e.sameSubject check_3987c82b6028_3.subject = .yes ∧
      ∀ v ∈ check_3987c82b6028_3.verbs, e.measure v check_3987c82b6028_3.subject = .yes) ∧
    review check_3987c82b6028_3 {e with outcome := f} = ((review check_3987c82b6028_3 e).1, f check_3987c82b6028_3.subject) :=
  ⟨recorded_iff check_3987c82b6028_3 e, outcome_independent check_3987c82b6028_3 e f⟩
example : tests check_3987c82b6028_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三条（节选）　坚持中国共产党对档案工作的领导。
制度和政策行动的记录与成效分核
-/
def check_771023c484ae_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对档案工作的领导"⟩
theorem rule_771023c484ae_3 (e : Evidence) (f : String → Fact) :
    ((review check_771023c484ae_3 e).1 = .recorded ↔
      check_771023c484ae_3.verbs ≠ [] ∧ e.scope check_771023c484ae_3.context = .yes ∧
      e.sameSubject check_771023c484ae_3.subject = .yes ∧
      ∀ v ∈ check_771023c484ae_3.verbs, e.measure v check_771023c484ae_3.subject = .yes) ∧
    review check_771023c484ae_3 {e with outcome := f} = ((review check_771023c484ae_3 e).1, f check_771023c484ae_3.subject) :=
  ⟨recorded_iff check_771023c484ae_3 e, outcome_independent check_771023c484ae_3 e f⟩
example : tests check_771023c484ae_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三条（节选）　殡葬管理实行积极地、有步骤地推行遗体火化，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事。
制度和政策行动的记录与成效分核
-/
def check_4491ad461c80_3 : Rule :=
  ⟨"殡葬管理", ["实行"], "积极地、有步骤地推行遗体火化，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事"⟩
theorem rule_4491ad461c80_3 (e : Evidence) (f : String → Fact) :
    ((review check_4491ad461c80_3 e).1 = .recorded ↔
      check_4491ad461c80_3.verbs ≠ [] ∧ e.scope check_4491ad461c80_3.context = .yes ∧
      e.sameSubject check_4491ad461c80_3.subject = .yes ∧
      ∀ v ∈ check_4491ad461c80_3.verbs, e.measure v check_4491ad461c80_3.subject = .yes) ∧
    review check_4491ad461c80_3 {e with outcome := f} = ((review check_4491ad461c80_3 e).1, f check_4491ad461c80_3.subject) :=
  ⟨recorded_iff check_4491ad461c80_3 e, outcome_independent check_4491ad461c80_3 e f⟩
example : tests check_4491ad461c80_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第三条（节选）　遵循科学规划、统筹推进、示范引领的原则，维护和发展平等团结互助和谐的社会主义民族关系，努力实现各民族生活更加美好，民族团结和谐局面更加巩固，民族事务治理体系更加健全，促进云南高质量跨越式发展。
制度和政策行动的记录与成效分核
-/
def check_2591f34581ed_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["遵循"], "科学规划、统筹推进、示范引领的原则，维护和发展平等团结互助和谐的社会主义民族关系，努力实现各民族生活更加美好，民族团结和谐局面更加巩固，民族事务治理体系更加健全，促进云南高质量跨越式发展"⟩
theorem rule_2591f34581ed_3 (e : Evidence) (f : String → Fact) :
    ((review check_2591f34581ed_3 e).1 = .recorded ↔
      check_2591f34581ed_3.verbs ≠ [] ∧ e.scope check_2591f34581ed_3.context = .yes ∧
      e.sameSubject check_2591f34581ed_3.subject = .yes ∧
      ∀ v ∈ check_2591f34581ed_3.verbs, e.measure v check_2591f34581ed_3.subject = .yes) ∧
    review check_2591f34581ed_3 {e with outcome := f} = ((review check_2591f34581ed_3 e).1, f check_2591f34581ed_3.subject) :=
  ⟨recorded_iff check_2591f34581ed_3 e, outcome_independent check_2591f34581ed_3 e f⟩
example : tests check_2591f34581ed_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十七条（节选）　建立健全激励机制，支持民族艺术创作、文艺演出、文化交流和少数民族传统节庆等活动，定期举办少数民族文艺汇演。
制度和政策行动的记录与成效分核
-/
def check_2591f34581ed_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "激励机制，支持民族艺术创作、文艺演出、文化交流和少数民族传统节庆等活动，定期举办少数民族文艺汇演"⟩
theorem rule_2591f34581ed_17 (e : Evidence) (f : String → Fact) :
    ((review check_2591f34581ed_17 e).1 = .recorded ↔
      check_2591f34581ed_17.verbs ≠ [] ∧ e.scope check_2591f34581ed_17.context = .yes ∧
      e.sameSubject check_2591f34581ed_17.subject = .yes ∧
      ∀ v ∈ check_2591f34581ed_17.verbs, e.measure v check_2591f34581ed_17.subject = .yes) ∧
    review check_2591f34581ed_17 {e with outcome := f} = ((review check_2591f34581ed_17 e).1, f check_2591f34581ed_17.subject) :=
  ⟨recorded_iff check_2591f34581ed_17 e, outcome_independent check_2591f34581ed_17 e f⟩
example : tests check_2591f34581ed_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十八条（节选）　政府投资的水利工程经营性收入，实行收支两条线管理，主要用于工程的运行、维护、管理、保护、管理人员培训和先进技术推广等。
制度和政策行动的记录与成效分核
-/
def check_9b95c1a0a03f_18 : Rule :=
  ⟨"政府投资的水利工程经营性收入，", ["实行"], "收支两条线管理，主要用于工程的运行、维护、管理、保护、管理人员培训和先进技术推广等"⟩
theorem rule_9b95c1a0a03f_18 (e : Evidence) (f : String → Fact) :
    ((review check_9b95c1a0a03f_18 e).1 = .recorded ↔
      check_9b95c1a0a03f_18.verbs ≠ [] ∧ e.scope check_9b95c1a0a03f_18.context = .yes ∧
      e.sameSubject check_9b95c1a0a03f_18.subject = .yes ∧
      ∀ v ∈ check_9b95c1a0a03f_18.verbs, e.measure v check_9b95c1a0a03f_18.subject = .yes) ∧
    review check_9b95c1a0a03f_18 {e with outcome := f} = ((review check_9b95c1a0a03f_18 e).1, f check_9b95c1a0a03f_18.subject) :=
  ⟨recorded_iff check_9b95c1a0a03f_18 e, outcome_independent check_9b95c1a0a03f_18 e f⟩
example : tests check_9b95c1a0a03f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十二条（节选）　湿地实行分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。
制度和政策行动的记录与成效分核
-/
def check_bef07a7c59a9_12 : Rule :=
  ⟨"湿地", ["实行"], "分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地"⟩
theorem rule_bef07a7c59a9_12 (e : Evidence) (f : String → Fact) :
    ((review check_bef07a7c59a9_12 e).1 = .recorded ↔
      check_bef07a7c59a9_12.verbs ≠ [] ∧ e.scope check_bef07a7c59a9_12.context = .yes ∧
      e.sameSubject check_bef07a7c59a9_12.subject = .yes ∧
      ∀ v ∈ check_bef07a7c59a9_12.verbs, e.measure v check_bef07a7c59a9_12.subject = .yes) ∧
    review check_bef07a7c59a9_12 {e with outcome := f} = ((review check_bef07a7c59a9_12 e).1, f check_bef07a7c59a9_12.subject) :=
  ⟨recorded_iff check_bef07a7c59a9_12 e, outcome_independent check_bef07a7c59a9_12 e f⟩
example : tests check_bef07a7c59a9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三条（节选）　滇池流域生态保护和高质量发展，坚持党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理，优化、调整流域经济社会发展与流域生态系统和资源环境承载能力相适应。
制度和政策行动的记录与成效分核
-/
def check_d6c95ee6fdca_3 : Rule :=
  ⟨"滇池流域生态保护和高质量发展，", ["坚持"], "党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理，优化、调整流域经济社会发展与流域生态系统和资源环境承载能力相适应"⟩
theorem rule_d6c95ee6fdca_3 (e : Evidence) (f : String → Fact) :
    ((review check_d6c95ee6fdca_3 e).1 = .recorded ↔
      check_d6c95ee6fdca_3.verbs ≠ [] ∧ e.scope check_d6c95ee6fdca_3.context = .yes ∧
      e.sameSubject check_d6c95ee6fdca_3.subject = .yes ∧
      ∀ v ∈ check_d6c95ee6fdca_3.verbs, e.measure v check_d6c95ee6fdca_3.subject = .yes) ∧
    review check_d6c95ee6fdca_3 {e with outcome := f} = ((review check_d6c95ee6fdca_3 e).1, f check_d6c95ee6fdca_3.subject) :=
  ⟨recorded_iff check_d6c95ee6fdca_3 e, outcome_independent check_d6c95ee6fdca_3 e f⟩
example : tests check_d6c95ee6fdca_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十七条（节选）　滇池流域生态系统实行自然恢复为主、人工修复为辅的系统治理，提高生态系统和资源环境承载能力，提升生态系统服务功能，恢复自然生态。
制度和政策行动的记录与成效分核
-/
def check_d6c95ee6fdca_57 : Rule :=
  ⟨"滇池流域生态系统", ["实行"], "自然恢复为主、人工修复为辅的系统治理，提高生态系统和资源环境承载能力，提升生态系统服务功能，恢复自然生态"⟩
theorem rule_d6c95ee6fdca_57 (e : Evidence) (f : String → Fact) :
    ((review check_d6c95ee6fdca_57 e).1 = .recorded ↔
      check_d6c95ee6fdca_57.verbs ≠ [] ∧ e.scope check_d6c95ee6fdca_57.context = .yes ∧
      e.sameSubject check_d6c95ee6fdca_57.subject = .yes ∧
      ∀ v ∈ check_d6c95ee6fdca_57.verbs, e.measure v check_d6c95ee6fdca_57.subject = .yes) ∧
    review check_d6c95ee6fdca_57 {e with outcome := f} = ((review check_d6c95ee6fdca_57 e).1, f check_d6c95ee6fdca_57.subject) :=
  ⟨recorded_iff check_d6c95ee6fdca_57 e, outcome_independent check_d6c95ee6fdca_57 e f⟩
example : tests check_d6c95ee6fdca_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第四条（节选）　牛栏江流域实行分区保护。
制度和政策行动的记录与成效分核
-/
def check_2acda9c27ecf_4 : Rule :=
  ⟨"牛栏江流域", ["实行"], "分区保护"⟩
theorem rule_2acda9c27ecf_4 (e : Evidence) (f : String → Fact) :
    ((review check_2acda9c27ecf_4 e).1 = .recorded ↔
      check_2acda9c27ecf_4.verbs ≠ [] ∧ e.scope check_2acda9c27ecf_4.context = .yes ∧
      e.sameSubject check_2acda9c27ecf_4.subject = .yes ∧
      ∀ v ∈ check_2acda9c27ecf_4.verbs, e.measure v check_2acda9c27ecf_4.subject = .yes) ∧
    review check_2acda9c27ecf_4 {e with outcome := f} = ((review check_2acda9c27ecf_4 e).1, f check_2acda9c27ecf_4.subject) :=
  ⟨recorded_iff check_2acda9c27ecf_4 e, outcome_independent check_2acda9c27ecf_4 e f⟩
example : tests check_2acda9c27ecf_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二十四条（节选）　牛栏江流域实行工程造林，发展水源涵养林和水土保持林，增强森林植被水源涵养功能，防治水土流失，改善生态环境。
制度和政策行动的记录与成效分核
-/
def check_2acda9c27ecf_24 : Rule :=
  ⟨"牛栏江流域", ["实行"], "工程造林，发展水源涵养林和水土保持林，增强森林植被水源涵养功能，防治水土流失，改善生态环境"⟩
theorem rule_2acda9c27ecf_24 (e : Evidence) (f : String → Fact) :
    ((review check_2acda9c27ecf_24 e).1 = .recorded ↔
      check_2acda9c27ecf_24.verbs ≠ [] ∧ e.scope check_2acda9c27ecf_24.context = .yes ∧
      e.sameSubject check_2acda9c27ecf_24.subject = .yes ∧
      ∀ v ∈ check_2acda9c27ecf_24.verbs, e.measure v check_2acda9c27ecf_24.subject = .yes) ∧
    review check_2acda9c27ecf_24 {e with outcome := f} = ((review check_2acda9c27ecf_24 e).1, f check_2acda9c27ecf_24.subject) :=
  ⟨recorded_iff check_2acda9c27ecf_24 e, outcome_independent check_2acda9c27ecf_24 e f⟩
example : tests check_2acda9c27ecf_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三条（节选）　生态环境保护坚持中国共产党的领导，贯彻习近平生态文明思想，落实绿水青山就是金山银山的理念，坚持预防为主、系统治理、生态优先、绿色低碳发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_7c44ac69deaa_3 : Rule :=
  ⟨"生态环境保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，落实绿水青山就是金山银山的理念，坚持预防为主、系统治理、生态优先、绿色低碳发展、公众参与、损害担责的原则"⟩
theorem rule_7c44ac69deaa_3 (e : Evidence) (f : String → Fact) :
    ((review check_7c44ac69deaa_3 e).1 = .recorded ↔
      check_7c44ac69deaa_3.verbs ≠ [] ∧ e.scope check_7c44ac69deaa_3.context = .yes ∧
      e.sameSubject check_7c44ac69deaa_3.subject = .yes ∧
      ∀ v ∈ check_7c44ac69deaa_3.verbs, e.measure v check_7c44ac69deaa_3.subject = .yes) ∧
    review check_7c44ac69deaa_3 {e with outcome := f} = ((review check_7c44ac69deaa_3 e).1, f check_7c44ac69deaa_3.subject) :=
  ⟨recorded_iff check_7c44ac69deaa_3 e, outcome_independent check_7c44ac69deaa_3 e f⟩
example : tests check_7c44ac69deaa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二条（节选）　科学技术工作坚持自主创新、重点跨越、支撑发展、引领未来的指导方针，围绕实施科教兴省、人才强省和可持续发展战略，构建具有本省特色的区域创新体系，建设创新型云南。
制度和政策行动的记录与成效分核
-/
def check_44be6c3b5df0_2 : Rule :=
  ⟨"科学技术工作", ["坚持"], "自主创新、重点跨越、支撑发展、引领未来的指导方针，围绕实施科教兴省、人才强省和可持续发展战略，构建具有本省特色的区域创新体系，建设创新型云南"⟩
theorem rule_44be6c3b5df0_2 (e : Evidence) (f : String → Fact) :
    ((review check_44be6c3b5df0_2 e).1 = .recorded ↔
      check_44be6c3b5df0_2.verbs ≠ [] ∧ e.scope check_44be6c3b5df0_2.context = .yes ∧
      e.sameSubject check_44be6c3b5df0_2.subject = .yes ∧
      ∀ v ∈ check_44be6c3b5df0_2.verbs, e.measure v check_44be6c3b5df0_2.subject = .yes) ∧
    review check_44be6c3b5df0_2 {e with outcome := f} = ((review check_44be6c3b5df0_2 e).1, f check_44be6c3b5df0_2.subject) :=
  ⟨recorded_iff check_44be6c3b5df0_2 e, outcome_independent check_44be6c3b5df0_2 e f⟩
example : tests check_44be6c3b5df0_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三条（节选）　程海流域生态保护和高质量发展，坚持党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理。
制度和政策行动的记录与成效分核
-/
def check_aa0082819e1f_3 : Rule :=
  ⟨"程海流域生态保护和高质量发展，", ["坚持"], "党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理"⟩
theorem rule_aa0082819e1f_3 (e : Evidence) (f : String → Fact) :
    ((review check_aa0082819e1f_3 e).1 = .recorded ↔
      check_aa0082819e1f_3.verbs ≠ [] ∧ e.scope check_aa0082819e1f_3.context = .yes ∧
      e.sameSubject check_aa0082819e1f_3.subject = .yes ∧
      ∀ v ∈ check_aa0082819e1f_3.verbs, e.measure v check_aa0082819e1f_3.subject = .yes) ∧
    review check_aa0082819e1f_3 {e with outcome := f} = ((review check_aa0082819e1f_3 e).1, f check_aa0082819e1f_3.subject) :=
  ⟨recorded_iff check_aa0082819e1f_3 e, outcome_independent check_aa0082819e1f_3 e f⟩
example : tests check_aa0082819e1f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第五条（节选）　绿化造林坚持统一规划、限期绿化、分步实施，专业管理与群众管理相结合，生态效益、社会效益、经济效益并重的原则。
制度和政策行动的记录与成效分核
-/
def check_7b28f62dd237_5 : Rule :=
  ⟨"绿化造林", ["坚持"], "统一规划、限期绿化、分步实施，专业管理与群众管理相结合，生态效益、社会效益、经济效益并重的原则"⟩
theorem rule_7b28f62dd237_5 (e : Evidence) (f : String → Fact) :
    ((review check_7b28f62dd237_5 e).1 = .recorded ↔
      check_7b28f62dd237_5.verbs ≠ [] ∧ e.scope check_7b28f62dd237_5.context = .yes ∧
      e.sameSubject check_7b28f62dd237_5.subject = .yes ∧
      ∀ v ∈ check_7b28f62dd237_5.verbs, e.measure v check_7b28f62dd237_5.subject = .yes) ∧
    review check_7b28f62dd237_5 {e with outcome := f} = ((review check_7b28f62dd237_5 e).1, f check_7b28f62dd237_5.subject) :=
  ⟨recorded_iff check_7b28f62dd237_5 e, outcome_independent check_7b28f62dd237_5 e f⟩
example : tests check_7b28f62dd237_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第三条（节选）　保障老年人的合法权益，遵循政府主导、社会参与、全民行动的原则，建立健全保障老年人权益的各项制度，逐步改善保障老年人生活、健康、安全以及参与社会发展的条件，实现老有所养、老有所依、老有所乐、老有所安。
制度和政策行动的记录与成效分核
-/
def check_7f478852bd49_3 : Rule :=
  ⟨"保障老年人的合法权益，", ["遵循"], "政府主导、社会参与、全民行动的原则，建立健全保障老年人权益的各项制度，逐步改善保障老年人生活、健康、安全以及参与社会发展的条件，实现老有所养、老有所依、老有所乐、老有所安"⟩
theorem rule_7f478852bd49_3 (e : Evidence) (f : String → Fact) :
    ((review check_7f478852bd49_3 e).1 = .recorded ↔
      check_7f478852bd49_3.verbs ≠ [] ∧ e.scope check_7f478852bd49_3.context = .yes ∧
      e.sameSubject check_7f478852bd49_3.subject = .yes ∧
      ∀ v ∈ check_7f478852bd49_3.verbs, e.measure v check_7f478852bd49_3.subject = .yes) ∧
    review check_7f478852bd49_3 {e with outcome := f} = ((review check_7f478852bd49_3 e).1, f check_7f478852bd49_3.subject) :=
  ⟨recorded_iff check_7f478852bd49_3 e, outcome_independent check_7f478852bd49_3 e f⟩
example : tests check_7f478852bd49_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第四条（节选）　行政事业性收费实行中央和省两级审批管理制度。
制度和政策行动的记录与成效分核
-/
def check_fc47210bdaa4_4 : Rule :=
  ⟨"行政事业性收费", ["实行"], "中央和省两级审批管理制度"⟩
theorem rule_fc47210bdaa4_4 (e : Evidence) (f : String → Fact) :
    ((review check_fc47210bdaa4_4 e).1 = .recorded ↔
      check_fc47210bdaa4_4.verbs ≠ [] ∧ e.scope check_fc47210bdaa4_4.context = .yes ∧
      e.sameSubject check_fc47210bdaa4_4.subject = .yes ∧
      ∀ v ∈ check_fc47210bdaa4_4.verbs, e.measure v check_fc47210bdaa4_4.subject = .yes) ∧
    review check_fc47210bdaa4_4 {e with outcome := f} = ((review check_fc47210bdaa4_4 e).1, f check_fc47210bdaa4_4.subject) :=
  ⟨recorded_iff check_fc47210bdaa4_4 e, outcome_independent check_fc47210bdaa4_4 e f⟩
example : tests check_fc47210bdaa4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十条（节选）　机动车号牌实行计算机公开自动选号。
制度和政策行动的记录与成效分核
-/
def check_3448b42a8954_10 : Rule :=
  ⟨"机动车号牌", ["实行"], "计算机公开自动选号"⟩
theorem rule_3448b42a8954_10 (e : Evidence) (f : String → Fact) :
    ((review check_3448b42a8954_10 e).1 = .recorded ↔
      check_3448b42a8954_10.verbs ≠ [] ∧ e.scope check_3448b42a8954_10.context = .yes ∧
      e.sameSubject check_3448b42a8954_10.subject = .yes ∧
      ∀ v ∈ check_3448b42a8954_10.verbs, e.measure v check_3448b42a8954_10.subject = .yes) ∧
    review check_3448b42a8954_10 {e with outcome := f} = ((review check_3448b42a8954_10 e).1, f check_3448b42a8954_10.subject) :=
  ⟨recorded_iff check_3448b42a8954_10 e, outcome_independent check_3448b42a8954_10 e f⟩
example : tests check_3448b42a8954_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第三条（节选）　阳宗海保护区生态保护和高质量发展，坚持党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理，优化、调整经济社会发展与生态系统和资源环境承载能力相适应。
制度和政策行动的记录与成效分核
-/
def check_a6c1c93fcfac_3 : Rule :=
  ⟨"阳宗海保护区生态保护和高质量发展，", ["坚持"], "党的领导，坚持生态优先、绿色发展，共抓大保护、不搞大开发，坚持统筹协调、科学规划、创新驱动、综合治理、系统治理、源头治理，优化、调整经济社会发展与生态系统和资源环境承载能力相适应"⟩
theorem rule_a6c1c93fcfac_3 (e : Evidence) (f : String → Fact) :
    ((review check_a6c1c93fcfac_3 e).1 = .recorded ↔
      check_a6c1c93fcfac_3.verbs ≠ [] ∧ e.scope check_a6c1c93fcfac_3.context = .yes ∧
      e.sameSubject check_a6c1c93fcfac_3.subject = .yes ∧
      ∀ v ∈ check_a6c1c93fcfac_3.verbs, e.measure v check_a6c1c93fcfac_3.subject = .yes) ∧
    review check_a6c1c93fcfac_3 {e with outcome := f} = ((review check_a6c1c93fcfac_3 e).1, f check_a6c1c93fcfac_3.subject) :=
  ⟨recorded_iff check_a6c1c93fcfac_3 e, outcome_independent check_a6c1c93fcfac_3 e f⟩
example : tests check_a6c1c93fcfac_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第三条（节选）　陆生野生动物保护工作坚持保护优先、规范利用、严格监管、公众参与的原则，加强重要生态系统保护和修复，鼓励和支持开展陆生野生动物科学研究与应用，秉持生态文明理念，推动绿色发展。
制度和政策行动的记录与成效分核
-/
def check_70c04c95a4c5_3 : Rule :=
  ⟨"陆生野生动物保护工作", ["坚持"], "保护优先、规范利用、严格监管、公众参与的原则，加强重要生态系统保护和修复，鼓励和支持开展陆生野生动物科学研究与应用，秉持生态文明理念，推动绿色发展"⟩
theorem rule_70c04c95a4c5_3 (e : Evidence) (f : String → Fact) :
    ((review check_70c04c95a4c5_3 e).1 = .recorded ↔
      check_70c04c95a4c5_3.verbs ≠ [] ∧ e.scope check_70c04c95a4c5_3.context = .yes ∧
      e.sameSubject check_70c04c95a4c5_3.subject = .yes ∧
      ∀ v ∈ check_70c04c95a4c5_3.verbs, e.measure v check_70c04c95a4c5_3.subject = .yes) ∧
    review check_70c04c95a4c5_3 {e with outcome := f} = ((review check_70c04c95a4c5_3 e).1, f check_70c04c95a4c5_3.subject) :=
  ⟨recorded_iff check_70c04c95a4c5_3 e, outcome_independent check_70c04c95a4c5_3 e f⟩
example : tests check_70c04c95a4c5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
