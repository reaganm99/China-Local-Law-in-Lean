import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_97450335b7fc_38 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_97450335b7fc_38 (e : Evidence) :
    review check_97450335b7fc_38 e = .refer ↔ directs check_97450335b7fc_38 e :=
  refer_iff check_97450335b7fc_38 e
example : tests check_97450335b7fc_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0d83127593f6_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_0d83127593f6_35 (e : Evidence) :
    review check_0d83127593f6_35 e = .refer ↔ directs check_0d83127593f6_35 e :=
  refer_iff check_0d83127593f6_35 e
example : tests check_0d83127593f6_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_41a42e14d482_53 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_41a42e14d482_53 (e : Evidence) :
    review check_41a42e14d482_53 e = .refer ↔ directs check_41a42e14d482_53 e :=
  refer_iff check_41a42e14d482_53 e
example : tests check_41a42e14d482_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_0d3a89d2005b_34 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_0d3a89d2005b_34 (e : Evidence) :
    review check_0d3a89d2005b_34 e = .refer ↔ directs check_0d3a89d2005b_34 e :=
  refer_iff check_0d3a89d2005b_34 e
example : tests check_0d3a89d2005b_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_69a74300a38c_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_69a74300a38c_35 (e : Evidence) :
    review check_69a74300a38c_35 e = .refer ↔ directs check_69a74300a38c_35 e :=
  refer_iff check_69a74300a38c_35 e
example : tests check_69a74300a38c_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第五十条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_896bd4a8338d_50 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_896bd4a8338d_50 (e : Evidence) :
    review check_896bd4a8338d_50 e = .refer ↔ directs check_896bd4a8338d_50 e :=
  refer_iff check_896bd4a8338d_50 e
example : tests check_896bd4a8338d_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第二十一条（节选）　违反本条例规定，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_2063620f0223_21 : Rule := ⟨"违反本条例规定，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_2063620f0223_21 (e : Evidence) :
    review check_2063620f0223_21 e = .refer ↔ directs check_2063620f0223_21 e :=
  refer_iff check_2063620f0223_21 e
example : tests check_2063620f0223_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第四条（节选）　法律、行政法规对地名命名规则另有规定的，从其规定。
另有规定转致核对
-/
def check_5d1fd4a28513_4 : Rule := ⟨"", "法律、行政法规对地名命名规则", "另有规定", .alternative⟩
theorem rule_5d1fd4a28513_4 (e : Evidence) :
    review check_5d1fd4a28513_4 e = .refer ↔ directs check_5d1fd4a28513_4 e :=
  refer_iff check_5d1fd4a28513_4 e
example : tests check_5d1fd4a28513_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第三十五条（节选）　违反本条例规定，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_51c709f4ad2e_35 : Rule := ⟨"违反本条例规定，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_51c709f4ad2e_35 (e : Evidence) :
    review check_51c709f4ad2e_35 e = .refer ↔ directs check_51c709f4ad2e_35 e :=
  refer_iff check_51c709f4ad2e_35 e
example : tests check_51c709f4ad2e_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0970d1bafc92_43 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_0970d1bafc92_43 (e : Evidence) :
    review check_0970d1bafc92_43 e = .refer ↔ directs check_0970d1bafc92_43 e :=
  refer_iff check_0970d1bafc92_43 e
example : tests check_0970d1bafc92_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_82a418a2be96_48 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_82a418a2be96_48 (e : Evidence) :
    review check_82a418a2be96_48 e = .refer ↔ directs check_82a418a2be96_48 e :=
  refer_iff check_82a418a2be96_48 e
example : tests check_82a418a2be96_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_dfeeb3f234f6_25 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_dfeeb3f234f6_25 (e : Evidence) :
    review check_dfeeb3f234f6_25 e = .refer ↔ directs check_dfeeb3f234f6_25 e :=
  refer_iff check_dfeeb3f234f6_25 e
example : tests check_dfeeb3f234f6_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_89b9dfa76827_47 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_89b9dfa76827_47 (e : Evidence) :
    review check_89b9dfa76827_47 e = .refer ↔ directs check_89b9dfa76827_47 e :=
  refer_iff check_89b9dfa76827_47 e
example : tests check_89b9dfa76827_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_48e95e2d42da_54 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_48e95e2d42da_54 (e : Evidence) :
    review check_48e95e2d42da_54 e = .refer ↔ directs check_48e95e2d42da_54 e :=
  refer_iff check_48e95e2d42da_54 e
example : tests check_48e95e2d42da_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c4070f56d359_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c4070f56d359_40 (e : Evidence) :
    review check_c4070f56d359_40 e = .refer ↔ directs check_c4070f56d359_40 e :=
  refer_iff check_c4070f56d359_40 e
example : tests check_c4070f56d359_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
