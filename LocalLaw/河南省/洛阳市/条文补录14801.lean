import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第七条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，由市人民代表大会会议审议。
明列经办方与办理记录
-/
def check_16dfab14d359_7 : Rule :=
  ⟨"市人民代表大会主席团可以向市人民代表大会提出地方性法规案，", "市人民代表大会会议", .listed, "审议"⟩
theorem rule_16dfab14d359_7 (e : Evidence) :
    recorded check_16dfab14d359_7 e = true ↔ e.inScope check_16dfab14d359_7.context = true ∧
      e.sameMatter = true ∧ required check_16dfab14d359_7 e :=
  recorded_iff check_16dfab14d359_7 e
example : tests check_16dfab14d359_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
