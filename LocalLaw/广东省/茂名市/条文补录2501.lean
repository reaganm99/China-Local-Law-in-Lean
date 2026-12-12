import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十一条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_ef6133525b40_21 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_ef6133525b40_21 (e : Evidence) :
    review check_ef6133525b40_21 e = .met ↔ fulfilled check_ef6133525b40_21 e :=
  met_iff check_ef6133525b40_21 e
example : tests check_ef6133525b40_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十八条（节选）　市、化州市林业主管部门应当依法将符合条件的化州柚纳入古树名木保护目录，
行动合法性核对
-/
def check_b07f33457eb2_18 : Rule := ⟨"市、化州市林业主管部门", .lawful, "依法", "将符合条件的化州柚纳入古树名木保护目录"⟩
theorem rule_b07f33457eb2_18 (e : Evidence) :
    review check_b07f33457eb2_18 e = .met ↔ fulfilled check_b07f33457eb2_18 e :=
  met_iff check_b07f33457eb2_18 e
example : tests check_b07f33457eb2_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十二条（节选）　市、区（县级市）人民政府应当依法推进村庄闲置宅基地的整治，
行动合法性核对
-/
def check_666a5303770d_42 : Rule := ⟨"市、区（县级市）人民政府", .lawful, "依法", "推进村庄闲置宅基地的整治"⟩
theorem rule_666a5303770d_42 (e : Evidence) :
    review check_666a5303770d_42 e = .met ↔ fulfilled check_666a5303770d_42 e :=
  met_iff check_666a5303770d_42 e
example : tests check_666a5303770d_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第四条（节选）　镇人民政府、街道办事处应当按照职责落实畜禽养殖污染防治工作。
行动与明示依据核对
-/
def check_4f70fd66c3ac_4 : Rule := ⟨"镇人民政府、街道办事处", .reference, "按照职责", "落实畜禽养殖污染防治工作"⟩
theorem rule_4f70fd66c3ac_4 (e : Evidence) :
    review check_4f70fd66c3ac_4 e = .met ↔ fulfilled check_4f70fd66c3ac_4 e :=
  met_iff check_4f70fd66c3ac_4 e
example : tests check_4f70fd66c3ac_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
