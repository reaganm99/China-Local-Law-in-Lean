import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第九条（节选）　中小学校、幼儿园的选址和规划设计，应当充分考虑校舍地质环境安全状况等因素，
办理程度核对
-/
def check_cd641ea89486_9 : Rule := ⟨"中小学校、幼儿园的选址和规划设计，", .quality, "充分", "考虑校舍地质环境安全状况等因素"⟩
theorem rule_cd641ea89486_9 (e : Evidence) :
    review check_cd641ea89486_9 e = .met ↔ fulfilled check_cd641ea89486_9 e :=
  met_iff check_cd641ea89486_9 e
example : tests check_cd641ea89486_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十九条（节选）　国土资源主管部门应当优先保障用地指标，
行动优先性核对
-/
def check_cd641ea89486_19 : Rule := ⟨"国土资源主管部门", .priority, "优先", "保障用地指标"⟩
theorem rule_cd641ea89486_19 (e : Evidence) :
    review check_cd641ea89486_19 e = .met ↔ fulfilled check_cd641ea89486_19 e :=
  met_iff check_cd641ea89486_19 e
example : tests check_cd641ea89486_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第八条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_2653133ec44d_8 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_2653133ec44d_8 (e : Evidence) :
    review check_2653133ec44d_8 e = .met ↔ fulfilled check_2653133ec44d_8 e :=
  met_iff check_2653133ec44d_8 e
example : tests check_2653133ec44d_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第十二条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_2653133ec44d_12 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_2653133ec44d_12 (e : Evidence) :
    review check_2653133ec44d_12 e = .met ↔ fulfilled check_2653133ec44d_12 e :=
  met_iff check_2653133ec44d_12 e
example : tests check_2653133ec44d_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十一条（节选）　产生垃圾和污水的单位和个人应当按照规定缴纳垃圾和污水处理费。
行动与明示依据核对
-/
def check_eed03bb2e2ef_11 : Rule := ⟨"产生垃圾和污水的单位和个人", .reference, "按照规定", "缴纳垃圾和污水处理费"⟩
theorem rule_eed03bb2e2ef_11 (e : Evidence) :
    review check_eed03bb2e2ef_11 e = .met ↔ fulfilled check_eed03bb2e2ef_11 e :=
  met_iff check_eed03bb2e2ef_11 e
example : tests check_eed03bb2e2ef_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十八条（节选）　集贸市场的经营单位应当按照规定设置垃圾收集容器，
行动与明示依据核对
-/
def check_eed03bb2e2ef_18 : Rule := ⟨"集贸市场的经营单位", .reference, "按照规定", "设置垃圾收集容器"⟩
theorem rule_eed03bb2e2ef_18 (e : Evidence) :
    review check_eed03bb2e2ef_18 e = .met ↔ fulfilled check_eed03bb2e2ef_18 e :=
  met_iff check_eed03bb2e2ef_18 e
example : tests check_eed03bb2e2ef_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第六条（节选）　企业事业单位、社会团体、其他组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_cbbd90c03a4a_6 : Rule := ⟨"企业事业单位、社会团体、其他组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_cbbd90c03a4a_6 (e : Evidence) :
    review check_cbbd90c03a4a_6 e = .met ↔ fulfilled check_cbbd90c03a4a_6 e :=
  met_iff check_cbbd90c03a4a_6 e
example : tests check_cbbd90c03a4a_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第七条（节选）　公民应当依法维护国旗、国徽、国歌的尊严。
行动合法性核对
-/
def check_cbbd90c03a4a_7 : Rule := ⟨"公民", .lawful, "依法", "维护国旗、国徽、国歌的尊严"⟩
theorem rule_cbbd90c03a4a_7 (e : Evidence) :
    review check_cbbd90c03a4a_7 e = .met ↔ fulfilled check_cbbd90c03a4a_7 e :=
  met_iff check_cbbd90c03a4a_7 e
example : tests check_cbbd90c03a4a_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十七条（节选）　建设沿河滨溪绿地、绿道和公园，应当依法履行河湖岸线保护范围内建设项目审批手续，
行动合法性核对
-/
def check_e0ba4add2a02_27 : Rule := ⟨"建设沿河滨溪绿地、绿道和公园，", .lawful, "依法", "履行河湖岸线保护范围内建设项目审批手续"⟩
theorem rule_e0ba4add2a02_27 (e : Evidence) :
    review check_e0ba4add2a02_27 e = .met ↔ fulfilled check_e0ba4add2a02_27 e :=
  met_iff check_e0ba4add2a02_27 e
example : tests check_e0ba4add2a02_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十七条（节选）　湄洲岛管委会应当统一规范和管理广告牌、宣传画廊、道路标志等，
办理程度核对
-/
def check_684a47b083b5_17 : Rule := ⟨"湄洲岛管委会", .quality, "统一", "规范和管理广告牌、宣传画廊、道路标志等"⟩
theorem rule_684a47b083b5_17 (e : Evidence) :
    review check_684a47b083b5_17 e = .met ↔ fulfilled check_684a47b083b5_17 e :=
  met_iff check_684a47b083b5_17 e
example : tests check_684a47b083b5_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十三条（节选）　湄洲岛管委会应当科学确定环境容量、游览接待容量和游览线路，
办理程度核对
-/
def check_684a47b083b5_23 : Rule := ⟨"湄洲岛管委会", .quality, "科学", "确定环境容量、游览接待容量和游览线路"⟩
theorem rule_684a47b083b5_23 (e : Evidence) :
    review check_684a47b083b5_23 e = .met ↔ fulfilled check_684a47b083b5_23 e :=
  met_iff check_684a47b083b5_23 e
example : tests check_684a47b083b5_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第五条（节选）　发展和改革、教育、财政、人力资源和社会保障、自然资源、住房和城乡建设、市场监督管理、档案等部门，应当按照各自职责做好莆仙戏保护传承相关工作。
行动与明示依据核对
-/
def check_17ec0f94fb37_5 : Rule := ⟨"发展和改革、教育、财政、人力资源和社会保障、自然资源、住房和城乡建设、市场监督管理、档案等部门，", .reference, "按照各自职责", "做好莆仙戏保护传承相关工作"⟩
theorem rule_17ec0f94fb37_5 (e : Evidence) :
    review check_17ec0f94fb37_5 e = .met ↔ fulfilled check_17ec0f94fb37_5 e :=
  met_iff check_17ec0f94fb37_5 e
example : tests check_17ec0f94fb37_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
