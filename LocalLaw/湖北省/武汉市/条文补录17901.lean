import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二十四条（节选）　对产生的有毒有害废弃物实行统一收集、分类贮存，并交由具备相关资质的单位运输、处置。
制度和政策行动的记录与成效分核
-/
def check_7833e3d77cd0_24 : Rule :=
  ⟨"对产生的有毒有害废弃物", ["实行"], "统一收集、分类贮存，并交由具备相关资质的单位运输、处置"⟩
theorem rule_7833e3d77cd0_24 (e : Evidence) (f : String → Fact) :
    ((review check_7833e3d77cd0_24 e).1 = .recorded ↔
      check_7833e3d77cd0_24.verbs ≠ [] ∧ e.scope check_7833e3d77cd0_24.context = .yes ∧
      e.sameSubject check_7833e3d77cd0_24.subject = .yes ∧
      ∀ v ∈ check_7833e3d77cd0_24.verbs, e.measure v check_7833e3d77cd0_24.subject = .yes) ∧
    review check_7833e3d77cd0_24 {e with outcome := f} = ((review check_7833e3d77cd0_24 e).1, f check_7833e3d77cd0_24.subject) :=
  ⟨recorded_iff check_7833e3d77cd0_24 e, outcome_independent check_7833e3d77cd0_24 e f⟩
example : tests check_7833e3d77cd0_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十八条（节选）　本市依托医疗卫生机构、养老服务组织以及其他社会专业机构开展老年疾病防治、认知障碍干预、意外伤害预防、心理健康与关怀等健康促进活动，提供健身辅导、身体机能训练、运动干预等服务。
制度和政策行动的记录与成效分核
-/
def check_44df46b30abd_48 : Rule :=
  ⟨"本市依托医疗卫生机构、养老服务组织以及其他社会专业机构", ["开展"], "老年疾病防治、认知障碍干预、意外伤害预防、心理健康与关怀等健康促进活动，提供健身辅导、身体机能训练、运动干预等服务"⟩
theorem rule_44df46b30abd_48 (e : Evidence) (f : String → Fact) :
    ((review check_44df46b30abd_48 e).1 = .recorded ↔
      check_44df46b30abd_48.verbs ≠ [] ∧ e.scope check_44df46b30abd_48.context = .yes ∧
      e.sameSubject check_44df46b30abd_48.subject = .yes ∧
      ∀ v ∈ check_44df46b30abd_48.verbs, e.measure v check_44df46b30abd_48.subject = .yes) ∧
    review check_44df46b30abd_48 {e with outcome := f} = ((review check_44df46b30abd_48 e).1, f check_44df46b30abd_48.subject) :=
  ⟨recorded_iff check_44df46b30abd_48 e, outcome_independent check_44df46b30abd_48 e f⟩
example : tests check_44df46b30abd_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第六条（节选）　再生资源行业协会是非营利性社会组织，按照章程实行自律性管理，依法制定并督促会员遵守行业规范，维护行业利益和会员合法权益，并接受有关主管部门的监督和指导。
制度和政策行动的记录与成效分核
-/
def check_365204189779_6 : Rule :=
  ⟨"再生资源行业协会是非营利性社会组织，按照章程", ["实行"], "自律性管理，依法制定并督促会员遵守行业规范，维护行业利益和会员合法权益，并接受有关主管部门的监督和指导"⟩
theorem rule_365204189779_6 (e : Evidence) (f : String → Fact) :
    ((review check_365204189779_6 e).1 = .recorded ↔
      check_365204189779_6.verbs ≠ [] ∧ e.scope check_365204189779_6.context = .yes ∧
      e.sameSubject check_365204189779_6.subject = .yes ∧
      ∀ v ∈ check_365204189779_6.verbs, e.measure v check_365204189779_6.subject = .yes) ∧
    review check_365204189779_6 {e with outcome := f} = ((review check_365204189779_6 e).1, f check_365204189779_6.subject) :=
  ⟨recorded_iff check_365204189779_6 e, outcome_independent check_365204189779_6 e f⟩
example : tests check_365204189779_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十一条（节选）　本市构建由主城与六个新城组群组成的空间结构，建立三环线、外环线生态隔离带和以大东湖、武湖、府河、后官湖、青菱湖、汤逊湖为核心的生态绿楔，保持联系城市内外的生态廊道和城市风道的畅通，降低城市热岛效应，维护城市生态安全。
制度和政策行动的记录与成效分核
-/
def check_052e8e0f0cf3_11 : Rule :=
  ⟨"本市构建由主城与六个新城组群组成的空间结构，", ["建立"], "三环线、外环线生态隔离带和以大东湖、武湖、府河、后官湖、青菱湖、汤逊湖为核心的生态绿楔，保持联系城市内外的生态廊道和城市风道的畅通，降低城市热岛效应，维护城市生态安全"⟩
theorem rule_052e8e0f0cf3_11 (e : Evidence) (f : String → Fact) :
    ((review check_052e8e0f0cf3_11 e).1 = .recorded ↔
      check_052e8e0f0cf3_11.verbs ≠ [] ∧ e.scope check_052e8e0f0cf3_11.context = .yes ∧
      e.sameSubject check_052e8e0f0cf3_11.subject = .yes ∧
      ∀ v ∈ check_052e8e0f0cf3_11.verbs, e.measure v check_052e8e0f0cf3_11.subject = .yes) ∧
    review check_052e8e0f0cf3_11 {e with outcome := f} = ((review check_052e8e0f0cf3_11 e).1, f check_052e8e0f0cf3_11.subject) :=
  ⟨recorded_iff check_052e8e0f0cf3_11 e, outcome_independent check_052e8e0f0cf3_11 e f⟩
example : tests check_052e8e0f0cf3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十九条（节选）　非居民用水实行超定额、超计划累进加价制度。
制度和政策行动的记录与成效分核
-/
def check_6282b8a740fe_19 : Rule :=
  ⟨"非居民用水", ["实行"], "超定额、超计划累进加价制度"⟩
theorem rule_6282b8a740fe_19 (e : Evidence) (f : String → Fact) :
    ((review check_6282b8a740fe_19 e).1 = .recorded ↔
      check_6282b8a740fe_19.verbs ≠ [] ∧ e.scope check_6282b8a740fe_19.context = .yes ∧
      e.sameSubject check_6282b8a740fe_19.subject = .yes ∧
      ∀ v ∈ check_6282b8a740fe_19.verbs, e.measure v check_6282b8a740fe_19.subject = .yes) ∧
    review check_6282b8a740fe_19 {e with outcome := f} = ((review check_6282b8a740fe_19 e).1, f check_6282b8a740fe_19.subject) :=
  ⟨recorded_iff check_6282b8a740fe_19 e, outcome_independent check_6282b8a740fe_19 e f⟩
example : tests check_6282b8a740fe_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第五条（节选）　市、区红十字会依法设立理事会、监事会。
制度和政策行动的记录与成效分核
-/
def check_40b5b63a820c_5 : Rule :=
  ⟨"市、区红十字会依法", ["设立"], "理事会、监事会"⟩
theorem rule_40b5b63a820c_5 (e : Evidence) (f : String → Fact) :
    ((review check_40b5b63a820c_5 e).1 = .recorded ↔
      check_40b5b63a820c_5.verbs ≠ [] ∧ e.scope check_40b5b63a820c_5.context = .yes ∧
      e.sameSubject check_40b5b63a820c_5.subject = .yes ∧
      ∀ v ∈ check_40b5b63a820c_5.verbs, e.measure v check_40b5b63a820c_5.subject = .yes) ∧
    review check_40b5b63a820c_5 {e with outcome := f} = ((review check_40b5b63a820c_5 e).1, f check_40b5b63a820c_5.subject) :=
  ⟨recorded_iff check_40b5b63a820c_5 e, outcome_independent check_40b5b63a820c_5 e f⟩
example : tests check_40b5b63a820c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十六条（节选）　审计人员对审计事项实施审计，取得有关审计证据，编制审计工作底稿。
制度和政策行动的记录与成效分核
-/
def check_c6bac84f89d1_36 : Rule :=
  ⟨"审计人员对审计事项实施审计，取得有关审计证据，", ["编制"], "审计工作底稿"⟩
theorem rule_c6bac84f89d1_36 (e : Evidence) (f : String → Fact) :
    ((review check_c6bac84f89d1_36 e).1 = .recorded ↔
      check_c6bac84f89d1_36.verbs ≠ [] ∧ e.scope check_c6bac84f89d1_36.context = .yes ∧
      e.sameSubject check_c6bac84f89d1_36.subject = .yes ∧
      ∀ v ∈ check_c6bac84f89d1_36.verbs, e.measure v check_c6bac84f89d1_36.subject = .yes) ∧
    review check_c6bac84f89d1_36 {e with outcome := f} = ((review check_c6bac84f89d1_36 e).1, f check_c6bac84f89d1_36.subject) :=
  ⟨recorded_iff check_c6bac84f89d1_36 e, outcome_independent check_c6bac84f89d1_36 e f⟩
example : tests check_c6bac84f89d1_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第三条（节选）　本市市容环境卫生工作，坚持统一领导、以区为主、街为基础、公众参与、社会监督的原则，实行科学化、规范化、便民化的管理。
制度和政策行动的记录与成效分核
-/
def check_9ac0f760eb03_3 : Rule :=
  ⟨"本市市容环境卫生工作，", ["坚持"], "统一领导、以区为主、街为基础、公众参与、社会监督的原则，实行科学化、规范化、便民化的管理"⟩
theorem rule_9ac0f760eb03_3 (e : Evidence) (f : String → Fact) :
    ((review check_9ac0f760eb03_3 e).1 = .recorded ↔
      check_9ac0f760eb03_3.verbs ≠ [] ∧ e.scope check_9ac0f760eb03_3.context = .yes ∧
      e.sameSubject check_9ac0f760eb03_3.subject = .yes ∧
      ∀ v ∈ check_9ac0f760eb03_3.verbs, e.measure v check_9ac0f760eb03_3.subject = .yes) ∧
    review check_9ac0f760eb03_3 {e with outcome := f} = ((review check_9ac0f760eb03_3 e).1, f check_9ac0f760eb03_3.subject) :=
  ⟨recorded_iff check_9ac0f760eb03_3 e, outcome_independent check_9ac0f760eb03_3 e f⟩
example : tests check_9ac0f760eb03_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治工作坚持预防为主、防治结合、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_3e1c0df76e8c_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治工作", ["坚持"], "预防为主、防治结合、公众参与、损害担责的原则"⟩
theorem rule_3e1c0df76e8c_3 (e : Evidence) (f : String → Fact) :
    ((review check_3e1c0df76e8c_3 e).1 = .recorded ↔
      check_3e1c0df76e8c_3.verbs ≠ [] ∧ e.scope check_3e1c0df76e8c_3.context = .yes ∧
      e.sameSubject check_3e1c0df76e8c_3.subject = .yes ∧
      ∀ v ∈ check_3e1c0df76e8c_3.verbs, e.measure v check_3e1c0df76e8c_3.subject = .yes) ∧
    review check_3e1c0df76e8c_3 {e with outcome := f} = ((review check_3e1c0df76e8c_3 e).1, f check_3e1c0df76e8c_3.subject) :=
  ⟨recorded_iff check_3e1c0df76e8c_3 e, outcome_independent check_3e1c0df76e8c_3 e f⟩
example : tests check_3e1c0df76e8c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第四条（节选）　市、区人民政府（含开发区、风景区、化工区管委会，下同）领导本辖区内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划，经费列入同级财政预算，建立符合工作需要的爱国卫生组织体系，实行绩效管理责任制。
制度和政策行动的记录与成效分核
-/
def check_bdb807bda002_4 : Rule :=
  ⟨"市、区人民政府（含开发区、风景区、化工区管委会，下同）领导本辖区内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划，经费列入同级财政预算，", ["建立"], "符合工作需要的爱国卫生组织体系，实行绩效管理责任制"⟩
theorem rule_bdb807bda002_4 (e : Evidence) (f : String → Fact) :
    ((review check_bdb807bda002_4 e).1 = .recorded ↔
      check_bdb807bda002_4.verbs ≠ [] ∧ e.scope check_bdb807bda002_4.context = .yes ∧
      e.sameSubject check_bdb807bda002_4.subject = .yes ∧
      ∀ v ∈ check_bdb807bda002_4.verbs, e.measure v check_bdb807bda002_4.subject = .yes) ∧
    review check_bdb807bda002_4 {e with outcome := f} = ((review check_bdb807bda002_4 e).1, f check_bdb807bda002_4.subject) :=
  ⟨recorded_iff check_bdb807bda002_4 e, outcome_independent check_bdb807bda002_4 e f⟩
example : tests check_bdb807bda002_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第九条（节选）　鼓励高等院校、科研机构等单位开展禁毒科学技术研究和人才培养。
制度和政策行动的记录与成效分核
-/
def check_88dc54c14d2b_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等院校、科研机构等单位开展禁毒科学技术研究和人才培养"⟩
theorem rule_88dc54c14d2b_9 (e : Evidence) (f : String → Fact) :
    ((review check_88dc54c14d2b_9 e).1 = .recorded ↔
      check_88dc54c14d2b_9.verbs ≠ [] ∧ e.scope check_88dc54c14d2b_9.context = .yes ∧
      e.sameSubject check_88dc54c14d2b_9.subject = .yes ∧
      ∀ v ∈ check_88dc54c14d2b_9.verbs, e.measure v check_88dc54c14d2b_9.subject = .yes) ∧
    review check_88dc54c14d2b_9 {e with outcome := f} = ((review check_88dc54c14d2b_9 e).1, f check_88dc54c14d2b_9.subject) :=
  ⟨recorded_iff check_88dc54c14d2b_9 e, outcome_independent check_88dc54c14d2b_9 e f⟩
example : tests check_88dc54c14d2b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第三十二条（节选）　戒毒工作采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，建立戒毒治疗、心理矫治、康复指导、救助服务相结合的工作体系。
制度和政策行动的记录与成效分核
-/
def check_88dc54c14d2b_32 : Rule :=
  ⟨"戒毒工作采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，", ["建立"], "戒毒治疗、心理矫治、康复指导、救助服务相结合的工作体系"⟩
theorem rule_88dc54c14d2b_32 (e : Evidence) (f : String → Fact) :
    ((review check_88dc54c14d2b_32 e).1 = .recorded ↔
      check_88dc54c14d2b_32.verbs ≠ [] ∧ e.scope check_88dc54c14d2b_32.context = .yes ∧
      e.sameSubject check_88dc54c14d2b_32.subject = .yes ∧
      ∀ v ∈ check_88dc54c14d2b_32.verbs, e.measure v check_88dc54c14d2b_32.subject = .yes) ∧
    review check_88dc54c14d2b_32 {e with outcome := f} = ((review check_88dc54c14d2b_32 e).1, f check_88dc54c14d2b_32.subject) :=
  ⟨recorded_iff check_88dc54c14d2b_32 e, outcome_independent check_88dc54c14d2b_32 e f⟩
example : tests check_88dc54c14d2b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第三十三条（节选）　街道办事处、乡（镇）人民政府设立社区戒毒社区康复工作机构，落实专门办公场所，配备专职禁毒社会工作者，将吸毒人员管控纳入网格化社会服务管理体系。
制度和政策行动的记录与成效分核
-/
def check_88dc54c14d2b_33 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", ["设立"], "社区戒毒社区康复工作机构，落实专门办公场所，配备专职禁毒社会工作者，将吸毒人员管控纳入网格化社会服务管理体系"⟩
theorem rule_88dc54c14d2b_33 (e : Evidence) (f : String → Fact) :
    ((review check_88dc54c14d2b_33 e).1 = .recorded ↔
      check_88dc54c14d2b_33.verbs ≠ [] ∧ e.scope check_88dc54c14d2b_33.context = .yes ∧
      e.sameSubject check_88dc54c14d2b_33.subject = .yes ∧
      ∀ v ∈ check_88dc54c14d2b_33.verbs, e.measure v check_88dc54c14d2b_33.subject = .yes) ∧
    review check_88dc54c14d2b_33 {e with outcome := f} = ((review check_88dc54c14d2b_33 e).1, f check_88dc54c14d2b_33.subject) :=
  ⟨recorded_iff check_88dc54c14d2b_33 e, outcome_independent check_88dc54c14d2b_33 e f⟩
example : tests check_88dc54c14d2b_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第二十五条（节选）　培育和发展现代科学技术社团，支持科学技术协会和其他科学技术社团在促进学术交流、推进学科建设、发展科学技术普及事业、培养科学技术专业人才、开展咨询服务、加强科学技术人员自律和维护科学技术人员合法权益等方面发挥作用。
制度和政策行动的记录与成效分核
-/
def check_7255433f243b_25 : Rule :=
  ⟨"培育和发展现代科学技术社团，", ["支持"], "科学技术协会和其他科学技术社团在促进学术交流、推进学科建设、发展科学技术普及事业、培养科学技术专业人才、开展咨询服务、加强科学技术人员自律和维护科学技术人员合法权益等方面发挥作用"⟩
theorem rule_7255433f243b_25 (e : Evidence) (f : String → Fact) :
    ((review check_7255433f243b_25 e).1 = .recorded ↔
      check_7255433f243b_25.verbs ≠ [] ∧ e.scope check_7255433f243b_25.context = .yes ∧
      e.sameSubject check_7255433f243b_25.subject = .yes ∧
      ∀ v ∈ check_7255433f243b_25.verbs, e.measure v check_7255433f243b_25.subject = .yes) ∧
    review check_7255433f243b_25 {e with outcome := f} = ((review check_7255433f243b_25 e).1, f check_7255433f243b_25.subject) :=
  ⟨recorded_iff check_7255433f243b_25 e, outcome_independent check_7255433f243b_25 e f⟩
example : tests check_7255433f243b_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十三条（节选）　本市对国家、省、市、区四级非物质文化遗产代表性项目实行分级分类保护。
制度和政策行动的记录与成效分核
-/
def check_4d444733aee1_13 : Rule :=
  ⟨"本市对国家、省、市、区四级非物质文化遗产代表性项目", ["实行"], "分级分类保护"⟩
theorem rule_4d444733aee1_13 (e : Evidence) (f : String → Fact) :
    ((review check_4d444733aee1_13 e).1 = .recorded ↔
      check_4d444733aee1_13.verbs ≠ [] ∧ e.scope check_4d444733aee1_13.context = .yes ∧
      e.sameSubject check_4d444733aee1_13.subject = .yes ∧
      ∀ v ∈ check_4d444733aee1_13.verbs, e.measure v check_4d444733aee1_13.subject = .yes) ∧
    review check_4d444733aee1_13 {e with outcome := f} = ((review check_4d444733aee1_13 e).1, f check_4d444733aee1_13.subject) :=
  ⟨recorded_iff check_4d444733aee1_13 e, outcome_independent check_4d444733aee1_13 e f⟩
example : tests check_4d444733aee1_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第四条（节选）　预防职务犯罪工作实行检察机关指导、监督、协调，国家机关、国有企业事业单位、人民团体各负其责，社会各界参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_2017ff9a155f_4 : Rule :=
  ⟨"预防职务犯罪工作", ["实行"], "检察机关指导、监督、协调，国家机关、国有企业事业单位、人民团体各负其责，社会各界参与的工作机制"⟩
theorem rule_2017ff9a155f_4 (e : Evidence) (f : String → Fact) :
    ((review check_2017ff9a155f_4 e).1 = .recorded ↔
      check_2017ff9a155f_4.verbs ≠ [] ∧ e.scope check_2017ff9a155f_4.context = .yes ∧
      e.sameSubject check_2017ff9a155f_4.subject = .yes ∧
      ∀ v ∈ check_2017ff9a155f_4.verbs, e.measure v check_2017ff9a155f_4.subject = .yes) ∧
    review check_2017ff9a155f_4 {e with outcome := f} = ((review check_2017ff9a155f_4 e).1, f check_2017ff9a155f_4.subject) :=
  ⟨recorded_iff check_2017ff9a155f_4 e, outcome_independent check_2017ff9a155f_4 e f⟩
example : tests check_2017ff9a155f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十条（节选）　市有关部门应对开发区管委会相关职能机构进行业务指导，支持开发区管委会的工作。
制度和政策行动的记录与成效分核
-/
def check_159c8e3f5e67_10 : Rule :=
  ⟨"市有关部门应对开发区管委会相关职能机构进行业务指导，", ["支持"], "开发区管委会的工作"⟩
theorem rule_159c8e3f5e67_10 (e : Evidence) (f : String → Fact) :
    ((review check_159c8e3f5e67_10 e).1 = .recorded ↔
      check_159c8e3f5e67_10.verbs ≠ [] ∧ e.scope check_159c8e3f5e67_10.context = .yes ∧
      e.sameSubject check_159c8e3f5e67_10.subject = .yes ∧
      ∀ v ∈ check_159c8e3f5e67_10.verbs, e.measure v check_159c8e3f5e67_10.subject = .yes) ∧
    review check_159c8e3f5e67_10 {e with outcome := f} = ((review check_159c8e3f5e67_10 e).1, f check_159c8e3f5e67_10.subject) :=
  ⟨recorded_iff check_159c8e3f5e67_10 e, outcome_independent check_159c8e3f5e67_10 e f⟩
example : tests check_159c8e3f5e67_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十一条（节选）　海关、商检等部门可根据具体情况，在开发区设立机构，直接办理有关业务，实行监督管理。
制度和政策行动的记录与成效分核
-/
def check_159c8e3f5e67_11 : Rule :=
  ⟨"海关、商检等部门可根据具体情况，在开发区", ["设立"], "机构，直接办理有关业务，实行监督管理"⟩
theorem rule_159c8e3f5e67_11 (e : Evidence) (f : String → Fact) :
    ((review check_159c8e3f5e67_11 e).1 = .recorded ↔
      check_159c8e3f5e67_11.verbs ≠ [] ∧ e.scope check_159c8e3f5e67_11.context = .yes ∧
      e.sameSubject check_159c8e3f5e67_11.subject = .yes ∧
      ∀ v ∈ check_159c8e3f5e67_11.verbs, e.measure v check_159c8e3f5e67_11.subject = .yes) ∧
    review check_159c8e3f5e67_11 {e with outcome := f} = ((review check_159c8e3f5e67_11 e).1, f check_159c8e3f5e67_11.subject) :=
  ⟨recorded_iff check_159c8e3f5e67_11 e, outcome_independent check_159c8e3f5e67_11 e f⟩
example : tests check_159c8e3f5e67_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
