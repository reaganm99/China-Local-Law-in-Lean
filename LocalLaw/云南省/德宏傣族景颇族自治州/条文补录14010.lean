import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第一条（节选）　为了加强乡村清洁工作，改善乡村人居环境，推进美丽乡村建设，根据有关法律法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_15fd050bfd24_1 : Rule :=
  ⟨["加强乡村清洁工作", "改善乡村人居环境", "推进美丽乡村建设"], some "根据有关法律法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_15fd050bfd24_1 (e : Review) :
    linked check_15fd050bfd24_1 e = true ↔ e.sameVersion = true ∧ check_15fd050bfd24_1.goals ≠ [] ∧
      (∀ g ∈ check_15fd050bfd24_1.goals, e.supported g = true) ∧
      (∀ s, check_15fd050bfd24_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_15fd050bfd24_1.background = some s → e.identified s = true) :=
  linked_iff check_15fd050bfd24_1 e
set_option maxRecDepth 4096 in
example : tests check_15fd050bfd24_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第一条（节选）　为了加强乡村绿化，建设生态宜居美丽乡村，推进绿美德宏建设，根据《中华人民共和国森林法》《云南省绿化造林条例》等有关法律、法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_86d9aa2f4eb2_1 : Rule :=
  ⟨["加强乡村绿化", "建设生态宜居美丽乡村", "推进绿美德宏建设"], some "根据《中华人民共和国森林法》《云南省绿化造林条例》等有关法律、法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_86d9aa2f4eb2_1 (e : Review) :
    linked check_86d9aa2f4eb2_1 e = true ↔ e.sameVersion = true ∧ check_86d9aa2f4eb2_1.goals ≠ [] ∧
      (∀ g ∈ check_86d9aa2f4eb2_1.goals, e.supported g = true) ∧
      (∀ s, check_86d9aa2f4eb2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_86d9aa2f4eb2_1.background = some s → e.identified s = true) :=
  linked_iff check_86d9aa2f4eb2_1 e
set_option maxRecDepth 4096 in
example : tests check_86d9aa2f4eb2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会秩序和环境卫生，提升文明水平，根据有关法律法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a0f84fdbd3e2_1 : Rule :=
  ⟨["加强养犬管理", "规范养犬行为", "保障公民健康和人身安全", "维护社会秩序和环境卫生", "提升文明水平"], some "根据有关法律法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_a0f84fdbd3e2_1 (e : Review) :
    linked check_a0f84fdbd3e2_1 e = true ↔ e.sameVersion = true ∧ check_a0f84fdbd3e2_1.goals ≠ [] ∧
      (∀ g ∈ check_a0f84fdbd3e2_1.goals, e.supported g = true) ∧
      (∀ s, check_a0f84fdbd3e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a0f84fdbd3e2_1.background = some s → e.identified s = true) :=
  linked_iff check_a0f84fdbd3e2_1 e
set_option maxRecDepth 4096 in
example : tests check_a0f84fdbd3e2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第一条（节选）　为了规范城乡网格化服务管理，完善基层治理机制，构建共建共治共享社会治理格局，推进边疆治理体系和治理能力现代化，根据有关法律、法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_689f1197be44_1 : Rule :=
  ⟨["规范城乡网格化服务管理", "完善基层治理机制", "构建共建共治共享社会治理格局", "推进边疆治理体系和治理能力现代化"], some "根据有关法律、法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_689f1197be44_1 (e : Review) :
    linked check_689f1197be44_1 e = true ↔ e.sameVersion = true ∧ check_689f1197be44_1.goals ≠ [] ∧
      (∀ g ∈ check_689f1197be44_1.goals, e.supported g = true) ∧
      (∀ s, check_689f1197be44_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_689f1197be44_1.background = some s → e.identified s = true) :=
  linked_iff check_689f1197be44_1 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和规范公民行为，提升公民文明素质和社会文明程度，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_26adc26992a1_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", "引导和规范公民行为", "提升公民文明素质和社会文明程度"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_26adc26992a1_1 (e : Review) :
    linked check_26adc26992a1_1 e = true ↔ e.sameVersion = true ∧ check_26adc26992a1_1.goals ≠ [] ∧
      (∀ g ∈ check_26adc26992a1_1.goals, e.supported g = true) ∧
      (∀ s, check_26adc26992a1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26adc26992a1_1.background = some s → e.identified s = true) :=
  linked_iff check_26adc26992a1_1 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第一条（节选）　为了促进法治乡村建设，服务和保障乡村振兴战略实施，推进边疆治理体系和治理能力现代化，根据有关法律、法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cbceb2a9c5d9_1 : Rule :=
  ⟨["促进法治乡村建设", "服务和保障乡村振兴战略实施", "推进边疆治理体系和治理能力现代化"], some "根据有关法律、法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_cbceb2a9c5d9_1 (e : Review) :
    linked check_cbceb2a9c5d9_1 e = true ↔ e.sameVersion = true ∧ check_cbceb2a9c5d9_1.goals ≠ [] ∧
      (∀ g ∈ check_cbceb2a9c5d9_1.goals, e.supported g = true) ∧
      (∀ s, check_cbceb2a9c5d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cbceb2a9c5d9_1.background = some s → e.identified s = true) :=
  linked_iff check_cbceb2a9c5d9_1 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第一条（节选）　为了保护芒市城中田园，发挥城市湿地功能，改善城市人居和生态环境，根据有关法律法规，结合德宏傣族景颇族自治州（以下简称自治州）芒市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_75ff19f9805e_1 : Rule :=
  ⟨["保护芒市城中田园", "发挥城市湿地功能", "改善城市人居和生态环境"], some "根据有关法律法规", some "结合德宏傣族景颇族自治州（以下简称自治州）芒市实际"⟩
theorem rule_75ff19f9805e_1 (e : Review) :
    linked check_75ff19f9805e_1 e = true ↔ e.sameVersion = true ∧ check_75ff19f9805e_1.goals ≠ [] ∧
      (∀ g ∈ check_75ff19f9805e_1.goals, e.supported g = true) ∧
      (∀ s, check_75ff19f9805e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_75ff19f9805e_1.background = some s → e.identified s = true) :=
  linked_iff check_75ff19f9805e_1 e
set_option maxRecDepth 4096 in
example : tests check_75ff19f9805e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，传承和发展各民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1e943acc02a0_1 : Rule :=
  ⟨["加强对非物质文化遗产的保护", "传承和发展各民族优秀传统文化"], some "根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_1e943acc02a0_1 (e : Review) :
    linked check_1e943acc02a0_1 e = true ↔ e.sameVersion = true ∧ check_1e943acc02a0_1.goals ≠ [] ∧
      (∀ g ∈ check_1e943acc02a0_1.goals, e.supported g = true) ∧
      (∀ s, check_1e943acc02a0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e943acc02a0_1.background = some s → e.identified s = true) :=
  linked_iff check_1e943acc02a0_1 e
set_option maxRecDepth 4096 in
example : tests check_1e943acc02a0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
