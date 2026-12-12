import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第五十一条（节选）　法律、行政法规对国家级新区建设发展另有规定的，从其规定。
另有规定转致核对
-/
def check_58ca21d3338a_51 : Rule := ⟨"", "法律、行政法规对国家级新区建设发展", "另有规定", .alternative⟩
theorem rule_58ca21d3338a_51 (e : Evidence) :
    review check_58ca21d3338a_51 e = .refer ↔ directs check_58ca21d3338a_51 e :=
  refer_iff check_58ca21d3338a_51 e
example : tests check_58ca21d3338a_51 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第三十四条（节选）　违反本实施办法规定，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_ad07597c7608_34 : Rule := ⟨"违反本实施办法规定，", "法律、法规", "已有规定", .existing⟩
theorem rule_ad07597c7608_34 (e : Evidence) :
    review check_ad07597c7608_34 e = .refer ↔ directs check_ad07597c7608_34 e :=
  refer_iff check_ad07597c7608_34 e
example : tests check_ad07597c7608_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第三十七条（节选）　违反本实施办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2734ba00ba2a_37 : Rule := ⟨"违反本实施办法规定的行为，", "法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_2734ba00ba2a_37 (e : Evidence) :
    review check_2734ba00ba2a_37 e = .refer ↔ directs check_2734ba00ba2a_37 e :=
  refer_iff check_2734ba00ba2a_37 e
example : tests check_2734ba00ba2a_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十五条（节选）　违反本实施办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_151546df6503_75 : Rule := ⟨"违反本实施办法规定的行为，", "法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_151546df6503_75 (e : Evidence) :
    review check_151546df6503_75 e = .refer ↔ directs check_151546df6503_75 e :=
  refer_iff check_151546df6503_75 e
example : tests check_151546df6503_75 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四十七条（节选）　违反本实施办法规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_37f5db8a9828_47 : Rule := ⟨"违反本实施办法规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_37f5db8a9828_47 (e : Evidence) :
    review check_37f5db8a9828_47 e = .refer ↔ directs check_37f5db8a9828_47 e :=
  refer_iff check_37f5db8a9828_47 e
example : tests check_37f5db8a9828_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十九条（节选）　违反本实施办法规定的行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_6442fbee8fb4_39 : Rule := ⟨"违反本实施办法规定的行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_6442fbee8fb4_39 (e : Evidence) :
    review check_6442fbee8fb4_39 e = .refer ↔ directs check_6442fbee8fb4_39 e :=
  refer_iff check_6442fbee8fb4_39 e
example : tests check_6442fbee8fb4_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第三十九条（节选）　国家法律另有规定的，从其规定。
另有规定转致核对
-/
def check_9fa4ccb2e777_39 : Rule := ⟨"", "国家法律", "另有规定", .alternative⟩
theorem rule_9fa4ccb2e777_39 (e : Evidence) :
    review check_9fa4ccb2e777_39 e = .refer ↔ directs check_9fa4ccb2e777_39 e :=
  refer_iff check_9fa4ccb2e777_39 e
example : tests check_9fa4ccb2e777_39 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三十八条（节选）　违反本实施办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_03e2e02345c9_38 : Rule := ⟨"违反本实施办法规定的行为，", "法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_03e2e02345c9_38 (e : Evidence) :
    review check_03e2e02345c9_38 e = .refer ↔ directs check_03e2e02345c9_38 e :=
  refer_iff check_03e2e02345c9_38 e
example : tests check_03e2e02345c9_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第二条（节选）　法律、法规对综合行政执法另有规定的，从其规定。
另有规定转致核对
-/
def check_97e1d47f77c0_2 : Rule := ⟨"", "法律、法规对综合行政执法", "另有规定", .alternative⟩
theorem rule_97e1d47f77c0_2 (e : Evidence) :
    review check_97e1d47f77c0_2 e = .refer ↔ directs check_97e1d47f77c0_2 e :=
  refer_iff check_97e1d47f77c0_2 e
example : tests check_97e1d47f77c0_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第十四条（节选）　法律、法规、规章对行政检查另有规定的，从其规定。
另有规定转致核对
-/
def check_97e1d47f77c0_14 : Rule := ⟨"", "法律、法规、规章对行政检查", "另有规定", .alternative⟩
theorem rule_97e1d47f77c0_14 (e : Evidence) :
    review check_97e1d47f77c0_14 e = .refer ↔ directs check_97e1d47f77c0_14 e :=
  refer_iff check_97e1d47f77c0_14 e
example : tests check_97e1d47f77c0_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十七条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f0cd6d75015f_27 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_f0cd6d75015f_27 (e : Evidence) :
    review check_f0cd6d75015f_27 e = .refer ↔ directs check_f0cd6d75015f_27 e :=
  refer_iff check_f0cd6d75015f_27 e
example : tests check_f0cd6d75015f_27 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七十一条（节选）　违反本条例规定的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_f0cd6d75015f_71 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_f0cd6d75015f_71 (e : Evidence) :
    review check_f0cd6d75015f_71 e = .refer ↔ directs check_f0cd6d75015f_71 e :=
  refer_iff check_f0cd6d75015f_71 e
example : tests check_f0cd6d75015f_71 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_711c07427cd1_57 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_711c07427cd1_57 (e : Evidence) :
    review check_711c07427cd1_57 e = .refer ↔ directs check_711c07427cd1_57 e :=
  refer_iff check_711c07427cd1_57 e
example : tests check_711c07427cd1_57 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第三十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d6cd9254226c_37 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_d6cd9254226c_37 (e : Evidence) :
    review check_d6cd9254226c_37 e = .refer ↔ directs check_d6cd9254226c_37 e :=
  refer_iff check_d6cd9254226c_37 e
example : tests check_d6cd9254226c_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十四条（节选）　违反本条例规定行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e3cbfb10407a_54 : Rule := ⟨"违反本条例规定行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_e3cbfb10407a_54 (e : Evidence) :
    review check_e3cbfb10407a_54 e = .refer ↔ directs check_e3cbfb10407a_54 e :=
  refer_iff check_e3cbfb10407a_54 e
example : tests check_e3cbfb10407a_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第五十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4c3f3d7c25e8_50 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_4c3f3d7c25e8_50 (e : Evidence) :
    review check_4c3f3d7c25e8_50 e = .refer ↔ directs check_4c3f3d7c25e8_50 e :=
  refer_iff check_4c3f3d7c25e8_50 e
example : tests check_4c3f3d7c25e8_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第二条（节选）　国家对金融监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_11fdf6b33132_2 : Rule := ⟨"", "国家对金融监督管理", "另有规定", .alternative⟩
theorem rule_11fdf6b33132_2 (e : Evidence) :
    review check_11fdf6b33132_2 e = .refer ↔ directs check_11fdf6b33132_2 e :=
  refer_iff check_11fdf6b33132_2 e
example : tests check_11fdf6b33132_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_11fdf6b33132_37 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_11fdf6b33132_37 (e : Evidence) :
    review check_11fdf6b33132_37 e = .refer ↔ directs check_11fdf6b33132_37 e :=
  refer_iff check_11fdf6b33132_37 e
example : tests check_11fdf6b33132_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第六十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a918762fe453_62 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_a918762fe453_62 (e : Evidence) :
    review check_a918762fe453_62 e = .refer ↔ directs check_a918762fe453_62 e :=
  refer_iff check_a918762fe453_62 e
example : tests check_a918762fe453_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五十六条（节选）　违反本条例规定，其他法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_d6911ad3f3a7_56 : Rule := ⟨"违反本条例规定，", "其他法律、法规", "已有规定", .existing⟩
theorem rule_d6911ad3f3a7_56 (e : Evidence) :
    review check_d6911ad3f3a7_56 e = .refer ↔ directs check_d6911ad3f3a7_56 e :=
  refer_iff check_d6911ad3f3a7_56 e
example : tests check_d6911ad3f3a7_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五十四条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c7d575a98049_54 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_c7d575a98049_54 (e : Evidence) :
    review check_c7d575a98049_54 e = .refer ↔ directs check_c7d575a98049_54 e :=
  refer_iff check_c7d575a98049_54 e
example : tests check_c7d575a98049_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第二条（节选）　法律、行政法规对开发区另有规定的，从其规定。
另有规定转致核对
-/
def check_5a1f24bec953_2 : Rule := ⟨"", "法律、行政法规对开发区", "另有规定", .alternative⟩
theorem rule_5a1f24bec953_2 (e : Evidence) :
    review check_5a1f24bec953_2 e = .refer ↔ directs check_5a1f24bec953_2 e :=
  refer_iff check_5a1f24bec953_2 e
example : tests check_5a1f24bec953_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_426e0aff018a_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_426e0aff018a_36 (e : Evidence) :
    review check_426e0aff018a_36 e = .refer ↔ directs check_426e0aff018a_36 e :=
  refer_iff check_426e0aff018a_36 e
example : tests check_426e0aff018a_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第八十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_c49cfdfca5ba_82 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_c49cfdfca5ba_82 (e : Evidence) :
    review check_c49cfdfca5ba_82 e = .refer ↔ directs check_c49cfdfca5ba_82 e :=
  refer_iff check_c49cfdfca5ba_82 e
example : tests check_c49cfdfca5ba_82 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第二条（节选）　法律法规对机关运行保障另有规定的，从其规定。
另有规定转致核对
-/
def check_95d83ec817d1_2 : Rule := ⟨"", "法律法规对机关运行保障", "另有规定", .alternative⟩
theorem rule_95d83ec817d1_2 (e : Evidence) :
    review check_95d83ec817d1_2 e = .refer ↔ directs check_95d83ec817d1_2 e :=
  refer_iff check_95d83ec817d1_2 e
example : tests check_95d83ec817d1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1bf635de57c3_47 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1bf635de57c3_47 (e : Evidence) :
    review check_1bf635de57c3_47 e = .refer ↔ directs check_1bf635de57c3_47 e :=
  refer_iff check_1bf635de57c3_47 e
example : tests check_1bf635de57c3_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十七条（节选）　违反本条例规定的行为，《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4be96bf117c6_47 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、国务院《气象灾害防御条例》等法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_4be96bf117c6_47 (e : Evidence) :
    review check_4be96bf117c6_47 e = .refer ↔ directs check_4be96bf117c6_47 e :=
  refer_iff check_4be96bf117c6_47 e
example : tests check_4be96bf117c6_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第五十二条（节选）　国家对特别重大水上交通事故的报告、调查和处理另有规定的，从其规定。
另有规定转致核对
-/
def check_034771c40f9d_52 : Rule := ⟨"", "国家对特别重大水上交通事故的报告、调查和处理", "另有规定", .alternative⟩
theorem rule_034771c40f9d_52 (e : Evidence) :
    review check_034771c40f9d_52 e = .refer ↔ directs check_034771c40f9d_52 e :=
  refer_iff check_034771c40f9d_52 e
example : tests check_034771c40f9d_52 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十七条（节选）　违反本条例规定的行为，相关法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4a58e0a5b1a2_37 : Rule := ⟨"违反本条例规定的行为，", "相关法律法规", "已有法律责任规定", .liability⟩
theorem rule_4a58e0a5b1a2_37 (e : Evidence) :
    review check_4a58e0a5b1a2_37 e = .refer ↔ directs check_4a58e0a5b1a2_37 e :=
  refer_iff check_4a58e0a5b1a2_37 e
example : tests check_4a58e0a5b1a2_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第五十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_faf4e3e98b56_56 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_faf4e3e98b56_56 (e : Evidence) :
    review check_faf4e3e98b56_56 e = .refer ↔ directs check_faf4e3e98b56_56 e :=
  refer_iff check_faf4e3e98b56_56 e
example : tests check_faf4e3e98b56_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_eed328498255_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_eed328498255_31 (e : Evidence) :
    review check_eed328498255_31 e = .refer ↔ directs check_eed328498255_31 e :=
  refer_iff check_eed328498255_31 e
example : tests check_eed328498255_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二条（节选）　法律、法规对森林、草原消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_f0d06874fe7c_2 : Rule := ⟨"", "法律、法规对森林、草原消防工作", "另有规定", .alternative⟩
theorem rule_f0d06874fe7c_2 (e : Evidence) :
    review check_f0d06874fe7c_2 e = .refer ↔ directs check_f0d06874fe7c_2 e :=
  refer_iff check_f0d06874fe7c_2 e
example : tests check_f0d06874fe7c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第二条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_faf0861f09f6_2 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_faf0861f09f6_2 (e : Evidence) :
    review check_faf0861f09f6_2 e = .refer ↔ directs check_faf0861f09f6_2 e :=
  refer_iff check_faf0861f09f6_2 e
example : tests check_faf0861f09f6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第六十条（节选）　违反本条例规定的行为，有关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8e0aa98900ac_60 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_8e0aa98900ac_60 (e : Evidence) :
    review check_8e0aa98900ac_60 e = .refer ↔ directs check_8e0aa98900ac_60 e :=
  refer_iff check_8e0aa98900ac_60 e
example : tests check_8e0aa98900ac_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第九条（节选）　《电力设施保护条例》对电力设施的保护范围已有规定的，从其规定。
已有规定转致核对
-/
def check_3d0f2a230e2c_9 : Rule := ⟨"", "《电力设施保护条例》对电力设施的保护范围", "已有规定", .existing⟩
theorem rule_3d0f2a230e2c_9 (e : Evidence) :
    review check_3d0f2a230e2c_9 e = .refer ↔ directs check_3d0f2a230e2c_9 e :=
  refer_iff check_3d0f2a230e2c_9 e
example : tests check_3d0f2a230e2c_9 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第五十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_435a94e3f23a_52 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_435a94e3f23a_52 (e : Evidence) :
    review check_435a94e3f23a_52 e = .refer ↔ directs check_435a94e3f23a_52 e :=
  refer_iff check_435a94e3f23a_52 e
example : tests check_435a94e3f23a_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第十九条（节选）　违反本条例的行为，法律、法规、规章已有规定的，从其规定。
已有规定转致核对
-/
def check_1e9cd5f54d14_19 : Rule := ⟨"违反本条例的行为，", "法律、法规、规章", "已有规定", .existing⟩
theorem rule_1e9cd5f54d14_19 (e : Evidence) :
    review check_1e9cd5f54d14_19 e = .refer ↔ directs check_1e9cd5f54d14_19 e :=
  refer_iff check_1e9cd5f54d14_19 e
example : tests check_1e9cd5f54d14_19 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_7458e3c7f8a3_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_7458e3c7f8a3_43 (e : Evidence) :
    review check_7458e3c7f8a3_43 e = .refer ↔ directs check_7458e3c7f8a3_43 e :=
  refer_iff check_7458e3c7f8a3_43 e
example : tests check_7458e3c7f8a3_43 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_f741a7a60715_61 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_f741a7a60715_61 (e : Evidence) :
    review check_f741a7a60715_61 e = .refer ↔ directs check_f741a7a60715_61 e :=
  refer_iff check_f741a7a60715_61 e
example : tests check_f741a7a60715_61 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_626c251a338b_48 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_626c251a338b_48 (e : Evidence) :
    review check_626c251a338b_48 e = .refer ↔ directs check_626c251a338b_48 e :=
  refer_iff check_626c251a338b_48 e
example : tests check_626c251a338b_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1228c84fcc44_48 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_1228c84fcc44_48 (e : Evidence) :
    review check_1228c84fcc44_48 e = .refer ↔ directs check_1228c84fcc44_48 e :=
  refer_iff check_1228c84fcc44_48 e
example : tests check_1228c84fcc44_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十五条（节选）　法律、行政法规或者国务院对防洪、供水等工程另有规定的，从其规定。
另有规定转致核对
-/
def check_ffaa3a4b6ce0_25 : Rule := ⟨"", "法律、行政法规或者国务院对防洪、供水等工程", "另有规定", .alternative⟩
theorem rule_ffaa3a4b6ce0_25 (e : Evidence) :
    review check_ffaa3a4b6ce0_25 e = .refer ↔ directs check_ffaa3a4b6ce0_25 e :=
  refer_iff check_ffaa3a4b6ce0_25 e
example : tests check_ffaa3a4b6ce0_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ffaa3a4b6ce0_38 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_ffaa3a4b6ce0_38 (e : Evidence) :
    review check_ffaa3a4b6ce0_38 e = .refer ↔ directs check_ffaa3a4b6ce0_38 e :=
  refer_iff check_ffaa3a4b6ce0_38 e
example : tests check_ffaa3a4b6ce0_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十二条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_1f564556526d_12 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_1f564556526d_12 (e : Evidence) :
    review check_1f564556526d_12 e = .refer ↔ directs check_1f564556526d_12 e :=
  refer_iff check_1f564556526d_12 e
example : tests check_1f564556526d_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5cd03b01ac95_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5cd03b01ac95_43 (e : Evidence) :
    review check_5cd03b01ac95_43 e = .refer ↔ directs check_5cd03b01ac95_43 e :=
  refer_iff check_5cd03b01ac95_43 e
example : tests check_5cd03b01ac95_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d224da2c6165_63 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_d224da2c6165_63 (e : Evidence) :
    review check_d224da2c6165_63 e = .refer ↔ directs check_d224da2c6165_63 e :=
  refer_iff check_d224da2c6165_63 e
example : tests check_d224da2c6165_63 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第三十六条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_9a7ad601dfb4_36 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规", "另有处罚规定", .penalty⟩
theorem rule_9a7ad601dfb4_36 (e : Evidence) :
    review check_9a7ad601dfb4_36 e = .refer ↔ directs check_9a7ad601dfb4_36 e :=
  refer_iff check_9a7ad601dfb4_36 e
example : tests check_9a7ad601dfb4_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第六十二条（节选）　法律、行政法规对高速公路投资、建设、管理等相关事项另有规定的，从其规定。
另有规定转致核对
-/
def check_e5669cdbddaf_62 : Rule := ⟨"", "法律、行政法规对高速公路投资、建设、管理等相关事项", "另有规定", .alternative⟩
theorem rule_e5669cdbddaf_62 (e : Evidence) :
    review check_e5669cdbddaf_62 e = .refer ↔ directs check_e5669cdbddaf_62 e :=
  refer_iff check_e5669cdbddaf_62 e
example : tests check_e5669cdbddaf_62 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十五条（节选）　法律、行政法规对省级新区建设发展另有规定的，从其规定。
另有规定转致核对
-/
def check_0f9fd624a703_45 : Rule := ⟨"", "法律、行政法规对省级新区建设发展", "另有规定", .alternative⟩
theorem rule_0f9fd624a703_45 (e : Evidence) :
    review check_0f9fd624a703_45 e = .refer ↔ directs check_0f9fd624a703_45 e :=
  refer_iff check_0f9fd624a703_45 e
example : tests check_0f9fd624a703_45 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六十四条（节选）　法律、行政法规对省级新区建设发展另有规定的，从其规定。
另有规定转致核对
-/
def check_422eb1c415b2_64 : Rule := ⟨"", "法律、行政法规对省级新区建设发展", "另有规定", .alternative⟩
theorem rule_422eb1c415b2_64 (e : Evidence) :
    review check_422eb1c415b2_64 e = .refer ↔ directs check_422eb1c415b2_64 e :=
  refer_iff check_422eb1c415b2_64 e
example : tests check_422eb1c415b2_64 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
