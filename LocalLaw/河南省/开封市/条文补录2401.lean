import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第三十二条（节选）　市、县、区人民政府民政、卫生健康、市场监管、医疗保障等部门应当公布投诉电话、信箱、电子邮箱等，
公示公开要求
-/
def check_31f37b2dcf2a_32 : Rule := ⟨"市、县、区人民政府民政、卫生健康、市场监管、医疗保障等部门", none, "", none, .publish, "公布", "投诉电话、信箱、电子邮箱等"⟩
theorem rule_31f37b2dcf2a_32 (e : Evidence) :
    review check_31f37b2dcf2a_32 e = .missing ↔ gap check_31f37b2dcf2a_32 e :=
  gap_iff check_31f37b2dcf2a_32 e
example : tests check_31f37b2dcf2a_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十五条（节选）　政府储备土地时，土地储备部门应当报请文物行政主管部门组织考古发掘单位进行考古调查、勘探，
报告报送要求
-/
def check_fa2ed1f8c149_25 : Rule := ⟨"政府储备土地时，土地储备部门", none, "", none, .report, "报请", "文物行政主管部门组织考古发掘单位进行考古调查、勘探"⟩
theorem rule_fa2ed1f8c149_25 (e : Evidence) :
    review check_fa2ed1f8c149_25 e = .missing ↔ gap check_fa2ed1f8c149_25 e :=
  gap_iff check_fa2ed1f8c149_25 e
example : tests check_fa2ed1f8c149_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第九条（节选）　县（区）人民政府批准的河湖保护与管理规划应当报市水行政主管部门备案。
登记备案要求
-/
def check_f8defeea56dd_9 : Rule := ⟨"县（区）人民政府批准的河湖保护与管理规划", none, "报市水行政主管部门", none, .register, "备案", ""⟩
theorem rule_f8defeea56dd_9 (e : Evidence) :
    review check_f8defeea56dd_9 e = .missing ↔ gap check_f8defeea56dd_9 e :=
  gap_iff check_f8defeea56dd_9 e
example : tests check_f8defeea56dd_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
