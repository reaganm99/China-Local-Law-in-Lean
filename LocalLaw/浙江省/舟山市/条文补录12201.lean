import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第一条（节选）　为了保护和恢复海洋特别保护区的生态系统及其功能，科学、合理利用海洋资源，促进经济和社会的可持续发展,根据《中华人民共和国海洋环境保护法》《中华人民共和国渔业法》《中华人民共和国海上交通安全法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8ea69aa23dd1_1 : Rule :=
  ⟨["保护和恢复海洋特别保护区的生态系统及其功能", "科学、合理利用海洋资源", "促进经济和社会的可持续发展"], some "根据《中华人民共和国海洋环境保护法》《中华人民共和国渔业法》《中华人民共和国海上交通安全法》和有关法律、法规", some "结合本市实际"⟩
theorem rule_8ea69aa23dd1_1 (e : Review) :
    linked check_8ea69aa23dd1_1 e = true ↔ e.sameVersion = true ∧ check_8ea69aa23dd1_1.goals ≠ [] ∧
      (∀ g ∈ check_8ea69aa23dd1_1.goals, e.supported g = true) ∧
      (∀ s, check_8ea69aa23dd1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8ea69aa23dd1_1.background = some s → e.identified s = true) :=
  linked_iff check_8ea69aa23dd1_1 e
set_option maxRecDepth 4096 in
example : tests check_8ea69aa23dd1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第一条（节选）　为了规范居家养老服务工作,促进居家养老服务社会化发展,满足居家老年人的养老服务需求,提高老年人生活质量,根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_85b183fcd6e9_1 : Rule :=
  ⟨["规范居家养老服务工作", "促进居家养老服务社会化发展", "满足居家老年人的养老服务需求", "提高老年人生活质量"], some "根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_85b183fcd6e9_1 (e : Review) :
    linked check_85b183fcd6e9_1 e = true ↔ e.sameVersion = true ∧ check_85b183fcd6e9_1.goals ≠ [] ∧
      (∀ g ∈ check_85b183fcd6e9_1.goals, e.supported g = true) ∧
      (∀ s, check_85b183fcd6e9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85b183fcd6e9_1.background = some s → e.identified s = true) :=
  linked_iff check_85b183fcd6e9_1 e
set_option maxRecDepth 4096 in
example : tests check_85b183fcd6e9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第一条（节选）　为了加强对普陀山风景名胜区(以下简称风景区)的管理,有效保护和合理利用风景名胜资源,根据《风景名胜区条例》《浙江省风景名胜区条例》和其他法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_c9b5e131215f_1 : Rule :=
  ⟨["加强对普陀山风景名胜区(以下简称风景区)的管理", "有效保护和合理利用风景名胜资源"], some "根据《风景名胜区条例》《浙江省风景名胜区条例》和其他法律、法规", some "结合本市实际"⟩
theorem rule_c9b5e131215f_1 (e : Review) :
    linked check_c9b5e131215f_1 e = true ↔ e.sameVersion = true ∧ check_c9b5e131215f_1.goals ≠ [] ∧
      (∀ g ∈ check_c9b5e131215f_1.goals, e.supported g = true) ∧
      (∀ s, check_c9b5e131215f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c9b5e131215f_1.background = some s → e.identified s = true) :=
  linked_iff check_c9b5e131215f_1 e
set_option maxRecDepth 4096 in
example : tests check_c9b5e131215f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第一条（节选）　为规范网格化服务管理,完善基层社会治理机制,推进市域治理体系和治理能力现代化,根据有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_17ccaf099dbb_1 : Rule :=
  ⟨["规范网格化服务管理", "完善基层社会治理机制", "推进市域治理体系和治理能力现代化"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_17ccaf099dbb_1 (e : Review) :
    linked check_17ccaf099dbb_1 e = true ↔ e.sameVersion = true ∧ check_17ccaf099dbb_1.goals ≠ [] ∧
      (∀ g ∈ check_17ccaf099dbb_1.goals, e.supported g = true) ∧
      (∀ s, check_17ccaf099dbb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_17ccaf099dbb_1.background = some s → e.identified s = true) :=
  linked_iff check_17ccaf099dbb_1 e
set_option maxRecDepth 4096 in
example : tests check_17ccaf099dbb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
