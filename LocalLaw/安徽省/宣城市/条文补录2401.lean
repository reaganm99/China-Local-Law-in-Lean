import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第三条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_abeffa6fad7c_3 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_abeffa6fad7c_3 (e : Evidence) :
    review check_abeffa6fad7c_3 e = .missing ↔ gap check_abeffa6fad7c_3 e :=
  gap_iff check_abeffa6fad7c_3 e
example : tests check_abeffa6fad7c_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第三十四条（节选）　物业服务企业在非注册地承接物业服务项目，应当向物业项目所在地县（市、区）人民政府物业管理行政主管部门备案。
登记备案要求
-/
def check_dab41733de86_34 : Rule := ⟨"物业服务企业在非注册地承接物业服务项目，", none, "向物业项目所在地县（市、区）人民政府物业管理行政主管部门", none, .register, "备案", ""⟩
theorem rule_dab41733de86_34 (e : Evidence) :
    review check_dab41733de86_34 e = .missing ↔ gap check_dab41733de86_34 e :=
  gap_iff check_dab41733de86_34 e
example : tests check_dab41733de86_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
