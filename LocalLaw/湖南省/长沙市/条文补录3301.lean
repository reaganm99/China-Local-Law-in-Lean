import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二条（节选）　法律、法规对村民建设住宅另有规定的，从其规定。
另有规定转致核对
-/
def check_3b7e8ad42dc8_2 : Rule := ⟨"", "法律、法规对村民建设住宅", "另有规定", .alternative⟩
theorem rule_3b7e8ad42dc8_2 (e : Evidence) :
    review check_3b7e8ad42dc8_2 e = .refer ↔ directs check_3b7e8ad42dc8_2 e :=
  refer_iff check_3b7e8ad42dc8_2 e
example : tests check_3b7e8ad42dc8_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_186f49e2f736_2 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_186f49e2f736_2 (e : Evidence) :
    review check_186f49e2f736_2 e = .refer ↔ directs check_186f49e2f736_2 e :=
  refer_iff check_186f49e2f736_2 e
example : tests check_186f49e2f736_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第四十七条（节选）　对违反本条例规定的其他行为，其他法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_526bc4b7236d_47 : Rule := ⟨"对违反本条例规定的其他行为，", "其他法律、法规", "已有规定", .existing⟩
theorem rule_526bc4b7236d_47 (e : Evidence) :
    review check_526bc4b7236d_47 e = .refer ↔ directs check_526bc4b7236d_47 e :=
  refer_iff check_526bc4b7236d_47 e
example : tests check_526bc4b7236d_47 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十九条（节选）　法律、法规或者国家政策对生态补偿范围另有规定的，从其规定。
另有规定转致核对
-/
def check_23dc8af0ed94_49 : Rule := ⟨"", "法律、法规或者国家政策对生态补偿范围", "另有规定", .alternative⟩
theorem rule_23dc8af0ed94_49 (e : Evidence) :
    review check_23dc8af0ed94_49 e = .refer ↔ directs check_23dc8af0ed94_49 e :=
  refer_iff check_23dc8af0ed94_49 e
example : tests check_23dc8af0ed94_49 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_007f4facfc71_33 : Rule := ⟨"违反本条例规定，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_007f4facfc71_33 (e : Evidence) :
    review check_007f4facfc71_33 e = .refer ↔ directs check_007f4facfc71_33 e :=
  refer_iff check_007f4facfc71_33 e
example : tests check_007f4facfc71_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_7017398b2769_2 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_7017398b2769_2 (e : Evidence) :
    review check_7017398b2769_2 e = .refer ↔ directs check_7017398b2769_2 e :=
  refer_iff check_7017398b2769_2 e
example : tests check_7017398b2769_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第四十一条（节选）　违反本条例规定，有关法律法规已规定处罚的，从其规定。
处罚转致核对
-/
def check_7017398b2769_41 : Rule := ⟨"违反本条例规定，", "有关法律法规", "已规定处罚", .penalty⟩
theorem rule_7017398b2769_41 (e : Evidence) :
    review check_7017398b2769_41 e = .refer ↔ directs check_7017398b2769_41 e :=
  refer_iff check_7017398b2769_41 e
example : tests check_7017398b2769_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第四十二条（节选）　违反本条例其他规定，相关法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_169b04385274_42 : Rule := ⟨"违反本条例其他规定，", "相关法律、法规", "已规定法律责任", .liability⟩
theorem rule_169b04385274_42 (e : Evidence) :
    review check_169b04385274_42 e = .refer ↔ directs check_169b04385274_42 e :=
  refer_iff check_169b04385274_42 e
example : tests check_169b04385274_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第二十六条（节选）　违反本条例规定，法律、法规已规定处罚的，从其规定。
处罚转致核对
-/
def check_b8f0e46ee953_26 : Rule := ⟨"违反本条例规定，", "法律、法规", "已规定处罚", .penalty⟩
theorem rule_b8f0e46ee953_26 (e : Evidence) :
    review check_b8f0e46ee953_26 e = .refer ↔ directs check_b8f0e46ee953_26 e :=
  refer_iff check_b8f0e46ee953_26 e
example : tests check_b8f0e46ee953_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律法规及规章已规定法律责任的，从其规定。
责任转致核对
-/
def check_414fb8b19e32_46 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规及规章", "已规定法律责任", .liability⟩
theorem rule_414fb8b19e32_46 (e : Evidence) :
    review check_414fb8b19e32_46 e = .refer ↔ directs check_414fb8b19e32_46 e :=
  refer_iff check_414fb8b19e32_46 e
example : tests check_414fb8b19e32_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第四十七条（节选）　违反本条例其他规定，有关法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a17f0c8551a5_47 : Rule := ⟨"违反本条例其他规定，", "有关法律、法规", "已规定法律责任", .liability⟩
theorem rule_a17f0c8551a5_47 (e : Evidence) :
    review check_a17f0c8551a5_47 e = .refer ↔ directs check_a17f0c8551a5_47 e :=
  refer_iff check_a17f0c8551a5_47 e
example : tests check_a17f0c8551a5_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第二条（节选）　法律、行政法规对行政执法监督另有规定的，从其规定。
另有规定转致核对
-/
def check_ad31adc68c0c_2 : Rule := ⟨"", "法律、行政法规对行政执法监督", "另有规定", .alternative⟩
theorem rule_ad31adc68c0c_2 (e : Evidence) :
    review check_ad31adc68c0c_2 e = .refer ↔ directs check_ad31adc68c0c_2 e :=
  refer_iff check_ad31adc68c0c_2 e
example : tests check_ad31adc68c0c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第七十五条（节选）　违反本条例其他规定，有关法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_22e2bec29548_75 : Rule := ⟨"违反本条例其他规定，", "有关法律、法规", "已规定法律责任", .liability⟩
theorem rule_22e2bec29548_75 (e : Evidence) :
    review check_22e2bec29548_75 e = .refer ↔ directs check_22e2bec29548_75 e :=
  refer_iff check_22e2bec29548_75 e
example : tests check_22e2bec29548_75 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
