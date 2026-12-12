import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与法规草案的起草调研工作；
行动时效性核对
-/
def check_1085f4ddfce7_41 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与法规草案的起草调研工作"⟩
theorem rule_1085f4ddfce7_41 (e : Evidence) :
    review check_1085f4ddfce7_41 e = .met ↔ fulfilled check_1085f4ddfce7_41 e :=
  met_iff check_1085f4ddfce7_41 e
example : tests check_1085f4ddfce7_41 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十六条（节选）　农村村民住房建设应当依法办理规划许可、用地审批手续；
行动合法性核对
-/
def check_200235256754_16 : Rule := ⟨"农村村民住房建设", .lawful, "依法", "办理规划许可、用地审批手续"⟩
theorem rule_200235256754_16 (e : Evidence) :
    review check_200235256754_16 e = .met ↔ fulfilled check_200235256754_16 e :=
  met_iff check_200235256754_16 e
example : tests check_200235256754_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第六条（节选）　国家机关、企事业单位、社会团体、其他组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_5c08062ae83b_6 : Rule := ⟨"国家机关、企事业单位、社会团体、其他组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_5c08062ae83b_6 (e : Evidence) :
    review check_5c08062ae83b_6 e = .met ↔ fulfilled check_5c08062ae83b_6 e :=
  met_iff check_5c08062ae83b_6 e
example : tests check_5c08062ae83b_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第十八条（节选）　遇有森林高火险天气，市、县（市、区）人民政府应当适时组织实施人工影响天气作业，
行动时效性核对
-/
def check_87b13c36a89b_18 : Rule := ⟨"遇有森林高火险天气，市、县（市、区）人民政府", .timing, "适时", "组织实施人工影响天气作业"⟩
theorem rule_87b13c36a89b_18 (e : Evidence) :
    review check_87b13c36a89b_18 e = .met ↔ fulfilled check_87b13c36a89b_18 e :=
  met_iff check_87b13c36a89b_18 e
example : tests check_87b13c36a89b_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
