import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_3d1a6aedcaf1_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_3d1a6aedcaf1_39 (e : Evidence) :
    review check_3d1a6aedcaf1_39 e = .refer ↔ directs check_3d1a6aedcaf1_39 e :=
  refer_iff check_3d1a6aedcaf1_39 e
example : tests check_3d1a6aedcaf1_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c8919a5c769c_37 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c8919a5c769c_37 (e : Evidence) :
    review check_c8919a5c769c_37 e = .refer ↔ directs check_c8919a5c769c_37 e :=
  refer_iff check_c8919a5c769c_37 e
example : tests check_c8919a5c769c_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二条（节选）　法律、法规对公共交通车辆停车设施、道路客货运输车辆停车设施的规划、建设和使用管理另有规定的，从其规定。
另有规定转致核对
-/
def check_59751a7ced43_2 : Rule := ⟨"", "法律、法规对公共交通车辆停车设施、道路客货运输车辆停车设施的规划、建设和使用管理", "另有规定", .alternative⟩
theorem rule_59751a7ced43_2 (e : Evidence) :
    review check_59751a7ced43_2 e = .refer ↔ directs check_59751a7ced43_2 e :=
  refer_iff check_59751a7ced43_2 e
example : tests check_59751a7ced43_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_7d936bc43c44_43 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_7d936bc43c44_43 (e : Evidence) :
    review check_7d936bc43c44_43 e = .refer ↔ directs check_7d936bc43c44_43 e :=
  refer_iff check_7d936bc43c44_43 e
example : tests check_7d936bc43c44_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第七十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_72c390d7a7aa_76 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_72c390d7a7aa_76 (e : Evidence) :
    review check_72c390d7a7aa_76 e = .refer ↔ directs check_72c390d7a7aa_76 e :=
  refer_iff check_72c390d7a7aa_76 e
example : tests check_72c390d7a7aa_76 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_39147acbc030_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_39147acbc030_40 (e : Evidence) :
    review check_39147acbc030_40 e = .refer ↔ directs check_39147acbc030_40 e :=
  refer_iff check_39147acbc030_40 e
example : tests check_39147acbc030_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_1fb9812f3fb9_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_1fb9812f3fb9_35 (e : Evidence) :
    review check_1fb9812f3fb9_35 e = .refer ↔ directs check_1fb9812f3fb9_35 e :=
  refer_iff check_1fb9812f3fb9_35 e
example : tests check_1fb9812f3fb9_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
