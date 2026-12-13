import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十二条（节选）　因建设需要征用、拆迁邮政局（所）或者其他邮政设施的，拆迁单位应当与邮政企业协商并签订补偿安置协议，在保证邮政通信正常进行、方便社会用邮和不降低邮政服务标准的情况下，将邮政局（所）或者其他邮政设施迁至适宜地方或者重建，所需迁建费用由征用、拆迁单位承担。
明列经办方与办理记录
-/
def check_e6384622f691_12 : Rule :=
  ⟨"因建设需要征用、拆迁邮政局（所）或者其他邮政设施的，拆迁单位应当与邮政企业协商并签订补偿安置协议，在保证邮政通信正常进行、方便社会用邮和不降低邮政服务标准的情况下，将邮政局（所）或者其他邮政设施迁至适宜地方或者重建，所需迁建费用", "征用、拆迁单位", .listed, "承担"⟩
theorem rule_e6384622f691_12 (e : Evidence) :
    recorded check_e6384622f691_12 e = true ↔ e.inScope check_e6384622f691_12.context = true ∧
      e.sameMatter = true ∧ required check_e6384622f691_12 e :=
  recorded_iff check_e6384622f691_12 e
example : tests check_e6384622f691_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
