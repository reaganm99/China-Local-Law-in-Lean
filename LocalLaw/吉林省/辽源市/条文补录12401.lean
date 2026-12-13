import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第三十三条（节选）　违反本条例第十二条规定，工程建设项目附属绿化工程设计方案，未经批准或未按照批准的设计方案施工的，由城市绿化行政主管部门责令停止施工、限期改正或采取其他补救措施。
明列经办方与办理记录
-/
def check_d5bbabc1c327_33 : Rule :=
  ⟨"违反本条例第十二条规定，工程建设项目附属绿化工程设计方案，未经批准或未按照批准的设计方案施工的，", "城市绿化行政主管部门", .listed, "责令停止施工、限期改正或采取其他补救措施"⟩
theorem rule_d5bbabc1c327_33 (e : Evidence) :
    recorded check_d5bbabc1c327_33 e = true ↔ e.inScope check_d5bbabc1c327_33.context = true ∧
      e.sameMatter = true ∧ required check_d5bbabc1c327_33 e :=
  recorded_iff check_d5bbabc1c327_33 e
example : tests check_d5bbabc1c327_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二十三条（节选）　蚕场轮伐更新由县（区）、乡（镇）蚕业技术服务机构进行现场勘察、设计后按设计方案进行。
明列经办方与办理记录
-/
def check_70e8aa592c56_23 : Rule :=
  ⟨"蚕场轮伐更新", "县（区）、乡（镇）蚕业技术服务机构", .listed, "进行现场勘察、设计后按设计方案进行"⟩
theorem rule_70e8aa592c56_23 (e : Evidence) :
    recorded check_70e8aa592c56_23 e = true ↔ e.inScope check_70e8aa592c56_23.context = true ∧
      e.sameMatter = true ∧ required check_70e8aa592c56_23 e :=
  recorded_iff check_70e8aa592c56_23 e
example : tests check_70e8aa592c56_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
