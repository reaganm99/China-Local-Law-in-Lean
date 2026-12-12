import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第七条（节选）　对可能形成的发明创造需要申请专利的,有关行政主管部门与项目承担者应当明确专利申请权和专利权的归属以及专利保护、专利实施与推广的措施。
明确事项核对
-/
def check_46af0c27b3cf_7 : Rule := ⟨"对可能形成的发明创造需要申请专利的,有关行政主管部门与项目承担者", .specify, none, "明确", "专利申请权和专利权的归属以及专利保护、专利实施与推广的措施", []⟩
theorem rule_46af0c27b3cf_7 (e : Evidence) :
    review check_46af0c27b3cf_7 e = .unmet ↔ deficient check_46af0c27b3cf_7 e :=
  gap_iff check_46af0c27b3cf_7 e
example : tests check_46af0c27b3cf_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第六条（节选）　养老服务发展专项规划应当包括养老服务发展目标、服务设施布局以及规模、从业人员培养培训、保障措施等内容。
明确事项核对
-/
def check_ad080f2d3d6f_6 : Rule := ⟨"养老服务发展专项规划", .specify, none, "包括", "养老服务发展目标、服务设施布局以及规模、从业人员培养培训、保障措施等内容", []⟩
theorem rule_ad080f2d3d6f_6 (e : Evidence) :
    review check_ad080f2d3d6f_6 e = .unmet ↔ deficient check_ad080f2d3d6f_6 e :=
  gap_iff check_ad080f2d3d6f_6 e
example : tests check_ad080f2d3d6f_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第五条（节选）　商品流通市场专项规划应当包括商品流通市场的发展目标、区域布局、业态结构、建设规模等内容。
明确事项核对
-/
def check_6334d38d8d0a_5 : Rule := ⟨"商品流通市场专项规划", .specify, none, "包括", "商品流通市场的发展目标、区域布局、业态结构、建设规模等内容", []⟩
theorem rule_6334d38d8d0a_5 (e : Evidence) :
    review check_6334d38d8d0a_5 e = .unmet ↔ deficient check_6334d38d8d0a_5 e :=
  gap_iff check_6334d38d8d0a_5 e
example : tests check_6334d38d8d0a_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十四条（节选）　涉及地下空间安排的详细规划，应当包括地下空间开发范围、深度、强度、使用性质、出入口位置、连通方式、景观以及大型地下市政设施、交通设施的安全保护区范围等规划控制指标和要求。
明确事项核对
-/
def check_6ec6308781b3_14 : Rule := ⟨"涉及地下空间安排的详细规划，", .specify, none, "包括", "地下空间开发范围、深度、强度、使用性质、出入口位置、连通方式、景观以及大型地下市政设施、交通设施的安全保护区范围等规划控制指标和要求", []⟩
theorem rule_6ec6308781b3_14 (e : Evidence) :
    review check_6ec6308781b3_14 e = .unmet ↔ deficient check_6ec6308781b3_14 e :=
  gap_iff check_6ec6308781b3_14 e
example : tests check_6ec6308781b3_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第二十一条（节选）　供水企业与用户应当依法订立供用水合同。
签署事项核对
-/
def check_4b925ffb6665_21 : Rule := ⟨"供水企业与用户", .sign, some "依法", "订立", "供用水合同", []⟩
theorem rule_4b925ffb6665_21 (e : Evidence) :
    review check_4b925ffb6665_21 e = .unmet ↔ deficient check_4b925ffb6665_21 e :=
  gap_iff check_4b925ffb6665_21 e
example : tests check_4b925ffb6665_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第九条（节选）　河道整治规划应当包括河道整治目标、整治工程项目、完成时间、责任单位和经费等保障措施。
明确事项核对
-/
def check_a4849ce809c9_9 : Rule := ⟨"河道整治规划", .specify, none, "包括", "河道整治目标、整治工程项目、完成时间、责任单位和经费等保障措施", []⟩
theorem rule_a4849ce809c9_9 (e : Evidence) :
    review check_a4849ce809c9_9 e = .unmet ↔ deficient check_a4849ce809c9_9 e :=
  gap_iff check_a4849ce809c9_9 e
example : tests check_a4849ce809c9_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十八条（节选）　不同意的应当说明理由。
说明与告知内容核对
-/
def check_a4849ce809c9_18 : Rule := ⟨"不同意的", .explain, none, "说明", "理由", []⟩
theorem rule_a4849ce809c9_18 (e : Evidence) :
    review check_a4849ce809c9_18 e = .unmet ↔ deficient check_a4849ce809c9_18 e :=
  gap_iff check_a4849ce809c9_18 e
example : tests check_a4849ce809c9_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第九条（节选）　住宅配套建设的管道燃气设施应当包括燃气泄漏报警装置和自动切断装置。
明确事项核对
-/
def check_802428894222_9 : Rule := ⟨"住宅配套建设的管道燃气设施", .specify, none, "包括", "燃气泄漏报警装置和自动切断装置", []⟩
theorem rule_802428894222_9 (e : Evidence) :
    review check_802428894222_9 e = .unmet ↔ deficient check_802428894222_9 e :=
  gap_iff check_802428894222_9 e
example : tests check_802428894222_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十五条（节选）　预算调整方案应当说明预算调整的理由、项目和数额、资金来源、绩效目标以及实施调整方案的主要政策措施。
说明与告知内容核对
-/
def check_b6efe121ab1a_35 : Rule := ⟨"预算调整方案", .explain, none, "说明", "预算调整的理由、项目和数额、资金来源、绩效目标以及实施调整方案的主要政策措施", []⟩
theorem rule_b6efe121ab1a_35 (e : Evidence) :
    review check_b6efe121ab1a_35 e = .unmet ↔ deficient check_b6efe121ab1a_35 e :=
  gap_iff check_b6efe121ab1a_35 e
example : tests check_b6efe121ab1a_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
