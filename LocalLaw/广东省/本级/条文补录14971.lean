import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第一条（节选）　为扩大国际贸易，规范和促进保税区的健康发展，根据国家有关法律、法规，借鉴国际自由贸易区通行规则，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_10d60a1ac5a5_1 : Rule :=
  ⟨["扩大国际贸易，规范和促进保税区的健康发展"], some "根据国家有关法律、法规，借鉴国际自由贸易区通行规则", some "结合本省实际"⟩
theorem rule_10d60a1ac5a5_1 (e : Review) :
    linked check_10d60a1ac5a5_1 e = true ↔ e.sameVersion = true ∧ check_10d60a1ac5a5_1.goals ≠ [] ∧
      (∀ g ∈ check_10d60a1ac5a5_1.goals, e.supported g = true) ∧
      (∀ s, check_10d60a1ac5a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_10d60a1ac5a5_1.background = some s → e.identified s = true) :=
  linked_iff check_10d60a1ac5a5_1 e
set_option maxRecDepth 4096 in
example : tests check_10d60a1ac5a5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第一条（节选）　为了实施《中华人民共和国消防法》，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_376e2d9f083a_1 : Rule :=
  ⟨["实施《中华人民共和国消防法》"], none, some "结合本省实际"⟩
theorem rule_376e2d9f083a_1 (e : Review) :
    linked check_376e2d9f083a_1 e = true ↔ e.sameVersion = true ∧ check_376e2d9f083a_1.goals ≠ [] ∧
      (∀ g ∈ check_376e2d9f083a_1.goals, e.supported g = true) ∧
      (∀ s, check_376e2d9f083a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_376e2d9f083a_1.background = some s → e.identified s = true) :=
  linked_iff check_376e2d9f083a_1 e
set_option maxRecDepth 4096 in
example : tests check_376e2d9f083a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第一条（节选）　为了规范市场监管行为，健全市场监管制度，维护公平竞争的市场秩序，保护市场主体和消费者的合法权益，加快建设高标准市场体系，营造市场化、法治化、国际化营商环境，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4dc9ee201108_1 : Rule :=
  ⟨["规范市场监管行为，健全市场监管制度，维护公平竞争的市场秩序，保护市场主体和消费者的合法权益，加快建设高标准市场体系，营造市场化、法治化、国际化营商环境"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_4dc9ee201108_1 (e : Review) :
    linked check_4dc9ee201108_1 e = true ↔ e.sameVersion = true ∧ check_4dc9ee201108_1.goals ≠ [] ∧
      (∀ g ∈ check_4dc9ee201108_1.goals, e.supported g = true) ∧
      (∀ s, check_4dc9ee201108_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4dc9ee201108_1.background = some s → e.identified s = true) :=
  linked_iff check_4dc9ee201108_1 e
set_option maxRecDepth 4096 in
example : tests check_4dc9ee201108_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》结合本省实际，制定本实施办法。
首条整组目的和明示背景核对
-/
def check_a17c065ff8c9_1 : Rule :=
  ⟨["保护归侨、侨眷的合法权益"], none, some "根据《中华人民共和国归侨侨眷权益保护法》结合本省实际"⟩
theorem rule_a17c065ff8c9_1 (e : Review) :
    linked check_a17c065ff8c9_1 e = true ↔ e.sameVersion = true ∧ check_a17c065ff8c9_1.goals ≠ [] ∧
      (∀ g ∈ check_a17c065ff8c9_1.goals, e.supported g = true) ∧
      (∀ s, check_a17c065ff8c9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a17c065ff8c9_1.background = some s → e.identified s = true) :=
  linked_iff check_a17c065ff8c9_1 e
set_option maxRecDepth 4096 in
example : tests check_a17c065ff8c9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第一条（节选）　为了加强民用核设施核事故预防和应急的管理，控制、减轻核事故的危害，保护公众和从业人员的安全与健康，根据《中华人民共和国核安全法》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c7da45bb7b2d_1 : Rule :=
  ⟨["加强民用核设施核事故预防和应急的管理，控制、减轻核事故的危害，保护公众和从业人员的安全与健康"], some "根据《中华人民共和国核安全法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c7da45bb7b2d_1 (e : Review) :
    linked check_c7da45bb7b2d_1 e = true ↔ e.sameVersion = true ∧ check_c7da45bb7b2d_1.goals ≠ [] ∧
      (∀ g ∈ check_c7da45bb7b2d_1.goals, e.supported g = true) ∧
      (∀ s, check_c7da45bb7b2d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c7da45bb7b2d_1.background = some s → e.identified s = true) :=
  linked_iff check_c7da45bb7b2d_1 e
set_option maxRecDepth 4096 in
example : tests check_c7da45bb7b2d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第一条（节选）　为了加强燃气管理，规范燃气经营和使用行为，防止和减少燃气安全事故，保障人民群众生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_73217265eb57_1 : Rule :=
  ⟨["加强燃气管理，规范燃气经营和使用行为，防止和减少燃气安全事故，保障人民群众生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展"], some "根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_73217265eb57_1 (e : Review) :
    linked check_73217265eb57_1 e = true ↔ e.sameVersion = true ∧ check_73217265eb57_1.goals ≠ [] ∧
      (∀ g ∈ check_73217265eb57_1.goals, e.supported g = true) ∧
      (∀ s, check_73217265eb57_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_73217265eb57_1.background = some s → e.identified s = true) :=
  linked_iff check_73217265eb57_1 e
set_option maxRecDepth 4096 in
example : tests check_73217265eb57_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第一条（节选）　为了加强租赁房屋的治安管理，维护社会治安秩序，保护公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》、《住房租赁条例》等法律、行政法规，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_d6857baa7519_1 : Rule :=
  ⟨["加强租赁房屋的治安管理，维护社会治安秩序，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》、《住房租赁条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d6857baa7519_1 (e : Review) :
    linked check_d6857baa7519_1 e = true ↔ e.sameVersion = true ∧ check_d6857baa7519_1.goals ≠ [] ∧
      (∀ g ∈ check_d6857baa7519_1.goals, e.supported g = true) ∧
      (∀ s, check_d6857baa7519_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6857baa7519_1.background = some s → e.identified s = true) :=
  linked_iff check_d6857baa7519_1 e
set_option maxRecDepth 4096 in
example : tests check_d6857baa7519_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第一条（节选）　为了实施《中华人民共和国突发事件应对法》，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_200647ffa78f_1 : Rule :=
  ⟨["实施《中华人民共和国突发事件应对法》"], none, some "结合本省实际"⟩
theorem rule_200647ffa78f_1 (e : Review) :
    linked check_200647ffa78f_1 e = true ↔ e.sameVersion = true ∧ check_200647ffa78f_1.goals ≠ [] ∧
      (∀ g ∈ check_200647ffa78f_1.goals, e.supported g = true) ∧
      (∀ s, check_200647ffa78f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_200647ffa78f_1.background = some s → e.identified s = true) :=
  linked_iff check_200647ffa78f_1 e
set_option maxRecDepth 4096 in
example : tests check_200647ffa78f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f20e1015ece9_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_f20e1015ece9_1 (e : Review) :
    linked check_f20e1015ece9_1 e = true ↔ e.sameVersion = true ∧ check_f20e1015ece9_1.goals ≠ [] ∧
      (∀ g ∈ check_f20e1015ece9_1.goals, e.supported g = true) ∧
      (∀ s, check_f20e1015ece9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f20e1015ece9_1.background = some s → e.identified s = true) :=
  linked_iff check_f20e1015ece9_1 e
set_option maxRecDepth 4096 in
example : tests check_f20e1015ece9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第一条（节选）　为了加强高危险性体育项目经营活动的管理，保障人民群众生命安全，维护经营者和消费者的合法权益，根据《中华人民共和国体育法》《全民健身条例》等法律法规，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_85a933f48918_1 : Rule :=
  ⟨["加强高危险性体育项目经营活动的管理，保障人民群众生命安全，维护经营者和消费者的合法权益"], some "根据《中华人民共和国体育法》《全民健身条例》等法律法规", some "结合本省实际"⟩
theorem rule_85a933f48918_1 (e : Review) :
    linked check_85a933f48918_1 e = true ↔ e.sameVersion = true ∧ check_85a933f48918_1.goals ≠ [] ∧
      (∀ g ∈ check_85a933f48918_1.goals, e.supported g = true) ∧
      (∀ s, check_85a933f48918_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85a933f48918_1.background = some s → e.identified s = true) :=
  linked_iff check_85a933f48918_1 e
set_option maxRecDepth 4096 in
example : tests check_85a933f48918_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
