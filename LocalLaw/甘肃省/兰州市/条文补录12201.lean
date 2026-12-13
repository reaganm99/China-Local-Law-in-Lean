import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第一条（节选）　为了加强城市重点公共绿地的保护和管理，美化城市环境，增进人民身心健康，根据国务院《城市绿化条例》及有关法律、法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_e67948b6bf9f_1 : Rule :=
  ⟨["加强城市重点公共绿地的保护和管理", "美化城市环境", "增进人民身心健康"], some "根据国务院《城市绿化条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_e67948b6bf9f_1 (e : Review) :
    linked check_e67948b6bf9f_1 e = true ↔ e.sameVersion = true ∧ check_e67948b6bf9f_1.goals ≠ [] ∧
      (∀ g ∈ check_e67948b6bf9f_1.goals, e.supported g = true) ∧
      (∀ s, check_e67948b6bf9f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e67948b6bf9f_1.background = some s → e.identified s = true) :=
  linked_iff check_e67948b6bf9f_1 e
set_option maxRecDepth 4096 in
example : tests check_e67948b6bf9f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第一条（节选）　为了实施可持续发展和西部大开发战略，深入持久地开展全民义务植树运动，促进城乡绿化，改善生态环境，推动黄河流域生态保护和高质量发展，根据《中华人民共和国森林法》《关于开展全民义务植树运动的决议》、国务院《关于开展全民义务植树运动的实施办法》等法律、法规，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_dfee331216e8_1 : Rule :=
  ⟨["实施可持续发展和西部大开发战略", "深入持久地开展全民义务植树运动", "促进城乡绿化", "改善生态环境", "推动黄河流域生态保护和高质量发展"], some "根据《中华人民共和国森林法》《关于开展全民义务植树运动的决议》、国务院《关于开展全民义务植树运动的实施办法》等法律、法规", some "结合本市实际"⟩
theorem rule_dfee331216e8_1 (e : Review) :
    linked check_dfee331216e8_1 e = true ↔ e.sameVersion = true ∧ check_dfee331216e8_1.goals ≠ [] ∧
      (∀ g ∈ check_dfee331216e8_1.goals, e.supported g = true) ∧
      (∀ s, check_dfee331216e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dfee331216e8_1.background = some s → e.identified s = true) :=
  linked_iff check_dfee331216e8_1 e
set_option maxRecDepth 4096 in
example : tests check_dfee331216e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第一条（节选）　为了加强城市园林绿化的规划、建设和管理，提高绿化覆盖率，保护和改善生态环境，美化市容，增进人民身心健康，根据国务院《城市绿化条例》和有关法律、法规，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_ea376b4fdee0_1 : Rule :=
  ⟨["加强城市园林绿化的规划、建设和管理", "提高绿化覆盖率", "保护和改善生态环境", "美化市容", "增进人民身心健康"], some "根据国务院《城市绿化条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_ea376b4fdee0_1 (e : Review) :
    linked check_ea376b4fdee0_1 e = true ↔ e.sameVersion = true ∧ check_ea376b4fdee0_1.goals ≠ [] ∧
      (∀ g ∈ check_ea376b4fdee0_1.goals, e.supported g = true) ∧
      (∀ s, check_ea376b4fdee0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea376b4fdee0_1.background = some s → e.identified s = true) :=
  linked_iff check_ea376b4fdee0_1 e
set_option maxRecDepth 4096 in
example : tests check_ea376b4fdee0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第一条（节选）　为了坚持和贯彻党的群众路线，坚持和发展新时代“枫桥经验”，构建兰州市田字型基层治理体系，打造基层治理兰州样板，高质量推进基层治理体系和治理能力现代化建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a6cc13ee45bf_1 : Rule :=
  ⟨["坚持和贯彻党的群众路线", "坚持和发展新时代“枫桥经验”", "构建兰州市田字型基层治理体系", "打造基层治理兰州样板", "高质量推进基层治理体系和治理能力现代化建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_a6cc13ee45bf_1 (e : Review) :
    linked check_a6cc13ee45bf_1 e = true ↔ e.sameVersion = true ∧ check_a6cc13ee45bf_1.goals ≠ [] ∧
      (∀ g ∈ check_a6cc13ee45bf_1.goals, e.supported g = true) ∧
      (∀ s, check_a6cc13ee45bf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6cc13ee45bf_1.background = some s → e.identified s = true) :=
  linked_iff check_a6cc13ee45bf_1 e
set_option maxRecDepth 4096 in
example : tests check_a6cc13ee45bf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第一条（节选）　为了保护黄河风情线大景区（以下简称大景区）的自然生态和人文环境，规范大景区保护管理行为，保护传承弘扬黄河文化，推进黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》等法律、法规，结合大景区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_02bf2fd9aeaf_1 : Rule :=
  ⟨["保护黄河风情线大景区（以下简称大景区）的自然生态和人文环境", "规范大景区保护管理行为", "保护传承弘扬黄河文化", "推进黄河流域生态保护和高质量发展"], some "根据《中华人民共和国黄河保护法》等法律、法规", some "结合大景区实际"⟩
theorem rule_02bf2fd9aeaf_1 (e : Review) :
    linked check_02bf2fd9aeaf_1 e = true ↔ e.sameVersion = true ∧ check_02bf2fd9aeaf_1.goals ≠ [] ∧
      (∀ g ∈ check_02bf2fd9aeaf_1.goals, e.supported g = true) ∧
      (∀ s, check_02bf2fd9aeaf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_02bf2fd9aeaf_1.background = some s → e.identified s = true) :=
  linked_iff check_02bf2fd9aeaf_1 e
set_option maxRecDepth 4096 in
example : tests check_02bf2fd9aeaf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
