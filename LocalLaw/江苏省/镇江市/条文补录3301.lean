import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十二条（节选）　法律、法规对各类保护对象的保护责任人及其保护责任已有规定的，从其规定。
已有规定转致核对
-/
def check_cb9e1d1b3a21_42 : Rule := ⟨"", "法律、法规对各类保护对象的保护责任人及其保护责任", "已有规定", .existing⟩
theorem rule_cb9e1d1b3a21_42 (e : Evidence) :
    review check_cb9e1d1b3a21_42 e = .refer ↔ directs check_cb9e1d1b3a21_42 e :=
  refer_iff check_cb9e1d1b3a21_42 e
example : tests check_cb9e1d1b3a21_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第四十条（节选）　对违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_f497d4000a5c_40 : Rule := ⟨"对违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_f497d4000a5c_40 (e : Evidence) :
    review check_f497d4000a5c_40 e = .refer ↔ directs check_f497d4000a5c_40 e :=
  refer_iff check_f497d4000a5c_40 e
example : tests check_f497d4000a5c_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二条（节选）　宗教活动场所、文物保护单位、历史建筑、传统风貌建筑、历史文化街区、风景名胜区等范围内房屋的安全管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c5fafa6f8ab2_2 : Rule := ⟨"宗教活动场所、文物保护单位、历史建筑、传统风貌建筑、历史文化街区、风景名胜区等范围内房屋的安全管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_c5fafa6f8ab2_2 (e : Evidence) :
    review check_c5fafa6f8ab2_2 e = .refer ↔ directs check_c5fafa6f8ab2_2 e :=
  refer_iff check_c5fafa6f8ab2_2 e
example : tests check_c5fafa6f8ab2_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第二条（节选）　本市行政区域内长江、大运河以及湖泊、水库的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_1fdde00d4b74_2 : Rule := ⟨"本市行政区域内长江、大运河以及湖泊、水库的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_1fdde00d4b74_2 (e : Evidence) :
    review check_1fdde00d4b74_2 e = .refer ↔ directs check_1fdde00d4b74_2 e :=
  refer_iff check_1fdde00d4b74_2 e
example : tests check_1fdde00d4b74_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
