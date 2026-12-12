import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十二条（节选）　地方性法规对配套的具体规定制定期限另有规定的，从其规定。
另有规定转致核对
-/
def check_10332f7df3b4_12 : Rule := ⟨"", "地方性法规对配套的具体规定制定期限", "另有规定", .alternative⟩
theorem rule_10332f7df3b4_12 (e : Evidence) :
    review check_10332f7df3b4_12 e = .refer ↔ directs check_10332f7df3b4_12 e :=
  refer_iff check_10332f7df3b4_12 e
example : tests check_10332f7df3b4_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十五条（节选）　法律、法规对设区的市人民代表大会常务委员会议事程序已有规定的，从其规定。
已有规定转致核对
-/
def check_1d64eb3027bf_35 : Rule := ⟨"", "法律、法规对设区的市人民代表大会常务委员会议事程序", "已有规定", .existing⟩
theorem rule_1d64eb3027bf_35 (e : Evidence) :
    review check_1d64eb3027bf_35 e = .refer ↔ directs check_1d64eb3027bf_35 e :=
  refer_iff check_1d64eb3027bf_35 e
example : tests check_1d64eb3027bf_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第三十一条（节选）　法律、法规对物业管理有规定的，从其规定。
已有规定转致核对
-/
def check_03e880ae9453_31 : Rule := ⟨"", "法律、法规对物业管理", "有规定", .existing⟩
theorem rule_03e880ae9453_31 (e : Evidence) :
    review check_03e880ae9453_31 e = .refer ↔ directs check_03e880ae9453_31 e :=
  refer_iff check_03e880ae9453_31 e
example : tests check_03e880ae9453_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二条（节选）　涉及文物的保护管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_7677cf8e5ebb_2 : Rule := ⟨"涉及文物的保护管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_7677cf8e5ebb_2 (e : Evidence) :
    review check_7677cf8e5ebb_2 e = .refer ↔ directs check_7677cf8e5ebb_2 e :=
  refer_iff check_7677cf8e5ebb_2 e
example : tests check_7677cf8e5ebb_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第二十四条（节选）　法律、法规对城市绿化以及城市绿化中古树名木等管理有规定的，从其规定。
已有规定转致核对
-/
def check_cfa8b89b2fd6_24 : Rule := ⟨"", "法律、法规对城市绿化以及城市绿化中古树名木等管理", "有规定", .existing⟩
theorem rule_cfa8b89b2fd6_24 (e : Evidence) :
    review check_cfa8b89b2fd6_24 e = .refer ↔ directs check_cfa8b89b2fd6_24 e :=
  refer_iff check_cfa8b89b2fd6_24 e
example : tests check_cfa8b89b2fd6_24 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十八条（节选）　法律、法规对城镇排水与污水处理已有规定的，从其规定。
已有规定转致核对
-/
def check_e7ff7a4e0033_18 : Rule := ⟨"", "法律、法规对城镇排水与污水处理", "已有规定", .existing⟩
theorem rule_e7ff7a4e0033_18 (e : Evidence) :
    review check_e7ff7a4e0033_18 e = .refer ↔ directs check_e7ff7a4e0033_18 e :=
  refer_iff check_e7ff7a4e0033_18 e
example : tests check_e7ff7a4e0033_18 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第二十五条（节选）　法律、法规对燃气管理已有规定的，从其规定。
已有规定转致核对
-/
def check_4cbf957d3e1e_25 : Rule := ⟨"", "法律、法规对燃气管理", "已有规定", .existing⟩
theorem rule_4cbf957d3e1e_25 (e : Evidence) :
    review check_4cbf957d3e1e_25 e = .refer ↔ directs check_4cbf957d3e1e_25 e :=
  refer_iff check_4cbf957d3e1e_25 e
example : tests check_4cbf957d3e1e_25 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十八条（节选）　法律、法规对市容、环境卫生和生活垃圾管理已有规定的，从其规定。
已有规定转致核对
-/
def check_6677b34f8a8a_38 : Rule := ⟨"", "法律、法规对市容、环境卫生和生活垃圾管理", "已有规定", .existing⟩
theorem rule_6677b34f8a8a_38 (e : Evidence) :
    review check_6677b34f8a8a_38 e = .refer ↔ directs check_6677b34f8a8a_38 e :=
  refer_iff check_6677b34f8a8a_38 e
example : tests check_6677b34f8a8a_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第二十条（节选）　法律、法规对促进文明行为有规定的，从其规定。
已有规定转致核对
-/
def check_5234542de907_20 : Rule := ⟨"", "法律、法规对促进文明行为", "有规定", .existing⟩
theorem rule_5234542de907_20 (e : Evidence) :
    review check_5234542de907_20 e = .refer ↔ directs check_5234542de907_20 e :=
  refer_iff check_5234542de907_20 e
example : tests check_5234542de907_20 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十八条（节选）　法律、法规对档案管理另有规定的，从其规定。
另有规定转致核对
-/
def check_a537dee8cf8f_18 : Rule := ⟨"", "法律、法规对档案管理", "另有规定", .alternative⟩
theorem rule_a537dee8cf8f_18 (e : Evidence) :
    review check_a537dee8cf8f_18 e = .refer ↔ directs check_a537dee8cf8f_18 e :=
  refer_iff check_a537dee8cf8f_18 e
example : tests check_a537dee8cf8f_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第二十条（节选）　法律、法规对违法建设治理有规定的，从其规定。
已有规定转致核对
-/
def check_8245e507c89a_20 : Rule := ⟨"", "法律、法规对违法建设治理", "有规定", .existing⟩
theorem rule_8245e507c89a_20 (e : Evidence) :
    review check_8245e507c89a_20 e = .refer ↔ directs check_8245e507c89a_20 e :=
  refer_iff check_8245e507c89a_20 e
example : tests check_8245e507c89a_20 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
