import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第二条（节选）　法律、法规对城市绿化及其监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_4ab6886f219c_2 : Rule := ⟨"", "法律、法规对城市绿化及其监督管理", "另有规定", .alternative⟩
theorem rule_4ab6886f219c_2 (e : Evidence) :
    review check_4ab6886f219c_2 e = .refer ↔ directs check_4ab6886f219c_2 e :=
  refer_iff check_4ab6886f219c_2 e
example : tests check_4ab6886f219c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二条（节选）　法律、法规对大气污染防治活动及其监督管理已有规定的，从其规定。
已有规定转致核对
-/
def check_ded606e038a1_2 : Rule := ⟨"", "法律、法规对大气污染防治活动及其监督管理", "已有规定", .existing⟩
theorem rule_ded606e038a1_2 (e : Evidence) :
    review check_ded606e038a1_2 e = .refer ↔ directs check_ded606e038a1_2 e :=
  refer_iff check_ded606e038a1_2 e
example : tests check_ded606e038a1_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二条（节选）　法律、法规对节约用水及其监督管理活动另有规定的，从其规定。
另有规定转致核对
-/
def check_4e54edfe860c_2 : Rule := ⟨"", "法律、法规对节约用水及其监督管理活动", "另有规定", .alternative⟩
theorem rule_4e54edfe860c_2 (e : Evidence) :
    review check_4e54edfe860c_2 e = .refer ↔ directs check_4e54edfe860c_2 e :=
  refer_iff check_4e54edfe860c_2 e
example : tests check_4e54edfe860c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第四十一条（节选）　法律、行政法规和甘肃省地方性法规对防沙治沙已有规定的，从其规定。
已有规定转致核对
-/
def check_39c0eee88c4c_41 : Rule := ⟨"", "法律、行政法规和甘肃省地方性法规对防沙治沙", "已有规定", .existing⟩
theorem rule_39c0eee88c4c_41 (e : Evidence) :
    review check_39c0eee88c4c_41 e = .refer ↔ directs check_39c0eee88c4c_41 e :=
  refer_iff check_39c0eee88c4c_41 e
example : tests check_39c0eee88c4c_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
