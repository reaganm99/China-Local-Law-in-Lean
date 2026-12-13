import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第一条（节选）　为了规范医疗保障关系，健全多层次医疗保障体系，优化医疗保障服务，维护公民医疗保障合法权益，推动医疗保障事业高质量发展，推进健康上海建设，根据《中华人民共和国社会保险法》《中华人民共和国基本医疗卫生与健康促进法》《医疗保障基金使用监督管理条例》等法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ce5b2d44e722_1 : Rule :=
  ⟨["规范医疗保障关系，健全多层次医疗保障体系，优化医疗保障服务，维护公民医疗保障合法权益，推动医疗保障事业高质量发展，推进健康上海建设"], some "根据《中华人民共和国社会保险法》《中华人民共和国基本医疗卫生与健康促进法》《医疗保障基金使用监督管理条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_ce5b2d44e722_1 (e : Review) :
    linked check_ce5b2d44e722_1 e = true ↔ e.sameVersion = true ∧ check_ce5b2d44e722_1.goals ≠ [] ∧
      (∀ g ∈ check_ce5b2d44e722_1.goals, e.supported g = true) ∧
      (∀ s, check_ce5b2d44e722_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce5b2d44e722_1.background = some s → e.identified s = true) :=
  linked_iff check_ce5b2d44e722_1 e
set_option maxRecDepth 4096 in
example : tests check_ce5b2d44e722_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第一条（节选）　为了加强和规范地面沉降防治工作，避免和减轻地面沉降造成的损失，维护人民生命和财产安全，促进经济和社会可持续发展，根据《地质灾害防治条例》和其他有关法律、行政法规的规定，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_655bb45f217c_1 : Rule :=
  ⟨["加强和规范地面沉降防治工作，避免和减轻地面沉降造成的损失，维护人民生命和财产安全，促进经济和社会可持续发展"], some "根据《地质灾害防治条例》和其他有关法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_655bb45f217c_1 (e : Review) :
    linked check_655bb45f217c_1 e = true ↔ e.sameVersion = true ∧ check_655bb45f217c_1.goals ≠ [] ∧
      (∀ g ∈ check_655bb45f217c_1.goals, e.supported g = true) ∧
      (∀ s, check_655bb45f217c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_655bb45f217c_1.background = some s → e.identified s = true) :=
  linked_iff check_655bb45f217c_1 e
set_option maxRecDepth 4096 in
example : tests check_655bb45f217c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第一条（节选）　为加强城市管理综合行政执法工作，规范行政执法行为，提高行政执法效率和水平，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_36f69333fd7f_1 : Rule :=
  ⟨["加强城市管理综合行政执法工作，规范行政执法行为，提高行政执法效率和水平，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_36f69333fd7f_1 (e : Review) :
    linked check_36f69333fd7f_1 e = true ↔ e.sameVersion = true ∧ check_36f69333fd7f_1.goals ≠ [] ∧
      (∀ g ∈ check_36f69333fd7f_1.goals, e.supported g = true) ∧
      (∀ s, check_36f69333fd7f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_36f69333fd7f_1.background = some s → e.identified s = true) :=
  linked_iff check_36f69333fd7f_1 e
set_option maxRecDepth 4096 in
example : tests check_36f69333fd7f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第一条（节选）　为了规范家政服务活动，维护家政服务各方的合法权益，促进家政服务业健康发展，根据本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_473182527b7b_1 : Rule :=
  ⟨["规范家政服务活动，维护家政服务各方的合法权益，促进家政服务业健康发展"], none, some "根据本市实际"⟩
theorem rule_473182527b7b_1 (e : Review) :
    linked check_473182527b7b_1 e = true ↔ e.sameVersion = true ∧ check_473182527b7b_1.goals ≠ [] ∧
      (∀ g ∈ check_473182527b7b_1.goals, e.supported g = true) ∧
      (∀ s, check_473182527b7b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_473182527b7b_1.background = some s → e.identified s = true) :=
  linked_iff check_473182527b7b_1 e
set_option maxRecDepth 4096 in
example : tests check_473182527b7b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第一条（节选）　为了规范急救医疗服务，维护急救医疗秩序，完善急救医疗服务体系，实现救死扶伤的宗旨,制定本条例。
首条整组目的和明示背景核对
-/
def check_28c4a859cadc_1 : Rule :=
  ⟨["规范急救医疗服务，维护急救医疗秩序，完善急救医疗服务体系，实现救死扶伤的宗旨"], none, none⟩
theorem rule_28c4a859cadc_1 (e : Review) :
    linked check_28c4a859cadc_1 e = true ↔ e.sameVersion = true ∧ check_28c4a859cadc_1.goals ≠ [] ∧
      (∀ g ∈ check_28c4a859cadc_1.goals, e.supported g = true) ∧
      (∀ s, check_28c4a859cadc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_28c4a859cadc_1.background = some s → e.identified s = true) :=
  linked_iff check_28c4a859cadc_1 e
set_option maxRecDepth 4096 in
example : tests check_28c4a859cadc_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第一条（节选）　为了加强特种行业和公共场所的治安管理，维护社会治安秩序，保障公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》《中华人民共和国人民警察法》和其他有关法律、行政法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_645beb1a974f_1 : Rule :=
  ⟨["加强特种行业和公共场所的治安管理，维护社会治安秩序，保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》《中华人民共和国人民警察法》和其他有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_645beb1a974f_1 (e : Review) :
    linked check_645beb1a974f_1 e = true ↔ e.sameVersion = true ∧ check_645beb1a974f_1.goals ≠ [] ∧
      (∀ g ∈ check_645beb1a974f_1.goals, e.supported g = true) ∧
      (∀ s, check_645beb1a974f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_645beb1a974f_1.background = some s → e.identified s = true) :=
  linked_iff check_645beb1a974f_1 e
set_option maxRecDepth 4096 in
example : tests check_645beb1a974f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第一条（节选）　为了加强社会治安综合治理，维护治安秩序和社会稳定，促进社会主义和谐社会建设，根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》和有关法律、行政法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b665fd80fd95_1 : Rule :=
  ⟨["加强社会治安综合治理，维护治安秩序和社会稳定，促进社会主义和谐社会建设"], some "根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》和有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_b665fd80fd95_1 (e : Review) :
    linked check_b665fd80fd95_1 e = true ↔ e.sameVersion = true ∧ check_b665fd80fd95_1.goals ≠ [] ∧
      (∀ g ∈ check_b665fd80fd95_1.goals, e.supported g = true) ∧
      (∀ s, check_b665fd80fd95_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b665fd80fd95_1.background = some s → e.identified s = true) :=
  linked_iff check_b665fd80fd95_1 e
set_option maxRecDepth 4096 in
example : tests check_b665fd80fd95_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》以及其他相关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_861079669184_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》以及其他相关法律、行政法规", some "结合本市实际"⟩
theorem rule_861079669184_1 (e : Review) :
    linked check_861079669184_1 e = true ↔ e.sameVersion = true ∧ check_861079669184_1.goals ≠ [] ∧
      (∀ g ∈ check_861079669184_1.goals, e.supported g = true) ∧
      (∀ s, check_861079669184_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_861079669184_1.background = some s → e.identified s = true) :=
  linked_iff check_861079669184_1 e
set_option maxRecDepth 4096 in
example : tests check_861079669184_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
