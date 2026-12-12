import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第四十八条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_5516b293877e_48 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_5516b293877e_48 (e : Evidence) :
    review check_5516b293877e_48 e = .refer ↔ directs check_5516b293877e_48 e :=
  refer_iff check_5516b293877e_48 e
example : tests check_5516b293877e_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第五十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_b4d0975baf0a_56 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_b4d0975baf0a_56 (e : Evidence) :
    review check_b4d0975baf0a_56 e = .refer ↔ directs check_b4d0975baf0a_56 e :=
  refer_iff check_b4d0975baf0a_56 e
example : tests check_b4d0975baf0a_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第七十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_e980e999d395_73 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_e980e999d395_73 (e : Evidence) :
    review check_e980e999d395_73 e = .refer ↔ directs check_e980e999d395_73 e :=
  refer_iff check_e980e999d395_73 e
example : tests check_e980e999d395_73 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第二十一条（节选）　交通建设中的违法行为，国家法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_23f9fa0dddb8_21 : Rule := ⟨"交通建设中的违法行为，", "国家法律法规", "已有处罚规定", .penalty⟩
theorem rule_23f9fa0dddb8_21 (e : Evidence) :
    review check_23f9fa0dddb8_21 e = .refer ↔ directs check_23f9fa0dddb8_21 e :=
  refer_iff check_23f9fa0dddb8_21 e
example : tests check_23f9fa0dddb8_21 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第三十一条（节选）　违反本条例，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_f66958f37e39_31 : Rule := ⟨"违反本条例，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_f66958f37e39_31 (e : Evidence) :
    review check_f66958f37e39_31 e = .refer ↔ directs check_f66958f37e39_31 e :=
  refer_iff check_f66958f37e39_31 e
example : tests check_f66958f37e39_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第四十二条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_e89c8cff8cf9_42 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_e89c8cff8cf9_42 (e : Evidence) :
    review check_e89c8cff8cf9_42 e = .refer ↔ directs check_e89c8cff8cf9_42 e :=
  refer_iff check_e89c8cff8cf9_42 e
example : tests check_e89c8cff8cf9_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十一条（节选）　违反本条例规定，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_a5e0560f81e7_41 : Rule := ⟨"违反本条例规定，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_a5e0560f81e7_41 (e : Evidence) :
    review check_a5e0560f81e7_41 e = .refer ↔ directs check_a5e0560f81e7_41 e :=
  refer_iff check_a5e0560f81e7_41 e
example : tests check_a5e0560f81e7_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第四十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_77bfe32ea24e_44 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_77bfe32ea24e_44 (e : Evidence) :
    review check_77bfe32ea24e_44 e = .refer ↔ directs check_77bfe32ea24e_44 e :=
  refer_iff check_77bfe32ea24e_44 e
example : tests check_77bfe32ea24e_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_50741d75a530_45 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_50741d75a530_45 (e : Evidence) :
    review check_50741d75a530_45 e = .refer ↔ directs check_50741d75a530_45 e :=
  refer_iff check_50741d75a530_45 e
example : tests check_50741d75a530_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_944564c8d6fe_44 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_944564c8d6fe_44 (e : Evidence) :
    review check_944564c8d6fe_44 e = .refer ↔ directs check_944564c8d6fe_44 e :=
  refer_iff check_944564c8d6fe_44 e
example : tests check_944564c8d6fe_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三十五条（节选）　违反本条例，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_f89ec83c9176_35 : Rule := ⟨"违反本条例，", "法律、行政法规", "有规定", .existing⟩
theorem rule_f89ec83c9176_35 (e : Evidence) :
    review check_f89ec83c9176_35 e = .refer ↔ directs check_f89ec83c9176_35 e :=
  refer_iff check_f89ec83c9176_35 e
example : tests check_f89ec83c9176_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二条（节选）　《湖北省高速公路管理条例》和《湖北省农村公路条例》对高速公路、农村公路路政管理另有规定的，从其规定。
另有规定转致核对
-/
def check_90ef4a6a5fc5_2 : Rule := ⟨"", "《湖北省高速公路管理条例》和《湖北省农村公路条例》对高速公路、农村公路路政管理", "另有规定", .alternative⟩
theorem rule_90ef4a6a5fc5_2 (e : Evidence) :
    review check_90ef4a6a5fc5_2 e = .refer ↔ directs check_90ef4a6a5fc5_2 e :=
  refer_iff check_90ef4a6a5fc5_2 e
example : tests check_90ef4a6a5fc5_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第四十四条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_90ef4a6a5fc5_44 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_90ef4a6a5fc5_44 (e : Evidence) :
    review check_90ef4a6a5fc5_44 e = .refer ↔ directs check_90ef4a6a5fc5_44 e :=
  refer_iff check_90ef4a6a5fc5_44 e
example : tests check_90ef4a6a5fc5_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第七十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_1fe3565e0c3c_77 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_1fe3565e0c3c_77 (e : Evidence) :
    review check_1fe3565e0c3c_77 e = .refer ↔ directs check_1fe3565e0c3c_77 e :=
  refer_iff check_1fe3565e0c3c_77 e
example : tests check_1fe3565e0c3c_77 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第三十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_2db6416b9e89_37 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_2db6416b9e89_37 (e : Evidence) :
    review check_2db6416b9e89_37 e = .refer ↔ directs check_2db6416b9e89_37 e :=
  refer_iff check_2db6416b9e89_37 e
example : tests check_2db6416b9e89_37 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_aefc36a52986_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_aefc36a52986_27 (e : Evidence) :
    review check_aefc36a52986_27 e = .refer ↔ directs check_aefc36a52986_27 e :=
  refer_iff check_aefc36a52986_27 e
example : tests check_aefc36a52986_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第五十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c543ab12af9d_56 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c543ab12af9d_56 (e : Evidence) :
    review check_c543ab12af9d_56 e = .refer ↔ directs check_c543ab12af9d_56 e :=
  refer_iff check_c543ab12af9d_56 e
example : tests check_c543ab12af9d_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四十四条（节选）　违反本条例，法律、行政法规已有规定的，从其规定。
已有规定转致核对
-/
def check_d1ef06c1e5ea_44 : Rule := ⟨"违反本条例，", "法律、行政法规", "已有规定", .existing⟩
theorem rule_d1ef06c1e5ea_44 (e : Evidence) :
    review check_d1ef06c1e5ea_44 e = .refer ↔ directs check_d1ef06c1e5ea_44 e :=
  refer_iff check_d1ef06c1e5ea_44 e
example : tests check_d1ef06c1e5ea_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第六十条（节选）　林地的承包经营管理，国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_5f82e110aae9_60 : Rule := ⟨"林地的承包经营管理，", "国家和省", "另有规定", .alternative⟩
theorem rule_5f82e110aae9_60 (e : Evidence) :
    review check_5f82e110aae9_60 e = .refer ↔ directs check_5f82e110aae9_60 e :=
  refer_iff check_5f82e110aae9_60 e
example : tests check_5f82e110aae9_60 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第三十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_e4b29cf23f13_37 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_e4b29cf23f13_37 (e : Evidence) :
    review check_e4b29cf23f13_37 e = .refer ↔ directs check_e4b29cf23f13_37 e :=
  refer_iff check_e4b29cf23f13_37 e
example : tests check_e4b29cf23f13_37 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_6a402c77fa88_38 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_6a402c77fa88_38 (e : Evidence) :
    review check_6a402c77fa88_38 e = .refer ↔ directs check_6a402c77fa88_38 e :=
  refer_iff check_6a402c77fa88_38 e
example : tests check_6a402c77fa88_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_8d9affa2c75a_53 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_8d9affa2c75a_53 (e : Evidence) :
    review check_8d9affa2c75a_53 e = .refer ↔ directs check_8d9affa2c75a_53 e :=
  refer_iff check_8d9affa2c75a_53 e
example : tests check_8d9affa2c75a_53 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第五十六条（节选）　违反本条例，法律、法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_b306c911ce54_56 : Rule := ⟨"违反本条例，", "法律、法规", "已有行政处罚规定", .penalty⟩
theorem rule_b306c911ce54_56 (e : Evidence) :
    review check_b306c911ce54_56 e = .refer ↔ directs check_b306c911ce54_56 e :=
  refer_iff check_b306c911ce54_56 e
example : tests check_b306c911ce54_56 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十七条（节选）　国家对金融风险防范与处置职责另有规定的，从其规定。
另有规定转致核对
-/
def check_4f44de9d7fdf_37 : Rule := ⟨"", "国家对金融风险防范与处置职责", "另有规定", .alternative⟩
theorem rule_4f44de9d7fdf_37 (e : Evidence) :
    review check_4f44de9d7fdf_37 e = .refer ↔ directs check_4f44de9d7fdf_37 e :=
  refer_iff check_4f44de9d7fdf_37 e
example : tests check_4f44de9d7fdf_37 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十五条（节选）　违反本条例，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_0c3a3bae48f9_25 : Rule := ⟨"违反本条例，", "法律、行政法规", "有规定", .existing⟩
theorem rule_0c3a3bae48f9_25 (e : Evidence) :
    review check_0c3a3bae48f9_25 e = .refer ↔ directs check_0c3a3bae48f9_25 e :=
  refer_iff check_0c3a3bae48f9_25 e
example : tests check_0c3a3bae48f9_25 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第四十一条（节选）　违反本条例，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_9cd7a1ce2d4c_41 : Rule := ⟨"违反本条例，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_9cd7a1ce2d4c_41 (e : Evidence) :
    review check_9cd7a1ce2d4c_41 e = .refer ↔ directs check_9cd7a1ce2d4c_41 e :=
  refer_iff check_9cd7a1ce2d4c_41 e
example : tests check_9cd7a1ce2d4c_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四十六条（节选）　违反本条例，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_8d89cff50cae_46 : Rule := ⟨"违反本条例，", "法律、行政法规", "有规定", .existing⟩
theorem rule_8d89cff50cae_46 (e : Evidence) :
    review check_8d89cff50cae_46 e = .refer ↔ directs check_8d89cff50cae_46 e :=
  refer_iff check_8d89cff50cae_46 e
example : tests check_8d89cff50cae_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第八十二条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_5be3f7717b57_82 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_5be3f7717b57_82 (e : Evidence) :
    review check_5be3f7717b57_82 e = .refer ↔ directs check_5be3f7717b57_82 e :=
  refer_iff check_5be3f7717b57_82 e
example : tests check_5be3f7717b57_82 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第四十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_a4ed74d30762_40 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_a4ed74d30762_40 (e : Evidence) :
    review check_a4ed74d30762_40 e = .refer ↔ directs check_a4ed74d30762_40 e :=
  refer_iff check_a4ed74d30762_40 e
example : tests check_a4ed74d30762_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_aada10e7d458_64 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_aada10e7d458_64 (e : Evidence) :
    review check_aada10e7d458_64 e = .refer ↔ directs check_aada10e7d458_64 e :=
  refer_iff check_aada10e7d458_64 e
example : tests check_aada10e7d458_64 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_eb60720ae008_55 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_eb60720ae008_55 (e : Evidence) :
    review check_eb60720ae008_55 e = .refer ↔ directs check_eb60720ae008_55 e :=
  refer_iff check_eb60720ae008_55 e
example : tests check_eb60720ae008_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第二十一条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_b2205d435db5_21 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_b2205d435db5_21 (e : Evidence) :
    review check_b2205d435db5_21 e = .refer ↔ directs check_b2205d435db5_21 e :=
  refer_iff check_b2205d435db5_21 e
example : tests check_b2205d435db5_21 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第六十条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_404c86af48be_60 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_404c86af48be_60 (e : Evidence) :
    review check_404c86af48be_60 e = .refer ↔ directs check_404c86af48be_60 e :=
  refer_iff check_404c86af48be_60 e
example : tests check_404c86af48be_60 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十九条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_6d2ca807370c_39 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_6d2ca807370c_39 (e : Evidence) :
    review check_6d2ca807370c_39 e = .refer ↔ directs check_6d2ca807370c_39 e :=
  refer_iff check_6d2ca807370c_39 e
example : tests check_6d2ca807370c_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四十三条（节选）　违反本办法，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_d83a689ed2cf_43 : Rule := ⟨"违反本办法，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_d83a689ed2cf_43 (e : Evidence) :
    review check_d83a689ed2cf_43 e = .refer ↔ directs check_d83a689ed2cf_43 e :=
  refer_iff check_d83a689ed2cf_43 e
example : tests check_d83a689ed2cf_43 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十八条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_b335d74bc9ca_48 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_b335d74bc9ca_48 (e : Evidence) :
    review check_b335d74bc9ca_48 e = .refer ↔ directs check_b335d74bc9ca_48 e :=
  refer_iff check_b335d74bc9ca_48 e
example : tests check_b335d74bc9ca_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十七条（节选）　违反本办法规定，《渔业法》和其他法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0cb718d21210_27 : Rule := ⟨"违反本办法规定，", "《渔业法》和其他法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_0cb718d21210_27 (e : Evidence) :
    review check_0cb718d21210_27 e = .refer ↔ directs check_0cb718d21210_27 e :=
  refer_iff check_0cb718d21210_27 e
example : tests check_0cb718d21210_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十一条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_2ebef7767791_31 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_2ebef7767791_31 (e : Evidence) :
    review check_2ebef7767791_31 e = .refer ↔ directs check_2ebef7767791_31 e :=
  refer_iff check_2ebef7767791_31 e
example : tests check_2ebef7767791_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十四条（节选）　违反本办法，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_ae7d3f2562ee_44 : Rule := ⟨"违反本办法，", "法律法规", "有规定", .existing⟩
theorem rule_ae7d3f2562ee_44 (e : Evidence) :
    review check_ae7d3f2562ee_44 e = .refer ↔ directs check_ae7d3f2562ee_44 e :=
  refer_iff check_ae7d3f2562ee_44 e
example : tests check_ae7d3f2562ee_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第三十二条（节选）　违反本办法，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_b04108c9d107_32 : Rule := ⟨"违反本办法，", "法律、法规", "已有规定", .existing⟩
theorem rule_b04108c9d107_32 (e : Evidence) :
    review check_b04108c9d107_32 e = .refer ↔ directs check_b04108c9d107_32 e :=
  refer_iff check_b04108c9d107_32 e
example : tests check_b04108c9d107_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四十五条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_a588f2b4c5d3_45 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_a588f2b4c5d3_45 (e : Evidence) :
    review check_a588f2b4c5d3_45 e = .refer ↔ directs check_a588f2b4c5d3_45 e :=
  refer_iff check_a588f2b4c5d3_45 e
example : tests check_a588f2b4c5d3_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_72726385ed4a_33 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_72726385ed4a_33 (e : Evidence) :
    review check_72726385ed4a_33 e = .refer ↔ directs check_72726385ed4a_33 e :=
  refer_iff check_72726385ed4a_33 e
example : tests check_72726385ed4a_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第四十五条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_361ff688f952_45 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_361ff688f952_45 (e : Evidence) :
    review check_361ff688f952_45 e = .refer ↔ directs check_361ff688f952_45 e :=
  refer_iff check_361ff688f952_45 e
example : tests check_361ff688f952_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_968c326561c4_46 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_968c326561c4_46 (e : Evidence) :
    review check_968c326561c4_46 e = .refer ↔ directs check_968c326561c4_46 e :=
  refer_iff check_968c326561c4_46 e
example : tests check_968c326561c4_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_2ea001829bc1_39 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_2ea001829bc1_39 (e : Evidence) :
    review check_2ea001829bc1_39 e = .refer ↔ directs check_2ea001829bc1_39 e :=
  refer_iff check_2ea001829bc1_39 e
example : tests check_2ea001829bc1_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_43035e93b678_48 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_43035e93b678_48 (e : Evidence) :
    review check_43035e93b678_48 e = .refer ↔ directs check_43035e93b678_48 e :=
  refer_iff check_43035e93b678_48 e
example : tests check_43035e93b678_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第十四条（节选）　法律、法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_20f8718c0a5b_14 : Rule := ⟨"", "法律、法规和国家", "另有规定", .alternative⟩
theorem rule_20f8718c0a5b_14 (e : Evidence) :
    review check_20f8718c0a5b_14 e = .refer ↔ directs check_20f8718c0a5b_14 e :=
  refer_iff check_20f8718c0a5b_14 e
example : tests check_20f8718c0a5b_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第六十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_20f8718c0a5b_64 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_20f8718c0a5b_64 (e : Evidence) :
    review check_20f8718c0a5b_64 e = .refer ↔ directs check_20f8718c0a5b_64 e :=
  refer_iff check_20f8718c0a5b_64 e
example : tests check_20f8718c0a5b_64 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第五十三条（节选）　违反本条例，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_f1ee77ccddae_53 : Rule := ⟨"违反本条例，", "法律、行政法规", "有规定", .existing⟩
theorem rule_f1ee77ccddae_53 (e : Evidence) :
    review check_f1ee77ccddae_53 e = .refer ↔ directs check_f1ee77ccddae_53 e :=
  refer_iff check_f1ee77ccddae_53 e
example : tests check_f1ee77ccddae_53 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第四十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f4f7a9a06d81_40 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_f4f7a9a06d81_40 (e : Evidence) :
    review check_f4f7a9a06d81_40 e = .refer ↔ directs check_f4f7a9a06d81_40 e :=
  refer_iff check_f4f7a9a06d81_40 e
example : tests check_f4f7a9a06d81_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第四十一条（节选）　违反本办法，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_1fce0984abe0_41 : Rule := ⟨"违反本办法，", "法律、法规", "有规定", .existing⟩
theorem rule_1fce0984abe0_41 (e : Evidence) :
    review check_1fce0984abe0_41 e = .refer ↔ directs check_1fce0984abe0_41 e :=
  refer_iff check_1fce0984abe0_41 e
example : tests check_1fce0984abe0_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_068a878dedaa_49 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_068a878dedaa_49 (e : Evidence) :
    review check_068a878dedaa_49 e = .refer ↔ directs check_068a878dedaa_49 e :=
  refer_iff check_068a878dedaa_49 e
example : tests check_068a878dedaa_49 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十六条（节选）　违反本条例，法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e2a8a2e390c8_26 : Rule := ⟨"违反本条例，", "法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_e2a8a2e390c8_26 (e : Evidence) :
    review check_e2a8a2e390c8_26 e = .refer ↔ directs check_e2a8a2e390c8_26 e :=
  refer_iff check_e2a8a2e390c8_26 e
example : tests check_e2a8a2e390c8_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第十八条（节选）　对森林防火中的违法行为，国家法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_92b41408f060_18 : Rule := ⟨"对森林防火中的违法行为，", "国家法律、法规", "已有处罚规定", .penalty⟩
theorem rule_92b41408f060_18 (e : Evidence) :
    review check_92b41408f060_18 e = .refer ↔ directs check_92b41408f060_18 e :=
  refer_iff check_92b41408f060_18 e
example : tests check_92b41408f060_18 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第二十五条（节选）　违反本条例的规定，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_d4fdb04e05a8_25 : Rule := ⟨"违反本条例的规定，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_d4fdb04e05a8_25 (e : Evidence) :
    review check_d4fdb04e05a8_25 e = .refer ↔ directs check_d4fdb04e05a8_25 e :=
  refer_iff check_d4fdb04e05a8_25 e
example : tests check_d4fdb04e05a8_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第三十四条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_abc73e5515db_34 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_abc73e5515db_34 (e : Evidence) :
    review check_abc73e5515db_34 e = .refer ↔ directs check_abc73e5515db_34 e :=
  refer_iff check_abc73e5515db_34 e
example : tests check_abc73e5515db_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_8fea2cc63fca_34 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_8fea2cc63fca_34 (e : Evidence) :
    review check_8fea2cc63fca_34 e = .refer ↔ directs check_8fea2cc63fca_34 e :=
  refer_iff check_8fea2cc63fca_34 e
example : tests check_8fea2cc63fca_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第六十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_9e49b8e8a7f1_67 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_9e49b8e8a7f1_67 (e : Evidence) :
    review check_9e49b8e8a7f1_67 e = .refer ↔ directs check_9e49b8e8a7f1_67 e :=
  refer_iff check_9e49b8e8a7f1_67 e
example : tests check_9e49b8e8a7f1_67 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c678db679fa1_67 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c678db679fa1_67 (e : Evidence) :
    review check_c678db679fa1_67 e = .refer ↔ directs check_c678db679fa1_67 e :=
  refer_iff check_c678db679fa1_67 e
example : tests check_c678db679fa1_67 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二条（节选）　《长江河道采砂管理条例》有规定的，从其规定。
已有规定转致核对
-/
def check_4eae8bf072a2_2 : Rule := ⟨"", "《长江河道采砂管理条例》", "有规定", .existing⟩
theorem rule_4eae8bf072a2_2 (e : Evidence) :
    review check_4eae8bf072a2_2 e = .refer ↔ directs check_4eae8bf072a2_2 e :=
  refer_iff check_4eae8bf072a2_2 e
example : tests check_4eae8bf072a2_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第三十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_4eae8bf072a2_36 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_4eae8bf072a2_36 (e : Evidence) :
    review check_4eae8bf072a2_36 e = .refer ↔ directs check_4eae8bf072a2_36 e :=
  refer_iff check_4eae8bf072a2_36 e
example : tests check_4eae8bf072a2_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第三十六条（节选）　违反本条例，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_09bf010a5a0e_36 : Rule := ⟨"违反本条例，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_09bf010a5a0e_36 (e : Evidence) :
    review check_09bf010a5a0e_36 e = .refer ↔ directs check_09bf010a5a0e_36 e :=
  refer_iff check_09bf010a5a0e_36 e
example : tests check_09bf010a5a0e_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第四十九条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_95bd2cc527c3_49 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_95bd2cc527c3_49 (e : Evidence) :
    review check_95bd2cc527c3_49 e = .refer ↔ directs check_95bd2cc527c3_49 e :=
  refer_iff check_95bd2cc527c3_49 e
example : tests check_95bd2cc527c3_49 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第五十四条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c29499afb362_54 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c29499afb362_54 (e : Evidence) :
    review check_c29499afb362_54 e = .refer ↔ directs check_c29499afb362_54 e :=
  refer_iff check_c29499afb362_54 e
example : tests check_c29499afb362_54 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二条（节选）　法律、法规对湿地和风景名胜区、自然保护区内湖泊的保护另有规定的，从其规定。
另有规定转致核对
-/
def check_a6386d3bf255_2 : Rule := ⟨"", "法律、法规对湿地和风景名胜区、自然保护区内湖泊的保护", "另有规定", .alternative⟩
theorem rule_a6386d3bf255_2 (e : Evidence) :
    review check_a6386d3bf255_2 e = .refer ↔ directs check_a6386d3bf255_2 e :=
  refer_iff check_a6386d3bf255_2 e
example : tests check_a6386d3bf255_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第五十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_1b1bd60fbc4c_51 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_1b1bd60fbc4c_51 (e : Evidence) :
    review check_1b1bd60fbc4c_51 e = .refer ↔ directs check_1b1bd60fbc4c_51 e :=
  refer_iff check_1b1bd60fbc4c_51 e
example : tests check_1b1bd60fbc4c_51 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_9b9720f8ac2b_25 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_9b9720f8ac2b_25 (e : Evidence) :
    review check_9b9720f8ac2b_25 e = .refer ↔ directs check_9b9720f8ac2b_25 e :=
  refer_iff check_9b9720f8ac2b_25 e
example : tests check_9b9720f8ac2b_25 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第四十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_12ea15f0c5c4_47 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_12ea15f0c5c4_47 (e : Evidence) :
    review check_12ea15f0c5c4_47 e = .refer ↔ directs check_12ea15f0c5c4_47 e :=
  refer_iff check_12ea15f0c5c4_47 e
example : tests check_12ea15f0c5c4_47 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第四十六条（节选）　违反本条例，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_84aaa05e14de_46 : Rule := ⟨"违反本条例，", "法律、行政法规", "有规定", .existing⟩
theorem rule_84aaa05e14de_46 (e : Evidence) :
    review check_84aaa05e14de_46 e = .refer ↔ directs check_84aaa05e14de_46 e :=
  refer_iff check_84aaa05e14de_46 e
example : tests check_84aaa05e14de_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_770b46c47394_56 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_770b46c47394_56 (e : Evidence) :
    review check_770b46c47394_56 e = .refer ↔ directs check_770b46c47394_56 e :=
  refer_iff check_770b46c47394_56 e
example : tests check_770b46c47394_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_a11a0060db5d_35 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_a11a0060db5d_35 (e : Evidence) :
    review check_a11a0060db5d_35 e = .refer ↔ directs check_a11a0060db5d_35 e :=
  refer_iff check_a11a0060db5d_35 e
example : tests check_a11a0060db5d_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_6b9207781be9_39 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_6b9207781be9_39 (e : Evidence) :
    review check_6b9207781be9_39 e = .refer ↔ directs check_6b9207781be9_39 e :=
  refer_iff check_6b9207781be9_39 e
example : tests check_6b9207781be9_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第五十二条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_359a14a5b043_52 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_359a14a5b043_52 (e : Evidence) :
    review check_359a14a5b043_52 e = .refer ↔ directs check_359a14a5b043_52 e :=
  refer_iff check_359a14a5b043_52 e
example : tests check_359a14a5b043_52 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第三十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_0bf31ff8f023_38 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_0bf31ff8f023_38 (e : Evidence) :
    review check_0bf31ff8f023_38 e = .refer ↔ directs check_0bf31ff8f023_38 e :=
  refer_iff check_0bf31ff8f023_38 e
example : tests check_0bf31ff8f023_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_eae75f59858a_35 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_eae75f59858a_35 (e : Evidence) :
    review check_eae75f59858a_35 e = .refer ↔ directs check_eae75f59858a_35 e :=
  refer_iff check_eae75f59858a_35 e
example : tests check_eae75f59858a_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_f8543bf344ec_36 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_f8543bf344ec_36 (e : Evidence) :
    review check_f8543bf344ec_36 e = .refer ↔ directs check_f8543bf344ec_36 e :=
  refer_iff check_f8543bf344ec_36 e
example : tests check_f8543bf344ec_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_bc94d2a8ca32_35 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_bc94d2a8ca32_35 (e : Evidence) :
    review check_bc94d2a8ca32_35 e = .refer ↔ directs check_bc94d2a8ca32_35 e :=
  refer_iff check_bc94d2a8ca32_35 e
example : tests check_bc94d2a8ca32_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_ebb28f10c8a3_39 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_ebb28f10c8a3_39 (e : Evidence) :
    review check_ebb28f10c8a3_39 e = .refer ↔ directs check_ebb28f10c8a3_39 e :=
  refer_iff check_ebb28f10c8a3_39 e
example : tests check_ebb28f10c8a3_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第三十三条（节选）　违反本条例规定的其他违法行为，有关法律和国务院《血吸虫病防治条例》等行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_3a961b5359b9_33 : Rule := ⟨"违反本条例规定的其他违法行为，", "有关法律和国务院《血吸虫病防治条例》等行政法规", "已有处罚规定", .penalty⟩
theorem rule_3a961b5359b9_33 (e : Evidence) :
    review check_3a961b5359b9_33 e = .refer ↔ directs check_3a961b5359b9_33 e :=
  refer_iff check_3a961b5359b9_33 e
example : tests check_3a961b5359b9_33 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_c95021a4b8fc_41 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_c95021a4b8fc_41 (e : Evidence) :
    review check_c95021a4b8fc_41 e = .refer ↔ directs check_c95021a4b8fc_41 e :=
  refer_iff check_c95021a4b8fc_41 e
example : tests check_c95021a4b8fc_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_419863ec2cee_26 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_419863ec2cee_26 (e : Evidence) :
    review check_419863ec2cee_26 e = .refer ↔ directs check_419863ec2cee_26 e :=
  refer_iff check_419863ec2cee_26 e
example : tests check_419863ec2cee_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十二条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_de1fa597a792_52 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_de1fa597a792_52 (e : Evidence) :
    review check_de1fa597a792_52 e = .refer ↔ directs check_de1fa597a792_52 e :=
  refer_iff check_de1fa597a792_52 e
example : tests check_de1fa597a792_52 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第五十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_5dcb054b2bcb_53 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_5dcb054b2bcb_53 (e : Evidence) :
    review check_5dcb054b2bcb_53 e = .refer ↔ directs check_5dcb054b2bcb_53 e :=
  refer_iff check_5dcb054b2bcb_53 e
example : tests check_5dcb054b2bcb_53 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十五条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_cfc90dae5a2f_55 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_cfc90dae5a2f_55 (e : Evidence) :
    review check_cfc90dae5a2f_55 e = .refer ↔ directs check_cfc90dae5a2f_55 e :=
  refer_iff check_cfc90dae5a2f_55 e
example : tests check_cfc90dae5a2f_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三十四条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_bb41621a16cb_34 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_bb41621a16cb_34 (e : Evidence) :
    review check_bb41621a16cb_34 e = .refer ↔ directs check_bb41621a16cb_34 e :=
  refer_iff check_bb41621a16cb_34 e
example : tests check_bb41621a16cb_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第五十六条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_c51764d30e3d_56 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_c51764d30e3d_56 (e : Evidence) :
    review check_c51764d30e3d_56 e = .refer ↔ directs check_c51764d30e3d_56 e :=
  refer_iff check_c51764d30e3d_56 e
example : tests check_c51764d30e3d_56 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
