import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_18a350655311_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_18a350655311_19 (e : Evidence) :
    review check_18a350655311_19 e = .matched ↔ confirmed check_18a350655311_19 e :=
  matched_iff check_18a350655311_19 e
example : tests check_18a350655311_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第十五条（节选）　对于不可移动的工业遗产，根据其历史、科技、文化、经济、社会教育等价值，由市人民政府确定为铜陵市工业遗产。
明示承办与办理环节
-/
def check_6215f8bd69db_15 : Rule :=
  ⟨"对于不可移动的工业遗产，根据其历史、科技、文化、经济、社会教育等价值，", false, .government, "市人民政府", .decision, "确定为铜陵市工业遗产"⟩
theorem rule_6215f8bd69db_15 (e : Evidence) :
    review check_6215f8bd69db_15 e = .matched ↔ confirmed check_6215f8bd69db_15 e :=
  matched_iff check_6215f8bd69db_15 e
example : tests check_6215f8bd69db_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
