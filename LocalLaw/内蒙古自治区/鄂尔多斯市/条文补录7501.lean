import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第五十三条（节选）　市人民政府生态环境主管部门会同呼和浩特市、包头市、乌兰察布市人民政府生态环境主管部门建立大气污染监督管理工作沟通协调机制，
会同机构与办理环节
-/
def check_b092dfed780c_53 : Rule :=
  ⟨"市人民政府生态环境主管部门", "呼和浩特市、包头市、乌兰察布市人民政府生态环境主管部门", "建立大气污染监督管理工作沟通协调机制", false⟩
theorem rule_b092dfed780c_53 (e : Evidence) :
    review check_b092dfed780c_53 e = .matched ↔ confirmed check_b092dfed780c_53 e :=
  matched_iff check_b092dfed780c_53 e
example : tests check_b092dfed780c_53 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第八条（节选）　市水资源综合规划，由市人民政府水行政主管部门会同同级有关部门和旗区人民政府编制，
会同机构与办理环节
-/
def check_50b22565abb8_8 : Rule :=
  ⟨"市水资源综合规划，由市人民政府水行政主管部门", "同级有关部门和旗区人民政府", "编制", false⟩
theorem rule_50b22565abb8_8 (e : Evidence) :
    review check_50b22565abb8_8 e = .matched ↔ confirmed check_50b22565abb8_8 e :=
  matched_iff check_50b22565abb8_8 e
example : tests check_50b22565abb8_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十六条（节选）　海绵城市建设豁免清单的项目类别由市人民政府住房和城乡建设部门会同有关部门拟定，
会同机构与办理环节
-/
def check_3c3d3079b2da_16 : Rule :=
  ⟨"海绵城市建设豁免清单的项目类别由市人民政府住房和城乡建设部门", "有关部门", "拟定", false⟩
theorem rule_3c3d3079b2da_16 (e : Evidence) :
    review check_3c3d3079b2da_16 e = .matched ↔ confirmed check_3c3d3079b2da_16 e :=
  matched_iff check_3c3d3079b2da_16 e
example : tests check_3c3d3079b2da_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
