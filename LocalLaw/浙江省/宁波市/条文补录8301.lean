import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第一条（节选）　为加快宁波保税区的发展，扩大对外开放，促进对外贸易和经济技术合作，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c92b2b524862_1 : Rule :=
  ⟨"加快宁波保税区的发展，扩大对外开放，促进对外贸易和经济技术合作", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c92b2b524862_1 (e : Point → Fact) :
    review check_c92b2b524862_1 e = .consistent ↔
    e (.aim check_c92b2b524862_1.purpose) = .yes ∧ e (.localFacts check_c92b2b524862_1.locality) = .yes ∧
    (∀ s ∈ check_c92b2b524862_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c92b2b524862_1.general, e (.general s) = .yes) :=
  consistent_iff check_c92b2b524862_1 e
example : tests check_c92b2b524862_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第一条（节选）　为了完善人民调解制度，规范人民调解活动，及时化解民间纠纷，促进社会和谐稳定，根据《中华人民共和国人民调解法》，结合本市实际，制定本条例。
制定目的与具名依据核对
-/
def check_059b6c9e0ed7_1 : Rule :=
  ⟨"完善人民调解制度，规范人民调解活动，及时化解民间纠纷，促进社会和谐稳定", ["中华人民共和国人民调解法"], none, "结合本市实际"⟩
theorem rule_059b6c9e0ed7_1 (e : Point → Fact) :
    review check_059b6c9e0ed7_1 e = .consistent ↔
    e (.aim check_059b6c9e0ed7_1.purpose) = .yes ∧ e (.localFacts check_059b6c9e0ed7_1.locality) = .yes ∧
    (∀ s ∈ check_059b6c9e0ed7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_059b6c9e0ed7_1.general, e (.general s) = .yes) :=
  consistent_iff check_059b6c9e0ed7_1 e
example : tests check_059b6c9e0ed7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公众健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7b35da58f37a_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公众健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7b35da58f37a_1 (e : Point → Fact) :
    review check_7b35da58f37a_1 e = .consistent ↔
    e (.aim check_7b35da58f37a_1.purpose) = .yes ∧ e (.localFacts check_7b35da58f37a_1.locality) = .yes ∧
    (∀ s ∈ check_7b35da58f37a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7b35da58f37a_1.general, e (.general s) = .yes) :=
  consistent_iff check_7b35da58f37a_1 e
example : tests check_7b35da58f37a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第一条（节选）　为了促进出租汽车客运行业健康稳定发展，规范出租汽车客运市场秩序和营运行为，提高服务质量，维护出租汽车乘客、经营者和驾驶员的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3235b669d0ec_1 : Rule :=
  ⟨"促进出租汽车客运行业健康稳定发展，规范出租汽车客运市场秩序和营运行为，提高服务质量，维护出租汽车乘客、经营者和驾驶员的合法权益", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3235b669d0ec_1 (e : Point → Fact) :
    review check_3235b669d0ec_1 e = .consistent ↔
    e (.aim check_3235b669d0ec_1.purpose) = .yes ∧ e (.localFacts check_3235b669d0ec_1.locality) = .yes ∧
    (∀ s ∈ check_3235b669d0ec_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3235b669d0ec_1.general, e (.general s) = .yes) :=
  consistent_iff check_3235b669d0ec_1 e
example : tests check_3235b669d0ec_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第一条（节选）　为了规范征收集体所有土地房屋补偿行为，维护被补偿人合法权益，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》、《浙江省土地管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1c9aab94460e_1 : Rule :=
  ⟨"规范征收集体所有土地房屋补偿行为，维护被补偿人合法权益", ["中华人民共和国土地管理法", "中华人民共和国土地管理法实施条例", "浙江省土地管理条例"], some "和其他有关法律、法规", "结合本市实际"⟩
theorem rule_1c9aab94460e_1 (e : Point → Fact) :
    review check_1c9aab94460e_1 e = .consistent ↔
    e (.aim check_1c9aab94460e_1.purpose) = .yes ∧ e (.localFacts check_1c9aab94460e_1.locality) = .yes ∧
    (∀ s ∈ check_1c9aab94460e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c9aab94460e_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c9aab94460e_1 e
example : tests check_1c9aab94460e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第一条（节选）　为了有效保护和合理利用慈城古县城，根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8d7238f19493_1 : Rule :=
  ⟨"有效保护和合理利用慈城古县城", ["中华人民共和国文物保护法", "历史文化名城名镇名村保护条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_8d7238f19493_1 (e : Point → Fact) :
    review check_8d7238f19493_1 e = .consistent ↔
    e (.aim check_8d7238f19493_1.purpose) = .yes ∧ e (.localFacts check_8d7238f19493_1.locality) = .yes ∧
    (∀ s ∈ check_8d7238f19493_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d7238f19493_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d7238f19493_1 e
example : tests check_8d7238f19493_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第一条（节选）　为了引导和规范文明行为，培育和践行社会主义核心价值观，提升新时代公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c76c2ac3b521_1 : Rule :=
  ⟨"引导和规范文明行为，培育和践行社会主义核心价值观，提升新时代公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c76c2ac3b521_1 (e : Point → Fact) :
    review check_c76c2ac3b521_1 e = .consistent ↔
    e (.aim check_c76c2ac3b521_1.purpose) = .yes ∧ e (.localFacts check_c76c2ac3b521_1.locality) = .yes ∧
    (∀ s ∈ check_c76c2ac3b521_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c76c2ac3b521_1.general, e (.general s) = .yes) :=
  consistent_iff check_c76c2ac3b521_1 e
example : tests check_c76c2ac3b521_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第一条（节选）　为加强对文物的保护和管理，根据《中华人民共和国文物保护法》、《浙江省文物保护管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0620c51a80d2_1 : Rule :=
  ⟨"加强对文物的保护和管理", ["中华人民共和国文物保护法", "浙江省文物保护管理条例"], some "和其他有关法律、法规的规定", "结合本市实际"⟩
theorem rule_0620c51a80d2_1 (e : Point → Fact) :
    review check_0620c51a80d2_1 e = .consistent ↔
    e (.aim check_0620c51a80d2_1.purpose) = .yes ∧ e (.localFacts check_0620c51a80d2_1.locality) = .yes ∧
    (∀ s ∈ check_0620c51a80d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0620c51a80d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_0620c51a80d2_1 e
example : tests check_0620c51a80d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第一条（节选）　为了加强档案工作，有效地保护和利用档案，为国民经济和社会发展服务，根据《中华人民共和国档案法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3cae32e0732e_1 : Rule :=
  ⟨"加强档案工作，有效地保护和利用档案，为国民经济和社会发展服务", ["中华人民共和国档案法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_3cae32e0732e_1 (e : Point → Fact) :
    review check_3cae32e0732e_1 e = .consistent ↔
    e (.aim check_3cae32e0732e_1.purpose) = .yes ∧ e (.localFacts check_3cae32e0732e_1.locality) = .yes ∧
    (∀ s ∈ check_3cae32e0732e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3cae32e0732e_1.general, e (.general s) = .yes) :=
  consistent_iff check_3cae32e0732e_1 e
example : tests check_3cae32e0732e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第一条（节选）　为了及时有效化解矛盾纠纷，保障人民群众合法权益，提高市域社会治理能力，维护社会和谐稳定，根据《中华人民共和国人民调解法》《浙江省平安建设条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0e4e72e7324c_1 : Rule :=
  ⟨"及时有效化解矛盾纠纷，保障人民群众合法权益，提高市域社会治理能力，维护社会和谐稳定", ["中华人民共和国人民调解法", "浙江省平安建设条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0e4e72e7324c_1 (e : Point → Fact) :
    review check_0e4e72e7324c_1 e = .consistent ↔
    e (.aim check_0e4e72e7324c_1.purpose) = .yes ∧ e (.localFacts check_0e4e72e7324c_1.locality) = .yes ∧
    (∀ s ∈ check_0e4e72e7324c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0e4e72e7324c_1.general, e (.general s) = .yes) :=
  consistent_iff check_0e4e72e7324c_1 e
example : tests check_0e4e72e7324c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第一条（节选）　为了促进职业院校与企业的合作，培养高素质劳动者和高技能人才，增强职业教育服务经济和社会发展的能力，根据《中华人民共和国职业教育法》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e16403980e23_1 : Rule :=
  ⟨"促进职业院校与企业的合作，培养高素质劳动者和高技能人才，增强职业教育服务经济和社会发展的能力", ["中华人民共和国职业教育法"], some "和其他有关法律、法规", "结合本市实际"⟩
theorem rule_e16403980e23_1 (e : Point → Fact) :
    review check_e16403980e23_1 e = .consistent ↔
    e (.aim check_e16403980e23_1.purpose) = .yes ∧ e (.localFacts check_e16403980e23_1.locality) = .yes ∧
    (∀ s ∈ check_e16403980e23_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e16403980e23_1.general, e (.general s) = .yes) :=
  consistent_iff check_e16403980e23_1 e
example : tests check_e16403980e23_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第一条（节选）　为保障和促进宁波杭州湾新区经济社会发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_434b2668630b_1 : Rule :=
  ⟨"保障和促进宁波杭州湾新区经济社会发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_434b2668630b_1 (e : Point → Fact) :
    review check_434b2668630b_1 e = .consistent ↔
    e (.aim check_434b2668630b_1.purpose) = .yes ∧ e (.localFacts check_434b2668630b_1.locality) = .yes ∧
    (∀ s ∈ check_434b2668630b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_434b2668630b_1.general, e (.general s) = .yes) :=
  consistent_iff check_434b2668630b_1 e
example : tests check_434b2668630b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
