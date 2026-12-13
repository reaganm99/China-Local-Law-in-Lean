import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第十九条（节选）　代表因故不能出席市人民代表大会会议的，应当在会议召开十日前，向市人民代表大会常务委员会书面提出请假报告，由主任会议批准。
明列经办方与办理记录
-/
def check_fc288d91b5cd_19 : Rule :=
  ⟨"代表因故不能出席市人民代表大会会议的，应当在会议召开十日前，向市人民代表大会常务委员会书面提出请假报告，", "主任会议", .listed, "批准"⟩
theorem rule_fc288d91b5cd_19 (e : Evidence) :
    recorded check_fc288d91b5cd_19 e = true ↔ e.inScope check_fc288d91b5cd_19.context = true ∧
      e.sameMatter = true ∧ required check_fc288d91b5cd_19 e :=
  recorded_iff check_fc288d91b5cd_19 e
example : tests check_fc288d91b5cd_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十一条（节选）　列入年度立法计划的项目，因立法条件发生变更，不能按照年度安排制定或者修改的，市人民政府或者市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构应当向市人民代表大会常务委员会主任会议书面说明，由市人民代表大会常务委员会主任会议决定调整。
明列经办方与办理记录
-/
def check_44fe35306cd6_11 : Rule :=
  ⟨"列入年度立法计划的项目，因立法条件发生变更，不能按照年度安排制定或者修改的，市人民政府或者市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构应当向市人民代表大会常务委员会主任会议书面说明，", "市人民代表大会常务委员会主任会议", .listed, "决定调整"⟩
theorem rule_44fe35306cd6_11 (e : Evidence) :
    recorded check_44fe35306cd6_11 e = true ↔ e.inScope check_44fe35306cd6_11.context = true ∧
      e.sameMatter = true ∧ required check_44fe35306cd6_11 e :=
  recorded_iff check_44fe35306cd6_11 e
example : tests check_44fe35306cd6_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十一条（节选）　农牧民住宅建设确需占用农用地的，应当依照《中华人民共和国土地管理法》有关规定办理农用地转用审批手续后，由县（区）人民政府自然资源行政主管部门核发乡村建设规划许可证。
明列经办方与办理记录
-/
def check_b75d8a82e50c_21 : Rule :=
  ⟨"农牧民住宅建设确需占用农用地的，应当依照《中华人民共和国土地管理法》有关规定办理农用地转用审批手续后，", "县（区）人民政府自然资源行政主管部门", .listed, "核发乡村建设规划许可证"⟩
theorem rule_b75d8a82e50c_21 (e : Evidence) :
    recorded check_b75d8a82e50c_21 e = true ↔ e.inScope check_b75d8a82e50c_21.context = true ∧
      e.sameMatter = true ∧ required check_b75d8a82e50c_21 e :=
  recorded_iff check_b75d8a82e50c_21 e
example : tests check_b75d8a82e50c_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
