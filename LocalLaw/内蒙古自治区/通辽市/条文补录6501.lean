import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第五十三条（节选）　地方性法规的规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_a8ecf7dec67f_53 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_a8ecf7dec67f_53 (e : Evidence) :
    review check_a8ecf7dec67f_53 e = .matched ↔ confirmed check_a8ecf7dec67f_53 e :=
  matched_iff check_a8ecf7dec67f_53 e
example : tests check_a8ecf7dec67f_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第十条（节选）　二次供水设施、供水管网以及户表工程建成后，由所在地城市供水单位负责运行、维护和管理。
明示承办与办理环节
-/
def check_4b196dc35cd1_10 : Rule :=
  ⟨"二次供水设施、供水管网以及户表工程建成后，", false, .unit, "所在地城市供水单位", .operation, "负责运行、维护和管理"⟩
theorem rule_4b196dc35cd1_10 (e : Evidence) :
    review check_4b196dc35cd1_10 e = .matched ↔ confirmed check_4b196dc35cd1_10 e :=
  matched_iff check_4b196dc35cd1_10 e
example : tests check_4b196dc35cd1_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第十七条（节选）　本条例所称情节较轻、情节严重、情节特别严重的具体情形，由市人民政府规定。
明示承办与办理环节
-/
def check_8b0ce4593f62_17 : Rule :=
  ⟨"本条例所称情节较轻、情节严重、情节特别严重的具体情形，", false, .government, "市人民政府", .decision, "规定"⟩
theorem rule_8b0ce4593f62_17 (e : Evidence) :
    review check_8b0ce4593f62_17 e = .matched ↔ confirmed check_8b0ce4593f62_17 e :=
  matched_iff check_8b0ce4593f62_17 e
example : tests check_8b0ce4593f62_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
