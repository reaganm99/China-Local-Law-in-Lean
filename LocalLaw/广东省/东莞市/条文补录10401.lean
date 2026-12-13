import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第九条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_77da23ff9927_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_77da23ff9927_9 (e : Evidence) (f : String → Fact) :
    ((review check_77da23ff9927_9 e).1 = .recorded ↔
      check_77da23ff9927_9.verbs ≠ [] ∧ e.scope check_77da23ff9927_9.context = .yes ∧
      e.sameSubject check_77da23ff9927_9.subject = .yes ∧
      ∀ v ∈ check_77da23ff9927_9.verbs, e.measure v check_77da23ff9927_9.subject = .yes) ∧
    review check_77da23ff9927_9 {e with outcome := f} = ((review check_77da23ff9927_9 e).1, f check_77da23ff9927_9.subject) :=
  ⟨recorded_iff check_77da23ff9927_9 e, outcome_independent check_77da23ff9927_9 e f⟩
example : tests check_77da23ff9927_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第七条（节选）　鼓励金融机构围绕传统产业优化提升、转型企业融资对接、先进技术推广应用等方面，创新并推广绿色金融产品和服务，加强对挥发性有机物污染防治项目的融资支持。
工作措施与目标分列核对
-/
def check_f323c20a92b8_7 : Rule :=
  ⟨"", ["鼓励"], "金融机构围绕传统产业优化提升、转型企业融资对接、先进技术推广应用等方面，创新并推广绿色金融产品和服务，加强对挥发性有机物污染防治项目的融资支持"⟩
theorem rule_f323c20a92b8_7 (e : Evidence) (f : String → Fact) :
    ((review check_f323c20a92b8_7 e).1 = .recorded ↔
      check_f323c20a92b8_7.verbs ≠ [] ∧ e.scope check_f323c20a92b8_7.context = .yes ∧
      e.sameSubject check_f323c20a92b8_7.subject = .yes ∧
      ∀ v ∈ check_f323c20a92b8_7.verbs, e.measure v check_f323c20a92b8_7.subject = .yes) ∧
    review check_f323c20a92b8_7 {e with outcome := f} = ((review check_f323c20a92b8_7 e).1, f check_f323c20a92b8_7.subject) :=
  ⟨recorded_iff check_f323c20a92b8_7 e, outcome_independent check_f323c20a92b8_7 e f⟩
example : tests check_f323c20a92b8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十二条（节选）　提倡公民进行无烟祭祀，鼓励采用鲜花祭祀、网上祭祀等绿色环保的新方式进行祭扫。
工作措施与目标分列核对
-/
def check_c6ed0a405891_22 : Rule :=
  ⟨"", ["提倡"], "公民进行无烟祭祀，鼓励采用鲜花祭祀、网上祭祀等绿色环保的新方式进行祭扫"⟩
theorem rule_c6ed0a405891_22 (e : Evidence) (f : String → Fact) :
    ((review check_c6ed0a405891_22 e).1 = .recorded ↔
      check_c6ed0a405891_22.verbs ≠ [] ∧ e.scope check_c6ed0a405891_22.context = .yes ∧
      e.sameSubject check_c6ed0a405891_22.subject = .yes ∧
      ∀ v ∈ check_c6ed0a405891_22.verbs, e.measure v check_c6ed0a405891_22.subject = .yes) ∧
    review check_c6ed0a405891_22 {e with outcome := f} = ((review check_c6ed0a405891_22 e).1, f check_c6ed0a405891_22.subject) :=
  ⟨recorded_iff check_c6ed0a405891_22 e, outcome_independent check_c6ed0a405891_22 e f⟩
example : tests check_c6ed0a405891_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第五十二条（节选）　鼓励引进社会资本和增加信贷投放，参与支持生态文明建设。
工作措施与目标分列核对
-/
def check_01c1ef5b7e52_52 : Rule :=
  ⟨"", ["鼓励"], "引进社会资本和增加信贷投放，参与支持生态文明建设"⟩
theorem rule_01c1ef5b7e52_52 (e : Evidence) (f : String → Fact) :
    ((review check_01c1ef5b7e52_52 e).1 = .recorded ↔
      check_01c1ef5b7e52_52.verbs ≠ [] ∧ e.scope check_01c1ef5b7e52_52.context = .yes ∧
      e.sameSubject check_01c1ef5b7e52_52.subject = .yes ∧
      ∀ v ∈ check_01c1ef5b7e52_52.verbs, e.measure v check_01c1ef5b7e52_52.subject = .yes) ∧
    review check_01c1ef5b7e52_52 {e with outcome := f} = ((review check_01c1ef5b7e52_52 e).1, f check_01c1ef5b7e52_52.subject) :=
  ⟨recorded_iff check_01c1ef5b7e52_52 e, outcome_independent check_01c1ef5b7e52_52 e f⟩
example : tests check_01c1ef5b7e52_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第三十三条（节选）　市人民政府及其有关部门鼓励和支持依法开展非物质文化遗产代表性项目的国内外合作与交流。
两项措施逐项核对
-/
def check_3dc571c50201_33 : Rule :=
  ⟨"市人民政府及其有关部门", ["鼓励", "支持"], "依法开展非物质文化遗产代表性项目的国内外合作与交流"⟩
theorem rule_3dc571c50201_33 (e : Evidence) (f : String → Fact) :
    ((review check_3dc571c50201_33 e).1 = .recorded ↔
      check_3dc571c50201_33.verbs ≠ [] ∧ e.scope check_3dc571c50201_33.context = .yes ∧
      e.sameSubject check_3dc571c50201_33.subject = .yes ∧
      ∀ v ∈ check_3dc571c50201_33.verbs, e.measure v check_3dc571c50201_33.subject = .yes) ∧
    review check_3dc571c50201_33 {e with outcome := f} = ((review check_3dc571c50201_33 e).1, f check_3dc571c50201_33.subject) :=
  ⟨recorded_iff check_3dc571c50201_33 e, outcome_independent check_3dc571c50201_33 e f⟩
example : tests check_3dc571c50201_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第五条（节选）　本市依法实行河长制，分级分段组织领导辖区内饮用水源水质保护工作。
工作措施与目标分列核对
-/
def check_9e981f3d65a4_5 : Rule :=
  ⟨"本市依法", ["实行"], "河长制，分级分段组织领导辖区内饮用水源水质保护工作"⟩
theorem rule_9e981f3d65a4_5 (e : Evidence) (f : String → Fact) :
    ((review check_9e981f3d65a4_5 e).1 = .recorded ↔
      check_9e981f3d65a4_5.verbs ≠ [] ∧ e.scope check_9e981f3d65a4_5.context = .yes ∧
      e.sameSubject check_9e981f3d65a4_5.subject = .yes ∧
      ∀ v ∈ check_9e981f3d65a4_5.verbs, e.measure v check_9e981f3d65a4_5.subject = .yes) ∧
    review check_9e981f3d65a4_5 {e with outcome := f} = ((review check_9e981f3d65a4_5 e).1, f check_9e981f3d65a4_5.subject) :=
  ⟨recorded_iff check_9e981f3d65a4_5 e, outcome_independent check_9e981f3d65a4_5 e f⟩
example : tests check_9e981f3d65a4_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
