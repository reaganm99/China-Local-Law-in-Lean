import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第二条（节选）　法律、法规对公共交通、道路客货运输等车辆停车管理活动另有规定的，从其规定。
另有规定转致核对
-/
def check_7701f799edc0_2 : Rule := ⟨"", "法律、法规对公共交通、道路客货运输等车辆停车管理活动", "另有规定", .alternative⟩
theorem rule_7701f799edc0_2 (e : Evidence) :
    review check_7701f799edc0_2 e = .refer ↔ directs check_7701f799edc0_2 e :=
  refer_iff check_7701f799edc0_2 e
example : tests check_7701f799edc0_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二条（节选）　已公布为不可移动文物的古码头，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_1956de628438_2 : Rule := ⟨"已公布为不可移动文物的古码头，", "法律、法规", "另有规定", .alternative⟩
theorem rule_1956de628438_2 (e : Evidence) :
    review check_1956de628438_2 e = .refer ↔ directs check_1956de628438_2 e :=
  refer_iff check_1956de628438_2 e
example : tests check_1956de628438_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cb7414ef6d48_40 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_cb7414ef6d48_40 (e : Evidence) :
    review check_cb7414ef6d48_40 e = .refer ↔ directs check_cb7414ef6d48_40 e :=
  refer_iff check_cb7414ef6d48_40 e
example : tests check_cb7414ef6d48_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_75bb43cd6416_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_75bb43cd6416_30 (e : Evidence) :
    review check_75bb43cd6416_30 e = .refer ↔ directs check_75bb43cd6416_30 e :=
  refer_iff check_75bb43cd6416_30 e
example : tests check_75bb43cd6416_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_25818a237a10_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_25818a237a10_30 (e : Evidence) :
    review check_25818a237a10_30 e = .refer ↔ directs check_25818a237a10_30 e :=
  refer_iff check_25818a237a10_30 e
example : tests check_25818a237a10_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文节选
第二十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_40c5c9fb2cc4_21 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_40c5c9fb2cc4_21 (e : Evidence) :
    review check_40c5c9fb2cc4_21 e = .refer ↔ directs check_40c5c9fb2cc4_21 e :=
  refer_iff check_40c5c9fb2cc4_21 e
example : tests check_40c5c9fb2cc4_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_220289818c48_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_220289818c48_7 (e : Evidence) :
    review check_220289818c48_7 e = .refer ↔ directs check_220289818c48_7 e :=
  refer_iff check_220289818c48_7 e
example : tests check_220289818c48_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第三十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9010004980d3_33 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_9010004980d3_33 (e : Evidence) :
    review check_9010004980d3_33 e = .refer ↔ directs check_9010004980d3_33 e :=
  refer_iff check_9010004980d3_33 e
example : tests check_9010004980d3_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
