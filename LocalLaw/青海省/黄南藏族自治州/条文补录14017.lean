import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第一条（节选）　为了加强传统村落的保护发展，传承和弘扬优秀传统文化，建设美丽乡村，促进乡村振兴，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7bc50d582a7c_1 : Rule :=
  ⟨["加强传统村落的保护发展", "传承和弘扬优秀传统文化", "建设美丽乡村", "促进乡村振兴"], some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规", some "结合本州实际"⟩
theorem rule_7bc50d582a7c_1 (e : Review) :
    linked check_7bc50d582a7c_1 e = true ↔ e.sameVersion = true ∧ check_7bc50d582a7c_1.goals ≠ [] ∧
      (∀ g ∈ check_7bc50d582a7c_1.goals, e.supported g = true) ∧
      (∀ s, check_7bc50d582a7c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7bc50d582a7c_1.background = some s → e.identified s = true) :=
  linked_iff check_7bc50d582a7c_1 e
set_option maxRecDepth 4096 in
example : tests check_7bc50d582a7c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第一条（节选）　为了加强同仁历史文化名城保护和管理，继承和弘扬各民族交融互鉴的优秀历史文化遗产，铸牢中华民族共同体意识，根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a2c899b65792_1 : Rule :=
  ⟨["加强同仁历史文化名城保护和管理", "继承和弘扬各民族交融互鉴的优秀历史文化遗产", "铸牢中华民族共同体意识"], some "根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、法规", some "结合本州实际"⟩
theorem rule_a2c899b65792_1 (e : Review) :
    linked check_a2c899b65792_1 e = true ↔ e.sameVersion = true ∧ check_a2c899b65792_1.goals ≠ [] ∧
      (∀ g ∈ check_a2c899b65792_1.goals, e.supported g = true) ∧
      (∀ s, check_a2c899b65792_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a2c899b65792_1.background = some s → e.identified s = true) :=
  linked_iff check_a2c899b65792_1 e
set_option maxRecDepth 4096 in
example : tests check_a2c899b65792_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第一条（节选）　为了推进平安黄南建设，维护社会稳定和长治久安，保障经济社会高质量发展，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f6c8d4063a37_1 : Rule :=
  ⟨["推进平安黄南建设", "维护社会稳定和长治久安", "保障经济社会高质量发展"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_f6c8d4063a37_1 (e : Review) :
    linked check_f6c8d4063a37_1 e = true ↔ e.sameVersion = true ∧ check_f6c8d4063a37_1.goals ≠ [] ∧
      (∀ g ∈ check_f6c8d4063a37_1.goals, e.supported g = true) ∧
      (∀ s, check_f6c8d4063a37_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f6c8d4063a37_1.background = some s → e.identified s = true) :=
  linked_iff check_f6c8d4063a37_1 e
set_option maxRecDepth 4096 in
example : tests check_f6c8d4063a37_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第一条（节选）　为了加强水资源的保护，实现水资源的可持续利用，打造生态文明高地，推进山水黄南建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、行政法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_77c69c4c8cf1_1 : Rule :=
  ⟨["加强水资源的保护", "实现水资源的可持续利用", "打造生态文明高地", "推进山水黄南建设"], some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、行政法规", some "结合本州实际"⟩
theorem rule_77c69c4c8cf1_1 (e : Review) :
    linked check_77c69c4c8cf1_1 e = true ↔ e.sameVersion = true ∧ check_77c69c4c8cf1_1.goals ≠ [] ∧
      (∀ g ∈ check_77c69c4c8cf1_1.goals, e.supported g = true) ∧
      (∀ s, check_77c69c4c8cf1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77c69c4c8cf1_1.background = some s → e.identified s = true) :=
  linked_iff check_77c69c4c8cf1_1 e
set_option maxRecDepth 4096 in
example : tests check_77c69c4c8cf1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第一条（节选）　为了加强非物质文化遗产的保护工作，传承和弘扬中华优秀传统文化，铸牢中华民族共同体意识，根据《中华人民共和国非物质文化遗产法》《青海省非物质文化遗产条例》等法律、法规，结合黄南藏族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dd80a416f643_1 : Rule :=
  ⟨["加强非物质文化遗产的保护工作", "传承和弘扬中华优秀传统文化", "铸牢中华民族共同体意识"], some "根据《中华人民共和国非物质文化遗产法》《青海省非物质文化遗产条例》等法律、法规", some "结合黄南藏族自治州（以下简称自治州）实际"⟩
theorem rule_dd80a416f643_1 (e : Review) :
    linked check_dd80a416f643_1 e = true ↔ e.sameVersion = true ∧ check_dd80a416f643_1.goals ≠ [] ∧
      (∀ g ∈ check_dd80a416f643_1.goals, e.supported g = true) ∧
      (∀ s, check_dd80a416f643_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dd80a416f643_1.background = some s → e.identified s = true) :=
  linked_iff check_dd80a416f643_1 e
set_option maxRecDepth 4096 in
example : tests check_dd80a416f643_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第一条（节选）　为了加强黄南藏族自治州（以下简称自治州）黄河支流生态环境保护，优化水资源配置，促进流域高质量发展，保护传承弘扬黄河文化，依据《中华人民共和国黄河保护法》、《中华人民共和国青藏高原生态保护法》等法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9b4c7cf3796f_1 : Rule :=
  ⟨["加强黄南藏族自治州（以下简称自治州）黄河支流生态环境保护", "优化水资源配置", "促进流域高质量发展", "保护传承弘扬黄河文化"], some "依据《中华人民共和国黄河保护法》、《中华人民共和国青藏高原生态保护法》等法律、法规", some "结合自治州实际"⟩
theorem rule_9b4c7cf3796f_1 (e : Review) :
    linked check_9b4c7cf3796f_1 e = true ↔ e.sameVersion = true ∧ check_9b4c7cf3796f_1.goals ≠ [] ∧
      (∀ g ∈ check_9b4c7cf3796f_1.goals, e.supported g = true) ∧
      (∀ s, check_9b4c7cf3796f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9b4c7cf3796f_1.background = some s → e.identified s = true) :=
  linked_iff check_9b4c7cf3796f_1 e
set_option maxRecDepth 4096 in
example : tests check_9b4c7cf3796f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
