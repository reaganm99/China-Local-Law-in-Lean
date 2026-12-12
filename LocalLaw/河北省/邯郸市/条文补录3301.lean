import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二条（节选）　国家和省级历史文化名城、名镇、名村和传统村落的申报、确定、撤销、规划、保护、利用、管理，国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_35a9ae37604f_2 : Rule := ⟨"国家和省级历史文化名城、名镇、名村和传统村落的申报、确定、撤销、规划、保护、利用、管理，", "国家和省", "另有规定", .alternative⟩
theorem rule_35a9ae37604f_2 (e : Evidence) :
    review check_35a9ae37604f_2 e = .refer ↔ directs check_35a9ae37604f_2 e :=
  refer_iff check_35a9ae37604f_2 e
example : tests check_35a9ae37604f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_fe6e45bc579f_24 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_fe6e45bc579f_24 (e : Evidence) :
    review check_fe6e45bc579f_24 e = .refer ↔ directs check_fe6e45bc579f_24 e :=
  refer_iff check_fe6e45bc579f_24 e
example : tests check_fe6e45bc579f_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二条（节选）　城市(镇)规划建设用地范围内村庄的规划与建设活动，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_77217e2e99d3_2 : Rule := ⟨"城市(镇)规划建设用地范围内村庄的规划与建设活动，", "法律法规", "另有规定", .alternative⟩
theorem rule_77217e2e99d3_2 (e : Evidence) :
    review check_77217e2e99d3_2 e = .refer ↔ directs check_77217e2e99d3_2 e :=
  refer_iff check_77217e2e99d3_2 e
example : tests check_77217e2e99d3_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第二条（节选）　国家法律法规、本省省级地方性法规对电动自行车安全管理另有规定的，从其规定。
另有规定转致核对
-/
def check_780e22bf05d0_2 : Rule := ⟨"", "国家法律法规、本省省级地方性法规对电动自行车安全管理", "另有规定", .alternative⟩
theorem rule_780e22bf05d0_2 (e : Evidence) :
    review check_780e22bf05d0_2 e = .refer ↔ directs check_780e22bf05d0_2 e :=
  refer_iff check_780e22bf05d0_2 e
example : tests check_780e22bf05d0_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
