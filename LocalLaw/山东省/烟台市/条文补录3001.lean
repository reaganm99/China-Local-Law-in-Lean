import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十六条（节选）　新建、改建和扩建住宅小区配套建设的公共文化设施中，应当包括全民阅读场所，
明确事项核对
-/
def check_0c6c2b6f14c4_16 : Rule := ⟨"新建、改建和扩建住宅小区配套建设的公共文化设施中，", .specify, none, "包括", "全民阅读场所", []⟩
theorem rule_0c6c2b6f14c4_16 (e : Evidence) :
    review check_0c6c2b6f14c4_16 e = .unmet ↔ deficient check_0c6c2b6f14c4_16 e :=
  gap_iff check_0c6c2b6f14c4_16 e
example : tests check_0c6c2b6f14c4_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十一条（节选）　年度地方性法规计划项目建议书应当写明地方性法规项目的名称、规范的主要内容以及制定地方性法规的必要性、可行性等内容。
明示记载内容核对
-/
def check_77fa3048e858_11 : Rule := ⟨"年度地方性法规计划项目建议书", .record, none, "写明", "地方性法规项目的名称、规范的主要内容以及制定地方性法规的必要性、可行性等内容", []⟩
theorem rule_77fa3048e858_11 (e : Evidence) :
    review check_77fa3048e858_11 e = .unmet ↔ deficient check_77fa3048e858_11 e :=
  gap_iff check_77fa3048e858_11 e
example : tests check_77fa3048e858_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十三条（节选）　年度地方性法规计划审议项目应当明确项目的提报人、制定地方性法规目的和提请市人民代表大会常务委员会审议时间；
明确事项核对
-/
def check_77fa3048e858_13 : Rule := ⟨"年度地方性法规计划审议项目", .specify, none, "明确", "项目的提报人、制定地方性法规目的和提请市人民代表大会常务委员会审议时间", []⟩
theorem rule_77fa3048e858_13 (e : Evidence) :
    review check_77fa3048e858_13 e = .unmet ↔ deficient check_77fa3048e858_13 e :=
  gap_iff check_77fa3048e858_13 e
example : tests check_77fa3048e858_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十条（节选）　地方性法规标题的题注应当载明制定机关、通过日期和批准机关、批准日期。
明示记载内容核对
-/
def check_77fa3048e858_60 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期和批准机关、批准日期", []⟩
theorem rule_77fa3048e858_60 (e : Evidence) :
    review check_77fa3048e858_60 e = .unmet ↔ deficient check_77fa3048e858_60 e :=
  gap_iff check_77fa3048e858_60 e
example : tests check_77fa3048e858_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十三条（节选）　山体保护规划应当包括山体保护名录和保护控制线、管控措施、修复治理措施等内容。
明确事项核对
-/
def check_7fc810291c8b_13 : Rule := ⟨"山体保护规划", .specify, none, "包括", "山体保护名录和保护控制线、管控措施、修复治理措施等内容", []⟩
theorem rule_7fc810291c8b_13 (e : Evidence) :
    review check_7fc810291c8b_13 e = .unmet ↔ deficient check_7fc810291c8b_13 e :=
  gap_iff check_7fc810291c8b_13 e
example : tests check_7fc810291c8b_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十五条（节选）　房屋安全鉴定报告应当标明被鉴定房屋的安全等级。
明示记载内容核对
-/
def check_07aa9b60418a_25 : Rule := ⟨"房屋安全鉴定报告", .record, none, "标明", "被鉴定房屋的安全等级", []⟩
theorem rule_07aa9b60418a_25 (e : Evidence) :
    review check_07aa9b60418a_25 e = .unmet ↔ deficient check_07aa9b60418a_25 e :=
  gap_iff check_07aa9b60418a_25 e
example : tests check_07aa9b60418a_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十二条（节选）　建设项目选址意见书、建设用地规划许可证、建设工程规划许可证应当明确雨水年径流总量控制率等海绵城市指标要求和建设内容。
明确事项核对
-/
def check_dc5d019adc77_12 : Rule := ⟨"建设项目选址意见书、建设用地规划许可证、建设工程规划许可证", .specify, none, "明确", "雨水年径流总量控制率等海绵城市指标要求和建设内容", []⟩
theorem rule_dc5d019adc77_12 (e : Evidence) :
    review check_dc5d019adc77_12 e = .unmet ↔ deficient check_dc5d019adc77_12 e :=
  gap_iff check_dc5d019adc77_12 e
example : tests check_dc5d019adc77_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第七条（节选）　节约用水规划应当包括水资源状况评价、节约用水潜力分析以及节约用水目标、任务和措施等内容。
明确事项核对
-/
def check_6401d47f0ce9_7 : Rule := ⟨"节约用水规划", .specify, none, "包括", "水资源状况评价、节约用水潜力分析以及节约用水目标、任务和措施等内容", []⟩
theorem rule_6401d47f0ce9_7 (e : Evidence) :
    review check_6401d47f0ce9_7 e = .unmet ↔ deficient check_6401d47f0ce9_7 e :=
  gap_iff check_6401d47f0ce9_7 e
example : tests check_6401d47f0ce9_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
