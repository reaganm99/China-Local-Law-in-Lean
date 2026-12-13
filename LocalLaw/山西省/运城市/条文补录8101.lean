import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十一条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当对各方面的意见进行收集、整理，
对字限定与同案行为核对
-/
def check_5da7cfe53458_51 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，常务委员会法制工作委员会", false, .regarding, "各方面的意见", "进行", "收集、整理"⟩
theorem rule_5da7cfe53458_51 (e : Evidence) :
    review check_5da7cfe53458_51 e = .matched ↔ confirmed check_5da7cfe53458_51 e :=
  matched_iff check_5da7cfe53458_51 e
example : tests check_5da7cfe53458_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十八条（节选）　市、永济市人民政府农业农村等有关主管部门应当对伍姓湖保护范围周边的农村实施户厕改造，
对字限定与同案行为核对
-/
def check_20af533136c1_18 : Rule :=
  ⟨"市、永济市人民政府农业农村等有关主管部门", false, .regarding, "伍姓湖保护范围周边的农村", "实施", "户厕改造"⟩
theorem rule_20af533136c1_18 (e : Evidence) :
    review check_20af533136c1_18 e = .matched ↔ confirmed check_20af533136c1_18 e :=
  matched_iff check_20af533136c1_18 e
example : tests check_20af533136c1_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十六条（节选）　电梯施工单位应当在交付使用前采取必要措施，
在字限定与同案行为核对
-/
def check_06d3b005f081_16 : Rule :=
  ⟨"电梯施工单位", false, .setting, "交付使用前", "采取", "必要措施"⟩
theorem rule_06d3b005f081_16 (e : Evidence) :
    review check_06d3b005f081_16 e = .matched ↔ confirmed check_06d3b005f081_16 e :=
  matched_iff check_06d3b005f081_16 e
example : tests check_06d3b005f081_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
