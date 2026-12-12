import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第七条（节选）　规定本市行政区域重大事项的地方性法规，应当由市人民代表大会通过，
明示承办与办理环节
-/
def check_de56739a2c3a_7 : Rule :=
  ⟨"规定本市行政区域重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_de56739a2c3a_7 (e : Evidence) :
    review check_de56739a2c3a_7 e = .matched ↔ confirmed check_de56739a2c3a_7 e :=
  matched_iff check_de56739a2c3a_7 e
example : tests check_de56739a2c3a_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十三条（节选）　市人民代表大会及其常务委员会制定的法规，需要进一步明确具体含义，或者法规制定后出现新的情况，需要明确适用法规依据的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_de56739a2c3a_33 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，需要进一步明确具体含义，或者法规制定后出现新的情况，需要明确适用法规依据的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_de56739a2c3a_33 (e : Evidence) :
    review check_de56739a2c3a_33 e = .matched ↔ confirmed check_de56739a2c3a_33 e :=
  matched_iff check_de56739a2c3a_33 e
example : tests check_de56739a2c3a_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二十二条（节选）　村庄规划草案经村民会议或者村民代表会议讨论同意，由乡镇人民政府报请县级人民政府审批。
明示承办与办理环节
-/
def check_d03d68c0bed9_22 : Rule :=
  ⟨"村庄规划草案经村民会议或者村民代表会议讨论同意，", false, .government, "乡镇人民政府", .submission, "报请县级人民政府审批"⟩
theorem rule_d03d68c0bed9_22 (e : Evidence) :
    review check_d03d68c0bed9_22 e = .matched ↔ confirmed check_d03d68c0bed9_22 e :=
  matched_iff check_d03d68c0bed9_22 e
example : tests check_d03d68c0bed9_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二十八条（节选）　本条例施行前已经实施的村庄规划以及美丽村庄建设规划，由乡镇人民政府组织评估，
明示承办与办理环节
-/
def check_d03d68c0bed9_28 : Rule :=
  ⟨"本条例施行前已经实施的村庄规划以及美丽村庄建设规划，", false, .government, "乡镇人民政府", .operation, "组织评估"⟩
theorem rule_d03d68c0bed9_28 (e : Evidence) :
    review check_d03d68c0bed9_28 e = .matched ↔ confirmed check_d03d68c0bed9_28 e :=
  matched_iff check_d03d68c0bed9_28 e
example : tests check_d03d68c0bed9_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第六十条（节选）　违反本条例第四十九条第一款规定，建设单位或者个人未取得乡村建设规划许可证或者违反乡村建设规划许可证的规定进行建设的，由乡镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_d03d68c0bed9_60 : Rule :=
  ⟨"违反本条例第四十九条第一款规定，建设单位或者个人未取得乡村建设规划许可证或者违反乡村建设规划许可证的规定进行建设的，", false, .government, "乡镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_d03d68c0bed9_60 (e : Evidence) :
    review check_d03d68c0bed9_60 e = .matched ↔ confirmed check_d03d68c0bed9_60 e :=
  matched_iff check_d03d68c0bed9_60 e
example : tests check_d03d68c0bed9_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
