import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，保持市容环境卫生，推进文明城市建设，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b4d157941a6c_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，保持市容环境卫生，推进文明城市建设", [], some "有关法律法规规定", "结合本市实际"⟩
theorem rule_b4d157941a6c_1 (e : Point → Fact) :
    review check_b4d157941a6c_1 e = .consistent ↔
    e (.aim check_b4d157941a6c_1.purpose) = .yes ∧ e (.localFacts check_b4d157941a6c_1.locality) = .yes ∧
    (∀ s ∈ check_b4d157941a6c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b4d157941a6c_1.general, e (.general s) = .yes) :=
  consistent_iff check_b4d157941a6c_1 e
example : tests check_b4d157941a6c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第一条（节选）　为了加强本市历史文化名城保护，传承优秀历史文化遗产，延续邢台城市历史和文脉，促进城市建设与历史文化保护协调发展，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_30d470be526d_1 : Rule :=
  ⟨"加强本市历史文化名城保护，传承优秀历史文化遗产，延续邢台城市历史和文脉，促进城市建设与历史文化保护协调发展", ["中华人民共和国城乡规划法", "中华人民共和国文物保护法", "历史文化名城名镇名村保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_30d470be526d_1 (e : Point → Fact) :
    review check_30d470be526d_1 e = .consistent ↔
    e (.aim check_30d470be526d_1.purpose) = .yes ∧ e (.localFacts check_30d470be526d_1.locality) = .yes ∧
    (∀ s ∈ check_30d470be526d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30d470be526d_1.general, e (.general s) = .yes) :=
  consistent_iff check_30d470be526d_1 e
example : tests check_30d470be526d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第一条（节选）　为了规范供热用热行为，节约能源、减少大气污染，促进城市供热事业可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_80c65d310abd_1 : Rule :=
  ⟨"规范供热用热行为，节约能源、减少大气污染，促进城市供热事业可持续发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_80c65d310abd_1 (e : Point → Fact) :
    review check_80c65d310abd_1 e = .consistent ↔
    e (.aim check_80c65d310abd_1.purpose) = .yes ∧ e (.localFacts check_80c65d310abd_1.locality) = .yes ∧
    (∀ s ∈ check_80c65d310abd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_80c65d310abd_1.general, e (.general s) = .yes) :=
  consistent_iff check_80c65d310abd_1 e
example : tests check_80c65d310abd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》《中华人民共和国未成年人保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_bae0cf870a55_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法", "中华人民共和国未成年人保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_bae0cf870a55_1 (e : Point → Fact) :
    review check_bae0cf870a55_1 e = .consistent ↔
    e (.aim check_bae0cf870a55_1.purpose) = .yes ∧ e (.localFacts check_bae0cf870a55_1.locality) = .yes ∧
    (∀ s ∈ check_bae0cf870a55_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bae0cf870a55_1.general, e (.general s) = .yes) :=
  consistent_iff check_bae0cf870a55_1 e
example : tests check_bae0cf870a55_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
