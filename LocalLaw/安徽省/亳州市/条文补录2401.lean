import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第七条（节选）　发现有保护价值的街区、建筑物、构筑物，应当向文物主管部门报告。
报告报送要求
-/
def check_58af7047817d_7 : Rule := ⟨"发现有保护价值的街区、建筑物、构筑物，", none, "向文物主管部门", none, .report, "报告", ""⟩
theorem rule_58af7047817d_7 (e : Evidence) :
    review check_58af7047817d_7 e = .missing ↔ gap check_58af7047817d_7 e :=
  gap_iff check_58af7047817d_7 e
example : tests check_58af7047817d_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第三条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_e7a6107746f6_3 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_e7a6107746f6_3 (e : Evidence) :
    review check_e7a6107746f6_3 e = .missing ↔ gap check_e7a6107746f6_3 e :=
  gap_iff check_e7a6107746f6_3 e
example : tests check_e7a6107746f6_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
