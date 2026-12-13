import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第一条（节选）　为了改善乡村人居环境，保持乡村人居环境干净整洁有序，实现乡村美丽宜居宜业，推进乡村生态文明建设，根据有关法律法规，结合伊犁哈萨克自治州(以下简称自治州)实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d069bc92b48a_1 : Rule :=
  ⟨["改善乡村人居环境", "保持乡村人居环境干净整洁有序", "实现乡村美丽宜居宜业", "推进乡村生态文明建设"], some "根据有关法律法规", some "结合伊犁哈萨克自治州(以下简称自治州)实际"⟩
theorem rule_d069bc92b48a_1 (e : Review) :
    linked check_d069bc92b48a_1 e = true ↔ e.sameVersion = true ∧ check_d069bc92b48a_1.goals ≠ [] ∧
      (∀ g ∈ check_d069bc92b48a_1.goals, e.supported g = true) ∧
      (∀ s, check_d069bc92b48a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d069bc92b48a_1.background = some s → e.identified s = true) :=
  linked_iff check_d069bc92b48a_1 e
set_option maxRecDepth 4096 in
example : tests check_d069bc92b48a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第一条（节选）　为了促进伊犁哈萨克自治州（以下简称自治州）全域旅游高质量发展，建设创新、协调、绿色、开放、共享的全域旅游州,实现旅游业现代化、集约化、品质化、国际化，根据《中华人民共和国旅游法》等有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9fa4ed44f19b_1 : Rule :=
  ⟨["促进伊犁哈萨克自治州（以下简称自治州）全域旅游高质量发展", "建设创新、协调、绿色、开放、共享的全域旅游州", "实现旅游业现代化、集约化、品质化、国际化"], some "根据《中华人民共和国旅游法》等有关法律法规", some "结合自治州实际"⟩
theorem rule_9fa4ed44f19b_1 (e : Review) :
    linked check_9fa4ed44f19b_1 e = true ↔ e.sameVersion = true ∧ check_9fa4ed44f19b_1.goals ≠ [] ∧
      (∀ g ∈ check_9fa4ed44f19b_1.goals, e.supported g = true) ∧
      (∀ s, check_9fa4ed44f19b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9fa4ed44f19b_1.background = some s → e.identified s = true) :=
  linked_iff check_9fa4ed44f19b_1 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第一条（节选）　为了铸牢中华民族共同体意识，促进各民族交往交流交融，根据《中华人民共和国民族区域自治法》《新疆维吾尔自治区民族团结进步模范区创建条例》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_276688aa370e_1 : Rule :=
  ⟨["铸牢中华民族共同体意识", "促进各民族交往交流交融"], some "根据《中华人民共和国民族区域自治法》《新疆维吾尔自治区民族团结进步模范区创建条例》等法律法规", some "结合自治州实际"⟩
theorem rule_276688aa370e_1 (e : Review) :
    linked check_276688aa370e_1 e = true ↔ e.sameVersion = true ∧ check_276688aa370e_1.goals ≠ [] ∧
      (∀ g ∈ check_276688aa370e_1.goals, e.supported g = true) ∧
      (∀ s, check_276688aa370e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_276688aa370e_1.background = some s → e.identified s = true) :=
  linked_iff check_276688aa370e_1 e
set_option maxRecDepth 4096 in
example : tests check_276688aa370e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第一条（节选）　为了规范民宿经营活动，保障民宿经营者与消费者的合法权益，促进民宿产业高质量发展，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_524ed0691548_1 : Rule :=
  ⟨["规范民宿经营活动", "保障民宿经营者与消费者的合法权益", "促进民宿产业高质量发展"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_524ed0691548_1 (e : Review) :
    linked check_524ed0691548_1 e = true ↔ e.sameVersion = true ∧ check_524ed0691548_1.goals ≠ [] ∧
      (∀ g ∈ check_524ed0691548_1.goals, e.supported g = true) ∧
      (∀ s, check_524ed0691548_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_524ed0691548_1.background = some s → e.identified s = true) :=
  linked_iff check_524ed0691548_1 e
set_option maxRecDepth 4096 in
example : tests check_524ed0691548_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第一条（节选）　为了加强自治州生态文明建设，推动城乡绿化管理工作规范、有序、高效，建设环境优美、绿色和谐、生态宜居的城市和乡村，根据《中华人民共和国森林法》《城市绿化条例》等有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8b92641bdabe_1 : Rule :=
  ⟨["加强自治州生态文明建设", "推动城乡绿化管理工作规范、有序、高效", "建设环境优美、绿色和谐、生态宜居的城市和乡村"], some "根据《中华人民共和国森林法》《城市绿化条例》等有关法律法规", some "结合自治州实际"⟩
theorem rule_8b92641bdabe_1 (e : Review) :
    linked check_8b92641bdabe_1 e = true ↔ e.sameVersion = true ∧ check_8b92641bdabe_1.goals ≠ [] ∧
      (∀ g ∈ check_8b92641bdabe_1.goals, e.supported g = true) ∧
      (∀ s, check_8b92641bdabe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b92641bdabe_1.background = some s → e.identified s = true) :=
  linked_iff check_8b92641bdabe_1 e
set_option maxRecDepth 4096 in
example : tests check_8b92641bdabe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第一条（节选）　为了加强饮用水水源保护，防治饮用水水源污染，保障饮用水水源安全和人民群众身体健康，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_89277aa35227_1 : Rule :=
  ⟨["加强饮用水水源保护", "防治饮用水水源污染", "保障饮用水水源安全和人民群众身体健康"], some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_89277aa35227_1 (e : Review) :
    linked check_89277aa35227_1 e = true ↔ e.sameVersion = true ∧ check_89277aa35227_1.goals ≠ [] ∧
      (∀ g ∈ check_89277aa35227_1.goals, e.supported g = true) ∧
      (∀ s, check_89277aa35227_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89277aa35227_1.background = some s → e.identified s = true) :=
  linked_iff check_89277aa35227_1 e
set_option maxRecDepth 4096 in
example : tests check_89277aa35227_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第一条（节选）　为了保护伊犁河谷（以下简称河谷）的生态环境，防治污染和其他公害，推进生态文明建设，根据《中华人民共和国环境保护法》《新疆维吾尔自治区环境保护条例》和有关法律、法规，结合伊犁河谷生态环境保护实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b9019dab9155_1 : Rule :=
  ⟨["保护伊犁河谷（以下简称河谷）的生态环境", "防治污染和其他公害", "推进生态文明建设"], some "根据《中华人民共和国环境保护法》《新疆维吾尔自治区环境保护条例》和有关法律、法规", some "结合伊犁河谷生态环境保护实际"⟩
theorem rule_b9019dab9155_1 (e : Review) :
    linked check_b9019dab9155_1 e = true ↔ e.sameVersion = true ∧ check_b9019dab9155_1.goals ≠ [] ∧
      (∀ g ∈ check_b9019dab9155_1.goals, e.supported g = true) ∧
      (∀ s, check_b9019dab9155_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b9019dab9155_1.background = some s → e.identified s = true) :=
  linked_iff check_b9019dab9155_1 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第一条（节选）　为了保护、建设和合理利用库鲁斯台草原，改善草原生态环境，促进经济和社会可持续发展，根据《中华人民共和国草原法》等有关法律、法规，结合库鲁斯台草原生态保护实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_29e59cab8284_1 : Rule :=
  ⟨["保护、建设和合理利用库鲁斯台草原", "改善草原生态环境", "促进经济和社会可持续发展"], some "根据《中华人民共和国草原法》等有关法律、法规", some "结合库鲁斯台草原生态保护实际"⟩
theorem rule_29e59cab8284_1 (e : Review) :
    linked check_29e59cab8284_1 e = true ↔ e.sameVersion = true ∧ check_29e59cab8284_1.goals ≠ [] ∧
      (∀ g ∈ check_29e59cab8284_1.goals, e.supported g = true) ∧
      (∀ s, check_29e59cab8284_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_29e59cab8284_1.background = some s → e.identified s = true) :=
  linked_iff check_29e59cab8284_1 e
set_option maxRecDepth 4096 in
example : tests check_29e59cab8284_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
