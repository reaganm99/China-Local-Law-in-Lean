import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十条（节选）　在城市、镇规划区内，居民新建、扩建、改建、翻建私有住房，应当报街道办事处或乡（镇）人民政府审查，
首项明确行为的履行义务
-/
def check_a3a759068a4b_30 : Rule :=
  ⟨"在城市、镇规划区内，居民新建、扩建、改建、翻建私有住房，", "本分句依上下文确定的适用主体", "", "报街道办事处或乡（镇）人民政府审查", .duty⟩
theorem rule_a3a759068a4b_30 (e : Evidence) :
    review check_a3a759068a4b_30 e = outcome check_a3a759068a4b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3a759068a4b_30.context = .yes ∧ e.party check_a3a759068a4b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3a759068a4b_30.action = .yes ∧ qualification check_a3a759068a4b_30 e = .yes :=
  review_iff check_a3a759068a4b_30 e
example : tests check_a3a759068a4b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十五条（节选）　城市轨道交通经营单位应当建立信息发布制度，
首项明确行为的履行义务
-/
def check_cbeff2c52096_55 : Rule :=
  ⟨"本条适用范围与共同条件", "城市轨道交通经营单位", "", "建立信息发布制度", .duty⟩
theorem rule_cbeff2c52096_55 (e : Evidence) :
    review check_cbeff2c52096_55 e = outcome check_cbeff2c52096_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbeff2c52096_55.context = .yes ∧ e.party check_cbeff2c52096_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbeff2c52096_55.action = .yes ∧ qualification check_cbeff2c52096_55 e = .yes :=
  review_iff check_cbeff2c52096_55 e
example : tests check_cbeff2c52096_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十三条（节选）　市、县（区）人民政府农业农村主管部门应当指导农业生产者科学使用化肥和农药，
首项明确行为的履行义务
-/
def check_a9d4d3f23301_13 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府农业农村主管部门", "", "指导农业生产者科学使用化肥和农药", .duty⟩
theorem rule_a9d4d3f23301_13 (e : Evidence) :
    review check_a9d4d3f23301_13 e = outcome check_a9d4d3f23301_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d4d3f23301_13.context = .yes ∧ e.party check_a9d4d3f23301_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d4d3f23301_13.action = .yes ∧ qualification check_a9d4d3f23301_13 e = .yes :=
  review_iff check_a9d4d3f23301_13 e
example : tests check_a9d4d3f23301_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立健全合理配置区域创新资源的统筹协调机构，
首项明确行为的履行义务
-/
def check_9bd25fc7e989_30 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "建立健全合理配置区域创新资源的统筹协调机构", .duty⟩
theorem rule_9bd25fc7e989_30 (e : Evidence) :
    review check_9bd25fc7e989_30 e = outcome check_9bd25fc7e989_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bd25fc7e989_30.context = .yes ∧ e.party check_9bd25fc7e989_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bd25fc7e989_30.action = .yes ∧ qualification check_9bd25fc7e989_30 e = .yes :=
  review_iff check_9bd25fc7e989_30 e
example : tests check_9bd25fc7e989_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第十一条（节选）　确需进行工程建设的，应当符合隋唐洛阳城遗址保护规划，
首项明确行为的履行义务
-/
def check_8c0e0afa0314_11 : Rule :=
  ⟨"确需进行工程建设的，", "本分句依上下文确定的适用主体", "", "符合隋唐洛阳城遗址保护规划", .duty⟩
theorem rule_8c0e0afa0314_11 (e : Evidence) :
    review check_8c0e0afa0314_11 e = outcome check_8c0e0afa0314_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c0e0afa0314_11.context = .yes ∧ e.party check_8c0e0afa0314_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c0e0afa0314_11.action = .yes ∧ qualification check_8c0e0afa0314_11 e = .yes :=
  review_iff check_8c0e0afa0314_11 e
example : tests check_8c0e0afa0314_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十八条（节选）　在供热期间，热经营企业应当保证居民热用户符合设计规范标准的卧室、起居室（厅）室温，
首项明确行为的履行义务
-/
def check_1a591a385af0_28 : Rule :=
  ⟨"在供热期间", "热经营企业", "", "保证居民热用户符合设计规范标准的卧室、起居室（厅）室温", .duty⟩
theorem rule_1a591a385af0_28 (e : Evidence) :
    review check_1a591a385af0_28 e = outcome check_1a591a385af0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a591a385af0_28.context = .yes ∧ e.party check_1a591a385af0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a591a385af0_28.action = .yes ∧ qualification check_1a591a385af0_28 e = .yes :=
  review_iff check_1a591a385af0_28 e
example : tests check_1a591a385af0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第十一条（节选）　举行集会、游行、示威必须按照批准的事项进行，
首项明确行为的履行义务
-/
def check_75a7336ad78d_11 : Rule :=
  ⟨"举行集会、游行、示威", "本分句依上下文确定的适用主体", "", "按照批准的事项进行", .duty⟩
theorem rule_75a7336ad78d_11 (e : Evidence) :
    review check_75a7336ad78d_11 e = outcome check_75a7336ad78d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_75a7336ad78d_11.context = .yes ∧ e.party check_75a7336ad78d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75a7336ad78d_11.action = .yes ∧ qualification check_75a7336ad78d_11 e = .yes :=
  review_iff check_75a7336ad78d_11 e
example : tests check_75a7336ad78d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
