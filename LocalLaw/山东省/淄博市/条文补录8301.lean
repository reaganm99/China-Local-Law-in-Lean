import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第一条（节选）　为了规范养犬行为，保障公众人身安全、健康和合法权益，维护社会公共秩序和环境卫生，更好满足人民群众的精神需求，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6b7c0005acd7_1 : Rule :=
  ⟨"规范养犬行为，保障公众人身安全、健康和合法权益，维护社会公共秩序和环境卫生，更好满足人民群众的精神需求", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6b7c0005acd7_1 (e : Point → Fact) :
    review check_6b7c0005acd7_1 e = .consistent ↔
    e (.aim check_6b7c0005acd7_1.purpose) = .yes ∧ e (.localFacts check_6b7c0005acd7_1.locality) = .yes ∧
    (∀ s ∈ check_6b7c0005acd7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b7c0005acd7_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b7c0005acd7_1 e
example : tests check_6b7c0005acd7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第一条（节选）　为了加强城乡建设档案的保护、利用和管理，根据《中华人民共和国档案法》《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_acc2d22a4989_1 : Rule :=
  ⟨"加强城乡建设档案的保护、利用和管理", ["中华人民共和国档案法", "建设工程质量管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_acc2d22a4989_1 (e : Point → Fact) :
    review check_acc2d22a4989_1 e = .consistent ↔
    e (.aim check_acc2d22a4989_1.purpose) = .yes ∧ e (.localFacts check_acc2d22a4989_1.locality) = .yes ∧
    (∀ s ∈ check_acc2d22a4989_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_acc2d22a4989_1.general, e (.general s) = .yes) :=
  consistent_iff check_acc2d22a4989_1 e
example : tests check_acc2d22a4989_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第一条（节选）　为加强户外广告设置管理，保持建筑物外立面整洁完好，创造优美的城市环境，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1c37f3c31ecf_1 : Rule :=
  ⟨"加强户外广告设置管理，保持建筑物外立面整洁完好，创造优美的城市环境", ["中华人民共和国广告法", "城市市容和环境卫生管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_1c37f3c31ecf_1 (e : Point → Fact) :
    review check_1c37f3c31ecf_1 e = .consistent ↔
    e (.aim check_1c37f3c31ecf_1.purpose) = .yes ∧ e (.localFacts check_1c37f3c31ecf_1.locality) = .yes ∧
    (∀ s ∈ check_1c37f3c31ecf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c37f3c31ecf_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c37f3c31ecf_1 e
example : tests check_1c37f3c31ecf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第一条（节选）　为了规范房地产开发经营行为，加强房地产开发经营管理，保障和促进房地产业高质量发展，根据《城市房地产开发经营管理条例》《山东省城市房地产开发经营管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a18af50f8859_1 : Rule :=
  ⟨"规范房地产开发经营行为，加强房地产开发经营管理，保障和促进房地产业高质量发展", ["城市房地产开发经营管理条例", "山东省城市房地产开发经营管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_a18af50f8859_1 (e : Point → Fact) :
    review check_a18af50f8859_1 e = .consistent ↔
    e (.aim check_a18af50f8859_1.purpose) = .yes ∧ e (.localFacts check_a18af50f8859_1.locality) = .yes ∧
    (∀ s ∈ check_a18af50f8859_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a18af50f8859_1.general, e (.general s) = .yes) :=
  consistent_iff check_a18af50f8859_1 e
example : tests check_a18af50f8859_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第一条（节选）　为了发展散装水泥，促进清洁生产，保护环境，节约资源，规范水泥生产、流通和使用行为，根据《中华人民共和国循环经济促进法》《中华人民共和国清洁生产促进法》等法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_a452a06586d9_1 : Rule :=
  ⟨"发展散装水泥，促进清洁生产，保护环境，节约资源，规范水泥生产、流通和使用行为", ["中华人民共和国循环经济促进法", "中华人民共和国清洁生产促进法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_a452a06586d9_1 (e : Point → Fact) :
    review check_a452a06586d9_1 e = .consistent ↔
    e (.aim check_a452a06586d9_1.purpose) = .yes ∧ e (.localFacts check_a452a06586d9_1.locality) = .yes ∧
    (∀ s ∈ check_a452a06586d9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a452a06586d9_1.general, e (.general s) = .yes) :=
  consistent_iff check_a452a06586d9_1 e
example : tests check_a452a06586d9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第一条（节选）　为发展新型墙体材料，加强民用建筑节能管理，降低建筑能耗，提高资源利用效率，根据《中华人民共和国节约能源法》《民用建筑节能条例》《山东省民用建筑节能条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9dc7230bb69a_1 : Rule :=
  ⟨"发展新型墙体材料，加强民用建筑节能管理，降低建筑能耗，提高资源利用效率", ["中华人民共和国节约能源法", "民用建筑节能条例", "山东省民用建筑节能条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_9dc7230bb69a_1 (e : Point → Fact) :
    review check_9dc7230bb69a_1 e = .consistent ↔
    e (.aim check_9dc7230bb69a_1.purpose) = .yes ∧ e (.localFacts check_9dc7230bb69a_1.locality) = .yes ∧
    (∀ s ∈ check_9dc7230bb69a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9dc7230bb69a_1.general, e (.general s) = .yes) :=
  consistent_iff check_9dc7230bb69a_1 e
example : tests check_9dc7230bb69a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第一条（节选）　为了加强烟草专卖管理，规范烟草专卖品的生产、经营行为，维护消费者的合法权益，根据《中华人民共和国烟草专卖法》《中华人民共和国烟草专卖法实施条例》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_15b5ac0d291c_1 : Rule :=
  ⟨"加强烟草专卖管理，规范烟草专卖品的生产、经营行为，维护消费者的合法权益", ["中华人民共和国烟草专卖法", "中华人民共和国烟草专卖法实施条例"], none, "结合本市实际"⟩
theorem rule_15b5ac0d291c_1 (e : Point → Fact) :
    review check_15b5ac0d291c_1 e = .consistent ↔
    e (.aim check_15b5ac0d291c_1.purpose) = .yes ∧ e (.localFacts check_15b5ac0d291c_1.locality) = .yes ∧
    (∀ s ∈ check_15b5ac0d291c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_15b5ac0d291c_1.general, e (.general s) = .yes) :=
  consistent_iff check_15b5ac0d291c_1 e
example : tests check_15b5ac0d291c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第一条（节选）　为了鼓励在本市经济社会发展和对外交流合作等方面做出突出贡献的人士，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_e51f296a882d_1 : Rule :=
  ⟨"鼓励在本市经济社会发展和对外交流合作等方面做出突出贡献的人士", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合本市实际"⟩
theorem rule_e51f296a882d_1 (e : Point → Fact) :
    review check_e51f296a882d_1 e = .consistent ↔
    e (.aim check_e51f296a882d_1.purpose) = .yes ∧ e (.localFacts check_e51f296a882d_1.locality) = .yes ∧
    (∀ s ∈ check_e51f296a882d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e51f296a882d_1.general, e (.general s) = .yes) :=
  consistent_iff check_e51f296a882d_1 e
example : tests check_e51f296a882d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

end LocalLaw.Supplement
