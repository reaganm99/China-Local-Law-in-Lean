import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第一条（节选）　为了加强传统村落的保护与利用，维护传统村落风貌，传承优秀历史文化，推进乡村振兴，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《四川省传统村落保护条例》等法律、法规，结合甘孜藏族自治州(以下简称自治州)实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1a9fd1a0ccfc_1 : Rule :=
  ⟨["加强传统村落的保护与利用", "维护传统村落风貌", "传承优秀历史文化", "推进乡村振兴"], some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《四川省传统村落保护条例》等法律、法规", some "结合甘孜藏族自治州(以下简称自治州)实际"⟩
theorem rule_1a9fd1a0ccfc_1 (e : Review) :
    linked check_1a9fd1a0ccfc_1 e = true ↔ e.sameVersion = true ∧ check_1a9fd1a0ccfc_1.goals ≠ [] ∧
      (∀ g ∈ check_1a9fd1a0ccfc_1.goals, e.supported g = true) ∧
      (∀ s, check_1a9fd1a0ccfc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1a9fd1a0ccfc_1.background = some s → e.identified s = true) :=
  linked_iff check_1a9fd1a0ccfc_1 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，引导和促进文明行为，提升公民文明素养和社会文明程度，根据宪法和有关法律法规，结合甘孜藏族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dbdef0fec394_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "铸牢中华民族共同体意识", "引导和促进文明行为", "提升公民文明素养和社会文明程度"], some "根据宪法和有关法律法规", some "结合甘孜藏族自治州（以下简称自治州）实际"⟩
theorem rule_dbdef0fec394_1 (e : Review) :
    linked check_dbdef0fec394_1 e = true ↔ e.sameVersion = true ∧ check_dbdef0fec394_1.goals ≠ [] ∧
      (∀ g ∈ check_dbdef0fec394_1.goals, e.supported g = true) ∧
      (∀ s, check_dbdef0fec394_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dbdef0fec394_1.background = some s → e.identified s = true) :=
  linked_iff check_dbdef0fec394_1 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水水源安全，维护公众健康，根据《中华人民共和国水污染防治法》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《四川省饮用水水源保护管理条例》等法律、法规，结合甘孜藏族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_723ccc214c44_1 : Rule :=
  ⟨["加强饮用水水源保护", "保障饮用水水源安全", "维护公众健康"], some "根据《中华人民共和国水污染防治法》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《四川省饮用水水源保护管理条例》等法律、法规", some "结合甘孜藏族自治州（以下简称自治州）实际"⟩
theorem rule_723ccc214c44_1 (e : Review) :
    linked check_723ccc214c44_1 e = true ↔ e.sameVersion = true ∧ check_723ccc214c44_1.goals ≠ [] ∧
      (∀ g ∈ check_723ccc214c44_1.goals, e.supported g = true) ∧
      (∀ s, check_723ccc214c44_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_723ccc214c44_1.background = some s → e.identified s = true) :=
  linked_iff check_723ccc214c44_1 e
set_option maxRecDepth 4096 in
example : tests check_723ccc214c44_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
