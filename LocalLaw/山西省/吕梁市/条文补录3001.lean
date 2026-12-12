import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第十四条（节选）　建设单位应当提供筹备首次业主大会会议所需的资料。
文书及材料核对
-/
def check_704841aea4cf_14 : Rule := ⟨"建设单位", .submit, none, "提供", "筹备首次业主大会会议所需的资料", []⟩
theorem rule_704841aea4cf_14 (e : Evidence) :
    review check_704841aea4cf_14 e = .unmet ↔ deficient check_704841aea4cf_14 e :=
  gap_iff check_704841aea4cf_14 e
example : tests check_704841aea4cf_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三十一条（节选）　物业服务合同应当包括双方的权利义务、服务事项、服务质量、服务费用标准和收取办法、住宅专项维修资金的管理使用、物业服务用房的管理和使用、服务期限、服务交接以及违约责任等条款。
明确事项核对
-/
def check_704841aea4cf_31 : Rule := ⟨"物业服务合同", .specify, none, "包括", "双方的权利义务、服务事项、服务质量、服务费用标准和收取办法、住宅专项维修资金的管理使用、物业服务用房的管理和使用、服务期限、服务交接以及违约责任等条款", []⟩
theorem rule_704841aea4cf_31 (e : Evidence) :
    review check_704841aea4cf_31 e = .unmet ↔ deficient check_704841aea4cf_31 e :=
  gap_iff check_704841aea4cf_31 e
example : tests check_704841aea4cf_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二十三条（节选）　建设项目需要取水的，建设单位还应当提供水行政主管部门批准的水资源论证报告。
文书及材料核对
-/
def check_df5ebb7a5476_23 : Rule := ⟨"建设项目需要取水的，建设单位还", .submit, none, "提供", "水行政主管部门批准的水资源论证报告", []⟩
theorem rule_df5ebb7a5476_23 (e : Evidence) :
    review check_df5ebb7a5476_23 e = .unmet ↔ deficient check_df5ebb7a5476_23 e :=
  gap_iff check_df5ebb7a5476_23 e
example : tests check_df5ebb7a5476_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
