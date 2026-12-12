import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2e6147f04e90_23 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2e6147f04e90_23 (e : Evidence) :
    review check_2e6147f04e90_23 e = .refer ↔ directs check_2e6147f04e90_23 e :=
  refer_iff check_2e6147f04e90_23 e
example : tests check_2e6147f04e90_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第二十八条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_839a5fcdf7d8_28 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_839a5fcdf7d8_28 (e : Evidence) :
    review check_839a5fcdf7d8_28 e = .refer ↔ directs check_839a5fcdf7d8_28 e :=
  refer_iff check_839a5fcdf7d8_28 e
example : tests check_839a5fcdf7d8_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a584eab4605a_5 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a584eab4605a_5 (e : Evidence) :
    review check_a584eab4605a_5 e = .refer ↔ directs check_a584eab4605a_5 e :=
  refer_iff check_a584eab4605a_5 e
example : tests check_a584eab4605a_5 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第二十八条（节选）　违反本条例规定的行为，相关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_81adc6cd3826_28 : Rule := ⟨"违反本条例规定的行为，", "相关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_81adc6cd3826_28 (e : Evidence) :
    review check_81adc6cd3826_28 e = .refer ↔ directs check_81adc6cd3826_28 e :=
  refer_iff check_81adc6cd3826_28 e
example : tests check_81adc6cd3826_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_30d928cca349_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_30d928cca349_40 (e : Evidence) :
    review check_30d928cca349_40 e = .refer ↔ directs check_30d928cca349_40 e :=
  refer_iff check_30d928cca349_40 e
example : tests check_30d928cca349_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第十九条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dcc52cd1a220_19 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_dcc52cd1a220_19 (e : Evidence) :
    review check_dcc52cd1a220_19 e = .refer ↔ directs check_dcc52cd1a220_19 e :=
  refer_iff check_dcc52cd1a220_19 e
example : tests check_dcc52cd1a220_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文节选
第十四条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_270a9c4cfc08_14 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_270a9c4cfc08_14 (e : Evidence) :
    review check_270a9c4cfc08_14 e = .refer ↔ directs check_270a9c4cfc08_14 e :=
  refer_iff check_270a9c4cfc08_14 e
example : tests check_270a9c4cfc08_14 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十四条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_515ba591fc22_54 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_515ba591fc22_54 (e : Evidence) :
    review check_515ba591fc22_54 e = .refer ↔ directs check_515ba591fc22_54 e :=
  refer_iff check_515ba591fc22_54 e
example : tests check_515ba591fc22_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第二十七条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3a127ea42977_27 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3a127ea42977_27 (e : Evidence) :
    review check_3a127ea42977_27 e = .refer ↔ directs check_3a127ea42977_27 e :=
  refer_iff check_3a127ea42977_27 e
example : tests check_3a127ea42977_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5fe519a4b377_31 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5fe519a4b377_31 (e : Evidence) :
    review check_5fe519a4b377_31 e = .refer ↔ directs check_5fe519a4b377_31 e :=
  refer_iff check_5fe519a4b377_31 e
example : tests check_5fe519a4b377_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第三条（节选）　革命遗址中属于烈士纪念设施、不可移动文物和历史建筑、传统建筑的保护、管理和利用，相关法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_73fbb7c1012e_3 : Rule := ⟨"革命遗址中属于烈士纪念设施、不可移动文物和历史建筑、传统建筑的保护、管理和利用，", "相关法律、法规", "另有规定", .alternative⟩
theorem rule_73fbb7c1012e_3 (e : Evidence) :
    review check_73fbb7c1012e_3 e = .refer ↔ directs check_73fbb7c1012e_3 e :=
  refer_iff check_73fbb7c1012e_3 e
example : tests check_73fbb7c1012e_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_73fbb7c1012e_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_73fbb7c1012e_33 (e : Evidence) :
    review check_73fbb7c1012e_33 e = .refer ↔ directs check_73fbb7c1012e_33 e :=
  refer_iff check_73fbb7c1012e_33 e
example : tests check_73fbb7c1012e_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e73df4ca2105_31 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e73df4ca2105_31 (e : Evidence) :
    review check_e73df4ca2105_31 e = .refer ↔ directs check_e73df4ca2105_31 e :=
  refer_iff check_e73df4ca2105_31 e
example : tests check_e73df4ca2105_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
