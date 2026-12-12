import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第十七条（节选）　申请养犬登记时应当提交相关资料。
报告报送要求
-/
def check_16ad97ea7912_17 : Rule := ⟨"申请养犬登记时", none, "", none, .report, "提交", "相关资料"⟩
theorem rule_16ad97ea7912_17 (e : Evidence) :
    review check_16ad97ea7912_17 e = .missing ↔ gap check_16ad97ea7912_17 e :=
  gap_iff check_16ad97ea7912_17 e
example : tests check_16ad97ea7912_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第三十九条（节选）　物业管理委员会委员名单应当在物业服务管理区域内显著位置公示。
公示公开要求
-/
def check_7aabbf2f887c_39 : Rule := ⟨"物业管理委员会委员名单", none, "在物业服务管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_7aabbf2f887c_39 (e : Evidence) :
    review check_7aabbf2f887c_39 e = .missing ↔ gap check_7aabbf2f887c_39 e :=
  gap_iff check_7aabbf2f887c_39 e
example : tests check_7aabbf2f887c_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
