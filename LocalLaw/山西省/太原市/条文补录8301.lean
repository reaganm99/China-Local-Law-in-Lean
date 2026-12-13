import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第一条（节选）　为了保障和规范市人民代表大会常务委员会依法讨论、决定本行政区域内重大事项，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他法律、法规的有关规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_946038493011_1 : Rule :=
  ⟨"保障和规范市人民代表大会常务委员会依法讨论、决定本行政区域内重大事项", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和其他法律、法规的有关规定", "结合本市实际"⟩
theorem rule_946038493011_1 (e : Point → Fact) :
    review check_946038493011_1 e = .consistent ↔
    e (.aim check_946038493011_1.purpose) = .yes ∧ e (.localFacts check_946038493011_1.locality) = .yes ∧
    (∀ s ∈ check_946038493011_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_946038493011_1.general, e (.general s) = .yes) :=
  consistent_iff check_946038493011_1 e
example : tests check_946038493011_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第一条（节选）　为净化和保护教育环境，保障中小学生健康成长，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》，结合我市实际，制定本办法。
制定目的与具名依据核对
-/
def check_4a7065597de8_1 : Rule :=
  ⟨"净化和保护教育环境，保障中小学生健康成长", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], none, "结合我市实际"⟩
theorem rule_4a7065597de8_1 (e : Point → Fact) :
    review check_4a7065597de8_1 e = .consistent ↔
    e (.aim check_4a7065597de8_1.purpose) = .yes ∧ e (.localFacts check_4a7065597de8_1.locality) = .yes ∧
    (∀ s ∈ check_4a7065597de8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a7065597de8_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a7065597de8_1 e
example : tests check_4a7065597de8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护公共秩序和市容环境卫生，建设文明和谐城市，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8d9d6755b5dc_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护公共秩序和市容环境卫生，建设文明和谐城市", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_8d9d6755b5dc_1 (e : Point → Fact) :
    review check_8d9d6755b5dc_1 e = .consistent ↔
    e (.aim check_8d9d6755b5dc_1.purpose) = .yes ∧ e (.localFacts check_8d9d6755b5dc_1.locality) = .yes ∧
    (∀ s ∈ check_8d9d6755b5dc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d9d6755b5dc_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d9d6755b5dc_1 e
example : tests check_8d9d6755b5dc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第一条（节选）　为了保护环境，改善生态，综合利用资源，促进新型墙体材料健康发展，根据《中华人民共和国循环经济促进法》以及其他有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fa05841297a5_1 : Rule :=
  ⟨"保护环境，改善生态，综合利用资源，促进新型墙体材料健康发展", ["中华人民共和国循环经济促进法"], some "以及其他有关法律、法规的规定", "结合本市实际"⟩
theorem rule_fa05841297a5_1 (e : Point → Fact) :
    review check_fa05841297a5_1 e = .consistent ↔
    e (.aim check_fa05841297a5_1.purpose) = .yes ∧ e (.localFacts check_fa05841297a5_1.locality) = .yes ∧
    (∀ s ∈ check_fa05841297a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fa05841297a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_fa05841297a5_1 e
example : tests check_fa05841297a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第一条（节选）　为了提高社区治理水平，推进城乡社区治理体系和治理能力现代化，促进社会和谐稳定，全面提升城乡文明程度和市民文明素质，打造治理有序、正气充盈、文明和谐的首善之区，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d8e921adfebe_1 : Rule :=
  ⟨"提高社区治理水平，推进城乡社区治理体系和治理能力现代化，促进社会和谐稳定，全面提升城乡文明程度和市民文明素质，打造治理有序、正气充盈、文明和谐的首善之区", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_d8e921adfebe_1 (e : Point → Fact) :
    review check_d8e921adfebe_1 e = .consistent ↔
    e (.aim check_d8e921adfebe_1.purpose) = .yes ∧ e (.localFacts check_d8e921adfebe_1.locality) = .yes ∧
    (∀ s ∈ check_d8e921adfebe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d8e921adfebe_1.general, e (.general s) = .yes) :=
  consistent_iff check_d8e921adfebe_1 e
example : tests check_d8e921adfebe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第一条（节选）　为了加强城市地下管网管理，合理利用地下空间资源，保障城市地下管网的有序建设和安全运行，完善城市功能，美化城市环境，提升城市承载能力，推进海绵城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_95e8e9156565_1 : Rule :=
  ⟨"加强城市地下管网管理，合理利用地下空间资源，保障城市地下管网的有序建设和安全运行，完善城市功能，美化城市环境，提升城市承载能力，推进海绵城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_95e8e9156565_1 (e : Point → Fact) :
    review check_95e8e9156565_1 e = .consistent ↔
    e (.aim check_95e8e9156565_1.purpose) = .yes ∧ e (.localFacts check_95e8e9156565_1.locality) = .yes ∧
    (∀ s ∈ check_95e8e9156565_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_95e8e9156565_1.general, e (.general s) = .yes) :=
  consistent_iff check_95e8e9156565_1 e
example : tests check_95e8e9156565_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第一条（节选）　为了规范房地产交易行为，保护房地产交易当事人的合法权益，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》、《山西省城市房地产交易管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e25811167d23_1 : Rule :=
  ⟨"规范房地产交易行为，保护房地产交易当事人的合法权益，促进房地产业的健康发展", ["中华人民共和国城市房地产管理法", "山西省城市房地产交易管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_e25811167d23_1 (e : Point → Fact) :
    review check_e25811167d23_1 e = .consistent ↔
    e (.aim check_e25811167d23_1.purpose) = .yes ∧ e (.localFacts check_e25811167d23_1.locality) = .yes ∧
    (∀ s ∈ check_e25811167d23_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e25811167d23_1.general, e (.general s) = .yes) :=
  consistent_iff check_e25811167d23_1 e
example : tests check_e25811167d23_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第一条（节选）　为了发展城市绿化事业，保护和改善生态环境，建设整洁、优美、宜居的现代化城市，再现锦绣太原城盛景，推进高质量发展，增强太原的吸引力、影响力，促进生态文明建设，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c2ddfae5d921_1 : Rule :=
  ⟨"发展城市绿化事业，保护和改善生态环境，建设整洁、优美、宜居的现代化城市，再现锦绣太原城盛景，推进高质量发展，增强太原的吸引力、影响力，促进生态文明建设", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_c2ddfae5d921_1 (e : Point → Fact) :
    review check_c2ddfae5d921_1 e = .consistent ↔
    e (.aim check_c2ddfae5d921_1.purpose) = .yes ∧ e (.localFacts check_c2ddfae5d921_1.locality) = .yes ∧
    (∀ s ∈ check_c2ddfae5d921_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c2ddfae5d921_1.general, e (.general s) = .yes) :=
  consistent_iff check_c2ddfae5d921_1 e
example : tests check_c2ddfae5d921_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第一条（节选）　为了引导和规范公民文明行为，培育和践行社会主义核心价值观，弘扬中华传统美德，提升社会文明水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d817394c7037_1 : Rule :=
  ⟨"引导和规范公民文明行为，培育和践行社会主义核心价值观，弘扬中华传统美德，提升社会文明水平", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_d817394c7037_1 (e : Point → Fact) :
    review check_d817394c7037_1 e = .consistent ↔
    e (.aim check_d817394c7037_1.purpose) = .yes ∧ e (.localFacts check_d817394c7037_1.locality) = .yes ∧
    (∀ s ∈ check_d817394c7037_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d817394c7037_1.general, e (.general s) = .yes) :=
  consistent_iff check_d817394c7037_1 e
example : tests check_d817394c7037_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》、《山西省残疾人保障条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5adcd3d18e69_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "山西省残疾人保障条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_5adcd3d18e69_1 (e : Point → Fact) :
    review check_5adcd3d18e69_1 e = .consistent ↔
    e (.aim check_5adcd3d18e69_1.purpose) = .yes ∧ e (.localFacts check_5adcd3d18e69_1.locality) = .yes ∧
    (∀ s ∈ check_5adcd3d18e69_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5adcd3d18e69_1.general, e (.general s) = .yes) :=
  consistent_iff check_5adcd3d18e69_1 e
example : tests check_5adcd3d18e69_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第一条（节选）　为实现科技资源开放共享，提高科技资源使用效率，降低科技创新成本，增强自主创新能力，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1e83094b3ac4_1 : Rule :=
  ⟨"实现科技资源开放共享，提高科技资源使用效率，降低科技创新成本，增强自主创新能力", [], some "有关法律法规规定", "结合本市实际"⟩
theorem rule_1e83094b3ac4_1 (e : Point → Fact) :
    review check_1e83094b3ac4_1 e = .consistent ↔
    e (.aim check_1e83094b3ac4_1.purpose) = .yes ∧ e (.localFacts check_1e83094b3ac4_1.locality) = .yes ∧
    (∀ s ∈ check_1e83094b3ac4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1e83094b3ac4_1.general, e (.general s) = .yes) :=
  consistent_iff check_1e83094b3ac4_1 e
example : tests check_1e83094b3ac4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第一条（节选）　为创新发展模式，促进绿色转型，建设资源节约型、环境友好型社会，促进经济社会全面协调可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_85861e3d6f3a_1 : Rule :=
  ⟨"创新发展模式，促进绿色转型，建设资源节约型、环境友好型社会，促进经济社会全面协调可持续发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_85861e3d6f3a_1 (e : Point → Fact) :
    review check_85861e3d6f3a_1 e = .consistent ↔
    e (.aim check_85861e3d6f3a_1.purpose) = .yes ∧ e (.localFacts check_85861e3d6f3a_1.locality) = .yes ∧
    (∀ s ∈ check_85861e3d6f3a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_85861e3d6f3a_1.general, e (.general s) = .yes) :=
  consistent_iff check_85861e3d6f3a_1 e
example : tests check_85861e3d6f3a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第一条（节选）　为了规范财政投资评审行为，加强财政投资评审管理，提高财政资金使用效益，根据《中华人民共和国预算法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e3a1147da111_1 : Rule :=
  ⟨"规范财政投资评审行为，加强财政投资评审管理，提高财政资金使用效益", ["中华人民共和国预算法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_e3a1147da111_1 (e : Point → Fact) :
    review check_e3a1147da111_1 e = .consistent ↔
    e (.aim check_e3a1147da111_1.purpose) = .yes ∧ e (.localFacts check_e3a1147da111_1.locality) = .yes ∧
    (∀ s ∈ check_e3a1147da111_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e3a1147da111_1.general, e (.general s) = .yes) :=
  consistent_iff check_e3a1147da111_1 e
example : tests check_e3a1147da111_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
