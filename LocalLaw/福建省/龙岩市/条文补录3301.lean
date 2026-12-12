import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二条（节选）　法律、法规对风景名胜区、水源保护区、公园、湿地、林地、公路绿地的规划、建设、保护和管理另有规定的，从其规定。
另有规定转致核对
-/
def check_27b322dc3cb1_2 : Rule := ⟨"", "法律、法规对风景名胜区、水源保护区、公园、湿地、林地、公路绿地的规划、建设、保护和管理", "另有规定", .alternative⟩
theorem rule_27b322dc3cb1_2 (e : Evidence) :
    review check_27b322dc3cb1_2 e = .refer ↔ directs check_27b322dc3cb1_2 e :=
  refer_iff check_27b322dc3cb1_2 e
example : tests check_27b322dc3cb1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二条（节选）　已经被公布为文物、文物保护单位或者历史建筑的红色文化遗存，相关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_099bab24fe28_2 : Rule := ⟨"已经被公布为文物、文物保护单位或者历史建筑的红色文化遗存，", "相关法律、法规", "已有规定", .existing⟩
theorem rule_099bab24fe28_2 (e : Evidence) :
    review check_099bab24fe28_2 e = .refer ↔ directs check_099bab24fe28_2 e :=
  refer_iff check_099bab24fe28_2 e
example : tests check_099bab24fe28_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二条（节选）　长汀历史文化名城保护范围内的文物、历史建筑、古树名木、非物质文化遗产等的保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_2a2e8e301f15_2 : Rule := ⟨"长汀历史文化名城保护范围内的文物、历史建筑、古树名木、非物质文化遗产等的保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_2a2e8e301f15_2 (e : Evidence) :
    review check_2a2e8e301f15_2 e = .refer ↔ directs check_2a2e8e301f15_2 e :=
  refer_iff check_2a2e8e301f15_2 e
example : tests check_2a2e8e301f15_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
