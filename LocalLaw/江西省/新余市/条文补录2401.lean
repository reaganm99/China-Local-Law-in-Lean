import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十九条（节选）　县级人民政府自然资源主管部门、农业农村主管部门和乡（镇）人民政府应当公布举报电话，
公示公开要求
-/
def check_62e80ebdc2cd_29 : Rule := ⟨"县级人民政府自然资源主管部门、农业农村主管部门和乡（镇）人民政府", none, "", none, .publish, "公布", "举报电话"⟩
theorem rule_62e80ebdc2cd_29 (e : Evidence) :
    review check_62e80ebdc2cd_29 e = .missing ↔ gap check_62e80ebdc2cd_29 e :=
  gap_iff check_62e80ebdc2cd_29 e
example : tests check_62e80ebdc2cd_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_f74f5f7998ea_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f74f5f7998ea_38 (e : Evidence) :
    review check_f74f5f7998ea_38 e = .missing ↔ gap check_f74f5f7998ea_38 e :=
  gap_iff check_f74f5f7998ea_38 e
example : tests check_f74f5f7998ea_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
