import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十九条（节选）　工业垃圾、航空垃圾、船舶垃圾、特种垃圾、海洋废弃物等的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_d60bbb56fa37_59 : Rule := ⟨"工业垃圾、航空垃圾、船舶垃圾、特种垃圾、海洋废弃物等的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_d60bbb56fa37_59 (e : Evidence) :
    review check_d60bbb56fa37_59 e = .refer ↔ directs check_d60bbb56fa37_59 e :=
  refer_iff check_d60bbb56fa37_59 e
example : tests check_d60bbb56fa37_59 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十六条（节选）　违反本条例的行为，法律、法规对处罚种类和处罚幅度另有规定的，从其规定。
另有规定转致核对
-/
def check_18b1a9e58074_56 : Rule := ⟨"违反本条例的行为，", "法律、法规对处罚种类和处罚幅度", "另有规定", .alternative⟩
theorem rule_18b1a9e58074_56 (e : Evidence) :
    review check_18b1a9e58074_56 e = .refer ↔ directs check_18b1a9e58074_56 e :=
  refer_iff check_18b1a9e58074_56 e
example : tests check_18b1a9e58074_56 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第十七条（节选）　法律、法规对砂、石、土资源保护作出其他规定的，从其规定。
已有规定转致核对
-/
def check_ec0c86a69adf_17 : Rule := ⟨"", "法律、法规对砂、石、土资源保护", "作出其他规定", .existing⟩
theorem rule_ec0c86a69adf_17 (e : Evidence) :
    review check_ec0c86a69adf_17 e = .refer ↔ directs check_ec0c86a69adf_17 e :=
  refer_iff check_ec0c86a69adf_17 e
example : tests check_ec0c86a69adf_17 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第三十条（节选）　对依法批准公布为风景名胜区的风景名胜资源的规划、保护、利用和管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_7f80dd1bf002_30 : Rule := ⟨"对依法批准公布为风景名胜区的风景名胜资源的规划、保护、利用和管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_7f80dd1bf002_30 (e : Evidence) :
    review check_7f80dd1bf002_30 e = .refer ↔ directs check_7f80dd1bf002_30 e :=
  refer_iff check_7f80dd1bf002_30 e
example : tests check_7f80dd1bf002_30 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
