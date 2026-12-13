import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第一条（节选）　为了加强城市绿化建设和管理，保护和改善生态环境，美化生活环境，建设宜居城市，增进人民身心健康，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7b62e7946981_1 : Rule :=
  ⟨["加强城市绿化建设和管理", "保护和改善生态环境", "美化生活环境", "建设宜居城市", "增进人民身心健康"], some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等法律、法规", some "结合本市实际"⟩
theorem rule_7b62e7946981_1 (e : Review) :
    linked check_7b62e7946981_1 e = true ↔ e.sameVersion = true ∧ check_7b62e7946981_1.goals ≠ [] ∧
      (∀ g ∈ check_7b62e7946981_1.goals, e.supported g = true) ∧
      (∀ s, check_7b62e7946981_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7b62e7946981_1.background = some s → e.identified s = true) :=
  linked_iff check_7b62e7946981_1 e
set_option maxRecDepth 4096 in
example : tests check_7b62e7946981_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽驻马店建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市具体情况和实际需要，制定本条例。
制定目的与依据及本地背景核对
-/
def check_814908832c88_1 : Rule :=
  ⟨["保护和改善大气环境", "防治大气污染", "保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽驻马店建设", "加快推进人与自然和谐共生的现代化"], some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规", some "结合本市具体情况和实际需要"⟩
theorem rule_814908832c88_1 (e : Review) :
    linked check_814908832c88_1 e = true ↔ e.sameVersion = true ∧ check_814908832c88_1.goals ≠ [] ∧
      (∀ g ∈ check_814908832c88_1.goals, e.supported g = true) ∧
      (∀ s, check_814908832c88_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_814908832c88_1.background = some s → e.identified s = true) :=
  linked_iff check_814908832c88_1 e
set_option maxRecDepth 4096 in
example : tests check_814908832c88_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
