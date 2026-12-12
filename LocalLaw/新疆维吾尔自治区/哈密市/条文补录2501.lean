import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五十四条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草、调研、座谈、论证、听证等工作，
行动时效性核对
-/
def check_0e16491dc8bb_54 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草、调研、座谈、论证、听证等工作"⟩
theorem rule_0e16491dc8bb_54 (e : Evidence) :
    review check_0e16491dc8bb_54 e = .met ↔ fulfilled check_0e16491dc8bb_54 e :=
  met_iff check_0e16491dc8bb_54 e
example : tests check_0e16491dc8bb_54 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第五条（节选）　自然资源、发展改革、财政、生态环境、水利、文体广旅、司法行政、应急管理、审计、国有资产监督管理、数字化发展、消防救援等部门和机构，应当按照各自职责做好城市更新相关工作。
行动与明示依据核对
-/
def check_cf8fad24ff9a_5 : Rule := ⟨"自然资源、发展改革、财政、生态环境、水利、文体广旅、司法行政、应急管理、审计、国有资产监督管理、数字化发展、消防救援等部门和机构，", .reference, "按照各自职责", "做好城市更新相关工作"⟩
theorem rule_cf8fad24ff9a_5 (e : Evidence) :
    review check_cf8fad24ff9a_5 e = .met ↔ fulfilled check_cf8fad24ff9a_5 e :=
  met_iff check_cf8fad24ff9a_5 e
example : tests check_cf8fad24ff9a_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十六条（节选）　因能源、交通、水利、通信等基础设施建设和地质勘探等其他生产建设活动临时占用戈壁，造成戈壁生态功能破坏的，建设单位应当依法履行修复责任。
行动合法性核对
-/
def check_5fe796f193c5_16 : Rule := ⟨"因能源、交通、水利、通信等基础设施建设和地质勘探等其他生产建设活动临时占用戈壁，造成戈壁生态功能破坏的，建设单位", .lawful, "依法", "履行修复责任"⟩
theorem rule_5fe796f193c5_16 (e : Evidence) :
    review check_5fe796f193c5_16 e = .met ↔ fulfilled check_5fe796f193c5_16 e :=
  met_iff check_5fe796f193c5_16 e
example : tests check_5fe796f193c5_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第八条（节选）　机关、团体、企事业单位、其他组织和公民应当积极支持和参与文明行为促进工作。
办理程度核对
-/
def check_6dfdd79723ff_8 : Rule := ⟨"机关、团体、企事业单位、其他组织和公民", .quality, "积极", "支持和参与文明行为促进工作"⟩
theorem rule_6dfdd79723ff_8 (e : Evidence) :
    review check_6dfdd79723ff_8 e = .met ↔ fulfilled check_6dfdd79723ff_8 e :=
  met_iff check_6dfdd79723ff_8 e
example : tests check_6dfdd79723ff_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十条（节选）　广播、电视、报刊等媒体应当积极宣传文明行为和文明行为促进工作，
办理程度核对
-/
def check_6dfdd79723ff_10 : Rule := ⟨"广播、电视、报刊等媒体", .quality, "积极", "宣传文明行为和文明行为促进工作"⟩
theorem rule_6dfdd79723ff_10 (e : Evidence) :
    review check_6dfdd79723ff_10 e = .met ↔ fulfilled check_6dfdd79723ff_10 e :=
  met_iff check_6dfdd79723ff_10 e
example : tests check_6dfdd79723ff_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三十三条（节选）　市、区（县）人民政府应当合理制定、调整城镇供水价格，
办理程度核对
-/
def check_e74a124d20f1_33 : Rule := ⟨"市、区（县）人民政府", .quality, "合理", "制定、调整城镇供水价格"⟩
theorem rule_e74a124d20f1_33 (e : Evidence) :
    review check_e74a124d20f1_33 e = .met ↔ fulfilled check_e74a124d20f1_33 e :=
  met_iff check_e74a124d20f1_33 e
example : tests check_e74a124d20f1_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
