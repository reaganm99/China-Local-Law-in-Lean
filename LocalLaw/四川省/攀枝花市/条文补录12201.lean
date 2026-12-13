import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第一条（节选）　为了加强四川攀枝花苏铁国家级自然保护区（以下称自然保护区）的保护、建设、管理和利用，确保攀枝花苏铁资源的安全，维持和恢复攀枝花苏铁野生种群数量，维护以攀枝花苏铁为主要保护对象的生态环境，根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等有关法律、法规，结合自然保护区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b63c04058019_1 : Rule :=
  ⟨["加强四川攀枝花苏铁国家级自然保护区（以下称自然保护区）的保护、建设、管理和利用", "确保攀枝花苏铁资源的安全", "维持和恢复攀枝花苏铁野生种群数量", "维护以攀枝花苏铁为主要保护对象的生态环境"], some "根据《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等有关法律、法规", some "结合自然保护区实际"⟩
theorem rule_b63c04058019_1 (e : Review) :
    linked check_b63c04058019_1 e = true ↔ e.sameVersion = true ∧ check_b63c04058019_1.goals ≠ [] ∧
      (∀ g ∈ check_b63c04058019_1.goals, e.supported g = true) ∧
      (∀ s, check_b63c04058019_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b63c04058019_1.background = some s → e.identified s = true) :=
  linked_iff check_b63c04058019_1 e
set_option maxRecDepth 4096 in
example : tests check_b63c04058019_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第一条（节选）　为了促进城市绿化事业的发展，推进阳光花城建设，改善生态环境，美化生活环境，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和《四川省城市园林绿化条例》等法律、法规，结合攀枝花市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7d6264079e64_1 : Rule :=
  ⟨["促进城市绿化事业的发展", "推进阳光花城建设", "改善生态环境", "美化生活环境"], some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和《四川省城市园林绿化条例》等法律、法规", some "结合攀枝花市实际"⟩
theorem rule_7d6264079e64_1 (e : Review) :
    linked check_7d6264079e64_1 e = true ↔ e.sameVersion = true ∧ check_7d6264079e64_1.goals ≠ [] ∧
      (∀ g ∈ check_7d6264079e64_1.goals, e.supported g = true) ∧
      (∀ s, check_7d6264079e64_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d6264079e64_1.background = some s → e.identified s = true) :=
  linked_iff check_7d6264079e64_1 e
set_option maxRecDepth 4096 in
example : tests check_7d6264079e64_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
