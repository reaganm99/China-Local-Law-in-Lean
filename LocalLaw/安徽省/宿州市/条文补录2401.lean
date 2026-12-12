import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第三条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_a743fc9b5b9e_3 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_a743fc9b5b9e_3 (e : Evidence) :
    review check_a743fc9b5b9e_3 e = .missing ↔ gap check_a743fc9b5b9e_3 e :=
  gap_iff check_a743fc9b5b9e_3 e
example : tests check_a743fc9b5b9e_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十七条（节选）　论证、听证的情况应当向常务委员会报告。
报告报送要求
-/
def check_a743fc9b5b9e_17 : Rule := ⟨"论证、听证的情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a743fc9b5b9e_17 (e : Evidence) :
    review check_a743fc9b5b9e_17 e = .missing ↔ gap check_a743fc9b5b9e_17 e :=
  gap_iff check_a743fc9b5b9e_17 e
example : tests check_a743fc9b5b9e_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十九条（节选）　市、县（区）人民政府有关部门、医疗卫生机构、景区管理机构、公共服务企业等，应当公开服务标准，
公示公开要求
-/
def check_144c768c5c3d_29 : Rule := ⟨"市、县（区）人民政府有关部门、医疗卫生机构、景区管理机构、公共服务企业等，", none, "", none, .publish, "公开", "服务标准"⟩
theorem rule_144c768c5c3d_29 (e : Evidence) :
    review check_144c768c5c3d_29 e = .missing ↔ gap check_144c768c5c3d_29 e :=
  gap_iff check_144c768c5c3d_29 e
example : tests check_144c768c5c3d_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
