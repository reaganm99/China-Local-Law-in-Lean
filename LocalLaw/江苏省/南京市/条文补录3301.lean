import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十一条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_6e31a4b6b7a9_11 : Rule := ⟨"", "法律对制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_6e31a4b6b7a9_11 (e : Evidence) :
    review check_6e31a4b6b7a9_11 e = .refer ↔ directs check_6e31a4b6b7a9_11 e :=
  refer_iff check_6e31a4b6b7a9_11 e
example : tests check_6e31a4b6b7a9_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第五十六条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_76c6519fcf02_56 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_76c6519fcf02_56 (e : Evidence) :
    review check_76c6519fcf02_56 e = .refer ↔ directs check_76c6519fcf02_56 e :=
  refer_iff check_76c6519fcf02_56 e
example : tests check_76c6519fcf02_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第四十八条（节选）　建设单位、设计单位、施工图设计文件审查机构、施工单位、监理单位违反本条例的规定，《中华人民共和国节约能源法》《民用建筑节能条例》等法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_4ac63fd6c002_48 : Rule := ⟨"建设单位、设计单位、施工图设计文件审查机构、施工单位、监理单位违反本条例的规定，", "《中华人民共和国节约能源法》《民用建筑节能条例》等法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_4ac63fd6c002_48 (e : Evidence) :
    review check_4ac63fd6c002_48 e = .refer ↔ directs check_4ac63fd6c002_48 e :=
  refer_iff check_4ac63fd6c002_48 e
example : tests check_4ac63fd6c002_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第三十条（节选）　法律、法规对水库作为集中式饮用水源地、备用水源地、城市发展预留水源地或者应急水源地保护另有规定的，从其规定。
另有规定转致核对
-/
def check_92795730f937_30 : Rule := ⟨"", "法律、法规对水库作为集中式饮用水源地、备用水源地、城市发展预留水源地或者应急水源地保护", "另有规定", .alternative⟩
theorem rule_92795730f937_30 (e : Evidence) :
    review check_92795730f937_30 e = .refer ↔ directs check_92795730f937_30 e :=
  refer_iff check_92795730f937_30 e
example : tests check_92795730f937_30 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二条（节选）　法律、法规对森林、铁路、港口（含渔业港口）、民航和在内河水域内航行、停泊、作业的民用船舶以及相关设施的消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_46663b52e1c9_2 : Rule := ⟨"", "法律、法规对森林、铁路、港口（含渔业港口）、民航和在内河水域内航行、停泊、作业的民用船舶以及相关设施的消防工作", "另有规定", .alternative⟩
theorem rule_46663b52e1c9_2 (e : Evidence) :
    review check_46663b52e1c9_2 e = .refer ↔ directs check_46663b52e1c9_2 e :=
  refer_iff check_46663b52e1c9_2 e
example : tests check_46663b52e1c9_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十三条（节选）　违反本条例规定，《中华人民共和国献血法》和《江苏省献血条例》已有处罚规定的，从其规定。
处罚转致核对
-/
def check_64ce80d6b047_33 : Rule := ⟨"违反本条例规定，", "《中华人民共和国献血法》和《江苏省献血条例》", "已有处罚规定", .penalty⟩
theorem rule_64ce80d6b047_33 (e : Evidence) :
    review check_64ce80d6b047_33 e = .refer ↔ directs check_64ce80d6b047_33 e :=
  refer_iff check_64ce80d6b047_33 e
example : tests check_64ce80d6b047_33 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五十七条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f55a0c3ff2b0_57 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_f55a0c3ff2b0_57 (e : Evidence) :
    review check_f55a0c3ff2b0_57 e = .refer ↔ directs check_f55a0c3ff2b0_57 e :=
  refer_iff check_f55a0c3ff2b0_57 e
example : tests check_f55a0c3ff2b0_57 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
