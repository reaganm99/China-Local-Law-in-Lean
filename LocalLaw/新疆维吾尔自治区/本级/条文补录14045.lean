import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第一条（节选）　为了推动库车经济技术开发区高质量发展、高水平开放，发挥引领示范和带动作用，根据有关法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_97bf0be8645e_1 : Rule :=
  ⟨["推动库车经济技术开发区高质量发展、高水平开放", "发挥引领示范和带动作用"], some "根据有关法律、行政法规", some "结合实际"⟩
theorem rule_97bf0be8645e_1 (e : Review) :
    linked check_97bf0be8645e_1 e = true ↔ e.sameVersion = true ∧ check_97bf0be8645e_1.goals ≠ [] ∧
      (∀ g ∈ check_97bf0be8645e_1.goals, e.supported g = true) ∧
      (∀ s, check_97bf0be8645e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97bf0be8645e_1.background = some s → e.identified s = true) :=
  linked_iff check_97bf0be8645e_1 e
set_option maxRecDepth 4096 in
example : tests check_97bf0be8645e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第一条（节选）　为加强专业技术人员继续教育工作，提高专业技术人员综合素质和创新能力，促进自治区经济社会发展和科技进步，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_57e0f1838940_1 : Rule :=
  ⟨["加强专业技术人员继续教育工作", "提高专业技术人员综合素质和创新能力", "促进自治区经济社会发展和科技进步"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_57e0f1838940_1 (e : Review) :
    linked check_57e0f1838940_1 e = true ↔ e.sameVersion = true ∧ check_57e0f1838940_1.goals ≠ [] ∧
      (∀ g ∈ check_57e0f1838940_1.goals, e.supported g = true) ∧
      (∀ s, check_57e0f1838940_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57e0f1838940_1.background = some s → e.identified s = true) :=
  linked_iff check_57e0f1838940_1 e
set_option maxRecDepth 4096 in
example : tests check_57e0f1838940_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第一条（节选）　为了鼓励发明创造，促进专利运用，加强专利保护和管理，维护专利权人的合法权益，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eed0a35e25bf_1 : Rule :=
  ⟨["鼓励发明创造", "促进专利运用", "加强专利保护和管理", "维护专利权人的合法权益"], some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_eed0a35e25bf_1 (e : Review) :
    linked check_eed0a35e25bf_1 e = true ↔ e.sameVersion = true ∧ check_eed0a35e25bf_1.goals ≠ [] ∧
      (∀ g ∈ check_eed0a35e25bf_1.goals, e.supported g = true) ∧
      (∀ s, check_eed0a35e25bf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eed0a35e25bf_1.background = some s → e.identified s = true) :=
  linked_iff check_eed0a35e25bf_1 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第一条（节选）　为了使乡、民族乡、镇人民代表大会工作规范化、制度化，充分发挥基层国家权力机关的作用，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6407868738d0_1 : Rule :=
  ⟨["使乡、民族乡、镇人民代表大会工作规范化、制度化", "充分发挥基层国家权力机关的作用"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定", some "结合自治区实际"⟩
theorem rule_6407868738d0_1 (e : Review) :
    linked check_6407868738d0_1 e = true ↔ e.sameVersion = true ∧ check_6407868738d0_1.goals ≠ [] ∧
      (∀ g ∈ check_6407868738d0_1.goals, e.supported g = true) ∧
      (∀ s, check_6407868738d0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6407868738d0_1.background = some s → e.identified s = true) :=
  linked_iff check_6407868738d0_1 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第一条（节选）　为了加强对产品质量的监督管理，明确产品质量责任，保护用户、消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》《中华人民共和国标准化法》等法律、法规的有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8cdc854803cc_1 : Rule :=
  ⟨["加强对产品质量的监督管理", "明确产品质量责任", "保护用户、消费者的合法权益", "维护社会经济秩序"], some "根据《中华人民共和国产品质量法》《中华人民共和国标准化法》等法律、法规的有关规定", some "结合自治区实际"⟩
theorem rule_8cdc854803cc_1 (e : Review) :
    linked check_8cdc854803cc_1 e = true ↔ e.sameVersion = true ∧ check_8cdc854803cc_1.goals ≠ [] ∧
      (∀ g ∈ check_8cdc854803cc_1.goals, e.supported g = true) ∧
      (∀ s, check_8cdc854803cc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8cdc854803cc_1.background = some s → e.identified s = true) :=
  linked_iff check_8cdc854803cc_1 e
set_option maxRecDepth 4096 in
example : tests check_8cdc854803cc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第一条（节选）　为保障自治区人民代表大会代表依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见的办理工作，提高办理质量和效率，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规，制定本规则。
制定目的与明列依据核对
-/
def check_2f7eb99c2b52_1 : Rule :=
  ⟨["保障自治区人民代表大会代表依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见的办理工作", "提高办理质量和效率"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规", none⟩
theorem rule_2f7eb99c2b52_1 (e : Review) :
    linked check_2f7eb99c2b52_1 e = true ↔ e.sameVersion = true ∧ check_2f7eb99c2b52_1.goals ≠ [] ∧
      (∀ g ∈ check_2f7eb99c2b52_1.goals, e.supported g = true) ∧
      (∀ s, check_2f7eb99c2b52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2f7eb99c2b52_1.background = some s → e.identified s = true) :=
  linked_iff check_2f7eb99c2b52_1 e
set_option maxRecDepth 4096 in
example : tests check_2f7eb99c2b52_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第一条（节选）　为保障自治区人民代表大会代表依法行使提出议案的权利，做好代表议案工作，发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规规定，制定本办法。
制定目的与明列依据核对
-/
def check_3f47d77c3759_1 : Rule :=
  ⟨["保障自治区人民代表大会代表依法行使提出议案的权利", "做好代表议案工作", "发挥代表作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律法规规定", none⟩
theorem rule_3f47d77c3759_1 (e : Review) :
    linked check_3f47d77c3759_1 e = true ↔ e.sameVersion = true ∧ check_3f47d77c3759_1.goals ≠ [] ∧
      (∀ g ∈ check_3f47d77c3759_1.goals, e.supported g = true) ∧
      (∀ s, check_3f47d77c3759_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f47d77c3759_1.background = some s → e.identified s = true) :=
  linked_iff check_3f47d77c3759_1 e
set_option maxRecDepth 4096 in
example : tests check_3f47d77c3759_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第一条（节选）　为了保障自治区人民代表大会常务委员会（以下简称自治区人大常委会）依法行使人事任免职权，根据宪法、地方组织法等有关法律规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_0a61a79d654c_1 : Rule :=
  ⟨["保障自治区人民代表大会常务委员会（以下简称自治区人大常委会）依法行使人事任免职权"], some "根据宪法、地方组织法等有关法律规定", some "结合自治区实际"⟩
theorem rule_0a61a79d654c_1 (e : Review) :
    linked check_0a61a79d654c_1 e = true ↔ e.sameVersion = true ∧ check_0a61a79d654c_1.goals ≠ [] ∧
      (∀ g ∈ check_0a61a79d654c_1.goals, e.supported g = true) ∧
      (∀ s, check_0a61a79d654c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a61a79d654c_1.background = some s → e.identified s = true) :=
  linked_iff check_0a61a79d654c_1 e
set_option maxRecDepth 4096 in
example : tests check_0a61a79d654c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第一条（节选）　为了完善人民代表大会制度，加强对地区行政公署、地区中级人民法院、人民检察院地区分院工作的监督，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合自治区的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_949dfec127d7_1 : Rule :=
  ⟨["完善人民代表大会制度", "加强对地区行政公署、地区中级人民法院、人民检察院地区分院工作的监督"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定", some "结合自治区的实际"⟩
theorem rule_949dfec127d7_1 (e : Review) :
    linked check_949dfec127d7_1 e = true ↔ e.sameVersion = true ∧ check_949dfec127d7_1.goals ≠ [] ∧
      (∀ g ∈ check_949dfec127d7_1.goals, e.supported g = true) ∧
      (∀ s, check_949dfec127d7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_949dfec127d7_1.background = some s → e.identified s = true) :=
  linked_iff check_949dfec127d7_1 e
set_option maxRecDepth 4096 in
example : tests check_949dfec127d7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第一条（节选）　为加强自治区人民代表大会常务委员会（以下简称常委会）自身建设，保证常委会组成人员更好地依法履行职责，根据宪法和法律的有关规定，结合常委会工作实际，制定本守则。
制定目的与依据及本地背景核对
-/
def check_d9ce1acfd9b9_1 : Rule :=
  ⟨["加强自治区人民代表大会常务委员会（以下简称常委会）自身建设", "保证常委会组成人员更好地依法履行职责"], some "根据宪法和法律的有关规定", some "结合常委会工作实际"⟩
theorem rule_d9ce1acfd9b9_1 (e : Review) :
    linked check_d9ce1acfd9b9_1 e = true ↔ e.sameVersion = true ∧ check_d9ce1acfd9b9_1.goals ≠ [] ∧
      (∀ g ∈ check_d9ce1acfd9b9_1.goals, e.supported g = true) ∧
      (∀ s, check_d9ce1acfd9b9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d9ce1acfd9b9_1.background = some s → e.identified s = true) :=
  linked_iff check_d9ce1acfd9b9_1 e
set_option maxRecDepth 4096 in
example : tests check_d9ce1acfd9b9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第一条（节选）　为了保障和规范自治区人民代表大会常务委员会（以下简称常务委员会）依法行使讨论决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律法规的规定，结合自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_0985764f5aa9_1 : Rule :=
  ⟨["保障和规范自治区人民代表大会常务委员会（以下简称常务委员会）依法行使讨论决定重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律法规的规定", some "结合自治区实际"⟩
theorem rule_0985764f5aa9_1 (e : Review) :
    linked check_0985764f5aa9_1 e = true ↔ e.sameVersion = true ∧ check_0985764f5aa9_1.goals ≠ [] ∧
      (∀ g ∈ check_0985764f5aa9_1.goals, e.supported g = true) ∧
      (∀ s, check_0985764f5aa9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0985764f5aa9_1.background = some s → e.identified s = true) :=
  linked_iff check_0985764f5aa9_1 e
set_option maxRecDepth 4096 in
example : tests check_0985764f5aa9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第一条（节选）　为了规范自治区人民代表大会常务委员会议事程序，提高议事质量和效率，根据宪法、地方各级人民代表大会和地方各级人民政府组织法及有关法律规定，结合自治区人民代表大会常务委员会工作实际,制定本规则。
制定目的与依据及本地背景核对
-/
def check_f9fdba8a2601_1 : Rule :=
  ⟨["规范自治区人民代表大会常务委员会议事程序", "提高议事质量和效率"], some "根据宪法、地方各级人民代表大会和地方各级人民政府组织法及有关法律规定", some "结合自治区人民代表大会常务委员会工作实际"⟩
theorem rule_f9fdba8a2601_1 (e : Review) :
    linked check_f9fdba8a2601_1 e = true ↔ e.sameVersion = true ∧ check_f9fdba8a2601_1.goals ≠ [] ∧
      (∀ g ∈ check_f9fdba8a2601_1.goals, e.supported g = true) ∧
      (∀ s, check_f9fdba8a2601_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9fdba8a2601_1.background = some s → e.identified s = true) :=
  linked_iff check_f9fdba8a2601_1 e
set_option maxRecDepth 4096 in
example : tests check_f9fdba8a2601_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第一条（节选）　为了规范和加强人民调解工作，有效预防、及时化解民间纠纷，维护社会和谐稳定，根据《中华人民共和国人民调解法》等法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9d83558788e6_1 : Rule :=
  ⟨["规范和加强人民调解工作", "有效预防、及时化解民间纠纷", "维护社会和谐稳定"], some "根据《中华人民共和国人民调解法》等法律法规", some "结合自治区实际"⟩
theorem rule_9d83558788e6_1 (e : Review) :
    linked check_9d83558788e6_1 e = true ↔ e.sameVersion = true ∧ check_9d83558788e6_1.goals ≠ [] ∧
      (∀ g ∈ check_9d83558788e6_1.goals, e.supported g = true) ∧
      (∀ s, check_9d83558788e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d83558788e6_1.background = some s → e.identified s = true) :=
  linked_iff check_9d83558788e6_1 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，激发市场活力和社会创造力，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a23cba3fdac8_1 : Rule :=
  ⟨["持续优化营商环境", "维护经营主体合法权益", "激发市场活力和社会创造力", "推动高质量发展"], some "根据国务院《优化营商环境条例》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a23cba3fdac8_1 (e : Review) :
    linked check_a23cba3fdac8_1 e = true ↔ e.sameVersion = true ∧ check_a23cba3fdac8_1.goals ≠ [] ∧
      (∀ g ∈ check_a23cba3fdac8_1.goals, e.supported g = true) ∧
      (∀ s, check_a23cba3fdac8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a23cba3fdac8_1.background = some s → e.identified s = true) :=
  linked_iff check_a23cba3fdac8_1 e
set_option maxRecDepth 4096 in
example : tests check_a23cba3fdac8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第一条（节选）　为了发展体育事业，增强各族人民体质，提高体育运动水平，促进社会全面进步，根据《中华人民共和国体育法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bd907d978046_1 : Rule :=
  ⟨["发展体育事业", "增强各族人民体质", "提高体育运动水平", "促进社会全面进步"], some "根据《中华人民共和国体育法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_bd907d978046_1 (e : Review) :
    linked check_bd907d978046_1 e = true ↔ e.sameVersion = true ∧ check_bd907d978046_1.goals ≠ [] ∧
      (∀ g ∈ check_bd907d978046_1.goals, e.supported g = true) ∧
      (∀ s, check_bd907d978046_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bd907d978046_1.background = some s → e.identified s = true) :=
  linked_iff check_bd907d978046_1 e
set_option maxRecDepth 4096 in
example : tests check_bd907d978046_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第一条（节选）　为了提高行政效能，促进政务服务便利化，建设服务型政府，推动高质量发展，根据《中华人民共和国行政许可法》《优化营商环境条例》《国务院关于在线政务服务的若干规定》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cd4ddf46377b_1 : Rule :=
  ⟨["提高行政效能", "促进政务服务便利化", "建设服务型政府", "推动高质量发展"], some "根据《中华人民共和国行政许可法》《优化营商环境条例》《国务院关于在线政务服务的若干规定》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_cd4ddf46377b_1 (e : Review) :
    linked check_cd4ddf46377b_1 e = true ↔ e.sameVersion = true ∧ check_cd4ddf46377b_1.goals ≠ [] ∧
      (∀ g ∈ check_cd4ddf46377b_1.goals, e.supported g = true) ∧
      (∀ s, check_cd4ddf46377b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cd4ddf46377b_1.background = some s → e.identified s = true) :=
  linked_iff check_cd4ddf46377b_1 e
set_option maxRecDepth 4096 in
example : tests check_cd4ddf46377b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第一条（节选）　为了促进新型墙体材料发展应用，保护土地资源和生态环境，促进资源循环利用，推进经济和社会可持续发展，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_81bfcdd69b4b_1 : Rule :=
  ⟨["促进新型墙体材料发展应用", "保护土地资源和生态环境", "促进资源循环利用", "推进经济和社会可持续发展"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_81bfcdd69b4b_1 (e : Review) :
    linked check_81bfcdd69b4b_1 e = true ↔ e.sameVersion = true ∧ check_81bfcdd69b4b_1.goals ≠ [] ∧
      (∀ g ∈ check_81bfcdd69b4b_1.goals, e.supported g = true) ∧
      (∀ s, check_81bfcdd69b4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81bfcdd69b4b_1.background = some s → e.identified s = true) :=
  linked_iff check_81bfcdd69b4b_1 e
set_option maxRecDepth 4096 in
example : tests check_81bfcdd69b4b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第一条（节选）　为了坚持和加强党对信访工作的全面领导，保持党和政府同人民群众的密切联系，维护群众合法权益，化解信访突出问题，促进社会和谐稳定，根据中共中央、国务院《信访工作条例》和相关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8e0f9d24a332_1 : Rule :=
  ⟨["坚持和加强党对信访工作的全面领导", "保持党和政府同人民群众的密切联系", "维护群众合法权益", "化解信访突出问题", "促进社会和谐稳定"], some "根据中共中央、国务院《信访工作条例》和相关法律法规", some "结合自治区实际"⟩
theorem rule_8e0f9d24a332_1 (e : Review) :
    linked check_8e0f9d24a332_1 e = true ↔ e.sameVersion = true ∧ check_8e0f9d24a332_1.goals ≠ [] ∧
      (∀ g ∈ check_8e0f9d24a332_1.goals, e.supported g = true) ∧
      (∀ s, check_8e0f9d24a332_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e0f9d24a332_1.background = some s → e.identified s = true) :=
  linked_iff check_8e0f9d24a332_1 e
set_option maxRecDepth 4096 in
example : tests check_8e0f9d24a332_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第一条（节选）　为了提升公共图书馆服务效能，促进公共图书馆事业高质量发展，保障公民基本文化权益，提高公民科学文化素质和社会文明程度，坚定文化自信，推进文化润疆，铸牢中华民族共同体意识，根据《中华人民共和国公共图书馆法》等有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_31c23086a215_1 : Rule :=
  ⟨["提升公共图书馆服务效能", "促进公共图书馆事业高质量发展", "保障公民基本文化权益", "提高公民科学文化素质和社会文明程度", "坚定文化自信", "推进文化润疆", "铸牢中华民族共同体意识"], some "根据《中华人民共和国公共图书馆法》等有关法律、法规", some "结合自治区实际"⟩
theorem rule_31c23086a215_1 (e : Review) :
    linked check_31c23086a215_1 e = true ↔ e.sameVersion = true ∧ check_31c23086a215_1.goals ≠ [] ∧
      (∀ g ∈ check_31c23086a215_1.goals, e.supported g = true) ∧
      (∀ s, check_31c23086a215_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_31c23086a215_1.background = some s → e.identified s = true) :=
  linked_iff check_31c23086a215_1 e
set_option maxRecDepth 4096 in
example : tests check_31c23086a215_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第一条（节选）　为加强公路建设工程质量监督管理，规范公路建设工程从业单位和质量监督管理部门的行为，保障公路建设工程质量，根据《中华人民共和国公路法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_296239ff5565_1 : Rule :=
  ⟨["加强公路建设工程质量监督管理", "规范公路建设工程从业单位和质量监督管理部门的行为", "保障公路建设工程质量"], some "根据《中华人民共和国公路法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_296239ff5565_1 (e : Review) :
    linked check_296239ff5565_1 e = true ↔ e.sameVersion = true ∧ check_296239ff5565_1.goals ≠ [] ∧
      (∀ g ∈ check_296239ff5565_1.goals, e.supported g = true) ∧
      (∀ s, check_296239ff5565_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_296239ff5565_1.background = some s → e.identified s = true) :=
  linked_iff check_296239ff5565_1 e
set_option maxRecDepth 4096 in
example : tests check_296239ff5565_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第一条（节选）　为了促进农业机械化，提高农业综合生产能力，建设现代农业，根据《中华人民共和国农业机械化促进法》等有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1feeab2ab626_1 : Rule :=
  ⟨["促进农业机械化", "提高农业综合生产能力", "建设现代农业"], some "根据《中华人民共和国农业机械化促进法》等有关法律、法规", some "结合自治区实际"⟩
theorem rule_1feeab2ab626_1 (e : Review) :
    linked check_1feeab2ab626_1 e = true ↔ e.sameVersion = true ∧ check_1feeab2ab626_1.goals ≠ [] ∧
      (∀ g ∈ check_1feeab2ab626_1.goals, e.supported g = true) ∧
      (∀ s, check_1feeab2ab626_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1feeab2ab626_1.background = some s → e.identified s = true) :=
  linked_iff check_1feeab2ab626_1 e
set_option maxRecDepth 4096 in
example : tests check_1feeab2ab626_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第一条（节选）　为了加强农村公路的建设、养护、管理和运营，促进农村公路事业发展，适应人民群众生产生活需要，服务和支撑乡村振兴，推进和保障农业农村现代化，根据《中华人民共和国公路法》和国务院《公路安全保护条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2cee74f49287_1 : Rule :=
  ⟨["加强农村公路的建设、养护、管理和运营", "促进农村公路事业发展", "适应人民群众生产生活需要", "服务和支撑乡村振兴", "推进和保障农业农村现代化"], some "根据《中华人民共和国公路法》和国务院《公路安全保护条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_2cee74f49287_1 (e : Review) :
    linked check_2cee74f49287_1 e = true ↔ e.sameVersion = true ∧ check_2cee74f49287_1.goals ≠ [] ∧
      (∀ g ∈ check_2cee74f49287_1.goals, e.supported g = true) ∧
      (∀ s, check_2cee74f49287_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2cee74f49287_1.background = some s → e.identified s = true) :=
  linked_iff check_2cee74f49287_1 e
set_option maxRecDepth 4096 in
example : tests check_2cee74f49287_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第一条（节选）　为加强农村集体经济组织资产管理，保护农村集体经济组织资产所有者、经营者的合法权益，增加集体积累，促进社会主义市场经济健康发展，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_381786643e01_1 : Rule :=
  ⟨["加强农村集体经济组织资产管理", "保护农村集体经济组织资产所有者、经营者的合法权益", "增加集体积累", "促进社会主义市场经济健康发展"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_381786643e01_1 (e : Review) :
    linked check_381786643e01_1 e = true ↔ e.sameVersion = true ∧ check_381786643e01_1.goals ≠ [] ∧
      (∀ g ∈ check_381786643e01_1.goals, e.supported g = true) ∧
      (∀ s, check_381786643e01_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_381786643e01_1.background = some s → e.identified s = true) :=
  linked_iff check_381786643e01_1 e
set_option maxRecDepth 4096 in
example : tests check_381786643e01_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第一条（节选）　为了加强农田地膜管理，防治农业面源污染，保护农业生态环境，推进农业绿色高质量发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dc94de050e7d_1 : Rule :=
  ⟨["加强农田地膜管理", "防治农业面源污染", "保护农业生态环境", "推进农业绿色高质量发展"], some "根据《中华人民共和国生态环境法典》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_dc94de050e7d_1 (e : Review) :
    linked check_dc94de050e7d_1 e = true ↔ e.sameVersion = true ∧ check_dc94de050e7d_1.goals ≠ [] ∧
      (∀ g ∈ check_dc94de050e7d_1.goals, e.supported g = true) ∧
      (∀ s, check_dc94de050e7d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dc94de050e7d_1.background = some s → e.identified s = true) :=
  linked_iff check_dc94de050e7d_1 e
set_option maxRecDepth 4096 in
example : tests check_dc94de050e7d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第一条（节选）　为了加快农田水利发展，改善农业生产条件，提高农业综合生产能力，保障粮食安全，根据《中华人民共和国水法》、国务院《农田水利条例》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9c89897a85b7_1 : Rule :=
  ⟨["加快农田水利发展", "改善农业生产条件", "提高农业综合生产能力", "保障粮食安全"], some "根据《中华人民共和国水法》、国务院《农田水利条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_9c89897a85b7_1 (e : Review) :
    linked check_9c89897a85b7_1 e = true ↔ e.sameVersion = true ∧ check_9c89897a85b7_1.goals ≠ [] ∧
      (∀ g ∈ check_9c89897a85b7_1.goals, e.supported g = true) ∧
      (∀ s, check_9c89897a85b7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9c89897a85b7_1.background = some s → e.identified s = true) :=
  linked_iff check_9c89897a85b7_1 e
set_option maxRecDepth 4096 in
example : tests check_9c89897a85b7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第一条（节选）　为了普及南疆地区高中阶段教育，提高教学质量，促进教育事业发展，根据《中华人民共和国教育法》《中华人民共和国职业教育法》等有关法律、法规规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b0c8c12349de_1 : Rule :=
  ⟨["普及南疆地区高中阶段教育", "提高教学质量", "促进教育事业发展"], some "根据《中华人民共和国教育法》《中华人民共和国职业教育法》等有关法律、法规规定", some "结合自治区实际"⟩
theorem rule_b0c8c12349de_1 (e : Review) :
    linked check_b0c8c12349de_1 e = true ↔ e.sameVersion = true ∧ check_b0c8c12349de_1.goals ≠ [] ∧
      (∀ g ∈ check_b0c8c12349de_1.goals, e.supported g = true) ∧
      (∀ s, check_b0c8c12349de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b0c8c12349de_1.background = some s → e.identified s = true) :=
  linked_iff check_b0c8c12349de_1 e
set_option maxRecDepth 4096 in
example : tests check_b0c8c12349de_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第一条（节选）　为加强企业事业单位的民主政治建设，依法保障职工参与民主决策、民主管理和民主监督的权利，维护职工合法权益，促进企业事业单位发展，根据有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fcf4b47e77f3_1 : Rule :=
  ⟨["加强企业事业单位的民主政治建设", "依法保障职工参与民主决策、民主管理和民主监督的权利", "维护职工合法权益", "促进企业事业单位发展"], some "根据有关法律法规", some "结合自治区实际"⟩
theorem rule_fcf4b47e77f3_1 (e : Review) :
    linked check_fcf4b47e77f3_1 e = true ↔ e.sameVersion = true ∧ check_fcf4b47e77f3_1.goals ≠ [] ∧
      (∀ g ∈ check_fcf4b47e77f3_1.goals, e.supported g = true) ∧
      (∀ s, check_fcf4b47e77f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fcf4b47e77f3_1.background = some s → e.identified s = true) :=
  linked_iff check_fcf4b47e77f3_1 e
set_option maxRecDepth 4096 in
example : tests check_fcf4b47e77f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第一条（节选）　为了加强自治区历史文化名城、街区、历史建筑的保护和管理，传承发展优秀历史文化遗产，坚定文化自信，铸牢中华民族共同体意识，保护城市传统风貌及地方、民族特色，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_db524b3a98be_1 : Rule :=
  ⟨["加强自治区历史文化名城、街区、历史建筑的保护和管理", "传承发展优秀历史文化遗产", "坚定文化自信", "铸牢中华民族共同体意识", "保护城市传统风貌及地方、民族特色"], some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》", some "结合自治区实际"⟩
theorem rule_db524b3a98be_1 (e : Review) :
    linked check_db524b3a98be_1 e = true ↔ e.sameVersion = true ∧ check_db524b3a98be_1.goals ≠ [] ∧
      (∀ g ∈ check_db524b3a98be_1.goals, e.supported g = true) ∧
      (∀ s, check_db524b3a98be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db524b3a98be_1.background = some s → e.identified s = true) :=
  linked_iff check_db524b3a98be_1 e
set_option maxRecDepth 4096 in
example : tests check_db524b3a98be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第一条（节选）　为了推进发展规划工作的规范化、制度化，提高发展规划的科学性，加强发展规划的管理，保障发展规划的实施，发挥发展规划在经济社会发展中的指导和调控作用，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5d7268523e8a_1 : Rule :=
  ⟨["推进发展规划工作的规范化、制度化", "提高发展规划的科学性", "加强发展规划的管理", "保障发展规划的实施", "发挥发展规划在经济社会发展中的指导和调控作用"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_5d7268523e8a_1 (e : Review) :
    linked check_5d7268523e8a_1 e = true ↔ e.sameVersion = true ∧ check_5d7268523e8a_1.goals ≠ [] ∧
      (∀ g ∈ check_5d7268523e8a_1.goals, e.supported g = true) ∧
      (∀ s, check_5d7268523e8a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5d7268523e8a_1.background = some s → e.identified s = true) :=
  linked_iff check_5d7268523e8a_1 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第一条（节选）　为了促进自治区口岸经济高质量发展，推进丝绸之路经济带核心区建设，服务构建新发展格局，扩大高水平对内对外开放，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a60e4d438bfa_1 : Rule :=
  ⟨["促进自治区口岸经济高质量发展", "推进丝绸之路经济带核心区建设", "服务构建新发展格局", "扩大高水平对内对外开放"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a60e4d438bfa_1 (e : Review) :
    linked check_a60e4d438bfa_1 e = true ↔ e.sameVersion = true ∧ check_a60e4d438bfa_1.goals ≠ [] ∧
      (∀ g ∈ check_a60e4d438bfa_1.goals, e.supported g = true) ∧
      (∀ s, check_a60e4d438bfa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a60e4d438bfa_1.background = some s → e.identified s = true) :=
  linked_iff check_a60e4d438bfa_1 e
set_option maxRecDepth 4096 in
example : tests check_a60e4d438bfa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第一条（节选）　为了加强司法鉴定管理，规范司法鉴定活动，提高司法鉴定质量和公信力，维护当事人合法权益，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4a59f2d6ac94_1 : Rule :=
  ⟨["加强司法鉴定管理", "规范司法鉴定活动", "提高司法鉴定质量和公信力", "维护当事人合法权益", "促进司法公正"], some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_4a59f2d6ac94_1 (e : Review) :
    linked check_4a59f2d6ac94_1 e = true ↔ e.sameVersion = true ∧ check_4a59f2d6ac94_1.goals ≠ [] ∧
      (∀ g ∈ check_4a59f2d6ac94_1.goals, e.supported g = true) ∧
      (∀ s, check_4a59f2d6ac94_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a59f2d6ac94_1.background = some s → e.identified s = true) :=
  linked_iff check_4a59f2d6ac94_1 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第一条（节选）　为加强规范性文件备案审查工作，维护国家法制统一，保障公民、法人和其他组织的合法权益，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b10fe4d451d5_1 : Rule :=
  ⟨["加强规范性文件备案审查工作", "维护国家法制统一", "保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》", some "结合自治区实际"⟩
theorem rule_b10fe4d451d5_1 (e : Review) :
    linked check_b10fe4d451d5_1 e = true ↔ e.sameVersion = true ∧ check_b10fe4d451d5_1.goals ≠ [] ∧
      (∀ g ∈ check_b10fe4d451d5_1.goals, e.supported g = true) ∧
      (∀ s, check_b10fe4d451d5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b10fe4d451d5_1.background = some s → e.identified s = true) :=
  linked_iff check_b10fe4d451d5_1 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第一条（节选）　为了加强交河故城遗址的保护和管理，根据《中华人民共和国文物保护法》及有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_06d78f834f30_1 : Rule :=
  ⟨["加强交河故城遗址的保护和管理"], some "根据《中华人民共和国文物保护法》及有关法律、法规", none⟩
theorem rule_06d78f834f30_1 (e : Review) :
    linked check_06d78f834f30_1 e = true ↔ e.sameVersion = true ∧ check_06d78f834f30_1.goals ≠ [] ∧
      (∀ g ∈ check_06d78f834f30_1.goals, e.supported g = true) ∧
      (∀ s, check_06d78f834f30_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06d78f834f30_1.background = some s → e.identified s = true) :=
  linked_iff check_06d78f834f30_1 e
set_option maxRecDepth 4096 in
example : tests check_06d78f834f30_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第一条（节选）　为了规范商品交易市场的秩序，加强对商品交易市场的监督管理，保护市场开办者、经营者和消费者的合法权益，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d1a373923578_1 : Rule :=
  ⟨["规范商品交易市场的秩序", "加强对商品交易市场的监督管理", "保护市场开办者、经营者和消费者的合法权益"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_d1a373923578_1 (e : Review) :
    linked check_d1a373923578_1 e = true ↔ e.sameVersion = true ∧ check_d1a373923578_1.goals ≠ [] ∧
      (∀ g ∈ check_d1a373923578_1.goals, e.supported g = true) ∧
      (∀ s, check_d1a373923578_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d1a373923578_1.background = some s → e.identified s = true) :=
  linked_iff check_d1a373923578_1 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第一条（节选）　为了加强喀什古城保护，合理利用喀什古城资源，继承和弘扬中华民族优秀历史文化，促进各民族交往交流交融，铸牢中华民族共同体意识，根据国务院《历史文化名城名镇名村保护条例》等法律、法规，结合喀什古城实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_57cd084872b5_1 : Rule :=
  ⟨["加强喀什古城保护", "合理利用喀什古城资源", "继承和弘扬中华民族优秀历史文化", "促进各民族交往交流交融", "铸牢中华民族共同体意识"], some "根据国务院《历史文化名城名镇名村保护条例》等法律、法规", some "结合喀什古城实际"⟩
theorem rule_57cd084872b5_1 (e : Review) :
    linked check_57cd084872b5_1 e = true ↔ e.sameVersion = true ∧ check_57cd084872b5_1.goals ≠ [] ∧
      (∀ g ∈ check_57cd084872b5_1.goals, e.supported g = true) ∧
      (∀ s, check_57cd084872b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57cd084872b5_1.background = some s → e.identified s = true) :=
  linked_iff check_57cd084872b5_1 e
set_option maxRecDepth 4096 in
example : tests check_57cd084872b5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第一条（节选）　为了加强对国家建设项目的审计监督，促进国家建设项目规范管理，提高投资效益，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》及其他有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4d7b8990ed61_1 : Rule :=
  ⟨["加强对国家建设项目的审计监督", "促进国家建设项目规范管理", "提高投资效益"], some "根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》及其他有关法律、法规", some "结合自治区实际"⟩
theorem rule_4d7b8990ed61_1 (e : Review) :
    linked check_4d7b8990ed61_1 e = true ↔ e.sameVersion = true ∧ check_4d7b8990ed61_1.goals ≠ [] ∧
      (∀ g ∈ check_4d7b8990ed61_1.goals, e.supported g = true) ∧
      (∀ s, check_4d7b8990ed61_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4d7b8990ed61_1.background = some s → e.identified s = true) :=
  linked_iff check_4d7b8990ed61_1 e
set_option maxRecDepth 4096 in
example : tests check_4d7b8990ed61_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第一条（节选）　为了加强地下水资源保护和管理，科学利用地下水资源，维护生态安全，保障经济社会可持续发展，根据《中华人民共和国水法》及有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3eeed51b503f_1 : Rule :=
  ⟨["加强地下水资源保护和管理", "科学利用地下水资源", "维护生态安全", "保障经济社会可持续发展"], some "根据《中华人民共和国水法》及有关法律、法规", some "结合自治区实际"⟩
theorem rule_3eeed51b503f_1 (e : Review) :
    linked check_3eeed51b503f_1 e = true ↔ e.sameVersion = true ∧ check_3eeed51b503f_1.goals ≠ [] ∧
      (∀ g ∈ check_3eeed51b503f_1.goals, e.supported g = true) ∧
      (∀ s, check_3eeed51b503f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3eeed51b503f_1.background = some s → e.identified s = true) :=
  linked_iff check_3eeed51b503f_1 e
set_option maxRecDepth 4096 in
example : tests check_3eeed51b503f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第一条（节选）　为了保护和改善地质环境，推进生态文明建设，维护生态环境安全，促进经济高质量发展，根据《中华人民共和国生态环境法典》《中华人民共和国矿产资源法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5338eb723ebe_1 : Rule :=
  ⟨["保护和改善地质环境", "推进生态文明建设", "维护生态环境安全", "促进经济高质量发展"], some "根据《中华人民共和国生态环境法典》《中华人民共和国矿产资源法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_5338eb723ebe_1 (e : Review) :
    linked check_5338eb723ebe_1 e = true ↔ e.sameVersion = true ∧ check_5338eb723ebe_1.goals ≠ [] ∧
      (∀ g ∈ check_5338eb723ebe_1.goals, e.supported g = true) ∧
      (∀ s, check_5338eb723ebe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5338eb723ebe_1.background = some s → e.identified s = true) :=
  linked_iff check_5338eb723ebe_1 e
set_option maxRecDepth 4096 in
example : tests check_5338eb723ebe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第一条（节选）　为了加强坎儿井的保护、传承和利用，继承中华民族历史文化遗产，弘扬中华优秀传统文化，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b4af8d981ad3_1 : Rule :=
  ⟨["加强坎儿井的保护、传承和利用", "继承中华民族历史文化遗产", "弘扬中华优秀传统文化"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_b4af8d981ad3_1 (e : Review) :
    linked check_b4af8d981ad3_1 e = true ↔ e.sameVersion = true ∧ check_b4af8d981ad3_1.goals ≠ [] ∧
      (∀ g ∈ check_b4af8d981ad3_1.goals, e.supported g = true) ∧
      (∀ s, check_b4af8d981ad3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b4af8d981ad3_1.background = some s → e.identified s = true) :=
  linked_iff check_b4af8d981ad3_1 e
set_option maxRecDepth 4096 in
example : tests check_b4af8d981ad3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第一条（节选）　为规范城市房屋权属登记行为，保障房地产交易安全，维护房屋权利人的合法权益，依据《中华人民共和国物权法》、《中华人民共和国城市房地产管理法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9305dbd0e8f0_1 : Rule :=
  ⟨["规范城市房屋权属登记行为", "保障房地产交易安全", "维护房屋权利人的合法权益"], some "依据《中华人民共和国物权法》、《中华人民共和国城市房地产管理法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_9305dbd0e8f0_1 (e : Review) :
    linked check_9305dbd0e8f0_1 e = true ↔ e.sameVersion = true ∧ check_9305dbd0e8f0_1.goals ≠ [] ∧
      (∀ g ∈ check_9305dbd0e8f0_1.goals, e.supported g = true) ∧
      (∀ s, check_9305dbd0e8f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9305dbd0e8f0_1.background = some s → e.identified s = true) :=
  linked_iff check_9305dbd0e8f0_1 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第一条（节选）　为了规范城镇供热管理，实现安全稳定供热，提高城镇供热服务质量，维护供热用热双方合法权益，保障和改善民生，促进节能降碳，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ce80f8961a30_1 : Rule :=
  ⟨["规范城镇供热管理", "实现安全稳定供热", "提高城镇供热服务质量", "维护供热用热双方合法权益", "保障和改善民生", "促进节能降碳"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_ce80f8961a30_1 (e : Review) :
    linked check_ce80f8961a30_1 e = true ↔ e.sameVersion = true ∧ check_ce80f8961a30_1.goals ≠ [] ∧
      (∀ g ∈ check_ce80f8961a30_1.goals, e.supported g = true) ∧
      (∀ s, check_ce80f8961a30_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce80f8961a30_1.background = some s → e.identified s = true) :=
  linked_iff check_ce80f8961a30_1 e
set_option maxRecDepth 4096 in
example : tests check_ce80f8961a30_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第一条（节选）　为了加强城镇生活垃圾管理，改善人居环境，保障公众健康，提高社会文明程度，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_75d4392dc205_1 : Rule :=
  ⟨["加强城镇生活垃圾管理", "改善人居环境", "保障公众健康", "提高社会文明程度", "促进生态文明建设和经济社会高质量发展"], some "根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_75d4392dc205_1 (e : Review) :
    linked check_75d4392dc205_1 e = true ↔ e.sameVersion = true ∧ check_75d4392dc205_1.goals ≠ [] ∧
      (∀ g ∈ check_75d4392dc205_1.goals, e.supported g = true) ∧
      (∀ s, check_75d4392dc205_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_75d4392dc205_1.background = some s → e.identified s = true) :=
  linked_iff check_75d4392dc205_1 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第一条（节选）　为了合理利用和节约、保护、管理塔里木河流域水资源，维护生态平衡，确保塔里木河流域综合治理目标的实现和流域内国民经济和社会的可持续发展，根据《中华人民共和国水法》及有关法律、法规，结合塔里木河流域实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8786994bacf9_1 : Rule :=
  ⟨["合理利用和节约、保护、管理塔里木河流域水资源", "维护生态平衡", "确保塔里木河流域综合治理目标的实现和流域内国民经济和社会的可持续发展"], some "根据《中华人民共和国水法》及有关法律、法规", some "结合塔里木河流域实际"⟩
theorem rule_8786994bacf9_1 (e : Review) :
    linked check_8786994bacf9_1 e = true ↔ e.sameVersion = true ∧ check_8786994bacf9_1.goals ≠ [] ∧
      (∀ g ∈ check_8786994bacf9_1.goals, e.supported g = true) ∧
      (∀ s, check_8786994bacf9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8786994bacf9_1.background = some s → e.identified s = true) :=
  linked_iff check_8786994bacf9_1 e
set_option maxRecDepth 4096 in
example : tests check_8786994bacf9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第一条（节选）　为保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_651d17aa03ad_1 : Rule :=
  ⟨["保护和改善环境", "防治大气污染", "保障公众健康", "推进生态文明建设"], some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》和有关法律法规", some "结合自治区实际"⟩
theorem rule_651d17aa03ad_1 (e : Review) :
    linked check_651d17aa03ad_1 e = true ↔ e.sameVersion = true ∧ check_651d17aa03ad_1.goals ≠ [] ∧
      (∀ g ∈ check_651d17aa03ad_1.goals, e.supported g = true) ∧
      (∀ s, check_651d17aa03ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_651d17aa03ad_1.background = some s → e.identified s = true) :=
  linked_iff check_651d17aa03ad_1 e
set_option maxRecDepth 4096 in
example : tests check_651d17aa03ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第一条（节选）　为了加强天山自然遗产地保护与管理，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9ad033b7f82c_1 : Rule :=
  ⟨["加强天山自然遗产地保护与管理"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_9ad033b7f82c_1 (e : Review) :
    linked check_9ad033b7f82c_1 e = true ↔ e.sameVersion = true ∧ check_9ad033b7f82c_1.goals ≠ [] ∧
      (∀ g ∈ check_9ad033b7f82c_1.goals, e.supported g = true) ∧
      (∀ s, check_9ad033b7f82c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ad033b7f82c_1.background = some s → e.identified s = true) :=
  linked_iff check_9ad033b7f82c_1 e
set_option maxRecDepth 4096 in
example : tests check_9ad033b7f82c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第一条（节选）　为了规范奶业生产经营秩序，保证乳品质量安全，维护生产经营者和消费者合法权益，促进自治区奶业持续健康发展，根据《中华人民共和国食品安全法》、国务院《乳品质量安全监督管理条例》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_501be4bbe817_1 : Rule :=
  ⟨["规范奶业生产经营秩序", "保证乳品质量安全", "维护生产经营者和消费者合法权益", "促进自治区奶业持续健康发展"], some "根据《中华人民共和国食品安全法》、国务院《乳品质量安全监督管理条例》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_501be4bbe817_1 (e : Review) :
    linked check_501be4bbe817_1 e = true ↔ e.sameVersion = true ∧ check_501be4bbe817_1.goals ≠ [] ∧
      (∀ g ∈ check_501be4bbe817_1.goals, e.supported g = true) ∧
      (∀ s, check_501be4bbe817_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_501be4bbe817_1.background = some s → e.identified s = true) :=
  linked_iff check_501be4bbe817_1 e
set_option maxRecDepth 4096 in
example : tests check_501be4bbe817_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬和践行社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6f3e0f6994b1_1 : Rule :=
  ⟨["保障妇女的合法权益", "促进男女平等和妇女全面发展", "充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬和践行社会主义核心价值观"], some "根据《中华人民共和国妇女权益保障法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_6f3e0f6994b1_1 (e : Review) :
    linked check_6f3e0f6994b1_1 e = true ↔ e.sameVersion = true ∧ check_6f3e0f6994b1_1.goals ≠ [] ∧
      (∀ g ∈ check_6f3e0f6994b1_1.goals, e.supported g = true) ∧
      (∀ s, check_6f3e0f6994b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6f3e0f6994b1_1.background = some s → e.identified s = true) :=
  linked_iff check_6f3e0f6994b1_1 e
set_option maxRecDepth 4096 in
example : tests check_6f3e0f6994b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、国务院《宗教事务条例》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bffa01816302_1 : Rule :=
  ⟨["保障公民宗教信仰自由", "维护宗教和睦与社会和谐", "规范宗教事务管理", "提高宗教工作法治化水平"], some "根据宪法、国务院《宗教事务条例》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_bffa01816302_1 (e : Review) :
    linked check_bffa01816302_1 e = true ↔ e.sameVersion = true ∧ check_bffa01816302_1.goals ≠ [] ∧
      (∀ g ∈ check_bffa01816302_1.goals, e.supported g = true) ∧
      (∀ s, check_bffa01816302_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bffa01816302_1.background = some s → e.identified s = true) :=
  linked_iff check_bffa01816302_1 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第一条（节选）　为改善中小企业经营环境，维护中小企业合法权益，促进中小企业健康发展，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_161f631e2ab9_1 : Rule :=
  ⟨["改善中小企业经营环境", "维护中小企业合法权益", "促进中小企业健康发展", "发挥中小企业在国民经济和社会发展中的重要作用"], some "根据《中华人民共和国中小企业促进法》等法律法规", some "结合自治区实际"⟩
theorem rule_161f631e2ab9_1 (e : Review) :
    linked check_161f631e2ab9_1 e = true ↔ e.sameVersion = true ∧ check_161f631e2ab9_1.goals ≠ [] ∧
      (∀ g ∈ check_161f631e2ab9_1.goals, e.supported g = true) ∧
      (∀ s, check_161f631e2ab9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_161f631e2ab9_1.background = some s → e.identified s = true) :=
  linked_iff check_161f631e2ab9_1 e
set_option maxRecDepth 4096 in
example : tests check_161f631e2ab9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，推动经济社会高质量发展，加快建设创新型新疆，根据《中华人民共和国促进科技成果转化法》及有关法律、行政法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_949a73e321a1_1 : Rule :=
  ⟨["促进科技成果转化为现实生产力", "规范科技成果转化活动", "推动经济社会高质量发展", "加快建设创新型新疆"], some "根据《中华人民共和国促进科技成果转化法》及有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_949a73e321a1_1 (e : Review) :
    linked check_949a73e321a1_1 e = true ↔ e.sameVersion = true ∧ check_949a73e321a1_1.goals ≠ [] ∧
      (∀ g ∈ check_949a73e321a1_1.goals, e.supported g = true) ∧
      (∀ s, check_949a73e321a1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_949a73e321a1_1.background = some s → e.identified s = true) :=
  linked_iff check_949a73e321a1_1 e
set_option maxRecDepth 4096 in
example : tests check_949a73e321a1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第一条（节选）　为了加强公路的建设和管理，促进公路事业发展，适应经济建设和人民生活需要，根据《中华人民共和国公路法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_abedd4760fa5_1 : Rule :=
  ⟨["加强公路的建设和管理", "促进公路事业发展", "适应经济建设和人民生活需要"], some "根据《中华人民共和国公路法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_abedd4760fa5_1 (e : Review) :
    linked check_abedd4760fa5_1 e = true ↔ e.sameVersion = true ∧ check_abedd4760fa5_1.goals ≠ [] ∧
      (∀ g ∈ check_abedd4760fa5_1.goals, e.supported g = true) ∧
      (∀ s, check_abedd4760fa5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_abedd4760fa5_1.background = some s → e.identified s = true) :=
  linked_iff check_abedd4760fa5_1 e
set_option maxRecDepth 4096 in
example : tests check_abedd4760fa5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第一条（节选）　为加快科技成果和实用技术在农业上的推广应用，保障和促进高产、优质、高效农业的发展，根据《中华人民共和国农业技术推广法》，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_66632dc0095a_1 : Rule :=
  ⟨["加快科技成果和实用技术在农业上的推广应用", "保障和促进高产、优质、高效农业的发展"], some "根据《中华人民共和国农业技术推广法》", some "结合自治区实际"⟩
theorem rule_66632dc0095a_1 (e : Review) :
    linked check_66632dc0095a_1 e = true ↔ e.sameVersion = true ∧ check_66632dc0095a_1.goals ≠ [] ∧
      (∀ g ∈ check_66632dc0095a_1.goals, e.supported g = true) ∧
      (∀ s, check_66632dc0095a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_66632dc0095a_1.background = some s → e.identified s = true) :=
  linked_iff check_66632dc0095a_1 e
set_option maxRecDepth 4096 in
example : tests check_66632dc0095a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众身体健康和生命安全，促进农业和农村经济健康发展，根据《中华人民共和国农产品质量安全法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_45f2a7fda67e_1 : Rule :=
  ⟨["保障农产品质量安全", "维护公众身体健康和生命安全", "促进农业和农村经济健康发展"], some "根据《中华人民共和国农产品质量安全法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_45f2a7fda67e_1 (e : Review) :
    linked check_45f2a7fda67e_1 e = true ↔ e.sameVersion = true ∧ check_45f2a7fda67e_1.goals ≠ [] ∧
      (∀ g ∈ check_45f2a7fda67e_1.goals, e.supported g = true) ∧
      (∀ s, check_45f2a7fda67e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_45f2a7fda67e_1.background = some s → e.identified s = true) :=
  linked_iff check_45f2a7fda67e_1 e
set_option maxRecDepth 4096 in
example : tests check_45f2a7fda67e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第一条（节选）　为了巩固和完善农村土地承包关系，维护农村土地承包经营当事人的合法权益，促进乡村振兴，加快农业农村现代化，根据《中华人民共和国农村土地承包法》和有关法律、行政法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_1a0bd231b1a7_1 : Rule :=
  ⟨["巩固和完善农村土地承包关系", "维护农村土地承包经营当事人的合法权益", "促进乡村振兴", "加快农业农村现代化"], some "根据《中华人民共和国农村土地承包法》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_1a0bd231b1a7_1 (e : Review) :
    linked check_1a0bd231b1a7_1 e = true ↔ e.sameVersion = true ∧ check_1a0bd231b1a7_1.goals ≠ [] ∧
      (∀ g ∈ check_1a0bd231b1a7_1.goals, e.supported g = true) ∧
      (∀ s, check_1a0bd231b1a7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1a0bd231b1a7_1.background = some s → e.identified s = true) :=
  linked_iff check_1a0bd231b1a7_1 e
set_option maxRecDepth 4096 in
example : tests check_1a0bd231b1a7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第一条（节选）　为了规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的发展，保护农民专业合作社及其成员的合法权益，推进农业农村现代化，根据《中华人民共和国农民专业合作社法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_1bb28c7ffae0_1 : Rule :=
  ⟨["规范农民专业合作社的组织和行为", "鼓励、支持、引导农民专业合作社的发展", "保护农民专业合作社及其成员的合法权益", "推进农业农村现代化"], some "根据《中华人民共和国农民专业合作社法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_1bb28c7ffae0_1 (e : Review) :
    linked check_1bb28c7ffae0_1 e = true ↔ e.sameVersion = true ∧ check_1bb28c7ffae0_1.goals ≠ [] ∧
      (∀ g ∈ check_1bb28c7ffae0_1.goals, e.supported g = true) ∧
      (∀ s, check_1bb28c7ffae0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1bb28c7ffae0_1.background = some s → e.identified s = true) :=
  linked_iff check_1bb28c7ffae0_1 e
set_option maxRecDepth 4096 in
example : tests check_1bb28c7ffae0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第一条（节选）　为了保障自治区各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_6b08f83b555a_1 : Rule :=
  ⟨["保障自治区各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权"], some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律规定", some "结合自治区实际"⟩
theorem rule_6b08f83b555a_1 (e : Review) :
    linked check_6b08f83b555a_1 e = true ↔ e.sameVersion = true ∧ check_6b08f83b555a_1.goals ≠ [] ∧
      (∀ g ∈ check_6b08f83b555a_1.goals, e.supported g = true) ∧
      (∀ s, check_6b08f83b555a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6b08f83b555a_1.background = some s → e.identified s = true) :=
  linked_iff check_6b08f83b555a_1 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第一条（节选）　为了实施《中华人民共和国城乡规划法》，结合自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_751548831eca_1 : Rule :=
  ⟨["实施《中华人民共和国城乡规划法》"], none, some "结合自治区实际"⟩
theorem rule_751548831eca_1 (e : Review) :
    linked check_751548831eca_1 e = true ↔ e.sameVersion = true ∧ check_751548831eca_1.goals ≠ [] ∧
      (∀ g ∈ check_751548831eca_1.goals, e.supported g = true) ∧
      (∀ s, check_751548831eca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_751548831eca_1.background = some s → e.identified s = true) :=
  linked_iff check_751548831eca_1 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第一条（节选）　为了促进高质量充分就业，推动经济发展与扩大就业相协调，铸牢中华民族共同体意识，保障社会和谐稳定，根据《中华人民共和国就业促进法》等有关法律、行政法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_b55d1ba6d076_1 : Rule :=
  ⟨["促进高质量充分就业", "推动经济发展与扩大就业相协调", "铸牢中华民族共同体意识", "保障社会和谐稳定"], some "根据《中华人民共和国就业促进法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_b55d1ba6d076_1 (e : Review) :
    linked check_b55d1ba6d076_1 e = true ↔ e.sameVersion = true ∧ check_b55d1ba6d076_1.goals ≠ [] ∧
      (∀ g ∈ check_b55d1ba6d076_1.goals, e.supported g = true) ∧
      (∀ s, check_b55d1ba6d076_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b55d1ba6d076_1.background = some s → e.identified s = true) :=
  linked_iff check_b55d1ba6d076_1 e
set_option maxRecDepth 4096 in
example : tests check_b55d1ba6d076_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第一条（节选）　为实施《中华人民共和国工会法》（以下简称《工会法》），结合自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_f78c1d920c4d_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》（以下简称《工会法》）"], none, some "结合自治区实际"⟩
theorem rule_f78c1d920c4d_1 (e : Review) :
    linked check_f78c1d920c4d_1 e = true ↔ e.sameVersion = true ∧ check_f78c1d920c4d_1.goals ≠ [] ∧
      (∀ g ∈ check_f78c1d920c4d_1.goals, e.supported g = true) ∧
      (∀ s, check_f78c1d920c4d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f78c1d920c4d_1.background = some s → e.identified s = true) :=
  linked_iff check_f78c1d920c4d_1 e
set_option maxRecDepth 4096 in
example : tests check_f78c1d920c4d_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和有关法律、法规的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_cd8a871ed4fa_1 : Rule :=
  ⟨["保护归侨、侨眷的合法权益"], some "根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_cd8a871ed4fa_1 (e : Review) :
    linked check_cd8a871ed4fa_1 e = true ↔ e.sameVersion = true ∧ check_cd8a871ed4fa_1.goals ≠ [] ∧
      (∀ g ∈ check_cd8a871ed4fa_1.goals, e.supported g = true) ∧
      (∀ s, check_cd8a871ed4fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cd8a871ed4fa_1.background = some s → e.identified s = true) :=
  linked_iff check_cd8a871ed4fa_1 e
set_option maxRecDepth 4096 in
example : tests check_cd8a871ed4fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第一条（节选）　为实施《中华人民共和国教师法》，结合自治区实际，制定本规定。
制定目的与本地前提核对
-/
def check_9ed8dc006024_1 : Rule :=
  ⟨["实施《中华人民共和国教师法》"], none, some "结合自治区实际"⟩
theorem rule_9ed8dc006024_1 (e : Review) :
    linked check_9ed8dc006024_1 e = true ↔ e.sameVersion = true ∧ check_9ed8dc006024_1.goals ≠ [] ∧
      (∀ g ∈ check_9ed8dc006024_1.goals, e.supported g = true) ∧
      (∀ s, check_9ed8dc006024_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ed8dc006024_1.background = some s → e.identified s = true) :=
  linked_iff check_9ed8dc006024_1 e
set_option maxRecDepth 4096 in
example : tests check_9ed8dc006024_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第一条（节选）　为了发展农村基层民主，维护村民的合法权益，巩固农村社会稳定和长治久安的组织基础和群众基础，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_e86281f5d44d_1 : Rule :=
  ⟨["发展农村基层民主", "维护村民的合法权益", "巩固农村社会稳定和长治久安的组织基础和群众基础", "促进社会主义新农村建设"], some "根据《中华人民共和国村民委员会组织法》", some "结合自治区实际"⟩
theorem rule_e86281f5d44d_1 (e : Review) :
    linked check_e86281f5d44d_1 e = true ↔ e.sameVersion = true ∧ check_e86281f5d44d_1.goals ≠ [] ∧
      (∀ g ∈ check_e86281f5d44d_1.goals, e.supported g = true) ∧
      (∀ s, check_e86281f5d44d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e86281f5d44d_1.background = some s → e.identified s = true) :=
  linked_iff check_e86281f5d44d_1 e
set_option maxRecDepth 4096 in
example : tests check_e86281f5d44d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第一条（节选）　为了全面推进档案事业发展，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_0a95932082e7_1 : Rule :=
  ⟨["全面推进档案事业发展"], some "根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_0a95932082e7_1 (e : Review) :
    linked check_0a95932082e7_1 e = true ↔ e.sameVersion = true ∧ check_0a95932082e7_1.goals ≠ [] ∧
      (∀ g ∈ check_0a95932082e7_1.goals, e.supported g = true) ∧
      (∀ s, check_0a95932082e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a95932082e7_1.background = some s → e.identified s = true) :=
  linked_iff check_0a95932082e7_1 e
set_option maxRecDepth 4096 in
example : tests check_0a95932082e7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第一条（节选）　为了实施《中华人民共和国测绘法》，根据有关法律、行政法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_4b95d4548d2d_1 : Rule :=
  ⟨["实施《中华人民共和国测绘法》"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_4b95d4548d2d_1 (e : Review) :
    linked check_4b95d4548d2d_1 e = true ↔ e.sameVersion = true ∧ check_4b95d4548d2d_1.goals ≠ [] ∧
      (∀ g ∈ check_4b95d4548d2d_1.goals, e.supported g = true) ∧
      (∀ s, check_4b95d4548d2d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b95d4548d2d_1.background = some s → e.identified s = true) :=
  linked_iff check_4b95d4548d2d_1 e
set_option maxRecDepth 4096 in
example : tests check_4b95d4548d2d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第一条（节选）　为了合理开发利用和保护煤炭资源，规范煤炭生产、经营活动，促进和保障煤炭行业的发展，根据《中华人民共和国煤炭法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_c204dc3959b8_1 : Rule :=
  ⟨["合理开发利用和保护煤炭资源", "规范煤炭生产、经营活动", "促进和保障煤炭行业的发展"], some "根据《中华人民共和国煤炭法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_c204dc3959b8_1 (e : Review) :
    linked check_c204dc3959b8_1 e = true ↔ e.sameVersion = true ∧ check_c204dc3959b8_1.goals ≠ [] ∧
      (∀ g ∈ check_c204dc3959b8_1.goals, e.supported g = true) ∧
      (∀ s, check_c204dc3959b8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c204dc3959b8_1.background = some s → e.identified s = true) :=
  linked_iff check_c204dc3959b8_1 e
set_option maxRecDepth 4096 in
example : tests check_c204dc3959b8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第一条（节选）　为了实施《中华人民共和国献血法》，结合自治区的实际，制定本规定。
制定目的与本地前提核对
-/
def check_eca7fd3c7a87_1 : Rule :=
  ⟨["实施《中华人民共和国献血法》"], none, some "结合自治区的实际"⟩
theorem rule_eca7fd3c7a87_1 (e : Review) :
    linked check_eca7fd3c7a87_1 e = true ↔ e.sameVersion = true ∧ check_eca7fd3c7a87_1.goals ≠ [] ∧
      (∀ g ∈ check_eca7fd3c7a87_1.goals, e.supported g = true) ∧
      (∀ s, check_eca7fd3c7a87_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eca7fd3c7a87_1.background = some s → e.identified s = true) :=
  linked_iff check_eca7fd3c7a87_1 e
set_option maxRecDepth 4096 in
example : tests check_eca7fd3c7a87_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第一条（节选）　为推动全社会节约能源，提高能源利用效率，建设资源节约型、环境友好型社会，根据《中华人民共和国节约能源法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_9c5d8ecfc70d_1 : Rule :=
  ⟨["推动全社会节约能源", "提高能源利用效率", "建设资源节约型、环境友好型社会"], some "根据《中华人民共和国节约能源法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_9c5d8ecfc70d_1 (e : Review) :
    linked check_9c5d8ecfc70d_1 e = true ↔ e.sameVersion = true ∧ check_9c5d8ecfc70d_1.goals ≠ [] ∧
      (∀ g ∈ check_9c5d8ecfc70d_1.goals, e.supported g = true) ∧
      (∀ s, check_9c5d8ecfc70d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9c5d8ecfc70d_1.background = some s → e.identified s = true) :=
  linked_iff check_9c5d8ecfc70d_1 e
set_option maxRecDepth 4096 in
example : tests check_9c5d8ecfc70d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员增强宪法意识，自觉忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《中华人民共和国宪法》《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》和有关法律的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_24cebdb68362_1 : Rule :=
  ⟨["彰显宪法权威", "激励和教育国家工作人员增强宪法意识", "自觉忠于宪法、遵守宪法、维护宪法", "加强宪法实施"], some "根据《中华人民共和国宪法》《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》和有关法律的规定", some "结合自治区实际"⟩
theorem rule_24cebdb68362_1 (e : Review) :
    linked check_24cebdb68362_1 e = true ↔ e.sameVersion = true ∧ check_24cebdb68362_1.goals ≠ [] ∧
      (∀ g ∈ check_24cebdb68362_1.goals, e.supported g = true) ∧
      (∀ s, check_24cebdb68362_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_24cebdb68362_1.background = some s → e.identified s = true) :=
  linked_iff check_24cebdb68362_1 e
set_option maxRecDepth 4096 in
example : tests check_24cebdb68362_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第一条（节选）　为了推进平安新疆建设，提高社会治理现代化水平，营造共建共治共享的社会治理格局，维护社会稳定和长治久安，根据有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3daff42bd4b6_1 : Rule :=
  ⟨["推进平安新疆建设", "提高社会治理现代化水平", "营造共建共治共享的社会治理格局", "维护社会稳定和长治久安"], some "根据有关法律法规", some "结合自治区实际"⟩
theorem rule_3daff42bd4b6_1 (e : Review) :
    linked check_3daff42bd4b6_1 e = true ↔ e.sameVersion = true ∧ check_3daff42bd4b6_1.goals ≠ [] ∧
      (∀ g ∈ check_3daff42bd4b6_1.goals, e.supported g = true) ∧
      (∀ s, check_3daff42bd4b6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3daff42bd4b6_1.background = some s → e.identified s = true) :=
  linked_iff check_3daff42bd4b6_1 e
set_option maxRecDepth 4096 in
example : tests check_3daff42bd4b6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第一条（节选）　为了规范建筑市场，加强对建筑活动的监督管理，保护当事人的合法权益，确保建筑工程的质量和安全，促进建筑业健康发展，根据《中华人民共和国民族区域自治法》、《中华人民共和国建筑法》及有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3ed6fe051900_1 : Rule :=
  ⟨["规范建筑市场", "加强对建筑活动的监督管理", "保护当事人的合法权益", "确保建筑工程的质量和安全", "促进建筑业健康发展"], some "根据《中华人民共和国民族区域自治法》、《中华人民共和国建筑法》及有关法律、法规", some "结合自治区实际"⟩
theorem rule_3ed6fe051900_1 (e : Review) :
    linked check_3ed6fe051900_1 e = true ↔ e.sameVersion = true ∧ check_3ed6fe051900_1.goals ≠ [] ∧
      (∀ g ∈ check_3ed6fe051900_1.goals, e.supported g = true) ∧
      (∀ s, check_3ed6fe051900_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3ed6fe051900_1.background = some s → e.identified s = true) :=
  linked_iff check_3ed6fe051900_1 e
set_option maxRecDepth 4096 in
example : tests check_3ed6fe051900_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第一条（节选）　为了加强数据资源管理，促进数据资源有序流通和应用，保护数据权益，保障数据安全，推进数字新疆建设，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2f1dadf24251_1 : Rule :=
  ⟨["加强数据资源管理", "促进数据资源有序流通和应用", "保护数据权益", "保障数据安全", "推进数字新疆建设"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_2f1dadf24251_1 (e : Review) :
    linked check_2f1dadf24251_1 e = true ↔ e.sameVersion = true ∧ check_2f1dadf24251_1.goals ≠ [] ∧
      (∀ g ∈ check_2f1dadf24251_1.goals, e.supported g = true) ∧
      (∀ s, check_2f1dadf24251_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2f1dadf24251_1.background = some s → e.identified s = true) :=
  linked_iff check_2f1dadf24251_1 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第一条（节选）　为了实施旅游兴疆战略，优化旅游发展环境，促进旅游业高质量发展，根据《中华人民共和国旅游法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_75d03c0d81c4_1 : Rule :=
  ⟨["实施旅游兴疆战略", "优化旅游发展环境", "促进旅游业高质量发展"], some "根据《中华人民共和国旅游法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_75d03c0d81c4_1 (e : Review) :
    linked check_75d03c0d81c4_1 e = true ↔ e.sameVersion = true ∧ check_75d03c0d81c4_1.goals ≠ [] ∧
      (∀ g ∈ check_75d03c0d81c4_1.goals, e.supported g = true) ∧
      (∀ s, check_75d03c0d81c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_75d03c0d81c4_1.background = some s → e.identified s = true) :=
  linked_iff check_75d03c0d81c4_1 e
set_option maxRecDepth 4096 in
example : tests check_75d03c0d81c4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人合法权益，创建安定和谐的成长环境，促进未成年人德智体美劳全面发展，根据《中华人民共和国未成年人保护法》和有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5206f77c34a1_1 : Rule :=
  ⟨["保护未成年人的身心健康", "保障未成年人合法权益", "创建安定和谐的成长环境", "促进未成年人德智体美劳全面发展"], some "根据《中华人民共和国未成年人保护法》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_5206f77c34a1_1 (e : Review) :
    linked check_5206f77c34a1_1 e = true ↔ e.sameVersion = true ∧ check_5206f77c34a1_1.goals ≠ [] ∧
      (∀ g ∈ check_5206f77c34a1_1.goals, e.supported g = true) ∧
      (∀ s, check_5206f77c34a1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5206f77c34a1_1.background = some s → e.identified s = true) :=
  linked_iff check_5206f77c34a1_1 e
set_option maxRecDepth 4096 in
example : tests check_5206f77c34a1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第一条（节选）　为了规范村民委员会选举工作，完善村民委员会选举制度，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_dbf913d3f972_1 : Rule :=
  ⟨["规范村民委员会选举工作", "完善村民委员会选举制度", "保障村民依法行使民主权利"], some "根据《中华人民共和国村民委员会组织法》", some "结合自治区实际"⟩
theorem rule_dbf913d3f972_1 (e : Review) :
    linked check_dbf913d3f972_1 e = true ↔ e.sameVersion = true ∧ check_dbf913d3f972_1.goals ≠ [] ∧
      (∀ g ∈ check_dbf913d3f972_1.goals, e.supported g = true) ∧
      (∀ s, check_dbf913d3f972_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dbf913d3f972_1.background = some s → e.identified s = true) :=
  linked_iff check_dbf913d3f972_1 e
set_option maxRecDepth 4096 in
example : tests check_dbf913d3f972_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学进步和技术创新，保障人身健康和生命财产安全，维护国家安全、生态环境安全，推动高质量发展，根据《中华人民共和国标准化法》和其他有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6faa9a96f8e2_1 : Rule :=
  ⟨["加强标准化工作", "提升产品和服务质量", "促进科学进步和技术创新", "保障人身健康和生命财产安全", "维护国家安全、生态环境安全", "推动高质量发展"], some "根据《中华人民共和国标准化法》和其他有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_6faa9a96f8e2_1 (e : Review) :
    linked check_6faa9a96f8e2_1 e = true ↔ e.sameVersion = true ∧ check_6faa9a96f8e2_1.goals ≠ [] ∧
      (∀ g ∈ check_6faa9a96f8e2_1.goals, e.supported g = true) ∧
      (∀ s, check_6faa9a96f8e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6faa9a96f8e2_1.background = some s → e.identified s = true) :=
  linked_iff check_6faa9a96f8e2_1 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第一条（节选）　为了提升棉花质量，规范棉花市场秩序，保护棉花生产经营者合法权益，保障棉花产业安全，推动棉花产业高质量发展，根据《中华人民共和国产品质量法》、国务院《棉花质量监督管理条例》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f236b964ad48_1 : Rule :=
  ⟨["提升棉花质量", "规范棉花市场秩序", "保护棉花生产经营者合法权益", "保障棉花产业安全", "推动棉花产业高质量发展"], some "根据《中华人民共和国产品质量法》、国务院《棉花质量监督管理条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_f236b964ad48_1 (e : Review) :
    linked check_f236b964ad48_1 e = true ↔ e.sameVersion = true ∧ check_f236b964ad48_1.goals ≠ [] ∧
      (∀ g ∈ check_f236b964ad48_1.goals, e.supported g = true) ∧
      (∀ s, check_f236b964ad48_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f236b964ad48_1.background = some s → e.identified s = true) :=
  linked_iff check_f236b964ad48_1 e
set_option maxRecDepth 4096 in
example : tests check_f236b964ad48_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第一条（节选）　为了全面推进民族团结进步事业，巩固和发展平等团结互助和谐的社会主义民族关系，促进各民族共同团结奋斗、共同繁荣发展，实现社会稳定和长治久安，根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8a20a2d4bd7c_1 : Rule :=
  ⟨["全面推进民族团结进步事业", "巩固和发展平等团结互助和谐的社会主义民族关系", "促进各民族共同团结奋斗、共同繁荣发展", "实现社会稳定和长治久安"], some "根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_8a20a2d4bd7c_1 (e : Review) :
    linked check_8a20a2d4bd7c_1 e = true ↔ e.sameVersion = true ∧ check_8a20a2d4bd7c_1.goals ≠ [] ∧
      (∀ g ∈ check_8a20a2d4bd7c_1.goals, e.supported g = true) ∧
      (∀ s, check_8a20a2d4bd7c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8a20a2d4bd7c_1.background = some s → e.identified s = true) :=
  linked_iff check_8a20a2d4bd7c_1 e
set_option maxRecDepth 4096 in
example : tests check_8a20a2d4bd7c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第一条（节选）　为加强河道管理，保障防洪安全，发挥河流湖泊的综合效益，根据《中华人民共和国水法》和《中华人民共和国河道管理条例》及国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4345d7e6c99b_1 : Rule :=
  ⟨["加强河道管理", "保障防洪安全", "发挥河流湖泊的综合效益"], some "根据《中华人民共和国水法》和《中华人民共和国河道管理条例》及国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_4345d7e6c99b_1 (e : Review) :
    linked check_4345d7e6c99b_1 e = true ↔ e.sameVersion = true ∧ check_4345d7e6c99b_1.goals ≠ [] ∧
      (∀ g ∈ check_4345d7e6c99b_1.goals, e.supported g = true) ∧
      (∀ s, check_4345d7e6c99b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4345d7e6c99b_1.background = some s → e.identified s = true) :=
  linked_iff check_4345d7e6c99b_1 e
set_option maxRecDepth 4096 in
example : tests check_4345d7e6c99b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第一条（节选）　为了加强法治宣传教育，增强全民法治观念，弘扬社会主义法治精神，建设社会主义法治文化，提高社会治理法治化水平，全面推进法治新疆建设，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ac328a986f09_1 : Rule :=
  ⟨["加强法治宣传教育", "增强全民法治观念", "弘扬社会主义法治精神", "建设社会主义法治文化", "提高社会治理法治化水平", "全面推进法治新疆建设"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_ac328a986f09_1 (e : Review) :
    linked check_ac328a986f09_1 e = true ↔ e.sameVersion = true ∧ check_ac328a986f09_1.goals ≠ [] ∧
      (∀ g ∈ check_ac328a986f09_1.goals, e.supported g = true) ∧
      (∀ s, check_ac328a986f09_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ac328a986f09_1.background = some s → e.identified s = true) :=
  linked_iff check_ac328a986f09_1 e
set_option maxRecDepth 4096 in
example : tests check_ac328a986f09_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第一条（节选）　为了加强流动人口服务管理，保障流动人口合法权益，维护社会安定和谐，促进经济社会协调发展，推进社会治理现代化，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d4995dd07292_1 : Rule :=
  ⟨["加强流动人口服务管理", "保障流动人口合法权益", "维护社会安定和谐", "促进经济社会协调发展", "推进社会治理现代化"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_d4995dd07292_1 (e : Review) :
    linked check_d4995dd07292_1 e = true ↔ e.sameVersion = true ∧ check_d4995dd07292_1.goals ≠ [] ∧
      (∀ g ∈ check_d4995dd07292_1.goals, e.supported g = true) ∧
      (∀ s, check_d4995dd07292_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4995dd07292_1.background = some s → e.identified s = true) :=
  linked_iff check_d4995dd07292_1 e
set_option maxRecDepth 4096 in
example : tests check_d4995dd07292_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第一条（节选）　为了规范涉案财物价格认定行为，保障纪检监察、司法和行政执法活动的顺利进行，维护国家利益和公共利益，保护公民、法人、其他组织合法权益，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_597bb242d9a8_1 : Rule :=
  ⟨["规范涉案财物价格认定行为", "保障纪检监察、司法和行政执法活动的顺利进行", "维护国家利益和公共利益", "保护公民、法人、其他组织合法权益"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_597bb242d9a8_1 (e : Review) :
    linked check_597bb242d9a8_1 e = true ↔ e.sameVersion = true ∧ check_597bb242d9a8_1.goals ≠ [] ∧
      (∀ g ∈ check_597bb242d9a8_1.goals, e.supported g = true) ∧
      (∀ s, check_597bb242d9a8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_597bb242d9a8_1.background = some s → e.identified s = true) :=
  linked_iff check_597bb242d9a8_1 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第一条（节选）　为尊重食用清真食品民族的饮食习惯，加强清真食品管理，规范清真食品生产经营活动，根据《中华人民共和国民族区域自治法》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_570a15be391c_1 : Rule :=
  ⟨["尊重食用清真食品民族的饮食习惯", "加强清真食品管理", "规范清真食品生产经营活动"], some "根据《中华人民共和国民族区域自治法》", some "结合自治区实际"⟩
theorem rule_570a15be391c_1 (e : Review) :
    linked check_570a15be391c_1 e = true ↔ e.sameVersion = true ∧ check_570a15be391c_1.goals ≠ [] ∧
      (∀ g ∈ check_570a15be391c_1.goals, e.supported g = true) ∧
      (∀ s, check_570a15be391c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_570a15be391c_1.background = some s → e.identified s = true) :=
  linked_iff check_570a15be391c_1 e
set_option maxRecDepth 4096 in
example : tests check_570a15be391c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第一条（节选）　为了规范物业管理活动，提升物业服务水平，维护业主、物业服务人的合法权益，营造安全文明团结和谐的生活和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4ff48313a194_1 : Rule :=
  ⟨["规范物业管理活动", "提升物业服务水平", "维护业主、物业服务人的合法权益", "营造安全文明团结和谐的生活和工作环境"], some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_4ff48313a194_1 (e : Review) :
    linked check_4ff48313a194_1 e = true ↔ e.sameVersion = true ∧ check_4ff48313a194_1.goals ≠ [] ∧
      (∀ g ∈ check_4ff48313a194_1.goals, e.supported g = true) ∧
      (∀ s, check_4ff48313a194_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4ff48313a194_1.background = some s → e.identified s = true) :=
  linked_iff check_4ff48313a194_1 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第一条（节选）　为了加强人类非物质文化遗产代表作玛纳斯史诗的保护，继承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f1681b35eb3d_1 : Rule :=
  ⟨["加强人类非物质文化遗产代表作玛纳斯史诗的保护", "继承和弘扬中华优秀传统文化"], some "根据《中华人民共和国非物质文化遗产法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_f1681b35eb3d_1 (e : Review) :
    linked check_f1681b35eb3d_1 e = true ↔ e.sameVersion = true ∧ check_f1681b35eb3d_1.goals ≠ [] ∧
      (∀ g ∈ check_f1681b35eb3d_1.goals, e.supported g = true) ∧
      (∀ s, check_f1681b35eb3d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f1681b35eb3d_1.background = some s → e.identified s = true) :=
  linked_iff check_f1681b35eb3d_1 e
set_option maxRecDepth 4096 in
example : tests check_f1681b35eb3d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第一条（节选）　为保护和改善环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b58c4cce1097_1 : Rule :=
  ⟨["保护和改善环境", "防治污染和其他公害", "保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], some "根据《中华人民共和国环境保护法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_b58c4cce1097_1 (e : Review) :
    linked check_b58c4cce1097_1 e = true ↔ e.sameVersion = true ∧ check_b58c4cce1097_1.goals ≠ [] ∧
      (∀ g ∈ check_b58c4cce1097_1.goals, e.supported g = true) ∧
      (∀ s, check_b58c4cce1097_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b58c4cce1097_1.background = some s → e.identified s = true) :=
  linked_iff check_b58c4cce1097_1 e
set_option maxRecDepth 4096 in
example : tests check_b58c4cce1097_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第一条（节选）　为了加强对矿产资源勘查投入的监督管理，维护勘查秩序，保护矿产资源国家所有者权益和探矿权人合法权益，盘活矿产资源，促进合理开发利用，根据《中华人民共和国矿产资源法》、国务院《矿产资源勘查区块登记管理办法》等法律、行政法规，结合自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_55eebc574f1b_1 : Rule :=
  ⟨["加强对矿产资源勘查投入的监督管理", "维护勘查秩序", "保护矿产资源国家所有者权益和探矿权人合法权益", "盘活矿产资源", "促进合理开发利用"], some "根据《中华人民共和国矿产资源法》、国务院《矿产资源勘查区块登记管理办法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_55eebc574f1b_1 (e : Review) :
    linked check_55eebc574f1b_1 e = true ↔ e.sameVersion = true ∧ check_55eebc574f1b_1.goals ≠ [] ∧
      (∀ g ∈ check_55eebc574f1b_1.goals, e.supported g = true) ∧
      (∀ s, check_55eebc574f1b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_55eebc574f1b_1.background = some s → e.identified s = true) :=
  linked_iff check_55eebc574f1b_1 e
set_option maxRecDepth 4096 in
example : tests check_55eebc574f1b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第一条（节选）　为加速矿产资源勘查、开发利用，加强矿产资源保护和管理，促进自治区矿业经济发展，根据中华人民共和国《矿产资源法》、《矿产资源法实施细则》和《民族区域自治法》的有关规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_262cd64c1084_1 : Rule :=
  ⟨["加速矿产资源勘查、开发利用", "加强矿产资源保护和管理", "促进自治区矿业经济发展"], some "根据中华人民共和国《矿产资源法》、《矿产资源法实施细则》和《民族区域自治法》的有关规定", some "结合自治区实际"⟩
theorem rule_262cd64c1084_1 (e : Review) :
    linked check_262cd64c1084_1 e = true ↔ e.sameVersion = true ∧ check_262cd64c1084_1.goals ≠ [] ∧
      (∀ g ∈ check_262cd64c1084_1.goals, e.supported g = true) ∧
      (∀ s, check_262cd64c1084_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_262cd64c1084_1.background = some s → e.identified s = true) :=
  linked_iff check_262cd64c1084_1 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第一条（节选）　为了健全社会信用体系，规范社会信用监管，提高社会信用水平，维护信用主体合法权益，优化营商环境，培育和践行社会主义核心价值观，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e1a22fb29741_1 : Rule :=
  ⟨["健全社会信用体系", "规范社会信用监管", "提高社会信用水平", "维护信用主体合法权益", "优化营商环境", "培育和践行社会主义核心价值观"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_e1a22fb29741_1 (e : Review) :
    linked check_e1a22fb29741_1 e = true ↔ e.sameVersion = true ∧ check_e1a22fb29741_1.goals ≠ [] ∧
      (∀ g ∈ check_e1a22fb29741_1.goals, e.supported g = true) ∧
      (∀ s, check_e1a22fb29741_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e1a22fb29741_1.background = some s → e.identified s = true) :=
  linked_iff check_e1a22fb29741_1 e
set_option maxRecDepth 4096 in
example : tests check_e1a22fb29741_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第一条（节选）　为了加强和规范社会科学普及工作，培育和践行社会主义核心价值观，提高公民的社会科学文化素养和思想道德素质，促进人的全面发展和社会全面进步，根据有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2908167ed3f8_1 : Rule :=
  ⟨["加强和规范社会科学普及工作", "培育和践行社会主义核心价值观", "提高公民的社会科学文化素养和思想道德素质", "促进人的全面发展和社会全面进步"], some "根据有关法律法规", some "结合自治区实际"⟩
theorem rule_2908167ed3f8_1 (e : Review) :
    linked check_2908167ed3f8_1 e = true ↔ e.sameVersion = true ∧ check_2908167ed3f8_1.goals ≠ [] ∧
      (∀ g ∈ check_2908167ed3f8_1.goals, e.supported g = true) ∧
      (∀ s, check_2908167ed3f8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2908167ed3f8_1.background = some s → e.identified s = true) :=
  linked_iff check_2908167ed3f8_1 e
set_option maxRecDepth 4096 in
example : tests check_2908167ed3f8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第一条（节选）　为了保障科学技术协会依法开展活动，维护科学技术协会的合法权益，规范科学技术协会行为，发挥科学技术协会在推动经济社会高质量发展中的作用，根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ea2f880d44ee_1 : Rule :=
  ⟨["保障科学技术协会依法开展活动", "维护科学技术协会的合法权益", "规范科学技术协会行为", "发挥科学技术协会在推动经济社会高质量发展中的作用"], some "根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_ea2f880d44ee_1 (e : Review) :
    linked check_ea2f880d44ee_1 e = true ↔ e.sameVersion = true ∧ check_ea2f880d44ee_1.goals ≠ [] ∧
      (∀ g ∈ check_ea2f880d44ee_1.goals, e.supported g = true) ∧
      (∀ s, check_ea2f880d44ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea2f880d44ee_1.background = some s → e.identified s = true) :=
  linked_iff check_ea2f880d44ee_1 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民的科学文化素质，促进科教兴新，推动自治区经济发展和社会进步，根据《中华人民共和国科学技术普及法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_48693efb5448_1 : Rule :=
  ⟨["加强科学技术普及工作", "提高公民的科学文化素质", "促进科教兴新", "推动自治区经济发展和社会进步"], some "根据《中华人民共和国科学技术普及法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_48693efb5448_1 (e : Review) :
    linked check_48693efb5448_1 e = true ↔ e.sameVersion = true ∧ check_48693efb5448_1.goals ≠ [] ∧
      (∀ g ∈ check_48693efb5448_1.goals, e.supported g = true) ∧
      (∀ s, check_48693efb5448_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_48693efb5448_1.background = some s → e.identified s = true) :=
  linked_iff check_48693efb5448_1 e
set_option maxRecDepth 4096 in
example : tests check_48693efb5448_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第一条（节选）　为了保障粮食安全，促进粮食产业高质量发展，维护社会稳定和长治久安，根据有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_66cf3fe83bc4_1 : Rule :=
  ⟨["保障粮食安全", "促进粮食产业高质量发展", "维护社会稳定和长治久安"], some "根据有关法律法规", some "结合自治区实际"⟩
theorem rule_66cf3fe83bc4_1 (e : Review) :
    linked check_66cf3fe83bc4_1 e = true ↔ e.sameVersion = true ∧ check_66cf3fe83bc4_1.goals ≠ [] ∧
      (∀ g ∈ check_66cf3fe83bc4_1.goals, e.supported g = true) ∧
      (∀ s, check_66cf3fe83bc4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_66cf3fe83bc4_1.background = some s → e.identified s = true) :=
  linked_iff check_66cf3fe83bc4_1 e
set_option maxRecDepth 4096 in
example : tests check_66cf3fe83bc4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第一条（节选）　为了促进自治区红十字事业科学发展，保障和规范红十字会依法履行职责，保护人的生命和健康，维护人的尊严，弘扬人道、博爱、奉献精神，培育和践行社会主义核心价值观，根据《中华人民共和国红十字会法》等有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e1d3c94569c8_1 : Rule :=
  ⟨["促进自治区红十字事业科学发展", "保障和规范红十字会依法履行职责", "保护人的生命和健康", "维护人的尊严", "弘扬人道、博爱、奉献精神", "培育和践行社会主义核心价值观"], some "根据《中华人民共和国红十字会法》等有关法律法规", some "结合自治区实际"⟩
theorem rule_e1d3c94569c8_1 (e : Review) :
    linked check_e1d3c94569c8_1 e = true ↔ e.sameVersion = true ∧ check_e1d3c94569c8_1.goals ≠ [] ∧
      (∀ g ∈ check_e1d3c94569c8_1.goals, e.supported g = true) ∧
      (∀ s, check_e1d3c94569c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e1d3c94569c8_1.background = some s → e.identified s = true) :=
  linked_iff check_e1d3c94569c8_1 e
set_option maxRecDepth 4096 in
example : tests check_e1d3c94569c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第一条（节选）　为了适应社会主义市场经济和社会发展的需要，加强对统计工作的管理和监督，保障统计资料的准确性和及时性，真实反映自治区国民经济、社会发展状况，根据《中华人民共和国统计法》和《中华人民共和国统计法实施细则》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_411e0661be46_1 : Rule :=
  ⟨["适应社会主义市场经济和社会发展的需要", "加强对统计工作的管理和监督", "保障统计资料的准确性和及时性", "真实反映自治区国民经济、社会发展状况"], some "根据《中华人民共和国统计法》和《中华人民共和国统计法实施细则》", some "结合自治区实际"⟩
theorem rule_411e0661be46_1 (e : Review) :
    linked check_411e0661be46_1 e = true ↔ e.sameVersion = true ∧ check_411e0661be46_1.goals ≠ [] ∧
      (∀ g ∈ check_411e0661be46_1.goals, e.supported g = true) ∧
      (∀ s, check_411e0661be46_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_411e0661be46_1.background = some s → e.identified s = true) :=
  linked_iff check_411e0661be46_1 e
set_option maxRecDepth 4096 in
example : tests check_411e0661be46_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第一条（节选）　为了保障老年人的合法权益，弘扬中华民族敬老、养老、助老的美德，促进老年人养老服务、健康服务、社会保障、社会参与、权益保障统筹发展，根据《中华人民共和国老年人权益保障法》和有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5483536fd485_1 : Rule :=
  ⟨["保障老年人的合法权益", "弘扬中华民族敬老、养老、助老的美德", "促进老年人养老服务、健康服务、社会保障、社会参与、权益保障统筹发展"], some "根据《中华人民共和国老年人权益保障法》和有关法律法规", some "结合自治区实际"⟩
theorem rule_5483536fd485_1 (e : Review) :
    linked check_5483536fd485_1 e = true ↔ e.sameVersion = true ∧ check_5483536fd485_1.goals ≠ [] ∧
      (∀ g ∈ check_5483536fd485_1.goals, e.supported g = true) ∧
      (∀ s, check_5483536fd485_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5483536fd485_1.background = some s → e.identified s = true) :=
  linked_iff check_5483536fd485_1 e
set_option maxRecDepth 4096 in
example : tests check_5483536fd485_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第一条（节选）　为加强企业事业单位、社会组织的基层民主政治建设，保障职工的民主权利，维护职工的合法权益，保护和调动各族职工的积极性、创造性，促进企业事业单位、社会组织的健康发展，根据《中华人民共和国工会法》、《中华人民共和国劳动法》等有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f5bd4de48afe_1 : Rule :=
  ⟨["加强企业事业单位、社会组织的基层民主政治建设", "保障职工的民主权利", "维护职工的合法权益", "保护和调动各族职工的积极性、创造性", "促进企业事业单位、社会组织的健康发展"], some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》等有关法律、法规", some "结合自治区实际"⟩
theorem rule_f5bd4de48afe_1 (e : Review) :
    linked check_f5bd4de48afe_1 e = true ↔ e.sameVersion = true ∧ check_f5bd4de48afe_1.goals ≠ [] ∧
      (∀ g ∈ check_f5bd4de48afe_1.goals, e.supported g = true) ∧
      (∀ s, check_f5bd4de48afe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f5bd4de48afe_1.background = some s → e.identified s = true) :=
  linked_iff check_f5bd4de48afe_1 e
set_option maxRecDepth 4096 in
example : tests check_f5bd4de48afe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第一条（节选）　为了加强和规范行政执法监督工作，督促和保障严格规范公正文明执法，推进法治政府建设，维护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a1852eeacfb2_1 : Rule :=
  ⟨["加强和规范行政执法监督工作", "督促和保障严格规范公正文明执法", "推进法治政府建设", "维护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a1852eeacfb2_1 (e : Review) :
    linked check_a1852eeacfb2_1 e = true ↔ e.sameVersion = true ∧ check_a1852eeacfb2_1.goals ≠ [] ∧
      (∀ g ∈ check_a1852eeacfb2_1.goals, e.supported g = true) ∧
      (∀ s, check_a1852eeacfb2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1852eeacfb2_1.background = some s → e.identified s = true) :=
  linked_iff check_a1852eeacfb2_1 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第一条（节选）　为了加强和规范市辖区、不设区的市人民代表大会常务委员会街道工作委员会（以下简称人大街道工作委员会）的工作，充分发挥人大代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1c65f2acec7a_1 : Rule :=
  ⟨["加强和规范市辖区、不设区的市人民代表大会常务委员会街道工作委员会（以下简称人大街道工作委员会）的工作", "充分发挥人大代表作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律", some "结合自治区实际"⟩
theorem rule_1c65f2acec7a_1 (e : Review) :
    linked check_1c65f2acec7a_1 e = true ↔ e.sameVersion = true ∧ check_1c65f2acec7a_1.goals ≠ [] ∧
      (∀ g ∈ check_1c65f2acec7a_1.goals, e.supported g = true) ∧
      (∀ s, check_1c65f2acec7a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1c65f2acec7a_1.background = some s → e.identified s = true) :=
  linked_iff check_1c65f2acec7a_1 e
set_option maxRecDepth 4096 in
example : tests check_1c65f2acec7a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护消费者、生产者和经营者的合法权益，维护社会经济秩序，根据《中华人民共和国计量法》及有关法律、法规的规定，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5b2bb085cd4e_1 : Rule :=
  ⟨["加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", "保护消费者、生产者和经营者的合法权益", "维护社会经济秩序"], some "根据《中华人民共和国计量法》及有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_5b2bb085cd4e_1 (e : Review) :
    linked check_5b2bb085cd4e_1 e = true ↔ e.sameVersion = true ∧ check_5b2bb085cd4e_1.goals ≠ [] ∧
      (∀ g ∈ check_5b2bb085cd4e_1.goals, e.supported g = true) ∧
      (∀ s, check_5b2bb085cd4e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b2bb085cd4e_1.background = some s → e.identified s = true) :=
  linked_iff check_5b2bb085cd4e_1 e
set_option maxRecDepth 4096 in
example : tests check_5b2bb085cd4e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第一条（节选）　为了全面实施质量强国战略，推进质量强区建设，培育和发展新质生产力，促进经济社会高质量发展，根据有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a65e1a4bdf0d_1 : Rule :=
  ⟨["全面实施质量强国战略", "推进质量强区建设", "培育和发展新质生产力", "促进经济社会高质量发展"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_a65e1a4bdf0d_1 (e : Review) :
    linked check_a65e1a4bdf0d_1 e = true ↔ e.sameVersion = true ∧ check_a65e1a4bdf0d_1.goals ≠ [] ∧
      (∀ g ∈ check_a65e1a4bdf0d_1.goals, e.supported g = true) ∧
      (∀ s, check_a65e1a4bdf0d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a65e1a4bdf0d_1.background = some s → e.identified s = true) :=
  linked_iff check_a65e1a4bdf0d_1 e
set_option maxRecDepth 4096 in
example : tests check_a65e1a4bdf0d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
