import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_de56739a2c3a_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_de56739a2c3a_5 (e : Evidence) :
    review check_de56739a2c3a_5 e = .refer ↔ directs check_de56739a2c3a_5 e :=
  refer_iff check_de56739a2c3a_5 e
example : tests check_de56739a2c3a_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第三十九条（节选）　违反本条例，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_566527715ce2_39 : Rule := ⟨"违反本条例，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_566527715ce2_39 (e : Evidence) :
    review check_566527715ce2_39 e = .refer ↔ directs check_566527715ce2_39 e :=
  refer_iff check_566527715ce2_39 e
example : tests check_566527715ce2_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十六条（节选）　法律法规对责任区另有规定的，从其规定。
另有规定转致核对
-/
def check_0ed34c737008_46 : Rule := ⟨"", "法律法规对责任区", "另有规定", .alternative⟩
theorem rule_0ed34c737008_46 (e : Evidence) :
    review check_0ed34c737008_46 e = .refer ↔ directs check_0ed34c737008_46 e :=
  refer_iff check_0ed34c737008_46 e
example : tests check_0ed34c737008_46 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第五十条（节选）　违反本条例，有关法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0ed34c737008_50 : Rule := ⟨"违反本条例，", "有关法律法规", "已有处罚规定", .penalty⟩
theorem rule_0ed34c737008_50 (e : Evidence) :
    review check_0ed34c737008_50 e = .refer ↔ directs check_0ed34c737008_50 e :=
  refer_iff check_0ed34c737008_50 e
example : tests check_0ed34c737008_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第五十九条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d03d68c0bed9_59 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_d03d68c0bed9_59 (e : Evidence) :
    review check_d03d68c0bed9_59 e = .refer ↔ directs check_d03d68c0bed9_59 e :=
  refer_iff check_d03d68c0bed9_59 e
example : tests check_d03d68c0bed9_59 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
