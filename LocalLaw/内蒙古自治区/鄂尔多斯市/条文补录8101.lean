import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十二条（节选）　有关的专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_9a8ce6c14dde_32 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_9a8ce6c14dde_32 (e : Evidence) :
    review check_9a8ce6c14dde_32 e = .matched ↔ confirmed check_9a8ce6c14dde_32 e :=
  matched_iff check_9a8ce6c14dde_32 e
example : tests check_9a8ce6c14dde_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第六十九条（节选）　常务委员会法制工作机构可以对地方性法规中有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_9a8ce6c14dde_69 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规中有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_9a8ce6c14dde_69 (e : Evidence) :
    review check_9a8ce6c14dde_69 e = .matched ↔ confirmed check_9a8ce6c14dde_69 e :=
  matched_iff check_9a8ce6c14dde_69 e
example : tests check_9a8ce6c14dde_69 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第九条（节选）　市、旗区人民政府应当在本级财政预算中安排资金支持智能网联汽车产业发展，
在字限定与同案行为核对
-/
def check_f34818534d4b_9 : Rule :=
  ⟨"市、旗区人民政府", false, .setting, "本级财政预算中", "安排", "资金支持智能网联汽车产业发展"⟩
theorem rule_f34818534d4b_9 (e : Evidence) :
    review check_f34818534d4b_9 e = .matched ↔ confirmed check_f34818534d4b_9 e :=
  matched_iff check_f34818534d4b_9 e
example : tests check_f34818534d4b_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十四条（节选）　市、旗区人民政府水行政主管部门应当对纳入取水许可管理的取用水户、集中供水和公共供水管网覆盖范围内的规模以上用水户实行计划用水管理。
对字限定与同案行为核对
-/
def check_50b22565abb8_24 : Rule :=
  ⟨"市、旗区人民政府水行政主管部门", false, .regarding, "纳入取水许可管理的取用水户、集中供水和公共供水管网覆盖范围内的规模以上用水户", "实行", "计划用水管理"⟩
theorem rule_50b22565abb8_24 (e : Evidence) :
    review check_50b22565abb8_24 e = .matched ↔ confirmed check_50b22565abb8_24 e :=
  matched_iff check_50b22565abb8_24 e
example : tests check_50b22565abb8_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十一条（节选）　市、有关旗区人民政府农牧主管部门应当对符合规定的阿尔巴斯绒山羊生产经营者给予畜牧良种、农机购置与应用等农牧业政策补贴。
对字限定与同案行为核对
-/
def check_64b1d751ff19_21 : Rule :=
  ⟨"市、有关旗区人民政府农牧主管部门", false, .regarding, "符合规定的阿尔巴斯绒山羊生产经营者", "给予", "畜牧良种、农机购置与应用等农牧业政策补贴"⟩
theorem rule_64b1d751ff19_21 (e : Evidence) :
    review check_64b1d751ff19_21 e = .matched ↔ confirmed check_64b1d751ff19_21 e :=
  matched_iff check_64b1d751ff19_21 e
example : tests check_64b1d751ff19_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
