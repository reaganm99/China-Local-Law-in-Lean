import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_04e56690c44c_28 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_04e56690c44c_28 (e : Evidence) :
    review check_04e56690c44c_28 e = .refer ↔ directs check_04e56690c44c_28 e :=
  refer_iff check_04e56690c44c_28 e
example : tests check_04e56690c44c_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a942eebba908_26 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_a942eebba908_26 (e : Evidence) :
    review check_a942eebba908_26 e = .refer ↔ directs check_a942eebba908_26 e :=
  refer_iff check_a942eebba908_26 e
example : tests check_a942eebba908_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_e613b7ffa3e3_45 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_e613b7ffa3e3_45 (e : Evidence) :
    review check_e613b7ffa3e3_45 e = .refer ↔ directs check_e613b7ffa3e3_45 e :=
  refer_iff check_e613b7ffa3e3_45 e
example : tests check_e613b7ffa3e3_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_0c9ba6bfcf7f_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_0c9ba6bfcf7f_35 (e : Evidence) :
    review check_0c9ba6bfcf7f_35 e = .refer ↔ directs check_0c9ba6bfcf7f_35 e :=
  refer_iff check_0c9ba6bfcf7f_35 e
example : tests check_0c9ba6bfcf7f_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_2047fc9d98bc_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已经作出处罚规定", .penalty⟩
theorem rule_2047fc9d98bc_29 (e : Evidence) :
    review check_2047fc9d98bc_29 e = .refer ↔ directs check_2047fc9d98bc_29 e :=
  refer_iff check_2047fc9d98bc_29 e
example : tests check_2047fc9d98bc_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
