import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十六条（节选）　常务委员会举行会议时，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_f515d6b96ae2_16 : Rule := ⟨"常务委员会举行会议时，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_f515d6b96ae2_16 (e : Evidence) :
    review check_f515d6b96ae2_16 e = .met ↔ fulfilled check_f515d6b96ae2_16 e :=
  met_iff check_f515d6b96ae2_16 e
example : tests check_f515d6b96ae2_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_64f67de40245_20 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_64f67de40245_20 (e : Evidence) :
    review check_64f67de40245_20 e = .met ↔ fulfilled check_64f67de40245_20 e :=
  met_iff check_64f67de40245_20 e
example : tests check_64f67de40245_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十七条（节选）　城市照明规划区域内的建筑物、构筑物、道路、广场、绿地等，应当按照规划要求建设城市照明设施。
行动与明示依据核对
-/
def check_1dd3474418d0_17 : Rule := ⟨"城市照明规划区域内的建筑物、构筑物、道路、广场、绿地等，", .reference, "按照规划要求", "建设城市照明设施"⟩
theorem rule_1dd3474418d0_17 (e : Evidence) :
    review check_1dd3474418d0_17 e = .met ↔ fulfilled check_1dd3474418d0_17 e :=
  met_iff check_1dd3474418d0_17 e
example : tests check_1dd3474418d0_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第八条（节选）　广播、电视、报刊、网络、手机客户端等媒体应当积极宣传文明行为规范和文明行为促进工作，
办理程度核对
-/
def check_70d7f58dc077_8 : Rule := ⟨"广播、电视、报刊、网络、手机客户端等媒体", .quality, "积极", "宣传文明行为规范和文明行为促进工作"⟩
theorem rule_70d7f58dc077_8 (e : Evidence) :
    review check_70d7f58dc077_8 e = .met ↔ fulfilled check_70d7f58dc077_8 e :=
  met_iff check_70d7f58dc077_8 e
example : tests check_70d7f58dc077_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第六条（节选）　各级河（湖）长、林长应当依法履行职责，
行动合法性核对
-/
def check_9b3688ca4533_6 : Rule := ⟨"各级河（湖）长、林长", .lawful, "依法", "履行职责"⟩
theorem rule_9b3688ca4533_6 (e : Evidence) :
    review check_9b3688ca4533_6 e = .met ↔ fulfilled check_9b3688ca4533_6 e :=
  met_iff check_9b3688ca4533_6 e
example : tests check_9b3688ca4533_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十八条（节选）　市、雅鲁藏布江流域县（区）人民政府水行政部门应当严格规范取水许可审批管理，
办理程度核对
-/
def check_9b3688ca4533_18 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府水行政部门", .quality, "严格", "规范取水许可审批管理"⟩
theorem rule_9b3688ca4533_18 (e : Evidence) :
    review check_9b3688ca4533_18 e = .met ↔ fulfilled check_9b3688ca4533_18 e :=
  met_iff check_9b3688ca4533_18 e
example : tests check_9b3688ca4533_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十条（节选）　市水行政部门和雅鲁藏布江流域县（区）人民政府应当严格实施河道采砂许可制度，
办理程度核对
-/
def check_9b3688ca4533_20 : Rule := ⟨"市水行政部门和雅鲁藏布江流域县（区）人民政府", .quality, "严格", "实施河道采砂许可制度"⟩
theorem rule_9b3688ca4533_20 (e : Evidence) :
    review check_9b3688ca4533_20 e = .met ↔ fulfilled check_9b3688ca4533_20 e :=
  met_iff check_9b3688ca4533_20 e
example : tests check_9b3688ca4533_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当严格落实铅、汞、镉、铬、砷、铊、锑等重金属污染和硫污染防治措施，
办理程度核对
-/
def check_9b3688ca4533_37 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .quality, "严格", "落实铅、汞、镉、铬、砷、铊、锑等重金属污染和硫污染防治措施"⟩
theorem rule_9b3688ca4533_37 (e : Evidence) :
    review check_9b3688ca4533_37 e = .met ↔ fulfilled check_9b3688ca4533_37 e :=
  met_iff check_9b3688ca4533_37 e
example : tests check_9b3688ca4533_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
