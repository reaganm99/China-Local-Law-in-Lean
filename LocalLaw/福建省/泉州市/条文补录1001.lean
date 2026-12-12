import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_706626cb4662_36 : Rule := ⟨"706626cb4662_36", .criminal, "构成犯罪的"⟩
theorem rule_706626cb4662_36 (x : Evidence) :
    review check_706626cb4662_36 x = .criminal ↔ supported check_706626cb4662_36 x :=
  supported_iff check_706626cb4662_36 x
example : tests check_706626cb4662_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b690f3e35f83_29 : Rule := ⟨"b690f3e35f83_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b690f3e35f83_29 (x : Evidence) :
    review check_b690f3e35f83_29 x = .follow ↔ supported check_b690f3e35f83_29 x :=
  supported_iff check_b690f3e35f83_29 x
example : tests check_b690f3e35f83_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b690f3e35f83_34 : Rule := ⟨"b690f3e35f83_34", .criminal, "构成犯罪的"⟩
theorem rule_b690f3e35f83_34 (x : Evidence) :
    review check_b690f3e35f83_34 x = .criminal ↔ supported check_b690f3e35f83_34 x :=
  supported_iff check_b690f3e35f83_34 x
example : tests check_b690f3e35f83_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_498a603c3610_34 : Rule := ⟨"498a603c3610_34", .criminal, "构成犯罪的"⟩
theorem rule_498a603c3610_34 (x : Evidence) :
    review check_498a603c3610_34 x = .criminal ↔ supported check_498a603c3610_34 x :=
  supported_iff check_498a603c3610_34 x
example : tests check_498a603c3610_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规另有法律责任规定的，从其规定。
法律法规转致
-/
def check_5233eeaf1b03_39 : Rule := ⟨"5233eeaf1b03_39", .regulations, "违反本条例规定的行为，法律、法规另有法律责任规定的"⟩
theorem rule_5233eeaf1b03_39 (x : Evidence) :
    review check_5233eeaf1b03_39 x = .follow ↔ supported check_5233eeaf1b03_39 x :=
  supported_iff check_5233eeaf1b03_39 x
example : tests check_5233eeaf1b03_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cb202aeb7f6_34 : Rule := ⟨"1cb202aeb7f6_34", .criminal, "构成犯罪的"⟩
theorem rule_1cb202aeb7f6_34 (x : Evidence) :
    review check_1cb202aeb7f6_34 x = .criminal ↔ supported check_1cb202aeb7f6_34 x :=
  supported_iff check_1cb202aeb7f6_34 x
example : tests check_1cb202aeb7f6_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e0bd56d29013_30 : Rule := ⟨"e0bd56d29013_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e0bd56d29013_30 (x : Evidence) :
    review check_e0bd56d29013_30 x = .follow ↔ supported check_e0bd56d29013_30 x :=
  supported_iff check_e0bd56d29013_30 x
example : tests check_e0bd56d29013_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0bd56d29013_35 : Rule := ⟨"e0bd56d29013_35", .criminal, "构成犯罪的"⟩
theorem rule_e0bd56d29013_35 (x : Evidence) :
    review check_e0bd56d29013_35 x = .criminal ↔ supported check_e0bd56d29013_35 x :=
  supported_iff check_e0bd56d29013_35 x
example : tests check_e0bd56d29013_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b6387b71898a_42 : Rule := ⟨"b6387b71898a_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b6387b71898a_42 (x : Evidence) :
    review check_b6387b71898a_42 x = .follow ↔ supported check_b6387b71898a_42 x :=
  supported_iff check_b6387b71898a_42 x
example : tests check_b6387b71898a_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6387b71898a_57 : Rule := ⟨"b6387b71898a_57", .criminal, "构成犯罪的"⟩
theorem rule_b6387b71898a_57 (x : Evidence) :
    review check_b6387b71898a_57 x = .criminal ↔ supported check_b6387b71898a_57 x :=
  supported_iff check_b6387b71898a_57 x
example : tests check_b6387b71898a_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4a1070bdf27d_26 : Rule := ⟨"4a1070bdf27d_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4a1070bdf27d_26 (x : Evidence) :
    review check_4a1070bdf27d_26 x = .follow ↔ supported check_4a1070bdf27d_26 x :=
  supported_iff check_4a1070bdf27d_26 x
example : tests check_4a1070bdf27d_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a1070bdf27d_29 : Rule := ⟨"4a1070bdf27d_29", .criminal, "构成犯罪的"⟩
theorem rule_4a1070bdf27d_29 (x : Evidence) :
    review check_4a1070bdf27d_29 x = .criminal ↔ supported check_4a1070bdf27d_29 x :=
  supported_iff check_4a1070bdf27d_29 x
example : tests check_4a1070bdf27d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e27151783690_46 : Rule := ⟨"e27151783690_46", .criminal, "构成犯罪的"⟩
theorem rule_e27151783690_46 (x : Evidence) :
    review check_e27151783690_46 x = .criminal ↔ supported check_e27151783690_46 x :=
  supported_iff check_e27151783690_46 x
example : tests check_e27151783690_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65606d3832da_28 : Rule := ⟨"65606d3832da_28", .criminal, "构成犯罪的"⟩
theorem rule_65606d3832da_28 (x : Evidence) :
    review check_65606d3832da_28 x = .criminal ↔ supported check_65606d3832da_28 x :=
  supported_iff check_65606d3832da_28 x
example : tests check_65606d3832da_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e959b7525f4b_17 : Rule := ⟨"e959b7525f4b_17", .criminal, "构成犯罪的"⟩
theorem rule_e959b7525f4b_17 (x : Evidence) :
    review check_e959b7525f4b_17 x = .criminal ↔ supported check_e959b7525f4b_17 x :=
  supported_iff check_e959b7525f4b_17 x
example : tests check_e959b7525f4b_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十八条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e959b7525f4b_18 : Rule := ⟨"e959b7525f4b_18", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e959b7525f4b_18 (x : Evidence) :
    review check_e959b7525f4b_18 x = .follow ↔ supported check_e959b7525f4b_18 x :=
  supported_iff check_e959b7525f4b_18 x
example : tests check_e959b7525f4b_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c3f7e276aea0_2 : Rule := ⟨"c3f7e276aea0_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_c3f7e276aea0_2 (x : Evidence) :
    review check_c3f7e276aea0_2 x = .follow ↔ supported check_c3f7e276aea0_2 x :=
  supported_iff check_c3f7e276aea0_2 x
example : tests check_c3f7e276aea0_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c3f7e276aea0_44 : Rule := ⟨"c3f7e276aea0_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c3f7e276aea0_44 (x : Evidence) :
    review check_c3f7e276aea0_44 x = .follow ↔ supported check_c3f7e276aea0_44 x :=
  supported_iff check_c3f7e276aea0_44 x
example : tests check_c3f7e276aea0_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
