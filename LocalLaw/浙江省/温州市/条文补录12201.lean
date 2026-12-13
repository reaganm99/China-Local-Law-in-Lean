import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第一条（节选）　为了加强全民阅读服务工作,保障公民阅读权益,培养全民阅读习惯,提升全民阅读能力,提高公民思想道德素质和科学文化素质,推动社会文明进步,根据有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_880459fb8959_1 : Rule :=
  ⟨["加强全民阅读服务工作", "保障公民阅读权益", "培养全民阅读习惯", "提升全民阅读能力", "提高公民思想道德素质和科学文化素质", "推动社会文明进步"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_880459fb8959_1 (e : Review) :
    linked check_880459fb8959_1 e = true ↔ e.sameVersion = true ∧ check_880459fb8959_1.goals ≠ [] ∧
      (∀ g ∈ check_880459fb8959_1.goals, e.supported g = true) ∧
      (∀ s, check_880459fb8959_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_880459fb8959_1.background = some s → e.identified s = true) :=
  linked_iff check_880459fb8959_1 e
set_option maxRecDepth 4096 in
example : tests check_880459fb8959_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第一条（节选）　为了发展城市绿化事业，保护和改善生态环境，美化生活和工作环境，根据国务院《城市绿化条例》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ef31bf28e3d3_1 : Rule :=
  ⟨["发展城市绿化事业", "保护和改善生态环境", "美化生活和工作环境"], some "根据国务院《城市绿化条例》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_ef31bf28e3d3_1 (e : Review) :
    linked check_ef31bf28e3d3_1 e = true ↔ e.sameVersion = true ∧ check_ef31bf28e3d3_1.goals ≠ [] ∧
      (∀ g ∈ check_ef31bf28e3d3_1.goals, e.supported g = true) ∧
      (∀ s, check_ef31bf28e3d3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ef31bf28e3d3_1.background = some s → e.identified s = true) :=
  linked_iff check_ef31bf28e3d3_1 e
set_option maxRecDepth 4096 in
example : tests check_ef31bf28e3d3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第一条（节选）　为了推动龙港市“市管社区”基层治理，促进社区治理体系和治理能力现代化，根据《浙江省人民代表大会常务委员会关于促进和保障龙港市新型城镇化综合改革的决定》等有关法律、法规，结合龙港市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_54ff592ae76a_1 : Rule :=
  ⟨["推动龙港市“市管社区”基层治理", "促进社区治理体系和治理能力现代化"], some "根据《浙江省人民代表大会常务委员会关于促进和保障龙港市新型城镇化综合改革的决定》等有关法律、法规", some "结合龙港市实际"⟩
theorem rule_54ff592ae76a_1 (e : Review) :
    linked check_54ff592ae76a_1 e = true ↔ e.sameVersion = true ∧ check_54ff592ae76a_1.goals ≠ [] ∧
      (∀ g ∈ check_54ff592ae76a_1.goals, e.supported g = true) ∧
      (∀ s, check_54ff592ae76a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_54ff592ae76a_1.background = some s → e.identified s = true) :=
  linked_iff check_54ff592ae76a_1 e
set_option maxRecDepth 4096 in
example : tests check_54ff592ae76a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
