import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第十一条（节选）　公园绿地设计和建设应当结合生态环境保护和节约能源的需要，推广应用新技术、新材料、新工艺，
结合特定情况办理
-/
def check_556298360920_11 : Rule := ⟨"公园绿地设计和建设", .consider, "结合生态环境保护和节约能源的需要", "推广应用新技术、新材料、新工艺"⟩
theorem rule_556298360920_11 (e : Evidence) :
    review check_556298360920_11 e = .missing ↔ gap check_556298360920_11 e :=
  gap_iff check_556298360920_11 e
example : tests check_556298360920_11 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第十一条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，建设相应的污染防治配套设施以及综合利用和无害化处理设施并保障其正常运行。
根据实际情况办理
-/
def check_7819ce498627_11 : Rule := ⟨"畜禽养殖场", .circumstance, "根据养殖规模和污染防治需要", "建设相应的污染防治配套设施以及综合利用和无害化处理设施并保障其正常运行"⟩
theorem rule_7819ce498627_11 (e : Evidence) :
    review check_7819ce498627_11 e = .missing ↔ gap check_7819ce498627_11 e :=
  gap_iff check_7819ce498627_11 e
example : tests check_7819ce498627_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据畜禽养殖污染防治需要，推动建立健全畜禽养殖废弃物综合利用和无害化处理社会服务体系。
根据实际情况办理
-/
def check_7819ce498627_14 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据畜禽养殖污染防治需要", "推动建立健全畜禽养殖废弃物综合利用和无害化处理社会服务体系"⟩
theorem rule_7819ce498627_14 (e : Evidence) :
    review check_7819ce498627_14 e = .missing ↔ gap check_7819ce498627_14 e :=
  gap_iff check_7819ce498627_14 e
example : tests check_7819ce498627_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第十五条（节选）　农业农村主管部门应当结合本地实际，推广绿色、生态、清洁的畜禽养殖废弃物综合利用和无害化处理技术和模式。
结合特定情况办理
-/
def check_7819ce498627_15 : Rule := ⟨"农业农村主管部门", .consider, "结合本地实际", "推广绿色、生态、清洁的畜禽养殖废弃物综合利用和无害化处理技术和模式"⟩
theorem rule_7819ce498627_15 (e : Evidence) :
    review check_7819ce498627_15 e = .missing ↔ gap check_7819ce498627_15 e :=
  gap_iff check_7819ce498627_15 e
example : tests check_7819ce498627_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
