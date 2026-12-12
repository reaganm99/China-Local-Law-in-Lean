import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十五条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_9ba7285563b9_45 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_9ba7285563b9_45 (e : Evidence) :
    review check_9ba7285563b9_45 e = .refer ↔ directs check_9ba7285563b9_45 e :=
  refer_iff check_9ba7285563b9_45 e
example : tests check_9ba7285563b9_45 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_d308f6e77b95_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_d308f6e77b95_3 (e : Evidence) :
    review check_d308f6e77b95_3 e = .refer ↔ directs check_d308f6e77b95_3 e :=
  refer_iff check_d308f6e77b95_3 e
example : tests check_d308f6e77b95_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第二条（节选）　法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、历史文化风貌区等的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_eabaa9c45c24_2 : Rule := ⟨"", "法律、法规对风景名胜区、自然保护区、湿地公园、森林公园、历史文化风貌区等的管理", "另有规定", .alternative⟩
theorem rule_eabaa9c45c24_2 (e : Evidence) :
    review check_eabaa9c45c24_2 e = .refer ↔ directs check_eabaa9c45c24_2 e :=
  refer_iff check_eabaa9c45c24_2 e
example : tests check_eabaa9c45c24_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十五条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cf90b48eede3_35 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_cf90b48eede3_35 (e : Evidence) :
    review check_cf90b48eede3_35 e = .refer ↔ directs check_cf90b48eede3_35 e :=
  refer_iff check_cf90b48eede3_35 e
example : tests check_cf90b48eede3_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第四十三条（节选）　违反集中式饮用水水源保护区内禁止性规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b01c60b5529a_43 : Rule := ⟨"违反集中式饮用水水源保护区内禁止性规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b01c60b5529a_43 (e : Evidence) :
    review check_b01c60b5529a_43 e = .refer ↔ directs check_b01c60b5529a_43 e :=
  refer_iff check_b01c60b5529a_43 e
example : tests check_b01c60b5529a_43 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
