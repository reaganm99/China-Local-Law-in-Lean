import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十九条（节选）　鼓励符合条件的陶瓷企业、工业园区、工业展示区等开展工业旅游，打造以陶瓷为主题的研学旅游示范基地，开发观赏、体验、科普、展示等陶瓷文化旅游项目，扶持和培育一批陶瓷工业旅游产品，引导陶瓷工业旅游与城市商贸、文创、会展、节庆融合发展。
工作措施与目标分列核对
-/
def check_138f7bc1137a_29 : Rule :=
  ⟨"", ["鼓励"], "符合条件的陶瓷企业、工业园区、工业展示区等开展工业旅游，打造以陶瓷为主题的研学旅游示范基地，开发观赏、体验、科普、展示等陶瓷文化旅游项目，扶持和培育一批陶瓷工业旅游产品，引导陶瓷工业旅游与城市商贸、文创、会展、节庆融合发展"⟩
theorem rule_138f7bc1137a_29 (e : Evidence) (f : String → Fact) :
    ((review check_138f7bc1137a_29 e).1 = .recorded ↔
      check_138f7bc1137a_29.verbs ≠ [] ∧ e.scope check_138f7bc1137a_29.context = .yes ∧
      e.sameSubject check_138f7bc1137a_29.subject = .yes ∧
      ∀ v ∈ check_138f7bc1137a_29.verbs, e.measure v check_138f7bc1137a_29.subject = .yes) ∧
    review check_138f7bc1137a_29 {e with outcome := f} = ((review check_138f7bc1137a_29 e).1, f check_138f7bc1137a_29.subject) :=
  ⟨recorded_iff check_138f7bc1137a_29 e, outcome_independent check_138f7bc1137a_29 e f⟩
example : tests check_138f7bc1137a_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十二条（节选）　鼓励、促进企业与科研单位、高等院校开展技术合作。
两项措施逐项核对
-/
def check_e5b6c16f48c5_22 : Rule :=
  ⟨"", ["鼓励", "促进"], "企业与科研单位、高等院校开展技术合作"⟩
theorem rule_e5b6c16f48c5_22 (e : Evidence) (f : String → Fact) :
    ((review check_e5b6c16f48c5_22 e).1 = .recorded ↔
      check_e5b6c16f48c5_22.verbs ≠ [] ∧ e.scope check_e5b6c16f48c5_22.context = .yes ∧
      e.sameSubject check_e5b6c16f48c5_22.subject = .yes ∧
      ∀ v ∈ check_e5b6c16f48c5_22.verbs, e.measure v check_e5b6c16f48c5_22.subject = .yes) ∧
    review check_e5b6c16f48c5_22 {e with outcome := f} = ((review check_e5b6c16f48c5_22 e).1, f check_e5b6c16f48c5_22.subject) :=
  ⟨recorded_iff check_e5b6c16f48c5_22 e, outcome_independent check_e5b6c16f48c5_22 e f⟩
example : tests check_e5b6c16f48c5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十七条（节选）　鼓励和扶持依托本市自然地理资源，挖掘、开发特色旅游项目和旅游商品。
两项措施逐项核对
-/
def check_7d91180beef9_17 : Rule :=
  ⟨"", ["鼓励", "扶持"], "依托本市自然地理资源，挖掘、开发特色旅游项目和旅游商品"⟩
theorem rule_7d91180beef9_17 (e : Evidence) (f : String → Fact) :
    ((review check_7d91180beef9_17 e).1 = .recorded ↔
      check_7d91180beef9_17.verbs ≠ [] ∧ e.scope check_7d91180beef9_17.context = .yes ∧
      e.sameSubject check_7d91180beef9_17.subject = .yes ∧
      ∀ v ∈ check_7d91180beef9_17.verbs, e.measure v check_7d91180beef9_17.subject = .yes) ∧
    review check_7d91180beef9_17 {e with outcome := f} = ((review check_7d91180beef9_17 e).1, f check_7d91180beef9_17.subject) :=
  ⟨recorded_iff check_7d91180beef9_17 e, outcome_independent check_7d91180beef9_17 e f⟩
example : tests check_7d91180beef9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第二十八条（节选）　鼓励和引导金融机构创新金融产品和服务，对符合条件的港口、航运、物流企业给予信贷、担保、基金投资、保险、租赁等支持。
两项措施逐项核对
-/
def check_931d96bd138a_28 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构创新金融产品和服务，对符合条件的港口、航运、物流企业给予信贷、担保、基金投资、保险、租赁等支持"⟩
theorem rule_931d96bd138a_28 (e : Evidence) (f : String → Fact) :
    ((review check_931d96bd138a_28 e).1 = .recorded ↔
      check_931d96bd138a_28.verbs ≠ [] ∧ e.scope check_931d96bd138a_28.context = .yes ∧
      e.sameSubject check_931d96bd138a_28.subject = .yes ∧
      ∀ v ∈ check_931d96bd138a_28.verbs, e.measure v check_931d96bd138a_28.subject = .yes) ∧
    review check_931d96bd138a_28 {e with outcome := f} = ((review check_931d96bd138a_28 e).1, f check_931d96bd138a_28.subject) :=
  ⟨recorded_iff check_931d96bd138a_28 e, outcome_independent check_931d96bd138a_28 e f⟩
example : tests check_931d96bd138a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十二条（节选）　引导行业协会、商会加强诚信自律，支持新闻媒体开展诚信宣传和舆论监督，鼓励社会公众积极参与诚信建设活动。
工作措施与目标分列核对
-/
def check_a34b40b41280_12 : Rule :=
  ⟨"", ["引导"], "行业协会、商会加强诚信自律，支持新闻媒体开展诚信宣传和舆论监督，鼓励社会公众积极参与诚信建设活动"⟩
theorem rule_a34b40b41280_12 (e : Evidence) (f : String → Fact) :
    ((review check_a34b40b41280_12 e).1 = .recorded ↔
      check_a34b40b41280_12.verbs ≠ [] ∧ e.scope check_a34b40b41280_12.context = .yes ∧
      e.sameSubject check_a34b40b41280_12.subject = .yes ∧
      ∀ v ∈ check_a34b40b41280_12.verbs, e.measure v check_a34b40b41280_12.subject = .yes) ∧
    review check_a34b40b41280_12 {e with outcome := f} = ((review check_a34b40b41280_12 e).1, f check_a34b40b41280_12.subject) :=
  ⟨recorded_iff check_a34b40b41280_12 e, outcome_independent check_a34b40b41280_12 e f⟩
example : tests check_a34b40b41280_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
