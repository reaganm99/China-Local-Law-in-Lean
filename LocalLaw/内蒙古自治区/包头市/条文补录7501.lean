import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十五条（节选）　配套商业网点的位置和规模由商业网点行政主管部门会同规划行政主管部门确定。
会同机构与办理环节
-/
def check_16cacf10d39e_15 : Rule :=
  ⟨"配套商业网点的位置和规模由商业网点行政主管部门", "规划行政主管部门", "确定", false⟩
theorem rule_16cacf10d39e_15 (e : Evidence) :
    review check_16cacf10d39e_15 e = .matched ↔ confirmed check_16cacf10d39e_15 e :=
  matched_iff check_16cacf10d39e_15 e
example : tests check_16cacf10d39e_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第四十条（节选）　市人民政府生态环境主管部门会同呼和浩特市、鄂尔多斯市、乌兰察布市人民政府生态环境主管部门建立大气污染监督管理工作沟通协调机制，
会同机构与办理环节
-/
def check_c5a1cc5473a8_40 : Rule :=
  ⟨"市人民政府生态环境主管部门", "呼和浩特市、鄂尔多斯市、乌兰察布市人民政府生态环境主管部门", "建立大气污染监督管理工作沟通协调机制", false⟩
theorem rule_c5a1cc5473a8_40 (e : Evidence) :
    review check_c5a1cc5473a8_40 e = .matched ↔ confirmed check_c5a1cc5473a8_40 e :=
  matched_iff check_c5a1cc5473a8_40 e
example : tests check_c5a1cc5473a8_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十四条（节选）　市河道主管部门会同有关行政管理部门对主要河道定期进行普查评估，
会同机构与办理环节
-/
def check_882f73f9d970_14 : Rule :=
  ⟨"市河道主管部门", "有关行政管理部门", "对主要河道定期进行普查评估", false⟩
theorem rule_882f73f9d970_14 (e : Evidence) :
    review check_882f73f9d970_14 e = .matched ↔ confirmed check_882f73f9d970_14 e :=
  matched_iff check_882f73f9d970_14 e
example : tests check_882f73f9d970_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
