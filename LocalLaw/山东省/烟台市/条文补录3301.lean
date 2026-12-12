import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第二条（节选）　军用、警用、应急救援等特种犬只，动物园、科研机构等饲养的特定用途犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_65ac9a69cffc_2 : Rule := ⟨"军用、警用、应急救援等特种犬只，动物园、科研机构等饲养的特定用途犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_65ac9a69cffc_2 (e : Evidence) :
    review check_65ac9a69cffc_2 e = .refer ↔ directs check_65ac9a69cffc_2 e :=
  refer_iff check_65ac9a69cffc_2 e
example : tests check_65ac9a69cffc_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_7fc810291c8b_29 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_7fc810291c8b_29 (e : Evidence) :
    review check_7fc810291c8b_29 e = .refer ↔ directs check_7fc810291c8b_29 e :=
  refer_iff check_7fc810291c8b_29 e
example : tests check_7fc810291c8b_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十三条（节选）　违反本条例的行为，法律、法规已作出行政处罚规定的，从其规定。
处罚转致核对
-/
def check_07aa9b60418a_43 : Rule := ⟨"违反本条例的行为，", "法律、法规", "已作出行政处罚规定", .penalty⟩
theorem rule_07aa9b60418a_43 (e : Evidence) :
    review check_07aa9b60418a_43 e = .refer ↔ directs check_07aa9b60418a_43 e :=
  refer_iff check_07aa9b60418a_43 e
example : tests check_07aa9b60418a_43 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_f8f28f0c95a6_48 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_f8f28f0c95a6_48 (e : Evidence) :
    review check_f8f28f0c95a6_48 e = .refer ↔ directs check_f8f28f0c95a6_48 e :=
  refer_iff check_f8f28f0c95a6_48 e
example : tests check_f8f28f0c95a6_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_3b89890049c7_32 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_3b89890049c7_32 (e : Evidence) :
    review check_3b89890049c7_32 e = .refer ↔ directs check_3b89890049c7_32 e :=
  refer_iff check_3b89890049c7_32 e
example : tests check_3b89890049c7_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第二十二条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已经作出规定的，从其规定。
责任转致核对
-/
def check_2775d25e9fc9_22 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规对其法律责任", "已经作出规定", .liability⟩
theorem rule_2775d25e9fc9_22 (e : Evidence) :
    review check_2775d25e9fc9_22 e = .refer ↔ directs check_2775d25e9fc9_22 e :=
  refer_iff check_2775d25e9fc9_22 e
example : tests check_2775d25e9fc9_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_20a4169b798d_24 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_20a4169b798d_24 (e : Evidence) :
    review check_20a4169b798d_24 e = .refer ↔ directs check_20a4169b798d_24 e :=
  refer_iff check_20a4169b798d_24 e
example : tests check_20a4169b798d_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
