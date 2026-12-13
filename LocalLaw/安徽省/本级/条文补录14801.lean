import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第九条（节选）　治涝、灌溉、供水、水力发电、节约用水、水资源保护等专业规划，由县级以上人民政府水行政主管部门依法组织编制，征求同级其他有关部门意见后报本级人民政府批准。
明列经办方与办理记录
-/
def check_d947b7882b46_9 : Rule :=
  ⟨"治涝、灌溉、供水、水力发电、节约用水、水资源保护等专业规划，", "县级以上人民政府水行政主管部门", .listed, "依法组织编制，征求同级其他有关部门意见后报本级人民政府批准"⟩
theorem rule_d947b7882b46_9 (e : Evidence) :
    recorded check_d947b7882b46_9 e = true ↔ e.inScope check_d947b7882b46_9.context = true ∧
      e.sameMatter = true ∧ required check_d947b7882b46_9 e :=
  recorded_iff check_d947b7882b46_9 e
example : tests check_d947b7882b46_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十五条（节选）　违反本条例第十二条第二款规定，采取谎报、伪造等欺骗手段变更民族成分的，其获得的升学等方面的资格、待遇，由有关部门予以取消，并依法予以处理。
明列经办方与办理记录
-/
def check_0c2e78fc951c_35 : Rule :=
  ⟨"违反本条例第十二条第二款规定，采取谎报、伪造等欺骗手段变更民族成分的，其获得的升学等方面的资格、待遇，", "有关部门", .listed, "予以取消，并依法予以处理"⟩
theorem rule_0c2e78fc951c_35 (e : Evidence) :
    recorded check_0c2e78fc951c_35 e = true ↔ e.inScope check_0c2e78fc951c_35.context = true ∧
      e.sameMatter = true ∧ required check_0c2e78fc951c_35 e :=
  recorded_iff check_0c2e78fc951c_35 e
example : tests check_0c2e78fc951c_35 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
