import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第四十一条（节选）　国家公园管理机构会同林业等部门加强野生动物致害的预防控制，
会同机构与办理环节
-/
def check_498efbd5e64d_41 : Rule :=
  ⟨"国家公园管理机构", "林业等部门", "加强野生动物致害的预防控制", false⟩
theorem rule_498efbd5e64d_41 (e : Evidence) :
    review check_498efbd5e64d_41 e = .matched ↔ confirmed check_498efbd5e64d_41 e :=
  matched_iff check_498efbd5e64d_41 e
example : tests check_498efbd5e64d_41 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十二条（节选）　产品质量检验机构的检验收费标准，由省价格主管部门会同有关主管部门另行制定。
会同机构与办理环节
-/
def check_817c99c75cae_22 : Rule :=
  ⟨"产品质量检验机构的检验收费标准，由省价格主管部门", "有关主管部门", "另行制定", false⟩
theorem rule_817c99c75cae_22 (e : Evidence) :
    review check_817c99c75cae_22 e = .matched ↔ confirmed check_817c99c75cae_22 e :=
  matched_iff check_817c99c75cae_22 e
example : tests check_817c99c75cae_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第七条（节选）　农产品产地安全监测点的设置标准由省人民政府农业农村主管部门会同生态环境、自然资源和规划主管部门制定。
会同机构与办理环节
-/
def check_bd1d39290ad4_7 : Rule :=
  ⟨"农产品产地安全监测点的设置标准由省人民政府农业农村主管部门", "生态环境、自然资源和规划主管部门", "制定", false⟩
theorem rule_bd1d39290ad4_7 (e : Evidence) :
    review check_bd1d39290ad4_7 e = .matched ↔ confirmed check_bd1d39290ad4_7 e :=
  matched_iff check_bd1d39290ad4_7 e
example : tests check_bd1d39290ad4_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十八条（节选）　省人民政府教育行政部门会同人事行政部门统一组织全省新任教师公开招聘考试，
会同机构与办理环节
-/
def check_ad1ec645f7f7_28 : Rule :=
  ⟨"省人民政府教育行政部门", "人事行政部门", "统一组织全省新任教师公开招聘考试", false⟩
theorem rule_ad1ec645f7f7_28 (e : Evidence) :
    review check_ad1ec645f7f7_28 e = .matched ↔ confirmed check_ad1ec645f7f7_28 e :=
  matched_iff check_ad1ec645f7f7_28 e
example : tests check_ad1ec645f7f7_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第六条（节选）　县级以上人民政府旅游和文化主管部门应当会同有关部门组织制定保护规划，
会同机构与办理环节
-/
def check_bd265aa28a01_6 : Rule :=
  ⟨"县级以上人民政府旅游和文化主管部门应当", "有关部门", "组织制定保护规划", false⟩
theorem rule_bd265aa28a01_6 (e : Evidence) :
    review check_bd265aa28a01_6 e = .matched ↔ confirmed check_bd265aa28a01_6 e :=
  matched_iff check_bd265aa28a01_6 e
example : tests check_bd265aa28a01_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
