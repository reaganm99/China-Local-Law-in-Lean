import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十三条（节选）　市、县（市、区）人民政府有关部门、医疗卫生机构、景区管理机构、公共服务企业等，应当公开服务标准，
公示公开要求
-/
def check_85609d084b91_33 : Rule := ⟨"市、县（市、区）人民政府有关部门、医疗卫生机构、景区管理机构、公共服务企业等，", none, "", none, .publish, "公开", "服务标准"⟩
theorem rule_85609d084b91_33 (e : Evidence) :
    review check_85609d084b91_33 e = .missing ↔ gap check_85609d084b91_33 e :=
  gap_iff check_85609d084b91_33 e
example : tests check_85609d084b91_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
