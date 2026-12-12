import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第四条（节选）　法律对设区的市制定法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_8d26e9c8970b_4 : Rule := ⟨"", "法律对设区的市制定法规的事项", "另有规定", .alternative⟩
theorem rule_8d26e9c8970b_4 (e : Evidence) :
    review check_8d26e9c8970b_4 e = .refer ↔ directs check_8d26e9c8970b_4 e :=
  refer_iff check_8d26e9c8970b_4 e
example : tests check_8d26e9c8970b_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第四十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f1658a0f6288_41 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_f1658a0f6288_41 (e : Evidence) :
    review check_f1658a0f6288_41 e = .refer ↔ directs check_f1658a0f6288_41 e :=
  refer_iff check_f1658a0f6288_41 e
example : tests check_f1658a0f6288_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第五十八条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_2fd93f15a258_58 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_2fd93f15a258_58 (e : Evidence) :
    review check_2fd93f15a258_58 e = .refer ↔ directs check_2fd93f15a258_58 e :=
  refer_iff check_2fd93f15a258_58 e
example : tests check_2fd93f15a258_58 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第二十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_0a9fe1ffa936_24 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_0a9fe1ffa936_24 (e : Evidence) :
    review check_0a9fe1ffa936_24 e = .refer ↔ directs check_0a9fe1ffa936_24 e :=
  refer_iff check_0a9fe1ffa936_24 e
example : tests check_0a9fe1ffa936_24 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第四十三条（节选）　违反本条例，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_828faf43a59b_43 : Rule := ⟨"违反本条例，", "法律法规", "已有规定", .existing⟩
theorem rule_828faf43a59b_43 (e : Evidence) :
    review check_828faf43a59b_43 e = .refer ↔ directs check_828faf43a59b_43 e :=
  refer_iff check_828faf43a59b_43 e
example : tests check_828faf43a59b_43 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第三十二条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4a8c5ce4c918_32 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_4a8c5ce4c918_32 (e : Evidence) :
    review check_4a8c5ce4c918_32 e = .refer ↔ directs check_4a8c5ce4c918_32 e :=
  refer_iff check_4a8c5ce4c918_32 e
example : tests check_4a8c5ce4c918_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三十六条（节选）　违反本条例，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_32969c8180e7_36 : Rule := ⟨"违反本条例，", "法律法规", "已有规定", .existing⟩
theorem rule_32969c8180e7_36 (e : Evidence) :
    review check_32969c8180e7_36 e = .refer ↔ directs check_32969c8180e7_36 e :=
  refer_iff check_32969c8180e7_36 e
example : tests check_32969c8180e7_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第三十一条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_9b64ef0f7cd7_31 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_9b64ef0f7cd7_31 (e : Evidence) :
    review check_9b64ef0f7cd7_31 e = .refer ↔ directs check_9b64ef0f7cd7_31 e :=
  refer_iff check_9b64ef0f7cd7_31 e
example : tests check_9b64ef0f7cd7_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第三十条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_6d3924ce6023_30 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_6d3924ce6023_30 (e : Evidence) :
    review check_6d3924ce6023_30 e = .refer ↔ directs check_6d3924ce6023_30 e :=
  refer_iff check_6d3924ce6023_30 e
example : tests check_6d3924ce6023_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第三十条（节选）　违反本条例，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4d5783b3d225_30 : Rule := ⟨"违反本条例，", "法律法规", "已有规定", .existing⟩
theorem rule_4d5783b3d225_30 (e : Evidence) :
    review check_4d5783b3d225_30 e = .refer ↔ directs check_4d5783b3d225_30 e :=
  refer_iff check_4d5783b3d225_30 e
example : tests check_4d5783b3d225_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第二十六条（节选）　违反本条例，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_3d4d48a10e05_26 : Rule := ⟨"违反本条例，", "法律法规", "已有规定", .existing⟩
theorem rule_3d4d48a10e05_26 (e : Evidence) :
    review check_3d4d48a10e05_26 e = .refer ↔ directs check_3d4d48a10e05_26 e :=
  refer_iff check_3d4d48a10e05_26 e
example : tests check_3d4d48a10e05_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第二十七条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4b8fcd4debff_27 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_4b8fcd4debff_27 (e : Evidence) :
    review check_4b8fcd4debff_27 e = .refer ↔ directs check_4b8fcd4debff_27 e :=
  refer_iff check_4b8fcd4debff_27 e
example : tests check_4b8fcd4debff_27 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
