import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第十八条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_bb2df585d2b3_18 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_bb2df585d2b3_18 (e : Evidence) :
    review check_bb2df585d2b3_18 e = .missing ↔ gap check_bb2df585d2b3_18 e :=
  gap_iff check_bb2df585d2b3_18 e
example : tests check_bb2df585d2b3_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十一条（节选）　市、县（区）人民政府应当结合实际情况，采取有效措施，
结合特定情况办理
-/
def check_a45f5beba1f6_21 : Rule := ⟨"市、县（区）人民政府", .consider, "结合实际情况", "采取有效措施"⟩
theorem rule_a45f5beba1f6_21 (e : Evidence) :
    review check_a45f5beba1f6_21 e = .missing ↔ gap check_a45f5beba1f6_21 e :=
  gap_iff check_a45f5beba1f6_21 e
example : tests check_a45f5beba1f6_21 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第四条（节选）　市、县（区）人民政府应当根据本行政区域经济社会发展实际以及自然生态环境状况和水质、水量等水资源条件，统筹规划饮用水水源地，
根据实际情况办理
-/
def check_0c2142efe1a9_4 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据本行政区域经济社会发展实际以及自然生态环境状况和水质、水量等水资源条件", "统筹规划饮用水水源地"⟩
theorem rule_0c2142efe1a9_4 (e : Evidence) :
    review check_0c2142efe1a9_4 e = .missing ↔ gap check_0c2142efe1a9_4 e :=
  gap_iff check_0c2142efe1a9_4 e
example : tests check_0c2142efe1a9_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第五条（节选）　市、县（区）人民政府应当依照有关法律法规和国家技术规范，提出饮用水水源一级保护区、二级保护区和准保护区划定方案。
依明示要求办理
-/
def check_0c2142efe1a9_5 : Rule := ⟨"市、县（区）人民政府", .instruction, "依照有关法律法规和国家技术规范", "提出饮用水水源一级保护区、二级保护区和准保护区划定方案"⟩
theorem rule_0c2142efe1a9_5 (e : Evidence) :
    review check_0c2142efe1a9_5 e = .missing ↔ gap check_0c2142efe1a9_5 e :=
  gap_iff check_0c2142efe1a9_5 e
example : tests check_0c2142efe1a9_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第六条（节选）　湘江干流及其主要支流饮用水水源地和其他县级以上城市饮用水水源地，在饮用水水源一级保护区、二级保护区和准保护区外，应当根据饮用水水源保护的需要，划定一定范围的饮用水水源涵养区。
根据实际情况办理
-/
def check_0c2142efe1a9_6 : Rule := ⟨"湘江干流及其主要支流饮用水水源地和其他县级以上城市饮用水水源地，在饮用水水源一级保护区、二级保护区和准保护区外，", .circumstance, "根据饮用水水源保护的需要", "划定一定范围的饮用水水源涵养区"⟩
theorem rule_0c2142efe1a9_6 (e : Evidence) :
    review check_0c2142efe1a9_6 e = .missing ↔ gap check_0c2142efe1a9_6 e :=
  gap_iff check_0c2142efe1a9_6 e
example : tests check_0c2142efe1a9_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
