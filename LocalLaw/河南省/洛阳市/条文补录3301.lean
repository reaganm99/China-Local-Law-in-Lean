import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第三十六条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_935c4c01bb83_36 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_935c4c01bb83_36 (e : Evidence) :
    review check_935c4c01bb83_36 e = .refer ↔ directs check_935c4c01bb83_36 e :=
  refer_iff check_935c4c01bb83_36 e
example : tests check_935c4c01bb83_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二条（节选）　法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质公园等管理另有规定的，从其规定。
另有规定转致核对
-/
def check_9884e0b93c7b_2 : Rule := ⟨"", "法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、地质公园等管理", "另有规定", .alternative⟩
theorem rule_9884e0b93c7b_2 (e : Evidence) :
    review check_9884e0b93c7b_2 e = .refer ↔ directs check_9884e0b93c7b_2 e :=
  refer_iff check_9884e0b93c7b_2 e
example : tests check_9884e0b93c7b_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二十六条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9884e0b93c7b_26 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_9884e0b93c7b_26 (e : Evidence) :
    review check_9884e0b93c7b_26 e = .refer ↔ directs check_9884e0b93c7b_26 e :=
  refer_iff check_9884e0b93c7b_26 e
example : tests check_9884e0b93c7b_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十五条（节选）　违反本条例规定的其他行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a3a759068a4b_55 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_a3a759068a4b_55 (e : Evidence) :
    review check_a3a759068a4b_55 e = .refer ↔ directs check_a3a759068a4b_55 e :=
  refer_iff check_a3a759068a4b_55 e
example : tests check_a3a759068a4b_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第三十一条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cb13cb02385b_31 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_cb13cb02385b_31 (e : Evidence) :
    review check_cb13cb02385b_31 e = .refer ↔ directs check_cb13cb02385b_31 e :=
  refer_iff check_cb13cb02385b_31 e
example : tests check_cb13cb02385b_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十八条（节选）　违反本条例规定，其他法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5c446d6390f4_18 : Rule := ⟨"违反本条例规定，", "其他法律法规", "已有处罚规定", .penalty⟩
theorem rule_5c446d6390f4_18 (e : Evidence) :
    review check_5c446d6390f4_18 e = .refer ↔ directs check_5c446d6390f4_18 e :=
  refer_iff check_5c446d6390f4_18 e
example : tests check_5c446d6390f4_18 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十六条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cbeff2c52096_56 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_cbeff2c52096_56 (e : Evidence) :
    review check_cbeff2c52096_56 e = .refer ↔ directs check_cbeff2c52096_56 e :=
  refer_iff check_cbeff2c52096_56 e
example : tests check_cbeff2c52096_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第四十二条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_93b9ec6be6c3_42 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_93b9ec6be6c3_42 (e : Evidence) :
    review check_93b9ec6be6c3_42 e = .refer ↔ directs check_93b9ec6be6c3_42 e :=
  refer_iff check_93b9ec6be6c3_42 e
example : tests check_93b9ec6be6c3_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十八条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a9d4d3f23301_28 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_a9d4d3f23301_28 (e : Evidence) :
    review check_a9d4d3f23301_28 e = .refer ↔ directs check_a9d4d3f23301_28 e :=
  refer_iff check_a9d4d3f23301_28 e
example : tests check_a9d4d3f23301_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十四条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_feaebb307d06_34 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_feaebb307d06_34 (e : Evidence) :
    review check_feaebb307d06_34 e = .refer ↔ directs check_feaebb307d06_34 e :=
  refer_iff check_feaebb307d06_34 e
example : tests check_feaebb307d06_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第二十六条（节选）　违反本条例规定的其他行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bc61a6a7e48a_26 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_bc61a6a7e48a_26 (e : Evidence) :
    review check_bc61a6a7e48a_26 e = .refer ↔ directs check_bc61a6a7e48a_26 e :=
  refer_iff check_bc61a6a7e48a_26 e
example : tests check_bc61a6a7e48a_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第三十条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3cf0aa85e823_30 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_3cf0aa85e823_30 (e : Evidence) :
    review check_3cf0aa85e823_30 e = .refer ↔ directs check_3cf0aa85e823_30 e :=
  refer_iff check_3cf0aa85e823_30 e
example : tests check_3cf0aa85e823_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
