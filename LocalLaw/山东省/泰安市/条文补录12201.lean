import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第一条（节选）　为了加强生态文明建设，促进城市绿化事业发展，保护和改善生态环境，突出泰安历史文化名城、风景旅游城市的特色，建设美丽泰安，根据国务院《城市绿化条例》等有关法规规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b2c5ca888163_1 : Rule :=
  ⟨["加强生态文明建设", "促进城市绿化事业发展", "保护和改善生态环境", "突出泰安历史文化名城、风景旅游城市的特色", "建设美丽泰安"], some "根据国务院《城市绿化条例》等有关法规规定", some "结合本市实际"⟩
theorem rule_b2c5ca888163_1 (e : Review) :
    linked check_b2c5ca888163_1 e = true ↔ e.sameVersion = true ∧ check_b2c5ca888163_1.goals ≠ [] ∧
      (∀ g ∈ check_b2c5ca888163_1.goals, e.supported g = true) ∧
      (∀ s, check_b2c5ca888163_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b2c5ca888163_1.background = some s → e.identified s = true) :=
  linked_iff check_b2c5ca888163_1 e
set_option maxRecDepth 4096 in
example : tests check_b2c5ca888163_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第一条（节选）　为了保护汶阳田资源，促进农业生产，保障粮食安全，维护生态平衡，传承优秀农耕文化遗产，推进可持续利用，助力乡村振兴，根据《中华人民共和国土地管理法》《中华人民共和国粮食安全保障法》、国务院《基本农田保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cc68abffa4dd_1 : Rule :=
  ⟨["保护汶阳田资源", "促进农业生产", "保障粮食安全", "维护生态平衡", "传承优秀农耕文化遗产", "推进可持续利用", "助力乡村振兴"], some "根据《中华人民共和国土地管理法》《中华人民共和国粮食安全保障法》、国务院《基本农田保护条例》等法律、法规", some "结合本市实际"⟩
theorem rule_cc68abffa4dd_1 (e : Review) :
    linked check_cc68abffa4dd_1 e = true ↔ e.sameVersion = true ∧ check_cc68abffa4dd_1.goals ≠ [] ∧
      (∀ g ∈ check_cc68abffa4dd_1.goals, e.supported g = true) ∧
      (∀ s, check_cc68abffa4dd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cc68abffa4dd_1.background = some s → e.identified s = true) :=
  linked_iff check_cc68abffa4dd_1 e
set_option maxRecDepth 4096 in
example : tests check_cc68abffa4dd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
