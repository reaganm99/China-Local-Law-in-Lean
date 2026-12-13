import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第六条（节选）　跨设区的市的江河的流域综合规划和区域综合规划，由自治区人民政府水行政主管部门及发展改革部门会同有关部门、设区的市人民政府编制，
会同机构与办理环节
-/
def check_1082d7ebd9a5_6 : Rule :=
  ⟨"跨设区的市的江河的流域综合规划和区域综合规划，由自治区人民政府水行政主管部门及发展改革部门", "有关部门、设区的市人民政府", "编制", false⟩
theorem rule_1082d7ebd9a5_6 (e : Evidence) :
    review check_1082d7ebd9a5_6 e = .matched ↔ confirmed check_1082d7ebd9a5_6 e :=
  matched_iff check_1082d7ebd9a5_6 e
example : tests check_1082d7ebd9a5_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第九条（节选）　沿海县级以上人民政府海洋行政主管部门应当会同有关部门建立健全海洋环境监测网络，
会同机构与办理环节
-/
def check_14f0bb271a82_9 : Rule :=
  ⟨"沿海县级以上人民政府海洋行政主管部门应当", "有关部门", "建立健全海洋环境监测网络", false⟩
theorem rule_14f0bb271a82_9 (e : Evidence) :
    review check_14f0bb271a82_9 e = .matched ↔ confirmed check_14f0bb271a82_9 e :=
  matched_iff check_14f0bb271a82_9 e
example : tests check_14f0bb271a82_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十四条（节选）　自治区人民政府发展改革部门应当会同有关部门建立健全信用主体权益保护制度，
会同机构与办理环节
-/
def check_c7b050c547da_54 : Rule :=
  ⟨"自治区人民政府发展改革部门应当", "有关部门", "建立健全信用主体权益保护制度", false⟩
theorem rule_c7b050c547da_54 (e : Evidence) :
    review check_c7b050c547da_54 e = .matched ↔ confirmed check_c7b050c547da_54 e :=
  matched_iff check_c7b050c547da_54 e
example : tests check_c7b050c547da_54 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第八条（节选）　国家已依法设立的收费项目，需地方确定具体收费标准的，由自治区价格主管部门会同财政主管部门提出收费标准，
会同机构与办理环节
-/
def check_78251c3ff5b0_8 : Rule :=
  ⟨"国家已依法设立的收费项目，需地方确定具体收费标准的，由自治区价格主管部门", "财政主管部门", "提出收费标准", false⟩
theorem rule_78251c3ff5b0_8 (e : Evidence) :
    review check_78251c3ff5b0_8 e = .matched ↔ confirmed check_78251c3ff5b0_8 e :=
  matched_iff check_78251c3ff5b0_8 e
example : tests check_78251c3ff5b0_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
