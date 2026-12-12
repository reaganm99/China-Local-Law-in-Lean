import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第六条（节选）　各级河长名单应当向社会公布，
公示公开要求
-/
def check_61ffad8d2e7d_6 : Rule := ⟨"各级河长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_61ffad8d2e7d_6 (e : Evidence) :
    review check_61ffad8d2e7d_6 e = .missing ↔ gap check_61ffad8d2e7d_6 e :=
  gap_iff check_61ffad8d2e7d_6 e
example : tests check_61ffad8d2e7d_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十七条（节选）　市、县（市、区）人民政府市容环境卫生行政主管部门应当将部门职责范围、管理规范、执法依据、执法程序、处罚标准等信息向社会公布，
公示公开要求
-/
def check_5e148edcf900_27 : Rule := ⟨"市、县（市、区）人民政府市容环境卫生行政主管部门", none, "将部门职责范围、管理规范、执法依据、执法程序、处罚标准等信息", some "向社会", .publish, "公布", ""⟩
theorem rule_5e148edcf900_27 (e : Evidence) :
    review check_5e148edcf900_27 e = .missing ↔ gap check_5e148edcf900_27 e :=
  gap_iff check_5e148edcf900_27 e
example : tests check_5e148edcf900_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第九条（节选）　市、县（市、区）文物行政主管部门应当公布举报信箱、投诉电话，
公示公开要求
-/
def check_751e73347d25_9 : Rule := ⟨"市、县（市、区）文物行政主管部门", none, "", none, .publish, "公布", "举报信箱、投诉电话"⟩
theorem rule_751e73347d25_9 (e : Evidence) :
    review check_751e73347d25_9 e = .missing ↔ gap check_751e73347d25_9 e :=
  gap_iff check_751e73347d25_9 e
example : tests check_751e73347d25_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a34a827487c2_47 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a34a827487c2_47 (e : Evidence) :
    review check_a34a827487c2_47 e = .missing ↔ gap check_a34a827487c2_47 e :=
  gap_iff check_a34a827487c2_47 e
example : tests check_a34a827487c2_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
