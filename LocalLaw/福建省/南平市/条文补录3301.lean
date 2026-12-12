import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第二条（节选）　本办法涉及森林资源、城市公园、古树名木等，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_fb5617368fec_2 : Rule := ⟨"本办法涉及森林资源、城市公园、古树名木等，", "法律、法规", "已有规定", .existing⟩
theorem rule_fb5617368fec_2 (e : Evidence) :
    review check_fb5617368fec_2 e = .refer ↔ directs check_fb5617368fec_2 e :=
  refer_iff check_fb5617368fec_2 e
example : tests check_fb5617368fec_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第三十条（节选）　违反本办法，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1d6a08926a99_30 : Rule := ⟨"违反本办法，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_1d6a08926a99_30 (e : Evidence) :
    review check_1d6a08926a99_30 e = .refer ↔ directs check_1d6a08926a99_30 e :=
  refer_iff check_1d6a08926a99_30 e
example : tests check_1d6a08926a99_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第二条（节选）　河岸生态地属于自然保护区、风景名胜区、饮用水水源保护区或者划入生态保护红线部分，以及涉及耕地、林地、湿地，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_bbaf48241c89_2 : Rule := ⟨"河岸生态地属于自然保护区、风景名胜区、饮用水水源保护区或者划入生态保护红线部分，以及涉及耕地、林地、湿地，", "法律、法规", "已有规定", .existing⟩
theorem rule_bbaf48241c89_2 (e : Evidence) :
    review check_bbaf48241c89_2 e = .refer ↔ directs check_bbaf48241c89_2 e :=
  refer_iff check_bbaf48241c89_2 e
example : tests check_bbaf48241c89_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十七条（节选）　违反本规定，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bbaf48241c89_17 : Rule := ⟨"违反本规定，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_bbaf48241c89_17 (e : Evidence) :
    review check_bbaf48241c89_17 e = .refer ↔ directs check_bbaf48241c89_17 e :=
  refer_iff check_bbaf48241c89_17 e
example : tests check_bbaf48241c89_17 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第三十条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fe51e9f285c0_30 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_fe51e9f285c0_30 (e : Evidence) :
    review check_fe51e9f285c0_30 e = .refer ↔ directs check_fe51e9f285c0_30 e :=
  refer_iff check_fe51e9f285c0_30 e
example : tests check_fe51e9f285c0_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
