import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第一条（节选）　为了促进大榭岛的开发建设和发展，根据中华人民共和国宪法和有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_aaf19dfc6b17_1 : Rule :=
  ⟨["促进大榭岛的开发建设和发展"], some "根据中华人民共和国宪法和有关法律、法规", none⟩
theorem rule_aaf19dfc6b17_1 (e : Review) :
    linked check_aaf19dfc6b17_1 e = true ↔ e.sameVersion = true ∧ check_aaf19dfc6b17_1.goals ≠ [] ∧
      (∀ g ∈ check_aaf19dfc6b17_1.goals, e.supported g = true) ∧
      (∀ s, check_aaf19dfc6b17_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aaf19dfc6b17_1.background = some s → e.identified s = true) :=
  linked_iff check_aaf19dfc6b17_1 e
set_option maxRecDepth 4096 in
example : tests check_aaf19dfc6b17_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与管理，继承优秀历史文化遗产，延续历史文脉，根据国务院《历史文化名城名镇名村保护条例》《浙江省历史文化名城名镇名村保护条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_584f3ba643b1_1 : Rule :=
  ⟨["加强历史文化名城、名镇、名村的保护与管理", "继承优秀历史文化遗产", "延续历史文脉"], some "根据国务院《历史文化名城名镇名村保护条例》《浙江省历史文化名城名镇名村保护条例》和其他有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_584f3ba643b1_1 (e : Review) :
    linked check_584f3ba643b1_1 e = true ↔ e.sameVersion = true ∧ check_584f3ba643b1_1.goals ≠ [] ∧
      (∀ g ∈ check_584f3ba643b1_1.goals, e.supported g = true) ∧
      (∀ s, check_584f3ba643b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_584f3ba643b1_1.background = some s → e.identified s = true) :=
  linked_iff check_584f3ba643b1_1 e
set_option maxRecDepth 4096 in
example : tests check_584f3ba643b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第一条（节选）　为加强无居民海岛管理，保护无居民海岛自然资源和生态环境，合理利用无居民海岛,根据国家有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f9bcf2b6665a_1 : Rule :=
  ⟨["加强无居民海岛管理", "保护无居民海岛自然资源和生态环境", "合理利用无居民海岛"], some "根据国家有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_f9bcf2b6665a_1 (e : Review) :
    linked check_f9bcf2b6665a_1 e = true ↔ e.sameVersion = true ∧ check_f9bcf2b6665a_1.goals ≠ [] ∧
      (∀ g ∈ check_f9bcf2b6665a_1.goals, e.supported g = true) ∧
      (∀ s, check_f9bcf2b6665a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9bcf2b6665a_1.background = some s → e.identified s = true) :=
  linked_iff check_f9bcf2b6665a_1 e
set_option maxRecDepth 4096 in
example : tests check_f9bcf2b6665a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
