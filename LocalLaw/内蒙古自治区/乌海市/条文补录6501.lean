import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第五十三条（节选）　地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_41f2a22450c3_53 : Rule :=
  ⟨"地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_41f2a22450c3_53 (e : Evidence) :
    review check_41f2a22450c3_53 e = .matched ↔ confirmed check_41f2a22450c3_53 e :=
  matched_iff check_41f2a22450c3_53 e
example : tests check_41f2a22450c3_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十六条（节选）　对暂不开发利用或者现阶段不具备治理修复条件的污染地块，由所在区人民政府组织划定管控区域，
明示承办与办理环节
-/
def check_f521d3dd0251_26 : Rule :=
  ⟨"对暂不开发利用或者现阶段不具备治理修复条件的污染地块，", false, .government, "所在区人民政府", .operation, "组织划定管控区域"⟩
theorem rule_f521d3dd0251_26 (e : Evidence) :
    review check_f521d3dd0251_26 e = .matched ↔ confirmed check_f521d3dd0251_26 e :=
  matched_iff check_f521d3dd0251_26 e
example : tests check_f521d3dd0251_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
