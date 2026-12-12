import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第三十四条（节选）　具体管理办法由市人民政府制定。
制定编制主体
-/
def check_c9b5e131215f_34 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c9b5e131215f_34 (e : Evidence) :
    review check_c9b5e131215f_34 e = .missing ↔ gap check_c9b5e131215f_34 e :=
  gap_iff check_c9b5e131215f_34 e
example : tests check_c9b5e131215f_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第十四条（节选）　业主对筹备组成员有异议的，由街道办事处、乡（镇）人民政府协调解决。
组织实施主体
-/
def check_74c4a0b62f43_14 : Rule := ⟨"业主对筹备组成员有异议的，", "街道办事处、乡（镇）人民政府", .organize, "协调解决", false, false⟩
theorem rule_74c4a0b62f43_14 (e : Evidence) :
    review check_74c4a0b62f43_14 e = .missing ↔ gap check_74c4a0b62f43_14 e :=
  gap_iff check_74c4a0b62f43_14 e
example : tests check_74c4a0b62f43_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第九条（节选）　网格划分和专属网格管理的具体办法由市、县(区)网格化服务管理工作主管部门制定。
制定编制主体
-/
def check_17ccaf099dbb_9 : Rule := ⟨"网格划分和专属网格管理的具体办法", "市、县(区)网格化服务管理工作主管部门", .prepare, "制定", false, false⟩
theorem rule_17ccaf099dbb_9 (e : Evidence) :
    review check_17ccaf099dbb_9 e = .missing ↔ gap check_17ccaf099dbb_9 e :=
  gap_iff check_17ccaf099dbb_9 e
example : tests check_17ccaf099dbb_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十一条（节选）　网格长、专职网格员、兼职网格员、网格指导员配备和调整等事项的具体办法,由县(区)网格化工作机构制定。
制定编制主体
-/
def check_17ccaf099dbb_11 : Rule := ⟨"网格长、专职网格员、兼职网格员、网格指导员配备和调整等事项的具体办法,", "县(区)网格化工作机构", .prepare, "制定", false, false⟩
theorem rule_17ccaf099dbb_11 (e : Evidence) :
    review check_17ccaf099dbb_11 e = .missing ↔ gap check_17ccaf099dbb_11 e :=
  gap_iff check_17ccaf099dbb_11 e
example : tests check_17ccaf099dbb_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
