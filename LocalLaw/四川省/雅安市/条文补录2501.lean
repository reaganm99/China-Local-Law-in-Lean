import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十二条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_6a796ffe9ec2_22 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_6a796ffe9ec2_22 (e : Evidence) :
    review check_6a796ffe9ec2_22 e = .met ↔ fulfilled check_6a796ffe9ec2_22 e :=
  met_iff check_6a796ffe9ec2_22 e
example : tests check_6a796ffe9ec2_22 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第七条（节选）　单位和个人应当积极参加自然灾害应急避险培训和演练。
办理程度核对
-/
def check_fadea460627b_7 : Rule := ⟨"单位和个人", .quality, "积极", "参加自然灾害应急避险培训和演练"⟩
theorem rule_fadea460627b_7 (e : Evidence) :
    review check_fadea460627b_7 e = .met ↔ fulfilled check_fadea460627b_7 e :=
  met_iff check_fadea460627b_7 e
example : tests check_fadea460627b_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十八条（节选）　在建水电站应当严格实行生态流量泄放设施与主体工程同时设计、同时施工、同时运行，
办理程度核对
-/
def check_8eb83104e554_48 : Rule := ⟨"在建水电站", .quality, "严格", "实行生态流量泄放设施与主体工程同时设计、同时施工、同时运行"⟩
theorem rule_8eb83104e554_48 (e : Evidence) :
    review check_8eb83104e554_48 e = .met ↔ fulfilled check_8eb83104e554_48 e :=
  met_iff check_8eb83104e554_48 e
example : tests check_8eb83104e554_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
