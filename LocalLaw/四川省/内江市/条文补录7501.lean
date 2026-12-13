import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十条（节选）　甜城湖保护规划由市人民政府自然资源规划主管部门会同城市管理、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游等主管部门编制。
会同机构与办理环节
-/
def check_5df02355e17d_10 : Rule :=
  ⟨"甜城湖保护规划由市人民政府自然资源规划主管部门", "城市管理、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游等主管部门", "编制", false⟩
theorem rule_5df02355e17d_10 (e : Evidence) :
    review check_5df02355e17d_10 e = .matched ↔ confirmed check_5df02355e17d_10 e :=
  matched_iff check_5df02355e17d_10 e
example : tests check_5df02355e17d_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
