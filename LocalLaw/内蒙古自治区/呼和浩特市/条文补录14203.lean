import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四条（节选）　市人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_c55ad1cb84af_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_c55ad1cb84af_4 (e : Evidence) (f : String → Fact) :
    ((review check_c55ad1cb84af_4 e).1 = .recorded ↔
      check_c55ad1cb84af_4.verbs ≠ [] ∧ e.scope check_c55ad1cb84af_4.context = .yes ∧
      e.sameSubject check_c55ad1cb84af_4.subject = .yes ∧
      ∀ v ∈ check_c55ad1cb84af_4.verbs, e.measure v check_c55ad1cb84af_4.subject = .yes) ∧
    review check_c55ad1cb84af_4 {e with outcome := f} = ((review check_c55ad1cb84af_4 e).1, f check_c55ad1cb84af_4.subject) :=
  ⟨recorded_iff check_c55ad1cb84af_4 e, outcome_independent check_c55ad1cb84af_4 e f⟩
example : tests check_c55ad1cb84af_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十一条（节选）　市、旗县区人民政府人力资源和社会保障行政部门推进呼包鄂乌等区域就业公共服务协作，推动实现就业公共服务信息互通、数据共享与业务协同一体化发展，促进人力资源畅通流动。
工作措施与目标分列核对
-/
def check_b867e2a67988_11 : Rule :=
  ⟨"市、旗县区人民政府人力资源和社会保障行政部门", ["推进"], "呼包鄂乌等区域就业公共服务协作，推动实现就业公共服务信息互通、数据共享与业务协同一体化发展，促进人力资源畅通流动"⟩
theorem rule_b867e2a67988_11 (e : Evidence) (f : String → Fact) :
    ((review check_b867e2a67988_11 e).1 = .recorded ↔
      check_b867e2a67988_11.verbs ≠ [] ∧ e.scope check_b867e2a67988_11.context = .yes ∧
      e.sameSubject check_b867e2a67988_11.subject = .yes ∧
      ∀ v ∈ check_b867e2a67988_11.verbs, e.measure v check_b867e2a67988_11.subject = .yes) ∧
    review check_b867e2a67988_11 {e with outcome := f} = ((review check_b867e2a67988_11 e).1, f check_b867e2a67988_11.subject) :=
  ⟨recorded_iff check_b867e2a67988_11 e, outcome_independent check_b867e2a67988_11 e f⟩
example : tests check_b867e2a67988_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十三条（节选）　市、旗县区人民政府大力发展普惠金融，鼓励政府性融资担保机构优化担保服务，引导金融机构扩大普惠金融覆盖面，支持经营主体发展，增加就业岗位。
工作措施与目标分列核对
-/
def check_b867e2a67988_13 : Rule :=
  ⟨"市、旗县区人民政府", ["大力发展"], "普惠金融，鼓励政府性融资担保机构优化担保服务，引导金融机构扩大普惠金融覆盖面，支持经营主体发展，增加就业岗位"⟩
theorem rule_b867e2a67988_13 (e : Evidence) (f : String → Fact) :
    ((review check_b867e2a67988_13 e).1 = .recorded ↔
      check_b867e2a67988_13.verbs ≠ [] ∧ e.scope check_b867e2a67988_13.context = .yes ∧
      e.sameSubject check_b867e2a67988_13.subject = .yes ∧
      ∀ v ∈ check_b867e2a67988_13.verbs, e.measure v check_b867e2a67988_13.subject = .yes) ∧
    review check_b867e2a67988_13 {e with outcome := f} = ((review check_b867e2a67988_13 e).1, f check_b867e2a67988_13.subject) :=
  ⟨recorded_iff check_b867e2a67988_13 e, outcome_independent check_b867e2a67988_13 e f⟩
example : tests check_b867e2a67988_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第八条（节选）　本市建立以企业为主体，以市场为导向，企业同科学技术研究开发机构、高等院校相结合的技术创新体系，发挥企业在技术创新中的主体作用，着力提升企业自主创新能力和核心竞争力。
工作措施与目标分列核对
-/
def check_adc4bb2b4d44_8 : Rule :=
  ⟨"本市", ["建立"], "以企业为主体，以市场为导向，企业同科学技术研究开发机构、高等院校相结合的技术创新体系，发挥企业在技术创新中的主体作用，着力提升企业自主创新能力和核心竞争力"⟩
theorem rule_adc4bb2b4d44_8 (e : Evidence) (f : String → Fact) :
    ((review check_adc4bb2b4d44_8 e).1 = .recorded ↔
      check_adc4bb2b4d44_8.verbs ≠ [] ∧ e.scope check_adc4bb2b4d44_8.context = .yes ∧
      e.sameSubject check_adc4bb2b4d44_8.subject = .yes ∧
      ∀ v ∈ check_adc4bb2b4d44_8.verbs, e.measure v check_adc4bb2b4d44_8.subject = .yes) ∧
    review check_adc4bb2b4d44_8 {e with outcome := f} = ((review check_adc4bb2b4d44_8 e).1, f check_adc4bb2b4d44_8.subject) :=
  ⟨recorded_iff check_adc4bb2b4d44_8 e, outcome_independent check_adc4bb2b4d44_8 e f⟩
example : tests check_adc4bb2b4d44_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十二条（节选）　市、旗县区人民政府支持发展科学技术公共服务业，制定政策推进生产力促进中心、技术交易机构、知识产权服务机构和科技企业孵化器等科学技术公共服务机构的建设。
工作措施与目标分列核对
-/
def check_adc4bb2b4d44_12 : Rule :=
  ⟨"市、旗县区人民政府", ["支持"], "发展科学技术公共服务业，制定政策推进生产力促进中心、技术交易机构、知识产权服务机构和科技企业孵化器等科学技术公共服务机构的建设"⟩
theorem rule_adc4bb2b4d44_12 (e : Evidence) (f : String → Fact) :
    ((review check_adc4bb2b4d44_12 e).1 = .recorded ↔
      check_adc4bb2b4d44_12.verbs ≠ [] ∧ e.scope check_adc4bb2b4d44_12.context = .yes ∧
      e.sameSubject check_adc4bb2b4d44_12.subject = .yes ∧
      ∀ v ∈ check_adc4bb2b4d44_12.verbs, e.measure v check_adc4bb2b4d44_12.subject = .yes) ∧
    review check_adc4bb2b4d44_12 {e with outcome := f} = ((review check_adc4bb2b4d44_12 e).1, f check_adc4bb2b4d44_12.subject) :=
  ⟨recorded_iff check_adc4bb2b4d44_12 e, outcome_independent check_adc4bb2b4d44_12 e f⟩
example : tests check_adc4bb2b4d44_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十五条（节选）　鼓励对严格管控类耕地进行改造，采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕等风险管控措施，并给予相应的政策支持。
工作措施与目标分列核对
-/
def check_869544b9b7d2_15 : Rule :=
  ⟨"", ["鼓励"], "对严格管控类耕地进行改造，采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕等风险管控措施，并给予相应的政策支持"⟩
theorem rule_869544b9b7d2_15 (e : Evidence) (f : String → Fact) :
    ((review check_869544b9b7d2_15 e).1 = .recorded ↔
      check_869544b9b7d2_15.verbs ≠ [] ∧ e.scope check_869544b9b7d2_15.context = .yes ∧
      e.sameSubject check_869544b9b7d2_15.subject = .yes ∧
      ∀ v ∈ check_869544b9b7d2_15.verbs, e.measure v check_869544b9b7d2_15.subject = .yes) ∧
    review check_869544b9b7d2_15 {e with outcome := f} = ((review check_869544b9b7d2_15 e).1, f check_869544b9b7d2_15.subject) :=
  ⟨recorded_iff check_869544b9b7d2_15 e, outcome_independent check_869544b9b7d2_15 e f⟩
example : tests check_869544b9b7d2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十四条（节选）　支持开发区创建国家新型工业化产业示范基地，鼓励企业建设新兴产业发展联盟和产业技术创新战略联盟。
工作措施与目标分列核对
-/
def check_0cf026b22bab_34 : Rule :=
  ⟨"", ["支持"], "开发区创建国家新型工业化产业示范基地，鼓励企业建设新兴产业发展联盟和产业技术创新战略联盟"⟩
theorem rule_0cf026b22bab_34 (e : Evidence) (f : String → Fact) :
    ((review check_0cf026b22bab_34 e).1 = .recorded ↔
      check_0cf026b22bab_34.verbs ≠ [] ∧ e.scope check_0cf026b22bab_34.context = .yes ∧
      e.sameSubject check_0cf026b22bab_34.subject = .yes ∧
      ∀ v ∈ check_0cf026b22bab_34.verbs, e.measure v check_0cf026b22bab_34.subject = .yes) ∧
    review check_0cf026b22bab_34 {e with outcome := f} = ((review check_0cf026b22bab_34 e).1, f check_0cf026b22bab_34.subject) :=
  ⟨recorded_iff check_0cf026b22bab_34 e, outcome_independent check_0cf026b22bab_34 e f⟩
example : tests check_0cf026b22bab_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
