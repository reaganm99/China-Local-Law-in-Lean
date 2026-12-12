import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十六条（节选）　常务委员会举行会议时，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_31051b4ec6b7_16 : Rule := ⟨"常务委员会举行会议时，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_31051b4ec6b7_16 (e : Evidence) :
    review check_31051b4ec6b7_16 e = .met ↔ fulfilled check_31051b4ec6b7_16 e :=
  met_iff check_31051b4ec6b7_16 e
example : tests check_31051b4ec6b7_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十一条（节选）　市人民代表大会会议举行前，代表应当积极参加统一组织的视察、专题调研等活动，
办理程度核对
-/
def check_bbf407120c28_11 : Rule := ⟨"市人民代表大会会议举行前，代表", .quality, "积极", "参加统一组织的视察、专题调研等活动"⟩
theorem rule_bbf407120c28_11 (e : Evidence) :
    review check_bbf407120c28_11 e = .met ↔ fulfilled check_bbf407120c28_11 e :=
  met_iff check_bbf407120c28_11 e
example : tests check_bbf407120c28_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十七条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_bbf407120c28_27 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_bbf407120c28_27 (e : Evidence) :
    review check_bbf407120c28_27 e = .met ↔ fulfilled check_bbf407120c28_27 e :=
  met_iff check_bbf407120c28_27 e
example : tests check_bbf407120c28_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十二条（节选）　编制立法规划和计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_50e926db5f3d_12 : Rule := ⟨"编制立法规划和计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_50e926db5f3d_12 (e : Evidence) :
    review check_50e926db5f3d_12 e = .met ↔ fulfilled check_50e926db5f3d_12 e :=
  met_iff check_50e926db5f3d_12 e
example : tests check_50e926db5f3d_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十九条（节选）　市、县（区）人民政府应当合理设置集贸市场和其他各类专业市场，
办理程度核对
-/
def check_c6fdfacb15a4_19 : Rule := ⟨"市、县（区）人民政府", .quality, "合理", "设置集贸市场和其他各类专业市场"⟩
theorem rule_c6fdfacb15a4_19 (e : Evidence) :
    review check_c6fdfacb15a4_19 e = .met ↔ fulfilled check_c6fdfacb15a4_19 e :=
  met_iff check_c6fdfacb15a4_19 e
example : tests check_c6fdfacb15a4_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第六条（节选）　各级河（湖）长、林长应当依法履行职责，
行动合法性核对
-/
def check_bca12989c8dc_6 : Rule := ⟨"各级河（湖）长、林长", .lawful, "依法", "履行职责"⟩
theorem rule_bca12989c8dc_6 (e : Evidence) :
    review check_bca12989c8dc_6 e = .met ↔ fulfilled check_bca12989c8dc_6 e :=
  met_iff check_bca12989c8dc_6 e
example : tests check_bca12989c8dc_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十八条（节选）　市、雅鲁藏布江流域县（区）人民政府水行政部门应当严格规范取水许可审批管理，
办理程度核对
-/
def check_bca12989c8dc_18 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府水行政部门", .quality, "严格", "规范取水许可审批管理"⟩
theorem rule_bca12989c8dc_18 (e : Evidence) :
    review check_bca12989c8dc_18 e = .met ↔ fulfilled check_bca12989c8dc_18 e :=
  met_iff check_bca12989c8dc_18 e
example : tests check_bca12989c8dc_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十一条（节选）　市人民政府水行政部门和雅鲁藏布江流域县（区）人民政府应当严格实施河道采砂许可制度，
办理程度核对
-/
def check_bca12989c8dc_21 : Rule := ⟨"市人民政府水行政部门和雅鲁藏布江流域县（区）人民政府", .quality, "严格", "实施河道采砂许可制度"⟩
theorem rule_bca12989c8dc_21 (e : Evidence) :
    review check_bca12989c8dc_21 e = .met ↔ fulfilled check_bca12989c8dc_21 e :=
  met_iff check_bca12989c8dc_21 e
example : tests check_bca12989c8dc_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十五条（节选）　市、雅鲁藏布江流域县（区）人民政府应当严格落实铅、汞、镉、铬、砷、铊、锑等重金属污染防治措施，
办理程度核对
-/
def check_bca12989c8dc_35 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .quality, "严格", "落实铅、汞、镉、铬、砷、铊、锑等重金属污染防治措施"⟩
theorem rule_bca12989c8dc_35 (e : Evidence) :
    review check_bca12989c8dc_35 e = .met ↔ fulfilled check_bca12989c8dc_35 e :=
  met_iff check_bca12989c8dc_35 e
example : tests check_bca12989c8dc_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
