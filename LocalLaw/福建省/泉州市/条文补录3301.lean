import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规和省人大常委会制定的法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_706626cb4662_31 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省人大常委会制定的法规", "已有法律责任规定", .liability⟩
theorem rule_706626cb4662_31 (e : Evidence) :
    review check_706626cb4662_31 e = .refer ↔ directs check_706626cb4662_31 e :=
  refer_iff check_706626cb4662_31 e
example : tests check_706626cb4662_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第三十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_498a603c3610_32 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_498a603c3610_32 (e : Evidence) :
    review check_498a603c3610_32 e = .refer ↔ directs check_498a603c3610_32 e :=
  refer_iff check_498a603c3610_32 e
example : tests check_498a603c3610_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二条（节选）　历史文化名城中涉及历史文化名镇、名村和传统村落、世界文化遗产、不可移动文物、传统风貌建筑、非物质文化遗产等的保护，有关法律、法规等另有规定的，从其规定。
另有规定转致核对
-/
def check_5233eeaf1b03_2 : Rule := ⟨"历史文化名城中涉及历史文化名镇、名村和传统村落、世界文化遗产、不可移动文物、传统风貌建筑、非物质文化遗产等的保护，", "有关法律、法规等", "另有规定", .alternative⟩
theorem rule_5233eeaf1b03_2 (e : Evidence) :
    review check_5233eeaf1b03_2 e = .refer ↔ directs check_5233eeaf1b03_2 e :=
  refer_iff check_5233eeaf1b03_2 e
example : tests check_5233eeaf1b03_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
