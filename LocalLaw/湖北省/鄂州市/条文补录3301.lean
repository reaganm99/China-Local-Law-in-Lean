import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第七条（节选）　法律对设区的市制定法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_0e62c40738f6_7 : Rule := ⟨"", "法律对设区的市制定法规的事项", "另有规定", .alternative⟩
theorem rule_0e62c40738f6_7 (e : Evidence) :
    review check_0e62c40738f6_7 e = .refer ↔ directs check_0e62c40738f6_7 e :=
  refer_iff check_0e62c40738f6_7 e
example : tests check_0e62c40738f6_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第三十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_ed78a2cbabdc_30 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_ed78a2cbabdc_30 (e : Evidence) :
    review check_ed78a2cbabdc_30 e = .refer ↔ directs check_ed78a2cbabdc_30 e :=
  refer_iff check_ed78a2cbabdc_30 e
example : tests check_ed78a2cbabdc_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十三条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_e953b6735b21_33 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_e953b6735b21_33 (e : Evidence) :
    review check_e953b6735b21_33 e = .refer ↔ directs check_e953b6735b21_33 e :=
  refer_iff check_e953b6735b21_33 e
example : tests check_e953b6735b21_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_4cf09c1a358b_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_4cf09c1a358b_31 (e : Evidence) :
    review check_4cf09c1a358b_31 e = .refer ↔ directs check_4cf09c1a358b_31 e :=
  refer_iff check_4cf09c1a358b_31 e
example : tests check_4cf09c1a358b_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第二十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_07c1cb5ad336_24 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_07c1cb5ad336_24 (e : Evidence) :
    review check_07c1cb5ad336_24 e = .refer ↔ directs check_07c1cb5ad336_24 e :=
  refer_iff check_07c1cb5ad336_24 e
example : tests check_07c1cb5ad336_24 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_abfb1bdaf2ed_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_abfb1bdaf2ed_31 (e : Evidence) :
    review check_abfb1bdaf2ed_31 e = .refer ↔ directs check_abfb1bdaf2ed_31 e :=
  refer_iff check_abfb1bdaf2ed_31 e
example : tests check_abfb1bdaf2ed_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第四十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_2def3514f422_46 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_2def3514f422_46 (e : Evidence) :
    review check_2def3514f422_46 e = .refer ↔ directs check_2def3514f422_46 e :=
  refer_iff check_2def3514f422_46 e
example : tests check_2def3514f422_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f56d63836b01_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_f56d63836b01_31 (e : Evidence) :
    review check_f56d63836b01_31 e = .refer ↔ directs check_f56d63836b01_31 e :=
  refer_iff check_f56d63836b01_31 e
example : tests check_f56d63836b01_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_749cfb72197b_35 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_749cfb72197b_35 (e : Evidence) :
    review check_749cfb72197b_35 e = .refer ↔ directs check_749cfb72197b_35 e :=
  refer_iff check_749cfb72197b_35 e
example : tests check_749cfb72197b_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第二十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_641d34ee6e63_23 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_641d34ee6e63_23 (e : Evidence) :
    review check_641d34ee6e63_23 e = .refer ↔ directs check_641d34ee6e63_23 e :=
  refer_iff check_641d34ee6e63_23 e
example : tests check_641d34ee6e63_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
