import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草、调研工作，
行动时效性核对
-/
def check_b6c931c2d55c_20 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草、调研工作"⟩
theorem rule_b6c931c2d55c_20 (e : Evidence) :
    review check_b6c931c2d55c_20 e = .met ↔ fulfilled check_b6c931c2d55c_20 e :=
  met_iff check_b6c931c2d55c_20 e
example : tests check_b6c931c2d55c_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十一条（节选）　中介服务机构及其从业人员应当依法开展中介服务活动，
行动合法性核对
-/
def check_d8e580e6f49d_21 : Rule := ⟨"中介服务机构及其从业人员", .lawful, "依法", "开展中介服务活动"⟩
theorem rule_d8e580e6f49d_21 (e : Evidence) :
    review check_d8e580e6f49d_21 e = .met ↔ fulfilled check_d8e580e6f49d_21 e :=
  met_iff check_d8e580e6f49d_21 e
example : tests check_d8e580e6f49d_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十四条（节选）　城市公园应当有效利用边角地、闲置地，
办理程度核对
-/
def check_861956b7227f_14 : Rule := ⟨"城市公园", .quality, "有效", "利用边角地、闲置地"⟩
theorem rule_861956b7227f_14 (e : Evidence) :
    review check_861956b7227f_14 e = .met ↔ fulfilled check_861956b7227f_14 e :=
  met_iff check_861956b7227f_14 e
example : tests check_861956b7227f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第十九条（节选）　知识产权行政部门应当依据职责引导皇泽寺和千佛崖摩崖造像的文化品牌建设，
行动与明示依据核对
-/
def check_c754e6bd564d_19 : Rule := ⟨"知识产权行政部门", .reference, "依据职责", "引导皇泽寺和千佛崖摩崖造像的文化品牌建设"⟩
theorem rule_c754e6bd564d_19 (e : Evidence) :
    review check_c754e6bd564d_19 e = .met ↔ fulfilled check_c754e6bd564d_19 e :=
  met_iff check_c754e6bd564d_19 e
example : tests check_c754e6bd564d_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
