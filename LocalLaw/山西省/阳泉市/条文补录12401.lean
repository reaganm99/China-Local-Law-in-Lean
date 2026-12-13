import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第七十五条（节选）　法规实施后，根据上位法变更情况、本市经济社会发展和改革的需要，由有关专门委员会和常务委员会有关工作机构进行相关地方性法规的清理工作，具体程序按照本条例第四章第二节有关规定执行。
明列经办方与办理记录
-/
def check_88a1a68cbcbc_75 : Rule :=
  ⟨"法规实施后，根据上位法变更情况、本市经济社会发展和改革的需要，", "有关专门委员会和常务委员会有关工作机构", .listed, "进行相关地方性法规的清理工作，具体程序按照本条例第四章第二节有关规定执行"⟩
theorem rule_88a1a68cbcbc_75 (e : Evidence) :
    recorded check_88a1a68cbcbc_75 e = true ↔ e.inScope check_88a1a68cbcbc_75.context = true ∧
      e.sameMatter = true ∧ required check_88a1a68cbcbc_75 e :=
  recorded_iff check_88a1a68cbcbc_75 e
example : tests check_88a1a68cbcbc_75 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十四条（节选）　工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_6b9dbf899700_44 : Rule :=
  ⟨"工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，", "城市绿化行政主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_6b9dbf899700_44 (e : Evidence) :
    recorded check_6b9dbf899700_44 e = true ↔ e.inScope check_6b9dbf899700_44.context = true ∧
      e.sameMatter = true ∧ required check_6b9dbf899700_44 e :=
  recorded_iff check_6b9dbf899700_44 e
example : tests check_6b9dbf899700_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
