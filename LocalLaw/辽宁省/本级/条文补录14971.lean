import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第一条（节选）　为了规范公安机关警务辅助人员（以下简称辅警）管理，保障和监督辅警协助人民警察依法履行职责，维护辅警合法权益，发挥其协助公安机关履行维护社会治安、预防和制止违法犯罪、服务人民群众等方面职能的作用，根据有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5a79a9060513_1 : Rule :=
  ⟨["规范公安机关警务辅助人员（以下简称辅警）管理，保障和监督辅警协助人民警察依法履行职责，维护辅警合法权益，发挥其协助公安机关履行维护社会治安、预防和制止违法犯罪、服务人民群众等方面职能的作用"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_5a79a9060513_1 (e : Review) :
    linked check_5a79a9060513_1 e = true ↔ e.sameVersion = true ∧ check_5a79a9060513_1.goals ≠ [] ∧
      (∀ g ∈ check_5a79a9060513_1.goals, e.supported g = true) ∧
      (∀ s, check_5a79a9060513_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5a79a9060513_1.background = some s → e.identified s = true) :=
  linked_iff check_5a79a9060513_1 e
set_option maxRecDepth 4096 in
example : tests check_5a79a9060513_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第一条（节选）　为了加强对娱乐、饮食、服务场所的治安管理，维护社会治安秩序，预防违法犯罪，保障公民、法人和其他组织的合法权益，根据有关法律、法规，结合我省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_444a3ba97230_1 : Rule :=
  ⟨["加强对娱乐、饮食、服务场所的治安管理，维护社会治安秩序，预防违法犯罪，保障公民、法人和其他组织的合法权益"], some "根据有关法律、法规", some "结合我省实际"⟩
theorem rule_444a3ba97230_1 (e : Review) :
    linked check_444a3ba97230_1 e = true ↔ e.sameVersion = true ∧ check_444a3ba97230_1.goals ≠ [] ∧
      (∀ g ∈ check_444a3ba97230_1.goals, e.supported g = true) ∧
      (∀ s, check_444a3ba97230_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_444a3ba97230_1.background = some s → e.identified s = true) :=
  linked_iff check_444a3ba97230_1 e
set_option maxRecDepth 4096 in
example : tests check_444a3ba97230_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第一条（节选）　为发展本省体育事业，增强人民体质，提高运动技术水平，促进社会主义物质文明和精神文明建设，根据《中华人民共和国体育法》，并依照有关法律、法规，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_2b8f86fdb8d7_1 : Rule :=
  ⟨["发展本省体育事业，增强人民体质，提高运动技术水平，促进社会主义物质文明和精神文明建设"], some "根据《中华人民共和国体育法》，并依照有关法律、法规", some "结合本省实际"⟩
theorem rule_2b8f86fdb8d7_1 (e : Review) :
    linked check_2b8f86fdb8d7_1 e = true ↔ e.sameVersion = true ∧ check_2b8f86fdb8d7_1.goals ≠ [] ∧
      (∀ g ∈ check_2b8f86fdb8d7_1.goals, e.supported g = true) ∧
      (∀ s, check_2b8f86fdb8d7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b8f86fdb8d7_1.background = some s → e.identified s = true) :=
  linked_iff check_2b8f86fdb8d7_1 e
set_option maxRecDepth 4096 in
example : tests check_2b8f86fdb8d7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第一条（节选）　为了有效防御气象灾害，保障人民生命财产安全，促进经济社会发展,根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bb2b6795256d_1 : Rule :=
  ⟨["有效防御气象灾害，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_bb2b6795256d_1 (e : Review) :
    linked check_bb2b6795256d_1 e = true ↔ e.sameVersion = true ∧ check_bb2b6795256d_1.goals ≠ [] ∧
      (∀ g ∈ check_bb2b6795256d_1.goals, e.supported g = true) ∧
      (∀ s, check_bb2b6795256d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb2b6795256d_1.background = some s → e.identified s = true) :=
  linked_iff check_bb2b6795256d_1 e
set_option maxRecDepth 4096 in
example : tests check_bb2b6795256d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第一条（节选）　为了及时、准确、公正地对涉案物品进行估价，维护国家利益以及公民、法人和其他组织的合法权益，根据有关法律、法规的规定，制定本条例。
首条整组目的和明示背景核对
-/
def check_a171c15d6162_1 : Rule :=
  ⟨["及时、准确、公正地对涉案物品进行估价，维护国家利益以及公民、法人和其他组织的合法权益"], some "根据有关法律、法规的规定", none⟩
theorem rule_a171c15d6162_1 (e : Review) :
    linked check_a171c15d6162_1 e = true ↔ e.sameVersion = true ∧ check_a171c15d6162_1.goals ≠ [] ∧
      (∀ g ∈ check_a171c15d6162_1.goals, e.supported g = true) ∧
      (∀ s, check_a171c15d6162_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a171c15d6162_1.background = some s → e.identified s = true) :=
  linked_iff check_a171c15d6162_1 e
set_option maxRecDepth 4096 in
example : tests check_a171c15d6162_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第一条（节选）　为了加强煤矿安全生产监督管理,防止和减少煤矿生产安全事故,保障煤矿职工生命安全,促进经济和社会协调发展,根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_80cae21d12f7_1 : Rule :=
  ⟨["加强煤矿安全生产监督管理,防止和减少煤矿生产安全事故,保障煤矿职工生命安全,促进经济和社会协调发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_80cae21d12f7_1 (e : Review) :
    linked check_80cae21d12f7_1 e = true ↔ e.sameVersion = true ∧ check_80cae21d12f7_1.goals ≠ [] ∧
      (∀ g ∈ check_80cae21d12f7_1.goals, e.supported g = true) ∧
      (∀ s, check_80cae21d12f7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_80cae21d12f7_1.background = some s → e.identified s = true) :=
  linked_iff check_80cae21d12f7_1 e
set_option maxRecDepth 4096 in
example : tests check_80cae21d12f7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第一条（节选）　为了实施《中华人民共和国精神卫生法》,加强精神卫生服务能力建设和提高精神障碍患者医疗保障水平，维护精神障碍患者的合法权益，促进社会和谐稳定，制定本条例。
首条整组目的和明示背景核对
-/
def check_d502d5820df7_1 : Rule :=
  ⟨["实施《中华人民共和国精神卫生法》,加强精神卫生服务能力建设和提高精神障碍患者医疗保障水平，维护精神障碍患者的合法权益，促进社会和谐稳定"], none, none⟩
theorem rule_d502d5820df7_1 (e : Review) :
    linked check_d502d5820df7_1 e = true ↔ e.sameVersion = true ∧ check_d502d5820df7_1.goals ≠ [] ∧
      (∀ g ∈ check_d502d5820df7_1.goals, e.supported g = true) ∧
      (∀ s, check_d502d5820df7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d502d5820df7_1.background = some s → e.identified s = true) :=
  linked_iff check_d502d5820df7_1 e
set_option maxRecDepth 4096 in
example : tests check_d502d5820df7_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
