import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第四条（节选）　盘州市人民政府应当按照职能职责做好景区的保护、利用和管理工作。
行动与明示依据核对
-/
def check_68ce973a0821_4 : Rule := ⟨"盘州市人民政府", .reference, "按照职能职责", "做好景区的保护、利用和管理工作"⟩
theorem rule_68ce973a0821_4 (e : Evidence) :
    review check_68ce973a0821_4 e = .met ↔ fulfilled check_68ce973a0821_4 e :=
  met_iff check_68ce973a0821_4 e
example : tests check_68ce973a0821_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第六条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_df16c6745c49_6 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_df16c6745c49_6 (e : Evidence) :
    review check_df16c6745c49_6 e = .met ↔ fulfilled check_df16c6745c49_6 e :=
  met_iff check_df16c6745c49_6 e
example : tests check_df16c6745c49_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第八条（节选）　对在水城河保护与管理工作中做出突出贡献的单位和个人，应当依法给予表彰奖励。
行动合法性核对
-/
def check_39885dfe01e3_8 : Rule := ⟨"对在水城河保护与管理工作中做出突出贡献的单位和个人，", .lawful, "依法", "给予表彰奖励"⟩
theorem rule_39885dfe01e3_8 (e : Evidence) :
    review check_39885dfe01e3_8 e = .met ↔ fulfilled check_39885dfe01e3_8 e :=
  met_iff check_39885dfe01e3_8 e
example : tests check_39885dfe01e3_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第四条（节选）　市人民政府有关部门和钟山区人民政府应当按照职能职责做好景区的规划、保护、管理和利用工作。
行动与明示依据核对
-/
def check_d6174c76a2a0_4 : Rule := ⟨"市人民政府有关部门和钟山区人民政府", .reference, "按照职能职责", "做好景区的规划、保护、管理和利用工作"⟩
theorem rule_d6174c76a2a0_4 (e : Evidence) :
    review check_d6174c76a2a0_4 e = .met ↔ fulfilled check_d6174c76a2a0_4 e :=
  met_iff check_d6174c76a2a0_4 e
example : tests check_d6174c76a2a0_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
