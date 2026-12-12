import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55188a4fd589_41 : Rule := ⟨"55188a4fd589_41", .criminal, "构成犯罪的"⟩
theorem rule_55188a4fd589_41 (x : Evidence) :
    review check_55188a4fd589_41 x = .criminal ↔ supported check_55188a4fd589_41 x :=
  supported_iff check_55188a4fd589_41 x
example : tests check_55188a4fd589_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55188a4fd589_43 : Rule := ⟨"55188a4fd589_43", .criminal, "构成犯罪的"⟩
theorem rule_55188a4fd589_43 (x : Evidence) :
    review check_55188a4fd589_43 x = .criminal ↔ supported check_55188a4fd589_43 x :=
  supported_iff check_55188a4fd589_43 x
example : tests check_55188a4fd589_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_441b8cf717e2_63 : Rule := ⟨"441b8cf717e2_63", .criminal, "构成犯罪的"⟩
theorem rule_441b8cf717e2_63 (x : Evidence) :
    review check_441b8cf717e2_63 x = .criminal ↔ supported check_441b8cf717e2_63 x :=
  supported_iff check_441b8cf717e2_63 x
example : tests check_441b8cf717e2_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_441b8cf717e2_65 : Rule := ⟨"441b8cf717e2_65", .criminal, "构成犯罪的"⟩
theorem rule_441b8cf717e2_65 (x : Evidence) :
    review check_441b8cf717e2_65 x = .criminal ↔ supported check_441b8cf717e2_65 x :=
  supported_iff check_441b8cf717e2_65 x
example : tests check_441b8cf717e2_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a7fa5f7b162_31 : Rule := ⟨"0a7fa5f7b162_31", .criminal, "构成犯罪的"⟩
theorem rule_0a7fa5f7b162_31 (x : Evidence) :
    review check_0a7fa5f7b162_31 x = .criminal ↔ supported check_0a7fa5f7b162_31 x :=
  supported_iff check_0a7fa5f7b162_31 x
example : tests check_0a7fa5f7b162_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f90cda263ef_33 : Rule := ⟨"1f90cda263ef_33", .criminal, "构成犯罪的"⟩
theorem rule_1f90cda263ef_33 (x : Evidence) :
    review check_1f90cda263ef_33 x = .criminal ↔ supported check_1f90cda263ef_33 x :=
  supported_iff check_1f90cda263ef_33 x
example : tests check_1f90cda263ef_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7c6648bb08a_31 : Rule := ⟨"a7c6648bb08a_31", .criminal, "构成犯罪的"⟩
theorem rule_a7c6648bb08a_31 (x : Evidence) :
    review check_a7c6648bb08a_31 x = .criminal ↔ supported check_a7c6648bb08a_31 x :=
  supported_iff check_a7c6648bb08a_31 x
example : tests check_a7c6648bb08a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第二十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_36bd767f9057_25 : Rule := ⟨"36bd767f9057_25", .criminal, "构成犯罪的"⟩
theorem rule_36bd767f9057_25 (x : Evidence) :
    review check_36bd767f9057_25 x = .criminal ↔ supported check_36bd767f9057_25 x :=
  supported_iff check_36bd767f9057_25 x
example : tests check_36bd767f9057_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2e6a5198328_12 : Rule := ⟨"b2e6a5198328_12", .criminal, "构成犯罪的"⟩
theorem rule_b2e6a5198328_12 (x : Evidence) :
    review check_b2e6a5198328_12 x = .criminal ↔ supported check_b2e6a5198328_12 x :=
  supported_iff check_b2e6a5198328_12 x
example : tests check_b2e6a5198328_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d69e5555fb81_30 : Rule := ⟨"d69e5555fb81_30", .criminal, "构成犯罪的"⟩
theorem rule_d69e5555fb81_30 (x : Evidence) :
    review check_d69e5555fb81_30 x = .criminal ↔ supported check_d69e5555fb81_30 x :=
  supported_iff check_d69e5555fb81_30 x
example : tests check_d69e5555fb81_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d69e5555fb81_31 : Rule := ⟨"d69e5555fb81_31", .criminal, "构成犯罪的"⟩
theorem rule_d69e5555fb81_31 (x : Evidence) :
    review check_d69e5555fb81_31 x = .criminal ↔ supported check_d69e5555fb81_31 x :=
  supported_iff check_d69e5555fb81_31 x
example : tests check_d69e5555fb81_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c423a8a4710f_50 : Rule := ⟨"c423a8a4710f_50", .criminal, "构成犯罪的"⟩
theorem rule_c423a8a4710f_50 (x : Evidence) :
    review check_c423a8a4710f_50 x = .criminal ↔ supported check_c423a8a4710f_50 x :=
  supported_iff check_c423a8a4710f_50 x
example : tests check_c423a8a4710f_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c423a8a4710f_51 : Rule := ⟨"c423a8a4710f_51", .criminal, "构成犯罪的"⟩
theorem rule_c423a8a4710f_51 (x : Evidence) :
    review check_c423a8a4710f_51 x = .criminal ↔ supported check_c423a8a4710f_51 x :=
  supported_iff check_c423a8a4710f_51 x
example : tests check_c423a8a4710f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d29f06259dff_36 : Rule := ⟨"d29f06259dff_36", .criminal, "构成犯罪的"⟩
theorem rule_d29f06259dff_36 (x : Evidence) :
    review check_d29f06259dff_36 x = .criminal ↔ supported check_d29f06259dff_36 x :=
  supported_iff check_d29f06259dff_36 x
example : tests check_d29f06259dff_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d29f06259dff_37 : Rule := ⟨"d29f06259dff_37", .criminal, "构成犯罪的"⟩
theorem rule_d29f06259dff_37 (x : Evidence) :
    review check_d29f06259dff_37 x = .criminal ↔ supported check_d29f06259dff_37 x :=
  supported_iff check_d29f06259dff_37 x
example : tests check_d29f06259dff_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e171b07aa5df_22 : Rule := ⟨"e171b07aa5df_22", .regulations, "法律、法规另有规定的"⟩
theorem rule_e171b07aa5df_22 (x : Evidence) :
    review check_e171b07aa5df_22 x = .follow ↔ supported check_e171b07aa5df_22 x :=
  supported_iff check_e171b07aa5df_22 x
example : tests check_e171b07aa5df_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e171b07aa5df_24 : Rule := ⟨"e171b07aa5df_24", .regulations, "法律、法规另有规定的"⟩
theorem rule_e171b07aa5df_24 (x : Evidence) :
    review check_e171b07aa5df_24 x = .follow ↔ supported check_e171b07aa5df_24 x :=
  supported_iff check_e171b07aa5df_24 x
example : tests check_e171b07aa5df_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_321077a1d650_21 : Rule := ⟨"321077a1d650_21", .criminal, "构成犯罪的"⟩
theorem rule_321077a1d650_21 (x : Evidence) :
    review check_321077a1d650_21 x = .criminal ↔ supported check_321077a1d650_21 x :=
  supported_iff check_321077a1d650_21 x
example : tests check_321077a1d650_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_321077a1d650_22 : Rule := ⟨"321077a1d650_22", .criminal, "构成犯罪的"⟩
theorem rule_321077a1d650_22 (x : Evidence) :
    review check_321077a1d650_22 x = .criminal ↔ supported check_321077a1d650_22 x :=
  supported_iff check_321077a1d650_22 x
example : tests check_321077a1d650_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9af1d8333214_50 : Rule := ⟨"9af1d8333214_50", .criminal, "构成犯罪的"⟩
theorem rule_9af1d8333214_50 (x : Evidence) :
    review check_9af1d8333214_50 x = .criminal ↔ supported check_9af1d8333214_50 x :=
  supported_iff check_9af1d8333214_50 x
example : tests check_9af1d8333214_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9af1d8333214_51 : Rule := ⟨"9af1d8333214_51", .criminal, "构成犯罪的"⟩
theorem rule_9af1d8333214_51 (x : Evidence) :
    review check_9af1d8333214_51 x = .criminal ↔ supported check_9af1d8333214_51 x :=
  supported_iff check_9af1d8333214_51 x
example : tests check_9af1d8333214_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_480ef3e46de0_45 : Rule := ⟨"480ef3e46de0_45", .criminal, "构成犯罪的"⟩
theorem rule_480ef3e46de0_45 (x : Evidence) :
    review check_480ef3e46de0_45 x = .criminal ↔ supported check_480ef3e46de0_45 x :=
  supported_iff check_480ef3e46de0_45 x
example : tests check_480ef3e46de0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_480ef3e46de0_48 : Rule := ⟨"480ef3e46de0_48", .criminal, "构成犯罪的"⟩
theorem rule_480ef3e46de0_48 (x : Evidence) :
    review check_480ef3e46de0_48 x = .criminal ↔ supported check_480ef3e46de0_48 x :=
  supported_iff check_480ef3e46de0_48 x
example : tests check_480ef3e46de0_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_62465ef20e47_63 : Rule := ⟨"62465ef20e47_63", .criminal, "构成犯罪的"⟩
theorem rule_62465ef20e47_63 (x : Evidence) :
    review check_62465ef20e47_63 x = .criminal ↔ supported check_62465ef20e47_63 x :=
  supported_iff check_62465ef20e47_63 x
example : tests check_62465ef20e47_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62465ef20e47_64 : Rule := ⟨"62465ef20e47_64", .criminal, "构成犯罪的"⟩
theorem rule_62465ef20e47_64 (x : Evidence) :
    review check_62465ef20e47_64 x = .criminal ↔ supported check_62465ef20e47_64 x :=
  supported_iff check_62465ef20e47_64 x
example : tests check_62465ef20e47_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43b306a64e48_63 : Rule := ⟨"43b306a64e48_63", .criminal, "构成犯罪的"⟩
theorem rule_43b306a64e48_63 (x : Evidence) :
    review check_43b306a64e48_63 x = .criminal ↔ supported check_43b306a64e48_63 x :=
  supported_iff check_43b306a64e48_63 x
example : tests check_43b306a64e48_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85792f03d51e_46 : Rule := ⟨"85792f03d51e_46", .criminal, "构成犯罪的"⟩
theorem rule_85792f03d51e_46 (x : Evidence) :
    review check_85792f03d51e_46 x = .criminal ↔ supported check_85792f03d51e_46 x :=
  supported_iff check_85792f03d51e_46 x
example : tests check_85792f03d51e_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85792f03d51e_48 : Rule := ⟨"85792f03d51e_48", .criminal, "构成犯罪的"⟩
theorem rule_85792f03d51e_48 (x : Evidence) :
    review check_85792f03d51e_48 x = .criminal ↔ supported check_85792f03d51e_48 x :=
  supported_iff check_85792f03d51e_48 x
example : tests check_85792f03d51e_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_579dbfe4c4c3_33 : Rule := ⟨"579dbfe4c4c3_33", .criminal, "构成犯罪的"⟩
theorem rule_579dbfe4c4c3_33 (x : Evidence) :
    review check_579dbfe4c4c3_33 x = .criminal ↔ supported check_579dbfe4c4c3_33 x :=
  supported_iff check_579dbfe4c4c3_33 x
example : tests check_579dbfe4c4c3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_579dbfe4c4c3_34 : Rule := ⟨"579dbfe4c4c3_34", .criminal, "构成犯罪的"⟩
theorem rule_579dbfe4c4c3_34 (x : Evidence) :
    review check_579dbfe4c4c3_34 x = .criminal ↔ supported check_579dbfe4c4c3_34 x :=
  supported_iff check_579dbfe4c4c3_34 x
example : tests check_579dbfe4c4c3_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ffb1ac4cf33_24 : Rule := ⟨"4ffb1ac4cf33_24", .criminal, "构成犯罪的"⟩
theorem rule_4ffb1ac4cf33_24 (x : Evidence) :
    review check_4ffb1ac4cf33_24 x = .criminal ↔ supported check_4ffb1ac4cf33_24 x :=
  supported_iff check_4ffb1ac4cf33_24 x
example : tests check_4ffb1ac4cf33_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f609506ae778_18 : Rule := ⟨"f609506ae778_18", .criminal, "构成犯罪的"⟩
theorem rule_f609506ae778_18 (x : Evidence) :
    review check_f609506ae778_18 x = .criminal ↔ supported check_f609506ae778_18 x :=
  supported_iff check_f609506ae778_18 x
example : tests check_f609506ae778_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1add642c296_35 : Rule := ⟨"f1add642c296_35", .criminal, "构成犯罪的"⟩
theorem rule_f1add642c296_35 (x : Evidence) :
    review check_f1add642c296_35 x = .criminal ↔ supported check_f1add642c296_35 x :=
  supported_iff check_f1add642c296_35 x
example : tests check_f1add642c296_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8565113714bb_45 : Rule := ⟨"8565113714bb_45", .criminal, "构成犯罪的"⟩
theorem rule_8565113714bb_45 (x : Evidence) :
    review check_8565113714bb_45 x = .criminal ↔ supported check_8565113714bb_45 x :=
  supported_iff check_8565113714bb_45 x
example : tests check_8565113714bb_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d68ba7b3e30_73 : Rule := ⟨"1d68ba7b3e30_73", .criminal, "构成犯罪的"⟩
theorem rule_1d68ba7b3e30_73 (x : Evidence) :
    review check_1d68ba7b3e30_73 x = .criminal ↔ supported check_1d68ba7b3e30_73 x :=
  supported_iff check_1d68ba7b3e30_73 x
example : tests check_1d68ba7b3e30_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dd15d4afca7_47 : Rule := ⟨"3dd15d4afca7_47", .criminal, "构成犯罪的"⟩
theorem rule_3dd15d4afca7_47 (x : Evidence) :
    review check_3dd15d4afca7_47 x = .criminal ↔ supported check_3dd15d4afca7_47 x :=
  supported_iff check_3dd15d4afca7_47 x
example : tests check_3dd15d4afca7_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94a182d77e32_86 : Rule := ⟨"94a182d77e32_86", .criminal, "构成犯罪的"⟩
theorem rule_94a182d77e32_86 (x : Evidence) :
    review check_94a182d77e32_86 x = .criminal ↔ supported check_94a182d77e32_86 x :=
  supported_iff check_94a182d77e32_86 x
example : tests check_94a182d77e32_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc4d8377eac5_59 : Rule := ⟨"bc4d8377eac5_59", .criminal, "构成犯罪的"⟩
theorem rule_bc4d8377eac5_59 (x : Evidence) :
    review check_bc4d8377eac5_59 x = .criminal ↔ supported check_bc4d8377eac5_59 x :=
  supported_iff check_bc4d8377eac5_59 x
example : tests check_bc4d8377eac5_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8558067ceb3_49 : Rule := ⟨"d8558067ceb3_49", .criminal, "构成犯罪的"⟩
theorem rule_d8558067ceb3_49 (x : Evidence) :
    review check_d8558067ceb3_49 x = .criminal ↔ supported check_d8558067ceb3_49 x :=
  supported_iff check_d8558067ceb3_49 x
example : tests check_d8558067ceb3_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a785150e67e_46 : Rule := ⟨"4a785150e67e_46", .criminal, "构成犯罪的"⟩
theorem rule_4a785150e67e_46 (x : Evidence) :
    review check_4a785150e67e_46 x = .criminal ↔ supported check_4a785150e67e_46 x :=
  supported_iff check_4a785150e67e_46 x
example : tests check_4a785150e67e_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c4074b13540_33 : Rule := ⟨"6c4074b13540_33", .criminal, "构成犯罪的"⟩
theorem rule_6c4074b13540_33 (x : Evidence) :
    review check_6c4074b13540_33 x = .criminal ↔ supported check_6c4074b13540_33 x :=
  supported_iff check_6c4074b13540_33 x
example : tests check_6c4074b13540_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42993a6cb260_20 : Rule := ⟨"42993a6cb260_20", .criminal, "构成犯罪的"⟩
theorem rule_42993a6cb260_20 (x : Evidence) :
    review check_42993a6cb260_20 x = .criminal ↔ supported check_42993a6cb260_20 x :=
  supported_iff check_42993a6cb260_20 x
example : tests check_42993a6cb260_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e93ddb2ef599_32 : Rule := ⟨"e93ddb2ef599_32", .criminal, "构成犯罪的"⟩
theorem rule_e93ddb2ef599_32 (x : Evidence) :
    review check_e93ddb2ef599_32 x = .criminal ↔ supported check_e93ddb2ef599_32 x :=
  supported_iff check_e93ddb2ef599_32 x
example : tests check_e93ddb2ef599_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e93ddb2ef599_33 : Rule := ⟨"e93ddb2ef599_33", .criminal, "构成犯罪的"⟩
theorem rule_e93ddb2ef599_33 (x : Evidence) :
    review check_e93ddb2ef599_33 x = .criminal ↔ supported check_e93ddb2ef599_33 x :=
  supported_iff check_e93ddb2ef599_33 x
example : tests check_e93ddb2ef599_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3bbc6e4d1fc_38 : Rule := ⟨"d3bbc6e4d1fc_38", .criminal, "构成犯罪的"⟩
theorem rule_d3bbc6e4d1fc_38 (x : Evidence) :
    review check_d3bbc6e4d1fc_38 x = .criminal ↔ supported check_d3bbc6e4d1fc_38 x :=
  supported_iff check_d3bbc6e4d1fc_38 x
example : tests check_d3bbc6e4d1fc_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3bbc6e4d1fc_40 : Rule := ⟨"d3bbc6e4d1fc_40", .criminal, "构成犯罪的"⟩
theorem rule_d3bbc6e4d1fc_40 (x : Evidence) :
    review check_d3bbc6e4d1fc_40 x = .criminal ↔ supported check_d3bbc6e4d1fc_40 x :=
  supported_iff check_d3bbc6e4d1fc_40 x
example : tests check_d3bbc6e4d1fc_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccc88742b8a6_22 : Rule := ⟨"ccc88742b8a6_22", .criminal, "构成犯罪的"⟩
theorem rule_ccc88742b8a6_22 (x : Evidence) :
    review check_ccc88742b8a6_22 x = .criminal ↔ supported check_ccc88742b8a6_22 x :=
  supported_iff check_ccc88742b8a6_22 x
example : tests check_ccc88742b8a6_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c9b7394c1ce_35 : Rule := ⟨"3c9b7394c1ce_35", .criminal, "构成犯罪的"⟩
theorem rule_3c9b7394c1ce_35 (x : Evidence) :
    review check_3c9b7394c1ce_35 x = .criminal ↔ supported check_3c9b7394c1ce_35 x :=
  supported_iff check_3c9b7394c1ce_35 x
example : tests check_3c9b7394c1ce_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dd2040e348e_28 : Rule := ⟨"6dd2040e348e_28", .criminal, "构成犯罪的"⟩
theorem rule_6dd2040e348e_28 (x : Evidence) :
    review check_6dd2040e348e_28 x = .criminal ↔ supported check_6dd2040e348e_28 x :=
  supported_iff check_6dd2040e348e_28 x
example : tests check_6dd2040e348e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dd2040e348e_30 : Rule := ⟨"6dd2040e348e_30", .criminal, "构成犯罪的"⟩
theorem rule_6dd2040e348e_30 (x : Evidence) :
    review check_6dd2040e348e_30 x = .criminal ↔ supported check_6dd2040e348e_30 x :=
  supported_iff check_6dd2040e348e_30 x
example : tests check_6dd2040e348e_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第四十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c2dd07cbd482_41 : Rule := ⟨"c2dd07cbd482_41", .criminal, "构成犯罪的"⟩
theorem rule_c2dd07cbd482_41 (x : Evidence) :
    review check_c2dd07cbd482_41 x = .criminal ↔ supported check_c2dd07cbd482_41 x :=
  supported_iff check_c2dd07cbd482_41 x
example : tests check_c2dd07cbd482_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6699a2a37f4b_46 : Rule := ⟨"6699a2a37f4b_46", .criminal, "构成犯罪的"⟩
theorem rule_6699a2a37f4b_46 (x : Evidence) :
    review check_6699a2a37f4b_46 x = .criminal ↔ supported check_6699a2a37f4b_46 x :=
  supported_iff check_6699a2a37f4b_46 x
example : tests check_6699a2a37f4b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a2180065b06_31 : Rule := ⟨"9a2180065b06_31", .criminal, "构成犯罪的"⟩
theorem rule_9a2180065b06_31 (x : Evidence) :
    review check_9a2180065b06_31 x = .criminal ↔ supported check_9a2180065b06_31 x :=
  supported_iff check_9a2180065b06_31 x
example : tests check_9a2180065b06_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_828f9557fba9_49 : Rule := ⟨"828f9557fba9_49", .criminal, "构成犯罪的"⟩
theorem rule_828f9557fba9_49 (x : Evidence) :
    review check_828f9557fba9_49 x = .criminal ↔ supported check_828f9557fba9_49 x :=
  supported_iff check_828f9557fba9_49 x
example : tests check_828f9557fba9_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第九十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a0924ef5b6d_91 : Rule := ⟨"6a0924ef5b6d_91", .criminal, "构成犯罪的"⟩
theorem rule_6a0924ef5b6d_91 (x : Evidence) :
    review check_6a0924ef5b6d_91 x = .criminal ↔ supported check_6a0924ef5b6d_91 x :=
  supported_iff check_6a0924ef5b6d_91 x
example : tests check_6a0924ef5b6d_91 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5792722dfe78_53 : Rule := ⟨"5792722dfe78_53", .criminal, "构成犯罪的"⟩
theorem rule_5792722dfe78_53 (x : Evidence) :
    review check_5792722dfe78_53 x = .criminal ↔ supported check_5792722dfe78_53 x :=
  supported_iff check_5792722dfe78_53 x
example : tests check_5792722dfe78_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fae13ab59e26_35 : Rule := ⟨"fae13ab59e26_35", .criminal, "构成犯罪的"⟩
theorem rule_fae13ab59e26_35 (x : Evidence) :
    review check_fae13ab59e26_35 x = .criminal ↔ supported check_fae13ab59e26_35 x :=
  supported_iff check_fae13ab59e26_35 x
example : tests check_fae13ab59e26_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_ce7f697be9e7_17 : Rule := ⟨"ce7f697be9e7_17", .criminal, "构成犯罪的"⟩
theorem rule_ce7f697be9e7_17 (x : Evidence) :
    review check_ce7f697be9e7_17 x = .criminal ↔ supported check_ce7f697be9e7_17 x :=
  supported_iff check_ce7f697be9e7_17 x
example : tests check_ce7f697be9e7_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce7f697be9e7_18 : Rule := ⟨"ce7f697be9e7_18", .criminal, "构成犯罪的"⟩
theorem rule_ce7f697be9e7_18 (x : Evidence) :
    review check_ce7f697be9e7_18 x = .criminal ↔ supported check_ce7f697be9e7_18 x :=
  supported_iff check_ce7f697be9e7_18 x
example : tests check_ce7f697be9e7_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_183554a0a20c_34 : Rule := ⟨"183554a0a20c_34", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_183554a0a20c_34 (x : Evidence) :
    review check_183554a0a20c_34 x = .follow ↔ supported check_183554a0a20c_34 x :=
  supported_iff check_183554a0a20c_34 x
example : tests check_183554a0a20c_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d875caf8823f_57 : Rule := ⟨"d875caf8823f_57", .criminal, "构成犯罪的"⟩
theorem rule_d875caf8823f_57 (x : Evidence) :
    review check_d875caf8823f_57 x = .criminal ↔ supported check_d875caf8823f_57 x :=
  supported_iff check_d875caf8823f_57 x
example : tests check_d875caf8823f_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55e8a2cee520_27 : Rule := ⟨"55e8a2cee520_27", .criminal, "构成犯罪的"⟩
theorem rule_55e8a2cee520_27 (x : Evidence) :
    review check_55e8a2cee520_27 x = .criminal ↔ supported check_55e8a2cee520_27 x :=
  supported_iff check_55e8a2cee520_27 x
example : tests check_55e8a2cee520_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第三十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_55e8a2cee520_31 : Rule := ⟨"55e8a2cee520_31", .criminal, "构成犯罪的"⟩
theorem rule_55e8a2cee520_31 (x : Evidence) :
    review check_55e8a2cee520_31 x = .criminal ↔ supported check_55e8a2cee520_31 x :=
  supported_iff check_55e8a2cee520_31 x
example : tests check_55e8a2cee520_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e3e1f2a03cc_63 : Rule := ⟨"4e3e1f2a03cc_63", .criminal, "构成犯罪的"⟩
theorem rule_4e3e1f2a03cc_63 (x : Evidence) :
    review check_4e3e1f2a03cc_63 x = .criminal ↔ supported check_4e3e1f2a03cc_63 x :=
  supported_iff check_4e3e1f2a03cc_63 x
example : tests check_4e3e1f2a03cc_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3f9f3acdb3d_18 : Rule := ⟨"f3f9f3acdb3d_18", .criminal, "构成犯罪的"⟩
theorem rule_f3f9f3acdb3d_18 (x : Evidence) :
    review check_f3f9f3acdb3d_18 x = .criminal ↔ supported check_f3f9f3acdb3d_18 x :=
  supported_iff check_f3f9f3acdb3d_18 x
example : tests check_f3f9f3acdb3d_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52433873a7c3_21 : Rule := ⟨"52433873a7c3_21", .criminal, "构成犯罪的"⟩
theorem rule_52433873a7c3_21 (x : Evidence) :
    review check_52433873a7c3_21 x = .criminal ↔ supported check_52433873a7c3_21 x :=
  supported_iff check_52433873a7c3_21 x
example : tests check_52433873a7c3_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
