import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e48627bf47d_47 : Rule := ⟨"4e48627bf47d_47", .criminal, "构成犯罪的"⟩
theorem rule_4e48627bf47d_47 (x : Evidence) :
    review check_4e48627bf47d_47 x = .criminal ↔ supported check_4e48627bf47d_47 x :=
  supported_iff check_4e48627bf47d_47 x
example : tests check_4e48627bf47d_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ff6b7dfdd39_43 : Rule := ⟨"9ff6b7dfdd39_43", .criminal, "构成犯罪的"⟩
theorem rule_9ff6b7dfdd39_43 (x : Evidence) :
    review check_9ff6b7dfdd39_43 x = .criminal ↔ supported check_9ff6b7dfdd39_43 x :=
  supported_iff check_9ff6b7dfdd39_43 x
example : tests check_9ff6b7dfdd39_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9ff6b7dfdd39_44 : Rule := ⟨"9ff6b7dfdd39_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9ff6b7dfdd39_44 (x : Evidence) :
    review check_9ff6b7dfdd39_44 x = .follow ↔ supported check_9ff6b7dfdd39_44 x :=
  supported_iff check_9ff6b7dfdd39_44 x
example : tests check_9ff6b7dfdd39_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7de2534f5a9_18 : Rule := ⟨"e7de2534f5a9_18", .criminal, "构成犯罪的"⟩
theorem rule_e7de2534f5a9_18 (x : Evidence) :
    review check_e7de2534f5a9_18 x = .criminal ↔ supported check_e7de2534f5a9_18 x :=
  supported_iff check_e7de2534f5a9_18 x
example : tests check_e7de2534f5a9_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7de2534f5a9_19 : Rule := ⟨"e7de2534f5a9_19", .criminal, "构成犯罪的"⟩
theorem rule_e7de2534f5a9_19 (x : Evidence) :
    review check_e7de2534f5a9_19 x = .criminal ↔ supported check_e7de2534f5a9_19 x :=
  supported_iff check_e7de2534f5a9_19 x
example : tests check_e7de2534f5a9_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3fcc33cad437_59 : Rule := ⟨"3fcc33cad437_59", .criminal, "构成犯罪的"⟩
theorem rule_3fcc33cad437_59 (x : Evidence) :
    review check_3fcc33cad437_59 x = .criminal ↔ supported check_3fcc33cad437_59 x :=
  supported_iff check_3fcc33cad437_59 x
example : tests check_3fcc33cad437_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f97e241c666_28 : Rule := ⟨"3f97e241c666_28", .criminal, "构成犯罪的"⟩
theorem rule_3f97e241c666_28 (x : Evidence) :
    review check_3f97e241c666_28 x = .criminal ↔ supported check_3f97e241c666_28 x :=
  supported_iff check_3f97e241c666_28 x
example : tests check_3f97e241c666_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce119d5a9910_32 : Rule := ⟨"ce119d5a9910_32", .criminal, "构成犯罪的"⟩
theorem rule_ce119d5a9910_32 (x : Evidence) :
    review check_ce119d5a9910_32 x = .criminal ↔ supported check_ce119d5a9910_32 x :=
  supported_iff check_ce119d5a9910_32 x
example : tests check_ce119d5a9910_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe26c23acc48_45 : Rule := ⟨"fe26c23acc48_45", .criminal, "构成犯罪的"⟩
theorem rule_fe26c23acc48_45 (x : Evidence) :
    review check_fe26c23acc48_45 x = .criminal ↔ supported check_fe26c23acc48_45 x :=
  supported_iff check_fe26c23acc48_45 x
example : tests check_fe26c23acc48_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d5ed61d42c6_68 : Rule := ⟨"1d5ed61d42c6_68", .criminal, "构成犯罪的"⟩
theorem rule_1d5ed61d42c6_68 (x : Evidence) :
    review check_1d5ed61d42c6_68 x = .criminal ↔ supported check_1d5ed61d42c6_68 x :=
  supported_iff check_1d5ed61d42c6_68 x
example : tests check_1d5ed61d42c6_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b47d31019182_19 : Rule := ⟨"b47d31019182_19", .criminal, "构成犯罪的"⟩
theorem rule_b47d31019182_19 (x : Evidence) :
    review check_b47d31019182_19 x = .criminal ↔ supported check_b47d31019182_19 x :=
  supported_iff check_b47d31019182_19 x
example : tests check_b47d31019182_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b47d31019182_20 : Rule := ⟨"b47d31019182_20", .criminal, "构成犯罪的"⟩
theorem rule_b47d31019182_20 (x : Evidence) :
    review check_b47d31019182_20 x = .criminal ↔ supported check_b47d31019182_20 x :=
  supported_iff check_b47d31019182_20 x
example : tests check_b47d31019182_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c558358b5288_63 : Rule := ⟨"c558358b5288_63", .regulations, "法律、法规另有规定的"⟩
theorem rule_c558358b5288_63 (x : Evidence) :
    review check_c558358b5288_63 x = .follow ↔ supported check_c558358b5288_63 x :=
  supported_iff check_c558358b5288_63 x
example : tests check_c558358b5288_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c558358b5288_82 : Rule := ⟨"c558358b5288_82", .criminal, "构成犯罪的"⟩
theorem rule_c558358b5288_82 (x : Evidence) :
    review check_c558358b5288_82 x = .criminal ↔ supported check_c558358b5288_82 x :=
  supported_iff check_c558358b5288_82 x
example : tests check_c558358b5288_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
