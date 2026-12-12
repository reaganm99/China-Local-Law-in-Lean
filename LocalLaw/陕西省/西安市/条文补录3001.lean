import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十二条（节选）　房屋租赁当事人双方必须签订租赁合同。
签署事项核对
-/
def check_43c3ff0b4ddb_12 : Rule := ⟨"房屋租赁当事人双方", .sign, none, "签订", "租赁合同", []⟩
theorem rule_43c3ff0b4ddb_12 (e : Evidence) :
    review check_43c3ff0b4ddb_12 e = .unmet ↔ deficient check_43c3ff0b4ddb_12 e :=
  gap_iff check_43c3ff0b4ddb_12 e
example : tests check_43c3ff0b4ddb_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十条（节选）　城市绿地系统规划应当明确绿化目标、规划布局和各类绿地的面积、控制原则、功能形态、分期建设计划、建设标准。
明确事项核对
-/
def check_b6800c02fabb_10 : Rule := ⟨"城市绿地系统规划", .specify, none, "明确", "绿化目标、规划布局和各类绿地的面积、控制原则、功能形态、分期建设计划、建设标准", []⟩
theorem rule_b6800c02fabb_10 (e : Evidence) :
    review check_b6800c02fabb_10 e = .unmet ↔ deficient check_b6800c02fabb_10 e :=
  gap_iff check_b6800c02fabb_10 e
example : tests check_b6800c02fabb_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十条（节选）　建设工程勘察、设计的发包方与承包方应当签订建设工程勘察、设计合同。
签署事项核对
-/
def check_09679902a487_20 : Rule := ⟨"建设工程勘察、设计的发包方与承包方", .sign, none, "签订", "建设工程勘察、设计合同", []⟩
theorem rule_09679902a487_20 (e : Evidence) :
    review check_09679902a487_20 e = .unmet ↔ deficient check_09679902a487_20 e :=
  gap_iff check_09679902a487_20 e
example : tests check_09679902a487_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第九条（节选）　机关、学校、工厂及其他企、事业单位和居住小区，应当明确扬尘污染防治责任，
明确事项核对
-/
def check_725e4391ea74_9 : Rule := ⟨"机关、学校、工厂及其他企、事业单位和居住小区，", .specify, none, "明确", "扬尘污染防治责任", []⟩
theorem rule_725e4391ea74_9 (e : Evidence) :
    review check_725e4391ea74_9 e = .unmet ↔ deficient check_725e4391ea74_9 e :=
  gap_iff check_725e4391ea74_9 e
example : tests check_725e4391ea74_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十条（节选）　建设单位依法提交的建设项目环境影响评价文件中，应当包括扬尘污染防治措施。
明确事项核对
-/
def check_725e4391ea74_10 : Rule := ⟨"建设单位依法提交的建设项目环境影响评价文件中，", .specify, none, "包括", "扬尘污染防治措施", []⟩
theorem rule_725e4391ea74_10 (e : Evidence) :
    review check_725e4391ea74_10 e = .unmet ↔ deficient check_725e4391ea74_10 e :=
  gap_iff check_725e4391ea74_10 e
example : tests check_725e4391ea74_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十七条（节选）　合同应当明确服务项目、标准、价格、违约责任等事项。
明确事项核对
-/
def check_14146639e4df_37 : Rule := ⟨"合同", .specify, none, "明确", "服务项目、标准、价格、违约责任等事项", []⟩
theorem rule_14146639e4df_37 (e : Evidence) :
    review check_14146639e4df_37 e = .unmet ↔ deficient check_14146639e4df_37 e :=
  gap_iff check_14146639e4df_37 e
example : tests check_14146639e4df_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十九条（节选）　设计单位编制民用建筑工程项目设计方案应当包括建筑节能设计专项说明，
明确事项核对
-/
def check_954c46650cc6_19 : Rule := ⟨"设计单位编制民用建筑工程项目设计方案", .specify, none, "包括", "建筑节能设计专项说明", []⟩
theorem rule_954c46650cc6_19 (e : Evidence) :
    review check_954c46650cc6_19 e = .unmet ↔ deficient check_954c46650cc6_19 e :=
  gap_iff check_954c46650cc6_19 e
example : tests check_954c46650cc6_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十九条（节选）　灞河重点区域内以划拨方式提供国有土地使用权的，土地划拨前，资源规划主管部门应当明确风貌管控要求。
明确事项核对
-/
def check_fb8aa0af7602_19 : Rule := ⟨"灞河重点区域内以划拨方式提供国有土地使用权的，土地划拨前，资源规划主管部门", .specify, none, "明确", "风貌管控要求", []⟩
theorem rule_fb8aa0af7602_19 (e : Evidence) :
    review check_fb8aa0af7602_19 e = .unmet ↔ deficient check_fb8aa0af7602_19 e :=
  gap_iff check_fb8aa0af7602_19 e
example : tests check_fb8aa0af7602_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十二条（节选）　市、区、县人民政府统计机构实施行政处罚，必须制作规范的处罚决定书，
文书及材料核对
-/
def check_96b0e35bfeda_32 : Rule := ⟨"市、区、县人民政府统计机构实施行政处罚，", .submit, none, "制作", "规范的处罚决定书", []⟩
theorem rule_96b0e35bfeda_32 (e : Evidence) :
    review check_96b0e35bfeda_32 e = .unmet ↔ deficient check_96b0e35bfeda_32 e :=
  gap_iff check_96b0e35bfeda_32 e
example : tests check_96b0e35bfeda_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十一条（节选）　节水规划应当包括水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容。
明确事项核对
-/
def check_4cd559c5f47e_11 : Rule := ⟨"节水规划", .specify, none, "包括", "水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容", []⟩
theorem rule_4cd559c5f47e_11 (e : Evidence) :
    review check_4cd559c5f47e_11 e = .unmet ↔ deficient check_4cd559c5f47e_11 e :=
  gap_iff check_4cd559c5f47e_11 e
example : tests check_4cd559c5f47e_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
