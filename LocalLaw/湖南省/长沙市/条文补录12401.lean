import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十七条（节选）　违反本条例规定，未取得规划行政管理部门的规划许可或者违反规划许可要求的，由规划行政管理部门按照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_8cd18d6a2722_37 : Rule :=
  ⟨"违反本条例规定，未取得规划行政管理部门的规划许可或者违反规划许可要求的，", "规划行政管理部门", .listed, "按照有关法律、法规的规定处理"⟩
theorem rule_8cd18d6a2722_37 (e : Evidence) :
    recorded check_8cd18d6a2722_37 e = true ↔ e.inScope check_8cd18d6a2722_37.context = true ∧
      e.sameMatter = true ∧ required check_8cd18d6a2722_37 e :=
  recorded_iff check_8cd18d6a2722_37 e
example : tests check_8cd18d6a2722_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第四十四条（节选）　违反本条例第二十一条规定，工程建设项目的附属绿化工程设计方案未经批准或者未按照批准的设计方案进行施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_d1bb891ad64f_44 : Rule :=
  ⟨"违反本条例第二十一条规定，工程建设项目的附属绿化工程设计方案未经批准或者未按照批准的设计方案进行施工的，", "城市绿化行政主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_d1bb891ad64f_44 (e : Evidence) :
    recorded check_d1bb891ad64f_44 e = true ↔ e.inScope check_d1bb891ad64f_44.context = true ∧
      e.sameMatter = true ∧ required check_d1bb891ad64f_44 e :=
  recorded_iff check_d1bb891ad64f_44 e
example : tests check_d1bb891ad64f_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
