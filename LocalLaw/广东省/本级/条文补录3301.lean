import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二条（节选）　法律法规对化妆品安全另有规定的，从其规定。
另有规定转致核对
-/
def check_da649505dfcc_2 : Rule := ⟨"", "法律法规对化妆品安全", "另有规定", .alternative⟩
theorem rule_da649505dfcc_2 (e : Evidence) :
    review check_da649505dfcc_2 e = .refer ↔ directs check_da649505dfcc_2 e :=
  refer_iff check_da649505dfcc_2 e
example : tests check_da649505dfcc_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二条（节选）　法律、法规对林地、公路等绿化工作另有规定的，从其规定。
另有规定转致核对
-/
def check_1048d414593e_2 : Rule := ⟨"", "法律、法规对林地、公路等绿化工作", "另有规定", .alternative⟩
theorem rule_1048d414593e_2 (e : Evidence) :
    review check_1048d414593e_2 e = .refer ↔ directs check_1048d414593e_2 e :=
  refer_iff check_1048d414593e_2 e
example : tests check_1048d414593e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_ef99b9ac4dbb_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "另有法律责任规定", .liability⟩
theorem rule_ef99b9ac4dbb_36 (e : Evidence) :
    review check_ef99b9ac4dbb_36 e = .refer ↔ directs check_ef99b9ac4dbb_36 e :=
  refer_iff check_ef99b9ac4dbb_36 e
example : tests check_ef99b9ac4dbb_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十五条（节选）　生产、销售本条例第十条第一、二、三、四、五、六、七、八、九、十、十一、十二项所列商品，法律法规对处罚另有规定的，从其规定。
处罚转致核对
-/
def check_cc1bc7fc310f_55 : Rule := ⟨"生产、销售本条例第十条第一、二、三、四、五、六、七、八、九、十、十一、十二项所列商品，", "法律法规对处罚", "另有规定", .penalty⟩
theorem rule_cc1bc7fc310f_55 (e : Evidence) :
    review check_cc1bc7fc310f_55 e = .refer ↔ directs check_cc1bc7fc310f_55 e :=
  refer_iff check_cc1bc7fc310f_55 e
example : tests check_cc1bc7fc310f_55 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十二条（节选）　国家对招标或者拍卖的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_fc170a2f30e4_22 : Rule := ⟨"", "国家对招标或者拍卖的事项", "另有规定", .alternative⟩
theorem rule_fc170a2f30e4_22 (e : Evidence) :
    review check_fc170a2f30e4_22 e = .refer ↔ directs check_fc170a2f30e4_22 e :=
  refer_iff check_fc170a2f30e4_22 e
example : tests check_fc170a2f30e4_22 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二条（节选）　法律、法规对社会救助制度另有规定的，从其规定。
另有规定转致核对
-/
def check_8df9b92c80c1_2 : Rule := ⟨"", "法律、法规对社会救助制度", "另有规定", .alternative⟩
theorem rule_8df9b92c80c1_2 (e : Evidence) :
    review check_8df9b92c80c1_2 e = .refer ↔ directs check_8df9b92c80c1_2 e :=
  refer_iff check_8df9b92c80c1_2 e
example : tests check_8df9b92c80c1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十六条（节选）　法律、行政法规或者国务院、国务院机构编制管理机关另有规定的，从其规定。
另有规定转致核对
-/
def check_1606ed57b61b_16 : Rule := ⟨"", "法律、行政法规或者国务院、国务院机构编制管理机关", "另有规定", .alternative⟩
theorem rule_1606ed57b61b_16 (e : Evidence) :
    review check_1606ed57b61b_16 e = .refer ↔ directs check_1606ed57b61b_16 e :=
  refer_iff check_1606ed57b61b_16 e
example : tests check_1606ed57b61b_16 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二条（节选）　属于不可移动文物、历史建筑和烈士纪念设施的革命遗址，法律法规对其保护管理另有规定的，从其规定。
另有规定转致核对
-/
def check_7bb08f1a1c01_2 : Rule := ⟨"属于不可移动文物、历史建筑和烈士纪念设施的革命遗址，", "法律法规对其保护管理", "另有规定", .alternative⟩
theorem rule_7bb08f1a1c01_2 (e : Evidence) :
    review check_7bb08f1a1c01_2 e = .refer ↔ directs check_7bb08f1a1c01_2 e :=
  refer_iff check_7bb08f1a1c01_2 e
example : tests check_7bb08f1a1c01_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
