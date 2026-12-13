import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第一条（节选）　为了规范人体器官捐献行为，保障人体器官捐献人合法权益，倡导捐献人体器官挽救生命的人道主义精神，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f66958f37e39_1 : Rule :=
  ⟨["规范人体器官捐献行为，保障人体器官捐献人合法权益，倡导捐献人体器官挽救生命的人道主义精神"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_f66958f37e39_1 (e : Review) :
    linked check_f66958f37e39_1 e = true ↔ e.sameVersion = true ∧ check_f66958f37e39_1.goals ≠ [] ∧
      (∀ g ∈ check_f66958f37e39_1.goals, e.supported g = true) ∧
      (∀ s, check_f66958f37e39_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f66958f37e39_1.background = some s → e.identified s = true) :=
  linked_iff check_f66958f37e39_1 e
set_option maxRecDepth 4096 in
example : tests check_f66958f37e39_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第一条（节选）　为了促进和规范农村扶贫工作，加快贫困地区经济、社会、文化、生态建设，提高贫困地区人民生活水平，缩小城乡和区域发展差距，促进经济社会全面、协调、可持续发展，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_26c40f5c1c83_1 : Rule :=
  ⟨["促进和规范农村扶贫工作，加快贫困地区经济、社会、文化、生态建设，提高贫困地区人民生活水平，缩小城乡和区域发展差距，促进经济社会全面、协调、可持续发展"], none, some "根据本省实际"⟩
theorem rule_26c40f5c1c83_1 (e : Review) :
    linked check_26c40f5c1c83_1 e = true ↔ e.sameVersion = true ∧ check_26c40f5c1c83_1.goals ≠ [] ∧
      (∀ g ∈ check_26c40f5c1c83_1.goals, e.supported g = true) ∧
      (∀ s, check_26c40f5c1c83_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26c40f5c1c83_1.background = some s → e.identified s = true) :=
  linked_iff check_26c40f5c1c83_1 e
set_option maxRecDepth 4096 in
example : tests check_26c40f5c1c83_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第一条（节选）　为了规范广告活动，促进广告业健康发展，发挥广告在社会主义市场经济中的积极作用，保护消费者和广告主、广告经营者、广告发布者的合法权益，根据《中华人民共和国广告法》和有关法律、法规，针对我省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_926344260f0c_1 : Rule :=
  ⟨["规范广告活动，促进广告业健康发展，发挥广告在社会主义市场经济中的积极作用，保护消费者和广告主、广告经营者、广告发布者的合法权益"], some "根据《中华人民共和国广告法》和有关法律、法规，针对我省实际", none⟩
theorem rule_926344260f0c_1 (e : Review) :
    linked check_926344260f0c_1 e = true ↔ e.sameVersion = true ∧ check_926344260f0c_1.goals ≠ [] ∧
      (∀ g ∈ check_926344260f0c_1.goals, e.supported g = true) ∧
      (∀ s, check_926344260f0c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_926344260f0c_1.background = some s → e.identified s = true) :=
  linked_iff check_926344260f0c_1 e
set_option maxRecDepth 4096 in
example : tests check_926344260f0c_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第一条（节选）　为保证医疗用血需要和安全，保障献血者和用血者身体健康，根据《中华人民共和国献血法》，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_464f23542bda_1 : Rule :=
  ⟨["保证医疗用血需要和安全，保障献血者和用血者身体健康"], some "根据《中华人民共和国献血法》", some "结合本省实际"⟩
theorem rule_464f23542bda_1 (e : Review) :
    linked check_464f23542bda_1 e = true ↔ e.sameVersion = true ∧ check_464f23542bda_1.goals ≠ [] ∧
      (∀ g ∈ check_464f23542bda_1.goals, e.supported g = true) ∧
      (∀ s, check_464f23542bda_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_464f23542bda_1.background = some s → e.identified s = true) :=
  linked_iff check_464f23542bda_1 e
set_option maxRecDepth 4096 in
example : tests check_464f23542bda_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第一条（节选）　为了加强气象灾害的防御，积极应对气候变化，避免和减轻气象灾害造成的损失，保障人民生命财产安全，促进经济和社会全面、协调、可持续发展，根据《中华人民共和国气象法》及有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8d472559ef07_1 : Rule :=
  ⟨["加强气象灾害的防御，积极应对气候变化，避免和减轻气象灾害造成的损失，保障人民生命财产安全，促进经济和社会全面、协调、可持续发展"], some "根据《中华人民共和国气象法》及有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_8d472559ef07_1 (e : Review) :
    linked check_8d472559ef07_1 e = true ↔ e.sameVersion = true ∧ check_8d472559ef07_1.goals ≠ [] ∧
      (∀ g ∈ check_8d472559ef07_1.goals, e.supported g = true) ∧
      (∀ s, check_8d472559ef07_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d472559ef07_1.background = some s → e.identified s = true) :=
  linked_iff check_8d472559ef07_1 e
set_option maxRecDepth 4096 in
example : tests check_8d472559ef07_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_cfc90dae5a2f_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_cfc90dae5a2f_1 (e : Review) :
    linked check_cfc90dae5a2f_1 e = true ↔ e.sameVersion = true ∧ check_cfc90dae5a2f_1.goals ≠ [] ∧
      (∀ g ∈ check_cfc90dae5a2f_1.goals, e.supported g = true) ∧
      (∀ s, check_cfc90dae5a2f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfc90dae5a2f_1.background = some s → e.identified s = true) :=
  linked_iff check_cfc90dae5a2f_1 e
set_option maxRecDepth 4096 in
example : tests check_cfc90dae5a2f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
