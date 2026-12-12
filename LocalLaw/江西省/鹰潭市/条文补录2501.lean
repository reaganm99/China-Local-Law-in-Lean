import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十八条（节选）　市、区（市）人民政府应当积极推动农业农村信息基础设施升级、完善，
办理程度核对
-/
def check_bc6261e59dc5_28 : Rule := ⟨"市、区（市）人民政府", .quality, "积极", "推动农业农村信息基础设施升级、完善"⟩
theorem rule_bc6261e59dc5_28 (e : Evidence) :
    review check_bc6261e59dc5_28 e = .met ↔ fulfilled check_bc6261e59dc5_28 e :=
  met_iff check_bc6261e59dc5_28 e
example : tests check_bc6261e59dc5_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第九条（节选）　审查机构应当按照海绵城市相关技术标准对海绵城市设计内容进行审查，
行动与明示依据核对
-/
def check_d0f5bd8db979_9 : Rule := ⟨"审查机构", .reference, "按照海绵城市相关技术标准", "对海绵城市设计内容进行审查"⟩
theorem rule_d0f5bd8db979_9 (e : Evidence) :
    review check_d0f5bd8db979_9 e = .met ↔ fulfilled check_d0f5bd8db979_9 e :=
  met_iff check_d0f5bd8db979_9 e
example : tests check_d0f5bd8db979_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_ac889c8e4b5b_14 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_ac889c8e4b5b_14 (e : Evidence) :
    review check_ac889c8e4b5b_14 e = .met ↔ fulfilled check_ac889c8e4b5b_14 e :=
  met_iff check_ac889c8e4b5b_14 e
example : tests check_ac889c8e4b5b_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
