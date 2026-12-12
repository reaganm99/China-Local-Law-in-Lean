import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十五条（节选）　法制委员会根据审议意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_39c4f781ddd1_45 : Rule :=
  ⟨"法制委员会根据审议意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_39c4f781ddd1_45 (e : Evidence) :
    review check_39c4f781ddd1_45 e = .matched ↔ confirmed check_39c4f781ddd1_45 e :=
  matched_iff check_39c4f781ddd1_45 e
example : tests check_39c4f781ddd1_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_39c4f781ddd1_63 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_39c4f781ddd1_63 (e : Evidence) :
    review check_39c4f781ddd1_63 e = .matched ↔ confirmed check_39c4f781ddd1_63 e :=
  matched_iff check_39c4f781ddd1_63 e
example : tests check_39c4f781ddd1_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第三十三条（节选）　违反本条例第二十一条规定，擅自关闭、闲置、拆除生活垃圾集中转运、处理设施、场所或者改变其用途的，由县级以上人民政府城市环境卫生等部门依法处理。
明示承办与办理环节
-/
def check_adb7afb56c52_33 : Rule :=
  ⟨"违反本条例第二十一条规定，擅自关闭、闲置、拆除生活垃圾集中转运、处理设施、场所或者改变其用途的，", false, .department, "县级以上人民政府城市环境卫生等部门", .response, "依法处理"⟩
theorem rule_adb7afb56c52_33 (e : Evidence) :
    review check_adb7afb56c52_33 e = .matched ↔ confirmed check_adb7afb56c52_33 e :=
  matched_iff check_adb7afb56c52_33 e
example : tests check_adb7afb56c52_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
