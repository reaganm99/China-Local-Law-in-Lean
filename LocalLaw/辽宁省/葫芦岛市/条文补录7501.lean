import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十五条（节选）　文明行为记录和表彰奖励、帮扶礼遇的具体办法由市精神文明建设工作机构会同有关部门制定。
会同机构与办理环节
-/
def check_23b6aaa64ac6_35 : Rule :=
  ⟨"文明行为记录和表彰奖励、帮扶礼遇的具体办法由市精神文明建设工作机构", "有关部门", "制定", false⟩
theorem rule_23b6aaa64ac6_35 (e : Evidence) :
    review check_23b6aaa64ac6_35 e = .matched ↔ confirmed check_23b6aaa64ac6_35 e :=
  matched_iff check_23b6aaa64ac6_35 e
example : tests check_23b6aaa64ac6_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
