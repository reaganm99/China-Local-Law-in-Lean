import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十七条（节选）　市、县（市、区）林长应当根据区域森林资源保护发展需要，建立跨区域协同发展工作机制，
根据实际情况办理
-/
def check_76674ea6bbe2_17 : Rule := ⟨"市、县（市、区）林长", .circumstance, "根据区域森林资源保护发展需要", "建立跨区域协同发展工作机制"⟩
theorem rule_76674ea6bbe2_17 (e : Evidence) :
    review check_76674ea6bbe2_17 e = .missing ↔ gap check_76674ea6bbe2_17 e :=
  gap_iff check_76674ea6bbe2_17 e
example : tests check_76674ea6bbe2_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第十二条（节选）　县人民政府应当依据保护规划，组织编制历史文化街区保护等规划，
依明示要求办理
-/
def check_2a2e8e301f15_12 : Rule := ⟨"县人民政府", .instruction, "依据保护规划", "组织编制历史文化街区保护等规划"⟩
theorem rule_2a2e8e301f15_12 (e : Evidence) :
    review check_2a2e8e301f15_12 e = .missing ↔ gap check_2a2e8e301f15_12 e :=
  gap_iff check_2a2e8e301f15_12 e
example : tests check_2a2e8e301f15_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十六条（节选）　县人民政府水行政主管部门应当根据本行政区域水土保持的特点和全国、全省水土保持监测网络布局的要求，合理设置水土保持监测站点，
依明示要求办理
-/
def check_02ca895d971c_26 : Rule := ⟨"县人民政府水行政主管部门", .instruction, "根据本行政区域水土保持的特点和全国、全省水土保持监测网络布局的要求", "合理设置水土保持监测站点"⟩
theorem rule_02ca895d971c_26 (e : Evidence) :
    review check_02ca895d971c_26 e = .missing ↔ gap check_02ca895d971c_26 e :=
  gap_iff check_02ca895d971c_26 e
example : tests check_02ca895d971c_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
