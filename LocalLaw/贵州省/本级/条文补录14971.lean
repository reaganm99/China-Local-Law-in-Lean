import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第一条（节选）　为了规范交通运输综合行政执法行为，保障和监督交通运输主管部门及其综合行政执法机构和执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展，根据《中华人民共和国行政处罚法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b9bc408a4d77_1 : Rule :=
  ⟨["规范交通运输综合行政执法行为，保障和监督交通运输主管部门及其综合行政执法机构和执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展"], some "根据《中华人民共和国行政处罚法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_b9bc408a4d77_1 (e : Review) :
    linked check_b9bc408a4d77_1 e = true ↔ e.sameVersion = true ∧ check_b9bc408a4d77_1.goals ≠ [] ∧
      (∀ g ∈ check_b9bc408a4d77_1.goals, e.supported g = true) ∧
      (∀ s, check_b9bc408a4d77_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b9bc408a4d77_1.background = some s → e.identified s = true) :=
  linked_iff check_b9bc408a4d77_1 e
set_option maxRecDepth 4096 in
example : tests check_b9bc408a4d77_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第一条（节选）　为加强对人工影响天气工作的管理，防御和减轻气象灾害，科学开发利用空中云水资源，促进生态文明建设，根据《中华人民共和国气象法》《人工影响天气管理条例》和有关法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ee558237ce8d_1 : Rule :=
  ⟨["加强对人工影响天气工作的管理，防御和减轻气象灾害，科学开发利用空中云水资源，促进生态文明建设"], some "根据《中华人民共和国气象法》《人工影响天气管理条例》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_ee558237ce8d_1 (e : Review) :
    linked check_ee558237ce8d_1 e = true ↔ e.sameVersion = true ∧ check_ee558237ce8d_1.goals ≠ [] ∧
      (∀ g ∈ check_ee558237ce8d_1.goals, e.supported g = true) ∧
      (∀ s, check_ee558237ce8d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ee558237ce8d_1.background = some s → e.identified s = true) :=
  linked_iff check_ee558237ce8d_1 e
set_option maxRecDepth 4096 in
example : tests check_ee558237ce8d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常务委员会）自身建设，使常务委员会组成人员更好地履行职责、开展工作，根据宪法和有关法律、法规的规定，总结实践经验，制定本守则。
首条整组目的和明示背景核对
-/
def check_b80d1f16d747_1 : Rule :=
  ⟨["加强省人民代表大会常务委员会（以下简称常务委员会）自身建设，使常务委员会组成人员更好地履行职责、开展工作"], some "根据宪法和有关法律、法规的规定，总结实践经验", none⟩
theorem rule_b80d1f16d747_1 (e : Review) :
    linked check_b80d1f16d747_1 e = true ↔ e.sameVersion = true ∧ check_b80d1f16d747_1.goals ≠ [] ∧
      (∀ g ∈ check_b80d1f16d747_1.goals, e.supported g = true) ∧
      (∀ s, check_b80d1f16d747_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b80d1f16d747_1.background = some s → e.identified s = true) :=
  linked_iff check_b80d1f16d747_1 e
set_option maxRecDepth 4096 in
example : tests check_b80d1f16d747_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第一条（节选）　为了保障和规范省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项职权，根据《中华人民共和国宪法》，以及《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_a4ac14d3c07d_1 : Rule :=
  ⟨["保障和规范省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项职权"], some "根据《中华人民共和国宪法》，以及《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律", some "结合本省实际"⟩
theorem rule_a4ac14d3c07d_1 (e : Review) :
    linked check_a4ac14d3c07d_1 e = true ↔ e.sameVersion = true ∧ check_a4ac14d3c07d_1.goals ≠ [] ∧
      (∀ g ∈ check_a4ac14d3c07d_1.goals, e.supported g = true) ∧
      (∀ s, check_a4ac14d3c07d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a4ac14d3c07d_1.background = some s → e.identified s = true) :=
  linked_iff check_a4ac14d3c07d_1 e
set_option maxRecDepth 4096 in
example : tests check_a4ac14d3c07d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，维护公安机关警务辅助人员合法权益，发挥其协助公安机关履行维护社会治安、预防和制止违法犯罪、服务人民群众等方面职能的作用，根据有关法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0eed7c43ff5b_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，维护公安机关警务辅助人员合法权益，发挥其协助公安机关履行维护社会治安、预防和制止违法犯罪、服务人民群众等方面职能的作用"], some "根据有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_0eed7c43ff5b_1 (e : Review) :
    linked check_0eed7c43ff5b_1 e = true ↔ e.sameVersion = true ∧ check_0eed7c43ff5b_1.goals ≠ [] ∧
      (∀ g ∈ check_0eed7c43ff5b_1.goals, e.supported g = true) ∧
      (∀ s, check_0eed7c43ff5b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0eed7c43ff5b_1.background = some s → e.identified s = true) :=
  linked_iff check_0eed7c43ff5b_1 e
set_option maxRecDepth 4096 in
example : tests check_0eed7c43ff5b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，治理石漠化，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》和有关法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3fbbf88a4ed3_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，治理石漠化，改善生态环境，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_3fbbf88a4ed3_1 (e : Review) :
    linked check_3fbbf88a4ed3_1 e = true ↔ e.sameVersion = true ∧ check_3fbbf88a4ed3_1.goals ≠ [] ∧
      (∀ g ∈ check_3fbbf88a4ed3_1.goals, e.supported g = true) ∧
      (∀ s, check_3fbbf88a4ed3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3fbbf88a4ed3_1.background = some s → e.identified s = true) :=
  linked_iff check_3fbbf88a4ed3_1 e
set_option maxRecDepth 4096 in
example : tests check_3fbbf88a4ed3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第一条（节选）　为了加强和规范自然灾害防治工作，提高全社会自然灾害防治能力，减轻灾害风险和灾害损失，保护人民群众生命财产安全，促进经济社会高质量发展，根据《中华人民共和国突发事件应对法》《自然灾害救助条例》等法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_46c6e8b741f1_1 : Rule :=
  ⟨["加强和规范自然灾害防治工作，提高全社会自然灾害防治能力，减轻灾害风险和灾害损失，保护人民群众生命财产安全，促进经济社会高质量发展"], some "根据《中华人民共和国突发事件应对法》《自然灾害救助条例》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_46c6e8b741f1_1 (e : Review) :
    linked check_46c6e8b741f1_1 e = true ↔ e.sameVersion = true ∧ check_46c6e8b741f1_1.goals ≠ [] ∧
      (∀ g ∈ check_46c6e8b741f1_1.goals, e.supported g = true) ∧
      (∀ s, check_46c6e8b741f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_46c6e8b741f1_1.background = some s → e.identified s = true) :=
  linked_iff check_46c6e8b741f1_1 e
set_option maxRecDepth 4096 in
example : tests check_46c6e8b741f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等有关法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_6cdc7d1cd61b_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_6cdc7d1cd61b_1 (e : Review) :
    linked check_6cdc7d1cd61b_1 e = true ↔ e.sameVersion = true ∧ check_6cdc7d1cd61b_1.goals ≠ [] ∧
      (∀ g ∈ check_6cdc7d1cd61b_1.goals, e.supported g = true) ∧
      (∀ s, check_6cdc7d1cd61b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6cdc7d1cd61b_1.background = some s → e.identified s = true) :=
  linked_iff check_6cdc7d1cd61b_1 e
set_option maxRecDepth 4096 in
example : tests check_6cdc7d1cd61b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
