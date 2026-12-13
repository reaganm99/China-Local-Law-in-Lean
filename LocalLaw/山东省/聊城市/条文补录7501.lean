import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十条（节选）　建立历史文化名城名镇名村保护名录制度，将保护对象分类纳入保护名录，由市、县（市、区）住房城乡建设主管部门会同同级文物主管部门负责编制和调整，
会同机构与办理环节
-/
def check_3fcc33cad437_20 : Rule :=
  ⟨"建立历史文化名城名镇名村保护名录制度，将保护对象分类纳入保护名录，由市、县（市、区）住房城乡建设主管部门", "同级文物主管部门", "负责编制和调整", false⟩
theorem rule_3fcc33cad437_20 (e : Evidence) :
    review check_3fcc33cad437_20 e = .matched ↔ confirmed check_3fcc33cad437_20 e :=
  matched_iff check_3fcc33cad437_20 e
example : tests check_3fcc33cad437_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
