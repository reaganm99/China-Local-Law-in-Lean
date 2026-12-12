import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第五十条（节选）　违反本条例，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_423e666bec29_50 : Rule := ⟨"违反本条例，", "法律、法规", "另有规定", .alternative⟩
theorem rule_423e666bec29_50 (e : Evidence) :
    review check_423e666bec29_50 e = .refer ↔ directs check_423e666bec29_50 e :=
  refer_iff check_423e666bec29_50 e
example : tests check_423e666bec29_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第三十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_5ddc593e2fa8_37 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_5ddc593e2fa8_37 (e : Evidence) :
    review check_5ddc593e2fa8_37 e = .refer ↔ directs check_5ddc593e2fa8_37 e :=
  refer_iff check_5ddc593e2fa8_37 e
example : tests check_5ddc593e2fa8_37 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十三条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_eea03cf3f952_33 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_eea03cf3f952_33 (e : Evidence) :
    review check_eea03cf3f952_33 e = .refer ↔ directs check_eea03cf3f952_33 e :=
  refer_iff check_eea03cf3f952_33 e
example : tests check_eea03cf3f952_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第四十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_6d3113ccfabc_45 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_6d3113ccfabc_45 (e : Evidence) :
    review check_6d3113ccfabc_45 e = .refer ↔ directs check_6d3113ccfabc_45 e :=
  refer_iff check_6d3113ccfabc_45 e
example : tests check_6d3113ccfabc_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c6901a439bd2_38 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c6901a439bd2_38 (e : Evidence) :
    review check_c6901a439bd2_38 e = .refer ↔ directs check_c6901a439bd2_38 e :=
  refer_iff check_c6901a439bd2_38 e
example : tests check_c6901a439bd2_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_44df46b30abd_73 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_44df46b30abd_73 (e : Evidence) :
    review check_44df46b30abd_73 e = .refer ↔ directs check_44df46b30abd_73 e :=
  refer_iff check_44df46b30abd_73 e
example : tests check_44df46b30abd_73 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_88e8154fb0b1_55 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_88e8154fb0b1_55 (e : Evidence) :
    review check_88e8154fb0b1_55 e = .refer ↔ directs check_88e8154fb0b1_55 e :=
  refer_iff check_88e8154fb0b1_55 e
example : tests check_88e8154fb0b1_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二条（节选）　多元化解纠纷工作，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_a15f76180be2_2 : Rule := ⟨"多元化解纠纷工作，", "法律法规", "有规定", .existing⟩
theorem rule_a15f76180be2_2 (e : Evidence) :
    review check_a15f76180be2_2 e = .refer ↔ directs check_a15f76180be2_2 e :=
  refer_iff check_a15f76180be2_2 e
example : tests check_a15f76180be2_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十一条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f13be06f7fe1_51 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_f13be06f7fe1_51 (e : Evidence) :
    review check_f13be06f7fe1_51 e = .refer ↔ directs check_f13be06f7fe1_51 e :=
  refer_iff check_f13be06f7fe1_51 e
example : tests check_f13be06f7fe1_51 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十九条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_088f7da97324_39 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_088f7da97324_39 (e : Evidence) :
    review check_088f7da97324_39 e = .refer ↔ directs check_088f7da97324_39 e :=
  refer_iff check_088f7da97324_39 e
example : tests check_088f7da97324_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_adeab8e113c9_46 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_adeab8e113c9_46 (e : Evidence) :
    review check_adeab8e113c9_46 e = .refer ↔ directs check_adeab8e113c9_46 e :=
  refer_iff check_adeab8e113c9_46 e
example : tests check_adeab8e113c9_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第四十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_a361da0f0272_40 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_a361da0f0272_40 (e : Evidence) :
    review check_a361da0f0272_40 e = .refer ↔ directs check_a361da0f0272_40 e :=
  refer_iff check_a361da0f0272_40 e
example : tests check_a361da0f0272_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第二十四条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_95c40482375e_24 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_95c40482375e_24 (e : Evidence) :
    review check_95c40482375e_24 e = .refer ↔ directs check_95c40482375e_24 e :=
  refer_iff check_95c40482375e_24 e
example : tests check_95c40482375e_24 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十九条（节选）　违反本条例，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_a55396d5dbd2_29 : Rule := ⟨"违反本条例，", "法律、法规", "已有规定", .existing⟩
theorem rule_a55396d5dbd2_29 (e : Evidence) :
    review check_a55396d5dbd2_29 e = .refer ↔ directs check_a55396d5dbd2_29 e :=
  refer_iff check_a55396d5dbd2_29 e
example : tests check_a55396d5dbd2_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第二条（节选）　法律、法规对风景名胜区、自然保护区、公园以及文物保护、非物质文化遗产保护、宗教活动场所等另有规定的，从其规定。
另有规定转致核对
-/
def check_8ae7d6606ffe_2 : Rule := ⟨"", "法律、法规对风景名胜区、自然保护区、公园以及文物保护、非物质文化遗产保护、宗教活动场所等", "另有规定", .alternative⟩
theorem rule_8ae7d6606ffe_2 (e : Evidence) :
    review check_8ae7d6606ffe_2 e = .refer ↔ directs check_8ae7d6606ffe_2 e :=
  refer_iff check_8ae7d6606ffe_2 e
example : tests check_8ae7d6606ffe_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第三十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_3e1c0df76e8c_35 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_3e1c0df76e8c_35 (e : Evidence) :
    review check_3e1c0df76e8c_35 e = .refer ↔ directs check_3e1c0df76e8c_35 e :=
  refer_iff check_3e1c0df76e8c_35 e
example : tests check_3e1c0df76e8c_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第三十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_2113465f2545_33 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_2113465f2545_33 (e : Evidence) :
    review check_2113465f2545_33 e = .refer ↔ directs check_2113465f2545_33 e :=
  refer_iff check_2113465f2545_33 e
example : tests check_2113465f2545_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第二条（节选）　法律、法规对湿地和风景名胜区、自然保护区内湖泊的保护另有规定的，从其规定。
另有规定转致核对
-/
def check_5f86a9b1f830_2 : Rule := ⟨"", "法律、法规对湿地和风景名胜区、自然保护区内湖泊的保护", "另有规定", .alternative⟩
theorem rule_5f86a9b1f830_2 (e : Evidence) :
    review check_5f86a9b1f830_2 e = .refer ↔ directs check_5f86a9b1f830_2 e :=
  refer_iff check_5f86a9b1f830_2 e
example : tests check_5f86a9b1f830_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第七十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_e20e554c4e88_73 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_e20e554c4e88_73 (e : Evidence) :
    review check_e20e554c4e88_73 e = .refer ↔ directs check_e20e554c4e88_73 e :=
  refer_iff check_e20e554c4e88_73 e
example : tests check_e20e554c4e88_73 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第二十三条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_be4e22bd5afe_23 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_be4e22bd5afe_23 (e : Evidence) :
    review check_be4e22bd5afe_23 e = .refer ↔ directs check_be4e22bd5afe_23 e :=
  refer_iff check_be4e22bd5afe_23 e
example : tests check_be4e22bd5afe_23 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十八条（节选）　违反本条例规定，法律法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_88dc54c14d2b_48 : Rule := ⟨"违反本条例规定，", "法律法规对法律责任", "已有规定", .liability⟩
theorem rule_88dc54c14d2b_48 (e : Evidence) :
    review check_88dc54c14d2b_48 e = .refer ↔ directs check_88dc54c14d2b_48 e :=
  refer_iff check_88dc54c14d2b_48 e
example : tests check_88dc54c14d2b_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第六十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_172e9ad8f38b_63 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_172e9ad8f38b_63 (e : Evidence) :
    review check_172e9ad8f38b_63 e = .refer ↔ directs check_172e9ad8f38b_63 e :=
  refer_iff check_172e9ad8f38b_63 e
example : tests check_172e9ad8f38b_63 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第五十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_335eeeeaddca_50 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_335eeeeaddca_50 (e : Evidence) :
    review check_335eeeeaddca_50 e = .refer ↔ directs check_335eeeeaddca_50 e :=
  refer_iff check_335eeeeaddca_50 e
example : tests check_335eeeeaddca_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
