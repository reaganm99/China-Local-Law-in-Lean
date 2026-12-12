import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第五十五条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a6a525d62e0b_55 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_a6a525d62e0b_55 (e : Evidence) :
    review check_a6a525d62e0b_55 e = .refer ↔ directs check_a6a525d62e0b_55 e :=
  refer_iff check_a6a525d62e0b_55 e
example : tests check_a6a525d62e0b_55 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第六十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a6481f2fc140_66 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_a6481f2fc140_66 (e : Evidence) :
    review check_a6481f2fc140_66 e = .refer ↔ directs check_a6481f2fc140_66 e :=
  refer_iff check_a6481f2fc140_66 e
example : tests check_a6481f2fc140_66 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第五十三条（节选）　违反本条例的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1c5e40ec8ca9_53 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1c5e40ec8ca9_53 (e : Evidence) :
    review check_1c5e40ec8ca9_53 e = .refer ↔ directs check_1c5e40ec8ca9_53 e :=
  refer_iff check_1c5e40ec8ca9_53 e
example : tests check_1c5e40ec8ca9_53 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四十八条（节选）　违反本办法规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ba9b2324490a_48 : Rule := ⟨"违反本办法规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ba9b2324490a_48 (e : Evidence) :
    review check_ba9b2324490a_48 e = .refer ↔ directs check_ba9b2324490a_48 e :=
  refer_iff check_ba9b2324490a_48 e
example : tests check_ba9b2324490a_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bc75d3aab00d_33 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_bc75d3aab00d_33 (e : Evidence) :
    review check_bc75d3aab00d_33 e = .refer ↔ directs check_bc75d3aab00d_33 e :=
  refer_iff check_bc75d3aab00d_33 e
example : tests check_bc75d3aab00d_33 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第七十条（节选）　自治区对减免门票另有规定的，从其规定。
另有规定转致核对
-/
def check_88912db05c36_70 : Rule := ⟨"", "自治区对减免门票", "另有规定", .alternative⟩
theorem rule_88912db05c36_70 (e : Evidence) :
    review check_88912db05c36_70 e = .refer ↔ directs check_88912db05c36_70 e :=
  refer_iff check_88912db05c36_70 e
example : tests check_88912db05c36_70 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四十一条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_485bb695aa8b_41 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_485bb695aa8b_41 (e : Evidence) :
    review check_485bb695aa8b_41 e = .refer ↔ directs check_485bb695aa8b_41 e :=
  refer_iff check_485bb695aa8b_41 e
example : tests check_485bb695aa8b_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二条（节选）　法律法规对森林和草原消防工作另有规定的，从其规定。
另有规定转致核对
-/
def check_a62c00e7ea04_2 : Rule := ⟨"", "法律法规对森林和草原消防工作", "另有规定", .alternative⟩
theorem rule_a62c00e7ea04_2 (e : Evidence) :
    review check_a62c00e7ea04_2 e = .refer ↔ directs check_a62c00e7ea04_2 e :=
  refer_iff check_a62c00e7ea04_2 e
example : tests check_a62c00e7ea04_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二十九条（节选）　网络运营者或者公民、法人和其他组织违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_40f5add89353_29 : Rule := ⟨"网络运营者或者公民、法人和其他组织违反本条例规定的行为，", "法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_40f5add89353_29 (e : Evidence) :
    review check_40f5add89353_29 e = .refer ↔ directs check_40f5add89353_29 e :=
  refer_iff check_40f5add89353_29 e
example : tests check_40f5add89353_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第四十六条（节选）　本条例规定的违法行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bcd8c72adc58_46 : Rule := ⟨"本条例规定的违法行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_bcd8c72adc58_46 (e : Evidence) :
    review check_bcd8c72adc58_46 e = .refer ↔ directs check_bcd8c72adc58_46 e :=
  refer_iff check_bcd8c72adc58_46 e
example : tests check_bcd8c72adc58_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第六十二条（节选）　违反本条例规定，《中华人民共和国邮政法》和相关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0d2d1d5d9e34_62 : Rule := ⟨"违反本条例规定，", "《中华人民共和国邮政法》和相关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_0d2d1d5d9e34_62 (e : Evidence) :
    review check_0d2d1d5d9e34_62 e = .refer ↔ directs check_0d2d1d5d9e34_62 e :=
  refer_iff check_0d2d1d5d9e34_62 e
example : tests check_0d2d1d5d9e34_62 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
