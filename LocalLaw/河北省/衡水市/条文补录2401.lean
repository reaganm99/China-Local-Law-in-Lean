import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第二十五条（节选）　养老机构的服务收费项目和标准应当向社会公开，
公示公开要求
-/
def check_43f60a68e5f4_25 : Rule := ⟨"养老机构的服务收费项目和标准", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_43f60a68e5f4_25 (e : Evidence) :
    review check_43f60a68e5f4_25 e = .missing ↔ gap check_43f60a68e5f4_25 e :=
  gap_iff check_43f60a68e5f4_25 e
example : tests check_43f60a68e5f4_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十三条（节选）　政府储备土地时，对可能存在文物遗存的土地，土地储备部门应当报请文物行政主管部门组织考古发掘单位进行考古调查、勘探。
报告报送要求
-/
def check_ccd1e62d2979_23 : Rule := ⟨"政府储备土地时，对可能存在文物遗存的土地，土地储备部门", none, "", none, .report, "报请", "文物行政主管部门组织考古发掘单位进行考古调查、勘探"⟩
theorem rule_ccd1e62d2979_23 (e : Evidence) :
    review check_ccd1e62d2979_23 e = .missing ↔ gap check_ccd1e62d2979_23 e :=
  gap_iff check_ccd1e62d2979_23 e
example : tests check_ccd1e62d2979_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
