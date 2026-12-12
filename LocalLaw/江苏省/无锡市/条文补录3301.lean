import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四十八条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ba9e1a2068c9_48 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ba9e1a2068c9_48 (e : Evidence) :
    review check_ba9e1a2068c9_48 e = .refer ↔ directs check_ba9e1a2068c9_48 e :=
  refer_iff check_ba9e1a2068c9_48 e
example : tests check_ba9e1a2068c9_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二条（节选）　对生产经营场所、宗教活动场所、文物保护单位、历史建筑、历史文化街区、风景名胜区等范围内的房屋安全管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f073d67d341c_2 : Rule := ⟨"对生产经营场所、宗教活动场所、文物保护单位、历史建筑、历史文化街区、风景名胜区等范围内的房屋安全管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_f073d67d341c_2 (e : Evidence) :
    review check_f073d67d341c_2 e = .refer ↔ directs check_f073d67d341c_2 e :=
  refer_iff check_f073d67d341c_2 e
example : tests check_f073d67d341c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第十条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_e2b87a45285a_10 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_e2b87a45285a_10 (e : Evidence) :
    review check_e2b87a45285a_10 e = .refer ↔ directs check_e2b87a45285a_10 e :=
  refer_iff check_e2b87a45285a_10 e
example : tests check_e2b87a45285a_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二条（节选）　长江、太湖等流域性河道的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_5aba2b9d4b26_2 : Rule := ⟨"长江、太湖等流域性河道的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_5aba2b9d4b26_2 (e : Evidence) :
    review check_5aba2b9d4b26_2 e = .refer ↔ directs check_5aba2b9d4b26_2 e :=
  refer_iff check_5aba2b9d4b26_2 e
example : tests check_5aba2b9d4b26_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十六条（节选）　对违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5aba2b9d4b26_46 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_5aba2b9d4b26_46 (e : Evidence) :
    review check_5aba2b9d4b26_46 e = .refer ↔ directs check_5aba2b9d4b26_46 e :=
  refer_iff check_5aba2b9d4b26_46 e
example : tests check_5aba2b9d4b26_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第十一条（节选）　国家和省对生态补偿资金承担方式另有规定的，从其规定。
另有规定转致核对
-/
def check_1699a8a9a1bc_11 : Rule := ⟨"", "国家和省对生态补偿资金承担方式", "另有规定", .alternative⟩
theorem rule_1699a8a9a1bc_11 (e : Evidence) :
    review check_1699a8a9a1bc_11 e = .refer ↔ directs check_1699a8a9a1bc_11 e :=
  refer_iff check_1699a8a9a1bc_11 e
example : tests check_1699a8a9a1bc_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
