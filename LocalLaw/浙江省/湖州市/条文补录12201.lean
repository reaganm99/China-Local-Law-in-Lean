import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第一条（节选）　为了加强太湖溇港世界灌溉工程遗产(以下简称太湖溇港遗产)保护、传承和利用，根据《中华人民共和国水法》《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《浙江省河道管理条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4757eb847b6e_1 : Rule :=
  ⟨["加强太湖溇港世界灌溉工程遗产(以下简称太湖溇港遗产)保护、传承和利用"], some "根据《中华人民共和国水法》《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《浙江省河道管理条例》等有关法律法规", some "结合本市实际"⟩
theorem rule_4757eb847b6e_1 (e : Review) :
    linked check_4757eb847b6e_1 e = true ↔ e.sameVersion = true ∧ check_4757eb847b6e_1.goals ≠ [] ∧
      (∀ g ∈ check_4757eb847b6e_1.goals, e.supported g = true) ∧
      (∀ s, check_4757eb847b6e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4757eb847b6e_1.background = some s → e.identified s = true) :=
  linked_iff check_4757eb847b6e_1 e
set_option maxRecDepth 4096 in
example : tests check_4757eb847b6e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第一条（节选）　为了深化绿色金融改革创新,推动减污降碳协同增效,促进经济社会发展全面绿色低碳转型,根据有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_27125dec9468_1 : Rule :=
  ⟨["深化绿色金融改革创新", "推动减污降碳协同增效", "促进经济社会发展全面绿色低碳转型"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_27125dec9468_1 (e : Review) :
    linked check_27125dec9468_1 e = true ↔ e.sameVersion = true ∧ check_27125dec9468_1.goals ≠ [] ∧
      (∀ g ∈ check_27125dec9468_1.goals, e.supported g = true) ∧
      (∀ s, check_27125dec9468_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27125dec9468_1.background = some s → e.identified s = true) :=
  linked_iff check_27125dec9468_1 e
set_option maxRecDepth 4096 in
example : tests check_27125dec9468_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
