import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第六十条（节选）　违反本条例规定的其他违法行为，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_9320edbd03ef_60 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律、法规", "已有规定", .existing⟩
theorem rule_9320edbd03ef_60 (e : Evidence) :
    review check_9320edbd03ef_60 e = .refer ↔ directs check_9320edbd03ef_60 e :=
  refer_iff check_9320edbd03ef_60 e
example : tests check_9320edbd03ef_60 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第二条（节选）　法律、法规对风景名胜区、湿地公园、森林公园、遗址公园等另有规定的，从其规定。
另有规定转致核对
-/
def check_89b2e074d9b3_2 : Rule := ⟨"", "法律、法规对风景名胜区、湿地公园、森林公园、遗址公园等", "另有规定", .alternative⟩
theorem rule_89b2e074d9b3_2 (e : Evidence) :
    review check_89b2e074d9b3_2 e = .refer ↔ directs check_89b2e074d9b3_2 e :=
  refer_iff check_89b2e074d9b3_2 e
example : tests check_89b2e074d9b3_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第三条（节选）　法律、法规对进口可用作原料的固体废物的回收管理另有规定的，从其规定。
另有规定转致核对
-/
def check_ec3a1caf3f7f_3 : Rule := ⟨"", "法律、法规对进口可用作原料的固体废物的回收管理", "另有规定", .alternative⟩
theorem rule_ec3a1caf3f7f_3 (e : Evidence) :
    review check_ec3a1caf3f7f_3 e = .refer ↔ directs check_ec3a1caf3f7f_3 e :=
  refer_iff check_ec3a1caf3f7f_3 e
example : tests check_ec3a1caf3f7f_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十一条（节选）　法律、法规对专项规划的编制和审批另有规定的，从其规定。
另有规定转致核对
-/
def check_c9f8eb2faa87_11 : Rule := ⟨"", "法律、法规对专项规划的编制和审批", "另有规定", .alternative⟩
theorem rule_c9f8eb2faa87_11 (e : Evidence) :
    review check_c9f8eb2faa87_11 e = .refer ↔ directs check_c9f8eb2faa87_11 e :=
  refer_iff check_c9f8eb2faa87_11 e
example : tests check_c9f8eb2faa87_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_f15c3b689913_42 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_f15c3b689913_42 (e : Evidence) :
    review check_f15c3b689913_42 e = .refer ↔ directs check_f15c3b689913_42 e :=
  refer_iff check_f15c3b689913_42 e
example : tests check_f15c3b689913_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十八条（节选）　西柏坡红色旅游区内已经被公布为不可移动文物的实物、代表性建筑等依照本条例进行管理，相关法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_529e4f948d9e_38 : Rule := ⟨"西柏坡红色旅游区内已经被公布为不可移动文物的实物、代表性建筑等依照本条例进行管理，", "相关法律法规", "另有规定", .alternative⟩
theorem rule_529e4f948d9e_38 (e : Evidence) :
    review check_529e4f948d9e_38 e = .refer ↔ directs check_529e4f948d9e_38 e :=
  refer_iff check_529e4f948d9e_38 e
example : tests check_529e4f948d9e_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
