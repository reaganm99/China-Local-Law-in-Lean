import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第一条（节选）　为了严格保护、合理利用岷江、大渡河、青衣江（以下简称三江）岸线自然和历史文化资源，建设水清岸绿景美的沿江绿色生态廊道，筑牢长江上游生态屏障，促进生态环境保护和高质量发展，不断满足人民群众日益增长的美好生活需要，根据《中华人民共和国长江保护法》、《中华人民共和国土地管理法》等法律法规，结合乐山实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c5a493458b75_1 : Rule :=
  ⟨["严格保护、合理利用岷江、大渡河、青衣江（以下简称三江）岸线自然和历史文化资源", "建设水清岸绿景美的沿江绿色生态廊道", "筑牢长江上游生态屏障", "促进生态环境保护和高质量发展", "不断满足人民群众日益增长的美好生活需要"], some "根据《中华人民共和国长江保护法》、《中华人民共和国土地管理法》等法律法规", some "结合乐山实际"⟩
theorem rule_c5a493458b75_1 (e : Review) :
    linked check_c5a493458b75_1 e = true ↔ e.sameVersion = true ∧ check_c5a493458b75_1.goals ≠ [] ∧
      (∀ g ∈ check_c5a493458b75_1.goals, e.supported g = true) ∧
      (∀ s, check_c5a493458b75_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c5a493458b75_1.background = some s → e.identified s = true) :=
  linked_iff check_c5a493458b75_1 e
set_option maxRecDepth 4096 in
example : tests check_c5a493458b75_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第一条（节选）　为了加强乐山市东风堰世界灌溉工程遗产（以下简称东风堰遗产）的保护、利用和传承，根据《中华人民共和国水法》、《中华人民共和国文物保护法》、《四川省水利工程管理条例》等法律、法规，结合乐山市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_62cc8d957b21_1 : Rule :=
  ⟨["加强乐山市东风堰世界灌溉工程遗产（以下简称东风堰遗产）的保护、利用和传承"], some "根据《中华人民共和国水法》、《中华人民共和国文物保护法》、《四川省水利工程管理条例》等法律、法规", some "结合乐山市实际"⟩
theorem rule_62cc8d957b21_1 (e : Review) :
    linked check_62cc8d957b21_1 e = true ↔ e.sameVersion = true ∧ check_62cc8d957b21_1.goals ≠ [] ∧
      (∀ g ∈ check_62cc8d957b21_1.goals, e.supported g = true) ∧
      (∀ s, check_62cc8d957b21_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_62cc8d957b21_1.background = some s → e.identified s = true) :=
  linked_iff check_62cc8d957b21_1 e
set_option maxRecDepth 4096 in
example : tests check_62cc8d957b21_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和规范公民文明行为，提升公民文明素养，促进社会文明进步，根据有关法律法规，结合乐山实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c7e8ba34d264_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "传承和弘扬中华民族传统美德", "引导和规范公民文明行为", "提升公民文明素养", "促进社会文明进步"], some "根据有关法律法规", some "结合乐山实际"⟩
theorem rule_c7e8ba34d264_1 (e : Review) :
    linked check_c7e8ba34d264_1 e = true ↔ e.sameVersion = true ∧ check_c7e8ba34d264_1.goals ≠ [] ∧
      (∀ g ∈ check_c7e8ba34d264_1.goals, e.supported g = true) ∧
      (∀ s, check_c7e8ba34d264_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c7e8ba34d264_1.background = some s → e.identified s = true) :=
  linked_iff check_c7e8ba34d264_1 e
set_option maxRecDepth 4096 in
example : tests check_c7e8ba34d264_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
