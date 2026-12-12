import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第六条（节选）　工会、共青团、妇联、残联等团体应当根据各自职能和特点，组织开展相关人群参与全民健身活动，
根据实际情况办理
-/
def check_c77e3f17aa62_6 : Rule := ⟨"工会、共青团、妇联、残联等团体", .circumstance, "根据各自职能和特点", "组织开展相关人群参与全民健身活动"⟩
theorem rule_c77e3f17aa62_6 (e : Evidence) :
    review check_c77e3f17aa62_6 e = .missing ↔ gap check_c77e3f17aa62_6 e :=
  gap_iff check_c77e3f17aa62_6 e
example : tests check_c77e3f17aa62_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十二条（节选）　市、县（市）人民政府及其行政主管部门应当根据产业准入清单的要求，严格建设项目审批，
依明示要求办理
-/
def check_0373655375c3_32 : Rule := ⟨"市、县（市）人民政府及其行政主管部门", .instruction, "根据产业准入清单的要求", "严格建设项目审批"⟩
theorem rule_0373655375c3_32 (e : Evidence) :
    review check_0373655375c3_32 e = .missing ↔ gap check_0373655375c3_32 e :=
  gap_iff check_0373655375c3_32 e
example : tests check_0373655375c3_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据本省清洁能源发展规划和燃煤总量控制计划，制定实施方案并组织实施，
依明示要求办理
-/
def check_baec4ad0fda2_14 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据本省清洁能源发展规划和燃煤总量控制计划", "制定实施方案并组织实施"⟩
theorem rule_baec4ad0fda2_14 (e : Evidence) :
    review check_baec4ad0fda2_14 e = .missing ↔ gap check_baec4ad0fda2_14 e :=
  gap_iff check_baec4ad0fda2_14 e
example : tests check_baec4ad0fda2_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十八条（节选）　未建立湿地自然保护区、湿地公园等保护方式的湿地，市、县（市、区）人民政府应当根据湿地实际情况，采取必要的政策、管理和技术措施，
根据实际情况办理
-/
def check_fa2fa2b150d9_18 : Rule := ⟨"未建立湿地自然保护区、湿地公园等保护方式的湿地，市、县（市、区）人民政府", .circumstance, "根据湿地实际情况", "采取必要的政策、管理和技术措施"⟩
theorem rule_fa2fa2b150d9_18 (e : Evidence) :
    review check_fa2fa2b150d9_18 e = .missing ↔ gap check_fa2fa2b150d9_18 e :=
  gap_iff check_fa2fa2b150d9_18 e
example : tests check_fa2fa2b150d9_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
