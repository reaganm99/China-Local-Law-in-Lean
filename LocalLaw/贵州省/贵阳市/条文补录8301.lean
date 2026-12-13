import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第一条（节选）　为了加强和规范人民调解工作，及时化解民间纠纷，促进社会和谐稳定，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_619a5241e8c3_1 : Rule :=
  ⟨"加强和规范人民调解工作，及时化解民间纠纷，促进社会和谐稳定", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_619a5241e8c3_1 (e : Point → Fact) :
    review check_619a5241e8c3_1 e = .consistent ↔
    e (.aim check_619a5241e8c3_1.purpose) = .yes ∧ e (.localFacts check_619a5241e8c3_1.locality) = .yes ∧
    (∀ s ∈ check_619a5241e8c3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_619a5241e8c3_1.general, e (.general s) = .yes) :=
  consistent_iff check_619a5241e8c3_1 e
example : tests check_619a5241e8c3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第一条（节选）　为了加强住房租赁管理，规范租赁行为，保障人身财产安全，促进住房租赁市场健康发展，根据《中华人民共和国民法典》、《中华人民共和国城市房地产管理法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ced654bb83db_1 : Rule :=
  ⟨"加强住房租赁管理，规范租赁行为，保障人身财产安全，促进住房租赁市场健康发展", ["中华人民共和国民法典", "中华人民共和国城市房地产管理法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_ced654bb83db_1 (e : Point → Fact) :
    review check_ced654bb83db_1 e = .consistent ↔
    e (.aim check_ced654bb83db_1.purpose) = .yes ∧ e (.localFacts check_ced654bb83db_1.locality) = .yes ∧
    (∀ s ∈ check_ced654bb83db_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ced654bb83db_1.general, e (.general s) = .yes) :=
  consistent_iff check_ced654bb83db_1 e
example : tests check_ced654bb83db_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第一条（节选）　为了科学制定城乡规划，加强城乡规划管理，建设生态文明城市，促进经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_134f0ac6503e_1 : Rule :=
  ⟨"科学制定城乡规划，加强城乡规划管理，建设生态文明城市，促进经济社会全面协调可持续发展", ["中华人民共和国城乡规划法"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_134f0ac6503e_1 (e : Point → Fact) :
    review check_134f0ac6503e_1 e = .consistent ↔
    e (.aim check_134f0ac6503e_1.purpose) = .yes ∧ e (.localFacts check_134f0ac6503e_1.locality) = .yes ∧
    (∀ s ∈ check_134f0ac6503e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_134f0ac6503e_1.general, e (.general s) = .yes) :=
  consistent_iff check_134f0ac6503e_1 e
example : tests check_134f0ac6503e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第一条（节选）　为了加强城镇养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护市容环境卫生和社会公共秩序，建设文明和谐城市，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_36189ff49cb2_1 : Rule :=
  ⟨"加强城镇养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护市容环境卫生和社会公共秩序，建设文明和谐城市", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_36189ff49cb2_1 (e : Point → Fact) :
    review check_36189ff49cb2_1 e = .consistent ↔
    e (.aim check_36189ff49cb2_1.purpose) = .yes ∧ e (.localFacts check_36189ff49cb2_1.locality) = .yes ∧
    (∀ s ∈ check_36189ff49cb2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_36189ff49cb2_1.general, e (.general s) = .yes) :=
  consistent_iff check_36189ff49cb2_1 e
example : tests check_36189ff49cb2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，弘扬知行合一、协力争先的贵阳城市精神，引导和促进文明行为，提升城市文明水平，推进文明城市建设，根据《贵州省文明行为促进条例》以及有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_25bb6aea62f4_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬知行合一、协力争先的贵阳城市精神，引导和促进文明行为，提升城市文明水平，推进文明城市建设", ["贵州省文明行为促进条例"], some "以及有关法律、法规的规定", "结合本市实际"⟩
theorem rule_25bb6aea62f4_1 (e : Point → Fact) :
    review check_25bb6aea62f4_1 e = .consistent ↔
    e (.aim check_25bb6aea62f4_1.purpose) = .yes ∧ e (.localFacts check_25bb6aea62f4_1.locality) = .yes ∧
    (∀ s ∈ check_25bb6aea62f4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_25bb6aea62f4_1.general, e (.general s) = .yes) :=
  consistent_iff check_25bb6aea62f4_1 e
example : tests check_25bb6aea62f4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第一条（节选）　为了加强政府投资项目管理，规范政府投资行为，提高投资效益，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_de214a59729b_1 : Rule :=
  ⟨"加强政府投资项目管理，规范政府投资行为，提高投资效益", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_de214a59729b_1 (e : Point → Fact) :
    review check_de214a59729b_1 e = .consistent ↔
    e (.aim check_de214a59729b_1.purpose) = .yes ∧ e (.localFacts check_de214a59729b_1.locality) = .yes ∧
    (∀ s ∈ check_de214a59729b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_de214a59729b_1.general, e (.general s) = .yes) :=
  consistent_iff check_de214a59729b_1 e
example : tests check_de214a59729b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第一条（节选）　为了加强档案管理，有效地收集、整理、保护和利用档案，为经济建设和社会发展服务，根据《中华人民共和国档案法》、《贵州省档案条例》和有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_aeb66d2ed47f_1 : Rule :=
  ⟨"加强档案管理，有效地收集、整理、保护和利用档案，为经济建设和社会发展服务", ["中华人民共和国档案法", "贵州省档案条例"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_aeb66d2ed47f_1 (e : Point → Fact) :
    review check_aeb66d2ed47f_1 e = .consistent ↔
    e (.aim check_aeb66d2ed47f_1.purpose) = .yes ∧ e (.localFacts check_aeb66d2ed47f_1.locality) = .yes ∧
    (∀ s ∈ check_aeb66d2ed47f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aeb66d2ed47f_1.general, e (.general s) = .yes) :=
  consistent_iff check_aeb66d2ed47f_1 e
example : tests check_aeb66d2ed47f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第一条（节选）　为了维护残疾人的合法权益，根据《中华人民共和国残疾人保障法》等法律、法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_064d3b7bbd89_1 : Rule :=
  ⟨"维护残疾人的合法权益", ["中华人民共和国残疾人保障法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_064d3b7bbd89_1 (e : Point → Fact) :
    review check_064d3b7bbd89_1 e = .consistent ↔
    e (.aim check_064d3b7bbd89_1.purpose) = .yes ∧ e (.localFacts check_064d3b7bbd89_1.locality) = .yes ∧
    (∀ s ∈ check_064d3b7bbd89_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_064d3b7bbd89_1.general, e (.general s) = .yes) :=
  consistent_iff check_064d3b7bbd89_1 e
example : tests check_064d3b7bbd89_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第一条（节选）　为了加强民用建筑节能管理，降低民用建筑能源消耗，提高能源利用效率，根据《中华人民共和国节约能源法》、《民用建筑节能条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_83ead596ad44_1 : Rule :=
  ⟨"加强民用建筑节能管理，降低民用建筑能源消耗，提高能源利用效率", ["中华人民共和国节约能源法", "民用建筑节能条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_83ead596ad44_1 (e : Point → Fact) :
    review check_83ead596ad44_1 e = .consistent ↔
    e (.aim check_83ead596ad44_1.purpose) = .yes ∧ e (.localFacts check_83ead596ad44_1.locality) = .yes ∧
    (∀ s ∈ check_83ead596ad44_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_83ead596ad44_1.general, e (.general s) = .yes) :=
  consistent_iff check_83ead596ad44_1 e
example : tests check_83ead596ad44_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第一条（节选）　为了规范社区戒毒、社区康复工作，帮助吸毒人员戒除毒瘾、恢复健康、融入社会，维护社会秩序，促进社会建设，根据《中华人民共和国禁毒法》《戒毒条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_454554ce01c4_1 : Rule :=
  ⟨"规范社区戒毒、社区康复工作，帮助吸毒人员戒除毒瘾、恢复健康、融入社会，维护社会秩序，促进社会建设", ["中华人民共和国禁毒法", "戒毒条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_454554ce01c4_1 (e : Point → Fact) :
    review check_454554ce01c4_1 e = .consistent ↔
    e (.aim check_454554ce01c4_1.purpose) = .yes ∧ e (.localFacts check_454554ce01c4_1.locality) = .yes ∧
    (∀ s ∈ check_454554ce01c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_454554ce01c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_454554ce01c4_1 e
example : tests check_454554ce01c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第一条（节选）　为了打造面向全国的算力保障基地，提升算力服务能力，促进算力产业高质量发展，发展新质生产力，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3df7a14eb5b1_1 : Rule :=
  ⟨"打造面向全国的算力保障基地，提升算力服务能力，促进算力产业高质量发展，发展新质生产力", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3df7a14eb5b1_1 (e : Point → Fact) :
    review check_3df7a14eb5b1_1 e = .consistent ↔
    e (.aim check_3df7a14eb5b1_1.purpose) = .yes ∧ e (.localFacts check_3df7a14eb5b1_1.locality) = .yes ∧
    (∀ s ∈ check_3df7a14eb5b1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3df7a14eb5b1_1.general, e (.general s) = .yes) :=
  consistent_iff check_3df7a14eb5b1_1 e
example : tests check_3df7a14eb5b1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第一条（节选）　为了有效制止和查处违法建设，规范城乡建设管理秩序，根据《中华人民共和国城乡规划法》等法律、法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_00a22f5ba829_1 : Rule :=
  ⟨"有效制止和查处违法建设，规范城乡建设管理秩序", ["中华人民共和国城乡规划法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_00a22f5ba829_1 (e : Point → Fact) :
    review check_00a22f5ba829_1 e = .consistent ↔
    e (.aim check_00a22f5ba829_1.purpose) = .yes ∧ e (.localFacts check_00a22f5ba829_1.locality) = .yes ∧
    (∀ s ∈ check_00a22f5ba829_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_00a22f5ba829_1.general, e (.general s) = .yes) :=
  consistent_iff check_00a22f5ba829_1 e
example : tests check_00a22f5ba829_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
