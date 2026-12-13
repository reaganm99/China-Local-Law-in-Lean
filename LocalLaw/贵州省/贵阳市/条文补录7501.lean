import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十一条（节选）　有关法规具体问题的询问，由法制工作机构会同有关专门委员会研究，
会同机构与办理环节
-/
def check_01f462d4213f_51 : Rule :=
  ⟨"有关法规具体问题的询问，由法制工作机构", "有关专门委员会", "研究", false⟩
theorem rule_01f462d4213f_51 (e : Evidence) :
    review check_01f462d4213f_51 e = .matched ↔ confirmed check_01f462d4213f_51 e :=
  matched_iff check_01f462d4213f_51 e
example : tests check_01f462d4213f_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第二十一条（节选）　市人民政府数据主管部门会同市场监管等有关部门推进算力技术标准建设，
会同机构与办理环节
-/
def check_3df7a14eb5b1_21 : Rule :=
  ⟨"市人民政府数据主管部门", "市场监管等有关部门", "推进算力技术标准建设", false⟩
theorem rule_3df7a14eb5b1_21 (e : Evidence) :
    review check_3df7a14eb5b1_21 e = .matched ↔ confirmed check_3df7a14eb5b1_21 e :=
  matched_iff check_3df7a14eb5b1_21 e
example : tests check_3df7a14eb5b1_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
