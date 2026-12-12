import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_738bdd90df0a_53 : Rule := ⟨"738bdd90df0a_53", .regulations, "对违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_738bdd90df0a_53 (x : Evidence) :
    review check_738bdd90df0a_53 x = .follow ↔ supported check_738bdd90df0a_53 x :=
  supported_iff check_738bdd90df0a_53 x
example : tests check_738bdd90df0a_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_738bdd90df0a_60 : Rule := ⟨"738bdd90df0a_60", .criminal, "构成犯罪的"⟩
theorem rule_738bdd90df0a_60 (x : Evidence) :
    review check_738bdd90df0a_60 x = .criminal ↔ supported check_738bdd90df0a_60 x :=
  supported_iff check_738bdd90df0a_60 x
example : tests check_738bdd90df0a_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7bbd16edca40_19 : Rule := ⟨"7bbd16edca40_19", .criminal, "构成犯罪的"⟩
theorem rule_7bbd16edca40_19 (x : Evidence) :
    review check_7bbd16edca40_19 x = .criminal ↔ supported check_7bbd16edca40_19 x :=
  supported_iff check_7bbd16edca40_19 x
example : tests check_7bbd16edca40_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_448c2ac7e967_31 : Rule := ⟨"448c2ac7e967_31", .criminal, "构成犯罪的"⟩
theorem rule_448c2ac7e967_31 (x : Evidence) :
    review check_448c2ac7e967_31 x = .criminal ↔ supported check_448c2ac7e967_31 x :=
  supported_iff check_448c2ac7e967_31 x
example : tests check_448c2ac7e967_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9646b249413f_51 : Rule := ⟨"9646b249413f_51", .criminal, "构成犯罪的"⟩
theorem rule_9646b249413f_51 (x : Evidence) :
    review check_9646b249413f_51 x = .criminal ↔ supported check_9646b249413f_51 x :=
  supported_iff check_9646b249413f_51 x
example : tests check_9646b249413f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_1b54e1fab548_39 : Rule := ⟨"1b54e1fab548_39", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_1b54e1fab548_39 (x : Evidence) :
    review check_1b54e1fab548_39 x = .follow ↔ supported check_1b54e1fab548_39 x :=
  supported_iff check_1b54e1fab548_39 x
example : tests check_1b54e1fab548_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_452da1ed019b_46 : Rule := ⟨"452da1ed019b_46", .criminal, "构成犯罪的"⟩
theorem rule_452da1ed019b_46 (x : Evidence) :
    review check_452da1ed019b_46 x = .criminal ↔ supported check_452da1ed019b_46 x :=
  supported_iff check_452da1ed019b_46 x
example : tests check_452da1ed019b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df496f307854_19 : Rule := ⟨"df496f307854_19", .criminal, "构成犯罪的"⟩
theorem rule_df496f307854_19 (x : Evidence) :
    review check_df496f307854_19 x = .criminal ↔ supported check_df496f307854_19 x :=
  supported_iff check_df496f307854_19 x
example : tests check_df496f307854_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34d68d0bc6cb_53 : Rule := ⟨"34d68d0bc6cb_53", .criminal, "构成犯罪的"⟩
theorem rule_34d68d0bc6cb_53 (x : Evidence) :
    review check_34d68d0bc6cb_53 x = .criminal ↔ supported check_34d68d0bc6cb_53 x :=
  supported_iff check_34d68d0bc6cb_53 x
example : tests check_34d68d0bc6cb_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_839286ba6fc9_47 : Rule := ⟨"839286ba6fc9_47", .criminal, "构成犯罪的"⟩
theorem rule_839286ba6fc9_47 (x : Evidence) :
    review check_839286ba6fc9_47 x = .criminal ↔ supported check_839286ba6fc9_47 x :=
  supported_iff check_839286ba6fc9_47 x
example : tests check_839286ba6fc9_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6e0ab594e11_42 : Rule := ⟨"d6e0ab594e11_42", .criminal, "构成犯罪的"⟩
theorem rule_d6e0ab594e11_42 (x : Evidence) :
    review check_d6e0ab594e11_42 x = .criminal ↔ supported check_d6e0ab594e11_42 x :=
  supported_iff check_d6e0ab594e11_42 x
example : tests check_d6e0ab594e11_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b73e223be60e_14 : Rule := ⟨"b73e223be60e_14", .criminal, "构成犯罪的"⟩
theorem rule_b73e223be60e_14 (x : Evidence) :
    review check_b73e223be60e_14 x = .criminal ↔ supported check_b73e223be60e_14 x :=
  supported_iff check_b73e223be60e_14 x
example : tests check_b73e223be60e_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9618c25b6bd6_66 : Rule := ⟨"9618c25b6bd6_66", .criminal, "构成犯罪的"⟩
theorem rule_9618c25b6bd6_66 (x : Evidence) :
    review check_9618c25b6bd6_66 x = .criminal ↔ supported check_9618c25b6bd6_66 x :=
  supported_iff check_9618c25b6bd6_66 x
example : tests check_9618c25b6bd6_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6ecceefda9d_43 : Rule := ⟨"a6ecceefda9d_43", .criminal, "构成犯罪的"⟩
theorem rule_a6ecceefda9d_43 (x : Evidence) :
    review check_a6ecceefda9d_43 x = .criminal ↔ supported check_a6ecceefda9d_43 x :=
  supported_iff check_a6ecceefda9d_43 x
example : tests check_a6ecceefda9d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a1376be7a81_28 : Rule := ⟨"5a1376be7a81_28", .criminal, "构成犯罪的"⟩
theorem rule_5a1376be7a81_28 (x : Evidence) :
    review check_5a1376be7a81_28 x = .criminal ↔ supported check_5a1376be7a81_28 x :=
  supported_iff check_5a1376be7a81_28 x
example : tests check_5a1376be7a81_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4883b5fc2504_42 : Rule := ⟨"4883b5fc2504_42", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_4883b5fc2504_42 (x : Evidence) :
    review check_4883b5fc2504_42 x = .follow ↔ supported check_4883b5fc2504_42 x :=
  supported_iff check_4883b5fc2504_42 x
example : tests check_4883b5fc2504_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4883b5fc2504_45 : Rule := ⟨"4883b5fc2504_45", .criminal, "构成犯罪的"⟩
theorem rule_4883b5fc2504_45 (x : Evidence) :
    review check_4883b5fc2504_45 x = .criminal ↔ supported check_4883b5fc2504_45 x :=
  supported_iff check_4883b5fc2504_45 x
example : tests check_4883b5fc2504_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第二十五条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_91690f3dd64b_25 : Rule := ⟨"91690f3dd64b_25", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_91690f3dd64b_25 (x : Evidence) :
    review check_91690f3dd64b_25 x = .follow ↔ supported check_91690f3dd64b_25 x :=
  supported_iff check_91690f3dd64b_25 x
example : tests check_91690f3dd64b_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e02a24ca1f51_29 : Rule := ⟨"e02a24ca1f51_29", .criminal, "构成犯罪的"⟩
theorem rule_e02a24ca1f51_29 (x : Evidence) :
    review check_e02a24ca1f51_29 x = .criminal ↔ supported check_e02a24ca1f51_29 x :=
  supported_iff check_e02a24ca1f51_29 x
example : tests check_e02a24ca1f51_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第三十条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_dd59a274bea0_30 : Rule := ⟨"dd59a274bea0_30", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_dd59a274bea0_30 (x : Evidence) :
    review check_dd59a274bea0_30 x = .follow ↔ supported check_dd59a274bea0_30 x :=
  supported_iff check_dd59a274bea0_30 x
example : tests check_dd59a274bea0_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第四十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_b95c3b1f5bf4_45 : Rule := ⟨"b95c3b1f5bf4_45", .criminal, "构成犯罪的"⟩
theorem rule_b95c3b1f5bf4_45 (x : Evidence) :
    review check_b95c3b1f5bf4_45 x = .criminal ↔ supported check_b95c3b1f5bf4_45 x :=
  supported_iff check_b95c3b1f5bf4_45 x
example : tests check_b95c3b1f5bf4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b95c3b1f5bf4_47 : Rule := ⟨"b95c3b1f5bf4_47", .criminal, "构成犯罪的"⟩
theorem rule_b95c3b1f5bf4_47 (x : Evidence) :
    review check_b95c3b1f5bf4_47 x = .criminal ↔ supported check_b95c3b1f5bf4_47 x :=
  supported_iff check_b95c3b1f5bf4_47 x
example : tests check_b95c3b1f5bf4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_608bec242744_39 : Rule := ⟨"608bec242744_39", .criminal, "构成犯罪的"⟩
theorem rule_608bec242744_39 (x : Evidence) :
    review check_608bec242744_39 x = .criminal ↔ supported check_608bec242744_39 x :=
  supported_iff check_608bec242744_39 x
example : tests check_608bec242744_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f655f44a267_28 : Rule := ⟨"1f655f44a267_28", .criminal, "构成犯罪的"⟩
theorem rule_1f655f44a267_28 (x : Evidence) :
    review check_1f655f44a267_28 x = .criminal ↔ supported check_1f655f44a267_28 x :=
  supported_iff check_1f655f44a267_28 x
example : tests check_1f655f44a267_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f655f44a267_30 : Rule := ⟨"1f655f44a267_30", .criminal, "构成犯罪的"⟩
theorem rule_1f655f44a267_30 (x : Evidence) :
    review check_1f655f44a267_30 x = .criminal ↔ supported check_1f655f44a267_30 x :=
  supported_iff check_1f655f44a267_30 x
example : tests check_1f655f44a267_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_807617607413_68 : Rule := ⟨"807617607413_68", .criminal, "构成犯罪的"⟩
theorem rule_807617607413_68 (x : Evidence) :
    review check_807617607413_68 x = .criminal ↔ supported check_807617607413_68 x :=
  supported_iff check_807617607413_68 x
example : tests check_807617607413_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十四条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f786fecdf63c_14 : Rule := ⟨"f786fecdf63c_14", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f786fecdf63c_14 (x : Evidence) :
    review check_f786fecdf63c_14 x = .follow ↔ supported check_f786fecdf63c_14 x :=
  supported_iff check_f786fecdf63c_14 x
example : tests check_f786fecdf63c_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f786fecdf63c_17 : Rule := ⟨"f786fecdf63c_17", .criminal, "构成犯罪的"⟩
theorem rule_f786fecdf63c_17 (x : Evidence) :
    review check_f786fecdf63c_17 x = .criminal ↔ supported check_f786fecdf63c_17 x :=
  supported_iff check_f786fecdf63c_17 x
example : tests check_f786fecdf63c_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_05eb593f5e0d_39 : Rule := ⟨"05eb593f5e0d_39", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_05eb593f5e0d_39 (x : Evidence) :
    review check_05eb593f5e0d_39 x = .follow ↔ supported check_05eb593f5e0d_39 x :=
  supported_iff check_05eb593f5e0d_39 x
example : tests check_05eb593f5e0d_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05eb593f5e0d_45 : Rule := ⟨"05eb593f5e0d_45", .criminal, "构成犯罪的"⟩
theorem rule_05eb593f5e0d_45 (x : Evidence) :
    review check_05eb593f5e0d_45 x = .criminal ↔ supported check_05eb593f5e0d_45 x :=
  supported_iff check_05eb593f5e0d_45 x
example : tests check_05eb593f5e0d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四十六条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_41fd782ea5b0_46 : Rule := ⟨"41fd782ea5b0_46", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_41fd782ea5b0_46 (x : Evidence) :
    review check_41fd782ea5b0_46 x = .follow ↔ supported check_41fd782ea5b0_46 x :=
  supported_iff check_41fd782ea5b0_46 x
example : tests check_41fd782ea5b0_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41fd782ea5b0_53 : Rule := ⟨"41fd782ea5b0_53", .criminal, "构成犯罪的"⟩
theorem rule_41fd782ea5b0_53 (x : Evidence) :
    review check_41fd782ea5b0_53 x = .criminal ↔ supported check_41fd782ea5b0_53 x :=
  supported_iff check_41fd782ea5b0_53 x
example : tests check_41fd782ea5b0_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34ea27415a29_23 : Rule := ⟨"34ea27415a29_23", .criminal, "构成犯罪的"⟩
theorem rule_34ea27415a29_23 (x : Evidence) :
    review check_34ea27415a29_23 x = .criminal ↔ supported check_34ea27415a29_23 x :=
  supported_iff check_34ea27415a29_23 x
example : tests check_34ea27415a29_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_dfc427545f59_50 : Rule := ⟨"dfc427545f59_50", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_dfc427545f59_50 (x : Evidence) :
    review check_dfc427545f59_50 x = .follow ↔ supported check_dfc427545f59_50 x :=
  supported_iff check_dfc427545f59_50 x
example : tests check_dfc427545f59_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfc427545f59_57 : Rule := ⟨"dfc427545f59_57", .criminal, "构成犯罪的"⟩
theorem rule_dfc427545f59_57 (x : Evidence) :
    review check_dfc427545f59_57 x = .criminal ↔ supported check_dfc427545f59_57 x :=
  supported_iff check_dfc427545f59_57 x
example : tests check_dfc427545f59_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfc427545f59_58 : Rule := ⟨"dfc427545f59_58", .criminal, "构成犯罪的"⟩
theorem rule_dfc427545f59_58 (x : Evidence) :
    review check_dfc427545f59_58 x = .criminal ↔ supported check_dfc427545f59_58 x :=
  supported_iff check_dfc427545f59_58 x
example : tests check_dfc427545f59_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_467c592e8ec3_38 : Rule := ⟨"467c592e8ec3_38", .criminal, "构成犯罪的"⟩
theorem rule_467c592e8ec3_38 (x : Evidence) :
    review check_467c592e8ec3_38 x = .criminal ↔ supported check_467c592e8ec3_38 x :=
  supported_iff check_467c592e8ec3_38 x
example : tests check_467c592e8ec3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_fc47150c1b83_38 : Rule := ⟨"fc47150c1b83_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fc47150c1b83_38 (x : Evidence) :
    review check_fc47150c1b83_38 x = .follow ↔ supported check_fc47150c1b83_38 x :=
  supported_iff check_fc47150c1b83_38 x
example : tests check_fc47150c1b83_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b990ed5de5e_44 : Rule := ⟨"0b990ed5de5e_44", .criminal, "构成犯罪的"⟩
theorem rule_0b990ed5de5e_44 (x : Evidence) :
    review check_0b990ed5de5e_44 x = .criminal ↔ supported check_0b990ed5de5e_44 x :=
  supported_iff check_0b990ed5de5e_44 x
example : tests check_0b990ed5de5e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_615cfa1435e9_16 : Rule := ⟨"615cfa1435e9_16", .criminal, "构成犯罪的"⟩
theorem rule_615cfa1435e9_16 (x : Evidence) :
    review check_615cfa1435e9_16 x = .criminal ↔ supported check_615cfa1435e9_16 x :=
  supported_iff check_615cfa1435e9_16 x
example : tests check_615cfa1435e9_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_615cfa1435e9_17 : Rule := ⟨"615cfa1435e9_17", .criminal, "构成犯罪的"⟩
theorem rule_615cfa1435e9_17 (x : Evidence) :
    review check_615cfa1435e9_17 x = .criminal ↔ supported check_615cfa1435e9_17 x :=
  supported_iff check_615cfa1435e9_17 x
example : tests check_615cfa1435e9_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4e08f31507b_46 : Rule := ⟨"d4e08f31507b_46", .criminal, "构成犯罪的"⟩
theorem rule_d4e08f31507b_46 (x : Evidence) :
    review check_d4e08f31507b_46 x = .criminal ↔ supported check_d4e08f31507b_46 x :=
  supported_iff check_d4e08f31507b_46 x
example : tests check_d4e08f31507b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84a2604601ac_15 : Rule := ⟨"84a2604601ac_15", .criminal, "构成犯罪的"⟩
theorem rule_84a2604601ac_15 (x : Evidence) :
    review check_84a2604601ac_15 x = .criminal ↔ supported check_84a2604601ac_15 x :=
  supported_iff check_84a2604601ac_15 x
example : tests check_84a2604601ac_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28c96519ed73_58 : Rule := ⟨"28c96519ed73_58", .criminal, "构成犯罪的"⟩
theorem rule_28c96519ed73_58 (x : Evidence) :
    review check_28c96519ed73_58 x = .criminal ↔ supported check_28c96519ed73_58 x :=
  supported_iff check_28c96519ed73_58 x
example : tests check_28c96519ed73_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acf80030145a_42 : Rule := ⟨"acf80030145a_42", .criminal, "构成犯罪的"⟩
theorem rule_acf80030145a_42 (x : Evidence) :
    review check_acf80030145a_42 x = .criminal ↔ supported check_acf80030145a_42 x :=
  supported_iff check_acf80030145a_42 x
example : tests check_acf80030145a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a9ee90f8115_25 : Rule := ⟨"7a9ee90f8115_25", .criminal, "构成犯罪的"⟩
theorem rule_7a9ee90f8115_25 (x : Evidence) :
    review check_7a9ee90f8115_25 x = .criminal ↔ supported check_7a9ee90f8115_25 x :=
  supported_iff check_7a9ee90f8115_25 x
example : tests check_7a9ee90f8115_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
