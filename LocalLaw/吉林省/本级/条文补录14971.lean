import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第一条（节选）　为了加强乡镇和街道综合行政执法工作，规范乡镇和街道综合行政执法行为，推进基层治理体系和治理能力现代化，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d04c90d55be5_1 : Rule :=
  ⟨["加强乡镇和街道综合行政执法工作，规范乡镇和街道综合行政执法行为，推进基层治理体系和治理能力现代化"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d04c90d55be5_1 (e : Review) :
    linked check_d04c90d55be5_1 e = true ↔ e.sameVersion = true ∧ check_d04c90d55be5_1.goals ≠ [] ∧
      (∀ g ∈ check_d04c90d55be5_1.goals, e.supported g = true) ∧
      (∀ s, check_d04c90d55be5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d04c90d55be5_1.background = some s → e.identified s = true) :=
  linked_iff check_d04c90d55be5_1 e
set_option maxRecDepth 4096 in
example : tests check_d04c90d55be5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会的议事程序，保障和规范其行使职权，根据宪法、地方组织法等法律、法规，总结常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_f38deb8c9401_1 : Rule :=
  ⟨["健全省人民代表大会常务委员会的议事程序，保障和规范其行使职权"], some "根据宪法、地方组织法等法律、法规，总结常务委员会工作的实践经验", none⟩
theorem rule_f38deb8c9401_1 (e : Review) :
    linked check_f38deb8c9401_1 e = true ↔ e.sameVersion = true ∧ check_f38deb8c9401_1.goals ≠ [] ∧
      (∀ g ∈ check_f38deb8c9401_1.goals, e.supported g = true) ∧
      (∀ s, check_f38deb8c9401_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f38deb8c9401_1.background = some s → e.identified s = true) :=
  linked_iff check_f38deb8c9401_1 e
set_option maxRecDepth 4096 in
example : tests check_f38deb8c9401_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第一条（节选）　为了进一步推进我省民主政治建设，扩大公民有序的政治参与，使省人大常委会的立法和监督等工作更好地体现全省人民意志，根据《吉林省人民代表大会常务委员会议事规则》的有关规定，制定本办法。
首条整组目的和明示背景核对
-/
def check_e500dd9fbc16_1 : Rule :=
  ⟨["进一步推进我省民主政治建设，扩大公民有序的政治参与，使省人大常委会的立法和监督等工作更好地体现全省人民意志"], some "根据《吉林省人民代表大会常务委员会议事规则》的有关规定", none⟩
theorem rule_e500dd9fbc16_1 (e : Review) :
    linked check_e500dd9fbc16_1 e = true ↔ e.sameVersion = true ∧ check_e500dd9fbc16_1.goals ≠ [] ∧
      (∀ g ∈ check_e500dd9fbc16_1.goals, e.supported g = true) ∧
      (∀ s, check_e500dd9fbc16_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e500dd9fbc16_1.background = some s → e.identified s = true) :=
  linked_iff check_e500dd9fbc16_1 e
set_option maxRecDepth 4096 in
example : tests check_e500dd9fbc16_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第一条（节选）　为了保护和改善生态环境，加强危险废物管理，防治危险废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d09ea93f6dae_1 : Rule :=
  ⟨["保护和改善生态环境，加强危险废物管理，防治危险废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展"], some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律、法规", some "结合本省实际"⟩
theorem rule_d09ea93f6dae_1 (e : Review) :
    linked check_d09ea93f6dae_1 e = true ↔ e.sameVersion = true ∧ check_d09ea93f6dae_1.goals ≠ [] ∧
      (∀ g ∈ check_d09ea93f6dae_1.goals, e.supported g = true) ∧
      (∀ s, check_d09ea93f6dae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d09ea93f6dae_1.background = some s → e.identified s = true) :=
  linked_iff check_d09ea93f6dae_1 e
set_option maxRecDepth 4096 in
example : tests check_d09ea93f6dae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第一条（节选）　为了防治地质灾害，避免和减轻地质灾害造成的损失，维护人民生命和财产安全，促进经济和社会的可持续发展，根据国务院《地质灾害防治条例》，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2d8205710ad5_1 : Rule :=
  ⟨["防治地质灾害，避免和减轻地质灾害造成的损失，维护人民生命和财产安全，促进经济和社会的可持续发展"], some "根据国务院《地质灾害防治条例》", some "结合本省实际"⟩
theorem rule_2d8205710ad5_1 (e : Review) :
    linked check_2d8205710ad5_1 e = true ↔ e.sameVersion = true ∧ check_2d8205710ad5_1.goals ≠ [] ∧
      (∀ g ∈ check_2d8205710ad5_1.goals, e.supported g = true) ∧
      (∀ s, check_2d8205710ad5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2d8205710ad5_1.background = some s → e.identified s = true) :=
  linked_iff check_2d8205710ad5_1 e
set_option maxRecDepth 4096 in
example : tests check_2d8205710ad5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第一条（节选）　为加强城市供热管理，保障热生产企业、热经营企业和用户的合法权益，促进供用热市场有序发展，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1e8b5130c80e_1 : Rule :=
  ⟨["加强城市供热管理，保障热生产企业、热经营企业和用户的合法权益，促进供用热市场有序发展"], none, some "根据本省实际"⟩
theorem rule_1e8b5130c80e_1 (e : Review) :
    linked check_1e8b5130c80e_1 e = true ↔ e.sameVersion = true ∧ check_1e8b5130c80e_1.goals ≠ [] ∧
      (∀ g ∈ check_1e8b5130c80e_1.goals, e.supported g = true) ∧
      (∀ s, check_1e8b5130c80e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e8b5130c80e_1.background = some s → e.identified s = true) :=
  linked_iff check_1e8b5130c80e_1 e
set_option maxRecDepth 4096 in
example : tests check_1e8b5130c80e_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第一条（节选）　为维护各级各类学校（含幼儿园，下同）的合法权益，保护学校的校园、校舍，为师生提供良好的教学环境，促进教育事业的发展，特制定本条例。
首条整组目的和明示背景核对
-/
def check_de1b0fa35d92_1 : Rule :=
  ⟨["维护各级各类学校（含幼儿园，下同）的合法权益，保护学校的校园、校舍，为师生提供良好的教学环境，促进教育事业的发展"], none, none⟩
theorem rule_de1b0fa35d92_1 (e : Review) :
    linked check_de1b0fa35d92_1 e = true ↔ e.sameVersion = true ∧ check_de1b0fa35d92_1.goals ≠ [] ∧
      (∀ g ∈ check_de1b0fa35d92_1.goals, e.supported g = true) ∧
      (∀ s, check_de1b0fa35d92_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_de1b0fa35d92_1.background = some s → e.identified s = true) :=
  linked_iff check_de1b0fa35d92_1 e
set_option maxRecDepth 4096 in
example : tests check_de1b0fa35d92_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》以及有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fa80754e2ce7_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》以及有关法律、行政法规", some "结合本省实际"⟩
theorem rule_fa80754e2ce7_1 (e : Review) :
    linked check_fa80754e2ce7_1 e = true ↔ e.sameVersion = true ∧ check_fa80754e2ce7_1.goals ≠ [] ∧
      (∀ g ∈ check_fa80754e2ce7_1.goals, e.supported g = true) ∧
      (∀ s, check_fa80754e2ce7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fa80754e2ce7_1.background = some s → e.identified s = true) :=
  linked_iff check_fa80754e2ce7_1 e
set_option maxRecDepth 4096 in
example : tests check_fa80754e2ce7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》及有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_090c60e210c8_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》及有关法律、法规", some "结合本省实际"⟩
theorem rule_090c60e210c8_1 (e : Review) :
    linked check_090c60e210c8_1 e = true ↔ e.sameVersion = true ∧ check_090c60e210c8_1.goals ≠ [] ∧
      (∀ g ∈ check_090c60e210c8_1.goals, e.supported g = true) ∧
      (∀ s, check_090c60e210c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_090c60e210c8_1.background = some s → e.identified s = true) :=
  linked_iff check_090c60e210c8_1 e
set_option maxRecDepth 4096 in
example : tests check_090c60e210c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第一条（节选）　为了规范财会监督行为，加强财会监督工作，维护财经秩序，根据《中华人民共和国预算法》、《中华人民共和国会计法》、《财政违法行为处罚处分条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1dc403572e10_1 : Rule :=
  ⟨["规范财会监督行为，加强财会监督工作，维护财经秩序"], some "根据《中华人民共和国预算法》、《中华人民共和国会计法》、《财政违法行为处罚处分条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_1dc403572e10_1 (e : Review) :
    linked check_1dc403572e10_1 e = true ↔ e.sameVersion = true ∧ check_1dc403572e10_1.goals ≠ [] ∧
      (∀ g ∈ check_1dc403572e10_1.goals, e.supported g = true) ∧
      (∀ s, check_1dc403572e10_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1dc403572e10_1.background = some s → e.identified s = true) :=
  linked_iff check_1dc403572e10_1 e
set_option maxRecDepth 4096 in
example : tests check_1dc403572e10_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第一条（节选）　为了加强贸易计量的监督，维护社会主义市场经济秩序，保护消费者和经营者的合法权益，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b7724ec948d2_1 : Rule :=
  ⟨["加强贸易计量的监督，维护社会主义市场经济秩序，保护消费者和经营者的合法权益"], none, some "根据本省实际"⟩
theorem rule_b7724ec948d2_1 (e : Review) :
    linked check_b7724ec948d2_1 e = true ↔ e.sameVersion = true ∧ check_b7724ec948d2_1.goals ≠ [] ∧
      (∀ g ∈ check_b7724ec948d2_1.goals, e.supported g = true) ∧
      (∀ s, check_b7724ec948d2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b7724ec948d2_1.background = some s → e.identified s = true) :=
  linked_iff check_b7724ec948d2_1 e
set_option maxRecDepth 4096 in
example : tests check_b7724ec948d2_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
