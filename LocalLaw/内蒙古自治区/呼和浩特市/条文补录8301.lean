import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第一条（节选）　为使呼和浩特市人民代表大会常务委员会议事制度化、规范化，更好地行使法律赋予的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合市人民代表大会常务委员会的工作实际，制定本规则。
制定目的与具名依据核对
-/
def check_225dcff0277c_1 : Rule :=
  ⟨"使呼和浩特市人民代表大会常务委员会议事制度化、规范化，更好地行使法律赋予的职权", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合市人民代表大会常务委员会的工作实际"⟩
theorem rule_225dcff0277c_1 (e : Point → Fact) :
    review check_225dcff0277c_1 e = .consistent ↔
    e (.aim check_225dcff0277c_1.purpose) = .yes ∧ e (.localFacts check_225dcff0277c_1.locality) = .yes ∧
    (∀ s ∈ check_225dcff0277c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_225dcff0277c_1.general, e (.general s) = .yes) :=
  consistent_iff check_225dcff0277c_1 e
example : tests check_225dcff0277c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第一条（节选）　为了深入开展全民义务植树运动，加快国土绿化进程，保护和改善生态环境，促进经济和社会的可持续发展，依据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8b889ea7ac66_1 : Rule :=
  ⟨"深入开展全民义务植树运动，加快国土绿化进程，保护和改善生态环境，促进经济和社会的可持续发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8b889ea7ac66_1 (e : Point → Fact) :
    review check_8b889ea7ac66_1 e = .consistent ↔
    e (.aim check_8b889ea7ac66_1.purpose) = .yes ∧ e (.localFacts check_8b889ea7ac66_1.locality) = .yes ∧
    (∀ s ∈ check_8b889ea7ac66_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8b889ea7ac66_1.general, e (.general s) = .yes) :=
  consistent_iff check_8b889ea7ac66_1 e
example : tests check_8b889ea7ac66_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第一条（节选）　为加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护市容环境卫生和公共秩序，建设文明和谐城市，根据有关法律法规的规定，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_56534298c201_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护市容环境卫生和公共秩序，建设文明和谐城市", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_56534298c201_1 (e : Point → Fact) :
    review check_56534298c201_1 e = .consistent ↔
    e (.aim check_56534298c201_1.purpose) = .yes ∧ e (.localFacts check_56534298c201_1.locality) = .yes ∧
    (∀ s ∈ check_56534298c201_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_56534298c201_1.general, e (.general s) = .yes) :=
  consistent_iff check_56534298c201_1 e
example : tests check_56534298c201_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第一条（节选）　为加强基本菜田保护，稳定基本菜田面积，保障蔬菜基本供给，根据《中华人民共和国农业法》、《中华民共和国土地管理法》、《基本农田保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e87c20c9ba9e_1 : Rule :=
  ⟨"加强基本菜田保护，稳定基本菜田面积，保障蔬菜基本供给", ["中华人民共和国农业法", "中华民共和国土地管理法", "基本农田保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_e87c20c9ba9e_1 (e : Point → Fact) :
    review check_e87c20c9ba9e_1 e = .consistent ↔
    e (.aim check_e87c20c9ba9e_1.purpose) = .yes ∧ e (.localFacts check_e87c20c9ba9e_1.locality) = .yes ∧
    (∀ s ∈ check_e87c20c9ba9e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e87c20c9ba9e_1.general, e (.general s) = .yes) :=
  consistent_iff check_e87c20c9ba9e_1 e
example : tests check_e87c20c9ba9e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和社会文明水平，推动城乡精神文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_693b3424b1c4_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和社会文明水平，推动城乡精神文明建设", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_693b3424b1c4_1 (e : Point → Fact) :
    review check_693b3424b1c4_1 e = .consistent ↔
    e (.aim check_693b3424b1c4_1.purpose) = .yes ∧ e (.localFacts check_693b3424b1c4_1.locality) = .yes ∧
    (∀ s ∈ check_693b3424b1c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_693b3424b1c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_693b3424b1c4_1 e
example : tests check_693b3424b1c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
