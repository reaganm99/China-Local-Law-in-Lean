import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第二条（节选）　法律、行政法规和国务院规定对求职、招聘和开展人力资源服务另有规定的，从其规定。
另有规定转致核对
-/
def check_36aa6ed1d30c_2 : Rule := ⟨"", "法律、行政法规和国务院规定对求职、招聘和开展人力资源服务", "另有规定", .alternative⟩
theorem rule_36aa6ed1d30c_2 (e : Evidence) :
    review check_36aa6ed1d30c_2 e = .refer ↔ directs check_36aa6ed1d30c_2 e :=
  refer_iff check_36aa6ed1d30c_2 e
example : tests check_36aa6ed1d30c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十二条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f5a18c8da102_72 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_f5a18c8da102_72 (e : Evidence) :
    review check_f5a18c8da102_72 e = .refer ↔ directs check_f5a18c8da102_72 e :=
  refer_iff check_f5a18c8da102_72 e
example : tests check_f5a18c8da102_72 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第六十条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7f757487f8e1_60 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7f757487f8e1_60 (e : Evidence) :
    review check_7f757487f8e1_60 e = .refer ↔ directs check_7f757487f8e1_60 e :=
  refer_iff check_7f757487f8e1_60 e
example : tests check_7f757487f8e1_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二条（节选）　法律、行政法规对建筑活动另有规定的，从其规定。
另有规定转致核对
-/
def check_9502480e74c6_2 : Rule := ⟨"", "法律、行政法规对建筑活动", "另有规定", .alternative⟩
theorem rule_9502480e74c6_2 (e : Evidence) :
    review check_9502480e74c6_2 e = .refer ↔ directs check_9502480e74c6_2 e :=
  refer_iff check_9502480e74c6_2 e
example : tests check_9502480e74c6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十四条（节选）　法律、法规和规章对建筑工程竣工验收另有规定的，从其规定。
另有规定转致核对
-/
def check_9502480e74c6_54 : Rule := ⟨"", "法律、法规和规章对建筑工程竣工验收", "另有规定", .alternative⟩
theorem rule_9502480e74c6_54 (e : Evidence) :
    review check_9502480e74c6_54 e = .refer ↔ directs check_9502480e74c6_54 e :=
  refer_iff check_9502480e74c6_54 e
example : tests check_9502480e74c6_54 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十六条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_5bd4a108cdc1_26 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_5bd4a108cdc1_26 (e : Evidence) :
    review check_5bd4a108cdc1_26 e = .refer ↔ directs check_5bd4a108cdc1_26 e :=
  refer_iff check_5bd4a108cdc1_26 e
example : tests check_5bd4a108cdc1_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第六十条（节选）　违反本条例规定的行为，其他法律、法规对法律责任另有规定的，从其规定。
责任转致核对
-/
def check_5d1e7e210deb_60 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规对法律责任", "另有规定", .liability⟩
theorem rule_5d1e7e210deb_60 (e : Evidence) :
    review check_5d1e7e210deb_60 e = .refer ↔ directs check_5d1e7e210deb_60 e :=
  refer_iff check_5d1e7e210deb_60 e
example : tests check_5d1e7e210deb_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二条（节选）　法律、行政法规和国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_3439c55e06f6_2 : Rule := ⟨"", "法律、行政法规和国务院决定", "另有规定", .alternative⟩
theorem rule_3439c55e06f6_2 (e : Evidence) :
    review check_3439c55e06f6_2 e = .refer ↔ directs check_3439c55e06f6_2 e :=
  refer_iff check_3439c55e06f6_2 e
example : tests check_3439c55e06f6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十四条（节选）　违反本条例规定的行为，《中华人民共和国水文条例》已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0a720ed8e961_34 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国水文条例》", "已有处罚规定", .penalty⟩
theorem rule_0a720ed8e961_34 (e : Evidence) :
    review check_0a720ed8e961_34 e = .refer ↔ directs check_0a720ed8e961_34 e :=
  refer_iff check_0a720ed8e961_34 e
example : tests check_0a720ed8e961_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十八条（节选）　国家对计价标准和方法另有规定的，从其规定。
另有规定转致核对
-/
def check_8bf2674a0b5d_18 : Rule := ⟨"", "国家对计价标准和方法", "另有规定", .alternative⟩
theorem rule_8bf2674a0b5d_18 (e : Evidence) :
    review check_8bf2674a0b5d_18 e = .refer ↔ directs check_8bf2674a0b5d_18 e :=
  refer_iff check_8bf2674a0b5d_18 e
example : tests check_8bf2674a0b5d_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_5d8cb914bc4c_40 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_5d8cb914bc4c_40 (e : Evidence) :
    review check_5d8cb914bc4c_40 e = .refer ↔ directs check_5d8cb914bc4c_40 e :=
  refer_iff check_5d8cb914bc4c_40 e
example : tests check_5d8cb914bc4c_40 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十六条（节选）　法律、行政法规或者国家技术规范另有规定的，从其规定。
另有规定转致核对
-/
def check_01e10a361e8c_36 : Rule := ⟨"", "法律、行政法规或者国家技术规范", "另有规定", .alternative⟩
theorem rule_01e10a361e8c_36 (e : Evidence) :
    review check_01e10a361e8c_36 e = .refer ↔ directs check_01e10a361e8c_36 e :=
  refer_iff check_01e10a361e8c_36 e
example : tests check_01e10a361e8c_36 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第四十八条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a86ce9b2de09_48 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_a86ce9b2de09_48 (e : Evidence) :
    review check_a86ce9b2de09_48 e = .refer ↔ directs check_a86ce9b2de09_48 e :=
  refer_iff check_a86ce9b2de09_48 e
example : tests check_a86ce9b2de09_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
