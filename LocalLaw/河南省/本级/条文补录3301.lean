import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第二条（节选）　法律、行政法规和国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_60274f72c4ac_2 : Rule := ⟨"", "法律、行政法规和国务院", "另有规定", .alternative⟩
theorem rule_60274f72c4ac_2 (e : Evidence) :
    review check_60274f72c4ac_2 e = .refer ↔ directs check_60274f72c4ac_2 e :=
  refer_iff check_60274f72c4ac_2 e
example : tests check_60274f72c4ac_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十四条（节选）　违反本条例规定的行为，国务院《住房公积金管理条例》已作出处罚规定的，从其规定；
处罚转致核对
-/
def check_df76a975640b_44 : Rule := ⟨"违反本条例规定的行为，", "国务院《住房公积金管理条例》", "已作出处罚规定", .penalty⟩
theorem rule_df76a975640b_44 (e : Evidence) :
    review check_df76a975640b_44 e = .refer ↔ directs check_df76a975640b_44 e :=
  refer_iff check_df76a975640b_44 e
example : tests check_df76a975640b_44 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第五十二条（节选）　违反本条例规定，国家法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_257d9f1ff3e6_52 : Rule := ⟨"违反本条例规定，", "国家法律、法规", "已有处罚规定", .penalty⟩
theorem rule_257d9f1ff3e6_52 (e : Evidence) :
    review check_257d9f1ff3e6_52 e = .refer ↔ directs check_257d9f1ff3e6_52 e :=
  refer_iff check_257d9f1ff3e6_52 e
example : tests check_257d9f1ff3e6_52 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_42ea0b1b1720_46 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_42ea0b1b1720_46 (e : Evidence) :
    review check_42ea0b1b1720_46 e = .refer ↔ directs check_42ea0b1b1720_46 e :=
  refer_iff check_42ea0b1b1720_46 e
example : tests check_42ea0b1b1720_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十六条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_7d6005b5c16f_46 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_7d6005b5c16f_46 (e : Evidence) :
    review check_7d6005b5c16f_46 e = .refer ↔ directs check_7d6005b5c16f_46 e :=
  refer_iff check_7d6005b5c16f_46 e
example : tests check_7d6005b5c16f_46 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第三十四条（节选）　违反本条例的行为，法律、法规对处罚机关、处罚种类、处罚幅度有规定的，从其规定。
已有规定转致核对
-/
def check_d3a4547c00b5_34 : Rule := ⟨"违反本条例的行为，", "法律、法规对处罚机关、处罚种类、处罚幅度", "有规定", .existing⟩
theorem rule_d3a4547c00b5_34 (e : Evidence) :
    review check_d3a4547c00b5_34 e = .refer ↔ directs check_d3a4547c00b5_34 e :=
  refer_iff check_d3a4547c00b5_34 e
example : tests check_d3a4547c00b5_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五条（节选）　法律对设区的市的立法权限另有规定的，从其规定。
另有规定转致核对
-/
def check_8f72b9c1c125_5 : Rule := ⟨"", "法律对设区的市的立法权限", "另有规定", .alternative⟩
theorem rule_8f72b9c1c125_5 (e : Evidence) :
    review check_8f72b9c1c125_5 e = .refer ↔ directs check_8f72b9c1c125_5 e :=
  refer_iff check_8f72b9c1c125_5 e
example : tests check_8f72b9c1c125_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三十四条（节选）　违反本条例的行为，法律、法规对处罚机关、处罚种类、处罚幅度有规定的，从其规定；
已有规定转致核对
-/
def check_05959a896a9e_34 : Rule := ⟨"违反本条例的行为，", "法律、法规对处罚机关、处罚种类、处罚幅度", "有规定", .existing⟩
theorem rule_05959a896a9e_34 (e : Evidence) :
    review check_05959a896a9e_34 e = .refer ↔ directs check_05959a896a9e_34 e :=
  refer_iff check_05959a896a9e_34 e
example : tests check_05959a896a9e_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十六条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_e509b97f3bfb_26 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_e509b97f3bfb_26 (e : Evidence) :
    review check_e509b97f3bfb_26 e = .refer ↔ directs check_e509b97f3bfb_26 e :=
  refer_iff check_e509b97f3bfb_26 e
example : tests check_e509b97f3bfb_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第七十条（节选）　违反本条例规定的其他违法行为，相关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_67d22869f36d_70 : Rule := ⟨"违反本条例规定的其他违法行为，", "相关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_67d22869f36d_70 (e : Evidence) :
    review check_67d22869f36d_70 e = .refer ↔ directs check_67d22869f36d_70 e :=
  refer_iff check_67d22869f36d_70 e
example : tests check_67d22869f36d_70 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十四条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_f9862573d194_24 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_f9862573d194_24 (e : Evidence) :
    review check_f9862573d194_24 e = .refer ↔ directs check_f9862573d194_24 e :=
  refer_iff check_f9862573d194_24 e
example : tests check_f9862573d194_24 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_ac54bbdeaf28_45 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_ac54bbdeaf28_45 (e : Evidence) :
    review check_ac54bbdeaf28_45 e = .refer ↔ directs check_ac54bbdeaf28_45 e :=
  refer_iff check_ac54bbdeaf28_45 e
example : tests check_ac54bbdeaf28_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_adac27b83a11_37 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_adac27b83a11_37 (e : Evidence) :
    review check_adac27b83a11_37 e = .refer ↔ directs check_adac27b83a11_37 e :=
  refer_iff check_adac27b83a11_37 e
example : tests check_adac27b83a11_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二条（节选）　法律、行政法规和国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_e1751eec006a_2 : Rule := ⟨"", "法律、行政法规和国务院决定", "另有规定", .alternative⟩
theorem rule_e1751eec006a_2 (e : Evidence) :
    review check_e1751eec006a_2 e = .refer ↔ directs check_e1751eec006a_2 e :=
  refer_iff check_e1751eec006a_2 e
example : tests check_e1751eec006a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第七十四条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_59572cad7cb7_74 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_59572cad7cb7_74 (e : Evidence) :
    review check_59572cad7cb7_74 e = .refer ↔ directs check_59572cad7cb7_74 e :=
  refer_iff check_59572cad7cb7_74 e
example : tests check_59572cad7cb7_74 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_c2668f00ea28_54 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_c2668f00ea28_54 (e : Evidence) :
    review check_c2668f00ea28_54 e = .refer ↔ directs check_c2668f00ea28_54 e :=
  refer_iff check_c2668f00ea28_54 e
example : tests check_c2668f00ea28_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第二十七条（节选）　国家对守信联合激励和失信联合惩戒对象标准有规定的，从其规定。
已有规定转致核对
-/
def check_d26d6050f7b1_27 : Rule := ⟨"", "国家对守信联合激励和失信联合惩戒对象标准", "有规定", .existing⟩
theorem rule_d26d6050f7b1_27 (e : Evidence) :
    review check_d26d6050f7b1_27 e = .refer ↔ directs check_d26d6050f7b1_27 e :=
  refer_iff check_d26d6050f7b1_27 e
example : tests check_d26d6050f7b1_27 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第三条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_0c0869e07a9b_3 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_0c0869e07a9b_3 (e : Evidence) :
    review check_0c0869e07a9b_3 e = .refer ↔ directs check_0c0869e07a9b_3 e :=
  refer_iff check_0c0869e07a9b_3 e
example : tests check_0c0869e07a9b_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第二十八条（节选）　法律、法规、规章另有规定的，从其规定。
另有规定转致核对
-/
def check_65b80b004d44_28 : Rule := ⟨"", "法律、法规、规章", "另有规定", .alternative⟩
theorem rule_65b80b004d44_28 (e : Evidence) :
    review check_65b80b004d44_28 e = .refer ↔ directs check_65b80b004d44_28 e :=
  refer_iff check_65b80b004d44_28 e
example : tests check_65b80b004d44_28 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第六十二条（节选）　违反本条例规定，其他法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_06a9b1e47c9b_62 : Rule := ⟨"违反本条例规定，", "其他法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_06a9b1e47c9b_62 (e : Evidence) :
    review check_06a9b1e47c9b_62 e = .refer ↔ directs check_06a9b1e47c9b_62 e :=
  refer_iff check_06a9b1e47c9b_62 e
example : tests check_06a9b1e47c9b_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
