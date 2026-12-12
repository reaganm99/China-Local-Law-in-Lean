import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_35f278c2ae71_10 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_35f278c2ae71_10 (e : Evidence) :
    review check_35f278c2ae71_10 e = .met ↔ fulfilled check_35f278c2ae71_10 e :=
  met_iff check_35f278c2ae71_10 e
example : tests check_35f278c2ae71_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十条（节选）　法制工作委员会、有关专门委员会、常务委员会工作机构应当提前参与有关地方性法规草案的起草工作，
行动时效性核对
-/
def check_35f278c2ae71_20 : Rule := ⟨"法制工作委员会、有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关地方性法规草案的起草工作"⟩
theorem rule_35f278c2ae71_20 (e : Evidence) :
    review check_35f278c2ae71_20 e = .met ↔ fulfilled check_35f278c2ae71_20 e :=
  met_iff check_35f278c2ae71_20 e
example : tests check_35f278c2ae71_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第七条（节选）　精神文明建设工作机构，人力资源和社会保障、发展改革、科技、工业和信息化、民政、财政、自然资源和规划、交通运输、农业农村、文化广电和旅游等部门，应当按照各自职责做好劳动教育相关工作。
行动与明示依据核对
-/
def check_7164a3c0e01f_7 : Rule := ⟨"精神文明建设工作机构，人力资源和社会保障、发展改革、科技、工业和信息化、民政、财政、自然资源和规划、交通运输、农业农村、文化广电和旅游等部门，", .reference, "按照各自职责", "做好劳动教育相关工作"⟩
theorem rule_7164a3c0e01f_7 (e : Evidence) :
    review check_7164a3c0e01f_7 e = .met ↔ fulfilled check_7164a3c0e01f_7 e :=
  met_iff check_7164a3c0e01f_7 e
example : tests check_7164a3c0e01f_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第九条（节选）　每年五月为本市劳动教育月，国家机关、学校、企业事业单位、社会团体以及其他社会组织等应当积极开展劳动教育活动。
办理程度核对
-/
def check_7164a3c0e01f_9 : Rule := ⟨"每年五月为本市劳动教育月，国家机关、学校、企业事业单位、社会团体以及其他社会组织等", .quality, "积极", "开展劳动教育活动"⟩
theorem rule_7164a3c0e01f_9 (e : Evidence) :
    review check_7164a3c0e01f_9 e = .met ↔ fulfilled check_7164a3c0e01f_9 e :=
  met_iff check_7164a3c0e01f_9 e
example : tests check_7164a3c0e01f_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十六条（节选）　市、辖市（区）人民政府应当严格执行历史文化名城保护规划，
办理程度核对
-/
def check_b939f66f4944_26 : Rule := ⟨"市、辖市（区）人民政府", .quality, "严格", "执行历史文化名城保护规划"⟩
theorem rule_b939f66f4944_26 (e : Evidence) :
    review check_b939f66f4944_26 e = .met ↔ fulfilled check_b939f66f4944_26 e :=
  met_iff check_b939f66f4944_26 e
example : tests check_b939f66f4944_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十七条（节选）　保护责任人应当严格保护历史建筑、传统风貌建筑的历史特征和非物质内容。
办理程度核对
-/
def check_b939f66f4944_57 : Rule := ⟨"保护责任人", .quality, "严格", "保护历史建筑、传统风貌建筑的历史特征和非物质内容"⟩
theorem rule_b939f66f4944_57 (e : Evidence) :
    review check_b939f66f4944_57 e = .met ↔ fulfilled check_b939f66f4944_57 e :=
  met_iff check_b939f66f4944_57 e
example : tests check_b939f66f4944_57 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十九条（节选）　综合管廊实行有偿使用，使用综合管廊的单位应当按照规定支付入廊费和日常维护费。
行动与明示依据核对
-/
def check_365cc74902ec_39 : Rule := ⟨"综合管廊实行有偿使用，使用综合管廊的单位", .reference, "按照规定", "支付入廊费和日常维护费"⟩
theorem rule_365cc74902ec_39 (e : Evidence) :
    review check_365cc74902ec_39 e = .met ↔ fulfilled check_365cc74902ec_39 e :=
  met_iff check_365cc74902ec_39 e
example : tests check_365cc74902ec_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十一条（节选）　市、县级市（区）人民政府及相关部门应当按照规定推进无障碍环境建设。
行动与明示依据核对
-/
def check_7972025b1b45_21 : Rule := ⟨"市、县级市（区）人民政府及相关部门", .reference, "按照规定", "推进无障碍环境建设"⟩
theorem rule_7972025b1b45_21 (e : Evidence) :
    review check_7972025b1b45_21 e = .met ↔ fulfilled check_7972025b1b45_21 e :=
  met_iff check_7972025b1b45_21 e
example : tests check_7972025b1b45_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十一条（节选）　市、县级市（区）人民政府应当积极推动科技创新基金体系建设，
办理程度核对
-/
def check_b13862ed2e0b_51 : Rule := ⟨"市、县级市（区）人民政府", .quality, "积极", "推动科技创新基金体系建设"⟩
theorem rule_b13862ed2e0b_51 (e : Evidence) :
    review check_b13862ed2e0b_51 e = .met ↔ fulfilled check_b13862ed2e0b_51 e :=
  met_iff check_b13862ed2e0b_51 e
example : tests check_b13862ed2e0b_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第二十二条（节选）　各相关单位应当积极开展活动，
办理程度核对
-/
def check_ed37d0668b9d_22 : Rule := ⟨"各相关单位", .quality, "积极", "开展活动"⟩
theorem rule_ed37d0668b9d_22 (e : Evidence) :
    review check_ed37d0668b9d_22 e = .met ↔ fulfilled check_ed37d0668b9d_22 e :=
  met_iff check_ed37d0668b9d_22 e
example : tests check_ed37d0668b9d_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
