import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_13b9d075f0b8_25 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_13b9d075f0b8_25 (e : Evidence) :
    review check_13b9d075f0b8_25 e = .refer ↔ directs check_13b9d075f0b8_25 e :=
  refer_iff check_13b9d075f0b8_25 e
example : tests check_13b9d075f0b8_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二十九条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_19c6fb9332c4_29 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_19c6fb9332c4_29 (e : Evidence) :
    review check_19c6fb9332c4_29 e = .refer ↔ directs check_19c6fb9332c4_29 e :=
  refer_iff check_19c6fb9332c4_29 e
example : tests check_19c6fb9332c4_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b7005fb61a04_41 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b7005fb61a04_41 (e : Evidence) :
    review check_b7005fb61a04_41 e = .refer ↔ directs check_b7005fb61a04_41 e :=
  refer_iff check_b7005fb61a04_41 e
example : tests check_b7005fb61a04_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第四十条（节选）　违反本条例规定的行为，有关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4b0f51f78fb4_40 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4b0f51f78fb4_40 (e : Evidence) :
    review check_4b0f51f78fb4_40 e = .refer ↔ directs check_4b0f51f78fb4_40 e :=
  refer_iff check_4b0f51f78fb4_40 e
example : tests check_4b0f51f78fb4_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第四十一条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1c458dddcc82_41 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1c458dddcc82_41 (e : Evidence) :
    review check_1c458dddcc82_41 e = .refer ↔ directs check_1c458dddcc82_41 e :=
  refer_iff check_1c458dddcc82_41 e
example : tests check_1c458dddcc82_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_982e4f2c8726_32 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_982e4f2c8726_32 (e : Evidence) :
    review check_982e4f2c8726_32 e = .refer ↔ directs check_982e4f2c8726_32 e :=
  refer_iff check_982e4f2c8726_32 e
example : tests check_982e4f2c8726_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第二条（节选）　法律、法规对风景名胜区、森林公园、林地等另有规定的，从其规定。
另有规定转致核对
-/
def check_18d95c5a4659_2 : Rule := ⟨"", "法律、法规对风景名胜区、森林公园、林地等", "另有规定", .alternative⟩
theorem rule_18d95c5a4659_2 (e : Evidence) :
    review check_18d95c5a4659_2 e = .refer ↔ directs check_18d95c5a4659_2 e :=
  refer_iff check_18d95c5a4659_2 e
example : tests check_18d95c5a4659_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e7d352b9b692_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e7d352b9b692_40 (e : Evidence) :
    review check_e7d352b9b692_40 e = .refer ↔ directs check_e7d352b9b692_40 e :=
  refer_iff check_e7d352b9b692_40 e
example : tests check_e7d352b9b692_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第十六条（节选）　违反本规定的行为，有关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_411f5f8d79e5_16 : Rule := ⟨"违反本规定的行为，", "有关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_411f5f8d79e5_16 (e : Evidence) :
    review check_411f5f8d79e5_16 e = .refer ↔ directs check_411f5f8d79e5_16 e :=
  refer_iff check_411f5f8d79e5_16 e
example : tests check_411f5f8d79e5_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第三十四条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1fa2ea23285b_34 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1fa2ea23285b_34 (e : Evidence) :
    review check_1fa2ea23285b_34 e = .refer ↔ directs check_1fa2ea23285b_34 e :=
  refer_iff check_1fa2ea23285b_34 e
example : tests check_1fa2ea23285b_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第十四条（节选）　违反本规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b17fc38c2c0d_14 : Rule := ⟨"违反本规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_b17fc38c2c0d_14 (e : Evidence) :
    review check_b17fc38c2c0d_14 e = .refer ↔ directs check_b17fc38c2c0d_14 e :=
  refer_iff check_b17fc38c2c0d_14 e
example : tests check_b17fc38c2c0d_14 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第五十二条（节选）　违反本条例规定的行为，有关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_40bd46e35bce_52 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_40bd46e35bce_52 (e : Evidence) :
    review check_40bd46e35bce_52 e = .refer ↔ directs check_40bd46e35bce_52 e :=
  refer_iff check_40bd46e35bce_52 e
example : tests check_40bd46e35bce_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第二十五条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3bfcc3faa787_25 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_3bfcc3faa787_25 (e : Evidence) :
    review check_3bfcc3faa787_25 e = .refer ↔ directs check_3bfcc3faa787_25 e :=
  refer_iff check_3bfcc3faa787_25 e
example : tests check_3bfcc3faa787_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f84fb5fab109_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f84fb5fab109_37 (e : Evidence) :
    review check_f84fb5fab109_37 e = .refer ↔ directs check_f84fb5fab109_37 e :=
  refer_iff check_f84fb5fab109_37 e
example : tests check_f84fb5fab109_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4d16a80d1738_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4d16a80d1738_33 (e : Evidence) :
    review check_4d16a80d1738_33 e = .refer ↔ directs check_4d16a80d1738_33 e :=
  refer_iff check_4d16a80d1738_33 e
example : tests check_4d16a80d1738_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第二十一条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0bf9c85e0836_21 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0bf9c85e0836_21 (e : Evidence) :
    review check_0bf9c85e0836_21 e = .refer ↔ directs check_0bf9c85e0836_21 e :=
  refer_iff check_0bf9c85e0836_21 e
example : tests check_0bf9c85e0836_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第十九条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_63cf93276334_19 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_63cf93276334_19 (e : Evidence) :
    review check_63cf93276334_19 e = .refer ↔ directs check_63cf93276334_19 e :=
  refer_iff check_63cf93276334_19 e
example : tests check_63cf93276334_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
