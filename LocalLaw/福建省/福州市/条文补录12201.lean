import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第一条（节选）　为了有效地保护和合理开发、利用福州市地下热水资源(以下简称温泉)，适应国民经济和人民生活需要，根据《中华人民共和国水法》和有关法律、法规，结合本市实际情况，制定本办法。
制定目的与依据及本地背景核对
-/
def check_dd06532b5e90_1 : Rule :=
  ⟨["有效地保护和合理开发、利用福州市地下热水资源(以下简称温泉)", "适应国民经济和人民生活需要"], some "根据《中华人民共和国水法》和有关法律、法规", some "结合本市实际情况"⟩
theorem rule_dd06532b5e90_1 (e : Review) :
    linked check_dd06532b5e90_1 e = true ↔ e.sameVersion = true ∧ check_dd06532b5e90_1.goals ≠ [] ∧
      (∀ g ∈ check_dd06532b5e90_1.goals, e.supported g = true) ∧
      (∀ s, check_dd06532b5e90_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dd06532b5e90_1.background = some s → e.identified s = true) :=
  linked_iff check_dd06532b5e90_1 e
set_option maxRecDepth 4096 in
example : tests check_dd06532b5e90_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第一条（节选）　为了加强城市公园规划、建设、保护和管理，改善生态环境，美化城市，促进经济繁荣，增进人民身心健康，根据《中华人民共和国城乡规划法》和《城市绿化条例》等法律、法规，制定本办法。
制定目的与明列依据核对
-/
def check_db2744900f6b_1 : Rule :=
  ⟨["加强城市公园规划、建设、保护和管理", "改善生态环境", "美化城市", "促进经济繁荣", "增进人民身心健康"], some "根据《中华人民共和国城乡规划法》和《城市绿化条例》等法律、法规", none⟩
theorem rule_db2744900f6b_1 (e : Review) :
    linked check_db2744900f6b_1 e = true ↔ e.sameVersion = true ∧ check_db2744900f6b_1.goals ≠ [] ∧
      (∀ g ∈ check_db2744900f6b_1.goals, e.supported g = true) ∧
      (∀ s, check_db2744900f6b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db2744900f6b_1.background = some s → e.identified s = true) :=
  linked_iff check_db2744900f6b_1 e
set_option maxRecDepth 4096 in
example : tests check_db2744900f6b_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第一条（节选）　为了发展对外经济合作，引进国内外先进技术和管理经验，促进社会主义市场经济体制的建立，加快现代化建设，根据《中华人民共和国宪法》和有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_de5e858c9b1f_1 : Rule :=
  ⟨["发展对外经济合作", "引进国内外先进技术和管理经验", "促进社会主义市场经济体制的建立", "加快现代化建设"], some "根据《中华人民共和国宪法》和有关法律、法规", none⟩
theorem rule_de5e858c9b1f_1 (e : Review) :
    linked check_de5e858c9b1f_1 e = true ↔ e.sameVersion = true ∧ check_de5e858c9b1f_1.goals ≠ [] ∧
      (∀ g ∈ check_de5e858c9b1f_1.goals, e.supported g = true) ∧
      (∀ s, check_de5e858c9b1f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_de5e858c9b1f_1.background = some s → e.identified s = true) :=
  linked_iff check_de5e858c9b1f_1 e
set_option maxRecDepth 4096 in
example : tests check_de5e858c9b1f_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
