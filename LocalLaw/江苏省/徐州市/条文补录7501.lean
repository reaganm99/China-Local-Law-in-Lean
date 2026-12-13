import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第六条（节选）　合同示范文本由市住房和城乡建设部门会同市市场监管部门制定。
会同机构与办理环节
-/
def check_b363c780c26b_6 : Rule :=
  ⟨"合同示范文本由市住房和城乡建设部门", "市市场监管部门", "制定", false⟩
theorem rule_b363c780c26b_6 (e : Evidence) :
    review check_b363c780c26b_6 e = .matched ↔ confirmed check_b363c780c26b_6 e :=
  matched_iff check_b363c780c26b_6 e
example : tests check_b363c780c26b_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
