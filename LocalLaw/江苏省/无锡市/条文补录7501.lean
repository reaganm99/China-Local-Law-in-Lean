import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第二十条（节选）　体育行政部门会同有关部门制定和落实体育消费促进政策，
会同机构与办理环节
-/
def check_5ca36d02107e_20 : Rule :=
  ⟨"体育行政部门", "有关部门", "制定和落实体育消费促进政策", false⟩
theorem rule_5ca36d02107e_20 (e : Evidence) :
    review check_5ca36d02107e_20 e = .matched ↔ confirmed check_5ca36d02107e_20 e :=
  matched_iff check_5ca36d02107e_20 e
example : tests check_5ca36d02107e_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十六条（节选）　排水行政主管部门会同生态环境行政主管部门依法确定并向社会公布实行排污许可重点管理的排水户的名录。
会同机构与办理环节
-/
def check_949201351e5f_26 : Rule :=
  ⟨"排水行政主管部门", "生态环境行政主管部门", "依法确定并向社会公布实行排污许可重点管理的排水户的名录", false⟩
theorem rule_949201351e5f_26 (e : Evidence) :
    review check_949201351e5f_26 e = .matched ↔ confirmed check_949201351e5f_26 e :=
  matched_iff check_949201351e5f_26 e
example : tests check_949201351e5f_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二十一条（节选）　对职务犯罪易发、多发的行业、部门和单位，检察机关可以会同有关部门研究对策，
可选会同办理环节
-/
def check_5aa3f0165e47_21 : Rule :=
  ⟨"对职务犯罪易发、多发的行业、部门和单位，检察机关可以", "有关部门", "研究对策", true⟩
theorem rule_5aa3f0165e47_21 (e : Evidence) :
    review check_5aa3f0165e47_21 e = .matched ↔ confirmed check_5aa3f0165e47_21 e :=
  matched_iff check_5aa3f0165e47_21 e
example : tests check_5aa3f0165e47_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
