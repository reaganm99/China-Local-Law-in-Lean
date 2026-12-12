import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第四条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_8ec3d3110e81_4 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_8ec3d3110e81_4 (e : Evidence) :
    review check_8ec3d3110e81_4 e = .missing ↔ gap check_8ec3d3110e81_4 e :=
  gap_iff check_8ec3d3110e81_4 e
example : tests check_8ec3d3110e81_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第十八条（节选）　土地征收项目范围内有树木的，所在地人民政府应当告知城镇绿化主管部门，
通知告知要求
-/
def check_28538618fb8a_18 : Rule := ⟨"土地征收项目范围内有树木的，所在地人民政府", none, "", none, .notify, "告知", "城镇绿化主管部门"⟩
theorem rule_28538618fb8a_18 (e : Evidence) :
    review check_28538618fb8a_18 e = .missing ↔ gap check_28538618fb8a_18 e :=
  gap_iff check_28538618fb8a_18 e
example : tests check_28538618fb8a_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
