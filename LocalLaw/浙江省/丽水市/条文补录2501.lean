import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第八条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_e412f7978218_8 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_e412f7978218_8 (e : Evidence) :
    review check_e412f7978218_8 e = .met ↔ fulfilled check_e412f7978218_8 e :=
  met_iff check_e412f7978218_8 e
example : tests check_e412f7978218_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第二十四条（节选）　市、县（市）文物行政主管部门应当积极组织大窑龙泉窑遗址的综合研究，
办理程度核对
-/
def check_81adc6cd3826_24 : Rule := ⟨"市、县（市）文物行政主管部门", .quality, "积极", "组织大窑龙泉窑遗址的综合研究"⟩
theorem rule_81adc6cd3826_24 (e : Evidence) :
    review check_81adc6cd3826_24 e = .met ↔ fulfilled check_81adc6cd3826_24 e :=
  met_iff check_81adc6cd3826_24 e
example : tests check_81adc6cd3826_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第十六条（节选）　市、县（市、区）人民政府应当依法将饮用水水源保护区范围内的林地纳入公益林管理。
行动合法性核对
-/
def check_e73df4ca2105_16 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "将饮用水水源保护区范围内的林地纳入公益林管理"⟩
theorem rule_e73df4ca2105_16 (e : Evidence) :
    review check_e73df4ca2105_16 e = .met ↔ fulfilled check_e73df4ca2105_16 e :=
  met_iff check_e73df4ca2105_16 e
example : tests check_e73df4ca2105_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
