import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5c7da169b3a0_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5c7da169b3a0_23 (e : Evidence) :
    review check_5c7da169b3a0_23 e = .refer ↔ directs check_5c7da169b3a0_23 e :=
  refer_iff check_5c7da169b3a0_23 e
example : tests check_5c7da169b3a0_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第三十一条（节选）　市场开办者、场内经营者违反本条例规定的行为，法律、法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_e89975e9bbcb_31 : Rule := ⟨"市场开办者、场内经营者违反本条例规定的行为，", "法律、法规", "另有法律责任规定", .liability⟩
theorem rule_e89975e9bbcb_31 (e : Evidence) :
    review check_e89975e9bbcb_31 e = .refer ↔ directs check_e89975e9bbcb_31 e :=
  refer_iff check_e89975e9bbcb_31 e
example : tests check_e89975e9bbcb_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第二十三条（节选）　机动车公共停车场的管理活动，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_fe72df39421f_23 : Rule := ⟨"机动车公共停车场的管理活动，", "法律法规", "有规定", .existing⟩
theorem rule_fe72df39421f_23 (e : Evidence) :
    review check_fe72df39421f_23 e = .refer ↔ directs check_fe72df39421f_23 e :=
  refer_iff check_fe72df39421f_23 e
example : tests check_fe72df39421f_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第三十五条（节选）　违反本条例规定，法律法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_b6a3b6533ec8_35 : Rule := ⟨"违反本条例规定，", "法律法规", "另有法律责任规定", .liability⟩
theorem rule_b6a3b6533ec8_35 (e : Evidence) :
    review check_b6a3b6533ec8_35 e = .refer ↔ directs check_b6a3b6533ec8_35 e :=
  refer_iff check_b6a3b6533ec8_35 e
example : tests check_b6a3b6533ec8_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第六十七条（节选）　违反本条例规定，其他法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_7a4e2b8569ae_67 : Rule := ⟨"违反本条例规定，", "其他法律法规", "已有规定", .existing⟩
theorem rule_7a4e2b8569ae_67 (e : Evidence) :
    review check_7a4e2b8569ae_67 e = .refer ↔ directs check_7a4e2b8569ae_67 e :=
  refer_iff check_7a4e2b8569ae_67 e
example : tests check_7a4e2b8569ae_67 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第三十三条（节选）　违反本条例规定实施的不文明行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5414b83900be_33 : Rule := ⟨"违反本条例规定实施的不文明行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5414b83900be_33 (e : Evidence) :
    review check_5414b83900be_33 e = .refer ↔ directs check_5414b83900be_33 e :=
  refer_iff check_5414b83900be_33 e
example : tests check_5414b83900be_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第三十三条（节选）　违反本条例规定，法律法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_e854c666f069_33 : Rule := ⟨"违反本条例规定，", "法律法规", "另有法律责任规定", .liability⟩
theorem rule_e854c666f069_33 (e : Evidence) :
    review check_e854c666f069_33 e = .refer ↔ directs check_e854c666f069_33 e :=
  refer_iff check_e854c666f069_33 e
example : tests check_e854c666f069_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第二条（节选）　《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规对物业管理活动及其监督管理有规定的，从其规定。
已有规定转致核对
-/
def check_8fcc0df56b5b_2 : Rule := ⟨"", "《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规对物业管理活动及其监督管理", "有规定", .existing⟩
theorem rule_8fcc0df56b5b_2 (e : Evidence) :
    review check_8fcc0df56b5b_2 e = .refer ↔ directs check_8fcc0df56b5b_2 e :=
  refer_iff check_8fcc0df56b5b_2 e
example : tests check_8fcc0df56b5b_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二条（节选）　法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_9e0923b58264_2 : Rule := ⟨"", "法律法规", "已有规定", .existing⟩
theorem rule_9e0923b58264_2 (e : Evidence) :
    review check_9e0923b58264_2 e = .refer ↔ directs check_9e0923b58264_2 e :=
  refer_iff check_9e0923b58264_2 e
example : tests check_9e0923b58264_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十七条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9e0923b58264_27 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_9e0923b58264_27 (e : Evidence) :
    review check_9e0923b58264_27 e = .refer ↔ directs check_9e0923b58264_27 e :=
  refer_iff check_9e0923b58264_27 e
example : tests check_9e0923b58264_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二条（节选）　法律、法规对集中式饮用水水源保护另有规定的，从其规定。
另有规定转致核对
-/
def check_8b097fe53623_2 : Rule := ⟨"", "法律、法规对集中式饮用水水源保护", "另有规定", .alternative⟩
theorem rule_8b097fe53623_2 (e : Evidence) :
    review check_8b097fe53623_2 e = .refer ↔ directs check_8b097fe53623_2 e :=
  refer_iff check_8b097fe53623_2 e
example : tests check_8b097fe53623_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
