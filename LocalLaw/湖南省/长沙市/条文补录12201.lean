import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第一条（节选）　为保护岳麓山风景名胜区自然资源、人文资源和生态环境，根据国家《风景名胜区条例》等法律法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b07c18552faf_1 : Rule :=
  ⟨["保护岳麓山风景名胜区自然资源、人文资源和生态环境"], some "根据国家《风景名胜区条例》等法律法规", some "结合实际"⟩
theorem rule_b07c18552faf_1 (e : Review) :
    linked check_b07c18552faf_1 e = true ↔ e.sameVersion = true ∧ check_b07c18552faf_1.goals ≠ [] ∧
      (∀ g ∈ check_b07c18552faf_1.goals, e.supported g = true) ∧
      (∀ s, check_b07c18552faf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b07c18552faf_1.background = some s → e.identified s = true) :=
  linked_iff check_b07c18552faf_1 e
set_option maxRecDepth 4096 in
example : tests check_b07c18552faf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第一条（节选）　为规范长沙市人民代表大会常务委员会（以下简称常务委员会）立法听证活动，广泛听取公众意见，促进地方立法的科学化、民主化，提高立法质量，根据《中华人民共和国立法法》并结合我市实际，制定本办法。
制定目的与明列依据核对
-/
def check_159bd244cdb1_1 : Rule :=
  ⟨["规范长沙市人民代表大会常务委员会（以下简称常务委员会）立法听证活动", "广泛听取公众意见", "促进地方立法的科学化、民主化", "提高立法质量"], some "根据《中华人民共和国立法法》并结合我市实际", none⟩
theorem rule_159bd244cdb1_1 (e : Review) :
    linked check_159bd244cdb1_1 e = true ↔ e.sameVersion = true ∧ check_159bd244cdb1_1.goals ≠ [] ∧
      (∀ g ∈ check_159bd244cdb1_1.goals, e.supported g = true) ∧
      (∀ s, check_159bd244cdb1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_159bd244cdb1_1.background = some s → e.identified s = true) :=
  linked_iff check_159bd244cdb1_1 e
set_option maxRecDepth 4096 in
example : tests check_159bd244cdb1_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第一条（节选）　为了加强城乡建设档案管理,发挥城乡建设档案在城乡规划、建设和管理中的作用,根据《中华人民共和国档案法》、《中华人民共和国城乡规划法》、《建设工程质量管理条例》等有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_f9d79e449f34_1 : Rule :=
  ⟨["加强城乡建设档案管理", "发挥城乡建设档案在城乡规划、建设和管理中的作用"], some "根据《中华人民共和国档案法》、《中华人民共和国城乡规划法》、《建设工程质量管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_f9d79e449f34_1 (e : Review) :
    linked check_f9d79e449f34_1 e = true ↔ e.sameVersion = true ∧ check_f9d79e449f34_1.goals ≠ [] ∧
      (∀ g ∈ check_f9d79e449f34_1.goals, e.supported g = true) ∧
      (∀ s, check_f9d79e449f34_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9d79e449f34_1.background = some s → e.identified s = true) :=
  linked_iff check_f9d79e449f34_1 e
set_option maxRecDepth 4096 in
example : tests check_f9d79e449f34_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
