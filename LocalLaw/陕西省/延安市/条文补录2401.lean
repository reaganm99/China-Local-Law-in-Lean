import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十六条（节选）　市、县（市、区）负有生态环境保护监督管理职责的部门应当依法将企业事业单位和其他生产经营者的生态环境违法信息记入信用记录。
登记备案要求
-/
def check_9baf11b4df71_16 : Rule := ⟨"市、县（市、区）负有生态环境保护监督管理职责的部门", some "依法", "将企业事业单位和其他生产经营者的生态环境违法信息记入信用", none, .register, "记录", ""⟩
theorem rule_9baf11b4df71_16 (e : Evidence) :
    review check_9baf11b4df71_16 e = .missing ↔ gap check_9baf11b4df71_16 e :=
  gap_iff check_9baf11b4df71_16 e
example : tests check_9baf11b4df71_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十七条（节选）　排污许可证应当注明排放水污染物的种类、浓度、总量、排放去向等内容。
登记备案要求
-/
def check_58458c5574c3_27 : Rule := ⟨"排污许可证", none, "", none, .register, "注明", "排放水污染物的种类、浓度、总量、排放去向等内容"⟩
theorem rule_58458c5574c3_27 (e : Evidence) :
    review check_58458c5574c3_27 e = .missing ↔ gap check_58458c5574c3_27 e :=
  gap_iff check_58458c5574c3_27 e
example : tests check_58458c5574c3_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
