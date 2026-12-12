import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55469f52a95f_47 : Rule := ⟨"55469f52a95f_47", .criminal, "构成犯罪的"⟩
theorem rule_55469f52a95f_47 (x : Evidence) :
    review check_55469f52a95f_47 x = .criminal ↔ supported check_55469f52a95f_47 x :=
  supported_iff check_55469f52a95f_47 x
example : tests check_55469f52a95f_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55469f52a95f_48 : Rule := ⟨"55469f52a95f_48", .criminal, "构成犯罪的"⟩
theorem rule_55469f52a95f_48 (x : Evidence) :
    review check_55469f52a95f_48 x = .criminal ↔ supported check_55469f52a95f_48 x :=
  supported_iff check_55469f52a95f_48 x
example : tests check_55469f52a95f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55469f52a95f_49 : Rule := ⟨"55469f52a95f_49", .criminal, "构成犯罪的"⟩
theorem rule_55469f52a95f_49 (x : Evidence) :
    review check_55469f52a95f_49 x = .criminal ↔ supported check_55469f52a95f_49 x :=
  supported_iff check_55469f52a95f_49 x
example : tests check_55469f52a95f_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b7ce37ec522_38 : Rule := ⟨"2b7ce37ec522_38", .criminal, "构成犯罪的"⟩
theorem rule_2b7ce37ec522_38 (x : Evidence) :
    review check_2b7ce37ec522_38 x = .criminal ↔ supported check_2b7ce37ec522_38 x :=
  supported_iff check_2b7ce37ec522_38 x
example : tests check_2b7ce37ec522_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2b7ce37ec522_39 : Rule := ⟨"2b7ce37ec522_39", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2b7ce37ec522_39 (x : Evidence) :
    review check_2b7ce37ec522_39 x = .follow ↔ supported check_2b7ce37ec522_39 x :=
  supported_iff check_2b7ce37ec522_39 x
example : tests check_2b7ce37ec522_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb9e1d1b3a21_53 : Rule := ⟨"cb9e1d1b3a21_53", .criminal, "构成犯罪的"⟩
theorem rule_cb9e1d1b3a21_53 (x : Evidence) :
    review check_cb9e1d1b3a21_53 x = .criminal ↔ supported check_cb9e1d1b3a21_53 x :=
  supported_iff check_cb9e1d1b3a21_53 x
example : tests check_cb9e1d1b3a21_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f497d4000a5c_39 : Rule := ⟨"f497d4000a5c_39", .criminal, "构成犯罪的"⟩
theorem rule_f497d4000a5c_39 (x : Evidence) :
    review check_f497d4000a5c_39 x = .criminal ↔ supported check_f497d4000a5c_39 x :=
  supported_iff check_f497d4000a5c_39 x
example : tests check_f497d4000a5c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第二十一条（节选）　对违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_422cbb0e73f5_21 : Rule := ⟨"422cbb0e73f5_21", .regulations, "对违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_422cbb0e73f5_21 (x : Evidence) :
    review check_422cbb0e73f5_21 x = .follow ↔ supported check_422cbb0e73f5_21 x :=
  supported_iff check_422cbb0e73f5_21 x
example : tests check_422cbb0e73f5_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5fafa6f8ab2_50 : Rule := ⟨"c5fafa6f8ab2_50", .criminal, "构成犯罪的"⟩
theorem rule_c5fafa6f8ab2_50 (x : Evidence) :
    review check_c5fafa6f8ab2_50 x = .criminal ↔ supported check_c5fafa6f8ab2_50 x :=
  supported_iff check_c5fafa6f8ab2_50 x
example : tests check_c5fafa6f8ab2_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a13ccf2e9f5c_36 : Rule := ⟨"a13ccf2e9f5c_36", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a13ccf2e9f5c_36 (x : Evidence) :
    review check_a13ccf2e9f5c_36 x = .follow ↔ supported check_a13ccf2e9f5c_36 x :=
  supported_iff check_a13ccf2e9f5c_36 x
example : tests check_a13ccf2e9f5c_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a13ccf2e9f5c_40 : Rule := ⟨"a13ccf2e9f5c_40", .criminal, "构成犯罪的"⟩
theorem rule_a13ccf2e9f5c_40 (x : Evidence) :
    review check_a13ccf2e9f5c_40 x = .criminal ↔ supported check_a13ccf2e9f5c_40 x :=
  supported_iff check_a13ccf2e9f5c_40 x
example : tests check_a13ccf2e9f5c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a13ccf2e9f5c_41 : Rule := ⟨"a13ccf2e9f5c_41", .criminal, "构成犯罪的"⟩
theorem rule_a13ccf2e9f5c_41 (x : Evidence) :
    review check_a13ccf2e9f5c_41 x = .criminal ↔ supported check_a13ccf2e9f5c_41 x :=
  supported_iff check_a13ccf2e9f5c_41 x
example : tests check_a13ccf2e9f5c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4b1b80d56c97_26 : Rule := ⟨"4b1b80d56c97_26", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4b1b80d56c97_26 (x : Evidence) :
    review check_4b1b80d56c97_26 x = .follow ↔ supported check_4b1b80d56c97_26 x :=
  supported_iff check_4b1b80d56c97_26 x
example : tests check_4b1b80d56c97_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f98bc38da1f_56 : Rule := ⟨"5f98bc38da1f_56", .criminal, "构成犯罪的"⟩
theorem rule_5f98bc38da1f_56 (x : Evidence) :
    review check_5f98bc38da1f_56 x = .criminal ↔ supported check_5f98bc38da1f_56 x :=
  supported_iff check_5f98bc38da1f_56 x
example : tests check_5f98bc38da1f_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f98bc38da1f_57 : Rule := ⟨"5f98bc38da1f_57", .criminal, "构成犯罪的"⟩
theorem rule_5f98bc38da1f_57 (x : Evidence) :
    review check_5f98bc38da1f_57 x = .criminal ↔ supported check_5f98bc38da1f_57 x :=
  supported_iff check_5f98bc38da1f_57 x
example : tests check_5f98bc38da1f_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e68a25aa4d11_44 : Rule := ⟨"e68a25aa4d11_44", .criminal, "构成犯罪的"⟩
theorem rule_e68a25aa4d11_44 (x : Evidence) :
    review check_e68a25aa4d11_44 x = .criminal ↔ supported check_e68a25aa4d11_44 x :=
  supported_iff check_e68a25aa4d11_44 x
example : tests check_e68a25aa4d11_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第三十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_16454eef4f5d_35 : Rule := ⟨"16454eef4f5d_35", .criminal, "构成犯罪的"⟩
theorem rule_16454eef4f5d_35 (x : Evidence) :
    review check_16454eef4f5d_35 x = .criminal ↔ supported check_16454eef4f5d_35 x :=
  supported_iff check_16454eef4f5d_35 x
example : tests check_16454eef4f5d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
