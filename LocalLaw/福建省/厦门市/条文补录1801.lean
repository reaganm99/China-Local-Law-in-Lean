import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五条（节选）　市、区市容环境卫生行政主管部门应当根据本市市容环境卫生事业发展需要，组织编制市容环境卫生专项规划，
根据实际情况办理
-/
def check_d60bbb56fa37_5 : Rule := ⟨"市、区市容环境卫生行政主管部门", .circumstance, "根据本市市容环境卫生事业发展需要", "组织编制市容环境卫生专项规划"⟩
theorem rule_d60bbb56fa37_5 (e : Evidence) :
    review check_d60bbb56fa37_5 e = .missing ↔ gap check_d60bbb56fa37_5 e :=
  gap_iff check_d60bbb56fa37_5 e
example : tests check_d60bbb56fa37_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第二十条（节选）　市、区人民政府应当根据社会经济发展水平，制定有关鼓励保障对象就业的政策，
根据实际情况办理
-/
def check_1ae0a8d58382_20 : Rule := ⟨"市、区人民政府", .circumstance, "根据社会经济发展水平", "制定有关鼓励保障对象就业的政策"⟩
theorem rule_1ae0a8d58382_20 (e : Evidence) :
    review check_1ae0a8d58382_20 e = .missing ↔ gap check_1ae0a8d58382_20 e :=
  gap_iff check_1ae0a8d58382_20 e
example : tests check_1ae0a8d58382_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十八条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，建设相应的综合利用和无害化处理、污染防治设施并保障其正常运行。
根据实际情况办理
-/
def check_993539fdd7ec_38 : Rule := ⟨"畜禽养殖场", .circumstance, "根据养殖规模和污染防治需要", "建设相应的综合利用和无害化处理、污染防治设施并保障其正常运行"⟩
theorem rule_993539fdd7ec_38 (e : Evidence) :
    review check_993539fdd7ec_38 e = .missing ↔ gap check_993539fdd7ec_38 e :=
  gap_iff check_993539fdd7ec_38 e
example : tests check_993539fdd7ec_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第九条（节选）　市、区人民政府应当结合实际情况，制定节能考核指标体系。
结合特定情况办理
-/
def check_ea9fad361c4a_9 : Rule := ⟨"市、区人民政府", .consider, "结合实际情况", "制定节能考核指标体系"⟩
theorem rule_ea9fad361c4a_9 (e : Evidence) :
    review check_ea9fad361c4a_9 e = .missing ↔ gap check_ea9fad361c4a_9 e :=
  gap_iff check_ea9fad361c4a_9 e
example : tests check_ea9fad361c4a_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
