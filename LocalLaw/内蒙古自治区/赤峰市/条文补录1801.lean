import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十二条（节选）　市、旗县区人民政府及其有关部门应当按照国家有关规定，建立健全信用修复制度，
依明示要求办理
-/
def check_f5e52353b555_12 : Rule := ⟨"市、旗县区人民政府及其有关部门", .instruction, "按照国家有关规定", "建立健全信用修复制度"⟩
theorem rule_f5e52353b555_12 (e : Evidence) :
    review check_f5e52353b555_12 e = .missing ↔ gap check_f5e52353b555_12 e :=
  gap_iff check_f5e52353b555_12 e
example : tests check_f5e52353b555_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第十三条（节选）　旗县区人民政府应当结合各自实际，制定本行政区域农村牧区生活垃圾分类处理方案，
结合特定情况办理
-/
def check_8447f03c27c9_13 : Rule := ⟨"旗县区人民政府", .consider, "结合各自实际", "制定本行政区域农村牧区生活垃圾分类处理方案"⟩
theorem rule_8447f03c27c9_13 (e : Evidence) :
    review check_8447f03c27c9_13 e = .missing ↔ gap check_8447f03c27c9_13 e :=
  gap_iff check_8447f03c27c9_13 e
example : tests check_8447f03c27c9_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十二条（节选）　市、旗县区人民政府应当根据农村牧区不同区位条件、村庄人口聚集程度、污水产生规模，合理确定农村牧区生活污水处理模式。
根据实际情况办理
-/
def check_8447f03c27c9_22 : Rule := ⟨"市、旗县区人民政府", .circumstance, "根据农村牧区不同区位条件、村庄人口聚集程度、污水产生规模", "合理确定农村牧区生活污水处理模式"⟩
theorem rule_8447f03c27c9_22 (e : Evidence) :
    review check_8447f03c27c9_22 e = .missing ↔ gap check_8447f03c27c9_22 e :=
  gap_iff check_8447f03c27c9_22 e
example : tests check_8447f03c27c9_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第十七条（节选）　市、旗县区人民政府应当根据地下水保护需要，采取改善生态环境、涵养地下水水源，
根据实际情况办理
-/
def check_793c0398bb33_17 : Rule := ⟨"市、旗县区人民政府", .circumstance, "根据地下水保护需要", "采取改善生态环境、涵养地下水水源"⟩
theorem rule_793c0398bb33_17 (e : Evidence) :
    review check_793c0398bb33_17 e = .missing ↔ gap check_793c0398bb33_17 e :=
  gap_iff check_793c0398bb33_17 e
example : tests check_793c0398bb33_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第三十条（节选）　市、长城所在地旗县区人民政府应当根据长城国家文化公园建设规划，推进长城国家文化公园建设，
依明示要求办理
-/
def check_f87695877851_30 : Rule := ⟨"市、长城所在地旗县区人民政府", .instruction, "根据长城国家文化公园建设规划", "推进长城国家文化公园建设"⟩
theorem rule_f87695877851_30 (e : Evidence) :
    review check_f87695877851_30 e = .missing ↔ gap check_f87695877851_30 e :=
  gap_iff check_f87695877851_30 e
example : tests check_f87695877851_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
