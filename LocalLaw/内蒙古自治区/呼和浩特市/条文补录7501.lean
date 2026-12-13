import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第三十八条（节选）　市人民政府生态环境主管部门会同包头市、鄂尔多斯市、乌兰察布市人民政府生态环境主管部门建立大气污染监督管理工作沟通协调机制，
会同机构与办理环节
-/
def check_27e40f54ab2c_38 : Rule :=
  ⟨"市人民政府生态环境主管部门", "包头市、鄂尔多斯市、乌兰察布市人民政府生态环境主管部门", "建立大气污染监督管理工作沟通协调机制", false⟩
theorem rule_27e40f54ab2c_38 (e : Evidence) :
    review check_27e40f54ab2c_38 e = .matched ↔ confirmed check_27e40f54ab2c_38 e :=
  matched_iff check_27e40f54ab2c_38 e
example : tests check_27e40f54ab2c_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十一条（节选）　对使用城市公共供水的用水单位，用水计划由城市节水主管部门会同城市供水主管部门制定。
会同机构与办理环节
-/
def check_f1a076bad943_11 : Rule :=
  ⟨"对使用城市公共供水的用水单位，用水计划由城市节水主管部门", "城市供水主管部门", "制定", false⟩
theorem rule_f1a076bad943_11 (e : Evidence) :
    review check_f1a076bad943_11 e = .matched ↔ confirmed check_f1a076bad943_11 e :=
  matched_iff check_f1a076bad943_11 e
example : tests check_f1a076bad943_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
