import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第七十一条（节选）　建设单位或个人未经批准进行临时建设，或未按照批准内容进行临时建设，以及临时建筑物、构筑物超过批准期限不拆除的，由城乡规划执法部门责令限期拆除。
明列经办方与办理记录
-/
def check_c9f8eb2faa87_71 : Rule :=
  ⟨"建设单位或个人未经批准进行临时建设，或未按照批准内容进行临时建设，以及临时建筑物、构筑物超过批准期限不拆除的，", "城乡规划执法部门", .listed, "责令限期拆除"⟩
theorem rule_c9f8eb2faa87_71 (e : Evidence) :
    recorded check_c9f8eb2faa87_71 e = true ↔ e.inScope check_c9f8eb2faa87_71.context = true ∧
      e.sameMatter = true ∧ required check_c9f8eb2faa87_71 e :=
  recorded_iff check_c9f8eb2faa87_71 e
example : tests check_c9f8eb2faa87_71 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当将城市公共厕所、垃圾转运站、垃圾处理场等环境卫生设施的建设，列入城市建设规划，由城市管理部门和有关单位按照有关规定标准，逐步建造和设置。
明列经办方与办理记录
-/
def check_8483990dde02_48 : Rule :=
  ⟨"市、县（市、区）人民政府应当将城市公共厕所、垃圾转运站、垃圾处理场等环境卫生设施的建设，列入城市建设规划，", "城市管理部门和有关单位", .listed, "按照有关规定标准，逐步建造和设置"⟩
theorem rule_8483990dde02_48 (e : Evidence) :
    recorded check_8483990dde02_48 e = true ↔ e.inScope check_8483990dde02_48.context = true ∧
      e.sameMatter = true ∧ required check_8483990dde02_48 e :=
  recorded_iff check_8483990dde02_48 e
example : tests check_8483990dde02_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十八条（节选）　违反第十三条第二款、第十八条规定之一的，由有关部门责令恢复地貌。
明列经办方与办理记录
-/
def check_dca72305f2b7_28 : Rule :=
  ⟨"违反第十三条第二款、第十八条规定之一的，", "有关部门", .listed, "责令恢复地貌"⟩
theorem rule_dca72305f2b7_28 (e : Evidence) :
    recorded check_dca72305f2b7_28 e = true ↔ e.inScope check_dca72305f2b7_28.context = true ∧
      e.sameMatter = true ∧ required check_dca72305f2b7_28 e :=
  recorded_iff check_dca72305f2b7_28 e
example : tests check_dca72305f2b7_28 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
