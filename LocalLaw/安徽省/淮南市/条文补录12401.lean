import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十九条（节选）　违反本条例第十二条、第十三条规定，未按照要求配套建设中小学校、幼儿园的，分别由市、县（区）人民政府责令限期改正。
明列经办方与办理记录
-/
def check_1ac784f9fbd1_19 : Rule :=
  ⟨"违反本条例第十二条、第十三条规定，未按照要求配套建设中小学校、幼儿园的，分别", "市、县（区）人民政府", .listed, "责令限期改正"⟩
theorem rule_1ac784f9fbd1_19 (e : Evidence) :
    recorded check_1ac784f9fbd1_19 e = true ↔ e.inScope check_1ac784f9fbd1_19.context = true ∧
      e.sameMatter = true ∧ required check_1ac784f9fbd1_19 e :=
  recorded_iff check_1ac784f9fbd1_19 e
example : tests check_1ac784f9fbd1_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第三十八条（节选）　未取得建设工程规划许可证、未经批准进行临时建设及临时建设超过批准期限不拆除的违法建设，由城市管理行政执法部门直接依法查处。
明列经办方与办理记录
-/
def check_52f23aa4c87d_38 : Rule :=
  ⟨"未取得建设工程规划许可证、未经批准进行临时建设及临时建设超过批准期限不拆除的违法建设，", "城市管理行政执法部门", .listed, "直接依法查处"⟩
theorem rule_52f23aa4c87d_38 (e : Evidence) :
    recorded check_52f23aa4c87d_38 e = true ↔ e.inScope check_52f23aa4c87d_38.context = true ∧
      e.sameMatter = true ∧ required check_52f23aa4c87d_38 e :=
  recorded_iff check_52f23aa4c87d_38 e
example : tests check_52f23aa4c87d_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
