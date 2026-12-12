import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c6dcdc1f69a7_28 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c6dcdc1f69a7_28 (e : Evidence) :
    review check_c6dcdc1f69a7_28 e = .refer ↔ directs check_c6dcdc1f69a7_28 e :=
  refer_iff check_c6dcdc1f69a7_28 e
example : tests check_c6dcdc1f69a7_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4757eb847b6e_23 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4757eb847b6e_23 (e : Evidence) :
    review check_4757eb847b6e_23 e = .refer ↔ directs check_4757eb847b6e_23 e :=
  refer_iff check_4757eb847b6e_23 e
example : tests check_4757eb847b6e_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7a0e1e066337_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_7a0e1e066337_35 (e : Evidence) :
    review check_7a0e1e066337_35 e = .refer ↔ directs check_7a0e1e066337_35 e :=
  refer_iff check_7a0e1e066337_35 e
example : tests check_7a0e1e066337_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0f1d40b64078_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0f1d40b64078_40 (e : Evidence) :
    review check_0f1d40b64078_40 e = .refer ↔ directs check_0f1d40b64078_40 e :=
  refer_iff check_0f1d40b64078_40 e
example : tests check_0f1d40b64078_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e82a6e792077_28 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e82a6e792077_28 (e : Evidence) :
    review check_e82a6e792077_28 e = .refer ↔ directs check_e82a6e792077_28 e :=
  refer_iff check_e82a6e792077_28 e
example : tests check_e82a6e792077_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_595fdbf562f6_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_595fdbf562f6_37 (e : Evidence) :
    review check_595fdbf562f6_37 e = .refer ↔ directs check_595fdbf562f6_37 e :=
  refer_iff check_595fdbf562f6_37 e
example : tests check_595fdbf562f6_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c360b4b296aa_29 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c360b4b296aa_29 (e : Evidence) :
    review check_c360b4b296aa_29 e = .refer ↔ directs check_c360b4b296aa_29 e :=
  refer_iff check_c360b4b296aa_29 e
example : tests check_c360b4b296aa_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4b20664d0edc_47 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4b20664d0edc_47 (e : Evidence) :
    review check_4b20664d0edc_47 e = .refer ↔ directs check_4b20664d0edc_47 e :=
  refer_iff check_4b20664d0edc_47 e
example : tests check_4b20664d0edc_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8e345b48dcf6_75 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_8e345b48dcf6_75 (e : Evidence) :
    review check_8e345b48dcf6_75 e = .refer ↔ directs check_8e345b48dcf6_75 e :=
  refer_iff check_8e345b48dcf6_75 e
example : tests check_8e345b48dcf6_75 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_52f1fd04151d_37 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_52f1fd04151d_37 (e : Evidence) :
    review check_52f1fd04151d_37 e = .refer ↔ directs check_52f1fd04151d_37 e :=
  refer_iff check_52f1fd04151d_37 e
example : tests check_52f1fd04151d_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bc287a6484ac_44 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bc287a6484ac_44 (e : Evidence) :
    review check_bc287a6484ac_44 e = .refer ↔ directs check_bc287a6484ac_44 e :=
  refer_iff check_bc287a6484ac_44 e
example : tests check_bc287a6484ac_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_613df14624c2_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_613df14624c2_33 (e : Evidence) :
    review check_613df14624c2_33 e = .refer ↔ directs check_613df14624c2_33 e :=
  refer_iff check_613df14624c2_33 e
example : tests check_613df14624c2_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_eaa655a05615_39 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_eaa655a05615_39 (e : Evidence) :
    review check_eaa655a05615_39 e = .refer ↔ directs check_eaa655a05615_39 e :=
  refer_iff check_eaa655a05615_39 e
example : tests check_eaa655a05615_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
