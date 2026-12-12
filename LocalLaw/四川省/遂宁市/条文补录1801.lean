import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十四条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_2b25cd94db11_24 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_2b25cd94db11_24 (e : Evidence) :
    review check_2b25cd94db11_24 e = .missing ↔ gap check_2b25cd94db11_24 e :=
  gap_iff check_2b25cd94db11_24 e
example : tests check_2b25cd94db11_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第九条（节选）　市、县（区）人民政府和市人民政府派出机构应当按照海绵城市专项规划和海绵城市建设规范的要求，统筹推进新老城区海绵城市建设和管理，
依明示要求办理
-/
def check_7a4e2b8569ae_9 : Rule := ⟨"市、县（区）人民政府和市人民政府派出机构", .instruction, "按照海绵城市专项规划和海绵城市建设规范的要求", "统筹推进新老城区海绵城市建设和管理"⟩
theorem rule_7a4e2b8569ae_9 (e : Evidence) :
    review check_7a4e2b8569ae_9 e = .missing ↔ gap check_7a4e2b8569ae_9 e :=
  gap_iff check_7a4e2b8569ae_9 e
example : tests check_7a4e2b8569ae_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十三条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_5414b83900be_23 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_5414b83900be_23 (e : Evidence) :
    review check_5414b83900be_23 e = .missing ↔ gap check_5414b83900be_23 e :=
  gap_iff check_5414b83900be_23 e
example : tests check_5414b83900be_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十一条（节选）　市、县（市、区）人民政府应当按照当地水功能区划和国家相关技术规范标准及防护要求，分级划定集中式饮用水水源保护区。
依明示要求办理
-/
def check_8b097fe53623_11 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照当地水功能区划和国家相关技术规范标准及防护要求", "分级划定集中式饮用水水源保护区"⟩
theorem rule_8b097fe53623_11 (e : Evidence) :
    review check_8b097fe53623_11 e = .missing ↔ gap check_8b097fe53623_11 e :=
  gap_iff check_8b097fe53623_11 e
example : tests check_8b097fe53623_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
