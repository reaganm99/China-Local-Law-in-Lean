import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第一条（节选）　为了保障和规范市人民代表大会常务委员会依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定，结合常务委员会工作的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1e6d29cf4ee6_1 : Rule :=
  ⟨["保障和规范市人民代表大会常务委员会依法行使职权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定", some "结合常务委员会工作的实际"⟩
theorem rule_1e6d29cf4ee6_1 (e : Review) :
    linked check_1e6d29cf4ee6_1 e = true ↔ e.sameVersion = true ∧ check_1e6d29cf4ee6_1.goals ≠ [] ∧
      (∀ g ∈ check_1e6d29cf4ee6_1.goals, e.supported g = true) ∧
      (∀ s, check_1e6d29cf4ee6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e6d29cf4ee6_1.background = some s → e.identified s = true) :=
  linked_iff check_1e6d29cf4ee6_1 e
set_option maxRecDepth 4096 in
example : tests check_1e6d29cf4ee6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第一条（节选）　为了保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_ae071b282b93_1 : Rule :=
  ⟨["保证市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律法规", some "结合本市实际"⟩
theorem rule_ae071b282b93_1 (e : Review) :
    linked check_ae071b282b93_1 e = true ↔ e.sameVersion = true ∧ check_ae071b282b93_1.goals ≠ [] ∧
      (∀ g ∈ check_ae071b282b93_1.goals, e.supported g = true) ∧
      (∀ s, check_ae071b282b93_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ae071b282b93_1.background = some s → e.identified s = true) :=
  linked_iff check_ae071b282b93_1 e
set_option maxRecDepth 4096 in
example : tests check_ae071b282b93_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第一条（节选）　为了规范城市供水用水行为，维护供水用水双方的合法权益，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b3d531296679_1 : Rule :=
  ⟨["规范城市供水用水行为", "维护供水用水双方的合法权益"], some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_b3d531296679_1 (e : Review) :
    linked check_b3d531296679_1 e = true ↔ e.sameVersion = true ∧ check_b3d531296679_1.goals ≠ [] ∧
      (∀ g ∈ check_b3d531296679_1.goals, e.supported g = true) ∧
      (∀ s, check_b3d531296679_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b3d531296679_1.background = some s → e.identified s = true) :=
  linked_iff check_b3d531296679_1 e
set_option maxRecDepth 4096 in
example : tests check_b3d531296679_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第一条（节选）　为了加强殡葬管理，深化殡葬改革，强化殡葬行业公益属性，促进社会主义精神文明和生态文明建设，根据国务院《殡葬管理条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8804e5c6d0ff_1 : Rule :=
  ⟨["加强殡葬管理", "深化殡葬改革", "强化殡葬行业公益属性", "促进社会主义精神文明和生态文明建设"], some "根据国务院《殡葬管理条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_8804e5c6d0ff_1 (e : Review) :
    linked check_8804e5c6d0ff_1 e = true ↔ e.sameVersion = true ∧ check_8804e5c6d0ff_1.goals ≠ [] ∧
      (∀ g ∈ check_8804e5c6d0ff_1.goals, e.supported g = true) ∧
      (∀ s, check_8804e5c6d0ff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8804e5c6d0ff_1.background = some s → e.identified s = true) :=
  linked_iff check_8804e5c6d0ff_1 e
set_option maxRecDepth 4096 in
example : tests check_8804e5c6d0ff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第一条（节选）　为进一步加强爱国卫生工作,改善城乡环境,提高公民的健康意识和健康水平,推动经济社会协调发展,依据《内蒙古自治区爱国卫生条例》等有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_0efe65f382f1_1 : Rule :=
  ⟨["进一步加强爱国卫生工作", "改善城乡环境", "提高公民的健康意识和健康水平", "推动经济社会协调发展"], some "依据《内蒙古自治区爱国卫生条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_0efe65f382f1_1 (e : Review) :
    linked check_0efe65f382f1_1 e = true ↔ e.sameVersion = true ∧ check_0efe65f382f1_1.goals ≠ [] ∧
      (∀ g ∈ check_0efe65f382f1_1.goals, e.supported g = true) ∧
      (∀ s, check_0efe65f382f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0efe65f382f1_1.background = some s → e.identified s = true) :=
  linked_iff check_0efe65f382f1_1 e
set_option maxRecDepth 4096 in
example : tests check_0efe65f382f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
