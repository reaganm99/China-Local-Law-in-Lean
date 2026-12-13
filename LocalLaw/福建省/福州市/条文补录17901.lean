import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第七条（节选）　在保税区内设立海关和管委会认为必要的其它行政管理机构。
制度和政策行动的记录与成效分核
-/
def check_de36b2fe3259_7 : Rule :=
  ⟨"在保税区内", ["设立"], "海关和管委会认为必要的其它行政管理机构"⟩
theorem rule_de36b2fe3259_7 (e : Evidence) (f : String → Fact) :
    ((review check_de36b2fe3259_7 e).1 = .recorded ↔
      check_de36b2fe3259_7.verbs ≠ [] ∧ e.scope check_de36b2fe3259_7.context = .yes ∧
      e.sameSubject check_de36b2fe3259_7.subject = .yes ∧
      ∀ v ∈ check_de36b2fe3259_7.verbs, e.measure v check_de36b2fe3259_7.subject = .yes) ∧
    review check_de36b2fe3259_7 {e with outcome := f} = ((review check_de36b2fe3259_7 e).1, f check_de36b2fe3259_7.subject) :=
  ⟨recorded_iff check_de36b2fe3259_7 e, outcome_independent check_de36b2fe3259_7 e f⟩
example : tests check_de36b2fe3259_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十六条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_89354d4785b3_26 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_89354d4785b3_26 (e : Evidence) (f : String → Fact) :
    ((review check_89354d4785b3_26 e).1 = .recorded ↔
      check_89354d4785b3_26.verbs ≠ [] ∧ e.scope check_89354d4785b3_26.context = .yes ∧
      e.sameSubject check_89354d4785b3_26.subject = .yes ∧
      ∀ v ∈ check_89354d4785b3_26.verbs, e.measure v check_89354d4785b3_26.subject = .yes) ∧
    review check_89354d4785b3_26 {e with outcome := f} = ((review check_89354d4785b3_26 e).1, f check_89354d4785b3_26.subject) :=
  ⟨recorded_iff check_89354d4785b3_26 e, outcome_independent check_89354d4785b3_26 e f⟩
example : tests check_89354d4785b3_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十八条（节选）　在保护优先的前提下，鼓励活化利用历史文化名城各类资源和要素，设立文博馆所，发展景观旅游、文化创意等产业。
制度和政策行动的记录与成效分核
-/
def check_25f57fdafde8_38 : Rule :=
  ⟨"在保护优先的前提下，", ["鼓励"], "活化利用历史文化名城各类资源和要素，设立文博馆所，发展景观旅游、文化创意等产业"⟩
theorem rule_25f57fdafde8_38 (e : Evidence) (f : String → Fact) :
    ((review check_25f57fdafde8_38 e).1 = .recorded ↔
      check_25f57fdafde8_38.verbs ≠ [] ∧ e.scope check_25f57fdafde8_38.context = .yes ∧
      e.sameSubject check_25f57fdafde8_38.subject = .yes ∧
      ∀ v ∈ check_25f57fdafde8_38.verbs, e.measure v check_25f57fdafde8_38.subject = .yes) ∧
    review check_25f57fdafde8_38 {e with outcome := f} = ((review check_25f57fdafde8_38 e).1, f check_25f57fdafde8_38.subject) :=
  ⟨recorded_iff check_25f57fdafde8_38 e, outcome_independent check_25f57fdafde8_38 e f⟩
example : tests check_25f57fdafde8_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三条（节选）　防治大气污染，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_d6b2df6b6a33_3 : Rule :=
  ⟨"防治大气污染，", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_d6b2df6b6a33_3 (e : Evidence) (f : String → Fact) :
    ((review check_d6b2df6b6a33_3 e).1 = .recorded ↔
      check_d6b2df6b6a33_3.verbs ≠ [] ∧ e.scope check_d6b2df6b6a33_3.context = .yes ∧
      e.sameSubject check_d6b2df6b6a33_3.subject = .yes ∧
      ∀ v ∈ check_d6b2df6b6a33_3.verbs, e.measure v check_d6b2df6b6a33_3.subject = .yes) ∧
    review check_d6b2df6b6a33_3 {e with outcome := f} = ((review check_d6b2df6b6a33_3 e).1, f check_d6b2df6b6a33_3.subject) :=
  ⟨recorded_iff check_d6b2df6b6a33_3 e, outcome_independent check_d6b2df6b6a33_3 e f⟩
example : tests check_d6b2df6b6a33_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十九条（节选）　各种垃圾收集清运实行统一管理、分类处理。
制度和政策行动的记录与成效分核
-/
def check_37220ab34002_19 : Rule :=
  ⟨"各种垃圾收集清运", ["实行"], "统一管理、分类处理"⟩
theorem rule_37220ab34002_19 (e : Evidence) (f : String → Fact) :
    ((review check_37220ab34002_19 e).1 = .recorded ↔
      check_37220ab34002_19.verbs ≠ [] ∧ e.scope check_37220ab34002_19.context = .yes ∧
      e.sameSubject check_37220ab34002_19.subject = .yes ∧
      ∀ v ∈ check_37220ab34002_19.verbs, e.measure v check_37220ab34002_19.subject = .yes) ∧
    review check_37220ab34002_19 {e with outcome := f} = ((review check_37220ab34002_19 e).1, f check_37220ab34002_19.subject) :=
  ⟨recorded_iff check_37220ab34002_19 e, outcome_independent check_37220ab34002_19 e f⟩
example : tests check_37220ab34002_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十六条（节选）　本市摩崖石刻实行分级保护。
制度和政策行动的记录与成效分核
-/
def check_f727615c6232_16 : Rule :=
  ⟨"本市摩崖石刻", ["实行"], "分级保护"⟩
theorem rule_f727615c6232_16 (e : Evidence) (f : String → Fact) :
    ((review check_f727615c6232_16 e).1 = .recorded ↔
      check_f727615c6232_16.verbs ≠ [] ∧ e.scope check_f727615c6232_16.context = .yes ∧
      e.sameSubject check_f727615c6232_16.subject = .yes ∧
      ∀ v ∈ check_f727615c6232_16.verbs, e.measure v check_f727615c6232_16.subject = .yes) ∧
    review check_f727615c6232_16 {e with outcome := f} = ((review check_f727615c6232_16 e).1, f check_f727615c6232_16.subject) :=
  ⟨recorded_iff check_f727615c6232_16 e, outcome_independent check_f727615c6232_16 e f⟩
example : tests check_f727615c6232_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第七条（节选）　在实行火葬地区正常死亡的死者遗体，凭医院或居民(村民)委员会出具的死亡证明，办理火化事宜。
制度和政策行动的记录与成效分核
-/
def check_76ae26ece708_7 : Rule :=
  ⟨"在", ["实行"], "火葬地区正常死亡的死者遗体，凭医院或居民(村民)委员会出具的死亡证明，办理火化事宜"⟩
theorem rule_76ae26ece708_7 (e : Evidence) (f : String → Fact) :
    ((review check_76ae26ece708_7 e).1 = .recorded ↔
      check_76ae26ece708_7.verbs ≠ [] ∧ e.scope check_76ae26ece708_7.context = .yes ∧
      e.sameSubject check_76ae26ece708_7.subject = .yes ∧
      ∀ v ∈ check_76ae26ece708_7.verbs, e.measure v check_76ae26ece708_7.subject = .yes) ∧
    review check_76ae26ece708_7 {e with outcome := f} = ((review check_76ae26ece708_7 e).1, f check_76ae26ece708_7.subject) :=
  ⟨recorded_iff check_76ae26ece708_7 e, outcome_independent check_76ae26ece708_7 e f⟩
example : tests check_76ae26ece708_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十五条（节选）　燃气器具的生产、销售，实行国家生产许可证制度。
制度和政策行动的记录与成效分核
-/
def check_101afdfa5aa6_15 : Rule :=
  ⟨"燃气器具的生产、销售，", ["实行"], "国家生产许可证制度"⟩
theorem rule_101afdfa5aa6_15 (e : Evidence) (f : String → Fact) :
    ((review check_101afdfa5aa6_15 e).1 = .recorded ↔
      check_101afdfa5aa6_15.verbs ≠ [] ∧ e.scope check_101afdfa5aa6_15.context = .yes ∧
      e.sameSubject check_101afdfa5aa6_15.subject = .yes ∧
      ∀ v ∈ check_101afdfa5aa6_15.verbs, e.measure v check_101afdfa5aa6_15.subject = .yes) ∧
    review check_101afdfa5aa6_15 {e with outcome := f} = ((review check_101afdfa5aa6_15 e).1, f check_101afdfa5aa6_15.subject) :=
  ⟨recorded_iff check_101afdfa5aa6_15 e, outcome_independent check_101afdfa5aa6_15 e f⟩
example : tests check_101afdfa5aa6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第三条（节选）　实施科教兴市、人才强市和可持续发展战略，实行自主创新、重点跨越、支撑发展、引领未来的科学技术工作指导方针，构建区域科技创新体系，建设创新型省会城市。
制度和政策行动的记录与成效分核
-/
def check_22c06a0b0122_3 : Rule :=
  ⟨"实施科教兴市、人才强市和可持续发展战略，", ["实行"], "自主创新、重点跨越、支撑发展、引领未来的科学技术工作指导方针，构建区域科技创新体系，建设创新型省会城市"⟩
theorem rule_22c06a0b0122_3 (e : Evidence) (f : String → Fact) :
    ((review check_22c06a0b0122_3 e).1 = .recorded ↔
      check_22c06a0b0122_3.verbs ≠ [] ∧ e.scope check_22c06a0b0122_3.context = .yes ∧
      e.sameSubject check_22c06a0b0122_3.subject = .yes ∧
      ∀ v ∈ check_22c06a0b0122_3.verbs, e.measure v check_22c06a0b0122_3.subject = .yes) ∧
    review check_22c06a0b0122_3 {e with outcome := f} = ((review check_22c06a0b0122_3 e).1, f check_22c06a0b0122_3.subject) :=
  ⟨recorded_iff check_22c06a0b0122_3 e, outcome_independent check_22c06a0b0122_3 e f⟩
example : tests check_22c06a0b0122_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三条（节选）　福州市经济技术开发区管理委员会(简称开发区管委会)，代表福州市人民政府对开发区实行统一领导和管理。
制度和政策行动的记录与成效分核
-/
def check_de5e858c9b1f_3 : Rule :=
  ⟨"福州市经济技术开发区管理委员会(简称开发区管委会)，代表福州市人民政府对开发区", ["实行"], "统一领导和管理"⟩
theorem rule_de5e858c9b1f_3 (e : Evidence) (f : String → Fact) :
    ((review check_de5e858c9b1f_3 e).1 = .recorded ↔
      check_de5e858c9b1f_3.verbs ≠ [] ∧ e.scope check_de5e858c9b1f_3.context = .yes ∧
      e.sameSubject check_de5e858c9b1f_3.subject = .yes ∧
      ∀ v ∈ check_de5e858c9b1f_3.verbs, e.measure v check_de5e858c9b1f_3.subject = .yes) ∧
    review check_de5e858c9b1f_3 {e with outcome := f} = ((review check_de5e858c9b1f_3 e).1, f check_de5e858c9b1f_3.subject) :=
  ⟨recorded_iff check_de5e858c9b1f_3 e, outcome_independent check_de5e858c9b1f_3 e f⟩
example : tests check_de5e858c9b1f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
