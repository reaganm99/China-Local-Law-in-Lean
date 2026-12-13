import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十六条（节选）　常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_832ca0ef4d41_76 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_832ca0ef4d41_76 (e : Evidence) :
    review check_832ca0ef4d41_76 e = .matched ↔ confirmed check_832ca0ef4d41_76 e :=
  matched_iff check_832ca0ef4d41_76 e
example : tests check_832ca0ef4d41_76 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十六条（节选）　市、县（市、区）人民政府环境卫生主管部门应当与相关主管部门建立执法联动机制，
与字限定与同案行为核对
-/
def check_fd6de7a768f1_26 : Rule :=
  ⟨"市、县（市、区）人民政府环境卫生主管部门", false, .withParty, "相关主管部门", "建立", "执法联动机制"⟩
theorem rule_fd6de7a768f1_26 (e : Evidence) :
    review check_fd6de7a768f1_26 e = .matched ↔ confirmed check_fd6de7a768f1_26 e :=
  matched_iff check_fd6de7a768f1_26 e
example : tests check_fd6de7a768f1_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十七条（节选）　市场监督管理部门和生态环境主管部门应当对机动车、非道路移动机械排放检验机构的排放检验情况进行监督检查。
对字限定与同案行为核对
-/
def check_d442be7e0010_37 : Rule :=
  ⟨"市场监督管理部门和生态环境主管部门", false, .regarding, "机动车、非道路移动机械排放检验机构的排放检验情况", "进行", "监督检查"⟩
theorem rule_d442be7e0010_37 (e : Evidence) :
    review check_d442be7e0010_37 e = .matched ↔ confirmed check_d442be7e0010_37 e :=
  matched_iff check_d442be7e0010_37 e
example : tests check_d442be7e0010_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
