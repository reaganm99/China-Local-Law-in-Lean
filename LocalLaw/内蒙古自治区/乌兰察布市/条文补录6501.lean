import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_0250b44c6cf1_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请自治区人民代表大会常务委员会批准"⟩
theorem rule_0250b44c6cf1_47 (e : Evidence) :
    review check_0250b44c6cf1_47 e = .matched ↔ confirmed check_0250b44c6cf1_47 e :=
  matched_iff check_0250b44c6cf1_47 e
example : tests check_0250b44c6cf1_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五十二条（节选）　地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_0250b44c6cf1_52 : Rule :=
  ⟨"地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_0250b44c6cf1_52 (e : Evidence) :
    review check_0250b44c6cf1_52 e = .matched ↔ confirmed check_0250b44c6cf1_52 e :=
  matched_iff check_0250b44c6cf1_52 e
example : tests check_0250b44c6cf1_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第二十条（节选）　违反本条例第八条第三款规定，违法建设不符合草原保护总体规划项目的，由市人民政府草原行政主管部门责令限期拆除并恢复草原植被，
明示承办与办理环节
-/
def check_7453f5508b8e_20 : Rule :=
  ⟨"违反本条例第八条第三款规定，违法建设不符合草原保护总体规划项目的，", false, .department, "市人民政府草原行政主管部门", .order, "责令限期拆除并恢复草原植被"⟩
theorem rule_7453f5508b8e_20 (e : Evidence) :
    review check_7453f5508b8e_20 e = .matched ↔ confirmed check_7453f5508b8e_20 e :=
  matched_iff check_7453f5508b8e_20 e
example : tests check_7453f5508b8e_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
