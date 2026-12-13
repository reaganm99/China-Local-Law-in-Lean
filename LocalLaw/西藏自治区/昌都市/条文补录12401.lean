import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第二十六条（节选）　工程建设项目的附属绿化工程设计方案或者城市的公共绿地、居住区绿地、风景林地和道路绿化带等绿化工程的设计方案，未经批准或者未按照批准的设计方案施工的，由城市绿化主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_31bf17b1427c_26 : Rule :=
  ⟨"工程建设项目的附属绿化工程设计方案或者城市的公共绿地、居住区绿地、风景林地和道路绿化带等绿化工程的设计方案，未经批准或者未按照批准的设计方案施工的，", "城市绿化主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_31bf17b1427c_26 (e : Evidence) :
    recorded check_31bf17b1427c_26 e = true ↔ e.inScope check_31bf17b1427c_26.context = true ∧
      e.sameMatter = true ∧ required check_31bf17b1427c_26 e :=
  recorded_iff check_31bf17b1427c_26 e
example : tests check_31bf17b1427c_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
