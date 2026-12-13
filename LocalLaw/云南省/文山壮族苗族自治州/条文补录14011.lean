import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第一条（节选）　为了提升乡村人居环境，全面推进乡村振兴，建设宜居宜业和美乡村，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f9aa647760df_1 : Rule :=
  ⟨["提升乡村人居环境", "全面推进乡村振兴", "建设宜居宜业和美乡村"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_f9aa647760df_1 (e : Review) :
    linked check_f9aa647760df_1 e = true ↔ e.sameVersion = true ∧ check_f9aa647760df_1.goals ≠ [] ∧
      (∀ g ∈ check_f9aa647760df_1.goals, e.supported g = true) ∧
      (∀ s, check_f9aa647760df_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9aa647760df_1.background = some s → e.identified s = true) :=
  linked_iff check_f9aa647760df_1 e
set_option maxRecDepth 4096 in
example : tests check_f9aa647760df_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第一条（节选）　为了规范养老服务工作，完善养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》、《云南省老年人权益保障条例》等法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c051385cd0d4_1 : Rule :=
  ⟨["规范养老服务工作", "完善养老服务体系", "促进养老服务事业健康发展"], some "根据《中华人民共和国老年人权益保障法》、《云南省老年人权益保障条例》等法律、法规", some "结合自治州实际"⟩
theorem rule_c051385cd0d4_1 (e : Review) :
    linked check_c051385cd0d4_1 e = true ↔ e.sameVersion = true ∧ check_c051385cd0d4_1.goals ≠ [] ∧
      (∀ g ∈ check_c051385cd0d4_1.goals, e.supported g = true) ∧
      (∀ s, check_c051385cd0d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c051385cd0d4_1.background = some s → e.identified s = true) :=
  linked_iff check_c051385cd0d4_1 e
set_option maxRecDepth 4096 in
example : tests check_c051385cd0d4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进公民文明行为养成，提升公民文明素养和社会文明程度，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_118e54c98881_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", "引导和促进公民文明行为养成", "提升公民文明素养和社会文明程度"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_118e54c98881_1 (e : Review) :
    linked check_118e54c98881_1 e = true ↔ e.sameVersion = true ∧ check_118e54c98881_1.goals ≠ [] ∧
      (∀ g ∈ check_118e54c98881_1.goals, e.supported g = true) ∧
      (∀ s, check_118e54c98881_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_118e54c98881_1.background = some s → e.identified s = true) :=
  linked_iff check_118e54c98881_1 e
set_option maxRecDepth 4096 in
example : tests check_118e54c98881_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，维护河道生态环境，发挥河道综合功能，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等有关法律、法规，结合文山壮族苗族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9f296c1890c0_1 : Rule :=
  ⟨["加强河道管理", "保障防洪安全", "维护河道生态环境", "发挥河道综合功能"], some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》等有关法律、法规", some "结合文山壮族苗族自治州（以下简称自治州）实际"⟩
theorem rule_9f296c1890c0_1 (e : Review) :
    linked check_9f296c1890c0_1 e = true ↔ e.sameVersion = true ∧ check_9f296c1890c0_1.goals ≠ [] ∧
      (∀ g ∈ check_9f296c1890c0_1.goals, e.supported g = true) ∧
      (∀ s, check_9f296c1890c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9f296c1890c0_1.background = some s → e.identified s = true) :=
  linked_iff check_9f296c1890c0_1 e
set_option maxRecDepth 4096 in
example : tests check_9f296c1890c0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
