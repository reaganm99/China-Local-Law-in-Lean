import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十三条（节选）　听证会的内容、对象、时间、地点等应当在举行听证会十五日前向社会公告。
公示公开要求
-/
def check_0230585ca992_33 : Rule := ⟨"听证会的内容、对象、时间、地点等", none, "在举行听证会十五日前", some "向社会", .publish, "公告", ""⟩
theorem rule_0230585ca992_33 (e : Evidence) :
    review check_0230585ca992_33 e = .missing ↔ gap check_0230585ca992_33 e :=
  gap_iff check_0230585ca992_33 e
example : tests check_0230585ca992_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第十三条（节选）　物业服务用房的面积、位置应当在规划许可证、房屋买卖合同中载明。
登记备案要求
-/
def check_e18d872fbe8c_13 : Rule := ⟨"物业服务用房的面积、位置", none, "在规划许可证、房屋买卖合同中", none, .register, "载明", ""⟩
theorem rule_e18d872fbe8c_13 (e : Evidence) :
    review check_e18d872fbe8c_13 e = .missing ↔ gap check_e18d872fbe8c_13 e :=
  gap_iff check_e18d872fbe8c_13 e
example : tests check_e18d872fbe8c_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十一条（节选）　市住房和城乡建设主管部门应当发布住宅小区物业服务内容和标准。
公示公开要求
-/
def check_e18d872fbe8c_41 : Rule := ⟨"市住房和城乡建设主管部门", none, "", none, .publish, "发布", "住宅小区物业服务内容和标准"⟩
theorem rule_e18d872fbe8c_41 (e : Evidence) :
    review check_e18d872fbe8c_41 e = .missing ↔ gap check_e18d872fbe8c_41 e :=
  gap_iff check_e18d872fbe8c_41 e
example : tests check_e18d872fbe8c_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
