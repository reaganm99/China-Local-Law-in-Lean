import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三十七条（节选）　机动车辆停放服务费、机动车辆场地占用费的收取标准应当在物业服务区域内公示。
在字限定与同案行为核对
-/
def check_6e1c84881818_37 : Rule :=
  ⟨"机动车辆停放服务费、机动车辆场地占用费的收取标准", false, .setting, "物业服务区域内", "公示", ""⟩
theorem rule_6e1c84881818_37 (e : Evidence) :
    review check_6e1c84881818_37 e = .matched ↔ confirmed check_6e1c84881818_37 e :=
  matched_iff check_6e1c84881818_37 e
example : tests check_6e1c84881818_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第十一条（节选）　市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会或者十名以上代表联名，可以向市人民代表大会提出法规案。
向字限定与同案行为核对
-/
def check_38e1a8e9af7a_11 : Rule :=
  ⟨"市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会或者十名以上代表联名，", true, .toward, "市人民代表大会", "提出", "法规案"⟩
theorem rule_38e1a8e9af7a_11 (e : Evidence) :
    review check_38e1a8e9af7a_11 e = .matched ↔ confirmed check_38e1a8e9af7a_11 e :=
  matched_iff check_38e1a8e9af7a_11 e
example : tests check_38e1a8e9af7a_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十四条（节选）　常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_38e1a8e9af7a_64 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_38e1a8e9af7a_64 (e : Evidence) :
    review check_38e1a8e9af7a_64 e = .matched ↔ confirmed check_38e1a8e9af7a_64 e :=
  matched_iff check_38e1a8e9af7a_64 e
example : tests check_38e1a8e9af7a_64 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
