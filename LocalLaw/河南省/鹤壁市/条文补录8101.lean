import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十七条（节选）　市、县、区人民政府环境卫生主管部门应当与住房城乡建设等部门建立协调配合机制，
与字限定与同案行为核对
-/
def check_7695cffe7983_17 : Rule :=
  ⟨"市、县、区人民政府环境卫生主管部门", false, .withParty, "住房城乡建设等部门", "建立", "协调配合机制"⟩
theorem rule_7695cffe7983_17 (e : Evidence) :
    review check_7695cffe7983_17 e = .matched ↔ confirmed check_7695cffe7983_17 e :=
  matched_iff check_7695cffe7983_17 e
example : tests check_7695cffe7983_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十四条（节选）　市、卫河流域县级人民政府及其有关部门应当与毗邻的同级人民政府及其有关部门建立健全卫河流域生态环境、水资源、水文、气象、水灾害等监测网络体系和信息共享系统，
与字限定与同案行为核对
-/
def check_856b8d6d6417_14 : Rule :=
  ⟨"市、卫河流域县级人民政府及其有关部门", false, .withParty, "毗邻的同级人民政府及其有关部门", "建立", "健全卫河流域生态环境、水资源、水文、气象、水灾害等监测网络体系和信息共享系统"⟩
theorem rule_856b8d6d6417_14 (e : Evidence) :
    review check_856b8d6d6417_14 e = .matched ↔ confirmed check_856b8d6d6417_14 e :=
  matched_iff check_856b8d6d6417_14 e
example : tests check_856b8d6d6417_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十八条（节选）　市、卫河流域县级人民代表大会常务委员会应当与安阳市、新乡市、焦作市、濮阳市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_856b8d6d6417_18 : Rule :=
  ⟨"市、卫河流域县级人民代表大会常务委员会", false, .withParty, "安阳市、新乡市、焦作市、濮阳市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_856b8d6d6417_18 (e : Evidence) :
    review check_856b8d6d6417_18 e = .matched ↔ confirmed check_856b8d6d6417_18 e :=
  matched_iff check_856b8d6d6417_18 e
example : tests check_856b8d6d6417_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十九条（节选）　市、卫河流域县级人民政府应当与毗邻的同级人民政府共同加强卫河流域文化遗产保护工作，
与字限定与同案行为核对
-/
def check_856b8d6d6417_19 : Rule :=
  ⟨"市、卫河流域县级人民政府", false, .withParty, "毗邻的同级人民政府", "共同", "加强卫河流域文化遗产保护工作"⟩
theorem rule_856b8d6d6417_19 (e : Evidence) :
    review check_856b8d6d6417_19 e = .matched ↔ confirmed check_856b8d6d6417_19 e :=
  matched_iff check_856b8d6d6417_19 e
example : tests check_856b8d6d6417_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第二十条（节选）　十名以上的代表联名，可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_5839faa4836e_20 : Rule :=
  ⟨"十名以上的代表联名，", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_5839faa4836e_20 (e : Evidence) :
    review check_5839faa4836e_20 e = .matched ↔ confirmed check_5839faa4836e_20 e :=
  matched_iff check_5839faa4836e_20 e
example : tests check_5839faa4836e_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十七条（节选）　市人民代表大会常务委员会法制工作委员会可以对有关地方性法规具体问题的书面请示、询问进行研究，
对字限定与同案行为核对
-/
def check_5839faa4836e_57 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "有关地方性法规具体问题的书面请示、询问", "进行", "研究"⟩
theorem rule_5839faa4836e_57 (e : Evidence) :
    review check_5839faa4836e_57 e = .matched ↔ confirmed check_5839faa4836e_57 e :=
  matched_iff check_5839faa4836e_57 e
example : tests check_5839faa4836e_57 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
