import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第三条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_9138bc4f11fe_3 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_9138bc4f11fe_3 (e : Evidence) :
    review check_9138bc4f11fe_3 e = .missing ↔ gap check_9138bc4f11fe_3 e :=
  gap_iff check_9138bc4f11fe_3 e
example : tests check_9138bc4f11fe_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三十四条（节选）　在确保安全的前提下，对社会投资的小型低风险新建、改扩建项目，有关部门应当发布统一的企业开工条件，
公示公开要求
-/
def check_3a4a2cfe2c46_34 : Rule := ⟨"在确保安全的前提下，对社会投资的小型低风险新建、改扩建项目，有关部门", none, "", none, .publish, "发布", "统一的企业开工条件"⟩
theorem rule_3a4a2cfe2c46_34 (e : Evidence) :
    review check_3a4a2cfe2c46_34 e = .missing ↔ gap check_3a4a2cfe2c46_34 e :=
  gap_iff check_3a4a2cfe2c46_34 e
example : tests check_3a4a2cfe2c46_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
