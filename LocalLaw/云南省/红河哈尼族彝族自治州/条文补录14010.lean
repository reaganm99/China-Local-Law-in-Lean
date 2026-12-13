import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第一条（节选）　为了加强大屯海、长桥海、三角海的保护管理，防治水污染，改善流域生态，提升城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国环境保护法》等法律法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_edd8197f25fa_1 : Rule :=
  ⟨["加强大屯海、长桥海、三角海的保护管理", "防治水污染", "改善流域生态", "提升城乡人居环境", "促进生态文明建设和经济社会可持续发展"], some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国环境保护法》等法律法规", some "结合实际"⟩
theorem rule_edd8197f25fa_1 (e : Review) :
    linked check_edd8197f25fa_1 e = true ↔ e.sameVersion = true ∧ check_edd8197f25fa_1.goals ≠ [] ∧
      (∀ g ∈ check_edd8197f25fa_1.goals, e.supported g = true) ∧
      (∀ s, check_edd8197f25fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edd8197f25fa_1.background = some s → e.identified s = true) :=
  linked_iff check_edd8197f25fa_1 e
set_option maxRecDepth 4096 in
example : tests check_edd8197f25fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第一条（节选）　为了关爱保护留守儿童，保障留守儿童合法权益和身心健康，根据《中华人民共和国未成年人保护法》等法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_641f3b59ba48_1 : Rule :=
  ⟨["关爱保护留守儿童", "保障留守儿童合法权益和身心健康"], some "根据《中华人民共和国未成年人保护法》等法律、法规", some "结合自治州实际"⟩
theorem rule_641f3b59ba48_1 (e : Review) :
    linked check_641f3b59ba48_1 e = true ↔ e.sameVersion = true ∧ check_641f3b59ba48_1.goals ≠ [] ∧
      (∀ g ∈ check_641f3b59ba48_1.goals, e.supported g = true) ∧
      (∀ s, check_641f3b59ba48_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_641f3b59ba48_1.background = some s → e.identified s = true) :=
  linked_iff check_641f3b59ba48_1 e
set_option maxRecDepth 4096 in
example : tests check_641f3b59ba48_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第一条（节选）　为了规范城市管理，完善城市功能，提升城市公共服务水平，建设文明、宜居城市，根据《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合蒙自市（以下简称市）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e574ee3bd24c_1 : Rule :=
  ⟨["规范城市管理", "完善城市功能", "提升城市公共服务水平", "建设文明、宜居城市"], some "根据《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等有关法律、法规", some "结合蒙自市（以下简称市）实际"⟩
theorem rule_e574ee3bd24c_1 (e : Review) :
    linked check_e574ee3bd24c_1 e = true ↔ e.sameVersion = true ∧ check_e574ee3bd24c_1.goals ≠ [] ∧
      (∀ g ∈ check_e574ee3bd24c_1.goals, e.supported g = true) ∧
      (∀ s, check_e574ee3bd24c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e574ee3bd24c_1.background = some s → e.identified s = true) :=
  linked_iff check_e574ee3bd24c_1 e
set_option maxRecDepth 4096 in
example : tests check_e574ee3bd24c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第一条（节选）　为了保障非物质文化遗产项目代表性传承人合法权益，促进非物质文化遗产传承发展，根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等有关法律法规，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9cd403870e4a_1 : Rule :=
  ⟨["保障非物质文化遗产项目代表性传承人合法权益", "促进非物质文化遗产传承发展"], some "根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等有关法律法规", some "结合本州实际"⟩
theorem rule_9cd403870e4a_1 (e : Review) :
    linked check_9cd403870e4a_1 e = true ↔ e.sameVersion = true ∧ check_9cd403870e4a_1.goals ≠ [] ∧
      (∀ g ∈ check_9cd403870e4a_1.goals, e.supported g = true) ∧
      (∀ s, check_9cd403870e4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9cd403870e4a_1.background = some s → e.identified s = true) :=
  linked_iff check_9cd403870e4a_1 e
set_option maxRecDepth 4096 in
example : tests check_9cd403870e4a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
