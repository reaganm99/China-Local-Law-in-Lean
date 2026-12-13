import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第一条（节选）　为了传承和发扬中医药历史文化，促进中医药事业全面发展，根据《中华人民共和国中医药法》《内蒙古自治区中医药条例》等有关法律、法规，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_12f800b63261_1 : Rule :=
  ⟨["传承和发扬中医药历史文化，促进中医药事业全面发展"], some "根据《中华人民共和国中医药法》《内蒙古自治区中医药条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_12f800b63261_1 (e : Review) :
    linked check_12f800b63261_1 e = true ↔ e.sameVersion = true ∧ check_12f800b63261_1.goals ≠ [] ∧
      (∀ g ∈ check_12f800b63261_1.goals, e.supported g = true) ∧
      (∀ s, check_12f800b63261_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12f800b63261_1.background = some s → e.identified s = true) :=
  linked_iff check_12f800b63261_1 e
set_option maxRecDepth 4096 in
example : tests check_12f800b63261_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第一条（节选）　为了发展本市气象事业，规范气象工作，准确、及时地发布气象预报，防御气象灾害，合理开发利用和保护气候资源，为经济建设、国防建设、社会发展和人民生活提供高质量气象服务，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》、《内蒙古自治区气象条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0b71e1d3bd4a_1 : Rule :=
  ⟨["发展本市气象事业，规范气象工作，准确、及时地发布气象预报，防御气象灾害，合理开发利用和保护气候资源，为经济建设、国防建设、社会发展和人民生活提供高质量气象服务"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》、《内蒙古自治区气象条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_0b71e1d3bd4a_1 (e : Review) :
    linked check_0b71e1d3bd4a_1 e = true ↔ e.sameVersion = true ∧ check_0b71e1d3bd4a_1.goals ≠ [] ∧
      (∀ g ∈ check_0b71e1d3bd4a_1.goals, e.supported g = true) ∧
      (∀ s, check_0b71e1d3bd4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0b71e1d3bd4a_1.background = some s → e.identified s = true) :=
  linked_iff check_0b71e1d3bd4a_1 e
set_option maxRecDepth 4096 in
example : tests check_0b71e1d3bd4a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第一条（节选）　为了加强湿地保护管理，维护湿地生态功能和生物多样性，保护生态环境，保障生态安全，促进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_73999f8dd6fe_1 : Rule :=
  ⟨["加强湿地保护管理，维护湿地生态功能和生物多样性，保护生态环境，保障生态安全，促进生态文明建设"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_73999f8dd6fe_1 (e : Review) :
    linked check_73999f8dd6fe_1 e = true ↔ e.sameVersion = true ∧ check_73999f8dd6fe_1.goals ≠ [] ∧
      (∀ g ∈ check_73999f8dd6fe_1.goals, e.supported g = true) ∧
      (∀ s, check_73999f8dd6fe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_73999f8dd6fe_1.background = some s → e.identified s = true) :=
  linked_iff check_73999f8dd6fe_1 e
set_option maxRecDepth 4096 in
example : tests check_73999f8dd6fe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第一条（节选）　为了加强网络虚假信息治理，规范网络传播秩序，保护公民、法人和其他组织的合法权益，根据《中华人民共和国网络安全法》、国务院《互联网信息服务管理办法》等有关法律、法规，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_fd355c1b82ca_1 : Rule :=
  ⟨["加强网络虚假信息治理，规范网络传播秩序，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国网络安全法》、国务院《互联网信息服务管理办法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_fd355c1b82ca_1 (e : Review) :
    linked check_fd355c1b82ca_1 e = true ↔ e.sameVersion = true ∧ check_fd355c1b82ca_1.goals ≠ [] ∧
      (∀ g ∈ check_fd355c1b82ca_1.goals, e.supported g = true) ∧
      (∀ s, check_fd355c1b82ca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fd355c1b82ca_1.background = some s → e.identified s = true) :=
  linked_iff check_fd355c1b82ca_1 e
set_option maxRecDepth 4096 in
example : tests check_fd355c1b82ca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第一条（节选）　为了规范院前医疗急救服务行为，提高院前医疗急救服务水平，及时、有效抢救急危重症患者，保障公民身体健康和生命安全，促进院前医疗急救事业发展，根据《中华人民共和国基本医疗卫生与健康促进法》、国务院《医疗机构管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_46212efc5109_1 : Rule :=
  ⟨["规范院前医疗急救服务行为，提高院前医疗急救服务水平，及时、有效抢救急危重症患者，保障公民身体健康和生命安全，促进院前医疗急救事业发展"], some "根据《中华人民共和国基本医疗卫生与健康促进法》、国务院《医疗机构管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_46212efc5109_1 (e : Review) :
    linked check_46212efc5109_1 e = true ↔ e.sameVersion = true ∧ check_46212efc5109_1.goals ≠ [] ∧
      (∀ g ∈ check_46212efc5109_1.goals, e.supported g = true) ∧
      (∀ s, check_46212efc5109_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_46212efc5109_1.background = some s → e.identified s = true) :=
  linked_iff check_46212efc5109_1 e
set_option maxRecDepth 4096 in
example : tests check_46212efc5109_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
