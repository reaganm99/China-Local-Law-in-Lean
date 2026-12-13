import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二十一条（节选）　坚持联系代表制度，反映代表对国家机关的意见和要求。
制度和政策行动的记录与成效分核
-/
def check_0aaffe2a5415_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "联系代表制度，反映代表对国家机关的意见和要求"⟩
theorem rule_0aaffe2a5415_21 (e : Evidence) (f : String → Fact) :
    ((review check_0aaffe2a5415_21 e).1 = .recorded ↔
      check_0aaffe2a5415_21.verbs ≠ [] ∧ e.scope check_0aaffe2a5415_21.context = .yes ∧
      e.sameSubject check_0aaffe2a5415_21.subject = .yes ∧
      ∀ v ∈ check_0aaffe2a5415_21.verbs, e.measure v check_0aaffe2a5415_21.subject = .yes) ∧
    review check_0aaffe2a5415_21 {e with outcome := f} = ((review check_0aaffe2a5415_21 e).1, f check_0aaffe2a5415_21.subject) :=
  ⟨recorded_iff check_0aaffe2a5415_21 e, outcome_independent check_0aaffe2a5415_21 e f⟩
example : tests check_0aaffe2a5415_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十七条（节选）　依托省一体化在线政务服务平台，推进跨层级、跨地域、跨系统、跨部门、跨业务数据共享和业务协同，实行政务服务事项“一网通办”，实现网上直办、就近能办、同城通办、异地可办。
制度和政策行动的记录与成效分核
-/
def check_45549668c7df_27 : Rule :=
  ⟨"依托省一体化在线政务服务平台，", ["推进"], "跨层级、跨地域、跨系统、跨部门、跨业务数据共享和业务协同，实行政务服务事项“一网通办”，实现网上直办、就近能办、同城通办、异地可办"⟩
theorem rule_45549668c7df_27 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_27 e).1 = .recorded ↔
      check_45549668c7df_27.verbs ≠ [] ∧ e.scope check_45549668c7df_27.context = .yes ∧
      e.sameSubject check_45549668c7df_27.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_27.verbs, e.measure v check_45549668c7df_27.subject = .yes) ∧
    review check_45549668c7df_27 {e with outcome := f} = ((review check_45549668c7df_27 e).1, f check_45549668c7df_27.subject) :=
  ⟨recorded_iff check_45549668c7df_27 e, outcome_independent check_45549668c7df_27 e f⟩
example : tests check_45549668c7df_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十四条（节选）　在开发区和有条件的地区推行区域评估制度，推行由政府统一组织开展区域环境影响、土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全性、气候可行性、节能评价等评估工作。
制度和政策行动的记录与成效分核
-/
def check_45549668c7df_34 : Rule :=
  ⟨"在开发区和有条件的地区", ["推行"], "区域评估制度，推行由政府统一组织开展区域环境影响、土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全性、气候可行性、节能评价等评估工作"⟩
theorem rule_45549668c7df_34 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_34 e).1 = .recorded ↔
      check_45549668c7df_34.verbs ≠ [] ∧ e.scope check_45549668c7df_34.context = .yes ∧
      e.sameSubject check_45549668c7df_34.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_34.verbs, e.measure v check_45549668c7df_34.subject = .yes) ∧
    review check_45549668c7df_34 {e with outcome := f} = ((review check_45549668c7df_34 e).1, f check_45549668c7df_34.subject) :=
  ⟨recorded_iff check_45549668c7df_34 e, outcome_independent check_45549668c7df_34 e f⟩
example : tests check_45549668c7df_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六条（节选）　工会、共青团、妇联、残联、红十字会以及老年人组织、慈善组织、志愿服务组织等，根据职责或者章程，发挥各自优势，开展养老服务工作。
制度和政策行动的记录与成效分核
-/
def check_1f7058b70cb9_6 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会以及老年人组织、慈善组织、志愿服务组织等，根据职责或者章程，发挥各自优势，", ["开展"], "养老服务工作"⟩
theorem rule_1f7058b70cb9_6 (e : Evidence) (f : String → Fact) :
    ((review check_1f7058b70cb9_6 e).1 = .recorded ↔
      check_1f7058b70cb9_6.verbs ≠ [] ∧ e.scope check_1f7058b70cb9_6.context = .yes ∧
      e.sameSubject check_1f7058b70cb9_6.subject = .yes ∧
      ∀ v ∈ check_1f7058b70cb9_6.verbs, e.measure v check_1f7058b70cb9_6.subject = .yes) ∧
    review check_1f7058b70cb9_6 {e with outcome := f} = ((review check_1f7058b70cb9_6 e).1, f check_1f7058b70cb9_6.subject) :=
  ⟨recorded_iff check_1f7058b70cb9_6 e, outcome_independent check_1f7058b70cb9_6 e f⟩
example : tests check_1f7058b70cb9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第三条（节选）　反餐饮浪费坚持政府主导、行业自律、社会共治、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_30883d445a01_3 : Rule :=
  ⟨"反餐饮浪费", ["坚持"], "政府主导、行业自律、社会共治、公众参与的原则"⟩
theorem rule_30883d445a01_3 (e : Evidence) (f : String → Fact) :
    ((review check_30883d445a01_3 e).1 = .recorded ↔
      check_30883d445a01_3.verbs ≠ [] ∧ e.scope check_30883d445a01_3.context = .yes ∧
      e.sameSubject check_30883d445a01_3.subject = .yes ∧
      ∀ v ∈ check_30883d445a01_3.verbs, e.measure v check_30883d445a01_3.subject = .yes) ∧
    review check_30883d445a01_3 {e with outcome := f} = ((review check_30883d445a01_3 e).1, f check_30883d445a01_3.subject) :=
  ⟨recorded_iff check_30883d445a01_3 e, outcome_independent check_30883d445a01_3 e f⟩
example : tests check_30883d445a01_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十七条（节选）　商品房销售包括商品房预售和商品房现售，鼓励商品房现售。
制度和政策行动的记录与成效分核
-/
def check_264a0976f5e9_17 : Rule :=
  ⟨"商品房销售包括商品房预售和商品房现售，", ["鼓励"], "商品房现售"⟩
theorem rule_264a0976f5e9_17 (e : Evidence) (f : String → Fact) :
    ((review check_264a0976f5e9_17 e).1 = .recorded ↔
      check_264a0976f5e9_17.verbs ≠ [] ∧ e.scope check_264a0976f5e9_17.context = .yes ∧
      e.sameSubject check_264a0976f5e9_17.subject = .yes ∧
      ∀ v ∈ check_264a0976f5e9_17.verbs, e.measure v check_264a0976f5e9_17.subject = .yes) ∧
    review check_264a0976f5e9_17 {e with outcome := f} = ((review check_264a0976f5e9_17 e).1, f check_264a0976f5e9_17.subject) :=
  ⟨recorded_iff check_264a0976f5e9_17 e, outcome_independent check_264a0976f5e9_17 e f⟩
example : tests check_264a0976f5e9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第四条（节选）　我市实行计划用水，厉行节约用水。
制度和政策行动的记录与成效分核
-/
def check_fcab172d4a99_4 : Rule :=
  ⟨"我市", ["实行"], "计划用水，厉行节约用水"⟩
theorem rule_fcab172d4a99_4 (e : Evidence) (f : String → Fact) :
    ((review check_fcab172d4a99_4 e).1 = .recorded ↔
      check_fcab172d4a99_4.verbs ≠ [] ∧ e.scope check_fcab172d4a99_4.context = .yes ∧
      e.sameSubject check_fcab172d4a99_4.subject = .yes ∧
      ∀ v ∈ check_fcab172d4a99_4.verbs, e.measure v check_fcab172d4a99_4.subject = .yes) ∧
    review check_fcab172d4a99_4 {e with outcome := f} = ((review check_fcab172d4a99_4 e).1, f check_fcab172d4a99_4.subject) :=
  ⟨recorded_iff check_fcab172d4a99_4 e, outcome_independent check_fcab172d4a99_4 e f⟩
example : tests check_fcab172d4a99_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第九条（节选）　市容和环境卫生设施建设以政府投资为基础，建立多元化的投资、融资机制，鼓励单位和个人投资，鼓励境外投资，并依法保障投资者的合法权益。
制度和政策行动的记录与成效分核
-/
def check_19bd959a2791_9 : Rule :=
  ⟨"市容和环境卫生设施建设以政府投资为基础，", ["建立"], "多元化的投资、融资机制，鼓励单位和个人投资，鼓励境外投资，并依法保障投资者的合法权益"⟩
theorem rule_19bd959a2791_9 (e : Evidence) (f : String → Fact) :
    ((review check_19bd959a2791_9 e).1 = .recorded ↔
      check_19bd959a2791_9.verbs ≠ [] ∧ e.scope check_19bd959a2791_9.context = .yes ∧
      e.sameSubject check_19bd959a2791_9.subject = .yes ∧
      ∀ v ∈ check_19bd959a2791_9.verbs, e.measure v check_19bd959a2791_9.subject = .yes) ∧
    review check_19bd959a2791_9 {e with outcome := f} = ((review check_19bd959a2791_9 e).1, f check_19bd959a2791_9.subject) :=
  ⟨recorded_iff check_19bd959a2791_9 e, outcome_independent check_19bd959a2791_9 e f⟩
example : tests check_19bd959a2791_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第六条（节选）　市、县（市）、区档案局是档案安全保护工作的行政主管部门，对本行政区域内机关、团体、企业事业单位和其他社会组织的档案安全保护工作实行监督和指导。
制度和政策行动的记录与成效分核
-/
def check_9ee2f44c6a15_6 : Rule :=
  ⟨"市、县（市）、区档案局是档案安全保护工作的行政主管部门，对本行政区域内机关、团体、企业事业单位和其他社会组织的档案安全保护工作", ["实行"], "监督和指导"⟩
theorem rule_9ee2f44c6a15_6 (e : Evidence) (f : String → Fact) :
    ((review check_9ee2f44c6a15_6 e).1 = .recorded ↔
      check_9ee2f44c6a15_6.verbs ≠ [] ∧ e.scope check_9ee2f44c6a15_6.context = .yes ∧
      e.sameSubject check_9ee2f44c6a15_6.subject = .yes ∧
      ∀ v ∈ check_9ee2f44c6a15_6.verbs, e.measure v check_9ee2f44c6a15_6.subject = .yes) ∧
    review check_9ee2f44c6a15_6 {e with outcome := f} = ((review check_9ee2f44c6a15_6 e).1, f check_9ee2f44c6a15_6.subject) :=
  ⟨recorded_iff check_9ee2f44c6a15_6 e, outcome_independent check_9ee2f44c6a15_6 e f⟩
example : tests check_9ee2f44c6a15_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三条（节选）　坚持预防、治疗和康复相结合的原则；
制度和政策行动的记录与成效分核
-/
def check_8107e6000256_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "预防、治疗和康复相结合的原则"⟩
theorem rule_8107e6000256_3 (e : Evidence) (f : String → Fact) :
    ((review check_8107e6000256_3 e).1 = .recorded ↔
      check_8107e6000256_3.verbs ≠ [] ∧ e.scope check_8107e6000256_3.context = .yes ∧
      e.sameSubject check_8107e6000256_3.subject = .yes ∧
      ∀ v ∈ check_8107e6000256_3.verbs, e.measure v check_8107e6000256_3.subject = .yes) ∧
    review check_8107e6000256_3 {e with outcome := f} = ((review check_8107e6000256_3 e).1, f check_8107e6000256_3.subject) :=
  ⟨recorded_iff check_8107e6000256_3 e, outcome_independent check_8107e6000256_3 e f⟩
example : tests check_8107e6000256_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第四条（节选）　精神卫生工作实行市、县（市）区人民政府组织领导，有关部门依法管理，家庭、单位、社区居民委员会、村民委员会各负其责，全社会共同参与的综合管理机制。
制度和政策行动的记录与成效分核
-/
def check_8107e6000256_4 : Rule :=
  ⟨"精神卫生工作", ["实行"], "市、县（市）区人民政府组织领导，有关部门依法管理，家庭、单位、社区居民委员会、村民委员会各负其责，全社会共同参与的综合管理机制"⟩
theorem rule_8107e6000256_4 (e : Evidence) (f : String → Fact) :
    ((review check_8107e6000256_4 e).1 = .recorded ↔
      check_8107e6000256_4.verbs ≠ [] ∧ e.scope check_8107e6000256_4.context = .yes ∧
      e.sameSubject check_8107e6000256_4.subject = .yes ∧
      ∀ v ∈ check_8107e6000256_4.verbs, e.measure v check_8107e6000256_4.subject = .yes) ∧
    review check_8107e6000256_4 {e with outcome := f} = ((review check_8107e6000256_4 e).1, f check_8107e6000256_4.subject) :=
  ⟨recorded_iff check_8107e6000256_4 e, outcome_independent check_8107e6000256_4 e f⟩
example : tests check_8107e6000256_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二条（节选）　统计的基本任务是对本行政区域内的经济和社会发展情况进行统计调查、统计分析，提供统计资料和统计咨询意见，实行统计监督。
制度和政策行动的记录与成效分核
-/
def check_b878de13e74a_2 : Rule :=
  ⟨"统计的基本任务是对本行政区域内的经济和社会发展情况进行统计调查、统计分析，提供统计资料和统计咨询意见，", ["实行"], "统计监督"⟩
theorem rule_b878de13e74a_2 (e : Evidence) (f : String → Fact) :
    ((review check_b878de13e74a_2 e).1 = .recorded ↔
      check_b878de13e74a_2.verbs ≠ [] ∧ e.scope check_b878de13e74a_2.context = .yes ∧
      e.sameSubject check_b878de13e74a_2.subject = .yes ∧
      ∀ v ∈ check_b878de13e74a_2.verbs, e.measure v check_b878de13e74a_2.subject = .yes) ∧
    review check_b878de13e74a_2 {e with outcome := f} = ((review check_b878de13e74a_2 e).1, f check_b878de13e74a_2.subject) :=
  ⟨recorded_iff check_b878de13e74a_2 e, outcome_independent check_b878de13e74a_2 e f⟩
example : tests check_b878de13e74a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第七条（节选）　长春汽车经济技术开发区管理委员会（以下简称汽开区管委会）是市人民政府的派出机构，对其管辖范围内的经济、社会事务实行统一管理。
制度和政策行动的记录与成效分核
-/
def check_9a4f77c01dfc_7 : Rule :=
  ⟨"长春汽车经济技术开发区管理委员会（以下简称汽开区管委会）是市人民政府的派出机构，对其管辖范围内的经济、社会事务", ["实行"], "统一管理"⟩
theorem rule_9a4f77c01dfc_7 (e : Evidence) (f : String → Fact) :
    ((review check_9a4f77c01dfc_7 e).1 = .recorded ↔
      check_9a4f77c01dfc_7.verbs ≠ [] ∧ e.scope check_9a4f77c01dfc_7.context = .yes ∧
      e.sameSubject check_9a4f77c01dfc_7.subject = .yes ∧
      ∀ v ∈ check_9a4f77c01dfc_7.verbs, e.measure v check_9a4f77c01dfc_7.subject = .yes) ∧
    review check_9a4f77c01dfc_7 {e with outcome := f} = ((review check_9a4f77c01dfc_7 e).1, f check_9a4f77c01dfc_7.subject) :=
  ⟨recorded_iff check_9a4f77c01dfc_7 e, outcome_independent check_9a4f77c01dfc_7 e f⟩
example : tests check_9a4f77c01dfc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第六条（节选）　高新区享受国家、省、市扶持高新技术产业发展的各项优惠政策。
制度和政策行动的记录与成效分核
-/
def check_4604e8b75234_6 : Rule :=
  ⟨"高新区享受国家、省、市", ["扶持"], "高新技术产业发展的各项优惠政策"⟩
theorem rule_4604e8b75234_6 (e : Evidence) (f : String → Fact) :
    ((review check_4604e8b75234_6 e).1 = .recorded ↔
      check_4604e8b75234_6.verbs ≠ [] ∧ e.scope check_4604e8b75234_6.context = .yes ∧
      e.sameSubject check_4604e8b75234_6.subject = .yes ∧
      ∀ v ∈ check_4604e8b75234_6.verbs, e.measure v check_4604e8b75234_6.subject = .yes) ∧
    review check_4604e8b75234_6 {e with outcome := f} = ((review check_4604e8b75234_6 e).1, f check_4604e8b75234_6.subject) :=
  ⟨recorded_iff check_4604e8b75234_6 e, outcome_independent check_4604e8b75234_6 e f⟩
example : tests check_4604e8b75234_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
