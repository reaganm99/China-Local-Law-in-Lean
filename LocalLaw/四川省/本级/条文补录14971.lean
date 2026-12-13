import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙等灾害，改善生态环境，建设长江上游生态屏障，保障经济社会可持续发展，根据《中华人民共和国水土保持法》及有关法律、法规，结合四川省实际，制定本实施办法。
首条整组目的和明示背景核对
-/
def check_6442fbee8fb4_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙等灾害，改善生态环境，建设长江上游生态屏障，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》及有关法律、法规", some "结合四川省实际"⟩
theorem rule_6442fbee8fb4_1 (e : Review) :
    linked check_6442fbee8fb4_1 e = true ↔ e.sameVersion = true ∧ check_6442fbee8fb4_1.goals ≠ [] ∧
      (∀ g ∈ check_6442fbee8fb4_1.goals, e.supported g = true) ∧
      (∀ s, check_6442fbee8fb4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6442fbee8fb4_1.background = some s → e.identified s = true) :=
  linked_iff check_6442fbee8fb4_1 e
set_option maxRecDepth 4096 in
example : tests check_6442fbee8fb4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第一条（节选）　为了维护道路交通安全秩序，预防和减少交通事故，保护自然人、法人或者其他组织的人身、财产安全和其他合法权益，提高道路通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和相关法律法规的规定，结合四川省实际，制定本实施办法。
首条整组目的和明示背景核对
-/
def check_89eb25c392be_1 : Rule :=
  ⟨["维护道路交通安全秩序，预防和减少交通事故，保护自然人、法人或者其他组织的人身、财产安全和其他合法权益，提高道路通行效率"], some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和相关法律法规的规定", some "结合四川省实际"⟩
theorem rule_89eb25c392be_1 (e : Review) :
    linked check_89eb25c392be_1 e = true ↔ e.sameVersion = true ∧ check_89eb25c392be_1.goals ≠ [] ∧
      (∀ g ∈ check_89eb25c392be_1.goals, e.supported g = true) ∧
      (∀ s, check_89eb25c392be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89eb25c392be_1.background = some s → e.identified s = true) :=
  linked_iff check_89eb25c392be_1 e
set_option maxRecDepth 4096 in
example : tests check_89eb25c392be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第一条（节选）　为了加强对世界遗产的保护和管理，充分发挥世界遗产在推进生态文明建设和文化强国建设中的重要作用，促进经济社会高质量发展，根据国家有关法律法规的规定，参照《保护世界文化和自然遗产公约》以及《实施〈保护世界文化和自然遗产公约〉的操作指南》，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bd567fc22f64_1 : Rule :=
  ⟨["加强对世界遗产的保护和管理，充分发挥世界遗产在推进生态文明建设和文化强国建设中的重要作用，促进经济社会高质量发展"], some "根据国家有关法律法规的规定，参照《保护世界文化和自然遗产公约》以及《实施〈保护世界文化和自然遗产公约〉的操作指南》", some "结合四川省实际"⟩
theorem rule_bd567fc22f64_1 (e : Review) :
    linked check_bd567fc22f64_1 e = true ↔ e.sameVersion = true ∧ check_bd567fc22f64_1.goals ≠ [] ∧
      (∀ g ∈ check_bd567fc22f64_1.goals, e.supported g = true) ∧
      (∀ s, check_bd567fc22f64_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bd567fc22f64_1.background = some s → e.identified s = true) :=
  linked_iff check_bd567fc22f64_1 e
set_option maxRecDepth 4096 in
example : tests check_bd567fc22f64_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第一条（节选）　为了规范交通运输综合行政执法行为，监督和保障交通运输综合行政执法机构及其执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展，建设人民满意交通，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_97e1d47f77c0_1 : Rule :=
  ⟨["规范交通运输综合行政执法行为，监督和保障交通运输综合行政执法机构及其执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展，建设人民满意交通"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律法规", some "结合四川省实际"⟩
theorem rule_97e1d47f77c0_1 (e : Review) :
    linked check_97e1d47f77c0_1 e = true ↔ e.sameVersion = true ∧ check_97e1d47f77c0_1.goals ≠ [] ∧
      (∀ g ∈ check_97e1d47f77c0_1.goals, e.supported g = true) ∧
      (∀ s, check_97e1d47f77c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97e1d47f77c0_1.background = some s → e.identified s = true) :=
  linked_iff check_97e1d47f77c0_1 e
set_option maxRecDepth 4096 in
example : tests check_97e1d47f77c0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266268fe1063
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会自身建设，使常务委员会组成人员更好地履行职责、开展工作，根据宪法和有关法律法规的规定，总结实践经验，制定本守则。
首条整组目的和明示背景核对
-/
def check_33c9f98c0d95_1 : Rule :=
  ⟨["加强省人民代表大会常务委员会自身建设，使常务委员会组成人员更好地履行职责、开展工作"], some "根据宪法和有关法律法规的规定，总结实践经验", none⟩
theorem rule_33c9f98c0d95_1 (e : Review) :
    linked check_33c9f98c0d95_1 e = true ↔ e.sameVersion = true ∧ check_33c9f98c0d95_1.goals ≠ [] ∧
      (∀ g ∈ check_33c9f98c0d95_1.goals, e.supported g = true) ∧
      (∀ s, check_33c9f98c0d95_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_33c9f98c0d95_1.background = some s → e.identified s = true) :=
  linked_iff check_33c9f98c0d95_1 e
set_option maxRecDepth 4096 in
example : tests check_33c9f98c0d95_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第一条（节选）　为弘扬正气，鼓励见义勇为，加强社会治安综合治理，促进社会主义精神文明建设，根据有关法律法规规定，结合四川实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4596a561c399_1 : Rule :=
  ⟨["弘扬正气，鼓励见义勇为，加强社会治安综合治理，促进社会主义精神文明建设"], some "根据有关法律法规规定", some "结合四川实际"⟩
theorem rule_4596a561c399_1 (e : Review) :
    linked check_4596a561c399_1 e = true ↔ e.sameVersion = true ∧ check_4596a561c399_1.goals ≠ [] ∧
      (∀ g ∈ check_4596a561c399_1.goals, e.supported g = true) ∧
      (∀ s, check_4596a561c399_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4596a561c399_1.background = some s → e.identified s = true) :=
  linked_iff check_4596a561c399_1 e
set_option maxRecDepth 4096 in
example : tests check_4596a561c399_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第一条（节选）　为加强献血、输血工作的管理，保证医疗用血需求，保障献血者和用血者身体健康，促进社会主义精神文明建设，根据《中华人民共和国献血法》等有关规定，结合四川实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ca6aba71fa52_1 : Rule :=
  ⟨["加强献血、输血工作的管理，保证医疗用血需求，保障献血者和用血者身体健康，促进社会主义精神文明建设"], some "根据《中华人民共和国献血法》等有关规定", some "结合四川实际"⟩
theorem rule_ca6aba71fa52_1 (e : Review) :
    linked check_ca6aba71fa52_1 e = true ↔ e.sameVersion = true ∧ check_ca6aba71fa52_1.goals ≠ [] ∧
      (∀ g ∈ check_ca6aba71fa52_1.goals, e.supported g = true) ∧
      (∀ s, check_ca6aba71fa52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca6aba71fa52_1.background = some s → e.identified s = true) :=
  linked_iff check_ca6aba71fa52_1 e
set_option maxRecDepth 4096 in
example : tests check_ca6aba71fa52_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第一条（节选）　为了加强农村机电提灌设施的规划、建设、管理和保护，强化农业基础设施，提高农业抗御自然灾害的能力，根据《中华人民共和国农业法》、《中华人民共和国农业技术推广法》等法律、法规的规定，结合四川实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b6471b7a2ca4_1 : Rule :=
  ⟨["加强农村机电提灌设施的规划、建设、管理和保护，强化农业基础设施，提高农业抗御自然灾害的能力"], some "根据《中华人民共和国农业法》、《中华人民共和国农业技术推广法》等法律、法规的规定", some "结合四川实际"⟩
theorem rule_b6471b7a2ca4_1 (e : Review) :
    linked check_b6471b7a2ca4_1 e = true ↔ e.sameVersion = true ∧ check_b6471b7a2ca4_1.goals ≠ [] ∧
      (∀ g ∈ check_b6471b7a2ca4_1.goals, e.supported g = true) ∧
      (∀ s, check_b6471b7a2ca4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b6471b7a2ca4_1.background = some s → e.identified s = true) :=
  linked_iff check_b6471b7a2ca4_1 e
set_option maxRecDepth 4096 in
example : tests check_b6471b7a2ca4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第一条（节选）　为了加强对医疗机构的管理，促进医疗卫生事业发展，保障公民健康，根据《中华人民共和国基本医疗卫生与健康促进法》、《医疗机构管理条例》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c250768a7f1e_1 : Rule :=
  ⟨["加强对医疗机构的管理，促进医疗卫生事业发展，保障公民健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》、《医疗机构管理条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_c250768a7f1e_1 (e : Review) :
    linked check_c250768a7f1e_1 e = true ↔ e.sameVersion = true ∧ check_c250768a7f1e_1.goals ≠ [] ∧
      (∀ g ∈ check_c250768a7f1e_1.goals, e.supported g = true) ∧
      (∀ s, check_c250768a7f1e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c250768a7f1e_1.background = some s → e.identified s = true) :=
  linked_iff check_c250768a7f1e_1 e
set_option maxRecDepth 4096 in
example : tests check_c250768a7f1e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第一条（节选）　为了预防和治理地质灾害，科学开展应急处置与救援，避免和减轻地质灾害造成的损失，保护人民生命和财产安全，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国突发事件应对法》、国务院《地质灾害防治条例》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8e7ec063d542_1 : Rule :=
  ⟨["预防和治理地质灾害，科学开展应急处置与救援，避免和减轻地质灾害造成的损失，保护人民生命和财产安全，推进生态文明建设，促进经济社会高质量发展"], some "根据《中华人民共和国突发事件应对法》、国务院《地质灾害防治条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_8e7ec063d542_1 (e : Review) :
    linked check_8e7ec063d542_1 e = true ↔ e.sameVersion = true ∧ check_8e7ec063d542_1.goals ≠ [] ∧
      (∀ g ∈ check_8e7ec063d542_1.goals, e.supported g = true) ∧
      (∀ s, check_8e7ec063d542_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e7ec063d542_1.background = some s → e.identified s = true) :=
  linked_iff check_8e7ec063d542_1 e
set_option maxRecDepth 4096 in
example : tests check_8e7ec063d542_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》、《中华人民共和国预防未成年人犯罪法》、《中华人民共和国家庭教育促进法》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fc14fff78fca_1 : Rule :=
  ⟨["保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人"], some "根据《中华人民共和国未成年人保护法》、《中华人民共和国预防未成年人犯罪法》、《中华人民共和国家庭教育促进法》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_fc14fff78fca_1 (e : Review) :
    linked check_fc14fff78fca_1 e = true ↔ e.sameVersion = true ∧ check_fc14fff78fca_1.goals ≠ [] ∧
      (∀ g ∈ check_fc14fff78fca_1.goals, e.supported g = true) ∧
      (∀ s, check_fc14fff78fca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc14fff78fca_1.background = some s → e.identified s = true) :=
  linked_iff check_fc14fff78fca_1 e
set_option maxRecDepth 4096 in
example : tests check_fc14fff78fca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第一条（节选）　为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4be96bf117c6_1 : Rule :=
  ⟨["加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展"], some "根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_4be96bf117c6_1 (e : Review) :
    linked check_4be96bf117c6_1 e = true ↔ e.sameVersion = true ∧ check_4be96bf117c6_1.goals ≠ [] ∧
      (∀ g ∈ check_4be96bf117c6_1.goals, e.supported g = true) ∧
      (∀ s, check_4be96bf117c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4be96bf117c6_1.background = some s → e.identified s = true) :=
  linked_iff check_4be96bf117c6_1 e
set_option maxRecDepth 4096 in
example : tests check_4be96bf117c6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第一条（节选）　为了继承和发扬爱国卫生运动优良传统，提高公民全生命周期健康水平，推进健康四川建设，实现健康与经济社会协调发展，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8e0aa98900ac_1 : Rule :=
  ⟨["继承和发扬爱国卫生运动优良传统，提高公民全生命周期健康水平，推进健康四川建设，实现健康与经济社会协调发展"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规", some "结合四川省实际"⟩
theorem rule_8e0aa98900ac_1 (e : Review) :
    linked check_8e0aa98900ac_1 e = true ↔ e.sameVersion = true ∧ check_8e0aa98900ac_1.goals ≠ [] ∧
      (∀ g ∈ check_8e0aa98900ac_1.goals, e.supported g = true) ∧
      (∀ s, check_8e0aa98900ac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e0aa98900ac_1.background = some s → e.identified s = true) :=
  linked_iff check_8e0aa98900ac_1 e
set_option maxRecDepth 4096 in
example : tests check_8e0aa98900ac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第一条（节选）　为了规范财会监督行为，加强财会监督工作，维护财政经济秩序，促进经济社会高质量发展，根据《中华人民共和国预算法》、《中华人民共和国会计法》、国务院《财政违法行为处罚处分条例》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5fe52c96f18d_1 : Rule :=
  ⟨["规范财会监督行为，加强财会监督工作，维护财政经济秩序，促进经济社会高质量发展"], some "根据《中华人民共和国预算法》、《中华人民共和国会计法》、国务院《财政违法行为处罚处分条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_5fe52c96f18d_1 (e : Review) :
    linked check_5fe52c96f18d_1 e = true ↔ e.sameVersion = true ∧ check_5fe52c96f18d_1.goals ≠ [] ∧
      (∀ g ∈ check_5fe52c96f18d_1.goals, e.supported g = true) ∧
      (∀ s, check_5fe52c96f18d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5fe52c96f18d_1.background = some s → e.identified s = true) :=
  linked_iff check_5fe52c96f18d_1 e
set_option maxRecDepth 4096 in
example : tests check_5fe52c96f18d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第一条（节选）　为了实施交通强国战略，发挥通用航空业对经济和社会发展的服务功能，推动通用航空业高质量发展，满足人民对航空服务的需求，根据《中华人民共和国民用航空法》、《中华人民共和国飞行基本规则》、《民用机场管理条例》、《通用航空飞行管制条例》等法律、行政法规，结合四川省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1cce285f864f_1 : Rule :=
  ⟨["实施交通强国战略，发挥通用航空业对经济和社会发展的服务功能，推动通用航空业高质量发展，满足人民对航空服务的需求"], some "根据《中华人民共和国民用航空法》、《中华人民共和国飞行基本规则》、《民用机场管理条例》、《通用航空飞行管制条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_1cce285f864f_1 (e : Review) :
    linked check_1cce285f864f_1 e = true ↔ e.sameVersion = true ∧ check_1cce285f864f_1.goals ≠ [] ∧
      (∀ g ∈ check_1cce285f864f_1.goals, e.supported g = true) ∧
      (∀ s, check_1cce285f864f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1cce285f864f_1.background = some s → e.identified s = true) :=
  linked_iff check_1cce285f864f_1 e
set_option maxRecDepth 4096 in
example : tests check_1cce285f864f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
