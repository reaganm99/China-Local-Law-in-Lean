import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_b895a1a5951d_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_b895a1a5951d_39 (e : Evidence) :
    review check_b895a1a5951d_39 e = .refer ↔ directs check_b895a1a5951d_39 e :=
  refer_iff check_b895a1a5951d_39 e
example : tests check_b895a1a5951d_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定；
责任转致核对
-/
def check_25ca18dd5896_41 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_25ca18dd5896_41 (e : Evidence) :
    review check_25ca18dd5896_41 e = .refer ↔ directs check_25ca18dd5896_41 e :=
  refer_iff check_25ca18dd5896_41 e
example : tests check_25ca18dd5896_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_4dd4e4997210_38 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_4dd4e4997210_38 (e : Evidence) :
    review check_4dd4e4997210_38 e = .refer ↔ directs check_4dd4e4997210_38 e :=
  refer_iff check_4dd4e4997210_38 e
example : tests check_4dd4e4997210_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_141d49870ee7_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_141d49870ee7_23 (e : Evidence) :
    review check_141d49870ee7_23 e = .refer ↔ directs check_141d49870ee7_23 e :=
  refer_iff check_141d49870ee7_23 e
example : tests check_141d49870ee7_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三十九条（节选）　本条例规定的重点治理的不文明行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_13f2540452ed_39 : Rule := ⟨"本条例规定的重点治理的不文明行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_13f2540452ed_39 (e : Evidence) :
    review check_13f2540452ed_39 e = .refer ↔ directs check_13f2540452ed_39 e :=
  refer_iff check_13f2540452ed_39 e
example : tests check_13f2540452ed_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十五条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_4d56495935c9_15 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_4d56495935c9_15 (e : Evidence) :
    review check_4d56495935c9_15 e = .refer ↔ directs check_4d56495935c9_15 e :=
  refer_iff check_4d56495935c9_15 e
example : tests check_4d56495935c9_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十八条（节选）　青州古城范围内的历史建筑、古树名木、历史地名（古街巷名）、历史建（构）筑物名称、老字号、河湖水系与自然环境风貌、非物质文化遗产等的保护，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_b4d17d614b45_18 : Rule := ⟨"青州古城范围内的历史建筑、古树名木、历史地名（古街巷名）、历史建（构）筑物名称、老字号、河湖水系与自然环境风貌、非物质文化遗产等的保护，", "法律法规", "另有规定", .alternative⟩
theorem rule_b4d17d614b45_18 (e : Evidence) :
    review check_b4d17d614b45_18 e = .refer ↔ directs check_b4d17d614b45_18 e :=
  refer_iff check_b4d17d614b45_18 e
example : tests check_b4d17d614b45_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第三十二条（节选）　对违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_b4d17d614b45_32 : Rule := ⟨"对违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_b4d17d614b45_32 (e : Evidence) :
    review check_b4d17d614b45_32 e = .refer ↔ directs check_b4d17d614b45_32 e :=
  refer_iff check_b4d17d614b45_32 e
example : tests check_b4d17d614b45_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
