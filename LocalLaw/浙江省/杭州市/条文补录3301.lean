import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十四条（节选）　法律、法规对文物、历史建筑保护另有规定的，从其规定。
另有规定转致核对
-/
def check_b5495c42a799_44 : Rule := ⟨"", "法律、法规对文物、历史建筑保护", "另有规定", .alternative⟩
theorem rule_b5495c42a799_44 (e : Evidence) :
    review check_b5495c42a799_44 e = .refer ↔ directs check_b5495c42a799_44 e :=
  refer_iff check_b5495c42a799_44 e
example : tests check_b5495c42a799_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b5495c42a799_51 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b5495c42a799_51 (e : Evidence) :
    review check_b5495c42a799_51 e = .refer ↔ directs check_b5495c42a799_51 e :=
  refer_iff check_b5495c42a799_51 e
example : tests check_b5495c42a799_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第三十六条（节选）　从业单位违反本条例规定的行为，《中华人民共和国公路法》、《中华人民共和国港口法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《建设工程安全生产管理条例》等法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_80fadcb6927e_36 : Rule := ⟨"从业单位违反本条例规定的行为，", "《中华人民共和国公路法》、《中华人民共和国港口法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《建设工程安全生产管理条例》等法律、法规", "已有处罚规定", .penalty⟩
theorem rule_80fadcb6927e_36 (e : Evidence) :
    review check_80fadcb6927e_36 e = .refer ↔ directs check_80fadcb6927e_36 e :=
  refer_iff check_80fadcb6927e_36 e
example : tests check_80fadcb6927e_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f7979d994ea1_52 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f7979d994ea1_52 (e : Evidence) :
    review check_f7979d994ea1_52 e = .refer ↔ directs check_f7979d994ea1_52 e :=
  refer_iff check_f7979d994ea1_52 e
example : tests check_f7979d994ea1_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第五十六条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_817154cf3755_56 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_817154cf3755_56 (e : Evidence) :
    review check_817154cf3755_56 e = .refer ↔ directs check_817154cf3755_56 e :=
  refer_iff check_817154cf3755_56 e
example : tests check_817154cf3755_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第四十条（节选）　违反本条例规定，《中华人民共和国公路法》、国务院《公路安全保护条例》《收费公路管理条例》和《浙江省公路路政管理条例》等法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_a731c7e7d414_40 : Rule := ⟨"违反本条例规定，", "《中华人民共和国公路法》、国务院《公路安全保护条例》《收费公路管理条例》和《浙江省公路路政管理条例》等法律、法规", "已有规定", .existing⟩
theorem rule_a731c7e7d414_40 (e : Evidence) :
    review check_a731c7e7d414_40 e = .refer ↔ directs check_a731c7e7d414_40 e :=
  refer_iff check_a731c7e7d414_40 e
example : tests check_a731c7e7d414_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_70255d153d62_42 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_70255d153d62_42 (e : Evidence) :
    review check_70255d153d62_42 e = .refer ↔ directs check_70255d153d62_42 e :=
  refer_iff check_70255d153d62_42 e
example : tests check_70255d153d62_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第十九条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e52333f8db5c_19 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e52333f8db5c_19 (e : Evidence) :
    review check_e52333f8db5c_19 e = .refer ↔ directs check_e52333f8db5c_19 e :=
  refer_iff check_e52333f8db5c_19 e
example : tests check_e52333f8db5c_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f480ea87c881_45 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f480ea87c881_45 (e : Evidence) :
    review check_f480ea87c881_45 e = .refer ↔ directs check_f480ea87c881_45 e :=
  refer_iff check_f480ea87c881_45 e
example : tests check_f480ea87c881_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十九条（节选）　法律、法规对登记发证另有规定的，从其规定。
另有规定转致核对
-/
def check_05bb26118c4f_29 : Rule := ⟨"", "法律、法规对登记发证", "另有规定", .alternative⟩
theorem rule_05bb26118c4f_29 (e : Evidence) :
    review check_05bb26118c4f_29 e = .refer ↔ directs check_05bb26118c4f_29 e :=
  refer_iff check_05bb26118c4f_29 e
example : tests check_05bb26118c4f_29 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十五条（节选）　法律、行政法规对专项规划的编制和审批另有规定的，从其规定。
另有规定转致核对
-/
def check_6e1d1f706004_15 : Rule := ⟨"", "法律、行政法规对专项规划的编制和审批", "另有规定", .alternative⟩
theorem rule_6e1d1f706004_15 (e : Evidence) :
    review check_6e1d1f706004_15 e = .refer ↔ directs check_6e1d1f706004_15 e :=
  refer_iff check_6e1d1f706004_15 e
example : tests check_6e1d1f706004_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1173fc86e5ae_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1173fc86e5ae_40 (e : Evidence) :
    review check_1173fc86e5ae_40 e = .refer ↔ directs check_1173fc86e5ae_40 e :=
  refer_iff check_1173fc86e5ae_40 e
example : tests check_1173fc86e5ae_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第二十条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_77ddcffda703_20 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_77ddcffda703_20 (e : Evidence) :
    review check_77ddcffda703_20 e = .refer ↔ directs check_77ddcffda703_20 e :=
  refer_iff check_77ddcffda703_20 e
example : tests check_77ddcffda703_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第二十一条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0c25d030c634_21 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0c25d030c634_21 (e : Evidence) :
    review check_0c25d030c634_21 e = .refer ↔ directs check_0c25d030c634_21 e :=
  refer_iff check_0c25d030c634_21 e
example : tests check_0c25d030c634_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第四十九条（节选）　对违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6414920be96c_49 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_6414920be96c_49 (e : Evidence) :
    review check_6414920be96c_49 e = .refer ↔ directs check_6414920be96c_49 e :=
  refer_iff check_6414920be96c_49 e
example : tests check_6414920be96c_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第四十二条（节选）　违反本条例规定的行为，《中华人民共和国安全生产法》、《浙江省安全生产条例》及其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_818fff0eb814_42 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国安全生产法》、《浙江省安全生产条例》及其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_818fff0eb814_42 (e : Evidence) :
    review check_818fff0eb814_42 e = .refer ↔ directs check_818fff0eb814_42 e :=
  refer_iff check_818fff0eb814_42 e
example : tests check_818fff0eb814_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_19a52761a995_20 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_19a52761a995_20 (e : Evidence) :
    review check_19a52761a995_20 e = .refer ↔ directs check_19a52761a995_20 e :=
  refer_iff check_19a52761a995_20 e
example : tests check_19a52761a995_20 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8afb9d0ad596_45 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_8afb9d0ad596_45 (e : Evidence) :
    review check_8afb9d0ad596_45 e = .refer ↔ directs check_8afb9d0ad596_45 e :=
  refer_iff check_8afb9d0ad596_45 e
example : tests check_8afb9d0ad596_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e93747391600_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e93747391600_43 (e : Evidence) :
    review check_e93747391600_43 e = .refer ↔ directs check_e93747391600_43 e :=
  refer_iff check_e93747391600_43 e
example : tests check_e93747391600_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第十六条（节选）　违反本规定，《中华人民共和国消防法》和《浙江省消防条例》等法律、法规已规定行政处罚的，从其规定。
处罚转致核对
-/
def check_6c3ca6275f7b_16 : Rule := ⟨"违反本规定，", "《中华人民共和国消防法》和《浙江省消防条例》等法律、法规", "已规定行政处罚", .penalty⟩
theorem rule_6c3ca6275f7b_16 (e : Evidence) :
    review check_6c3ca6275f7b_16 e = .refer ↔ directs check_6c3ca6275f7b_16 e :=
  refer_iff check_6c3ca6275f7b_16 e
example : tests check_6c3ca6275f7b_16 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第三十条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_614877fca674_30 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_614877fca674_30 (e : Evidence) :
    review check_614877fca674_30 e = .refer ↔ directs check_614877fca674_30 e :=
  refer_iff check_614877fca674_30 e
example : tests check_614877fca674_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f55caa1537d5_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f55caa1537d5_40 (e : Evidence) :
    review check_f55caa1537d5_40 e = .refer ↔ directs check_f55caa1537d5_40 e :=
  refer_iff check_f55caa1537d5_40 e
example : tests check_f55caa1537d5_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_97a4c46834ed_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_97a4c46834ed_43 (e : Evidence) :
    review check_97a4c46834ed_43 e = .refer ↔ directs check_97a4c46834ed_43 e :=
  refer_iff check_97a4c46834ed_43 e
example : tests check_97a4c46834ed_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十八条（节选）　法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_920313a43a78_18 : Rule := ⟨"", "法律、行政法规", "另有规定", .alternative⟩
theorem rule_920313a43a78_18 (e : Evidence) :
    review check_920313a43a78_18 e = .refer ↔ directs check_920313a43a78_18 e :=
  refer_iff check_920313a43a78_18 e
example : tests check_920313a43a78_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第二条（节选）　法律、行政法规、省的地方性法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_12d462e179fe_2 : Rule := ⟨"", "法律、行政法规、省的地方性法规和国家", "另有规定", .alternative⟩
theorem rule_12d462e179fe_2 (e : Evidence) :
    review check_12d462e179fe_2 e = .refer ↔ directs check_12d462e179fe_2 e :=
  refer_iff check_12d462e179fe_2 e
example : tests check_12d462e179fe_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fd259e612740_30 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_fd259e612740_30 (e : Evidence) :
    review check_fd259e612740_30 e = .refer ↔ directs check_fd259e612740_30 e :=
  refer_iff check_fd259e612740_30 e
example : tests check_fd259e612740_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国节约能源法》、国务院《民用建筑节能条例》、《公共机构节能条例》等法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_847d4b1e5572_38 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国节约能源法》、国务院《民用建筑节能条例》、《公共机构节能条例》等法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_847d4b1e5572_38 (e : Evidence) :
    review check_847d4b1e5572_38 e = .refer ↔ directs check_847d4b1e5572_38 e :=
  refer_iff check_847d4b1e5572_38 e
example : tests check_847d4b1e5572_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c5fc6d525c75_38 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c5fc6d525c75_38 (e : Evidence) :
    review check_c5fc6d525c75_38 e = .refer ↔ directs check_c5fc6d525c75_38 e :=
  refer_iff check_c5fc6d525c75_38 e
example : tests check_c5fc6d525c75_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二条（节选）　钱塘江、大运河、西湖、西溪湿地、湘湖、千岛湖的保护治理，法规已有规定的，从其规定。
已有规定转致核对
-/
def check_71edcb100373_2 : Rule := ⟨"钱塘江、大运河、西湖、西溪湿地、湘湖、千岛湖的保护治理，", "法规", "已有规定", .existing⟩
theorem rule_71edcb100373_2 (e : Evidence) :
    review check_71edcb100373_2 e = .refer ↔ directs check_71edcb100373_2 e :=
  refer_iff check_71edcb100373_2 e
example : tests check_71edcb100373_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_71edcb100373_37 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_71edcb100373_37 (e : Evidence) :
    review check_71edcb100373_37 e = .refer ↔ directs check_71edcb100373_37 e :=
  refer_iff check_71edcb100373_37 e
example : tests check_71edcb100373_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第四十条（节选）　法律服务机构及法律援助人员违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d8f27f9cc890_40 : Rule := ⟨"法律服务机构及法律援助人员违反本条例规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_d8f27f9cc890_40 (e : Evidence) :
    review check_d8f27f9cc890_40 e = .refer ↔ directs check_d8f27f9cc890_40 e :=
  refer_iff check_d8f27f9cc890_40 e
example : tests check_d8f27f9cc890_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c2bb5514f5c1_29 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c2bb5514f5c1_29 (e : Evidence) :
    review check_c2bb5514f5c1_29 e = .refer ↔ directs check_c2bb5514f5c1_29 e :=
  refer_iff check_c2bb5514f5c1_29 e
example : tests check_c2bb5514f5c1_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3538b5e4481e_39 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3538b5e4481e_39 (e : Evidence) :
    review check_3538b5e4481e_39 e = .refer ↔ directs check_3538b5e4481e_39 e :=
  refer_iff check_3538b5e4481e_39 e
example : tests check_3538b5e4481e_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第八十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2b7f3803d975_82 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2b7f3803d975_82 (e : Evidence) :
    review check_2b7f3803d975_82 e = .refer ↔ directs check_2b7f3803d975_82 e :=
  refer_iff check_2b7f3803d975_82 e
example : tests check_2b7f3803d975_82 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3c3f403e91cb_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3c3f403e91cb_31 (e : Evidence) :
    review check_3c3f403e91cb_31 e = .refer ↔ directs check_3c3f403e91cb_31 e :=
  refer_iff check_3c3f403e91cb_31 e
example : tests check_3c3f403e91cb_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f0b4232fc984_89 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f0b4232fc984_89 (e : Evidence) :
    review check_f0b4232fc984_89 e = .refer ↔ directs check_f0b4232fc984_89 e :=
  refer_iff check_f0b4232fc984_89 e
example : tests check_f0b4232fc984_89 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_29d522835563_62 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_29d522835563_62 (e : Evidence) :
    review check_29d522835563_62 e = .refer ↔ directs check_29d522835563_62 e :=
  refer_iff check_29d522835563_62 e
example : tests check_29d522835563_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_12a0eb08ee46_19 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_12a0eb08ee46_19 (e : Evidence) :
    review check_12a0eb08ee46_19 e = .refer ↔ directs check_12a0eb08ee46_19 e :=
  refer_iff check_12a0eb08ee46_19 e
example : tests check_12a0eb08ee46_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_903ecd00d8eb_50 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_903ecd00d8eb_50 (e : Evidence) :
    review check_903ecd00d8eb_50 e = .refer ↔ directs check_903ecd00d8eb_50 e :=
  refer_iff check_903ecd00d8eb_50 e
example : tests check_903ecd00d8eb_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第二十条（节选）　国家和省对知识产权行政裁决另有规定的，从其规定。
另有规定转致核对
-/
def check_4b9eec68d12d_20 : Rule := ⟨"", "国家和省对知识产权行政裁决", "另有规定", .alternative⟩
theorem rule_4b9eec68d12d_20 (e : Evidence) :
    review check_4b9eec68d12d_20 e = .refer ↔ directs check_4b9eec68d12d_20 e :=
  refer_iff check_4b9eec68d12d_20 e
example : tests check_4b9eec68d12d_20 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二条（节选）　法律、行政法规和省的地方性法规另有规定的，从其规定。
另有规定转致核对
-/
def check_0c87d3256e78_2 : Rule := ⟨"", "法律、行政法规和省的地方性法规", "另有规定", .alternative⟩
theorem rule_0c87d3256e78_2 (e : Evidence) :
    review check_0c87d3256e78_2 e = .refer ↔ directs check_0c87d3256e78_2 e :=
  refer_iff check_0c87d3256e78_2 e
example : tests check_0c87d3256e78_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0c87d3256e78_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0c87d3256e78_35 (e : Evidence) :
    review check_0c87d3256e78_35 e = .refer ↔ directs check_0c87d3256e78_35 e :=
  refer_iff check_0c87d3256e78_35 e
example : tests check_0c87d3256e78_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国科学技术进步法》、《浙江省科学技术进步条例》和其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_36a13ff6c870_37 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国科学技术进步法》、《浙江省科学技术进步条例》和其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_36a13ff6c870_37 (e : Evidence) :
    review check_36a13ff6c870_37 e = .refer ↔ directs check_36a13ff6c870_37 e :=
  refer_iff check_36a13ff6c870_37 e
example : tests check_36a13ff6c870_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》和《浙江省水利工程安全管理条例》等法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_85b8c9d86de7_37 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》和《浙江省水利工程安全管理条例》等法律、法规", "已有法律责任规定", .liability⟩
theorem rule_85b8c9d86de7_37 (e : Evidence) :
    review check_85b8c9d86de7_37 e = .refer ↔ directs check_85b8c9d86de7_37 e :=
  refer_iff check_85b8c9d86de7_37 e
example : tests check_85b8c9d86de7_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第三十八条（节选）　本章规定的情形，法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_1fa10459c64f_38 : Rule := ⟨"本章规定的情形，", "法律、行政法规", "另有规定", .alternative⟩
theorem rule_1fa10459c64f_38 (e : Evidence) :
    review check_1fa10459c64f_38 e = .refer ↔ directs check_1fa10459c64f_38 e :=
  refer_iff check_1fa10459c64f_38 e
example : tests check_1fa10459c64f_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_89cebb83f849_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_89cebb83f849_33 (e : Evidence) :
    review check_89cebb83f849_33 e = .refer ↔ directs check_89cebb83f849_33 e :=
  refer_iff check_89cebb83f849_33 e
example : tests check_89cebb83f849_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_102a912afffd_36 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_102a912afffd_36 (e : Evidence) :
    review check_102a912afffd_36 e = .refer ↔ directs check_102a912afffd_36 e :=
  refer_iff check_102a912afffd_36 e
example : tests check_102a912afffd_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_77762c64847f_54 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_77762c64847f_54 (e : Evidence) :
    review check_77762c64847f_54 e = .refer ↔ directs check_77762c64847f_54 e :=
  refer_iff check_77762c64847f_54 e
example : tests check_77762c64847f_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_599f0ad5879f_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_599f0ad5879f_33 (e : Evidence) :
    review check_599f0ad5879f_33 e = .refer ↔ directs check_599f0ad5879f_33 e :=
  refer_iff check_599f0ad5879f_33 e
example : tests check_599f0ad5879f_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十九条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3e7d1a287ad5_19 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3e7d1a287ad5_19 (e : Evidence) :
    review check_3e7d1a287ad5_19 e = .refer ↔ directs check_3e7d1a287ad5_19 e :=
  refer_iff check_3e7d1a287ad5_19 e
example : tests check_3e7d1a287ad5_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第二十二条（节选）　违反本条例规定的行为，其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e0a9b96423fb_22 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_e0a9b96423fb_22 (e : Evidence) :
    review check_e0a9b96423fb_22 e = .refer ↔ directs check_e0a9b96423fb_22 e :=
  refer_iff check_e0a9b96423fb_22 e
example : tests check_e0a9b96423fb_22 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4a4ad3f009f2_48 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4a4ad3f009f2_48 (e : Evidence) :
    review check_4a4ad3f009f2_48 e = .refer ↔ directs check_4a4ad3f009f2_48 e :=
  refer_iff check_4a4ad3f009f2_48 e
example : tests check_4a4ad3f009f2_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_8ae7a8bb0dd5_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有规定", .existing⟩
theorem rule_8ae7a8bb0dd5_33 (e : Evidence) :
    review check_8ae7a8bb0dd5_33 e = .refer ↔ directs check_8ae7a8bb0dd5_33 e :=
  refer_iff check_8ae7a8bb0dd5_33 e
example : tests check_8ae7a8bb0dd5_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
