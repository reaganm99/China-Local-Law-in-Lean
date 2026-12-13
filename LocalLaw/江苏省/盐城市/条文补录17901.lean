import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府部门监管、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_4fa7f10b09c5_3 : Rule :=
  ⟨"养犬管理", ["实行"], "养犬人自律、政府部门监管、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_4fa7f10b09c5_3 (e : Evidence) (f : String → Fact) :
    ((review check_4fa7f10b09c5_3 e).1 = .recorded ↔
      check_4fa7f10b09c5_3.verbs ≠ [] ∧ e.scope check_4fa7f10b09c5_3.context = .yes ∧
      e.sameSubject check_4fa7f10b09c5_3.subject = .yes ∧
      ∀ v ∈ check_4fa7f10b09c5_3.verbs, e.measure v check_4fa7f10b09c5_3.subject = .yes) ∧
    review check_4fa7f10b09c5_3 {e with outcome := f} = ((review check_4fa7f10b09c5_3 e).1, f check_4fa7f10b09c5_3.subject) :=
  ⟨recorded_iff check_4fa7f10b09c5_3 e, outcome_independent check_4fa7f10b09c5_3 e f⟩
example : tests check_4fa7f10b09c5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十六条（节选）　在老年人患病住院治疗期间，鼓励用人单位给予其子女以及其他依法负有赡养、扶养义务的人员一定时间的护理照料假，支持其进行护理照料。
制度和政策行动的记录与成效分核
-/
def check_b2f8fe3a0bd9_66 : Rule :=
  ⟨"在老年人患病住院治疗期间，", ["鼓励"], "用人单位给予其子女以及其他依法负有赡养、扶养义务的人员一定时间的护理照料假，支持其进行护理照料"⟩
theorem rule_b2f8fe3a0bd9_66 (e : Evidence) (f : String → Fact) :
    ((review check_b2f8fe3a0bd9_66 e).1 = .recorded ↔
      check_b2f8fe3a0bd9_66.verbs ≠ [] ∧ e.scope check_b2f8fe3a0bd9_66.context = .yes ∧
      e.sameSubject check_b2f8fe3a0bd9_66.subject = .yes ∧
      ∀ v ∈ check_b2f8fe3a0bd9_66.verbs, e.measure v check_b2f8fe3a0bd9_66.subject = .yes) ∧
    review check_b2f8fe3a0bd9_66 {e with outcome := f} = ((review check_b2f8fe3a0bd9_66 e).1, f check_b2f8fe3a0bd9_66.subject) :=
  ⟨recorded_iff check_b2f8fe3a0bd9_66 e, outcome_independent check_b2f8fe3a0bd9_66 e f⟩
example : tests check_b2f8fe3a0bd9_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十四条（节选）　鼓励发展以秸秆为基料的食用菌生产、秸秆育苗等产业。
制度和政策行动的记录与成效分核
-/
def check_d2944538e56a_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展以秸秆为基料的食用菌生产、秸秆育苗等产业"⟩
theorem rule_d2944538e56a_14 (e : Evidence) (f : String → Fact) :
    ((review check_d2944538e56a_14 e).1 = .recorded ↔
      check_d2944538e56a_14.verbs ≠ [] ∧ e.scope check_d2944538e56a_14.context = .yes ∧
      e.sameSubject check_d2944538e56a_14.subject = .yes ∧
      ∀ v ∈ check_d2944538e56a_14.verbs, e.measure v check_d2944538e56a_14.subject = .yes) ∧
    review check_d2944538e56a_14 {e with outcome := f} = ((review check_d2944538e56a_14 e).1, f check_d2944538e56a_14.subject) :=
  ⟨recorded_iff check_d2944538e56a_14 e, outcome_independent check_d2944538e56a_14 e f⟩
example : tests check_d2944538e56a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第三十五条（节选）　加强公共安全文明宣传，及时查处违法行为，支持有关部门依法查处其他不文明行为。
制度和政策行动的记录与成效分核
-/
def check_cee220edd7db_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "公共安全文明宣传，及时查处违法行为，支持有关部门依法查处其他不文明行为"⟩
theorem rule_cee220edd7db_35 (e : Evidence) (f : String → Fact) :
    ((review check_cee220edd7db_35 e).1 = .recorded ↔
      check_cee220edd7db_35.verbs ≠ [] ∧ e.scope check_cee220edd7db_35.context = .yes ∧
      e.sameSubject check_cee220edd7db_35.subject = .yes ∧
      ∀ v ∈ check_cee220edd7db_35.verbs, e.measure v check_cee220edd7db_35.subject = .yes) ∧
    review check_cee220edd7db_35 {e with outcome := f} = ((review check_cee220edd7db_35 e).1, f check_cee220edd7db_35.subject) :=
  ⟨recorded_iff check_cee220edd7db_35 e, outcome_independent check_cee220edd7db_35 e f⟩
example : tests check_cee220edd7db_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十五条（节选）　发挥淮河出海门户优势，完善海上交通运输体系，推动多式联运，拓展外贸货运航线，发展船舶经纪、跨境电商等新业态，推进海洋交通运输业发展。
制度和政策行动的记录与成效分核
-/
def check_a50627bafb6b_15 : Rule :=
  ⟨"发挥淮河出海门户优势，", ["完善"], "海上交通运输体系，推动多式联运，拓展外贸货运航线，发展船舶经纪、跨境电商等新业态，推进海洋交通运输业发展"⟩
theorem rule_a50627bafb6b_15 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_15 e).1 = .recorded ↔
      check_a50627bafb6b_15.verbs ≠ [] ∧ e.scope check_a50627bafb6b_15.context = .yes ∧
      e.sameSubject check_a50627bafb6b_15.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_15.verbs, e.measure v check_a50627bafb6b_15.subject = .yes) ∧
    review check_a50627bafb6b_15 {e with outcome := f} = ((review check_a50627bafb6b_15 e).1, f check_a50627bafb6b_15.subject) :=
  ⟨recorded_iff check_a50627bafb6b_15 e, outcome_independent check_a50627bafb6b_15 e f⟩
example : tests check_a50627bafb6b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十七条（节选）　放大世界自然遗产和国际湿地城市品牌效应，挖掘湿地旅游资源，开发特色旅游线路和产品，提升沿海旅游服务设施能级，加快发展“康养+旅游”、“渔业+旅游”、“海上风电+旅游”等多产业融合业态。
制度和政策行动的记录与成效分核
-/
def check_a50627bafb6b_17 : Rule :=
  ⟨"放大世界自然遗产和国际湿地城市品牌效应，挖掘湿地旅游资源，开发特色旅游线路和产品，提升沿海旅游服务设施能级，", ["加快"], "发展“康养+旅游”、“渔业+旅游”、“海上风电+旅游”等多产业融合业态"⟩
theorem rule_a50627bafb6b_17 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_17 e).1 = .recorded ↔
      check_a50627bafb6b_17.verbs ≠ [] ∧ e.scope check_a50627bafb6b_17.context = .yes ∧
      e.sameSubject check_a50627bafb6b_17.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_17.verbs, e.measure v check_a50627bafb6b_17.subject = .yes) ∧
    review check_a50627bafb6b_17 {e with outcome := f} = ((review check_a50627bafb6b_17 e).1, f check_a50627bafb6b_17.subject) :=
  ⟨recorded_iff check_a50627bafb6b_17 e, outcome_independent check_a50627bafb6b_17 e f⟩
example : tests check_a50627bafb6b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十二条（节选）　对污染海洋环境、破坏海洋生态，给国家造成重大损失的行为，支持检察机关、符合法律规定的社会组织依法提起诉讼。
制度和政策行动的记录与成效分核
-/
def check_a50627bafb6b_32 : Rule :=
  ⟨"对污染海洋环境、破坏海洋生态，给国家造成重大损失的行为，", ["支持"], "检察机关、符合法律规定的社会组织依法提起诉讼"⟩
theorem rule_a50627bafb6b_32 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_32 e).1 = .recorded ↔
      check_a50627bafb6b_32.verbs ≠ [] ∧ e.scope check_a50627bafb6b_32.context = .yes ∧
      e.sameSubject check_a50627bafb6b_32.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_32.verbs, e.measure v check_a50627bafb6b_32.subject = .yes) ∧
    review check_a50627bafb6b_32 {e with outcome := f} = ((review check_a50627bafb6b_32 e).1, f check_a50627bafb6b_32.subject) :=
  ⟨recorded_iff check_a50627bafb6b_32 e, outcome_independent check_a50627bafb6b_32 e f⟩
example : tests check_a50627bafb6b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
