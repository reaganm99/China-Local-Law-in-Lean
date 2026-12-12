import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第八条（节选）　保护资金使用管理办法，由市财政主管部门制定。
制定编制主体
-/
def check_c2d1111a3d47_8 : Rule := ⟨"保护资金使用管理办法，", "市财政主管部门", .prepare, "制定", false, false⟩
theorem rule_c2d1111a3d47_8 (e : Evidence) :
    review check_c2d1111a3d47_8 e = .missing ↔ gap check_c2d1111a3d47_8 e :=
  gap_iff check_c2d1111a3d47_8 e
example : tests check_c2d1111a3d47_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第九条（节选）　跨行政区域的，由市市容和环境卫生行政主管部门确定。
决定审批主体
-/
def check_b837ab368e97_9 : Rule := ⟨"跨行政区域的，", "市市容和环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_b837ab368e97_9 (e : Evidence) :
    review check_b837ab368e97_9 e = .missing ↔ gap check_b837ab368e97_9 e :=
  gap_iff check_b837ab368e97_9 e
example : tests check_b837ab368e97_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_43791976b6d3_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_43791976b6d3_26 (e : Evidence) :
    review check_43791976b6d3_26 e = .missing ↔ gap check_43791976b6d3_26 e :=
  gap_iff check_43791976b6d3_26 e
example : tests check_43791976b6d3_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十一条（节选）　继续审议的，由法制委员会根据常务委员会会议审议意见进行修改，
决定审批主体
-/
def check_43791976b6d3_41 : Rule := ⟨"继续审议的，", "法制委员会根据常务委员会会议", .decide, "审议意见进行修改", false, false⟩
theorem rule_43791976b6d3_41 (e : Evidence) :
    review check_43791976b6d3_41 e = .missing ↔ gap check_43791976b6d3_41 e :=
  gap_iff check_43791976b6d3_41 e
example : tests check_43791976b6d3_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第五十三条（节选）　公布地方性法规、报送地方性法规备案材料的具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_43791976b6d3_53 : Rule := ⟨"公布地方性法规、报送地方性法规备案材料的具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_43791976b6d3_53 (e : Evidence) :
    review check_43791976b6d3_53 e = .missing ↔ gap check_43791976b6d3_53 e :=
  gap_iff check_43791976b6d3_53 e
example : tests check_43791976b6d3_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
