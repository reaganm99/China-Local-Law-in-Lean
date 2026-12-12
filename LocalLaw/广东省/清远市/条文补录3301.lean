import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第六十七条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_5f4a28452e50_67 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_5f4a28452e50_67 (e : Evidence) :
    review check_5f4a28452e50_67 e = .refer ↔ directs check_5f4a28452e50_67 e :=
  refer_iff check_5f4a28452e50_67 e
example : tests check_5f4a28452e50_67 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第九条（节选）　国家、省另有规定的，从其规定。
另有规定转致核对
-/
def check_8b3dcc4daedd_9 : Rule := ⟨"", "国家、省", "另有规定", .alternative⟩
theorem rule_8b3dcc4daedd_9 (e : Evidence) :
    review check_8b3dcc4daedd_9 e = .refer ↔ directs check_8b3dcc4daedd_9 e :=
  refer_iff check_8b3dcc4daedd_9 e
example : tests check_8b3dcc4daedd_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_410b59294965_40 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_410b59294965_40 (e : Evidence) :
    review check_410b59294965_40 e = .refer ↔ directs check_410b59294965_40 e :=
  refer_iff check_410b59294965_40 e
example : tests check_410b59294965_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
