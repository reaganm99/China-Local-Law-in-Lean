import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十八条（节选）　违反本规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e2921eecb814_18 : Rule := ⟨"违反本规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_e2921eecb814_18 (e : Evidence) :
    review check_e2921eecb814_18 e = .refer ↔ directs check_e2921eecb814_18 e :=
  refer_iff check_e2921eecb814_18 e
example : tests check_e2921eecb814_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第二十二条（节选）　公共停车场的管理活动，其他法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_27469e382ad1_22 : Rule := ⟨"公共停车场的管理活动，", "其他法律、法规", "有规定", .existing⟩
theorem rule_27469e382ad1_22 (e : Evidence) :
    review check_27469e382ad1_22 e = .refer ↔ directs check_27469e382ad1_22 e :=
  refer_iff check_27469e382ad1_22 e
example : tests check_27469e382ad1_22 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文节选
第十一条（节选）　违反本规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8a7b007d5b76_11 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_8a7b007d5b76_11 (e : Evidence) :
    review check_8a7b007d5b76_11 e = .refer ↔ directs check_8a7b007d5b76_11 e :=
  refer_iff check_8a7b007d5b76_11 e
example : tests check_8a7b007d5b76_11 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第二十五条（节选）　违反本规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_93b4615cd526_25 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_93b4615cd526_25 (e : Evidence) :
    review check_93b4615cd526_25 e = .refer ↔ directs check_93b4615cd526_25 e :=
  refer_iff check_93b4615cd526_25 e
example : tests check_93b4615cd526_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第十八条（节选）　违反本规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_fadea460627b_18 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_fadea460627b_18 (e : Evidence) :
    review check_fadea460627b_18 e = .refer ↔ directs check_fadea460627b_18 e :=
  refer_iff check_fadea460627b_18 e
example : tests check_fadea460627b_18 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第五十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_8eb83104e554_56 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_8eb83104e554_56 (e : Evidence) :
    review check_8eb83104e554_56 e = .refer ↔ directs check_8eb83104e554_56 e :=
  refer_iff check_8eb83104e554_56 e
example : tests check_8eb83104e554_56 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第六十二条（节选）　青衣江流域内涉及的生态保护红线区、大熊猫国家公园、饮用水水源保护区、重要水源涵养区、自然保护区、风景名胜区等区域保护和青衣江流域水环境保护的其他事项，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_8eb83104e554_62 : Rule := ⟨"青衣江流域内涉及的生态保护红线区、大熊猫国家公园、饮用水水源保护区、重要水源涵养区、自然保护区、风景名胜区等区域保护和青衣江流域水环境保护的其他事项，", "法律法规", "有规定", .existing⟩
theorem rule_8eb83104e554_62 (e : Evidence) :
    review check_8eb83104e554_62 e = .refer ↔ directs check_8eb83104e554_62 e :=
  refer_iff check_8eb83104e554_62 e
example : tests check_8eb83104e554_62 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
