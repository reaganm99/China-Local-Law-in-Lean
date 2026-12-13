import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三条（节选）　产业园区坚持开放合作、创新驱动、科学发展，以打造高端产业集聚区、产业和城市融合发展样板区、科教和人才资源富集区、国际合作与自由贸易试验区为目标，建设成为中国—马来西亚投资合作旗舰项目和中国—东盟合作示范区。
制度和政策行动的记录与成效分核
-/
def check_d28d182bb973_3 : Rule :=
  ⟨"产业园区", ["坚持"], "开放合作、创新驱动、科学发展，以打造高端产业集聚区、产业和城市融合发展样板区、科教和人才资源富集区、国际合作与自由贸易试验区为目标，建设成为中国—马来西亚投资合作旗舰项目和中国—东盟合作示范区"⟩
theorem rule_d28d182bb973_3 (e : Evidence) (f : String → Fact) :
    ((review check_d28d182bb973_3 e).1 = .recorded ↔
      check_d28d182bb973_3.verbs ≠ [] ∧ e.scope check_d28d182bb973_3.context = .yes ∧
      e.sameSubject check_d28d182bb973_3.subject = .yes ∧
      ∀ v ∈ check_d28d182bb973_3.verbs, e.measure v check_d28d182bb973_3.subject = .yes) ∧
    review check_d28d182bb973_3 {e with outcome := f} = ((review check_d28d182bb973_3 e).1, f check_d28d182bb973_3.subject) :=
  ⟨recorded_iff check_d28d182bb973_3 e, outcome_independent check_d28d182bb973_3 e f⟩
example : tests check_d28d182bb973_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十二条（节选）　园区管委会对产业园区市场主体实行以事中、事后监管为主的动态监管，建立抽查和责任追溯制度，实施企业年度报告公示和企业经营异常名录管理；
制度和政策行动的记录与成效分核
-/
def check_d28d182bb973_22 : Rule :=
  ⟨"园区管委会对产业园区市场主体", ["实行"], "以事中、事后监管为主的动态监管，建立抽查和责任追溯制度，实施企业年度报告公示和企业经营异常名录管理"⟩
theorem rule_d28d182bb973_22 (e : Evidence) (f : String → Fact) :
    ((review check_d28d182bb973_22 e).1 = .recorded ↔
      check_d28d182bb973_22.verbs ≠ [] ∧ e.scope check_d28d182bb973_22.context = .yes ∧
      e.sameSubject check_d28d182bb973_22.subject = .yes ∧
      ∀ v ∈ check_d28d182bb973_22.verbs, e.measure v check_d28d182bb973_22.subject = .yes) ∧
    review check_d28d182bb973_22 {e with outcome := f} = ((review check_d28d182bb973_22 e).1, f check_d28d182bb973_22.subject) :=
  ⟨recorded_iff check_d28d182bb973_22 e, outcome_independent check_d28d182bb973_22 e f⟩
example : tests check_d28d182bb973_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第七条（节选）　鼓励自贸试验区先行先试，推动全面创新，充分激发市场主体活力。
制度和政策行动的记录与成效分核
-/
def check_c0adb6b0108b_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "自贸试验区先行先试，推动全面创新，充分激发市场主体活力"⟩
theorem rule_c0adb6b0108b_7 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_7 e).1 = .recorded ↔
      check_c0adb6b0108b_7.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_7.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_7.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_7.verbs, e.measure v check_c0adb6b0108b_7.subject = .yes) ∧
    review check_c0adb6b0108b_7 {e with outcome := f} = ((review check_c0adb6b0108b_7 e).1, f check_c0adb6b0108b_7.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_7 e, outcome_independent check_c0adb6b0108b_7 e f⟩
example : tests check_c0adb6b0108b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十七条（节选）　保障不同市场主体平等准入，支持生产要素向自贸试验区先进生产力集聚，推动要素配置依据市场规则、市场价格、市场竞争实现效益最大化和效率最优化，确保优质要素在自贸试验区优先落地。
制度和政策行动的记录与成效分核
-/
def check_c0adb6b0108b_17 : Rule :=
  ⟨"保障不同市场主体平等准入，", ["支持"], "生产要素向自贸试验区先进生产力集聚，推动要素配置依据市场规则、市场价格、市场竞争实现效益最大化和效率最优化，确保优质要素在自贸试验区优先落地"⟩
theorem rule_c0adb6b0108b_17 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_17 e).1 = .recorded ↔
      check_c0adb6b0108b_17.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_17.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_17.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_17.verbs, e.measure v check_c0adb6b0108b_17.subject = .yes) ∧
    review check_c0adb6b0108b_17 {e with outcome := f} = ((review check_c0adb6b0108b_17 e).1, f check_c0adb6b0108b_17.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_17 e, outcome_independent check_c0adb6b0108b_17 e f⟩
example : tests check_c0adb6b0108b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十八条（节选）　支持自贸试验区建设面向东盟的大宗商品交易中心、离岸贸易中心、全球采购中心、跨境电商海外保税仓等贸易新业态。
制度和政策行动的记录与成效分核
-/
def check_c0adb6b0108b_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区建设面向东盟的大宗商品交易中心、离岸贸易中心、全球采购中心、跨境电商海外保税仓等贸易新业态"⟩
theorem rule_c0adb6b0108b_28 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_28 e).1 = .recorded ↔
      check_c0adb6b0108b_28.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_28.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_28.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_28.verbs, e.measure v check_c0adb6b0108b_28.subject = .yes) ∧
    review check_c0adb6b0108b_28 {e with outcome := f} = ((review check_c0adb6b0108b_28 e).1, f check_c0adb6b0108b_28.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_28 e, outcome_independent check_c0adb6b0108b_28 e f⟩
example : tests check_c0adb6b0108b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十七条（节选）　鼓励在自贸试验区设立各类金融法人机构及其分支机构。
制度和政策行动的记录与成效分核
-/
def check_c0adb6b0108b_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在自贸试验区设立各类金融法人机构及其分支机构"⟩
theorem rule_c0adb6b0108b_37 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_37 e).1 = .recorded ↔
      check_c0adb6b0108b_37.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_37.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_37.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_37.verbs, e.measure v check_c0adb6b0108b_37.subject = .yes) ∧
    review check_c0adb6b0108b_37 {e with outcome := f} = ((review check_c0adb6b0108b_37 e).1, f check_c0adb6b0108b_37.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_37 e, outcome_independent check_c0adb6b0108b_37 e f⟩
example : tests check_c0adb6b0108b_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十三条（节选）　支持自贸试验区建设面向东盟的数字经济总部基地、区域性国际数据交易中心、国际港口智慧物流中心、大数据处理中心、离岸外包服务中心、中国—东盟跨境电子商务示范基地等数字经济产业集聚区，探索制定中国—东盟数字贸易标准，带动与东盟国家的数字经济产业合作。
制度和政策行动的记录与成效分核
-/
def check_c0adb6b0108b_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区建设面向东盟的数字经济总部基地、区域性国际数据交易中心、国际港口智慧物流中心、大数据处理中心、离岸外包服务中心、中国—东盟跨境电子商务示范基地等数字经济产业集聚区，探索制定中国—东盟数字贸易标准，带动与东盟国家的数字经济产业合作"⟩
theorem rule_c0adb6b0108b_43 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_43 e).1 = .recorded ↔
      check_c0adb6b0108b_43.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_43.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_43.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_43.verbs, e.measure v check_c0adb6b0108b_43.subject = .yes) ∧
    review check_c0adb6b0108b_43 {e with outcome := f} = ((review check_c0adb6b0108b_43 e).1, f check_c0adb6b0108b_43.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_43 e, outcome_independent check_c0adb6b0108b_43 e f⟩
example : tests check_c0adb6b0108b_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十条（节选）　支持行业协会、商会等参与自贸试验区建设，推动行业协会、商会等制定行业管理标准和行业公约，加强行业自律。
制度和政策行动的记录与成效分核
-/
def check_c0adb6b0108b_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "行业协会、商会等参与自贸试验区建设，推动行业协会、商会等制定行业管理标准和行业公约，加强行业自律"⟩
theorem rule_c0adb6b0108b_50 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_50 e).1 = .recorded ↔
      check_c0adb6b0108b_50.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_50.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_50.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_50.verbs, e.measure v check_c0adb6b0108b_50.subject = .yes) ∧
    review check_c0adb6b0108b_50 {e with outcome := f} = ((review check_c0adb6b0108b_50 e).1, f check_c0adb6b0108b_50.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_50 e, outcome_independent check_c0adb6b0108b_50 e f⟩
example : tests check_c0adb6b0108b_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四条（节选）　北部湾经济区开放开发坚持以人为本、科学发展，开放合作、互利共赢，市场导向、有序开发，科学布局、优势互补，陆海统筹、绿色发展的原则。
制度和政策行动的记录与成效分核
-/
def check_2448ebc1a6ee_4 : Rule :=
  ⟨"北部湾经济区开放开发", ["坚持"], "以人为本、科学发展，开放合作、互利共赢，市场导向、有序开发，科学布局、优势互补，陆海统筹、绿色发展的原则"⟩
theorem rule_2448ebc1a6ee_4 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_4 e).1 = .recorded ↔
      check_2448ebc1a6ee_4.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_4.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_4.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_4.verbs, e.measure v check_2448ebc1a6ee_4.subject = .yes) ∧
    review check_2448ebc1a6ee_4 {e with outcome := f} = ((review check_2448ebc1a6ee_4 e).1, f check_2448ebc1a6ee_4.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_4 e, outcome_independent check_2448ebc1a6ee_4 e f⟩
example : tests check_2448ebc1a6ee_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第五条（节选）　北部湾经济区开展行政体制、投资、贸易、金融等领域的改革创新，营造国际化、市场化、法治化的营商环境。
制度和政策行动的记录与成效分核
-/
def check_2448ebc1a6ee_5 : Rule :=
  ⟨"北部湾经济区", ["开展"], "行政体制、投资、贸易、金融等领域的改革创新，营造国际化、市场化、法治化的营商环境"⟩
theorem rule_2448ebc1a6ee_5 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_5 e).1 = .recorded ↔
      check_2448ebc1a6ee_5.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_5.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_5.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_5.verbs, e.measure v check_2448ebc1a6ee_5.subject = .yes) ∧
    review check_2448ebc1a6ee_5 {e with outcome := f} = ((review check_2448ebc1a6ee_5 e).1, f check_2448ebc1a6ee_5.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_5 e, outcome_independent check_2448ebc1a6ee_5 e f⟩
example : tests check_2448ebc1a6ee_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十三条（节选）　北部湾经济区实施更加积极的人才引进和激励政策，开展人才引进、人才管理和人才福利制度改革创新，实施紧缺人才清单管理制度，建立与机关、企业事业单位等多渠道人才交流模式和机制，对境外人才在北部湾经济区内出入境、工作学习、创新创业、停留居留等方面提供便利。
制度和政策行动的记录与成效分核
-/
def check_2448ebc1a6ee_23 : Rule :=
  ⟨"北部湾经济区实施更加积极的人才引进和激励政策，", ["开展"], "人才引进、人才管理和人才福利制度改革创新，实施紧缺人才清单管理制度，建立与机关、企业事业单位等多渠道人才交流模式和机制，对境外人才在北部湾经济区内出入境、工作学习、创新创业、停留居留等方面提供便利"⟩
theorem rule_2448ebc1a6ee_23 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_23 e).1 = .recorded ↔
      check_2448ebc1a6ee_23.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_23.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_23.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_23.verbs, e.measure v check_2448ebc1a6ee_23.subject = .yes) ∧
    review check_2448ebc1a6ee_23 {e with outcome := f} = ((review check_2448ebc1a6ee_23 e).1, f check_2448ebc1a6ee_23.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_23 e, outcome_independent check_2448ebc1a6ee_23 e f⟩
example : tests check_2448ebc1a6ee_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十六条（节选）　统筹北部湾经济区的港口建设、产业发展和城镇布局，加强港口分工协作和交通互联互通，推动产业集聚、园区互动、港产城融合，加强城市功能、产业布局、旅游互动等协作。
制度和政策行动的记录与成效分核
-/
def check_2448ebc1a6ee_36 : Rule :=
  ⟨"统筹北部湾经济区的港口建设、产业发展和城镇布局，", ["加强"], "港口分工协作和交通互联互通，推动产业集聚、园区互动、港产城融合，加强城市功能、产业布局、旅游互动等协作"⟩
theorem rule_2448ebc1a6ee_36 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_36 e).1 = .recorded ↔
      check_2448ebc1a6ee_36.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_36.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_36.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_36.verbs, e.measure v check_2448ebc1a6ee_36.subject = .yes) ∧
    review check_2448ebc1a6ee_36 {e with outcome := f} = ((review check_2448ebc1a6ee_36 e).1, f check_2448ebc1a6ee_36.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_36 e, outcome_independent check_2448ebc1a6ee_36 e f⟩
example : tests check_2448ebc1a6ee_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第三条（节选）　常委会的人事任免工作，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持民主集中制，坚持严格依法办事，实现党管干部原则与人大常委会依法行使任免权相统一。
制度和政策行动的记录与成效分核
-/
def check_5b669e38535e_3 : Rule :=
  ⟨"常委会的人事任免工作，", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持民主集中制，坚持严格依法办事，实现党管干部原则与人大常委会依法行使任免权相统一"⟩
theorem rule_5b669e38535e_3 (e : Evidence) (f : String → Fact) :
    ((review check_5b669e38535e_3 e).1 = .recorded ↔
      check_5b669e38535e_3.verbs ≠ [] ∧ e.scope check_5b669e38535e_3.context = .yes ∧
      e.sameSubject check_5b669e38535e_3.subject = .yes ∧
      ∀ v ∈ check_5b669e38535e_3.verbs, e.measure v check_5b669e38535e_3.subject = .yes) ∧
    review check_5b669e38535e_3 {e with outcome := f} = ((review check_5b669e38535e_3 e).1, f check_5b669e38535e_3.subject) :=
  ⟨recorded_iff check_5b669e38535e_3 e, outcome_independent check_5b669e38535e_3 e f⟩
example : tests check_5b669e38535e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四条（节选）　常委会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
制度和政策行动的记录与成效分核
-/
def check_20a0ab9dc7a3_4 : Rule :=
  ⟨"常委会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_20a0ab9dc7a3_4 (e : Evidence) (f : String → Fact) :
    ((review check_20a0ab9dc7a3_4 e).1 = .recorded ↔
      check_20a0ab9dc7a3_4.verbs ≠ [] ∧ e.scope check_20a0ab9dc7a3_4.context = .yes ∧
      e.sameSubject check_20a0ab9dc7a3_4.subject = .yes ∧
      ∀ v ∈ check_20a0ab9dc7a3_4.verbs, e.measure v check_20a0ab9dc7a3_4.subject = .yes) ∧
    review check_20a0ab9dc7a3_4 {e with outcome := f} = ((review check_20a0ab9dc7a3_4 e).1, f check_20a0ab9dc7a3_4.subject) :=
  ⟨recorded_iff check_20a0ab9dc7a3_4 e, outcome_independent check_20a0ab9dc7a3_4 e f⟩
example : tests check_20a0ab9dc7a3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第一条（节选）　根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合本自治区人民代表大会的工作实际，制定本规则。
制度和政策行动的记录与成效分核
-/
def check_b0c84ee8f95e_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合本自治区人民代表大会的工作实际，", ["制定"], "本规则"⟩
theorem rule_b0c84ee8f95e_1 (e : Evidence) (f : String → Fact) :
    ((review check_b0c84ee8f95e_1 e).1 = .recorded ↔
      check_b0c84ee8f95e_1.verbs ≠ [] ∧ e.scope check_b0c84ee8f95e_1.context = .yes ∧
      e.sameSubject check_b0c84ee8f95e_1.subject = .yes ∧
      ∀ v ∈ check_b0c84ee8f95e_1.verbs, e.measure v check_b0c84ee8f95e_1.subject = .yes) ∧
    review check_b0c84ee8f95e_1 {e with outcome := f} = ((review check_b0c84ee8f95e_1 e).1, f check_b0c84ee8f95e_1.subject) :=
  ⟨recorded_iff check_b0c84ee8f95e_1 e, outcome_independent check_b0c84ee8f95e_1 e f⟩
example : tests check_b0c84ee8f95e_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十六条（节选）　依法享有政治权利并与本企业建立劳动关系的职工，均可当选为本企业的职工代表。
制度和政策行动的记录与成效分核
-/
def check_b25e711425e5_16 : Rule :=
  ⟨"依法享有政治权利并与本企业", ["建立"], "劳动关系的职工，均可当选为本企业的职工代表"⟩
theorem rule_b25e711425e5_16 (e : Evidence) (f : String → Fact) :
    ((review check_b25e711425e5_16 e).1 = .recorded ↔
      check_b25e711425e5_16.verbs ≠ [] ∧ e.scope check_b25e711425e5_16.context = .yes ∧
      e.sameSubject check_b25e711425e5_16.subject = .yes ∧
      ∀ v ∈ check_b25e711425e5_16.verbs, e.measure v check_b25e711425e5_16.subject = .yes) ∧
    review check_b25e711425e5_16 {e with outcome := f} = ((review check_b25e711425e5_16 e).1, f check_b25e711425e5_16.subject) :=
  ⟨recorded_iff check_b25e711425e5_16 e, outcome_independent check_b25e711425e5_16 e f⟩
example : tests check_b25e711425e5_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门主管本行政区域内的种子工作，其所属种子管理机构依法开展监督、管理和服务的具体事务性工作。
制度和政策行动的记录与成效分核
-/
def check_d4664004c6ae_4 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门主管本行政区域内的种子工作，其所属种子管理机构依法", ["开展"], "监督、管理和服务的具体事务性工作"⟩
theorem rule_d4664004c6ae_4 (e : Evidence) (f : String → Fact) :
    ((review check_d4664004c6ae_4 e).1 = .recorded ↔
      check_d4664004c6ae_4.verbs ≠ [] ∧ e.scope check_d4664004c6ae_4.context = .yes ∧
      e.sameSubject check_d4664004c6ae_4.subject = .yes ∧
      ∀ v ∈ check_d4664004c6ae_4.verbs, e.measure v check_d4664004c6ae_4.subject = .yes) ∧
    review check_d4664004c6ae_4 {e with outcome := f} = ((review check_d4664004c6ae_4 e).1, f check_d4664004c6ae_4.subject) :=
  ⟨recorded_iff check_d4664004c6ae_4 e, outcome_independent check_d4664004c6ae_4 e f⟩
example : tests check_d4664004c6ae_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十五条（节选）　各级人民代表大会代表实行差额选举，代表候选人的人数应多于应选代表的名额。
制度和政策行动的记录与成效分核
-/
def check_d618a471594d_35 : Rule :=
  ⟨"各级人民代表大会代表", ["实行"], "差额选举，代表候选人的人数应多于应选代表的名额"⟩
theorem rule_d618a471594d_35 (e : Evidence) (f : String → Fact) :
    ((review check_d618a471594d_35 e).1 = .recorded ↔
      check_d618a471594d_35.verbs ≠ [] ∧ e.scope check_d618a471594d_35.context = .yes ∧
      e.sameSubject check_d618a471594d_35.subject = .yes ∧
      ∀ v ∈ check_d618a471594d_35.verbs, e.measure v check_d618a471594d_35.subject = .yes) ∧
    review check_d618a471594d_35 {e with outcome := f} = ((review check_d618a471594d_35 e).1, f check_d618a471594d_35.subject) :=
  ⟨recorded_iff check_d618a471594d_35 e, outcome_independent check_d618a471594d_35 e f⟩
example : tests check_d618a471594d_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十八条（节选）　危险废物的收集、贮存、利用、处置实行集中就近原则。
制度和政策行动的记录与成效分核
-/
def check_1bb91f5e4999_38 : Rule :=
  ⟨"危险废物的收集、贮存、利用、处置", ["实行"], "集中就近原则"⟩
theorem rule_1bb91f5e4999_38 (e : Evidence) (f : String → Fact) :
    ((review check_1bb91f5e4999_38 e).1 = .recorded ↔
      check_1bb91f5e4999_38.verbs ≠ [] ∧ e.scope check_1bb91f5e4999_38.context = .yes ∧
      e.sameSubject check_1bb91f5e4999_38.subject = .yes ∧
      ∀ v ∈ check_1bb91f5e4999_38.verbs, e.measure v check_1bb91f5e4999_38.subject = .yes) ∧
    review check_1bb91f5e4999_38 {e with outcome := f} = ((review check_1bb91f5e4999_38 e).1, f check_1bb91f5e4999_38.subject) :=
  ⟨recorded_iff check_1bb91f5e4999_38 e, outcome_independent check_1bb91f5e4999_38 e f⟩
example : tests check_1bb91f5e4999_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十六条（节选）　公共场所的题词、题字和招牌中的手书字，提倡使用规范汉字。
制度和政策行动的记录与成效分核
-/
def check_598f5d1b749b_16 : Rule :=
  ⟨"公共场所的题词、题字和招牌中的手书字，", ["提倡"], "使用规范汉字"⟩
theorem rule_598f5d1b749b_16 (e : Evidence) (f : String → Fact) :
    ((review check_598f5d1b749b_16 e).1 = .recorded ↔
      check_598f5d1b749b_16.verbs ≠ [] ∧ e.scope check_598f5d1b749b_16.context = .yes ∧
      e.sameSubject check_598f5d1b749b_16.subject = .yes ∧
      ∀ v ∈ check_598f5d1b749b_16.verbs, e.measure v check_598f5d1b749b_16.subject = .yes) ∧
    review check_598f5d1b749b_16 {e with outcome := f} = ((review check_598f5d1b749b_16 e).1, f check_598f5d1b749b_16.subject) :=
  ⟨recorded_iff check_598f5d1b749b_16 e, outcome_independent check_598f5d1b749b_16 e f⟩
example : tests check_598f5d1b749b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三条（节选）　村民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_3eb5c590b56d_3 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_3eb5c590b56d_3 (e : Evidence) (f : String → Fact) :
    ((review check_3eb5c590b56d_3 e).1 = .recorded ↔
      check_3eb5c590b56d_3.verbs ≠ [] ∧ e.scope check_3eb5c590b56d_3.context = .yes ∧
      e.sameSubject check_3eb5c590b56d_3.subject = .yes ∧
      ∀ v ∈ check_3eb5c590b56d_3.verbs, e.measure v check_3eb5c590b56d_3.subject = .yes) ∧
    review check_3eb5c590b56d_3 {e with outcome := f} = ((review check_3eb5c590b56d_3 e).1, f check_3eb5c590b56d_3.subject) :=
  ⟨recorded_iff check_3eb5c590b56d_3 e, outcome_independent check_3eb5c590b56d_3 e f⟩
example : tests check_3eb5c590b56d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十一条（节选）　村民委员会成员实行任期职务补贴和统筹补贴。
制度和政策行动的记录与成效分核
-/
def check_3eb5c590b56d_11 : Rule :=
  ⟨"村民委员会成员", ["实行"], "任期职务补贴和统筹补贴"⟩
theorem rule_3eb5c590b56d_11 (e : Evidence) (f : String → Fact) :
    ((review check_3eb5c590b56d_11 e).1 = .recorded ↔
      check_3eb5c590b56d_11.verbs ≠ [] ∧ e.scope check_3eb5c590b56d_11.context = .yes ∧
      e.sameSubject check_3eb5c590b56d_11.subject = .yes ∧
      ∀ v ∈ check_3eb5c590b56d_11.verbs, e.measure v check_3eb5c590b56d_11.subject = .yes) ∧
    review check_3eb5c590b56d_11 {e with outcome := f} = ((review check_3eb5c590b56d_11 e).1, f check_3eb5c590b56d_11.subject) :=
  ⟨recorded_iff check_3eb5c590b56d_11 e, outcome_independent check_3eb5c590b56d_11 e f⟩
example : tests check_3eb5c590b56d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三条（节选）　森林管理实行以营林为基础、普遍护林、大力造林、采育结合、永续利用的方针，不断扩大森林资源，实现自然生态良性循环。
制度和政策行动的记录与成效分核
-/
def check_62b6d113b4d1_3 : Rule :=
  ⟨"森林管理", ["实行"], "以营林为基础、普遍护林、大力造林、采育结合、永续利用的方针，不断扩大森林资源，实现自然生态良性循环"⟩
theorem rule_62b6d113b4d1_3 (e : Evidence) (f : String → Fact) :
    ((review check_62b6d113b4d1_3 e).1 = .recorded ↔
      check_62b6d113b4d1_3.verbs ≠ [] ∧ e.scope check_62b6d113b4d1_3.context = .yes ∧
      e.sameSubject check_62b6d113b4d1_3.subject = .yes ∧
      ∀ v ∈ check_62b6d113b4d1_3.verbs, e.measure v check_62b6d113b4d1_3.subject = .yes) ∧
    review check_62b6d113b4d1_3 {e with outcome := f} = ((review check_62b6d113b4d1_3 e).1, f check_62b6d113b4d1_3.subject) :=
  ⟨recorded_iff check_62b6d113b4d1_3 e, outcome_independent check_62b6d113b4d1_3 e f⟩
example : tests check_62b6d113b4d1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第八条（节选）　消防安全责任制坚持党政同责、一岗双责、齐抓共管、失职追责。
制度和政策行动的记录与成效分核
-/
def check_c72ecc48ed37_8 : Rule :=
  ⟨"消防安全责任制", ["坚持"], "党政同责、一岗双责、齐抓共管、失职追责"⟩
theorem rule_c72ecc48ed37_8 (e : Evidence) (f : String → Fact) :
    ((review check_c72ecc48ed37_8 e).1 = .recorded ↔
      check_c72ecc48ed37_8.verbs ≠ [] ∧ e.scope check_c72ecc48ed37_8.context = .yes ∧
      e.sameSubject check_c72ecc48ed37_8.subject = .yes ∧
      ∀ v ∈ check_c72ecc48ed37_8.verbs, e.measure v check_c72ecc48ed37_8.subject = .yes) ∧
    review check_c72ecc48ed37_8 {e with outcome := f} = ((review check_c72ecc48ed37_8 e).1, f check_c72ecc48ed37_8.subject) :=
  ⟨recorded_iff check_c72ecc48ed37_8 e, outcome_independent check_c72ecc48ed37_8 e f⟩
example : tests check_c72ecc48ed37_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第二条（节选）　红十字会坚持中国共产党的领导，依照法律、法规和中国红十字会章程，独立自主地开展工作。
制度和政策行动的记录与成效分核
-/
def check_bedbd3cbe742_2 : Rule :=
  ⟨"红十字会", ["坚持"], "中国共产党的领导，依照法律、法规和中国红十字会章程，独立自主地开展工作"⟩
theorem rule_bedbd3cbe742_2 (e : Evidence) (f : String → Fact) :
    ((review check_bedbd3cbe742_2 e).1 = .recorded ↔
      check_bedbd3cbe742_2.verbs ≠ [] ∧ e.scope check_bedbd3cbe742_2.context = .yes ∧
      e.sameSubject check_bedbd3cbe742_2.subject = .yes ∧
      ∀ v ∈ check_bedbd3cbe742_2.verbs, e.measure v check_bedbd3cbe742_2.subject = .yes) ∧
    review check_bedbd3cbe742_2 {e with outcome := f} = ((review check_bedbd3cbe742_2 e).1, f check_bedbd3cbe742_2.subject) :=
  ⟨recorded_iff check_bedbd3cbe742_2 e, outcome_independent check_bedbd3cbe742_2 e f⟩
example : tests check_bedbd3cbe742_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第八条（节选）　涉及国家安全或者重大利益需要保密的技术、国家实行许可证制度的技术进入技术市场以及向国外出口技术或者向外商投资企业转让技术，按国家有关规定执行。
制度和政策行动的记录与成效分核
-/
def check_c787f8783220_8 : Rule :=
  ⟨"涉及国家安全或者重大利益需要保密的技术、国家", ["实行"], "许可证制度的技术进入技术市场以及向国外出口技术或者向外商投资企业转让技术，按国家有关规定执行"⟩
theorem rule_c787f8783220_8 (e : Evidence) (f : String → Fact) :
    ((review check_c787f8783220_8 e).1 = .recorded ↔
      check_c787f8783220_8.verbs ≠ [] ∧ e.scope check_c787f8783220_8.context = .yes ∧
      e.sameSubject check_c787f8783220_8.subject = .yes ∧
      ∀ v ∈ check_c787f8783220_8.verbs, e.measure v check_c787f8783220_8.subject = .yes) ∧
    review check_c787f8783220_8 {e with outcome := f} = ((review check_c787f8783220_8 e).1, f check_c787f8783220_8.subject) :=
  ⟨recorded_iff check_c787f8783220_8 e, outcome_independent check_c787f8783220_8 e f⟩
example : tests check_c787f8783220_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十条（节选）　完善自治区、市、县、乡四级领导干部学法用法联系点制度，不断打造基层法治宣传教育示范点，推动基层法治宣传教育工作深入开展。
制度和政策行动的记录与成效分核
-/
def check_577d70d66d58_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "自治区、市、县、乡四级领导干部学法用法联系点制度，不断打造基层法治宣传教育示范点，推动基层法治宣传教育工作深入开展"⟩
theorem rule_577d70d66d58_40 (e : Evidence) (f : String → Fact) :
    ((review check_577d70d66d58_40 e).1 = .recorded ↔
      check_577d70d66d58_40.verbs ≠ [] ∧ e.scope check_577d70d66d58_40.context = .yes ∧
      e.sameSubject check_577d70d66d58_40.subject = .yes ∧
      ∀ v ∈ check_577d70d66d58_40.verbs, e.measure v check_577d70d66d58_40.subject = .yes) ∧
    review check_577d70d66d58_40 {e with outcome := f} = ((review check_577d70d66d58_40 e).1, f check_577d70d66d58_40.subject) :=
  ⟨recorded_iff check_577d70d66d58_40 e, outcome_independent check_577d70d66d58_40 e f⟩
example : tests check_577d70d66d58_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第四条（节选）　海上搜寻救助坚持以人为本，遇险人员有获得无偿搜寻救助的权利。
制度和政策行动的记录与成效分核
-/
def check_2042e8c3318b_4 : Rule :=
  ⟨"海上搜寻救助", ["坚持"], "以人为本，遇险人员有获得无偿搜寻救助的权利"⟩
theorem rule_2042e8c3318b_4 (e : Evidence) (f : String → Fact) :
    ((review check_2042e8c3318b_4 e).1 = .recorded ↔
      check_2042e8c3318b_4.verbs ≠ [] ∧ e.scope check_2042e8c3318b_4.context = .yes ∧
      e.sameSubject check_2042e8c3318b_4.subject = .yes ∧
      ∀ v ∈ check_2042e8c3318b_4.verbs, e.measure v check_2042e8c3318b_4.subject = .yes) ∧
    review check_2042e8c3318b_4 {e with outcome := f} = ((review check_2042e8c3318b_4 e).1, f check_2042e8c3318b_4.subject) :=
  ⟨recorded_iff check_2042e8c3318b_4 e, outcome_independent check_2042e8c3318b_4 e f⟩
example : tests check_2042e8c3318b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十条（节选）　对生物多样性丰富、科普宣传教育价值明显、生态景观优美以及城市规划区内有特殊保护价值的湿地，鼓励建立以保护湿地生态系统为主，兼顾开展公众宣传教育和生态旅游为目的的湿地公园。
制度和政策行动的记录与成效分核
-/
def check_36065208b626_20 : Rule :=
  ⟨"对生物多样性丰富、科普宣传教育价值明显、生态景观优美以及城市规划区内有特殊保护价值的湿地，", ["鼓励"], "建立以保护湿地生态系统为主，兼顾开展公众宣传教育和生态旅游为目的的湿地公园"⟩
theorem rule_36065208b626_20 (e : Evidence) (f : String → Fact) :
    ((review check_36065208b626_20 e).1 = .recorded ↔
      check_36065208b626_20.verbs ≠ [] ∧ e.scope check_36065208b626_20.context = .yes ∧
      e.sameSubject check_36065208b626_20.subject = .yes ∧
      ∀ v ∈ check_36065208b626_20.verbs, e.measure v check_36065208b626_20.subject = .yes) ∧
    review check_36065208b626_20 {e with outcome := f} = ((review check_36065208b626_20 e).1, f check_36065208b626_20.subject) :=
  ⟨recorded_iff check_36065208b626_20 e, outcome_independent check_36065208b626_20 e f⟩
example : tests check_36065208b626_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三条（节选）　漓江流域生态环境保护坚持生态优先、科学规划、严格管理、合理利用、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_7f50d9566151_3 : Rule :=
  ⟨"漓江流域生态环境保护", ["坚持"], "生态优先、科学规划、严格管理、合理利用、公众参与的原则"⟩
theorem rule_7f50d9566151_3 (e : Evidence) (f : String → Fact) :
    ((review check_7f50d9566151_3 e).1 = .recorded ↔
      check_7f50d9566151_3.verbs ≠ [] ∧ e.scope check_7f50d9566151_3.context = .yes ∧
      e.sameSubject check_7f50d9566151_3.subject = .yes ∧
      ∀ v ∈ check_7f50d9566151_3.verbs, e.measure v check_7f50d9566151_3.subject = .yes) ∧
    review check_7f50d9566151_3 {e with outcome := f} = ((review check_7f50d9566151_3 e).1, f check_7f50d9566151_3.subject) :=
  ⟨recorded_iff check_7f50d9566151_3 e, outcome_independent check_7f50d9566151_3 e f⟩
example : tests check_7f50d9566151_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三条（节选）　爱国卫生运动坚持以人民健康为中心，政府主导、跨部门协作、全社会动员，预防为主、群防群控的原则。
制度和政策行动的记录与成效分核
-/
def check_ffdad61ffdf1_3 : Rule :=
  ⟨"爱国卫生运动", ["坚持"], "以人民健康为中心，政府主导、跨部门协作、全社会动员，预防为主、群防群控的原则"⟩
theorem rule_ffdad61ffdf1_3 (e : Evidence) (f : String → Fact) :
    ((review check_ffdad61ffdf1_3 e).1 = .recorded ↔
      check_ffdad61ffdf1_3.verbs ≠ [] ∧ e.scope check_ffdad61ffdf1_3.context = .yes ∧
      e.sameSubject check_ffdad61ffdf1_3.subject = .yes ∧
      ∀ v ∈ check_ffdad61ffdf1_3.verbs, e.measure v check_ffdad61ffdf1_3.subject = .yes) ∧
    review check_ffdad61ffdf1_3 {e with outcome := f} = ((review check_ffdad61ffdf1_3 e).1, f check_ffdad61ffdf1_3.subject) :=
  ⟨recorded_iff check_ffdad61ffdf1_3 e, outcome_independent check_ffdad61ffdf1_3 e f⟩
example : tests check_ffdad61ffdf1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十九条（节选）　县级以上人民政府及其有关部门针对影响健康的主要问题，组织开展健康危险因素研究，制定综合防治措施，加强大气、水、土壤等环境健康影响调查、监测和风险评估，建立科学、严格的食品、饮用水安全监督管理制度，提高安全水平。
制度和政策行动的记录与成效分核
-/
def check_ffdad61ffdf1_19 : Rule :=
  ⟨"县级以上人民政府及其有关部门针对影响健康的主要问题，", ["组织开展"], "健康危险因素研究，制定综合防治措施，加强大气、水、土壤等环境健康影响调查、监测和风险评估，建立科学、严格的食品、饮用水安全监督管理制度，提高安全水平"⟩
theorem rule_ffdad61ffdf1_19 (e : Evidence) (f : String → Fact) :
    ((review check_ffdad61ffdf1_19 e).1 = .recorded ↔
      check_ffdad61ffdf1_19.verbs ≠ [] ∧ e.scope check_ffdad61ffdf1_19.context = .yes ∧
      e.sameSubject check_ffdad61ffdf1_19.subject = .yes ∧
      ∀ v ∈ check_ffdad61ffdf1_19.verbs, e.measure v check_ffdad61ffdf1_19.subject = .yes) ∧
    review check_ffdad61ffdf1_19 {e with outcome := f} = ((review check_ffdad61ffdf1_19 e).1, f check_ffdad61ffdf1_19.subject) :=
  ⟨recorded_iff check_ffdad61ffdf1_19 e, outcome_independent check_ffdad61ffdf1_19 e f⟩
example : tests check_ffdad61ffdf1_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十二条（节选）　公民是自己健康的第一责任人，树立和践行健康管理理念，主动学习健康知识和技能，提高健康素养，加强健康管理。
制度和政策行动的记录与成效分核
-/
def check_ffdad61ffdf1_32 : Rule :=
  ⟨"公民是自己健康的第一责任人，树立和践行健康管理理念，主动学习健康知识和技能，提高健康素养，", ["加强"], "健康管理"⟩
theorem rule_ffdad61ffdf1_32 (e : Evidence) (f : String → Fact) :
    ((review check_ffdad61ffdf1_32 e).1 = .recorded ↔
      check_ffdad61ffdf1_32.verbs ≠ [] ∧ e.scope check_ffdad61ffdf1_32.context = .yes ∧
      e.sameSubject check_ffdad61ffdf1_32.subject = .yes ∧
      ∀ v ∈ check_ffdad61ffdf1_32.verbs, e.measure v check_ffdad61ffdf1_32.subject = .yes) ∧
    review check_ffdad61ffdf1_32 {e with outcome := f} = ((review check_ffdad61ffdf1_32 e).1, f check_ffdad61ffdf1_32.subject) :=
  ⟨recorded_iff check_ffdad61ffdf1_32 e, outcome_independent check_ffdad61ffdf1_32 e f⟩
example : tests check_ffdad61ffdf1_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四条（节选）　物业管理实行以街道、乡镇党组织为领导，业主自治、专业服务、政府有关主管部门监督管理和指导相结合的治理机制，发挥街道办事处、乡镇人民政府以及居（村）民委员会对物业管理的指导和监督作用，推动物业管理工作创新。
制度和政策行动的记录与成效分核
-/
def check_d2c63f5fc350_4 : Rule :=
  ⟨"物业管理", ["实行"], "以街道、乡镇党组织为领导，业主自治、专业服务、政府有关主管部门监督管理和指导相结合的治理机制，发挥街道办事处、乡镇人民政府以及居（村）民委员会对物业管理的指导和监督作用，推动物业管理工作创新"⟩
theorem rule_d2c63f5fc350_4 (e : Evidence) (f : String → Fact) :
    ((review check_d2c63f5fc350_4 e).1 = .recorded ↔
      check_d2c63f5fc350_4.verbs ≠ [] ∧ e.scope check_d2c63f5fc350_4.context = .yes ∧
      e.sameSubject check_d2c63f5fc350_4.subject = .yes ∧
      ∀ v ∈ check_d2c63f5fc350_4.verbs, e.measure v check_d2c63f5fc350_4.subject = .yes) ∧
    review check_d2c63f5fc350_4 {e with outcome := f} = ((review check_d2c63f5fc350_4 e).1, f check_d2c63f5fc350_4.subject) :=
  ⟨recorded_iff check_d2c63f5fc350_4 e, outcome_independent check_d2c63f5fc350_4 e f⟩
example : tests check_d2c63f5fc350_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十五条（节选）　社会治安综合治理实行目标管理责任制。
制度和政策行动的记录与成效分核
-/
def check_64d571494e35_35 : Rule :=
  ⟨"社会治安综合治理", ["实行"], "目标管理责任制"⟩
theorem rule_64d571494e35_35 (e : Evidence) (f : String → Fact) :
    ((review check_64d571494e35_35 e).1 = .recorded ↔
      check_64d571494e35_35.verbs ≠ [] ∧ e.scope check_64d571494e35_35.context = .yes ∧
      e.sameSubject check_64d571494e35_35.subject = .yes ∧
      ∀ v ∈ check_64d571494e35_35.verbs, e.measure v check_64d571494e35_35.subject = .yes) ∧
    review check_64d571494e35_35 {e with outcome := f} = ((review check_64d571494e35_35 e).1, f check_64d571494e35_35.subject) :=
  ⟨recorded_iff check_64d571494e35_35 e, outcome_independent check_64d571494e35_35 e f⟩
example : tests check_64d571494e35_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三条（节选）　禁毒工作坚持中国共产党的领导。
制度和政策行动的记录与成效分核
-/
def check_fc4f32a08667_3 : Rule :=
  ⟨"禁毒工作", ["坚持"], "中国共产党的领导"⟩
theorem rule_fc4f32a08667_3 (e : Evidence) (f : String → Fact) :
    ((review check_fc4f32a08667_3 e).1 = .recorded ↔
      check_fc4f32a08667_3.verbs ≠ [] ∧ e.scope check_fc4f32a08667_3.context = .yes ∧
      e.sameSubject check_fc4f32a08667_3.subject = .yes ∧
      ∀ v ∈ check_fc4f32a08667_3.verbs, e.measure v check_fc4f32a08667_3.subject = .yes) ∧
    review check_fc4f32a08667_3 {e with outcome := f} = ((review check_fc4f32a08667_3 e).1, f check_fc4f32a08667_3.subject) :=
  ⟨recorded_iff check_fc4f32a08667_3 e, outcome_independent check_fc4f32a08667_3 e f⟩
example : tests check_fc4f32a08667_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第九条（节选）　对相关责任人员实行责任追究。
制度和政策行动的记录与成效分核
-/
def check_fc4f32a08667_9 : Rule :=
  ⟨"对相关责任人员", ["实行"], "责任追究"⟩
theorem rule_fc4f32a08667_9 (e : Evidence) (f : String → Fact) :
    ((review check_fc4f32a08667_9 e).1 = .recorded ↔
      check_fc4f32a08667_9.verbs ≠ [] ∧ e.scope check_fc4f32a08667_9.context = .yes ∧
      e.sameSubject check_fc4f32a08667_9.subject = .yes ∧
      ∀ v ∈ check_fc4f32a08667_9.verbs, e.measure v check_fc4f32a08667_9.subject = .yes) ∧
    review check_fc4f32a08667_9 {e with outcome := f} = ((review check_fc4f32a08667_9 e).1, f check_fc4f32a08667_9.subject) :=
  ⟨recorded_iff check_fc4f32a08667_9 e, outcome_independent check_fc4f32a08667_9 e f⟩
example : tests check_fc4f32a08667_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十三条（节选）　鼓励依法设立禁毒协会，按照章程开展禁毒相关工作。
制度和政策行动的记录与成效分核
-/
def check_fc4f32a08667_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依法设立禁毒协会，按照章程开展禁毒相关工作"⟩
theorem rule_fc4f32a08667_13 (e : Evidence) (f : String → Fact) :
    ((review check_fc4f32a08667_13 e).1 = .recorded ↔
      check_fc4f32a08667_13.verbs ≠ [] ∧ e.scope check_fc4f32a08667_13.context = .yes ∧
      e.sameSubject check_fc4f32a08667_13.subject = .yes ∧
      ∀ v ∈ check_fc4f32a08667_13.verbs, e.measure v check_fc4f32a08667_13.subject = .yes) ∧
    review check_fc4f32a08667_13 {e with outcome := f} = ((review check_fc4f32a08667_13 e).1, f check_fc4f32a08667_13.subject) :=
  ⟨recorded_iff check_fc4f32a08667_13 e, outcome_independent check_fc4f32a08667_13 e f⟩
example : tests check_fc4f32a08667_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十五条（节选）　鼓励吸毒成瘾人员自行戒除毒瘾。
制度和政策行动的记录与成效分核
-/
def check_fc4f32a08667_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "吸毒成瘾人员自行戒除毒瘾"⟩
theorem rule_fc4f32a08667_45 (e : Evidence) (f : String → Fact) :
    ((review check_fc4f32a08667_45 e).1 = .recorded ↔
      check_fc4f32a08667_45.verbs ≠ [] ∧ e.scope check_fc4f32a08667_45.context = .yes ∧
      e.sameSubject check_fc4f32a08667_45.subject = .yes ∧
      ∀ v ∈ check_fc4f32a08667_45.verbs, e.measure v check_fc4f32a08667_45.subject = .yes) ∧
    review check_fc4f32a08667_45 {e with outcome := f} = ((review check_fc4f32a08667_45 e).1, f check_fc4f32a08667_45.subject) :=
  ⟨recorded_iff check_fc4f32a08667_45 e, outcome_independent check_fc4f32a08667_45 e f⟩
example : tests check_fc4f32a08667_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十五条（节选）　上级科协对下级科协实行业务指导。
制度和政策行动的记录与成效分核
-/
def check_bcadcf823a91_15 : Rule :=
  ⟨"上级科协对下级科协", ["实行"], "业务指导"⟩
theorem rule_bcadcf823a91_15 (e : Evidence) (f : String → Fact) :
    ((review check_bcadcf823a91_15 e).1 = .recorded ↔
      check_bcadcf823a91_15.verbs ≠ [] ∧ e.scope check_bcadcf823a91_15.context = .yes ∧
      e.sameSubject check_bcadcf823a91_15.subject = .yes ∧
      ∀ v ∈ check_bcadcf823a91_15.verbs, e.measure v check_bcadcf823a91_15.subject = .yes) ∧
    review check_bcadcf823a91_15 {e with outcome := f} = ((review check_bcadcf823a91_15 e).1, f check_bcadcf823a91_15.subject) :=
  ⟨recorded_iff check_bcadcf823a91_15 e, outcome_independent check_bcadcf823a91_15 e f⟩
example : tests check_bcadcf823a91_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三条（节选）　科技创新工作坚持中国共产党的全面领导，发挥政府的促进和保障作用；
制度和政策行动的记录与成效分核
-/
def check_54b7a84fb807_3 : Rule :=
  ⟨"科技创新工作", ["坚持"], "中国共产党的全面领导，发挥政府的促进和保障作用"⟩
theorem rule_54b7a84fb807_3 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_3 e).1 = .recorded ↔
      check_54b7a84fb807_3.verbs ≠ [] ∧ e.scope check_54b7a84fb807_3.context = .yes ∧
      e.sameSubject check_54b7a84fb807_3.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_3.verbs, e.measure v check_54b7a84fb807_3.subject = .yes) ∧
    review check_54b7a84fb807_3 {e with outcome := f} = ((review check_54b7a84fb807_3 e).1, f check_54b7a84fb807_3.subject) :=
  ⟨recorded_iff check_54b7a84fb807_3 e, outcome_independent check_54b7a84fb807_3 e f⟩
example : tests check_54b7a84fb807_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第二条（节选）　粮食安全工作坚持中国共产党的领导，贯彻总体国家安全观和国家粮食安全战略，全面落实耕地保护和粮食安全责任制，实行粮食安全党政同责，坚持藏粮于地、藏粮于技，树立大食物观，构建多元化食物供给体系，确保粮食安全。
制度和政策行动的记录与成效分核
-/
def check_81ffe1dcd294_2 : Rule :=
  ⟨"粮食安全工作", ["坚持"], "中国共产党的领导，贯彻总体国家安全观和国家粮食安全战略，全面落实耕地保护和粮食安全责任制，实行粮食安全党政同责，坚持藏粮于地、藏粮于技，树立大食物观，构建多元化食物供给体系，确保粮食安全"⟩
theorem rule_81ffe1dcd294_2 (e : Evidence) (f : String → Fact) :
    ((review check_81ffe1dcd294_2 e).1 = .recorded ↔
      check_81ffe1dcd294_2.verbs ≠ [] ∧ e.scope check_81ffe1dcd294_2.context = .yes ∧
      e.sameSubject check_81ffe1dcd294_2.subject = .yes ∧
      ∀ v ∈ check_81ffe1dcd294_2.verbs, e.measure v check_81ffe1dcd294_2.subject = .yes) ∧
    review check_81ffe1dcd294_2 {e with outcome := f} = ((review check_81ffe1dcd294_2 e).1, f check_81ffe1dcd294_2.subject) :=
  ⟨recorded_iff check_81ffe1dcd294_2 e, outcome_independent check_81ffe1dcd294_2 e f⟩
example : tests check_81ffe1dcd294_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十四条（节选）　货运实行谁受理谁承运的原则。
制度和政策行动的记录与成效分核
-/
def check_80f6237fcd7d_14 : Rule :=
  ⟨"货运", ["实行"], "谁受理谁承运的原则"⟩
theorem rule_80f6237fcd7d_14 (e : Evidence) (f : String → Fact) :
    ((review check_80f6237fcd7d_14 e).1 = .recorded ↔
      check_80f6237fcd7d_14.verbs ≠ [] ∧ e.scope check_80f6237fcd7d_14.context = .yes ∧
      e.sameSubject check_80f6237fcd7d_14.subject = .yes ∧
      ∀ v ∈ check_80f6237fcd7d_14.verbs, e.measure v check_80f6237fcd7d_14.subject = .yes) ∧
    review check_80f6237fcd7d_14 {e with outcome := f} = ((review check_80f6237fcd7d_14 e).1, f check_80f6237fcd7d_14.subject) :=
  ⟨recorded_iff check_80f6237fcd7d_14 e, outcome_independent check_80f6237fcd7d_14 e f⟩
example : tests check_80f6237fcd7d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第三条（节选）　对野生动物实行保护优先、规范利用、严格监管的原则，秉持生态文明理念，推动绿色发展。
制度和政策行动的记录与成效分核
-/
def check_f0b12360e673_3 : Rule :=
  ⟨"对野生动物", ["实行"], "保护优先、规范利用、严格监管的原则，秉持生态文明理念，推动绿色发展"⟩
theorem rule_f0b12360e673_3 (e : Evidence) (f : String → Fact) :
    ((review check_f0b12360e673_3 e).1 = .recorded ↔
      check_f0b12360e673_3.verbs ≠ [] ∧ e.scope check_f0b12360e673_3.context = .yes ∧
      e.sameSubject check_f0b12360e673_3.subject = .yes ∧
      ∀ v ∈ check_f0b12360e673_3.verbs, e.measure v check_f0b12360e673_3.subject = .yes) ∧
    review check_f0b12360e673_3 {e with outcome := f} = ((review check_f0b12360e673_3 e).1, f check_f0b12360e673_3.subject) :=
  ⟨recorded_iff check_f0b12360e673_3 e, outcome_independent check_f0b12360e673_3 e f⟩
example : tests check_f0b12360e673_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第七条（节选）　对野生动物实行分类分级保护。
制度和政策行动的记录与成效分核
-/
def check_f0b12360e673_7 : Rule :=
  ⟨"对野生动物", ["实行"], "分类分级保护"⟩
theorem rule_f0b12360e673_7 (e : Evidence) (f : String → Fact) :
    ((review check_f0b12360e673_7 e).1 = .recorded ↔
      check_f0b12360e673_7.verbs ≠ [] ∧ e.scope check_f0b12360e673_7.context = .yes ∧
      e.sameSubject check_f0b12360e673_7.subject = .yes ∧
      ∀ v ∈ check_f0b12360e673_7.verbs, e.measure v check_f0b12360e673_7.subject = .yes) ∧
    review check_f0b12360e673_7 {e with outcome := f} = ((review check_f0b12360e673_7 e).1, f check_f0b12360e673_7.subject) :=
  ⟨recorded_iff check_f0b12360e673_7 e, outcome_independent check_f0b12360e673_7 e f⟩
example : tests check_f0b12360e673_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十四条（节选）　铁路沿线根据管理需要合理划分路段，实行双段长责任制。
制度和政策行动的记录与成效分核
-/
def check_2defe9659d0d_14 : Rule :=
  ⟨"铁路沿线根据管理需要合理划分路段，", ["实行"], "双段长责任制"⟩
theorem rule_2defe9659d0d_14 (e : Evidence) (f : String → Fact) :
    ((review check_2defe9659d0d_14 e).1 = .recorded ↔
      check_2defe9659d0d_14.verbs ≠ [] ∧ e.scope check_2defe9659d0d_14.context = .yes ∧
      e.sameSubject check_2defe9659d0d_14.subject = .yes ∧
      ∀ v ∈ check_2defe9659d0d_14.verbs, e.measure v check_2defe9659d0d_14.subject = .yes) ∧
    review check_2defe9659d0d_14 {e with outcome := f} = ((review check_2defe9659d0d_14 e).1, f check_2defe9659d0d_14.subject) :=
  ⟨recorded_iff check_2defe9659d0d_14 e, outcome_independent check_2defe9659d0d_14 e f⟩
example : tests check_2defe9659d0d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十五条（节选）　鼓励种植、养殖非物质文化遗产代表性项目所需的天然原材料，或者开发、推广、应用相关天然原材料的替代品。
制度和政策行动的记录与成效分核
-/
def check_f7666d3403b1_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "种植、养殖非物质文化遗产代表性项目所需的天然原材料，或者开发、推广、应用相关天然原材料的替代品"⟩
theorem rule_f7666d3403b1_35 (e : Evidence) (f : String → Fact) :
    ((review check_f7666d3403b1_35 e).1 = .recorded ↔
      check_f7666d3403b1_35.verbs ≠ [] ∧ e.scope check_f7666d3403b1_35.context = .yes ∧
      e.sameSubject check_f7666d3403b1_35.subject = .yes ∧
      ∀ v ∈ check_f7666d3403b1_35.verbs, e.measure v check_f7666d3403b1_35.subject = .yes) ∧
    review check_f7666d3403b1_35 {e with outcome := f} = ((review check_f7666d3403b1_35 e).1, f check_f7666d3403b1_35.subject) :=
  ⟨recorded_iff check_f7666d3403b1_35 e, outcome_independent check_f7666d3403b1_35 e f⟩
example : tests check_f7666d3403b1_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十条（节选）　按照体现岗位特点和劳动价值的原则，健全完善适用于专门学校教师职称评审、岗位聘用、奖励激励的相关机制。
制度和政策行动的记录与成效分核
-/
def check_7fb4ee274020_30 : Rule :=
  ⟨"按照体现岗位特点和劳动价值的原则，", ["健全"], "完善适用于专门学校教师职称评审、岗位聘用、奖励激励的相关机制"⟩
theorem rule_7fb4ee274020_30 (e : Evidence) (f : String → Fact) :
    ((review check_7fb4ee274020_30 e).1 = .recorded ↔
      check_7fb4ee274020_30.verbs ≠ [] ∧ e.scope check_7fb4ee274020_30.context = .yes ∧
      e.sameSubject check_7fb4ee274020_30.subject = .yes ∧
      ∀ v ∈ check_7fb4ee274020_30.verbs, e.measure v check_7fb4ee274020_30.subject = .yes) ∧
    review check_7fb4ee274020_30 {e with outcome := f} = ((review check_7fb4ee274020_30 e).1, f check_7fb4ee274020_30.subject) :=
  ⟨recorded_iff check_7fb4ee274020_30 e, outcome_independent check_7fb4ee274020_30 e f⟩
example : tests check_7fb4ee274020_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第四条（节选）　农业合作试验区按照优势互补、互利共赢、全面合作、共同发展的原则，实行统一领导、统一规划、分级管理。
制度和政策行动的记录与成效分核
-/
def check_f121466f2ac8_4 : Rule :=
  ⟨"农业合作试验区按照优势互补、互利共赢、全面合作、共同发展的原则，", ["实行"], "统一领导、统一规划、分级管理"⟩
theorem rule_f121466f2ac8_4 (e : Evidence) (f : String → Fact) :
    ((review check_f121466f2ac8_4 e).1 = .recorded ↔
      check_f121466f2ac8_4.verbs ≠ [] ∧ e.scope check_f121466f2ac8_4.context = .yes ∧
      e.sameSubject check_f121466f2ac8_4.subject = .yes ∧
      ∀ v ∈ check_f121466f2ac8_4.verbs, e.measure v check_f121466f2ac8_4.subject = .yes) ∧
    review check_f121466f2ac8_4 {e with outcome := f} = ((review check_f121466f2ac8_4 e).1, f check_f121466f2ac8_4.subject) :=
  ⟨recorded_iff check_f121466f2ac8_4 e, outcome_independent check_f121466f2ac8_4 e f⟩
example : tests check_f121466f2ac8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
