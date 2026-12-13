import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第六十一条（节选）　本条例中低碳发展鼓励和奖励政策由市生态环境主管部门会同市财政部门另行制定，
会同机构与办理环节
-/
def check_ee196aaff2f9_61 : Rule :=
  ⟨"本条例中低碳发展鼓励和奖励政策由市生态环境主管部门", "市财政部门", "另行制定", false⟩
theorem rule_ee196aaff2f9_61 (e : Evidence) :
    review check_ee196aaff2f9_61 e = .matched ↔ confirmed check_ee196aaff2f9_61 e :=
  matched_iff check_ee196aaff2f9_61 e
example : tests check_ee196aaff2f9_61 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十三条（节选）　历史建筑保护修缮图则由市、县城乡规划主管部门会同同级房产主管部门制定。
会同机构与办理环节
-/
def check_1b54e1fab548_33 : Rule :=
  ⟨"历史建筑保护修缮图则由市、县城乡规划主管部门", "同级房产主管部门", "制定", false⟩
theorem rule_1b54e1fab548_33 (e : Evidence) :
    review check_1b54e1fab548_33 e = .matched ↔ confirmed check_1b54e1fab548_33 e :=
  matched_iff check_1b54e1fab548_33 e
example : tests check_1b54e1fab548_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十四条（节选）　违反本规定，损毁中小学校围墙的，由教育主管部门会同有关部门责令其停止侵害，
会同机构与办理环节
-/
def check_df496f307854_14 : Rule :=
  ⟨"违反本规定，损毁中小学校围墙的，由教育主管部门", "有关部门", "责令其停止侵害", false⟩
theorem rule_df496f307854_14 (e : Evidence) :
    review check_df496f307854_14 e = .matched ↔ confirmed check_df496f307854_14 e :=
  matched_iff check_df496f307854_14 e
example : tests check_df496f307854_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
