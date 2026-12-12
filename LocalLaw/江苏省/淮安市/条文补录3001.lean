import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第四十六条（节选）　物业承接查验后，建设单位、物业服务企业应当签订承接查验协议，
签署事项核对
-/
def check_103ab5ba880e_46 : Rule := ⟨"物业承接查验后，建设单位、物业服务企业", .sign, none, "签订", "承接查验协议", []⟩
theorem rule_103ab5ba880e_46 (e : Evidence) :
    review check_103ab5ba880e_46 e = .unmet ↔ deficient check_103ab5ba880e_46 e :=
  gap_iff check_103ab5ba880e_46 e
example : tests check_103ab5ba880e_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十一条（节选）　古淮河保护规划由市发展改革行政主管部门会同有关部门和县（区）人民政府编制，保护规划应当包括古淮河功能定位、保护目标、保护重点和保护措施等内容。
明确事项核对
-/
def check_886a0c835495_11 : Rule := ⟨"古淮河保护规划由市发展改革行政主管部门会同有关部门和县（区）人民政府编制，保护规划", .specify, none, "包括", "古淮河功能定位、保护目标、保护重点和保护措施等内容", []⟩
theorem rule_886a0c835495_11 (e : Evidence) :
    review check_886a0c835495_11 e = .unmet ↔ deficient check_886a0c835495_11 e :=
  gap_iff check_886a0c835495_11 e
example : tests check_886a0c835495_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第九条（节选）　地下管线专项规划应当包括管线的路由、容量、管径、管孔数、电压（压力）等级等内容。
明确事项核对
-/
def check_519bd1f33e7f_9 : Rule := ⟨"地下管线专项规划", .specify, none, "包括", "管线的路由、容量、管径、管孔数、电压（压力）等级等内容", []⟩
theorem rule_519bd1f33e7f_9 (e : Evidence) :
    review check_519bd1f33e7f_9 e = .unmet ↔ deficient check_519bd1f33e7f_9 e :=
  gap_iff check_519bd1f33e7f_9 e
example : tests check_519bd1f33e7f_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
