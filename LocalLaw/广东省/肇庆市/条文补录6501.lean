import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十五条（节选）　法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见进行修改，提出修改地方性法规的决定草案、废止地方性法规的决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_b2c79f8cedf7_45 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见进行修改，提出修改地方性法规的决定草案、废止地方性法规的决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_b2c79f8cedf7_45 (e : Evidence) :
    review check_b2c79f8cedf7_45 e = .matched ↔ confirmed check_b2c79f8cedf7_45 e :=
  matched_iff check_b2c79f8cedf7_45 e
example : tests check_b2c79f8cedf7_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第四十条（节选）　肇庆高新区、肇庆新区、粤桂合作特别试验区（肇庆）等开发区、工业园区的扬尘污染防治，适用本条例，管委会及其工作机构具体职责分工由市人民政府确定。
明示承办与办理环节
-/
def check_7915c59f7f4d_40 : Rule :=
  ⟨"肇庆高新区、肇庆新区、粤桂合作特别试验区（肇庆）等开发区、工业园区的扬尘污染防治，适用本条例，管委会及其工作机构具体职责分工", false, .government, "市人民政府", .decision, "确定"⟩
theorem rule_7915c59f7f4d_40 (e : Evidence) :
    review check_7915c59f7f4d_40 e = .matched ↔ confirmed check_7915c59f7f4d_40 e :=
  matched_iff check_7915c59f7f4d_40 e
example : tests check_7915c59f7f4d_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
