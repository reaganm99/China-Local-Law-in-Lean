import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第十条（节选）　市人民政府应当加强与焦作市、新乡市、鹤壁市、濮阳市人民政府在生态保护、防洪减灾、产业发展、应急联动、联合执法等方面的区域协作；
层级履行核对
-/
def check_47cf90c40795_10 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "加强与焦作市、新乡市、鹤壁市、濮阳市人民政府在生态保护、防洪减灾、产业发展、应急联动、联合执法等方面的区域协作"⟩
theorem rule_47cf90c40795_10 (e : Evidence) :
    review check_47cf90c40795_10 e = .differentLevel ↔
    (e check_47cf90c40795_10).area = .yes ∧ ∃ k, (e check_47cf90c40795_10).category = some k ∧
      k ∉ check_47cf90c40795_10.named := other_level_iff check_47cf90c40795_10 e
example : tests check_47cf90c40795_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十二条（节选）　市、县人民政府水行政主管部门应当会同海河水利委员会及其所属管理机构统筹生产、生态用水需求，按照上一级水行政主管部门确定的水量分配方案，实施用水统一调度。
层级履行核对
-/
def check_47cf90c40795_22 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "水行政主管部门"), false, .duty, "会同海河水利委员会及其所属管理机构统筹生产、生态用水需求，按照上一级水行政主管部门确定的水量分配方案，实施用水统一调度"⟩
theorem rule_47cf90c40795_22 (e : Evidence) :
    review check_47cf90c40795_22 e = .differentLevel ↔
    (e check_47cf90c40795_22).area = .yes ∧ ∃ k, (e check_47cf90c40795_22).category = some k ∧
      k ∉ check_47cf90c40795_22.named := other_level_iff check_47cf90c40795_22 e
example : tests check_47cf90c40795_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第三十五条（节选）　市人民政府应当对辖区内卫河流经地县人民政府的水生态环境质量目标完成情况进行督促检查和考核。
层级履行核对
-/
def check_47cf90c40795_35 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对辖区内卫河流经地县人民政府的水生态环境质量目标完成情况进行督促检查和考核"⟩
theorem rule_47cf90c40795_35 (e : Evidence) :
    review check_47cf90c40795_35 e = .differentLevel ↔
    (e check_47cf90c40795_35).area = .yes ∧ ∃ k, (e check_47cf90c40795_35).category = some k ∧
      k ∉ check_47cf90c40795_35.named := other_level_iff check_47cf90c40795_35 e
example : tests check_47cf90c40795_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当对城管执法工作实施监督，定期组织社会评议，评议结果向社会公开。
层级履行核对
-/
def check_075d1a84ec31_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对城管执法工作实施监督，定期组织社会评议，评议结果向社会公开"⟩
theorem rule_075d1a84ec31_38 (e : Evidence) :
    review check_075d1a84ec31_38 e = .differentLevel ↔
    (e check_075d1a84ec31_38).area = .yes ∧ ∃ k, (e check_075d1a84ec31_38).category = some k ∧
      k ∉ check_075d1a84ec31_38.named := other_level_iff check_075d1a84ec31_38 e
example : tests check_075d1a84ec31_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十五条（节选）　市、县（市）、区人民政府应当根据辖区内老年人口规模、助餐服务需求等因素，在每个乡镇（街道）至少建设一个能够提供配餐服务的老年食堂，按照保基本、低成本、可持续的原则，提供价格可负担、质量有保障、运营可持续的助餐服务。
层级履行核对
-/
def check_0f3e22b9d0dd_15 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据辖区内老年人口规模、助餐服务需求等因素，在每个乡镇（街道）至少建设一个能够提供配餐服务的老年食堂，按照保基本、低成本、可持续的原则，提供价格可负担、质量有保障、运营可持续的助餐服务"⟩
theorem rule_0f3e22b9d0dd_15 (e : Evidence) :
    review check_0f3e22b9d0dd_15 e = .differentLevel ↔
    (e check_0f3e22b9d0dd_15).area = .yes ∧ ∃ k, (e check_0f3e22b9d0dd_15).category = some k ∧
      k ∉ check_0f3e22b9d0dd_15.named := other_level_iff check_0f3e22b9d0dd_15 e
example : tests check_0f3e22b9d0dd_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二十八条（节选）　市、县（市、区）人民政府及其有关部门应当编制并公布证明事项清单，逐项列明设定依据、索要单位、开具单位、办理服务指南等。
层级履行核对
-/
def check_d835a1b409e5_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "编制并公布证明事项清单，逐项列明设定依据、索要单位、开具单位、办理服务指南等"⟩
theorem rule_d835a1b409e5_28 (e : Evidence) :
    review check_d835a1b409e5_28 e = .differentLevel ↔
    (e check_d835a1b409e5_28).area = .yes ∧ ∃ k, (e check_d835a1b409e5_28).category = some k ∧
      k ∉ check_d835a1b409e5_28.named := other_level_iff check_d835a1b409e5_28 e
example : tests check_d835a1b409e5_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当优化突发事件快速反应和信息沟通机制，完善信息发布制度，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，全面、准确、及时向社会发布突发事件信息。
层级履行核对
-/
def check_04113739a785_21 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化突发事件快速反应和信息沟通机制，完善信息发布制度，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，全面、准确、及时向社会发布突发事件信息"⟩
theorem rule_04113739a785_21 (e : Evidence) :
    review check_04113739a785_21 e = .differentLevel ↔
    (e check_04113739a785_21).area = .yes ∧ ∃ k, (e check_04113739a785_21).category = some k ∧
      k ∉ check_04113739a785_21.named := other_level_iff check_04113739a785_21 e
example : tests check_04113739a785_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
