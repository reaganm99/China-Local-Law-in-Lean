import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第十一条（节选）　年度立法计划应当包含立法项目、提案人、起草主体、送审时间等内容。
明确事项核对
-/
def check_9f0735402250_11 : Rule := ⟨"年度立法计划", .specify, none, "包含", "立法项目、提案人、起草主体、送审时间等内容", []⟩
theorem rule_9f0735402250_11 (e : Evidence) :
    review check_9f0735402250_11 e = .unmet ↔ deficient check_9f0735402250_11 e :=
  gap_iff check_9f0735402250_11 e
example : tests check_9f0735402250_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第四十一条（节选）　水资源年度调度计划应当包括年度水量分配方案和调度计划、调水工程年度供水计划。
明确事项核对
-/
def check_bfeb50896226_41 : Rule := ⟨"水资源年度调度计划", .specify, none, "包括", "年度水量分配方案和调度计划、调水工程年度供水计划", []⟩
theorem rule_bfeb50896226_41 (e : Evidence) :
    review check_bfeb50896226_41 e = .unmet ↔ deficient check_bfeb50896226_41 e :=
  gap_iff check_bfeb50896226_41 e
example : tests check_bfeb50896226_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第十六条（节选）　森林草原防火规划应当包括森林草原防火现状分析、防火目标、火险期、火险等级、火险区划、防火经费、基础设施、物资储备、扑救队伍、人员培训、宣传教育、预警监测、科技支撑、防火保障措施等方面的内容。
明确事项核对
-/
def check_c23d817f35af_16 : Rule := ⟨"森林草原防火规划", .specify, none, "包括", "森林草原防火现状分析、防火目标、火险期、火险等级、火险区划、防火经费、基础设施、物资储备、扑救队伍、人员培训、宣传教育、预警监测、科技支撑、防火保障措施等方面的内容", []⟩
theorem rule_c23d817f35af_16 (e : Evidence) :
    review check_c23d817f35af_16 e = .unmet ↔ deficient check_c23d817f35af_16 e :=
  gap_iff check_c23d817f35af_16 e
example : tests check_c23d817f35af_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
