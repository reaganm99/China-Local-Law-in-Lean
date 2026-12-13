import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本实施办法。
专门事项的工作原则与地方行动
-/
def check_c8f68368cb0a_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本实施办法"⟩
theorem rule_c8f68368cb0a_2 (e : Evidence) (f : String → Fact) :
    ((review check_c8f68368cb0a_2 e).1 = .recorded ↔
      check_c8f68368cb0a_2.verbs ≠ [] ∧ e.scope check_c8f68368cb0a_2.context = .yes ∧
      e.sameSubject check_c8f68368cb0a_2.subject = .yes ∧
      ∀ v ∈ check_c8f68368cb0a_2.verbs, e.measure v check_c8f68368cb0a_2.subject = .yes) ∧
    review check_c8f68368cb0a_2 {e with outcome := f} = ((review check_c8f68368cb0a_2 e).1, f check_c8f68368cb0a_2.subject) :=
  ⟨recorded_iff check_c8f68368cb0a_2 e, outcome_independent check_c8f68368cb0a_2 e f⟩
example : tests check_c8f68368cb0a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第十一条（节选）　乡、民族乡、镇人民代表大会主席团的工作接受县级人大常委会的指导。
专门事项的工作原则与地方行动
-/
def check_f551fca05c1d_11 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团的工作", ["接受"], "县级人大常委会的指导"⟩
theorem rule_f551fca05c1d_11 (e : Evidence) (f : String → Fact) :
    ((review check_f551fca05c1d_11 e).1 = .recorded ↔
      check_f551fca05c1d_11.verbs ≠ [] ∧ e.scope check_f551fca05c1d_11.context = .yes ∧
      e.sameSubject check_f551fca05c1d_11.subject = .yes ∧
      ∀ v ∈ check_f551fca05c1d_11.verbs, e.measure v check_f551fca05c1d_11.subject = .yes) ∧
    review check_f551fca05c1d_11 {e with outcome := f} = ((review check_f551fca05c1d_11 e).1, f check_f551fca05c1d_11.subject) :=
  ⟨recorded_iff check_f551fca05c1d_11 e, outcome_independent check_f551fca05c1d_11 e f⟩
example : tests check_f551fca05c1d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十条（节选）　各级供销合作社依法行使本社社有资产占有、使用、收益和处分的权利。
专门事项的工作原则与地方行动
-/
def check_cb02cc99a150_30 : Rule :=
  ⟨"各级供销合作社依法", ["行使"], "本社社有资产占有、使用、收益和处分的权利"⟩
theorem rule_cb02cc99a150_30 (e : Evidence) (f : String → Fact) :
    ((review check_cb02cc99a150_30 e).1 = .recorded ↔
      check_cb02cc99a150_30.verbs ≠ [] ∧ e.scope check_cb02cc99a150_30.context = .yes ∧
      e.sameSubject check_cb02cc99a150_30.subject = .yes ∧
      ∀ v ∈ check_cb02cc99a150_30.verbs, e.measure v check_cb02cc99a150_30.subject = .yes) ∧
    review check_cb02cc99a150_30 {e with outcome := f} = ((review check_cb02cc99a150_30 e).1, f check_cb02cc99a150_30.subject) :=
  ⟨recorded_iff check_cb02cc99a150_30 e, outcome_independent check_cb02cc99a150_30 e f⟩
example : tests check_cb02cc99a150_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第三条（节选）　促进社会发展和进步的其他社会公益事业。
专门事项的工作原则与地方行动
-/
def check_98f9dab39c31_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "社会发展和进步的其他社会公益事业"⟩
theorem rule_98f9dab39c31_3 (e : Evidence) (f : String → Fact) :
    ((review check_98f9dab39c31_3 e).1 = .recorded ↔
      check_98f9dab39c31_3.verbs ≠ [] ∧ e.scope check_98f9dab39c31_3.context = .yes ∧
      e.sameSubject check_98f9dab39c31_3.subject = .yes ∧
      ∀ v ∈ check_98f9dab39c31_3.verbs, e.measure v check_98f9dab39c31_3.subject = .yes) ∧
    review check_98f9dab39c31_3 {e with outcome := f} = ((review check_98f9dab39c31_3 e).1, f check_98f9dab39c31_3.subject) :=
  ⟨recorded_iff check_98f9dab39c31_3 e, outcome_independent check_98f9dab39c31_3 e f⟩
example : tests check_98f9dab39c31_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第六条（节选）　县级以上地方人民政府公安机关负责本行政区域内射钉器材的公共安全管理工作，监督落实射钉器材流向信息登记，依法查处相关违法犯罪行为。
专门事项的工作原则与地方行动
-/
def check_2ec83db58aa3_6 : Rule :=
  ⟨"县级以上地方人民政府公安机关", ["负责"], "本行政区域内射钉器材的公共安全管理工作，监督落实射钉器材流向信息登记，依法查处相关违法犯罪行为"⟩
theorem rule_2ec83db58aa3_6 (e : Evidence) (f : String → Fact) :
    ((review check_2ec83db58aa3_6 e).1 = .recorded ↔
      check_2ec83db58aa3_6.verbs ≠ [] ∧ e.scope check_2ec83db58aa3_6.context = .yes ∧
      e.sameSubject check_2ec83db58aa3_6.subject = .yes ∧
      ∀ v ∈ check_2ec83db58aa3_6.verbs, e.measure v check_2ec83db58aa3_6.subject = .yes) ∧
    review check_2ec83db58aa3_6 {e with outcome := f} = ((review check_2ec83db58aa3_6 e).1, f check_2ec83db58aa3_6.subject) :=
  ⟨recorded_iff check_2ec83db58aa3_6 e, outcome_independent check_2ec83db58aa3_6 e f⟩
example : tests check_2ec83db58aa3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第七条（节选）　森林、林木、林地经营单位和个人承担其经营区域内的森林防火责任。
专门事项的工作原则与地方行动
-/
def check_b96fa3783d71_7 : Rule :=
  ⟨"森林、林木、林地经营单位和个人", ["承担"], "其经营区域内的森林防火责任"⟩
theorem rule_b96fa3783d71_7 (e : Evidence) (f : String → Fact) :
    ((review check_b96fa3783d71_7 e).1 = .recorded ↔
      check_b96fa3783d71_7.verbs ≠ [] ∧ e.scope check_b96fa3783d71_7.context = .yes ∧
      e.sameSubject check_b96fa3783d71_7.subject = .yes ∧
      ∀ v ∈ check_b96fa3783d71_7.verbs, e.measure v check_b96fa3783d71_7.subject = .yes) ∧
    review check_b96fa3783d71_7 {e with outcome := f} = ((review check_b96fa3783d71_7 e).1, f check_b96fa3783d71_7.subject) :=
  ⟨recorded_iff check_b96fa3783d71_7 e, outcome_independent check_b96fa3783d71_7 e f⟩
example : tests check_b96fa3783d71_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十一条（节选）　监事会依法对理事会、常务理事会、执行委员会执行相关法律法规、规章制度和开展工作等情况进行监督。
专门事项的工作原则与地方行动
-/
def check_1228c84fcc44_11 : Rule :=
  ⟨"监事会依法对理事会、常务理事会、执行委员会", ["执行"], "相关法律法规、规章制度和开展工作等情况进行监督"⟩
theorem rule_1228c84fcc44_11 (e : Evidence) (f : String → Fact) :
    ((review check_1228c84fcc44_11 e).1 = .recorded ↔
      check_1228c84fcc44_11.verbs ≠ [] ∧ e.scope check_1228c84fcc44_11.context = .yes ∧
      e.sameSubject check_1228c84fcc44_11.subject = .yes ∧
      ∀ v ∈ check_1228c84fcc44_11.verbs, e.measure v check_1228c84fcc44_11.subject = .yes) ∧
    review check_1228c84fcc44_11 {e with outcome := f} = ((review check_1228c84fcc44_11 e).1, f check_1228c84fcc44_11.subject) :=
  ⟨recorded_iff check_1228c84fcc44_11 e, outcome_independent check_1228c84fcc44_11 e f⟩
example : tests check_1228c84fcc44_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十九条（节选）　监督行政执法公示制度落实情况，主要包括行政执法实施主体、执法人员、职责权限、执法依据、实施程序、监督方式和救济渠道等行政执法信息向社会公开情况；
专门事项的工作原则与地方行动
-/
def check_1f564556526d_19 : Rule :=
  ⟨"监督行政执法公示制度", ["落实"], "情况，主要包括行政执法实施主体、执法人员、职责权限、执法依据、实施程序、监督方式和救济渠道等行政执法信息向社会公开情况"⟩
theorem rule_1f564556526d_19 (e : Evidence) (f : String → Fact) :
    ((review check_1f564556526d_19 e).1 = .recorded ↔
      check_1f564556526d_19.verbs ≠ [] ∧ e.scope check_1f564556526d_19.context = .yes ∧
      e.sameSubject check_1f564556526d_19.subject = .yes ∧
      ∀ v ∈ check_1f564556526d_19.verbs, e.measure v check_1f564556526d_19.subject = .yes) ∧
    review check_1f564556526d_19 {e with outcome := f} = ((review check_1f564556526d_19 e).1, f check_1f564556526d_19.subject) :=
  ⟨recorded_iff check_1f564556526d_19 e, outcome_independent check_1f564556526d_19 e f⟩
example : tests check_1f564556526d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十二条（节选）　监督行政裁量权基准制度落实情况，主要包括制定、完善、公示和执行行政执法裁量权基准等情况。
专门事项的工作原则与地方行动
-/
def check_1f564556526d_22 : Rule :=
  ⟨"监督行政裁量权基准制度", ["落实"], "情况，主要包括制定、完善、公示和执行行政执法裁量权基准等情况"⟩
theorem rule_1f564556526d_22 (e : Evidence) (f : String → Fact) :
    ((review check_1f564556526d_22 e).1 = .recorded ↔
      check_1f564556526d_22.verbs ≠ [] ∧ e.scope check_1f564556526d_22.context = .yes ∧
      e.sameSubject check_1f564556526d_22.subject = .yes ∧
      ∀ v ∈ check_1f564556526d_22.verbs, e.measure v check_1f564556526d_22.subject = .yes) ∧
    review check_1f564556526d_22 {e with outcome := f} = ((review check_1f564556526d_22 e).1, f check_1f564556526d_22.subject) :=
  ⟨recorded_iff check_1f564556526d_22 e, outcome_independent check_1f564556526d_22 e f⟩
example : tests check_1f564556526d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
