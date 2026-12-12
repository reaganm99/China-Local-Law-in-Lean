import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_2856aecad94c_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_2856aecad94c_49 (e : Evidence) :
    review check_2856aecad94c_49 e = .refer ↔ directs check_2856aecad94c_49 e :=
  refer_iff check_2856aecad94c_49 e
example : tests check_2856aecad94c_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第七十四条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_442e73224606_74 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_442e73224606_74 (e : Evidence) :
    review check_442e73224606_74 e = .refer ↔ directs check_442e73224606_74 e :=
  refer_iff check_442e73224606_74 e
example : tests check_442e73224606_74 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_b0874dab98fa_59 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_b0874dab98fa_59 (e : Evidence) :
    review check_b0874dab98fa_59 e = .refer ↔ directs check_b0874dab98fa_59 e :=
  refer_iff check_b0874dab98fa_59 e
example : tests check_b0874dab98fa_59 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a8c0584e3717_42 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_a8c0584e3717_42 (e : Evidence) :
    review check_a8c0584e3717_42 e = .refer ↔ directs check_a8c0584e3717_42 e :=
  refer_iff check_a8c0584e3717_42 e
example : tests check_a8c0584e3717_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_6692b44af5fb_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已经规定法律责任", .liability⟩
theorem rule_6692b44af5fb_35 (e : Evidence) :
    review check_6692b44af5fb_35 e = .refer ↔ directs check_6692b44af5fb_35 e :=
  refer_iff check_6692b44af5fb_35 e
example : tests check_6692b44af5fb_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_ea0b539ec18d_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_ea0b539ec18d_43 (e : Evidence) :
    review check_ea0b539ec18d_43 e = .refer ↔ directs check_ea0b539ec18d_43 e :=
  refer_iff check_ea0b539ec18d_43 e
example : tests check_ea0b539ec18d_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_525242599ec7_39 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_525242599ec7_39 (e : Evidence) :
    review check_525242599ec7_39 e = .refer ↔ directs check_525242599ec7_39 e :=
  refer_iff check_525242599ec7_39 e
example : tests check_525242599ec7_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十一条（节选）　法律法规对公共信用信息的开放期限另有规定的，从其规定。
另有规定转致核对
-/
def check_5798ff94b3e4_21 : Rule := ⟨"", "法律法规对公共信用信息的开放期限", "另有规定", .alternative⟩
theorem rule_5798ff94b3e4_21 (e : Evidence) :
    review check_5798ff94b3e4_21 e = .refer ↔ directs check_5798ff94b3e4_21 e :=
  refer_iff check_5798ff94b3e4_21 e
example : tests check_5798ff94b3e4_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_5798ff94b3e4_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_5798ff94b3e4_35 (e : Evidence) :
    review check_5798ff94b3e4_35 e = .refer ↔ directs check_5798ff94b3e4_35 e :=
  refer_iff check_5798ff94b3e4_35 e
example : tests check_5798ff94b3e4_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_8259e09b21f0_40 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_8259e09b21f0_40 (e : Evidence) :
    review check_8259e09b21f0_40 e = .refer ↔ directs check_8259e09b21f0_40 e :=
  refer_iff check_8259e09b21f0_40 e
example : tests check_8259e09b21f0_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十二条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_15f3f914075c_42 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_15f3f914075c_42 (e : Evidence) :
    review check_15f3f914075c_42 e = .refer ↔ directs check_15f3f914075c_42 e :=
  refer_iff check_15f3f914075c_42 e
example : tests check_15f3f914075c_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_4a241f85d914_30 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_4a241f85d914_30 (e : Evidence) :
    review check_4a241f85d914_30 e = .refer ↔ directs check_4a241f85d914_30 e :=
  refer_iff check_4a241f85d914_30 e
example : tests check_4a241f85d914_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_00325e101a4f_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_00325e101a4f_35 (e : Evidence) :
    review check_00325e101a4f_35 e = .refer ↔ directs check_00325e101a4f_35 e :=
  refer_iff check_00325e101a4f_35 e
example : tests check_00325e101a4f_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_98067b9f4748_22 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_98067b9f4748_22 (e : Evidence) :
    review check_98067b9f4748_22 e = .refer ↔ directs check_98067b9f4748_22 e :=
  refer_iff check_98067b9f4748_22 e
example : tests check_98067b9f4748_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a22419e101fd_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_a22419e101fd_35 (e : Evidence) :
    review check_a22419e101fd_35 e = .refer ↔ directs check_a22419e101fd_35 e :=
  refer_iff check_a22419e101fd_35 e
example : tests check_a22419e101fd_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_10e746c3e530_48 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_10e746c3e530_48 (e : Evidence) :
    review check_10e746c3e530_48 e = .refer ↔ directs check_10e746c3e530_48 e :=
  refer_iff check_10e746c3e530_48 e
example : tests check_10e746c3e530_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_725980c6b219_75 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_725980c6b219_75 (e : Evidence) :
    review check_725980c6b219_75 e = .refer ↔ directs check_725980c6b219_75 e :=
  refer_iff check_725980c6b219_75 e
example : tests check_725980c6b219_75 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_4379b9a28128_47 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_4379b9a28128_47 (e : Evidence) :
    review check_4379b9a28128_47 e = .refer ↔ directs check_4379b9a28128_47 e :=
  refer_iff check_4379b9a28128_47 e
example : tests check_4379b9a28128_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_97e01ac587f5_56 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_97e01ac587f5_56 (e : Evidence) :
    review check_97e01ac587f5_56 e = .refer ↔ directs check_97e01ac587f5_56 e :=
  refer_iff check_97e01ac587f5_56 e
example : tests check_97e01ac587f5_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_938f4dc14bcd_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_938f4dc14bcd_49 (e : Evidence) :
    review check_938f4dc14bcd_49 e = .refer ↔ directs check_938f4dc14bcd_49 e :=
  refer_iff check_938f4dc14bcd_49 e
example : tests check_938f4dc14bcd_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_4a0c77326696_59 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_4a0c77326696_59 (e : Evidence) :
    review check_4a0c77326696_59 e = .refer ↔ directs check_4a0c77326696_59 e :=
  refer_iff check_4a0c77326696_59 e
example : tests check_4a0c77326696_59 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_f3c20823b84a_66 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_f3c20823b84a_66 (e : Evidence) :
    review check_f3c20823b84a_66 e = .refer ↔ directs check_f3c20823b84a_66 e :=
  refer_iff check_f3c20823b84a_66 e
example : tests check_f3c20823b84a_66 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二条（节选）　地方性法规对林地、草地承包另有规定的，从其规定。
另有规定转致核对
-/
def check_3f743455ffc4_2 : Rule := ⟨"", "地方性法规对林地、草地承包", "另有规定", .alternative⟩
theorem rule_3f743455ffc4_2 (e : Evidence) :
    review check_3f743455ffc4_2 e = .refer ↔ directs check_3f743455ffc4_2 e :=
  refer_iff check_3f743455ffc4_2 e
example : tests check_3f743455ffc4_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十九条（节选）　违反本办法规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_caa763980188_49 : Rule := ⟨"违反本办法规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_caa763980188_49 (e : Evidence) :
    review check_caa763980188_49 e = .refer ↔ directs check_caa763980188_49 e :=
  refer_iff check_caa763980188_49 e
example : tests check_caa763980188_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三十五条（节选）　违反本办法规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_d9776e78a871_35 : Rule := ⟨"违反本办法规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_d9776e78a871_35 (e : Evidence) :
    review check_d9776e78a871_35 e = .refer ↔ directs check_d9776e78a871_35 e :=
  refer_iff check_d9776e78a871_35 e
example : tests check_d9776e78a871_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十七条（节选）　违反本办法的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_cb302f924219_27 : Rule := ⟨"违反本办法的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_cb302f924219_27 (e : Evidence) :
    review check_cb302f924219_27 e = .refer ↔ directs check_cb302f924219_27 e :=
  refer_iff check_cb302f924219_27 e
example : tests check_cb302f924219_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第二十条（节选）　违反本办法规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_47495c5b81e5_20 : Rule := ⟨"违反本办法规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_47495c5b81e5_20 (e : Evidence) :
    review check_47495c5b81e5_20 e = .refer ↔ directs check_47495c5b81e5_20 e :=
  refer_iff check_47495c5b81e5_20 e
example : tests check_47495c5b81e5_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_640598eb8fb8_45 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_640598eb8fb8_45 (e : Evidence) :
    review check_640598eb8fb8_45 e = .refer ↔ directs check_640598eb8fb8_45 e :=
  refer_iff check_640598eb8fb8_45 e
example : tests check_640598eb8fb8_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第四十四条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a8790f13aa39_44 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_a8790f13aa39_44 (e : Evidence) :
    review check_a8790f13aa39_44 e = .refer ↔ directs check_a8790f13aa39_44 e :=
  refer_iff check_a8790f13aa39_44 e
example : tests check_a8790f13aa39_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_bc22e5c01edd_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_bc22e5c01edd_40 (e : Evidence) :
    review check_bc22e5c01edd_40 e = .refer ↔ directs check_bc22e5c01edd_40 e :=
  refer_iff check_bc22e5c01edd_40 e
example : tests check_bc22e5c01edd_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_fe9300b3a859_31 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_fe9300b3a859_31 (e : Evidence) :
    review check_fe9300b3a859_31 e = .refer ↔ directs check_fe9300b3a859_31 e :=
  refer_iff check_fe9300b3a859_31 e
example : tests check_fe9300b3a859_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a87929740bc3_49 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_a87929740bc3_49 (e : Evidence) :
    review check_a87929740bc3_49 e = .refer ↔ directs check_a87929740bc3_49 e :=
  refer_iff check_a87929740bc3_49 e
example : tests check_a87929740bc3_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_6da46b3c6fbf_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_6da46b3c6fbf_43 (e : Evidence) :
    review check_6da46b3c6fbf_43 e = .refer ↔ directs check_6da46b3c6fbf_43 e :=
  refer_iff check_6da46b3c6fbf_43 e
example : tests check_6da46b3c6fbf_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二条（节选）　国家对大中型水电站的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_a5ccae2ed23d_2 : Rule := ⟨"", "国家对大中型水电站的管理", "另有规定", .alternative⟩
theorem rule_a5ccae2ed23d_2 (e : Evidence) :
    review check_a5ccae2ed23d_2 e = .refer ↔ directs check_a5ccae2ed23d_2 e :=
  refer_iff check_a5ccae2ed23d_2 e
example : tests check_a5ccae2ed23d_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a5ccae2ed23d_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_a5ccae2ed23d_31 (e : Evidence) :
    review check_a5ccae2ed23d_31 e = .refer ↔ directs check_a5ccae2ed23d_31 e :=
  refer_iff check_a5ccae2ed23d_31 e
example : tests check_a5ccae2ed23d_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_673cae17021f_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_673cae17021f_35 (e : Evidence) :
    review check_673cae17021f_35 e = .refer ↔ directs check_673cae17021f_35 e :=
  refer_iff check_673cae17021f_35 e
example : tests check_673cae17021f_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二条（节选）　法律、法规对森林、草原消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_355d2b53d59e_2 : Rule := ⟨"", "法律、法规对森林、草原消防工作", "另有规定", .alternative⟩
theorem rule_355d2b53d59e_2 (e : Evidence) :
    review check_355d2b53d59e_2 e = .refer ↔ directs check_355d2b53d59e_2 e :=
  refer_iff check_355d2b53d59e_2 e
example : tests check_355d2b53d59e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_74002ef5e9ea_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_74002ef5e9ea_23 (e : Evidence) :
    review check_74002ef5e9ea_23 e = .refer ↔ directs check_74002ef5e9ea_23 e :=
  refer_iff check_74002ef5e9ea_23 e
example : tests check_74002ef5e9ea_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_886bc59cec07_50 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_886bc59cec07_50 (e : Evidence) :
    review check_886bc59cec07_50 e = .refer ↔ directs check_886bc59cec07_50 e :=
  refer_iff check_886bc59cec07_50 e
example : tests check_886bc59cec07_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第四十四条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_5b2da4494e73_44 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_5b2da4494e73_44 (e : Evidence) :
    review check_5b2da4494e73_44 e = .refer ↔ directs check_5b2da4494e73_44 e :=
  refer_iff check_5b2da4494e73_44 e
example : tests check_5b2da4494e73_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第七十七条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_e5747f0801cf_77 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_e5747f0801cf_77 (e : Evidence) :
    review check_e5747f0801cf_77 e = .refer ↔ directs check_e5747f0801cf_77 e :=
  refer_iff check_e5747f0801cf_77 e
example : tests check_e5747f0801cf_77 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第六十五条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_d11045ed66cf_65 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_d11045ed66cf_65 (e : Evidence) :
    review check_d11045ed66cf_65 e = .refer ↔ directs check_d11045ed66cf_65 e :=
  refer_iff check_d11045ed66cf_65 e
example : tests check_d11045ed66cf_65 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_78c568db1442_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_78c568db1442_34 (e : Evidence) :
    review check_78c568db1442_34 e = .refer ↔ directs check_78c568db1442_34 e :=
  refer_iff check_78c568db1442_34 e
example : tests check_78c568db1442_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_f59bb485620d_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_f59bb485620d_43 (e : Evidence) :
    review check_f59bb485620d_43 e = .refer ↔ directs check_f59bb485620d_43 e :=
  refer_iff check_f59bb485620d_43 e
example : tests check_f59bb485620d_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第二十八条（节选）　违反本条例规定，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0c10d2f0eeb1_28 : Rule := ⟨"违反本条例规定，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_0c10d2f0eeb1_28 (e : Evidence) :
    review check_0c10d2f0eeb1_28 e = .refer ↔ directs check_0c10d2f0eeb1_28 e :=
  refer_iff check_0c10d2f0eeb1_28 e
example : tests check_0c10d2f0eeb1_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第五十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_dc3f6704bba5_53 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_dc3f6704bba5_53 (e : Evidence) :
    review check_dc3f6704bba5_53 e = .refer ↔ directs check_dc3f6704bba5_53 e :=
  refer_iff check_dc3f6704bba5_53 e
example : tests check_dc3f6704bba5_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_522700cae99f_52 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_522700cae99f_52 (e : Evidence) :
    review check_522700cae99f_52 e = .refer ↔ directs check_522700cae99f_52 e :=
  refer_iff check_522700cae99f_52 e
example : tests check_522700cae99f_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_2cfdc4feda78_22 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_2cfdc4feda78_22 (e : Evidence) :
    review check_2cfdc4feda78_22 e = .refer ↔ directs check_2cfdc4feda78_22 e :=
  refer_iff check_2cfdc4feda78_22 e
example : tests check_2cfdc4feda78_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_485e4db4bdc5_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_485e4db4bdc5_39 (e : Evidence) :
    review check_485e4db4bdc5_39 e = .refer ↔ directs check_485e4db4bdc5_39 e :=
  refer_iff check_485e4db4bdc5_39 e
example : tests check_485e4db4bdc5_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c62b7ada4f1a_52 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_c62b7ada4f1a_52 (e : Evidence) :
    review check_c62b7ada4f1a_52 e = .refer ↔ directs check_c62b7ada4f1a_52 e :=
  refer_iff check_c62b7ada4f1a_52 e
example : tests check_c62b7ada4f1a_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第二十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_5b672b06cc6b_20 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_5b672b06cc6b_20 (e : Evidence) :
    review check_5b672b06cc6b_20 e = .refer ↔ directs check_5b672b06cc6b_20 e :=
  refer_iff check_5b672b06cc6b_20 e
example : tests check_5b672b06cc6b_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_3b67ee5ada2f_28 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_3b67ee5ada2f_28 (e : Evidence) :
    review check_3b67ee5ada2f_28 e = .refer ↔ directs check_3b67ee5ada2f_28 e :=
  refer_iff check_3b67ee5ada2f_28 e
example : tests check_3b67ee5ada2f_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_66dc5d6ff3a0_50 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_66dc5d6ff3a0_50 (e : Evidence) :
    review check_66dc5d6ff3a0_50 e = .refer ↔ directs check_66dc5d6ff3a0_50 e :=
  refer_iff check_66dc5d6ff3a0_50 e
example : tests check_66dc5d6ff3a0_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第二十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_3080f840915f_20 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_3080f840915f_20 (e : Evidence) :
    review check_3080f840915f_20 e = .refer ↔ directs check_3080f840915f_20 e :=
  refer_iff check_3080f840915f_20 e
example : tests check_3080f840915f_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_53400582515a_46 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_53400582515a_46 (e : Evidence) :
    review check_53400582515a_46 e = .refer ↔ directs check_53400582515a_46 e :=
  refer_iff check_53400582515a_46 e
example : tests check_53400582515a_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第五十一条（节选）　违反本条例的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_5c83bb455641_51 : Rule := ⟨"违反本条例的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_5c83bb455641_51 (e : Evidence) :
    review check_5c83bb455641_51 e = .refer ↔ directs check_5c83bb455641_51 e :=
  refer_iff check_5c83bb455641_51 e
example : tests check_5c83bb455641_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第六十条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0da8de37db15_60 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_0da8de37db15_60 (e : Evidence) :
    review check_0da8de37db15_60 e = .refer ↔ directs check_0da8de37db15_60 e :=
  refer_iff check_0da8de37db15_60 e
example : tests check_0da8de37db15_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第三十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_90d2ae39de53_33 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_90d2ae39de53_33 (e : Evidence) :
    review check_90d2ae39de53_33 e = .refer ↔ directs check_90d2ae39de53_33 e :=
  refer_iff check_90d2ae39de53_33 e
example : tests check_90d2ae39de53_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_356f829d330f_41 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_356f829d330f_41 (e : Evidence) :
    review check_356f829d330f_41 e = .refer ↔ directs check_356f829d330f_41 e :=
  refer_iff check_356f829d330f_41 e
example : tests check_356f829d330f_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_138ffd036f79_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_138ffd036f79_37 (e : Evidence) :
    review check_138ffd036f79_37 e = .refer ↔ directs check_138ffd036f79_37 e :=
  refer_iff check_138ffd036f79_37 e
example : tests check_138ffd036f79_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c25e3eea7ada_51 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c25e3eea7ada_51 (e : Evidence) :
    review check_c25e3eea7ada_51 e = .refer ↔ directs check_c25e3eea7ada_51 e :=
  refer_iff check_c25e3eea7ada_51 e
example : tests check_c25e3eea7ada_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十七条（节选）　违反本条例规定，法律法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_32250ed8d37c_47 : Rule := ⟨"违反本条例规定，", "法律法规", "已经规定法律责任", .liability⟩
theorem rule_32250ed8d37c_47 (e : Evidence) :
    review check_32250ed8d37c_47 e = .refer ↔ directs check_32250ed8d37c_47 e :=
  refer_iff check_32250ed8d37c_47 e
example : tests check_32250ed8d37c_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_58cc30052bb3_31 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_58cc30052bb3_31 (e : Evidence) :
    review check_58cc30052bb3_31 e = .refer ↔ directs check_58cc30052bb3_31 e :=
  refer_iff check_58cc30052bb3_31 e
example : tests check_58cc30052bb3_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
