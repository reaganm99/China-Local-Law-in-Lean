import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十三条（节选）　农村供水工程建设跨行政区域和需要跨越穿越铁路、公路、电力、电信、燃气等设施时，应当依法办理有关手续，
行动合法性核对
-/
def check_30ee02ec2b22_13 : Rule := ⟨"农村供水工程建设跨行政区域和需要跨越穿越铁路、公路、电力、电信、燃气等设施时，", .lawful, "依法", "办理有关手续"⟩
theorem rule_30ee02ec2b22_13 (e : Evidence) :
    review check_30ee02ec2b22_13 e = .met ↔ fulfilled check_30ee02ec2b22_13 e :=
  met_iff check_30ee02ec2b22_13 e
example : tests check_30ee02ec2b22_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门和社会团体、学校、新闻媒体等单位，应当积极开展大气污染防治法律法规、科普知识宣传教育，
办理程度核对
-/
def check_dec71b6852e1_8 : Rule := ⟨"市、县（区）人民政府及其有关部门和社会团体、学校、新闻媒体等单位，", .quality, "积极", "开展大气污染防治法律法规、科普知识宣传教育"⟩
theorem rule_dec71b6852e1_8 (e : Evidence) :
    review check_dec71b6852e1_8 e = .met ↔ fulfilled check_dec71b6852e1_8 e :=
  met_iff check_dec71b6852e1_8 e
example : tests check_dec71b6852e1_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第六条（节选）　公民应当积极参与文明行为促进工作，
办理程度核对
-/
def check_a28afd057b94_6 : Rule := ⟨"公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_a28afd057b94_6 (e : Evidence) :
    review check_a28afd057b94_6 e = .met ↔ fulfilled check_a28afd057b94_6 e :=
  met_iff check_a28afd057b94_6 e
example : tests check_a28afd057b94_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十二条（节选）　利用停车场开展经营活动的，经营管理者应当依法办理营业执照、税务等相关手续。
行动合法性核对
-/
def check_81c89f070323_22 : Rule := ⟨"利用停车场开展经营活动的，经营管理者", .lawful, "依法", "办理营业执照、税务等相关手续"⟩
theorem rule_81c89f070323_22 (e : Evidence) :
    review check_81c89f070323_22 e = .met ↔ fulfilled check_81c89f070323_22 e :=
  met_iff check_81c89f070323_22 e
example : tests check_81c89f070323_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
