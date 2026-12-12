import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1a4ffbbdf7ea_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1a4ffbbdf7ea_33 (e : Evidence) :
    review check_1a4ffbbdf7ea_33 e = .refer ↔ directs check_1a4ffbbdf7ea_33 e :=
  refer_iff check_1a4ffbbdf7ea_33 e
example : tests check_1a4ffbbdf7ea_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第二十四条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fa5b38d0eb39_24 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_fa5b38d0eb39_24 (e : Evidence) :
    review check_fa5b38d0eb39_24 e = .refer ↔ directs check_fa5b38d0eb39_24 e :=
  refer_iff check_fa5b38d0eb39_24 e
example : tests check_fa5b38d0eb39_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第十八条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9afbb6882797_18 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_9afbb6882797_18 (e : Evidence) :
    review check_9afbb6882797_18 e = .refer ↔ directs check_9afbb6882797_18 e :=
  refer_iff check_9afbb6882797_18 e
example : tests check_9afbb6882797_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第二十四条（节选）　违反本条例有关规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_44e3c0022ed4_24 : Rule := ⟨"违反本条例有关规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_44e3c0022ed4_24 (e : Evidence) :
    review check_44e3c0022ed4_24 e = .refer ↔ directs check_44e3c0022ed4_24 e :=
  refer_iff check_44e3c0022ed4_24 e
example : tests check_44e3c0022ed4_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文节选
第十六条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7077e3a24dc4_16 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_7077e3a24dc4_16 (e : Evidence) :
    review check_7077e3a24dc4_16 e = .refer ↔ directs check_7077e3a24dc4_16 e :=
  refer_iff check_7077e3a24dc4_16 e
example : tests check_7077e3a24dc4_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_e11cdba5adc5_23 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有规定", .existing⟩
theorem rule_e11cdba5adc5_23 (e : Evidence) :
    review check_e11cdba5adc5_23 e = .refer ↔ directs check_e11cdba5adc5_23 e :=
  refer_iff check_e11cdba5adc5_23 e
example : tests check_e11cdba5adc5_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_410af4dcbffe_17 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_410af4dcbffe_17 (e : Evidence) :
    review check_410af4dcbffe_17 e = .refer ↔ directs check_410af4dcbffe_17 e :=
  refer_iff check_410af4dcbffe_17 e
example : tests check_410af4dcbffe_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十六条（节选）　在大运河遗产的保护范围和建设控制地带内进行工程建设或者开展利用活动，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_0731239c3c7e_16 : Rule := ⟨"在大运河遗产的保护范围和建设控制地带内进行工程建设或者开展利用活动，", "法律、法规", "已有规定", .existing⟩
theorem rule_0731239c3c7e_16 (e : Evidence) :
    review check_0731239c3c7e_16 e = .refer ↔ directs check_0731239c3c7e_16 e :=
  refer_iff check_0731239c3c7e_16 e
example : tests check_0731239c3c7e_16 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第二十条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_93a09c89a283_20 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_93a09c89a283_20 (e : Evidence) :
    review check_93a09c89a283_20 e = .refer ↔ directs check_93a09c89a283_20 e :=
  refer_iff check_93a09c89a283_20 e
example : tests check_93a09c89a283_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2a059e1b9798_26 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2a059e1b9798_26 (e : Evidence) :
    review check_2a059e1b9798_26 e = .refer ↔ directs check_2a059e1b9798_26 e :=
  refer_iff check_2a059e1b9798_26 e
example : tests check_2a059e1b9798_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第十六条（节选）　违反本条例的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b6589fee1801_16 : Rule := ⟨"违反本条例的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b6589fee1801_16 (e : Evidence) :
    review check_b6589fee1801_16 e = .refer ↔ directs check_b6589fee1801_16 e :=
  refer_iff check_b6589fee1801_16 e
example : tests check_b6589fee1801_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5af9795e48ed_19 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5af9795e48ed_19 (e : Evidence) :
    review check_5af9795e48ed_19 e = .refer ↔ directs check_5af9795e48ed_19 e :=
  refer_iff check_5af9795e48ed_19 e
example : tests check_5af9795e48ed_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第十七条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_29dd184984ab_17 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_29dd184984ab_17 (e : Evidence) :
    review check_29dd184984ab_17 e = .refer ↔ directs check_29dd184984ab_17 e :=
  refer_iff check_29dd184984ab_17 e
example : tests check_29dd184984ab_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_91d68ef1e1d6_18 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_91d68ef1e1d6_18 (e : Evidence) :
    review check_91d68ef1e1d6_18 e = .refer ↔ directs check_91d68ef1e1d6_18 e :=
  refer_iff check_91d68ef1e1d6_18 e
example : tests check_91d68ef1e1d6_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
