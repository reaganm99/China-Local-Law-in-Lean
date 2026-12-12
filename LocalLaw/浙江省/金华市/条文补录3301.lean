import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_97f0a9cbc776_25 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_97f0a9cbc776_25 (e : Evidence) :
    review check_97f0a9cbc776_25 e = .refer ↔ directs check_97f0a9cbc776_25 e :=
  refer_iff check_97f0a9cbc776_25 e
example : tests check_97f0a9cbc776_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_acbe2022b5f8_22 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_acbe2022b5f8_22 (e : Evidence) :
    review check_acbe2022b5f8_22 e = .refer ↔ directs check_acbe2022b5f8_22 e :=
  refer_iff check_acbe2022b5f8_22 e
example : tests check_acbe2022b5f8_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_caf39de3900f_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_caf39de3900f_34 (e : Evidence) :
    review check_caf39de3900f_34 e = .refer ↔ directs check_caf39de3900f_34 e :=
  refer_iff check_caf39de3900f_34 e
example : tests check_caf39de3900f_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第二十二条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4b009fa80391_22 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4b009fa80391_22 (e : Evidence) :
    review check_4b009fa80391_22 e = .refer ↔ directs check_4b009fa80391_22 e :=
  refer_iff check_4b009fa80391_22 e
example : tests check_4b009fa80391_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第二十二条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_51bfe6fd98bd_22 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_51bfe6fd98bd_22 (e : Evidence) :
    review check_51bfe6fd98bd_22 e = .refer ↔ directs check_51bfe6fd98bd_22 e :=
  refer_iff check_51bfe6fd98bd_22 e
example : tests check_51bfe6fd98bd_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、森林公园、水源保护区、湿地公园等绿化另有规定的，从其规定。
另有规定转致核对
-/
def check_76c62f684cd1_2 : Rule := ⟨"", "法律、法规对自然保护区、风景名胜区、森林公园、水源保护区、湿地公园等绿化", "另有规定", .alternative⟩
theorem rule_76c62f684cd1_2 (e : Evidence) :
    review check_76c62f684cd1_2 e = .refer ↔ directs check_76c62f684cd1_2 e :=
  refer_iff check_76c62f684cd1_2 e
example : tests check_76c62f684cd1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_76c62f684cd1_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_76c62f684cd1_34 (e : Evidence) :
    review check_76c62f684cd1_34 e = .refer ↔ directs check_76c62f684cd1_34 e :=
  refer_iff check_76c62f684cd1_34 e
example : tests check_76c62f684cd1_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第二十五条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ff0cf2901f4f_25 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ff0cf2901f4f_25 (e : Evidence) :
    review check_ff0cf2901f4f_25 e = .refer ↔ directs check_ff0cf2901f4f_25 e :=
  refer_iff check_ff0cf2901f4f_25 e
example : tests check_ff0cf2901f4f_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cf9ac6fcf076_30 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_cf9ac6fcf076_30 (e : Evidence) :
    review check_cf9ac6fcf076_30 e = .refer ↔ directs check_cf9ac6fcf076_30 e :=
  refer_iff check_cf9ac6fcf076_30 e
example : tests check_cf9ac6fcf076_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1c4d12b4644d_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1c4d12b4644d_37 (e : Evidence) :
    review check_1c4d12b4644d_37 e = .refer ↔ directs check_1c4d12b4644d_37 e :=
  refer_iff check_1c4d12b4644d_37 e
example : tests check_1c4d12b4644d_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9e23f9250b2d_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9e23f9250b2d_33 (e : Evidence) :
    review check_9e23f9250b2d_33 e = .refer ↔ directs check_9e23f9250b2d_33 e :=
  refer_iff check_9e23f9250b2d_33 e
example : tests check_9e23f9250b2d_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_35b2ebe6b803_28 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_35b2ebe6b803_28 (e : Evidence) :
    review check_35b2ebe6b803_28 e = .refer ↔ directs check_35b2ebe6b803_28 e :=
  refer_iff check_35b2ebe6b803_28 e
example : tests check_35b2ebe6b803_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9d30557dfcb1_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9d30557dfcb1_43 (e : Evidence) :
    review check_9d30557dfcb1_43 e = .refer ↔ directs check_9d30557dfcb1_43 e :=
  refer_iff check_9d30557dfcb1_43 e
example : tests check_9d30557dfcb1_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d935fa7b2b65_24 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d935fa7b2b65_24 (e : Evidence) :
    review check_d935fa7b2b65_24 e = .refer ↔ directs check_d935fa7b2b65_24 e :=
  refer_iff check_d935fa7b2b65_24 e
example : tests check_d935fa7b2b65_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c75a32c3a4b7_25 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c75a32c3a4b7_25 (e : Evidence) :
    review check_c75a32c3a4b7_25 e = .refer ↔ directs check_c75a32c3a4b7_25 e :=
  refer_iff check_c75a32c3a4b7_25 e
example : tests check_c75a32c3a4b7_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f0df844969d1_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f0df844969d1_40 (e : Evidence) :
    review check_f0df844969d1_40 e = .refer ↔ directs check_f0df844969d1_40 e :=
  refer_iff check_f0df844969d1_40 e
example : tests check_f0df844969d1_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
