import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第一条（节选）　为了加强城市供热用热管理，规范供热用热行为，维护供热企业和热用户合法权益，保护环境、节约能源和改善民生，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_787e04958ef7_1 : Rule :=
  ⟨["加强城市供热用热管理", "规范供热用热行为", "维护供热企业和热用户合法权益", "保护环境、节约能源和改善民生"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_787e04958ef7_1 (e : Review) :
    linked check_787e04958ef7_1 e = true ↔ e.sameVersion = true ∧ check_787e04958ef7_1.goals ≠ [] ∧
      (∀ g ∈ check_787e04958ef7_1.goals, e.supported g = true) ∧
      (∀ s, check_787e04958ef7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_787e04958ef7_1.background = some s → e.identified s = true) :=
  linked_iff check_787e04958ef7_1 e
set_option maxRecDepth 4096 in
example : tests check_787e04958ef7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第一条（节选）　为了加强城市机动车停车场的规划、建设、使用和管理，规范停车秩序，提升城市宜居品质，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f50eb2e5cae2_1 : Rule :=
  ⟨["加强城市机动车停车场的规划、建设、使用和管理", "规范停车秩序", "提升城市宜居品质"], some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_f50eb2e5cae2_1 (e : Review) :
    linked check_f50eb2e5cae2_1 e = true ↔ e.sameVersion = true ∧ check_f50eb2e5cae2_1.goals ≠ [] ∧
      (∀ g ∈ check_f50eb2e5cae2_1.goals, e.supported g = true) ∧
      (∀ s, check_f50eb2e5cae2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f50eb2e5cae2_1.background = some s → e.identified s = true) :=
  linked_iff check_f50eb2e5cae2_1 e
set_option maxRecDepth 4096 in
example : tests check_f50eb2e5cae2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第一条（节选）　为了加快自治州矿业绿色低碳转型发展，高质量建设绿色矿山，根据《中华人民共和国矿产资源法》《新疆维吾尔自治区地质环境保护条例》等有关法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fd538ac1607f_1 : Rule :=
  ⟨["加快自治州矿业绿色低碳转型发展", "高质量建设绿色矿山"], some "根据《中华人民共和国矿产资源法》《新疆维吾尔自治区地质环境保护条例》等有关法律、法规", some "结合实际"⟩
theorem rule_fd538ac1607f_1 (e : Review) :
    linked check_fd538ac1607f_1 e = true ↔ e.sameVersion = true ∧ check_fd538ac1607f_1.goals ≠ [] ∧
      (∀ g ∈ check_fd538ac1607f_1.goals, e.supported g = true) ∧
      (∀ s, check_fd538ac1607f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fd538ac1607f_1.background = some s → e.identified s = true) :=
  linked_iff check_fd538ac1607f_1 e
set_option maxRecDepth 4096 in
example : tests check_fd538ac1607f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第一条（节选）　为了依法防范和治理拖欠中小企业款项和农民工工资问题，保障经营主体和劳动者的合法权益，优化营商环境，维护社会公平正义和和谐稳定，根据国务院《保障中小企业款项支付条例》《保障农民工工资支付条例》等有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dc6cc4a09377_1 : Rule :=
  ⟨["依法防范和治理拖欠中小企业款项和农民工工资问题", "保障经营主体和劳动者的合法权益", "优化营商环境", "维护社会公平正义和和谐稳定"], some "根据国务院《保障中小企业款项支付条例》《保障农民工工资支付条例》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_dc6cc4a09377_1 (e : Review) :
    linked check_dc6cc4a09377_1 e = true ↔ e.sameVersion = true ∧ check_dc6cc4a09377_1.goals ≠ [] ∧
      (∀ g ∈ check_dc6cc4a09377_1.goals, e.supported g = true) ∧
      (∀ s, check_dc6cc4a09377_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dc6cc4a09377_1.background = some s → e.identified s = true) :=
  linked_iff check_dc6cc4a09377_1 e
set_option maxRecDepth 4096 in
example : tests check_dc6cc4a09377_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第一条（节选）　为了促进阿图什无花果产业标准化、集约化发展，提升阿图什无花果品质，健全完善阿图什无花果产业链，推动阿图什无花果产业高质量发展，根据相关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_db9752601df9_1 : Rule :=
  ⟨["促进阿图什无花果产业标准化、集约化发展", "提升阿图什无花果品质", "健全完善阿图什无花果产业链", "推动阿图什无花果产业高质量发展"], some "根据相关法律法规", some "结合自治州实际"⟩
theorem rule_db9752601df9_1 (e : Review) :
    linked check_db9752601df9_1 e = true ↔ e.sameVersion = true ∧ check_db9752601df9_1.goals ≠ [] ∧
      (∀ g ∈ check_db9752601df9_1.goals, e.supported g = true) ∧
      (∀ s, check_db9752601df9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db9752601df9_1.background = some s → e.identified s = true) :=
  linked_iff check_db9752601df9_1 e
set_option maxRecDepth 4096 in
example : tests check_db9752601df9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
