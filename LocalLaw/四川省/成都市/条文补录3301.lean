import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二十八条（节选）　违反本实施办法规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_69225fb6b000_28 : Rule := ⟨"违反本实施办法规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_69225fb6b000_28 (e : Evidence) :
    review check_69225fb6b000_28 e = .refer ↔ directs check_69225fb6b000_28 e :=
  refer_iff check_69225fb6b000_28 e
example : tests check_69225fb6b000_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三十二条（节选）　国家法律另有规定的，从其规定。
另有规定转致核对
-/
def check_10943c2a2fd2_32 : Rule := ⟨"", "国家法律", "另有规定", .alternative⟩
theorem rule_10943c2a2fd2_32 (e : Evidence) :
    review check_10943c2a2fd2_32 e = .refer ↔ directs check_10943c2a2fd2_32 e :=
  refer_iff check_10943c2a2fd2_32 e
example : tests check_10943c2a2fd2_32 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十八条（节选）　法律对产品质量的监督检查另有规定的，从其规定。
另有规定转致核对
-/
def check_6c9af649edd1_18 : Rule := ⟨"", "法律对产品质量的监督检查", "另有规定", .alternative⟩
theorem rule_6c9af649edd1_18 (e : Evidence) :
    review check_6c9af649edd1_18 e = .refer ↔ directs check_6c9af649edd1_18 e :=
  refer_iff check_6c9af649edd1_18 e
example : tests check_6c9af649edd1_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_4043a63a668d_32 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_4043a63a668d_32 (e : Evidence) :
    review check_4043a63a668d_32 e = .refer ↔ directs check_4043a63a668d_32 e :=
  refer_iff check_4043a63a668d_32 e
example : tests check_4043a63a668d_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第三十一条（节选）　法律、法规对旅游业融合发展另有规定的，从其规定。
另有规定转致核对
-/
def check_81eb5e09953f_31 : Rule := ⟨"", "法律、法规对旅游业融合发展", "另有规定", .alternative⟩
theorem rule_81eb5e09953f_31 (e : Evidence) :
    review check_81eb5e09953f_31 e = .refer ↔ directs check_81eb5e09953f_31 e :=
  refer_iff check_81eb5e09953f_31 e
example : tests check_81eb5e09953f_31 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第二条（节选）　国家级、省级历史文化名镇、名村和传统村落的保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_9df9ff1376d5_2 : Rule := ⟨"国家级、省级历史文化名镇、名村和传统村落的保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_9df9ff1376d5_2 (e : Evidence) :
    review check_9df9ff1376d5_2 e = .refer ↔ directs check_9df9ff1376d5_2 e :=
  refer_iff check_9df9ff1376d5_2 e
example : tests check_9df9ff1376d5_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0b453f2f8185_39 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_0b453f2f8185_39 (e : Evidence) :
    review check_0b453f2f8185_39 e = .refer ↔ directs check_0b453f2f8185_39 e :=
  refer_iff check_0b453f2f8185_39 e
example : tests check_0b453f2f8185_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第三十二条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_9d4a7a2729ee_32 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_9d4a7a2729ee_32 (e : Evidence) :
    review check_9d4a7a2729ee_32 e = .refer ↔ directs check_9d4a7a2729ee_32 e :=
  refer_iff check_9d4a7a2729ee_32 e
example : tests check_9d4a7a2729ee_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十一条（节选）　法律对设区的市制定法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_13842227fe27_11 : Rule := ⟨"", "法律对设区的市制定法规的事项", "另有规定", .alternative⟩
theorem rule_13842227fe27_11 (e : Evidence) :
    review check_13842227fe27_11 e = .refer ↔ directs check_13842227fe27_11 e :=
  refer_iff check_13842227fe27_11 e
example : tests check_13842227fe27_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_dcffcea8d02f_57 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_dcffcea8d02f_57 (e : Evidence) :
    review check_dcffcea8d02f_57 e = .refer ↔ directs check_dcffcea8d02f_57 e :=
  refer_iff check_dcffcea8d02f_57 e
example : tests check_dcffcea8d02f_57 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_9bd4cf5abcf3_57 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_9bd4cf5abcf3_57 (e : Evidence) :
    review check_9bd4cf5abcf3_57 e = .refer ↔ directs check_9bd4cf5abcf3_57 e :=
  refer_iff check_9bd4cf5abcf3_57 e
example : tests check_9bd4cf5abcf3_57 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二条（节选）　与其他市州相连的城市轨道交通的规划、建设、运营及其监督管理活动，国家和四川省另有规定的，从其规定。
另有规定转致核对
-/
def check_41d7b33bcc53_2 : Rule := ⟨"与其他市州相连的城市轨道交通的规划、建设、运营及其监督管理活动，", "国家和四川省", "另有规定", .alternative⟩
theorem rule_41d7b33bcc53_2 (e : Evidence) :
    review check_41d7b33bcc53_2 e = .refer ↔ directs check_41d7b33bcc53_2 e :=
  refer_iff check_41d7b33bcc53_2 e
example : tests check_41d7b33bcc53_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第七十二条（节选）　违反本条例的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_41d7b33bcc53_72 : Rule := ⟨"违反本条例的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_41d7b33bcc53_72 (e : Evidence) :
    review check_41d7b33bcc53_72 e = .refer ↔ directs check_41d7b33bcc53_72 e :=
  refer_iff check_41d7b33bcc53_72 e
example : tests check_41d7b33bcc53_72 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第六十四条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e5d34c41c2db_64 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_e5d34c41c2db_64 (e : Evidence) :
    review check_e5d34c41c2db_64 e = .refer ↔ directs check_e5d34c41c2db_64 e :=
  refer_iff check_e5d34c41c2db_64 e
example : tests check_e5d34c41c2db_64 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第六十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_9d62371b0773_62 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_9d62371b0773_62 (e : Evidence) :
    review check_9d62371b0773_62 e = .refer ↔ directs check_9d62371b0773_62 e :=
  refer_iff check_9d62371b0773_62 e
example : tests check_9d62371b0773_62 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第四十四条（节选）　本条例规定的禁止行为，国家、四川省相关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_56daf865b7ca_44 : Rule := ⟨"本条例规定的禁止行为，", "国家、四川省相关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_56daf865b7ca_44 (e : Evidence) :
    review check_56daf865b7ca_44 e = .refer ↔ directs check_56daf865b7ca_44 e :=
  refer_iff check_56daf865b7ca_44 e
example : tests check_56daf865b7ca_44 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十九条（节选）　违反本条例的行为，法律、法规已作出行政处罚规定的，从其规定；
处罚转致核对
-/
def check_fdf4e9e1e583_49 : Rule := ⟨"违反本条例的行为，", "法律、法规", "已作出行政处罚规定", .penalty⟩
theorem rule_fdf4e9e1e583_49 (e : Evidence) :
    review check_fdf4e9e1e583_49 e = .refer ↔ directs check_fdf4e9e1e583_49 e :=
  refer_iff check_fdf4e9e1e583_49 e
example : tests check_fdf4e9e1e583_49 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第十八条（节选）　法律、行政法规对非公共数据收集的目的和范围已有规定的，从其规定。
已有规定转致核对
-/
def check_d102e837a934_18 : Rule := ⟨"", "法律、行政法规对非公共数据收集的目的和范围", "已有规定", .existing⟩
theorem rule_d102e837a934_18 (e : Evidence) :
    review check_d102e837a934_18 e = .refer ↔ directs check_d102e837a934_18 e :=
  refer_iff check_d102e837a934_18 e
example : tests check_d102e837a934_18 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_188a14e6b874_39 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_188a14e6b874_39 (e : Evidence) :
    review check_188a14e6b874_39 e = .refer ↔ directs check_188a14e6b874_39 e :=
  refer_iff check_188a14e6b874_39 e
example : tests check_188a14e6b874_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第二条（节选）　法律、法规对饮用水水源保护区、自然保护地等特殊区域的水污染防治另有规定的，从其规定。
另有规定转致核对
-/
def check_709a0cf85ff7_2 : Rule := ⟨"", "法律、法规对饮用水水源保护区、自然保护地等特殊区域的水污染防治", "另有规定", .alternative⟩
theorem rule_709a0cf85ff7_2 (e : Evidence) :
    review check_709a0cf85ff7_2 e = .refer ↔ directs check_709a0cf85ff7_2 e :=
  refer_iff check_709a0cf85ff7_2 e
example : tests check_709a0cf85ff7_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_05f22fa19209_47 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_05f22fa19209_47 (e : Evidence) :
    review check_05f22fa19209_47 e = .refer ↔ directs check_05f22fa19209_47 e :=
  refer_iff check_05f22fa19209_47 e
example : tests check_05f22fa19209_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二条（节选）　法律、法规对森林、草原消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_1fe73089caaf_2 : Rule := ⟨"", "法律、法规对森林、草原消防工作", "另有规定", .alternative⟩
theorem rule_1fe73089caaf_2 (e : Evidence) :
    review check_1fe73089caaf_2 e = .refer ↔ directs check_1fe73089caaf_2 e :=
  refer_iff check_1fe73089caaf_2 e
example : tests check_1fe73089caaf_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十四条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_2a90d6335968_74 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_2a90d6335968_74 (e : Evidence) :
    review check_2a90d6335968_74 e = .refer ↔ directs check_2a90d6335968_74 e :=
  refer_iff check_2a90d6335968_74 e
example : tests check_2a90d6335968_74 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_67152250d4cb_50 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_67152250d4cb_50 (e : Evidence) :
    review check_67152250d4cb_50 e = .refer ↔ directs check_67152250d4cb_50 e :=
  refer_iff check_67152250d4cb_50 e
example : tests check_67152250d4cb_50 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第七十四条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_959632bbfd68_74 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_959632bbfd68_74 (e : Evidence) :
    review check_959632bbfd68_74 e = .refer ↔ directs check_959632bbfd68_74 e :=
  refer_iff check_959632bbfd68_74 e
example : tests check_959632bbfd68_74 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十三条（节选）　经营者不得违背消费者意愿估量计费，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_0cf9e7f12707_13 : Rule := ⟨"经营者不得违背消费者意愿估量计费，", "法律、法规", "另有规定", .alternative⟩
theorem rule_0cf9e7f12707_13 (e : Evidence) :
    review check_0cf9e7f12707_13 e = .refer ↔ directs check_0cf9e7f12707_13 e :=
  refer_iff check_0cf9e7f12707_13 e
example : tests check_0cf9e7f12707_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_f71d83d87f9e_36 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_f71d83d87f9e_36 (e : Evidence) :
    review check_f71d83d87f9e_36 e = .refer ↔ directs check_f71d83d87f9e_36 e :=
  refer_iff check_f71d83d87f9e_36 e
example : tests check_f71d83d87f9e_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a05e978f9e4b_32 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_a05e978f9e4b_32 (e : Evidence) :
    review check_a05e978f9e4b_32 e = .refer ↔ directs check_a05e978f9e4b_32 e :=
  refer_iff check_a05e978f9e4b_32 e
example : tests check_a05e978f9e4b_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_54ccddac04ca_46 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_54ccddac04ca_46 (e : Evidence) :
    review check_54ccddac04ca_46 e = .refer ↔ directs check_54ccddac04ca_46 e :=
  refer_iff check_54ccddac04ca_46 e
example : tests check_54ccddac04ca_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第四十三条（节选）　违反本条例规定的行为，《中华人民共和国长江保护法》等法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_316db6803b46_43 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国长江保护法》等法律法规", "另有规定", .alternative⟩
theorem rule_316db6803b46_43 (e : Evidence) :
    review check_316db6803b46_43 e = .refer ↔ directs check_316db6803b46_43 e :=
  refer_iff check_316db6803b46_43 e
example : tests check_316db6803b46_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e581c3678186_37 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_e581c3678186_37 (e : Evidence) :
    review check_e581c3678186_37 e = .refer ↔ directs check_e581c3678186_37 e :=
  refer_iff check_e581c3678186_37 e
example : tests check_e581c3678186_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
