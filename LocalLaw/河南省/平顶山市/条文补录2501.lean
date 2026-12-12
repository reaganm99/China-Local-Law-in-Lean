import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十五条（节选）　处理机关在处理违法建设过程中，侵犯当事人合法权益造成损害的，应当依法给予赔偿。
行动合法性核对
-/
def check_fc9e81568cf3_35 : Rule := ⟨"处理机关在处理违法建设过程中，侵犯当事人合法权益造成损害的，", .lawful, "依法", "给予赔偿"⟩
theorem rule_fc9e81568cf3_35 (e : Evidence) :
    review check_fc9e81568cf3_35 e = .met ↔ fulfilled check_fc9e81568cf3_35 e :=
  met_iff check_fc9e81568cf3_35 e
example : tests check_fc9e81568cf3_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第六条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作。
办理程度核对
-/
def check_050614f793e3_6 : Rule := ⟨"企业事业单位、社会团体、其他组织和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_050614f793e3_6 (e : Evidence) :
    review check_050614f793e3_6 e = .met ↔ fulfilled check_050614f793e3_6 e :=
  met_iff check_050614f793e3_6 e
example : tests check_050614f793e3_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十条（节选）　广播、电视、报刊、网络平台等大众传播媒介应当积极开展文明行为宣传工作，
办理程度核对
-/
def check_050614f793e3_30 : Rule := ⟨"广播、电视、报刊、网络平台等大众传播媒介", .quality, "积极", "开展文明行为宣传工作"⟩
theorem rule_050614f793e3_30 (e : Evidence) :
    review check_050614f793e3_30 e = .met ↔ fulfilled check_050614f793e3_30 e :=
  met_iff check_050614f793e3_30 e
example : tests check_050614f793e3_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十条（节选）　已建成的企业和园区应当逐步开展以节水为重点内容的绿色高质量转型升级和循环化改造，
办理程度核对
-/
def check_e66fd5f03f7b_20 : Rule := ⟨"已建成的企业和园区", .quality, "逐步", "开展以节水为重点内容的绿色高质量转型升级和循环化改造"⟩
theorem rule_e66fd5f03f7b_20 (e : Evidence) :
    review check_e66fd5f03f7b_20 e = .met ↔ fulfilled check_e66fd5f03f7b_20 e :=
  met_iff check_e66fd5f03f7b_20 e
example : tests check_e66fd5f03f7b_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十六条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合标准要求的再生水。
行动优先性核对
-/
def check_e66fd5f03f7b_26 : Rule := ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合标准要求的再生水"⟩
theorem rule_e66fd5f03f7b_26 (e : Evidence) :
    review check_e66fd5f03f7b_26 e = .met ↔ fulfilled check_e66fd5f03f7b_26 e :=
  met_iff check_e66fd5f03f7b_26 e
example : tests check_e66fd5f03f7b_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
