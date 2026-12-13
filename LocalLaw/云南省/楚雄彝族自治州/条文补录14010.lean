import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第一条（节选）　为了促进乡村清洁，改善乡村人居环境，加强生态文明建设，弘扬社会主义核心价值观，根据有关法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d0d36481cb91_1 : Rule :=
  ⟨["促进乡村清洁", "改善乡村人居环境", "加强生态文明建设", "弘扬社会主义核心价值观"], some "根据有关法律法规", some "结合本州实际"⟩
theorem rule_d0d36481cb91_1 (e : Review) :
    linked check_d0d36481cb91_1 e = true ↔ e.sameVersion = true ∧ check_d0d36481cb91_1.goals ≠ [] ∧
      (∀ g ∈ check_d0d36481cb91_1.goals, e.supported g = true) ∧
      (∀ s, check_d0d36481cb91_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d0d36481cb91_1.background = some s → e.identified s = true) :=
  linked_iff check_d0d36481cb91_1 e
set_option maxRecDepth 4096 in
example : tests check_d0d36481cb91_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第一条（节选）　为了加强元谋土林的保护管理和开发利用，根据有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_bbf0491bf909_1 : Rule :=
  ⟨["加强元谋土林的保护管理和开发利用"], some "根据有关法律、法规", none⟩
theorem rule_bbf0491bf909_1 (e : Review) :
    linked check_bbf0491bf909_1 e = true ↔ e.sameVersion = true ∧ check_bbf0491bf909_1.goals ≠ [] ∧
      (∀ g ∈ check_bbf0491bf909_1.goals, e.supported g = true) ∧
      (∀ s, check_bbf0491bf909_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bbf0491bf909_1.background = some s → e.identified s = true) :=
  linked_iff check_bbf0491bf909_1 e
set_option maxRecDepth 4096 in
example : tests check_bbf0491bf909_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第一条（节选）　为了加强城乡特色风貌的规划、建设和管理，彰显民族特色，营造美丽宜居环境，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0425870c453e_1 : Rule :=
  ⟨["加强城乡特色风貌的规划、建设和管理", "彰显民族特色", "营造美丽宜居环境"], some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等法律、法规", some "结合本州实际"⟩
theorem rule_0425870c453e_1 (e : Review) :
    linked check_0425870c453e_1 e = true ↔ e.sameVersion = true ∧ check_0425870c453e_1.goals ≠ [] ∧
      (∀ g ∈ check_0425870c453e_1.goals, e.supported g = true) ∧
      (∀ s, check_0425870c453e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0425870c453e_1.background = some s → e.identified s = true) :=
  linked_iff check_0425870c453e_1 e
set_option maxRecDepth 4096 in
example : tests check_0425870c453e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第一条（节选）　为了加强城乡规划、建设和管理，根据《中华人民共和国城乡规划法》等法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_64ed5c446ae3_1 : Rule :=
  ⟨["加强城乡规划、建设和管理"], some "根据《中华人民共和国城乡规划法》等法律、法规", some "结合本州实际"⟩
theorem rule_64ed5c446ae3_1 (e : Review) :
    linked check_64ed5c446ae3_1 e = true ↔ e.sameVersion = true ∧ check_64ed5c446ae3_1.goals ≠ [] ∧
      (∀ g ∈ check_64ed5c446ae3_1.goals, e.supported g = true) ∧
      (∀ s, check_64ed5c446ae3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_64ed5c446ae3_1.background = some s → e.identified s = true) :=
  linked_iff check_64ed5c446ae3_1 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进公民文明行为养成，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5982e5ac7c04_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", "引导和促进公民文明行为养成", "提升公民文明素养和社会文明程度"], some "根据有关法律、法规", some "结合本州实际"⟩
theorem rule_5982e5ac7c04_1 (e : Review) :
    linked check_5982e5ac7c04_1 e = true ↔ e.sameVersion = true ∧ check_5982e5ac7c04_1.goals ≠ [] ∧
      (∀ g ∈ check_5982e5ac7c04_1.goals, e.supported g = true) ∧
      (∀ s, check_5982e5ac7c04_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5982e5ac7c04_1.background = some s → e.identified s = true) :=
  linked_iff check_5982e5ac7c04_1 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第一条（节选）　为了加强河湖岸线保护管理，改善岸线生态环境，提升岸线生态功能，合理利用岸线资源，促进人与自然和谐共生，根据《中华人民共和国水法》《中华人民共和国河道管理条例》《云南省水利工程管理条例》等法律、法规，结合楚雄州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bb2e60a752e5_1 : Rule :=
  ⟨["加强河湖岸线保护管理", "改善岸线生态环境", "提升岸线生态功能", "合理利用岸线资源", "促进人与自然和谐共生"], some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》《云南省水利工程管理条例》等法律、法规", some "结合楚雄州实际"⟩
theorem rule_bb2e60a752e5_1 (e : Review) :
    linked check_bb2e60a752e5_1 e = true ↔ e.sameVersion = true ∧ check_bb2e60a752e5_1.goals ≠ [] ∧
      (∀ g ∈ check_bb2e60a752e5_1.goals, e.supported g = true) ∧
      (∀ s, check_bb2e60a752e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb2e60a752e5_1.background = some s → e.identified s = true) :=
  linked_iff check_bb2e60a752e5_1 e
set_option maxRecDepth 4096 in
example : tests check_bb2e60a752e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
