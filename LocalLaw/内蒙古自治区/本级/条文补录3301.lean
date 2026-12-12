import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第二条（节选）　国家法律、法规已经作出规定的，从其规定。
已有规定转致核对
-/
def check_f5d37619ae8b_2 : Rule := ⟨"", "国家法律、法规", "已经作出规定", .existing⟩
theorem rule_f5d37619ae8b_2 (e : Evidence) :
    review check_f5d37619ae8b_2 e = .refer ↔ directs check_f5d37619ae8b_2 e :=
  refer_iff check_f5d37619ae8b_2 e
example : tests check_f5d37619ae8b_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第四十一条（节选）　违反本条例规定的行为，《中华人民共和国种子法》等国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_f5708e579131_41 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国种子法》等国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_f5708e579131_41 (e : Evidence) :
    review check_f5708e579131_41 e = .refer ↔ directs check_f5708e579131_41 e :=
  refer_iff check_f5708e579131_41 e
example : tests check_f5708e579131_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第四十一条（节选）　违反本条例规定的行为，《中华人民共和国国防动员法》等法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_12c85ed2d521_41 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国国防动员法》等法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_12c85ed2d521_41 (e : Evidence) :
    review check_12c85ed2d521_41 e = .refer ↔ directs check_12c85ed2d521_41 e :=
  refer_iff check_12c85ed2d521_41 e
example : tests check_12c85ed2d521_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第二条（节选）　国家对地方金融监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_a9879d8c88d0_2 : Rule := ⟨"", "国家对地方金融监督管理", "另有规定", .alternative⟩
theorem rule_a9879d8c88d0_2 (e : Evidence) :
    review check_a9879d8c88d0_2 e = .refer ↔ directs check_a9879d8c88d0_2 e :=
  refer_iff check_a9879d8c88d0_2 e
example : tests check_a9879d8c88d0_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国城市房地产管理法》等国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_d7887108c40f_35 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国城市房地产管理法》等国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_d7887108c40f_35 (e : Evidence) :
    review check_d7887108c40f_35 e = .refer ↔ directs check_d7887108c40f_35 e :=
  refer_iff check_d7887108c40f_35 e
example : tests check_d7887108c40f_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第六十二条（节选）　违反本条例规定的行为，《中华人民共和国安全生产法》等国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_fafc701849f9_62 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国安全生产法》等国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_fafc701849f9_62 (e : Evidence) :
    review check_fafc701849f9_62 e = .refer ↔ directs check_fafc701849f9_62 e :=
  refer_iff check_fafc701849f9_62 e
example : tests check_fafc701849f9_62 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二条（节选）　法律、行政法规已经作出规定的，从其规定。
已有规定转致核对
-/
def check_8b478eeaee30_2 : Rule := ⟨"", "法律、行政法规", "已经作出规定", .existing⟩
theorem rule_8b478eeaee30_2 (e : Evidence) :
    review check_8b478eeaee30_2 e = .refer ↔ directs check_8b478eeaee30_2 e :=
  refer_iff check_8b478eeaee30_2 e
example : tests check_8b478eeaee30_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十四条（节选）　违反本条例规定，《中华人民共和国无线电管理条例》等国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_d214ececace4_34 : Rule := ⟨"违反本条例规定，", "《中华人民共和国无线电管理条例》等国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_d214ececace4_34 (e : Evidence) :
    review check_d214ececace4_34 e = .refer ↔ directs check_d214ececace4_34 e :=
  refer_iff check_d214ececace4_34 e
example : tests check_d214ececace4_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_aee5d3896f66_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_aee5d3896f66_2 (e : Evidence) :
    review check_aee5d3896f66_2 e = .refer ↔ directs check_aee5d3896f66_2 e :=
  refer_iff check_aee5d3896f66_2 e
example : tests check_aee5d3896f66_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第十五条（节选）　违反本规定的行为，国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_2593753e4812_15 : Rule := ⟨"违反本规定的行为，", "国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_2593753e4812_15 (e : Evidence) :
    review check_2593753e4812_15 e = .refer ↔ directs check_2593753e4812_15 e :=
  refer_iff check_2593753e4812_15 e
example : tests check_2593753e4812_15 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_10b765ff0dd5_52 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经作出处罚规定", .penalty⟩
theorem rule_10b765ff0dd5_52 (e : Evidence) :
    review check_10b765ff0dd5_52 e = .refer ↔ directs check_10b765ff0dd5_52 e :=
  refer_iff check_10b765ff0dd5_52 e
example : tests check_10b765ff0dd5_52 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第四十七条（节选）　违反本条例规定的行为，《中华人民共和国精神卫生法》等国家法律、法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_b498fa8ea938_47 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国精神卫生法》等国家法律、法规", "已经作出处罚规定", .penalty⟩
theorem rule_b498fa8ea938_47 (e : Evidence) :
    review check_b498fa8ea938_47 e = .refer ↔ directs check_b498fa8ea938_47 e :=
  refer_iff check_b498fa8ea938_47 e
example : tests check_b498fa8ea938_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第三十三条（节选）　违反本条例的行为，法律、行政法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_71cb0ec0684f_33 : Rule := ⟨"违反本条例的行为，", "法律、行政法规", "已经作出处罚规定", .penalty⟩
theorem rule_71cb0ec0684f_33 (e : Evidence) :
    review check_71cb0ec0684f_33 e = .refer ↔ directs check_71cb0ec0684f_33 e :=
  refer_iff check_71cb0ec0684f_33 e
example : tests check_71cb0ec0684f_33 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第三条（节选）　国家对类别和等级另有规定的，从其规定。
另有规定转致核对
-/
def check_460ee8a1af61_3 : Rule := ⟨"", "国家对类别和等级", "另有规定", .alternative⟩
theorem rule_460ee8a1af61_3 (e : Evidence) :
    review check_460ee8a1af61_3 e = .refer ↔ directs check_460ee8a1af61_3 e :=
  refer_iff check_460ee8a1af61_3 e
example : tests check_460ee8a1af61_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十八条（节选）　违反本条例规定的行为，《中华人民共和国非物质文化遗产法》等国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_6aff1fe5dfaf_58 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国非物质文化遗产法》等国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_6aff1fe5dfaf_58 (e : Evidence) :
    review check_6aff1fe5dfaf_58 e = .refer ↔ directs check_6aff1fe5dfaf_58 e :=
  refer_iff check_6aff1fe5dfaf_58 e
example : tests check_6aff1fe5dfaf_58 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三十九条（节选）　违反本条例规定的行为，《中华人民共和国森林法》等国家法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_8a02c131fe2b_39 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国森林法》等国家法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_8a02c131fe2b_39 (e : Evidence) :
    review check_8a02c131fe2b_39 e = .refer ↔ directs check_8a02c131fe2b_39 e :=
  refer_iff check_8a02c131fe2b_39 e
example : tests check_8a02c131fe2b_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
