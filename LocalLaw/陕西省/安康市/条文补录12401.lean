import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十八条（节选）　前期物业服务期间的公共收益由前期物业服务人代为收取，存入专项资金账户并建立台账，业主委员会或者物业管理委员会成立后移交。
明列经办方与办理记录
-/
def check_653562bb8a03_18 : Rule :=
  ⟨"前期物业服务期间的公共收益", "前期物业服务人", .listed, "代为收取，存入专项资金账户并建立台账，业主委员会或者物业管理委员会成立后移交"⟩
theorem rule_653562bb8a03_18 (e : Evidence) :
    recorded check_653562bb8a03_18 e = true ↔ e.inScope check_653562bb8a03_18.context = true ∧
      e.sameMatter = true ∧ required check_653562bb8a03_18 e :=
  recorded_iff check_653562bb8a03_18 e
example : tests check_653562bb8a03_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
