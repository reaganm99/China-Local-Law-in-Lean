import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第三条（节选）　12345热线工作坚持以人民为中心，坚持党委领导、政府负责、社会参与，坚持接诉即办、依法依规办理，强化规范运行、数字赋能，推动实现高水平协同、高效能治理。
方针原则的适用记录
-/
def check_aa13687ab1fb_3 : Rule :=
  ⟨"12345热线工作", ["坚持"], "以人民为中心"⟩
theorem rule_aa13687ab1fb_3 (e : Evidence) (f : String → Fact) :
    ((review check_aa13687ab1fb_3 e).1 = .recorded ↔
      check_aa13687ab1fb_3.verbs ≠ [] ∧ e.scope check_aa13687ab1fb_3.context = .yes ∧
      e.sameSubject check_aa13687ab1fb_3.subject = .yes ∧
      ∀ v ∈ check_aa13687ab1fb_3.verbs, e.measure v check_aa13687ab1fb_3.subject = .yes) ∧
    review check_aa13687ab1fb_3 {e with outcome := f} = ((review check_aa13687ab1fb_3 e).1, f check_aa13687ab1fb_3.subject) :=
  ⟨recorded_iff check_aa13687ab1fb_3 e, outcome_independent check_aa13687ab1fb_3 e f⟩
example : tests check_aa13687ab1fb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第三十二条（节选）　本省推动与长三角区域相关省市12345热线合作交流和协同联动，推进跨省域热线互接互转、诉求联动处置、信息共享互通。
地方治理明确措施的记录
-/
def check_aa13687ab1fb_32 : Rule :=
  ⟨"本省推动与长三角区域相关省市12345热线合作交流和协同联动，", ["推进"], "跨省域热线互接互转、诉求联动处置、信息共享互通"⟩
theorem rule_aa13687ab1fb_32 (e : Evidence) (f : String → Fact) :
    ((review check_aa13687ab1fb_32 e).1 = .recorded ↔
      check_aa13687ab1fb_32.verbs ≠ [] ∧ e.scope check_aa13687ab1fb_32.context = .yes ∧
      e.sameSubject check_aa13687ab1fb_32.subject = .yes ∧
      ∀ v ∈ check_aa13687ab1fb_32.verbs, e.measure v check_aa13687ab1fb_32.subject = .yes) ∧
    review check_aa13687ab1fb_32 {e with outcome := f} = ((review check_aa13687ab1fb_32 e).1, f check_aa13687ab1fb_32.subject) :=
  ⟨recorded_iff check_aa13687ab1fb_32 e, outcome_independent check_aa13687ab1fb_32 e f⟩
example : tests check_aa13687ab1fb_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三条（节选）　保障学生人身安全，预防伤害事故的发生，是地方各级人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人和社会的共同责任。
地方治理明确措施的记录
-/
def check_14effadbe613_3 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "学生人身安全"⟩
theorem rule_14effadbe613_3 (e : Evidence) (f : String → Fact) :
    ((review check_14effadbe613_3 e).1 = .recorded ↔
      check_14effadbe613_3.verbs ≠ [] ∧ e.scope check_14effadbe613_3.context = .yes ∧
      e.sameSubject check_14effadbe613_3.subject = .yes ∧
      ∀ v ∈ check_14effadbe613_3.verbs, e.measure v check_14effadbe613_3.subject = .yes) ∧
    review check_14effadbe613_3 {e with outcome := f} = ((review check_14effadbe613_3 e).1, f check_14effadbe613_3.subject) :=
  ⟨recorded_iff check_14effadbe613_3 e, outcome_independent check_14effadbe613_3 e f⟩
example : tests check_14effadbe613_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十九条（节选）　建立健全避孕药具免费发放供应管理制度和零售市场经营管理制度，具体办法按照国家有关规定执行。
地方治理明确措施的记录
-/
def check_eb2e8e50a99c_19 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["建立"], "健全避孕药具免费发放供应管理制度和零售市场经营管理制度"⟩
theorem rule_eb2e8e50a99c_19 (e : Evidence) (f : String → Fact) :
    ((review check_eb2e8e50a99c_19 e).1 = .recorded ↔
      check_eb2e8e50a99c_19.verbs ≠ [] ∧ e.scope check_eb2e8e50a99c_19.context = .yes ∧
      e.sameSubject check_eb2e8e50a99c_19.subject = .yes ∧
      ∀ v ∈ check_eb2e8e50a99c_19.verbs, e.measure v check_eb2e8e50a99c_19.subject = .yes) ∧
    review check_eb2e8e50a99c_19 {e with outcome := f} = ((review check_eb2e8e50a99c_19 e).1, f check_eb2e8e50a99c_19.subject) :=
  ⟨recorded_iff check_eb2e8e50a99c_19 e, outcome_independent check_eb2e8e50a99c_19 e f⟩
example : tests check_eb2e8e50a99c_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三条（节选）　省人民代表大会常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_4ed353778875_3 : Rule :=
  ⟨"省人民代表大会常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_4ed353778875_3 (e : Evidence) (f : String → Fact) :
    ((review check_4ed353778875_3 e).1 = .recorded ↔
      check_4ed353778875_3.verbs ≠ [] ∧ e.scope check_4ed353778875_3.context = .yes ∧
      e.sameSubject check_4ed353778875_3.subject = .yes ∧
      ∀ v ∈ check_4ed353778875_3.verbs, e.measure v check_4ed353778875_3.subject = .yes) ∧
    review check_4ed353778875_3 {e with outcome := f} = ((review check_4ed353778875_3 e).1, f check_4ed353778875_3.subject) :=
  ⟨recorded_iff check_4ed353778875_3 e, outcome_independent check_4ed353778875_3 e f⟩
example : tests check_4ed353778875_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第二条（节选）　本规定适用于本省促进长三角政务服务“一网通办”相关工作。
地方治理明确措施的记录
-/
def check_1339a8b75b42_2 : Rule :=
  ⟨"本规定适用于本省", ["促进"], "长三角政务服务“一网通办”相关工作"⟩
theorem rule_1339a8b75b42_2 (e : Evidence) (f : String → Fact) :
    ((review check_1339a8b75b42_2 e).1 = .recorded ↔
      check_1339a8b75b42_2.verbs ≠ [] ∧ e.scope check_1339a8b75b42_2.context = .yes ∧
      e.sameSubject check_1339a8b75b42_2.subject = .yes ∧
      ∀ v ∈ check_1339a8b75b42_2.verbs, e.measure v check_1339a8b75b42_2.subject = .yes) ∧
    review check_1339a8b75b42_2 {e with outcome := f} = ((review check_1339a8b75b42_2 e).1, f check_1339a8b75b42_2.subject) :=
  ⟨recorded_iff check_1339a8b75b42_2 e, outcome_independent check_1339a8b75b42_2 e f⟩
example : tests check_1339a8b75b42_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第九条（节选）　本省与上海市、浙江省、安徽省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，加强高质量数据集和语料库、可信知识库建设，强化政务算力支撑，为企业和个人提供智能引导、智能预填、智能帮办等服务，提高政务服务智能化水平。
地方治理明确措施的记录
-/
def check_1339a8b75b42_9 : Rule :=
  ⟨"本省与上海市、浙江省、安徽省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，", ["加强"], "高质量数据集和语料库、可信知识库建设"⟩
theorem rule_1339a8b75b42_9 (e : Evidence) (f : String → Fact) :
    ((review check_1339a8b75b42_9 e).1 = .recorded ↔
      check_1339a8b75b42_9.verbs ≠ [] ∧ e.scope check_1339a8b75b42_9.context = .yes ∧
      e.sameSubject check_1339a8b75b42_9.subject = .yes ∧
      ∀ v ∈ check_1339a8b75b42_9.verbs, e.measure v check_1339a8b75b42_9.subject = .yes) ∧
    review check_1339a8b75b42_9 {e with outcome := f} = ((review check_1339a8b75b42_9 e).1, f check_1339a8b75b42_9.subject) :=
  ⟨recorded_iff check_1339a8b75b42_9 e, outcome_independent check_1339a8b75b42_9 e f⟩
example : tests check_1339a8b75b42_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第九条（节选）　示范区理事会的主要职责是贯彻落实和协调推进《长三角生态绿色一体化发展示范区总体方案》，研究确定示范区建设的发展规划、改革事项、支持政策和年度工作安排，统筹协调跨区域、跨部门的重要事项，协调推进重大项目，建立协同督办机制，督促检查有关工作的组织落实情况。
地方治理明确措施的记录
-/
def check_49cd1e9671ef_9 : Rule :=
  ⟨"示范区理事会的主要职责是贯彻落实和协调推进《长三角生态绿色一体化发展示范区总体方案》，研究确定示范区建设的发展规划、改革事项、支持政策和年度工作安排，", ["统筹"], "协调跨区域、跨部门的重要事项"⟩
theorem rule_49cd1e9671ef_9 (e : Evidence) (f : String → Fact) :
    ((review check_49cd1e9671ef_9 e).1 = .recorded ↔
      check_49cd1e9671ef_9.verbs ≠ [] ∧ e.scope check_49cd1e9671ef_9.context = .yes ∧
      e.sameSubject check_49cd1e9671ef_9.subject = .yes ∧
      ∀ v ∈ check_49cd1e9671ef_9.verbs, e.measure v check_49cd1e9671ef_9.subject = .yes) ∧
    review check_49cd1e9671ef_9 {e with outcome := f} = ((review check_49cd1e9671ef_9 e).1, f check_49cd1e9671ef_9.subject) :=
  ⟨recorded_iff check_49cd1e9671ef_9 e, outcome_independent check_49cd1e9671ef_9 e f⟩
example : tests check_49cd1e9671ef_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第十八条（节选）　公共法律服务中心、公共法律服务室提供综合性、一站式服务，集中开展相关基本公共法律服务，提供多元化专业化公共法律服务指引等。
地方治理明确措施的记录
-/
def check_0c30386814eb_18 : Rule :=
  ⟨"公共法律服务中心、公共法律服务室提供综合性、一站式服务，集中", ["开展"], "相关基本公共法律服务"⟩
theorem rule_0c30386814eb_18 (e : Evidence) (f : String → Fact) :
    ((review check_0c30386814eb_18 e).1 = .recorded ↔
      check_0c30386814eb_18.verbs ≠ [] ∧ e.scope check_0c30386814eb_18.context = .yes ∧
      e.sameSubject check_0c30386814eb_18.subject = .yes ∧
      ∀ v ∈ check_0c30386814eb_18.verbs, e.measure v check_0c30386814eb_18.subject = .yes) ∧
    review check_0c30386814eb_18 {e with outcome := f} = ((review check_0c30386814eb_18 e).1, f check_0c30386814eb_18.subject) :=
  ⟨recorded_iff check_0c30386814eb_18 e, outcome_independent check_0c30386814eb_18 e f⟩
example : tests check_0c30386814eb_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第四十二条（节选）　本省推动与长江三角洲等区域相关省市公共法律服务交流合作，共同构建信息互通、资源共享的公共法律服务体系，促进公共法律服务区域协调联动发展。
地方治理明确措施的记录
-/
def check_0c30386814eb_42 : Rule :=
  ⟨"本省推动与长江三角洲等区域相关省市公共法律服务交流合作，共同构建信息互通、资源共享的公共法律服务体系，", ["促进"], "公共法律服务区域协调联动发展"⟩
theorem rule_0c30386814eb_42 (e : Evidence) (f : String → Fact) :
    ((review check_0c30386814eb_42 e).1 = .recorded ↔
      check_0c30386814eb_42.verbs ≠ [] ∧ e.scope check_0c30386814eb_42.context = .yes ∧
      e.sameSubject check_0c30386814eb_42.subject = .yes ∧
      ∀ v ∈ check_0c30386814eb_42.verbs, e.measure v check_0c30386814eb_42.subject = .yes) ∧
    review check_0c30386814eb_42 {e with outcome := f} = ((review check_0c30386814eb_42 e).1, f check_0c30386814eb_42.subject) :=
  ⟨recorded_iff check_0c30386814eb_42 e, outcome_independent check_0c30386814eb_42 e f⟩
example : tests check_0c30386814eb_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第八条（节选）　落实长江三角洲区域一体化发展国家战略，与长江三角洲区域省市建立促进农民专业合作社发展协作机制，开展农业生产、休闲农业、乡村旅游、产业发展等领域合作交流，推动建立农产品质量安全互认等协作体系。
地方治理明确措施的记录
-/
def check_fdf7ffda665f_8 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["落实"], "长江三角洲区域一体化发展国家战略"⟩
theorem rule_fdf7ffda665f_8 (e : Evidence) (f : String → Fact) :
    ((review check_fdf7ffda665f_8 e).1 = .recorded ↔
      check_fdf7ffda665f_8.verbs ≠ [] ∧ e.scope check_fdf7ffda665f_8.context = .yes ∧
      e.sameSubject check_fdf7ffda665f_8.subject = .yes ∧
      ∀ v ∈ check_fdf7ffda665f_8.verbs, e.measure v check_fdf7ffda665f_8.subject = .yes) ∧
    review check_fdf7ffda665f_8 {e with outcome := f} = ((review check_fdf7ffda665f_8 e).1, f check_fdf7ffda665f_8.subject) :=
  ⟨recorded_iff check_fdf7ffda665f_8 e, outcome_independent check_fdf7ffda665f_8 e f⟩
example : tests check_fdf7ffda665f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十九条（节选）　医疗救助基金通过财政预算、福利彩票公益金地方留成部分、社会捐赠等多渠道筹集，实行专项管理、专账核算。
地方治理明确措施的记录
-/
def check_270edf5e71bd_39 : Rule :=
  ⟨"医疗救助基金通过财政预算、福利彩票公益金地方留成部分、社会捐赠等多渠道筹集，", ["实行"], "专项管理、专账核算"⟩
theorem rule_270edf5e71bd_39 (e : Evidence) (f : String → Fact) :
    ((review check_270edf5e71bd_39 e).1 = .recorded ↔
      check_270edf5e71bd_39.verbs ≠ [] ∧ e.scope check_270edf5e71bd_39.context = .yes ∧
      e.sameSubject check_270edf5e71bd_39.subject = .yes ∧
      ∀ v ∈ check_270edf5e71bd_39.verbs, e.measure v check_270edf5e71bd_39.subject = .yes) ∧
    review check_270edf5e71bd_39 {e with outcome := f} = ((review check_270edf5e71bd_39 e).1, f check_270edf5e71bd_39.subject) :=
  ⟨recorded_iff check_270edf5e71bd_39 e, outcome_independent check_270edf5e71bd_39 e f⟩
example : tests check_270edf5e71bd_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二条（节选）　本省全国人民代表大会和地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_85a0262c198f_2 : Rule :=
  ⟨"本省全国人民代表大会和地方各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_85a0262c198f_2 (e : Evidence) (f : String → Fact) :
    ((review check_85a0262c198f_2 e).1 = .recorded ↔
      check_85a0262c198f_2.verbs ≠ [] ∧ e.scope check_85a0262c198f_2.context = .yes ∧
      e.sameSubject check_85a0262c198f_2.subject = .yes ∧
      ∀ v ∈ check_85a0262c198f_2.verbs, e.measure v check_85a0262c198f_2.subject = .yes) ∧
    review check_85a0262c198f_2 {e with outcome := f} = ((review check_85a0262c198f_2 e).1, f check_85a0262c198f_2.subject) :=
  ⟨recorded_iff check_85a0262c198f_2 e, outcome_independent check_85a0262c198f_2 e f⟩
example : tests check_85a0262c198f_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十一条（节选）　组织各选区进行选民登记，审查选民资格，公布选民名单，印发选民证，受理对于选民名单不同意见的申诉，并作出决定；
地方治理明确措施的记录
-/
def check_85a0262c198f_11 : Rule :=
  ⟨"组织各选区进行选民登记，审查选民资格，", ["公布"], "选民名单"⟩
theorem rule_85a0262c198f_11 (e : Evidence) (f : String → Fact) :
    ((review check_85a0262c198f_11 e).1 = .recorded ↔
      check_85a0262c198f_11.verbs ≠ [] ∧ e.scope check_85a0262c198f_11.context = .yes ∧
      e.sameSubject check_85a0262c198f_11.subject = .yes ∧
      ∀ v ∈ check_85a0262c198f_11.verbs, e.measure v check_85a0262c198f_11.subject = .yes) ∧
    review check_85a0262c198f_11 {e with outcome := f} = ((review check_85a0262c198f_11 e).1, f check_85a0262c198f_11.subject) :=
  ⟨recorded_iff check_85a0262c198f_11 e, outcome_independent check_85a0262c198f_11 e f⟩
example : tests check_85a0262c198f_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第六条（节选）　县级以上地方人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，加强对对台经济文化交流合作和台湾同胞权益保障工作情况的监督。
地方治理明确措施的记录
-/
def check_d012392b9e7c_6 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，", ["加强"], "对对台经济文化交流合作和台湾同胞权益保障工作情况的监督"⟩
theorem rule_d012392b9e7c_6 (e : Evidence) (f : String → Fact) :
    ((review check_d012392b9e7c_6 e).1 = .recorded ↔
      check_d012392b9e7c_6.verbs ≠ [] ∧ e.scope check_d012392b9e7c_6.context = .yes ∧
      e.sameSubject check_d012392b9e7c_6.subject = .yes ∧
      ∀ v ∈ check_d012392b9e7c_6.verbs, e.measure v check_d012392b9e7c_6.subject = .yes) ∧
    review check_d012392b9e7c_6 {e with outcome := f} = ((review check_d012392b9e7c_6 e).1, f check_d012392b9e7c_6.subject) :=
  ⟨recorded_iff check_d012392b9e7c_6 e, outcome_independent check_d012392b9e7c_6 e f⟩
example : tests check_d012392b9e7c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第二十一条（节选）　教育督导机构实施教育督导，可以采取综合督导、专项督导、经常性督导等方式，根据需要可以联合有关部门实施教育督导。
地方治理明确措施的记录
-/
def check_762e8b9b192b_21 : Rule :=
  ⟨"教育督导机构实施教育督导，可以采取综合督导、专项督导、经常性督导等方式，根据需要可以联合有关部门", ["实施"], "教育督导"⟩
theorem rule_762e8b9b192b_21 (e : Evidence) (f : String → Fact) :
    ((review check_762e8b9b192b_21 e).1 = .recorded ↔
      check_762e8b9b192b_21.verbs ≠ [] ∧ e.scope check_762e8b9b192b_21.context = .yes ∧
      e.sameSubject check_762e8b9b192b_21.subject = .yes ∧
      ∀ v ∈ check_762e8b9b192b_21.verbs, e.measure v check_762e8b9b192b_21.subject = .yes) ∧
    review check_762e8b9b192b_21 {e with outcome := f} = ((review check_762e8b9b192b_21 e).1, f check_762e8b9b192b_21.subject) :=
  ⟨recorded_iff check_762e8b9b192b_21 e, outcome_independent check_762e8b9b192b_21 e f⟩
example : tests check_762e8b9b192b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十四条（节选）　本省依托公共数据平台统筹建设全省人口、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，根据需要推进宏观经济、健康医疗、社会保障、生态环保、应急管理等主题数据库建设，推动数据共建共享。
地方治理明确措施的记录
-/
def check_6b8312be9606_24 : Rule :=
  ⟨"本省依托公共数据平台统筹建设全省人口、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，根据需要推进宏观经济、健康医疗、社会保障、生态环保、应急管理等主题数据库建设，", ["推动"], "数据共建共享"⟩
theorem rule_6b8312be9606_24 (e : Evidence) (f : String → Fact) :
    ((review check_6b8312be9606_24 e).1 = .recorded ↔
      check_6b8312be9606_24.verbs ≠ [] ∧ e.scope check_6b8312be9606_24.context = .yes ∧
      e.sameSubject check_6b8312be9606_24.subject = .yes ∧
      ∀ v ∈ check_6b8312be9606_24.verbs, e.measure v check_6b8312be9606_24.subject = .yes) ∧
    review check_6b8312be9606_24 {e with outcome := f} = ((review check_6b8312be9606_24 e).1, f check_6b8312be9606_24.subject) :=
  ⟨recorded_iff check_6b8312be9606_24 e, outcome_independent check_6b8312be9606_24 e f⟩
example : tests check_6b8312be9606_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第八条（节选）　本省与长三角等区域相关省市在无线电管理方面加强协作，推动无线电监管联动和重大活动无线电安全联合保障，促进无线电管理数据资源共享，提升区域无线电管理水平。
地方治理明确措施的记录
-/
def check_e2af60b177f9_8 : Rule :=
  ⟨"本省与长三角等区域相关省市在无线电管理方面加强协作，", ["推动"], "无线电监管联动和重大活动无线电安全联合保障"⟩
theorem rule_e2af60b177f9_8 (e : Evidence) (f : String → Fact) :
    ((review check_e2af60b177f9_8 e).1 = .recorded ↔
      check_e2af60b177f9_8.verbs ≠ [] ∧ e.scope check_e2af60b177f9_8.context = .yes ∧
      e.sameSubject check_e2af60b177f9_8.subject = .yes ∧
      ∀ v ∈ check_e2af60b177f9_8.verbs, e.measure v check_e2af60b177f9_8.subject = .yes) ∧
    review check_e2af60b177f9_8 {e with outcome := f} = ((review check_e2af60b177f9_8 e).1, f check_e2af60b177f9_8.subject) :=
  ⟨recorded_iff check_e2af60b177f9_8 e, outcome_independent check_e2af60b177f9_8 e f⟩
example : tests check_e2af60b177f9_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第三条（节选）　保障未成年人合法权益，优化未成年人成长环境，预防未成年人违法犯罪，是家庭、学校、国家机关和社会的共同责任。
地方治理明确措施的记录
-/
def check_46d6ebc11c89_3 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "未成年人合法权益"⟩
theorem rule_46d6ebc11c89_3 (e : Evidence) (f : String → Fact) :
    ((review check_46d6ebc11c89_3 e).1 = .recorded ↔
      check_46d6ebc11c89_3.verbs ≠ [] ∧ e.scope check_46d6ebc11c89_3.context = .yes ∧
      e.sameSubject check_46d6ebc11c89_3.subject = .yes ∧
      ∀ v ∈ check_46d6ebc11c89_3.verbs, e.measure v check_46d6ebc11c89_3.subject = .yes) ∧
    review check_46d6ebc11c89_3 {e with outcome := f} = ((review check_46d6ebc11c89_3 e).1, f check_46d6ebc11c89_3.subject) :=
  ⟨recorded_iff check_46d6ebc11c89_3 e, outcome_independent check_46d6ebc11c89_3 e f⟩
example : tests check_46d6ebc11c89_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六条（节选）　地方各级残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，为残疾人服务；
地方治理明确措施的记录
-/
def check_fa87354493a0_6 : Rule :=
  ⟨"地方各级残疾人联合会代表残疾人的共同利益，", ["维护"], "残疾人的合法权益"⟩
theorem rule_fa87354493a0_6 (e : Evidence) (f : String → Fact) :
    ((review check_fa87354493a0_6 e).1 = .recorded ↔
      check_fa87354493a0_6.verbs ≠ [] ∧ e.scope check_fa87354493a0_6.context = .yes ∧
      e.sameSubject check_fa87354493a0_6.subject = .yes ∧
      ∀ v ∈ check_fa87354493a0_6.verbs, e.measure v check_fa87354493a0_6.subject = .yes) ∧
    review check_fa87354493a0_6 {e with outcome := f} = ((review check_fa87354493a0_6 e).1, f check_fa87354493a0_6.subject) :=
  ⟨recorded_iff check_fa87354493a0_6 e, outcome_independent check_fa87354493a0_6 e f⟩
example : tests check_fa87354493a0_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第十条（节选）　本省加强与长三角等区域相关省、市合作，以要素自由流动和政务服务一体化为重点，推动科技创新和产业创新跨区域协同，共同推进民营经济发展，促进长三角一体化高质量发展和长江经济带高质量发展。
地方治理明确措施的记录
-/
def check_4db926376db4_10 : Rule :=
  ⟨"本省加强与长三角等区域相关省、市合作，以要素自由流动和政务服务一体化为重点，", ["推动"], "科技创新和产业创新跨区域协同"⟩
theorem rule_4db926376db4_10 (e : Evidence) (f : String → Fact) :
    ((review check_4db926376db4_10 e).1 = .recorded ↔
      check_4db926376db4_10.verbs ≠ [] ∧ e.scope check_4db926376db4_10.context = .yes ∧
      e.sameSubject check_4db926376db4_10.subject = .yes ∧
      ∀ v ∈ check_4db926376db4_10.verbs, e.measure v check_4db926376db4_10.subject = .yes) ∧
    review check_4db926376db4_10 {e with outcome := f} = ((review check_4db926376db4_10 e).1, f check_4db926376db4_10.subject) :=
  ⟨recorded_iff check_4db926376db4_10 e, outcome_independent check_4db926376db4_10 e f⟩
example : tests check_4db926376db4_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十条（节选）　防汛抗洪清障工作实行各级人民政府行政首长负责制，各有关部门实行防汛岗位责任制。
地方治理明确措施的记录
-/
def check_09d692cefa33_20 : Rule :=
  ⟨"防汛抗洪清障工作实行各级人民政府行政首长负责制，各有关部门", ["实行"], "防汛岗位责任制"⟩
theorem rule_09d692cefa33_20 (e : Evidence) (f : String → Fact) :
    ((review check_09d692cefa33_20 e).1 = .recorded ↔
      check_09d692cefa33_20.verbs ≠ [] ∧ e.scope check_09d692cefa33_20.context = .yes ∧
      e.sameSubject check_09d692cefa33_20.subject = .yes ∧
      ∀ v ∈ check_09d692cefa33_20.verbs, e.measure v check_09d692cefa33_20.subject = .yes) ∧
    review check_09d692cefa33_20 {e with outcome := f} = ((review check_09d692cefa33_20 e).1, f check_09d692cefa33_20.subject) :=
  ⟨recorded_iff check_09d692cefa33_20 e, outcome_independent check_09d692cefa33_20 e f⟩
example : tests check_09d692cefa33_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第五十四条（节选）　省人民政府通过建立全省港口投资运营平台，推进港口资源整合，引导港口间分工协作和运营联合，增强港口综合竞争力，促进港口一体化发展。
地方治理明确措施的记录
-/
def check_cea0c0e1bcaa_54 : Rule :=
  ⟨"省人民政府通过建立全省港口投资运营平台，", ["推进"], "港口资源整合"⟩
theorem rule_cea0c0e1bcaa_54 (e : Evidence) (f : String → Fact) :
    ((review check_cea0c0e1bcaa_54 e).1 = .recorded ↔
      check_cea0c0e1bcaa_54.verbs ≠ [] ∧ e.scope check_cea0c0e1bcaa_54.context = .yes ∧
      e.sameSubject check_cea0c0e1bcaa_54.subject = .yes ∧
      ∀ v ∈ check_cea0c0e1bcaa_54.verbs, e.measure v check_cea0c0e1bcaa_54.subject = .yes) ∧
    review check_cea0c0e1bcaa_54 {e with outcome := f} = ((review check_cea0c0e1bcaa_54 e).1, f check_cea0c0e1bcaa_54.subject) :=
  ⟨recorded_iff check_cea0c0e1bcaa_54 e, outcome_independent check_cea0c0e1bcaa_54 e f⟩
example : tests check_cea0c0e1bcaa_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十七条（节选）　本省推动与长江三角洲等区域相关省市法律援助交流合作，建立健全法律援助异地协作、信息互通、资源共享等工作机制。
地方治理明确措施的记录
-/
def check_32614bfcebe5_47 : Rule :=
  ⟨"本省推动与长江三角洲等区域相关省市法律援助交流合作，", ["建立"], "健全法律援助异地协作、信息互通、资源共享等工作机制"⟩
theorem rule_32614bfcebe5_47 (e : Evidence) (f : String → Fact) :
    ((review check_32614bfcebe5_47 e).1 = .recorded ↔
      check_32614bfcebe5_47.verbs ≠ [] ∧ e.scope check_32614bfcebe5_47.context = .yes ∧
      e.sameSubject check_32614bfcebe5_47.subject = .yes ∧
      ∀ v ∈ check_32614bfcebe5_47.verbs, e.measure v check_32614bfcebe5_47.subject = .yes) ∧
    review check_32614bfcebe5_47 {e with outcome := f} = ((review check_32614bfcebe5_47 e).1, f check_32614bfcebe5_47.subject) :=
  ⟨recorded_iff check_32614bfcebe5_47 e, outcome_independent check_32614bfcebe5_47 e f⟩
example : tests check_32614bfcebe5_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第九条（节选）　相关县级以上地方人民代表大会常务委员会通过听取和审议本级人民政府专项工作报告、组织执法检查等方式，加强对洪泽湖保护工作的监督。
地方治理明确措施的记录
-/
def check_5e510dac9013_9 : Rule :=
  ⟨"相关县级以上地方人民代表大会常务委员会通过听取和审议本级人民政府专项工作报告、组织执法检查等方式，", ["加强"], "对洪泽湖保护工作的监督"⟩
theorem rule_5e510dac9013_9 (e : Evidence) (f : String → Fact) :
    ((review check_5e510dac9013_9 e).1 = .recorded ↔
      check_5e510dac9013_9.verbs ≠ [] ∧ e.scope check_5e510dac9013_9.context = .yes ∧
      e.sameSubject check_5e510dac9013_9.subject = .yes ∧
      ∀ v ∈ check_5e510dac9013_9.verbs, e.measure v check_5e510dac9013_9.subject = .yes) ∧
    review check_5e510dac9013_9 {e with outcome := f} = ((review check_5e510dac9013_9 e).1, f check_5e510dac9013_9.subject) :=
  ⟨recorded_iff check_5e510dac9013_9 e, outcome_independent check_5e510dac9013_9 e f⟩
example : tests check_5e510dac9013_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第四十一条（节选）　有序推进电力市场建设，培育多元化电力市场主体，建立公平、规范、高效的电力交易平台，引导各类市场主体有序参与电力市场交易。
地方治理明确措施的记录
-/
def check_f19cabe5c762_41 : Rule :=
  ⟨"有序推进电力市场建设，", ["培育"], "多元化电力市场主体"⟩
theorem rule_f19cabe5c762_41 (e : Evidence) (f : String → Fact) :
    ((review check_f19cabe5c762_41 e).1 = .recorded ↔
      check_f19cabe5c762_41.verbs ≠ [] ∧ e.scope check_f19cabe5c762_41.context = .yes ∧
      e.sameSubject check_f19cabe5c762_41.subject = .yes ∧
      ∀ v ∈ check_f19cabe5c762_41.verbs, e.measure v check_f19cabe5c762_41.subject = .yes) ∧
    review check_f19cabe5c762_41 {e with outcome := f} = ((review check_f19cabe5c762_41 e).1, f check_f19cabe5c762_41.subject) :=
  ⟨recorded_iff check_f19cabe5c762_41 e, outcome_independent check_f19cabe5c762_41 e f⟩
example : tests check_f19cabe5c762_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第四十三条（节选）　建立与数据相关的知识产权保护机制，依法保护数据收集、存储、加工、使用等活动中形成的知识产权，健全与数据相关的知识产权交易规范，促进与数据相关的知识产权价值实现。
地方治理明确措施的记录
-/
def check_62f02681b3e1_43 : Rule :=
  ⟨"建立与数据相关的知识产权保护机制，依法", ["保护"], "数据收集、存储、加工、使用等活动中形成的知识产权"⟩
theorem rule_62f02681b3e1_43 (e : Evidence) (f : String → Fact) :
    ((review check_62f02681b3e1_43 e).1 = .recorded ↔
      check_62f02681b3e1_43.verbs ≠ [] ∧ e.scope check_62f02681b3e1_43.context = .yes ∧
      e.sameSubject check_62f02681b3e1_43.subject = .yes ∧
      ∀ v ∈ check_62f02681b3e1_43.verbs, e.measure v check_62f02681b3e1_43.subject = .yes) ∧
    review check_62f02681b3e1_43 {e with outcome := f} = ((review check_62f02681b3e1_43 e).1, f check_62f02681b3e1_43.subject) :=
  ⟨recorded_iff check_62f02681b3e1_43 e, outcome_independent check_62f02681b3e1_43 e f⟩
example : tests check_62f02681b3e1_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第七条（节选）　省、设区的市、县（市、区）建立的社会科学普及工作联席会议，研究解决社会科学普及工作中的重大问题，统筹规划、组织协调本行政区域内的社会科学普及工作。
地方治理明确措施的记录
-/
def check_7c737ddaa256_7 : Rule :=
  ⟨"省、设区的市、县（市、区）建立的社会科学普及工作联席会议，研究解决社会科学普及工作中的重大问题，", ["统筹"], "规划、组织协调本行政区域内的社会科学普及工作"⟩
theorem rule_7c737ddaa256_7 (e : Evidence) (f : String → Fact) :
    ((review check_7c737ddaa256_7 e).1 = .recorded ↔
      check_7c737ddaa256_7.verbs ≠ [] ∧ e.scope check_7c737ddaa256_7.context = .yes ∧
      e.sameSubject check_7c737ddaa256_7.subject = .yes ∧
      ∀ v ∈ check_7c737ddaa256_7.verbs, e.measure v check_7c737ddaa256_7.subject = .yes) ∧
    review check_7c737ddaa256_7 {e with outcome := f} = ((review check_7c737ddaa256_7 e).1, f check_7c737ddaa256_7.subject) :=
  ⟨recorded_iff check_7c737ddaa256_7 e, outcome_independent check_7c737ddaa256_7 e f⟩
example : tests check_7c737ddaa256_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三十一条（节选）　省人民政府赋予省产业技术研究院科技体制改革的自主权和探索权，支持其聚焦科学研究到技术转化的关键环节，提升全球创新资源集聚与配置能力，探索创新成果产业化新机制，构建产业技术创新体系和优化创新生态。
鼓励和支持措施的记录
-/
def check_1ee820d50066_31 : Rule :=
  ⟨"省人民政府赋予省产业技术研究院科技体制改革的自主权和探索权，", ["支持"], "其聚焦科学研究到技术转化的关键环节"⟩
theorem rule_1ee820d50066_31 (e : Evidence) (f : String → Fact) :
    ((review check_1ee820d50066_31 e).1 = .recorded ↔
      check_1ee820d50066_31.verbs ≠ [] ∧ e.scope check_1ee820d50066_31.context = .yes ∧
      e.sameSubject check_1ee820d50066_31.subject = .yes ∧
      ∀ v ∈ check_1ee820d50066_31.verbs, e.measure v check_1ee820d50066_31.subject = .yes) ∧
    review check_1ee820d50066_31 {e with outcome := f} = ((review check_1ee820d50066_31 e).1, f check_1ee820d50066_31.subject) :=
  ⟨recorded_iff check_1ee820d50066_31 e, outcome_independent check_1ee820d50066_31 e f⟩
example : tests check_1ee820d50066_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第七条（节选）　每年5月8日世界红十字日所在的周，集中开展红十字博爱周活动。
地方治理明确措施的记录
-/
def check_b65dfe32da79_7 : Rule :=
  ⟨"每年5月8日世界红十字日所在的周，集中", ["开展"], "红十字博爱周活动"⟩
theorem rule_b65dfe32da79_7 (e : Evidence) (f : String → Fact) :
    ((review check_b65dfe32da79_7 e).1 = .recorded ↔
      check_b65dfe32da79_7.verbs ≠ [] ∧ e.scope check_b65dfe32da79_7.context = .yes ∧
      e.sameSubject check_b65dfe32da79_7.subject = .yes ∧
      ∀ v ∈ check_b65dfe32da79_7.verbs, e.measure v check_b65dfe32da79_7.subject = .yes) ∧
    review check_b65dfe32da79_7 {e with outcome := f} = ((review check_b65dfe32da79_7 e).1, f check_b65dfe32da79_7.subject) :=
  ⟨recorded_iff check_b65dfe32da79_7 e, outcome_independent check_b65dfe32da79_7 e f⟩
example : tests check_b65dfe32da79_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第三条（节选）　职业病防治工作坚持预防为主、防治结合的方针，建立用人单位负责、行政机关监管、行业自律、劳动者参与和社会监督的机制，实行分类管理、综合治理。
方针原则的适用记录
-/
def check_c8722aaca1a0_3 : Rule :=
  ⟨"职业病防治工作", ["坚持"], "预防为主、防治结合的方针"⟩
theorem rule_c8722aaca1a0_3 (e : Evidence) (f : String → Fact) :
    ((review check_c8722aaca1a0_3 e).1 = .recorded ↔
      check_c8722aaca1a0_3.verbs ≠ [] ∧ e.scope check_c8722aaca1a0_3.context = .yes ∧
      e.sameSubject check_c8722aaca1a0_3.subject = .yes ∧
      ∀ v ∈ check_c8722aaca1a0_3.verbs, e.measure v check_c8722aaca1a0_3.subject = .yes) ∧
    review check_c8722aaca1a0_3 {e with outcome := f} = ((review check_c8722aaca1a0_3 e).1, f check_c8722aaca1a0_3.subject) :=
  ⟨recorded_iff check_c8722aaca1a0_3 e, outcome_independent check_c8722aaca1a0_3 e f⟩
example : tests check_c8722aaca1a0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十八条（节选）　本省推动与长三角等区域建设软件产业创新联合体，在技术研发、标准制定、产品服务等方面开展深入合作，实施关键核心技术联合攻关、成果互认，完善关键软件产业链，引导软件产业合理布局和集聚发展。
地方治理明确措施的记录
-/
def check_07f71b14e6f5_18 : Rule :=
  ⟨"本省推动与长三角等区域建设软件产业创新联合体，在技术研发、标准制定、产品服务等方面开展深入合作，", ["实施"], "关键核心技术联合攻关、成果互认"⟩
theorem rule_07f71b14e6f5_18 (e : Evidence) (f : String → Fact) :
    ((review check_07f71b14e6f5_18 e).1 = .recorded ↔
      check_07f71b14e6f5_18.verbs ≠ [] ∧ e.scope check_07f71b14e6f5_18.context = .yes ∧
      e.sameSubject check_07f71b14e6f5_18.subject = .yes ∧
      ∀ v ∈ check_07f71b14e6f5_18.verbs, e.measure v check_07f71b14e6f5_18.subject = .yes) ∧
    review check_07f71b14e6f5_18 {e with outcome := f} = ((review check_07f71b14e6f5_18 e).1, f check_07f71b14e6f5_18.subject) :=
  ⟨recorded_iff check_07f71b14e6f5_18 e, outcome_independent check_07f71b14e6f5_18 e f⟩
example : tests check_07f71b14e6f5_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
