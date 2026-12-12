import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十一条（节选）　林业行政主管部门应当公布举报电话。
公示公开要求
-/
def check_5cacc39e9402_11 : Rule := ⟨"林业行政主管部门", none, "", none, .publish, "公布", "举报电话"⟩
theorem rule_5cacc39e9402_11 (e : Evidence) :
    review check_5cacc39e9402_11 e = .missing ↔ gap check_5cacc39e9402_11 e :=
  gap_iff check_5cacc39e9402_11 e
example : tests check_5cacc39e9402_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第九条（节选）　城市节约用水管理部门下达的用水计划应当抄送节约用水主管部门。
报告报送要求
-/
def check_53638b5fc022_9 : Rule := ⟨"城市节约用水管理部门下达的用水计划", none, "", none, .report, "抄送", "节约用水主管部门"⟩
theorem rule_53638b5fc022_9 (e : Evidence) :
    review check_53638b5fc022_9 e = .missing ↔ gap check_53638b5fc022_9 e :=
  gap_iff check_53638b5fc022_9 e
example : tests check_53638b5fc022_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
