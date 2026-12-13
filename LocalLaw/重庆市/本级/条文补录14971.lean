import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第一条（节选）　为了加强对医疗机构的管理，规范医疗机构执业活动，促进医疗卫生事业的发展，保障公民健康，根据国务院《医疗机构管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7f757487f8e1_1 : Rule :=
  ⟨["加强对医疗机构的管理，规范医疗机构执业活动，促进医疗卫生事业的发展，保障公民健康"], some "根据国务院《医疗机构管理条例》和有关法律、行政法规", some "结合本市实际"⟩
theorem rule_7f757487f8e1_1 (e : Review) :
    linked check_7f757487f8e1_1 e = true ↔ e.sameVersion = true ∧ check_7f757487f8e1_1.goals ≠ [] ∧
      (∀ g ∈ check_7f757487f8e1_1.goals, e.supported g = true) ∧
      (∀ s, check_7f757487f8e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7f757487f8e1_1.background = some s → e.identified s = true) :=
  linked_iff check_7f757487f8e1_1 e
set_option maxRecDepth 4096 in
example : tests check_7f757487f8e1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第一条（节选）　为了防治地质灾害，避免和减轻地质灾害造成的损失，保障人民生命和财产安全，促进经济社会可持续发展和生态文明建设，根据《中华人民共和国突发事件应对法》《地质灾害防治条例》等法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f7dc296989df_1 : Rule :=
  ⟨["防治地质灾害，避免和减轻地质灾害造成的损失，保障人民生命和财产安全，促进经济社会可持续发展和生态文明建设"], some "根据《中华人民共和国突发事件应对法》《地质灾害防治条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_f7dc296989df_1 (e : Review) :
    linked check_f7dc296989df_1 e = true ↔ e.sameVersion = true ∧ check_f7dc296989df_1.goals ≠ [] ∧
      (∀ g ∈ check_f7dc296989df_1.goals, e.supported g = true) ∧
      (∀ s, check_f7dc296989df_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f7dc296989df_1.background = some s → e.identified s = true) :=
  linked_iff check_f7dc296989df_1 e
set_option maxRecDepth 4096 in
example : tests check_f7dc296989df_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，改善生态环境，促进人与自然和谐共处，保障经济社会可持续发展，根据《中华人民共和国水土保持法》等法律、行政法规，结合本市实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_8216a44c56b8_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，改善生态环境，促进人与自然和谐共处，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》等法律、行政法规", some "结合本市实际"⟩
theorem rule_8216a44c56b8_1 (e : Review) :
    linked check_8216a44c56b8_1 e = true ↔ e.sameVersion = true ∧ check_8216a44c56b8_1.goals ≠ [] ∧
      (∀ g ∈ check_8216a44c56b8_1.goals, e.supported g = true) ∧
      (∀ s, check_8216a44c56b8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8216a44c56b8_1.background = some s → e.identified s = true) :=
  linked_iff check_8216a44c56b8_1 e
set_option maxRecDepth 4096 in
example : tests check_8216a44c56b8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会治安和公共秩序，根据《中华人民共和国集会游行示威法》，结合本市实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_bdcd4dad9c90_1 : Rule :=
  ⟨["保障公民依法行使集会、游行、示威的权利，维护社会治安和公共秩序"], some "根据《中华人民共和国集会游行示威法》", some "结合本市实际"⟩
theorem rule_bdcd4dad9c90_1 (e : Review) :
    linked check_bdcd4dad9c90_1 e = true ↔ e.sameVersion = true ∧ check_bdcd4dad9c90_1.goals ≠ [] ∧
      (∀ g ∈ check_bdcd4dad9c90_1.goals, e.supported g = true) ∧
      (∀ s, check_bdcd4dad9c90_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bdcd4dad9c90_1.background = some s → e.identified s = true) :=
  linked_iff check_bdcd4dad9c90_1 e
set_option maxRecDepth 4096 in
example : tests check_bdcd4dad9c90_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第一条（节选）　为了遏制拐卖妇女、儿童的违法犯罪活动，保护妇女、儿童的人身权利，维护社会治安秩序，根据《中华人民共和国刑法》、《全国人民代表大会常务委员会关于严惩拐卖、绑架妇女、儿童的犯罪分子的决定》、《中华人民共和国妇女权益保障法》和《中华人民共和国未成年人保护法》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bf225a005086_1 : Rule :=
  ⟨["遏制拐卖妇女、儿童的违法犯罪活动，保护妇女、儿童的人身权利，维护社会治安秩序"], some "根据《中华人民共和国刑法》、《全国人民代表大会常务委员会关于严惩拐卖、绑架妇女、儿童的犯罪分子的决定》、《中华人民共和国妇女权益保障法》和《中华人民共和国未成年人保护法》等法律、法规", some "结合本市实际"⟩
theorem rule_bf225a005086_1 (e : Review) :
    linked check_bf225a005086_1 e = true ↔ e.sameVersion = true ∧ check_bf225a005086_1.goals ≠ [] ∧
      (∀ g ∈ check_bf225a005086_1.goals, e.supported g = true) ∧
      (∀ s, check_bf225a005086_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf225a005086_1.background = some s → e.identified s = true) :=
  linked_iff check_bf225a005086_1 e
set_option maxRecDepth 4096 in
example : tests check_bf225a005086_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第一条（节选）　为了查禁赌博行为，树立良好的社会风尚，维护社会治安秩序，根据《中华人民共和国治安管理处罚法》等法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e75967f0f818_1 : Rule :=
  ⟨["查禁赌博行为，树立良好的社会风尚，维护社会治安秩序"], some "根据《中华人民共和国治安管理处罚法》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_e75967f0f818_1 (e : Review) :
    linked check_e75967f0f818_1 e = true ↔ e.sameVersion = true ∧ check_e75967f0f818_1.goals ≠ [] ∧
      (∀ g ∈ check_e75967f0f818_1.goals, e.supported g = true) ∧
      (∀ s, check_e75967f0f818_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e75967f0f818_1.background = some s → e.identified s = true) :=
  linked_iff check_e75967f0f818_1 e
set_option maxRecDepth 4096 in
example : tests check_e75967f0f818_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第一条（节选）　为了加强气象工作，提高气象预报水平，防御和减轻气象灾害，保护人民生命财产安全，合理开发利用和保护气候资源，促进经济与社会发展，根据国家有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bedca01ab4e9_1 : Rule :=
  ⟨["加强气象工作，提高气象预报水平，防御和减轻气象灾害，保护人民生命财产安全，合理开发利用和保护气候资源，促进经济与社会发展"], some "根据国家有关法律、法规", some "结合本市实际"⟩
theorem rule_bedca01ab4e9_1 (e : Review) :
    linked check_bedca01ab4e9_1 e = true ↔ e.sameVersion = true ∧ check_bedca01ab4e9_1.goals ≠ [] ∧
      (∀ g ∈ check_bedca01ab4e9_1.goals, e.supported g = true) ∧
      (∀ s, check_bedca01ab4e9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bedca01ab4e9_1.background = some s → e.identified s = true) :=
  linked_iff check_bedca01ab4e9_1 e
set_option maxRecDepth 4096 in
example : tests check_bedca01ab4e9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第一条（节选）　为了防御气象灾害，避免、减轻气象灾害造成的损失，保障人民生命和财产安全，促进经济社会发展，根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_655ed2704514_1 : Rule :=
  ⟨["防御气象灾害，避免、减轻气象灾害造成的损失，保障人民生命和财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_655ed2704514_1 (e : Review) :
    linked check_655ed2704514_1 e = true ↔ e.sameVersion = true ∧ check_655ed2704514_1.goals ≠ [] ∧
      (∀ g ∈ check_655ed2704514_1.goals, e.supported g = true) ∧
      (∀ s, check_655ed2704514_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_655ed2704514_1.background = some s → e.identified s = true) :=
  linked_iff check_655ed2704514_1 e
set_option maxRecDepth 4096 in
example : tests check_655ed2704514_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第一条（节选）　为加强水域治安管理，维护水域治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》等有关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_52985f94780a_1 : Rule :=
  ⟨["加强水域治安管理，维护水域治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_52985f94780a_1 (e : Review) :
    linked check_52985f94780a_1 e = true ↔ e.sameVersion = true ∧ check_52985f94780a_1.goals ≠ [] ∧
      (∀ g ∈ check_52985f94780a_1.goals, e.supported g = true) ∧
      (∀ s, check_52985f94780a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_52985f94780a_1.background = some s → e.identified s = true) :=
  linked_iff check_52985f94780a_1 e
set_option maxRecDepth 4096 in
example : tests check_52985f94780a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第一条（节选）　为了预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，提高突发事件预防和应对能力，规范突发事件应对活动，提升城市安全韧性水平，保护人民生命财产安全，维护国家安全、公共安全、生态环境安全和社会秩序，根据《中华人民共和国突发事件应对法》等法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_423c1931157d_1 : Rule :=
  ⟨["预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，提高突发事件预防和应对能力，规范突发事件应对活动，提升城市安全韧性水平，保护人民生命财产安全，维护国家安全、公共安全、生态环境安全和社会秩序"], some "根据《中华人民共和国突发事件应对法》等法律、行政法规", some "结合本市实际"⟩
theorem rule_423c1931157d_1 (e : Review) :
    linked check_423c1931157d_1 e = true ↔ e.sameVersion = true ∧ check_423c1931157d_1.goals ≠ [] ∧
      (∀ g ∈ check_423c1931157d_1.goals, e.supported g = true) ∧
      (∀ s, check_423c1931157d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_423c1931157d_1.background = some s → e.identified s = true) :=
  linked_iff check_423c1931157d_1 e
set_option maxRecDepth 4096 in
example : tests check_423c1931157d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第一条（节选）　为了保护计算机信息系统的安全，促进计算机的应用和发展，根据《中华人民共和国治安管理处罚法》和《中华人民共和国计算机信息系统安全保护条例》等有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8424cf1e4166_1 : Rule :=
  ⟨["保护计算机信息系统的安全，促进计算机的应用和发展"], some "根据《中华人民共和国治安管理处罚法》和《中华人民共和国计算机信息系统安全保护条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_8424cf1e4166_1 (e : Review) :
    linked check_8424cf1e4166_1 e = true ↔ e.sameVersion = true ∧ check_8424cf1e4166_1.goals ≠ [] ∧
      (∀ g ∈ check_8424cf1e4166_1.goals, e.supported g = true) ∧
      (∀ s, check_8424cf1e4166_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8424cf1e4166_1.background = some s → e.identified s = true) :=
  linked_iff check_8424cf1e4166_1 e
set_option maxRecDepth 4096 in
example : tests check_8424cf1e4166_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_da9d7d22325c_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规", some "结合本市实际"⟩
theorem rule_da9d7d22325c_1 (e : Review) :
    linked check_da9d7d22325c_1 e = true ↔ e.sameVersion = true ∧ check_da9d7d22325c_1.goals ≠ [] ∧
      (∀ g ∈ check_da9d7d22325c_1.goals, e.supported g = true) ∧
      (∀ s, check_da9d7d22325c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_da9d7d22325c_1.background = some s → e.identified s = true) :=
  linked_iff check_da9d7d22325c_1 e
set_option maxRecDepth 4096 in
example : tests check_da9d7d22325c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
