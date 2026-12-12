import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_7fc69fc23cde_43 : Rule := ⟨"7fc69fc23cde_43", .regulations, "法律、法规另有规定的"⟩
theorem rule_7fc69fc23cde_43 (x : Evidence) :
    review check_7fc69fc23cde_43 x = .follow ↔ supported check_7fc69fc23cde_43 x :=
  supported_iff check_7fc69fc23cde_43 x
example : tests check_7fc69fc23cde_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a93a91a588b_37 : Rule := ⟨"7a93a91a588b_37", .criminal, "构成犯罪的"⟩
theorem rule_7a93a91a588b_37 (x : Evidence) :
    review check_7a93a91a588b_37 x = .criminal ↔ supported check_7a93a91a588b_37 x :=
  supported_iff check_7a93a91a588b_37 x
example : tests check_7a93a91a588b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce5961234a58_73 : Rule := ⟨"ce5961234a58_73", .criminal, "构成犯罪的"⟩
theorem rule_ce5961234a58_73 (x : Evidence) :
    review check_ce5961234a58_73 x = .criminal ↔ supported check_ce5961234a58_73 x :=
  supported_iff check_ce5961234a58_73 x
example : tests check_ce5961234a58_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14effadbe613_34 : Rule := ⟨"14effadbe613_34", .criminal, "构成犯罪的"⟩
theorem rule_14effadbe613_34 (x : Evidence) :
    review check_14effadbe613_34 x = .criminal ↔ supported check_14effadbe613_34 x :=
  supported_iff check_14effadbe613_34 x
example : tests check_14effadbe613_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14effadbe613_37 : Rule := ⟨"14effadbe613_37", .criminal, "构成犯罪的"⟩
theorem rule_14effadbe613_37 (x : Evidence) :
    review check_14effadbe613_37 x = .criminal ↔ supported check_14effadbe613_37 x :=
  supported_iff check_14effadbe613_37 x
example : tests check_14effadbe613_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5137605e8517_86 : Rule := ⟨"5137605e8517_86", .criminal, "构成犯罪的"⟩
theorem rule_5137605e8517_86 (x : Evidence) :
    review check_5137605e8517_86 x = .criminal ↔ supported check_5137605e8517_86 x :=
  supported_iff check_5137605e8517_86 x
example : tests check_5137605e8517_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e5b45b057b67_34 : Rule := ⟨"e5b45b057b67_34", .judicial, "构成犯罪的"⟩
theorem rule_e5b45b057b67_34 (x : Evidence) :
    review check_e5b45b057b67_34 x = .judicial ↔ supported check_e5b45b057b67_34 x :=
  supported_iff check_e5b45b057b67_34 x
example : tests check_e5b45b057b67_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_9b3bd28c1598_43 : Rule := ⟨"9b3bd28c1598_43", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_9b3bd28c1598_43 (x : Evidence) :
    review check_9b3bd28c1598_43 x = .follow ↔ supported check_9b3bd28c1598_43 x :=
  supported_iff check_9b3bd28c1598_43 x
example : tests check_9b3bd28c1598_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b3bd28c1598_50 : Rule := ⟨"9b3bd28c1598_50", .criminal, "构成犯罪的"⟩
theorem rule_9b3bd28c1598_50 (x : Evidence) :
    review check_9b3bd28c1598_50 x = .criminal ↔ supported check_9b3bd28c1598_50 x :=
  supported_iff check_9b3bd28c1598_50 x
example : tests check_9b3bd28c1598_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4ca68e2d3199_49 : Rule := ⟨"4ca68e2d3199_49", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4ca68e2d3199_49 (x : Evidence) :
    review check_4ca68e2d3199_49 x = .follow ↔ supported check_4ca68e2d3199_49 x :=
  supported_iff check_4ca68e2d3199_49 x
example : tests check_4ca68e2d3199_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc69ed600c13_26 : Rule := ⟨"dc69ed600c13_26", .criminal, "构成犯罪的"⟩
theorem rule_dc69ed600c13_26 (x : Evidence) :
    review check_dc69ed600c13_26 x = .criminal ↔ supported check_dc69ed600c13_26 x :=
  supported_iff check_dc69ed600c13_26 x
example : tests check_dc69ed600c13_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfb792b14ae0_35 : Rule := ⟨"dfb792b14ae0_35", .criminal, "构成犯罪的"⟩
theorem rule_dfb792b14ae0_35 (x : Evidence) :
    review check_dfb792b14ae0_35 x = .criminal ↔ supported check_dfb792b14ae0_35 x :=
  supported_iff check_dfb792b14ae0_35 x
example : tests check_dfb792b14ae0_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfb792b14ae0_38 : Rule := ⟨"dfb792b14ae0_38", .criminal, "构成犯罪的"⟩
theorem rule_dfb792b14ae0_38 (x : Evidence) :
    review check_dfb792b14ae0_38 x = .criminal ↔ supported check_dfb792b14ae0_38 x :=
  supported_iff check_dfb792b14ae0_38 x
example : tests check_dfb792b14ae0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7dea78ae7455_34 : Rule := ⟨"7dea78ae7455_34", .criminal, "构成犯罪的"⟩
theorem rule_7dea78ae7455_34 (x : Evidence) :
    review check_7dea78ae7455_34 x = .criminal ↔ supported check_7dea78ae7455_34 x :=
  supported_iff check_7dea78ae7455_34 x
example : tests check_7dea78ae7455_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae37a3ab3520_29 : Rule := ⟨"ae37a3ab3520_29", .criminal, "构成犯罪的"⟩
theorem rule_ae37a3ab3520_29 (x : Evidence) :
    review check_ae37a3ab3520_29 x = .criminal ↔ supported check_ae37a3ab3520_29 x :=
  supported_iff check_ae37a3ab3520_29 x
example : tests check_ae37a3ab3520_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f9882335c0b_57 : Rule := ⟨"7f9882335c0b_57", .criminal, "构成犯罪的"⟩
theorem rule_7f9882335c0b_57 (x : Evidence) :
    review check_7f9882335c0b_57 x = .criminal ↔ supported check_7f9882335c0b_57 x :=
  supported_iff check_7f9882335c0b_57 x
example : tests check_7f9882335c0b_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31fb58e69907_39 : Rule := ⟨"31fb58e69907_39", .criminal, "构成犯罪的"⟩
theorem rule_31fb58e69907_39 (x : Evidence) :
    review check_31fb58e69907_39 x = .criminal ↔ supported check_31fb58e69907_39 x :=
  supported_iff check_31fb58e69907_39 x
example : tests check_31fb58e69907_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6b5b679d27a_70 : Rule := ⟨"b6b5b679d27a_70", .criminal, "构成犯罪的"⟩
theorem rule_b6b5b679d27a_70 (x : Evidence) :
    review check_b6b5b679d27a_70 x = .criminal ↔ supported check_b6b5b679d27a_70 x :=
  supported_iff check_b6b5b679d27a_70 x
example : tests check_b6b5b679d27a_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e18a7c7c51a_26 : Rule := ⟨"1e18a7c7c51a_26", .criminal, "构成犯罪的"⟩
theorem rule_1e18a7c7c51a_26 (x : Evidence) :
    review check_1e18a7c7c51a_26 x = .criminal ↔ supported check_1e18a7c7c51a_26 x :=
  supported_iff check_1e18a7c7c51a_26 x
example : tests check_1e18a7c7c51a_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc8eb89f6135_46 : Rule := ⟨"fc8eb89f6135_46", .criminal, "构成犯罪的"⟩
theorem rule_fc8eb89f6135_46 (x : Evidence) :
    review check_fc8eb89f6135_46 x = .criminal ↔ supported check_fc8eb89f6135_46 x :=
  supported_iff check_fc8eb89f6135_46 x
example : tests check_fc8eb89f6135_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc8eb89f6135_47 : Rule := ⟨"fc8eb89f6135_47", .criminal, "构成犯罪的"⟩
theorem rule_fc8eb89f6135_47 (x : Evidence) :
    review check_fc8eb89f6135_47 x = .criminal ↔ supported check_fc8eb89f6135_47 x :=
  supported_iff check_fc8eb89f6135_47 x
example : tests check_fc8eb89f6135_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e288de2f90d_47 : Rule := ⟨"4e288de2f90d_47", .criminal, "构成犯罪的"⟩
theorem rule_4e288de2f90d_47 (x : Evidence) :
    review check_4e288de2f90d_47 x = .criminal ↔ supported check_4e288de2f90d_47 x :=
  supported_iff check_4e288de2f90d_47 x
example : tests check_4e288de2f90d_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4e288de2f90d_48 : Rule := ⟨"4e288de2f90d_48", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4e288de2f90d_48 (x : Evidence) :
    review check_4e288de2f90d_48 x = .follow ↔ supported check_4e288de2f90d_48 x :=
  supported_iff check_4e288de2f90d_48 x
example : tests check_4e288de2f90d_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第二十三条（节选）　对违反本条例的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_7932f6c1a851_23 : Rule := ⟨"7932f6c1a851_23", .administrative, "对违反本条例的行为，法律、行政法规有处罚规定的"⟩
theorem rule_7932f6c1a851_23 (x : Evidence) :
    review check_7932f6c1a851_23 x = .follow ↔ supported check_7932f6c1a851_23 x :=
  supported_iff check_7932f6c1a851_23 x
example : tests check_7932f6c1a851_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17f09cc88a5e_57 : Rule := ⟨"17f09cc88a5e_57", .criminal, "构成犯罪的"⟩
theorem rule_17f09cc88a5e_57 (x : Evidence) :
    review check_17f09cc88a5e_57 x = .criminal ↔ supported check_17f09cc88a5e_57 x :=
  supported_iff check_17f09cc88a5e_57 x
example : tests check_17f09cc88a5e_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17f09cc88a5e_58 : Rule := ⟨"17f09cc88a5e_58", .criminal, "构成犯罪的"⟩
theorem rule_17f09cc88a5e_58 (x : Evidence) :
    review check_17f09cc88a5e_58 x = .criminal ↔ supported check_17f09cc88a5e_58 x :=
  supported_iff check_17f09cc88a5e_58 x
example : tests check_17f09cc88a5e_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17f09cc88a5e_59 : Rule := ⟨"17f09cc88a5e_59", .criminal, "构成犯罪的"⟩
theorem rule_17f09cc88a5e_59 (x : Evidence) :
    review check_17f09cc88a5e_59 x = .criminal ↔ supported check_17f09cc88a5e_59 x :=
  supported_iff check_17f09cc88a5e_59 x
example : tests check_17f09cc88a5e_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0c30386814eb_48 : Rule := ⟨"0c30386814eb_48", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0c30386814eb_48 (x : Evidence) :
    review check_0c30386814eb_48 x = .follow ↔ supported check_0c30386814eb_48 x :=
  supported_iff check_0c30386814eb_48 x
example : tests check_0c30386814eb_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c30386814eb_49 : Rule := ⟨"0c30386814eb_49", .criminal, "构成犯罪的"⟩
theorem rule_0c30386814eb_49 (x : Evidence) :
    review check_0c30386814eb_49 x = .criminal ↔ supported check_0c30386814eb_49 x :=
  supported_iff check_0c30386814eb_49 x
example : tests check_0c30386814eb_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_0b7b3c3720a4_3 : Rule := ⟨"0b7b3c3720a4_3", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_0b7b3c3720a4_3 (x : Evidence) :
    review check_0b7b3c3720a4_3 x = .follow ↔ supported check_0b7b3c3720a4_3 x :=
  supported_iff check_0b7b3c3720a4_3 x
example : tests check_0b7b3c3720a4_3 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b7b3c3720a4_46 : Rule := ⟨"0b7b3c3720a4_46", .criminal, "构成犯罪的"⟩
theorem rule_0b7b3c3720a4_46 (x : Evidence) :
    review check_0b7b3c3720a4_46 x = .criminal ↔ supported check_0b7b3c3720a4_46 x :=
  supported_iff check_0b7b3c3720a4_46 x
example : tests check_0b7b3c3720a4_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b7b3c3720a4_47 : Rule := ⟨"0b7b3c3720a4_47", .criminal, "构成犯罪的"⟩
theorem rule_0b7b3c3720a4_47 (x : Evidence) :
    review check_0b7b3c3720a4_47 x = .criminal ↔ supported check_0b7b3c3720a4_47 x :=
  supported_iff check_0b7b3c3720a4_47 x
example : tests check_0b7b3c3720a4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1ae4f51926f_76 : Rule := ⟨"e1ae4f51926f_76", .criminal, "构成犯罪的"⟩
theorem rule_e1ae4f51926f_76 (x : Evidence) :
    review check_e1ae4f51926f_76 x = .criminal ↔ supported check_e1ae4f51926f_76 x :=
  supported_iff check_e1ae4f51926f_76 x
example : tests check_e1ae4f51926f_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_56e31841522b_79 : Rule := ⟨"56e31841522b_79", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_56e31841522b_79 (x : Evidence) :
    review check_56e31841522b_79 x = .follow ↔ supported check_56e31841522b_79 x :=
  supported_iff check_56e31841522b_79 x
example : tests check_56e31841522b_79 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56e31841522b_83 : Rule := ⟨"56e31841522b_83", .criminal, "构成犯罪的"⟩
theorem rule_56e31841522b_83 (x : Evidence) :
    review check_56e31841522b_83 x = .criminal ↔ supported check_56e31841522b_83 x :=
  supported_iff check_56e31841522b_83 x
example : tests check_56e31841522b_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第八十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56e31841522b_84 : Rule := ⟨"56e31841522b_84", .criminal, "构成犯罪的"⟩
theorem rule_56e31841522b_84 (x : Evidence) :
    review check_56e31841522b_84 x = .criminal ↔ supported check_56e31841522b_84 x :=
  supported_iff check_56e31841522b_84 x
example : tests check_56e31841522b_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7881c7da7e2e_28 : Rule := ⟨"7881c7da7e2e_28", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7881c7da7e2e_28 (x : Evidence) :
    review check_7881c7da7e2e_28 x = .follow ↔ supported check_7881c7da7e2e_28 x :=
  supported_iff check_7881c7da7e2e_28 x
example : tests check_7881c7da7e2e_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7881c7da7e2e_34 : Rule := ⟨"7881c7da7e2e_34", .criminal, "构成犯罪的"⟩
theorem rule_7881c7da7e2e_34 (x : Evidence) :
    review check_7881c7da7e2e_34 x = .criminal ↔ supported check_7881c7da7e2e_34 x :=
  supported_iff check_7881c7da7e2e_34 x
example : tests check_7881c7da7e2e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_911b9463b56c_40 : Rule := ⟨"911b9463b56c_40", .criminal, "构成犯罪的"⟩
theorem rule_911b9463b56c_40 (x : Evidence) :
    review check_911b9463b56c_40 x = .criminal ↔ supported check_911b9463b56c_40 x :=
  supported_iff check_911b9463b56c_40 x
example : tests check_911b9463b56c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b293e4f4efd_41 : Rule := ⟨"6b293e4f4efd_41", .criminal, "构成犯罪的"⟩
theorem rule_6b293e4f4efd_41 (x : Evidence) :
    review check_6b293e4f4efd_41 x = .criminal ↔ supported check_6b293e4f4efd_41 x :=
  supported_iff check_6b293e4f4efd_41 x
example : tests check_6b293e4f4efd_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65d92ce3a959_39 : Rule := ⟨"65d92ce3a959_39", .criminal, "构成犯罪的"⟩
theorem rule_65d92ce3a959_39 (x : Evidence) :
    review check_65d92ce3a959_39 x = .criminal ↔ supported check_65d92ce3a959_39 x :=
  supported_iff check_65d92ce3a959_39 x
example : tests check_65d92ce3a959_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10687ce7411d_30 : Rule := ⟨"10687ce7411d_30", .criminal, "构成犯罪的"⟩
theorem rule_10687ce7411d_30 (x : Evidence) :
    review check_10687ce7411d_30 x = .criminal ↔ supported check_10687ce7411d_30 x :=
  supported_iff check_10687ce7411d_30 x
example : tests check_10687ce7411d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10687ce7411d_31 : Rule := ⟨"10687ce7411d_31", .criminal, "构成犯罪的"⟩
theorem rule_10687ce7411d_31 (x : Evidence) :
    review check_10687ce7411d_31 x = .criminal ↔ supported check_10687ce7411d_31 x :=
  supported_iff check_10687ce7411d_31 x
example : tests check_10687ce7411d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第五十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_712c51b3bf79_59 : Rule := ⟨"712c51b3bf79_59", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_712c51b3bf79_59 (x : Evidence) :
    review check_712c51b3bf79_59 x = .follow ↔ supported check_712c51b3bf79_59 x :=
  supported_iff check_712c51b3bf79_59 x
example : tests check_712c51b3bf79_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1053381eeca_53 : Rule := ⟨"d1053381eeca_53", .criminal, "构成犯罪的"⟩
theorem rule_d1053381eeca_53 (x : Evidence) :
    review check_d1053381eeca_53 x = .criminal ↔ supported check_d1053381eeca_53 x :=
  supported_iff check_d1053381eeca_53 x
example : tests check_d1053381eeca_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd0e0ea9d2b9_27 : Rule := ⟨"bd0e0ea9d2b9_27", .criminal, "构成犯罪的"⟩
theorem rule_bd0e0ea9d2b9_27 (x : Evidence) :
    review check_bd0e0ea9d2b9_27 x = .criminal ↔ supported check_bd0e0ea9d2b9_27 x :=
  supported_iff check_bd0e0ea9d2b9_27 x
example : tests check_bd0e0ea9d2b9_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd0e0ea9d2b9_28 : Rule := ⟨"bd0e0ea9d2b9_28", .criminal, "构成犯罪的"⟩
theorem rule_bd0e0ea9d2b9_28 (x : Evidence) :
    review check_bd0e0ea9d2b9_28 x = .criminal ↔ supported check_bd0e0ea9d2b9_28 x :=
  supported_iff check_bd0e0ea9d2b9_28 x
example : tests check_bd0e0ea9d2b9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd0e0ea9d2b9_29 : Rule := ⟨"bd0e0ea9d2b9_29", .criminal, "构成犯罪的"⟩
theorem rule_bd0e0ea9d2b9_29 (x : Evidence) :
    review check_bd0e0ea9d2b9_29 x = .criminal ↔ supported check_bd0e0ea9d2b9_29 x :=
  supported_iff check_bd0e0ea9d2b9_29 x
example : tests check_bd0e0ea9d2b9_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd0e0ea9d2b9_30 : Rule := ⟨"bd0e0ea9d2b9_30", .criminal, "构成犯罪的"⟩
theorem rule_bd0e0ea9d2b9_30 (x : Evidence) :
    review check_bd0e0ea9d2b9_30 x = .criminal ↔ supported check_bd0e0ea9d2b9_30 x :=
  supported_iff check_bd0e0ea9d2b9_30 x
example : tests check_bd0e0ea9d2b9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_59d375b99fa9_46 : Rule := ⟨"59d375b99fa9_46", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_59d375b99fa9_46 (x : Evidence) :
    review check_59d375b99fa9_46 x = .follow ↔ supported check_59d375b99fa9_46 x :=
  supported_iff check_59d375b99fa9_46 x
example : tests check_59d375b99fa9_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_59d375b99fa9_57 : Rule := ⟨"59d375b99fa9_57", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_59d375b99fa9_57 (x : Evidence) :
    review check_59d375b99fa9_57 x = .follow ↔ supported check_59d375b99fa9_57 x :=
  supported_iff check_59d375b99fa9_57 x
example : tests check_59d375b99fa9_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第六十二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_59d375b99fa9_62 : Rule := ⟨"59d375b99fa9_62", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_59d375b99fa9_62 (x : Evidence) :
    review check_59d375b99fa9_62 x = .follow ↔ supported check_59d375b99fa9_62 x :=
  supported_iff check_59d375b99fa9_62 x
example : tests check_59d375b99fa9_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1328765c49c7_48 : Rule := ⟨"1328765c49c7_48", .criminal, "构成犯罪的"⟩
theorem rule_1328765c49c7_48 (x : Evidence) :
    review check_1328765c49c7_48 x = .criminal ↔ supported check_1328765c49c7_48 x :=
  supported_iff check_1328765c49c7_48 x
example : tests check_1328765c49c7_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8878110c6bcf_53 : Rule := ⟨"8878110c6bcf_53", .criminal, "构成犯罪的"⟩
theorem rule_8878110c6bcf_53 (x : Evidence) :
    review check_8878110c6bcf_53 x = .criminal ↔ supported check_8878110c6bcf_53 x :=
  supported_iff check_8878110c6bcf_53 x
example : tests check_8878110c6bcf_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8878110c6bcf_59 : Rule := ⟨"8878110c6bcf_59", .criminal, "构成犯罪的"⟩
theorem rule_8878110c6bcf_59 (x : Evidence) :
    review check_8878110c6bcf_59 x = .criminal ↔ supported check_8878110c6bcf_59 x :=
  supported_iff check_8878110c6bcf_59 x
example : tests check_8878110c6bcf_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第六十九条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_270edf5e71bd_69 : Rule := ⟨"270edf5e71bd_69", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_270edf5e71bd_69 (x : Evidence) :
    review check_270edf5e71bd_69 x = .follow ↔ supported check_270edf5e71bd_69 x :=
  supported_iff check_270edf5e71bd_69 x
example : tests check_270edf5e71bd_69 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d761491b5_60 : Rule := ⟨"140d761491b5_60", .criminal, "构成犯罪的"⟩
theorem rule_140d761491b5_60 (x : Evidence) :
    review check_140d761491b5_60 x = .criminal ↔ supported check_140d761491b5_60 x :=
  supported_iff check_140d761491b5_60 x
example : tests check_140d761491b5_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d761491b5_62 : Rule := ⟨"140d761491b5_62", .criminal, "构成犯罪的"⟩
theorem rule_140d761491b5_62 (x : Evidence) :
    review check_140d761491b5_62 x = .criminal ↔ supported check_140d761491b5_62 x :=
  supported_iff check_140d761491b5_62 x
example : tests check_140d761491b5_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d761491b5_63 : Rule := ⟨"140d761491b5_63", .criminal, "构成犯罪的"⟩
theorem rule_140d761491b5_63 (x : Evidence) :
    review check_140d761491b5_63 x = .criminal ↔ supported check_140d761491b5_63 x :=
  supported_iff check_140d761491b5_63 x
example : tests check_140d761491b5_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d761491b5_65 : Rule := ⟨"140d761491b5_65", .criminal, "构成犯罪的"⟩
theorem rule_140d761491b5_65 (x : Evidence) :
    review check_140d761491b5_65 x = .criminal ↔ supported check_140d761491b5_65 x :=
  supported_iff check_140d761491b5_65 x
example : tests check_140d761491b5_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_920ea95cbe14_25 : Rule := ⟨"920ea95cbe14_25", .criminal, "构成犯罪的"⟩
theorem rule_920ea95cbe14_25 (x : Evidence) :
    review check_920ea95cbe14_25 x = .criminal ↔ supported check_920ea95cbe14_25 x :=
  supported_iff check_920ea95cbe14_25 x
example : tests check_920ea95cbe14_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_920ea95cbe14_26 : Rule := ⟨"920ea95cbe14_26", .criminal, "构成犯罪的"⟩
theorem rule_920ea95cbe14_26 (x : Evidence) :
    review check_920ea95cbe14_26 x = .criminal ↔ supported check_920ea95cbe14_26 x :=
  supported_iff check_920ea95cbe14_26 x
example : tests check_920ea95cbe14_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2890a8c09f0c_43 : Rule := ⟨"2890a8c09f0c_43", .criminal, "构成犯罪的"⟩
theorem rule_2890a8c09f0c_43 (x : Evidence) :
    review check_2890a8c09f0c_43 x = .criminal ↔ supported check_2890a8c09f0c_43 x :=
  supported_iff check_2890a8c09f0c_43 x
example : tests check_2890a8c09f0c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd8c7fba045f_53 : Rule := ⟨"dd8c7fba045f_53", .criminal, "构成犯罪的"⟩
theorem rule_dd8c7fba045f_53 (x : Evidence) :
    review check_dd8c7fba045f_53 x = .criminal ↔ supported check_dd8c7fba045f_53 x :=
  supported_iff check_dd8c7fba045f_53 x
example : tests check_dd8c7fba045f_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_563c5e062326_19 : Rule := ⟨"563c5e062326_19", .criminal, "构成犯罪的"⟩
theorem rule_563c5e062326_19 (x : Evidence) :
    review check_563c5e062326_19 x = .criminal ↔ supported check_563c5e062326_19 x :=
  supported_iff check_563c5e062326_19 x
example : tests check_563c5e062326_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e55bd150b552_34 : Rule := ⟨"e55bd150b552_34", .criminal, "构成犯罪的"⟩
theorem rule_e55bd150b552_34 (x : Evidence) :
    review check_e55bd150b552_34 x = .criminal ↔ supported check_e55bd150b552_34 x :=
  supported_iff check_e55bd150b552_34 x
example : tests check_e55bd150b552_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_84326c0042c0_46 : Rule := ⟨"84326c0042c0_46", .judicial, "构成犯罪的"⟩
theorem rule_84326c0042c0_46 (x : Evidence) :
    review check_84326c0042c0_46 x = .judicial ↔ supported check_84326c0042c0_46 x :=
  supported_iff check_84326c0042c0_46 x
example : tests check_84326c0042c0_46 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8fa0cd95c18d_2 : Rule := ⟨"8fa0cd95c18d_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_8fa0cd95c18d_2 (x : Evidence) :
    review check_8fa0cd95c18d_2 x = .follow ↔ supported check_8fa0cd95c18d_2 x :=
  supported_iff check_8fa0cd95c18d_2 x
example : tests check_8fa0cd95c18d_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fa0cd95c18d_47 : Rule := ⟨"8fa0cd95c18d_47", .criminal, "构成犯罪的"⟩
theorem rule_8fa0cd95c18d_47 (x : Evidence) :
    review check_8fa0cd95c18d_47 x = .criminal ↔ supported check_8fa0cd95c18d_47 x :=
  supported_iff check_8fa0cd95c18d_47 x
example : tests check_8fa0cd95c18d_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fa0cd95c18d_50 : Rule := ⟨"8fa0cd95c18d_50", .criminal, "构成犯罪的"⟩
theorem rule_8fa0cd95c18d_50 (x : Evidence) :
    review check_8fa0cd95c18d_50 x = .criminal ↔ supported check_8fa0cd95c18d_50 x :=
  supported_iff check_8fa0cd95c18d_50 x
example : tests check_8fa0cd95c18d_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第七十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b3896a6eb331_79 : Rule := ⟨"b3896a6eb331_79", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b3896a6eb331_79 (x : Evidence) :
    review check_b3896a6eb331_79 x = .follow ↔ supported check_b3896a6eb331_79 x :=
  supported_iff check_b3896a6eb331_79 x
example : tests check_b3896a6eb331_79 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ab3ca9b6267_78 : Rule := ⟨"9ab3ca9b6267_78", .criminal, "构成犯罪的"⟩
theorem rule_9ab3ca9b6267_78 (x : Evidence) :
    review check_9ab3ca9b6267_78 x = .criminal ↔ supported check_9ab3ca9b6267_78 x :=
  supported_iff check_9ab3ca9b6267_78 x
example : tests check_9ab3ca9b6267_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第八十条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_9ab3ca9b6267_80 : Rule := ⟨"9ab3ca9b6267_80", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_9ab3ca9b6267_80 (x : Evidence) :
    review check_9ab3ca9b6267_80 x = .follow ↔ supported check_9ab3ca9b6267_80 x :=
  supported_iff check_9ab3ca9b6267_80 x
example : tests check_9ab3ca9b6267_80 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a2b1f5bf235_77 : Rule := ⟨"0a2b1f5bf235_77", .criminal, "构成犯罪的"⟩
theorem rule_0a2b1f5bf235_77 (x : Evidence) :
    review check_0a2b1f5bf235_77 x = .criminal ↔ supported check_0a2b1f5bf235_77 x :=
  supported_iff check_0a2b1f5bf235_77 x
example : tests check_0a2b1f5bf235_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3aa230e66e8c_51 : Rule := ⟨"3aa230e66e8c_51", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3aa230e66e8c_51 (x : Evidence) :
    review check_3aa230e66e8c_51 x = .follow ↔ supported check_3aa230e66e8c_51 x :=
  supported_iff check_3aa230e66e8c_51 x
example : tests check_3aa230e66e8c_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fb58d434371f_36 : Rule := ⟨"fb58d434371f_36", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fb58d434371f_36 (x : Evidence) :
    review check_fb58d434371f_36 x = .follow ↔ supported check_fb58d434371f_36 x :=
  supported_iff check_fb58d434371f_36 x
example : tests check_fb58d434371f_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb58d434371f_38 : Rule := ⟨"fb58d434371f_38", .criminal, "构成犯罪的"⟩
theorem rule_fb58d434371f_38 (x : Evidence) :
    review check_fb58d434371f_38 x = .criminal ↔ supported check_fb58d434371f_38 x :=
  supported_iff check_fb58d434371f_38 x
example : tests check_fb58d434371f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1b8ff1eb0d5_29 : Rule := ⟨"d1b8ff1eb0d5_29", .criminal, "构成犯罪的"⟩
theorem rule_d1b8ff1eb0d5_29 (x : Evidence) :
    review check_d1b8ff1eb0d5_29 x = .criminal ↔ supported check_d1b8ff1eb0d5_29 x :=
  supported_iff check_d1b8ff1eb0d5_29 x
example : tests check_d1b8ff1eb0d5_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76758f2bcbd7_63 : Rule := ⟨"76758f2bcbd7_63", .criminal, "构成犯罪的"⟩
theorem rule_76758f2bcbd7_63 (x : Evidence) :
    review check_76758f2bcbd7_63 x = .criminal ↔ supported check_76758f2bcbd7_63 x :=
  supported_iff check_76758f2bcbd7_63 x
example : tests check_76758f2bcbd7_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_447d787a3cf1_49 : Rule := ⟨"447d787a3cf1_49", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_447d787a3cf1_49 (x : Evidence) :
    review check_447d787a3cf1_49 x = .follow ↔ supported check_447d787a3cf1_49 x :=
  supported_iff check_447d787a3cf1_49 x
example : tests check_447d787a3cf1_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_447d787a3cf1_52 : Rule := ⟨"447d787a3cf1_52", .criminal, "构成犯罪的"⟩
theorem rule_447d787a3cf1_52 (x : Evidence) :
    review check_447d787a3cf1_52 x = .criminal ↔ supported check_447d787a3cf1_52 x :=
  supported_iff check_447d787a3cf1_52 x
example : tests check_447d787a3cf1_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第六十一条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_1761c1f1f33c_61 : Rule := ⟨"1761c1f1f33c_61", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_1761c1f1f33c_61 (x : Evidence) :
    review check_1761c1f1f33c_61 x = .follow ↔ supported check_1761c1f1f33c_61 x :=
  supported_iff check_1761c1f1f33c_61 x
example : tests check_1761c1f1f33c_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1761c1f1f33c_66 : Rule := ⟨"1761c1f1f33c_66", .criminal, "构成犯罪的"⟩
theorem rule_1761c1f1f33c_66 (x : Evidence) :
    review check_1761c1f1f33c_66 x = .criminal ↔ supported check_1761c1f1f33c_66 x :=
  supported_iff check_1761c1f1f33c_66 x
example : tests check_1761c1f1f33c_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1761c1f1f33c_67 : Rule := ⟨"1761c1f1f33c_67", .criminal, "构成犯罪的"⟩
theorem rule_1761c1f1f33c_67 (x : Evidence) :
    review check_1761c1f1f33c_67 x = .criminal ↔ supported check_1761c1f1f33c_67 x :=
  supported_iff check_1761c1f1f33c_67 x
example : tests check_1761c1f1f33c_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1761c1f1f33c_68 : Rule := ⟨"1761c1f1f33c_68", .criminal, "构成犯罪的"⟩
theorem rule_1761c1f1f33c_68 (x : Evidence) :
    review check_1761c1f1f33c_68 x = .criminal ↔ supported check_1761c1f1f33c_68 x :=
  supported_iff check_1761c1f1f33c_68 x
example : tests check_1761c1f1f33c_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f9de4c4238f_43 : Rule := ⟨"6f9de4c4238f_43", .criminal, "构成犯罪的"⟩
theorem rule_6f9de4c4238f_43 (x : Evidence) :
    review check_6f9de4c4238f_43 x = .criminal ↔ supported check_6f9de4c4238f_43 x :=
  supported_iff check_6f9de4c4238f_43 x
example : tests check_6f9de4c4238f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_cbe0ac9e59a3_55 : Rule := ⟨"cbe0ac9e59a3_55", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_cbe0ac9e59a3_55 (x : Evidence) :
    review check_cbe0ac9e59a3_55 x = .follow ↔ supported check_cbe0ac9e59a3_55 x :=
  supported_iff check_cbe0ac9e59a3_55 x
example : tests check_cbe0ac9e59a3_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_34af40edb745_37 : Rule := ⟨"34af40edb745_37", .judicial, "构成犯罪的"⟩
theorem rule_34af40edb745_37 (x : Evidence) :
    review check_34af40edb745_37 x = .judicial ↔ supported check_34af40edb745_37 x :=
  supported_iff check_34af40edb745_37 x
example : tests check_34af40edb745_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_34af40edb745_38 : Rule := ⟨"34af40edb745_38", .judicial, "构成犯罪的"⟩
theorem rule_34af40edb745_38 (x : Evidence) :
    review check_34af40edb745_38 x = .judicial ↔ supported check_34af40edb745_38 x :=
  supported_iff check_34af40edb745_38 x
example : tests check_34af40edb745_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第七十三条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_30fd59594ff7_73 : Rule := ⟨"30fd59594ff7_73", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_30fd59594ff7_73 (x : Evidence) :
    review check_30fd59594ff7_73 x = .follow ↔ supported check_30fd59594ff7_73 x :=
  supported_iff check_30fd59594ff7_73 x
example : tests check_30fd59594ff7_73 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5c26ac4078e_63 : Rule := ⟨"f5c26ac4078e_63", .criminal, "构成犯罪的"⟩
theorem rule_f5c26ac4078e_63 (x : Evidence) :
    review check_f5c26ac4078e_63 x = .criminal ↔ supported check_f5c26ac4078e_63 x :=
  supported_iff check_f5c26ac4078e_63 x
example : tests check_f5c26ac4078e_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_7cb34833cf75_26 : Rule := ⟨"7cb34833cf75_26", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_7cb34833cf75_26 (x : Evidence) :
    review check_7cb34833cf75_26 x = .follow ↔ supported check_7cb34833cf75_26 x :=
  supported_iff check_7cb34833cf75_26 x
example : tests check_7cb34833cf75_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cb34833cf75_37 : Rule := ⟨"7cb34833cf75_37", .criminal, "构成犯罪的"⟩
theorem rule_7cb34833cf75_37 (x : Evidence) :
    review check_7cb34833cf75_37 x = .criminal ↔ supported check_7cb34833cf75_37 x :=
  supported_iff check_7cb34833cf75_37 x
example : tests check_7cb34833cf75_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e4bcff4c1f2_45 : Rule := ⟨"2e4bcff4c1f2_45", .criminal, "构成犯罪的"⟩
theorem rule_2e4bcff4c1f2_45 (x : Evidence) :
    review check_2e4bcff4c1f2_45 x = .criminal ↔ supported check_2e4bcff4c1f2_45 x :=
  supported_iff check_2e4bcff4c1f2_45 x
example : tests check_2e4bcff4c1f2_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e4bcff4c1f2_48 : Rule := ⟨"2e4bcff4c1f2_48", .criminal, "构成犯罪的"⟩
theorem rule_2e4bcff4c1f2_48 (x : Evidence) :
    review check_2e4bcff4c1f2_48 x = .criminal ↔ supported check_2e4bcff4c1f2_48 x :=
  supported_iff check_2e4bcff4c1f2_48 x
example : tests check_2e4bcff4c1f2_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d09616cdb5f5_64 : Rule := ⟨"d09616cdb5f5_64", .criminal, "构成犯罪的"⟩
theorem rule_d09616cdb5f5_64 (x : Evidence) :
    review check_d09616cdb5f5_64 x = .criminal ↔ supported check_d09616cdb5f5_64 x :=
  supported_iff check_d09616cdb5f5_64 x
example : tests check_d09616cdb5f5_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第六十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_003a0d56f5bc_66 : Rule := ⟨"003a0d56f5bc_66", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_003a0d56f5bc_66 (x : Evidence) :
    review check_003a0d56f5bc_66 x = .follow ↔ supported check_003a0d56f5bc_66 x :=
  supported_iff check_003a0d56f5bc_66 x
example : tests check_003a0d56f5bc_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_003a0d56f5bc_67 : Rule := ⟨"003a0d56f5bc_67", .criminal, "构成犯罪的"⟩
theorem rule_003a0d56f5bc_67 (x : Evidence) :
    review check_003a0d56f5bc_67 x = .criminal ↔ supported check_003a0d56f5bc_67 x :=
  supported_iff check_003a0d56f5bc_67 x
example : tests check_003a0d56f5bc_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35d9f85b351c_64 : Rule := ⟨"35d9f85b351c_64", .criminal, "构成犯罪的"⟩
theorem rule_35d9f85b351c_64 (x : Evidence) :
    review check_35d9f85b351c_64 x = .criminal ↔ supported check_35d9f85b351c_64 x :=
  supported_iff check_35d9f85b351c_64 x
example : tests check_35d9f85b351c_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35d9f85b351c_68 : Rule := ⟨"35d9f85b351c_68", .criminal, "构成犯罪的"⟩
theorem rule_35d9f85b351c_68 (x : Evidence) :
    review check_35d9f85b351c_68 x = .criminal ↔ supported check_35d9f85b351c_68 x :=
  supported_iff check_35d9f85b351c_68 x
example : tests check_35d9f85b351c_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8eb20f487d2_52 : Rule := ⟨"d8eb20f487d2_52", .criminal, "构成犯罪的"⟩
theorem rule_d8eb20f487d2_52 (x : Evidence) :
    review check_d8eb20f487d2_52 x = .criminal ↔ supported check_d8eb20f487d2_52 x :=
  supported_iff check_d8eb20f487d2_52 x
example : tests check_d8eb20f487d2_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca67efd60384_41 : Rule := ⟨"ca67efd60384_41", .criminal, "构成犯罪的"⟩
theorem rule_ca67efd60384_41 (x : Evidence) :
    review check_ca67efd60384_41 x = .criminal ↔ supported check_ca67efd60384_41 x :=
  supported_iff check_ca67efd60384_41 x
example : tests check_ca67efd60384_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25d9b6c42f86_33 : Rule := ⟨"25d9b6c42f86_33", .criminal, "构成犯罪的"⟩
theorem rule_25d9b6c42f86_33 (x : Evidence) :
    review check_25d9b6c42f86_33 x = .criminal ↔ supported check_25d9b6c42f86_33 x :=
  supported_iff check_25d9b6c42f86_33 x
example : tests check_25d9b6c42f86_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第二十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_19eec91bc319_20 : Rule := ⟨"19eec91bc319_20", .regulations, "法律、法规另有规定的"⟩
theorem rule_19eec91bc319_20 (x : Evidence) :
    review check_19eec91bc319_20 x = .follow ↔ supported check_19eec91bc319_20 x :=
  supported_iff check_19eec91bc319_20 x
example : tests check_19eec91bc319_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c677d2a6b44_43 : Rule := ⟨"7c677d2a6b44_43", .criminal, "构成犯罪的"⟩
theorem rule_7c677d2a6b44_43 (x : Evidence) :
    review check_7c677d2a6b44_43 x = .criminal ↔ supported check_7c677d2a6b44_43 x :=
  supported_iff check_7c677d2a6b44_43 x
example : tests check_7c677d2a6b44_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十四条（节选）　对违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_00d744c7fbe9_34 : Rule := ⟨"00d744c7fbe9_34", .regulations, "对违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_00d744c7fbe9_34 (x : Evidence) :
    review check_00d744c7fbe9_34 x = .follow ↔ supported check_00d744c7fbe9_34 x :=
  supported_iff check_00d744c7fbe9_34 x
example : tests check_00d744c7fbe9_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00d744c7fbe9_35 : Rule := ⟨"00d744c7fbe9_35", .criminal, "构成犯罪的"⟩
theorem rule_00d744c7fbe9_35 (x : Evidence) :
    review check_00d744c7fbe9_35 x = .criminal ↔ supported check_00d744c7fbe9_35 x :=
  supported_iff check_00d744c7fbe9_35 x
example : tests check_00d744c7fbe9_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00d744c7fbe9_36 : Rule := ⟨"00d744c7fbe9_36", .criminal, "构成犯罪的"⟩
theorem rule_00d744c7fbe9_36 (x : Evidence) :
    review check_00d744c7fbe9_36 x = .criminal ↔ supported check_00d744c7fbe9_36 x :=
  supported_iff check_00d744c7fbe9_36 x
example : tests check_00d744c7fbe9_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74545fd0383b_45 : Rule := ⟨"74545fd0383b_45", .criminal, "构成犯罪的"⟩
theorem rule_74545fd0383b_45 (x : Evidence) :
    review check_74545fd0383b_45 x = .criminal ↔ supported check_74545fd0383b_45 x :=
  supported_iff check_74545fd0383b_45 x
example : tests check_74545fd0383b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6974c5038d16_39 : Rule := ⟨"6974c5038d16_39", .criminal, "构成犯罪的"⟩
theorem rule_6974c5038d16_39 (x : Evidence) :
    review check_6974c5038d16_39 x = .criminal ↔ supported check_6974c5038d16_39 x :=
  supported_iff check_6974c5038d16_39 x
example : tests check_6974c5038d16_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_496d2491ef89_85 : Rule := ⟨"496d2491ef89_85", .criminal, "构成犯罪的"⟩
theorem rule_496d2491ef89_85 (x : Evidence) :
    review check_496d2491ef89_85 x = .criminal ↔ supported check_496d2491ef89_85 x :=
  supported_iff check_496d2491ef89_85 x
example : tests check_496d2491ef89_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_496d2491ef89_89 : Rule := ⟨"496d2491ef89_89", .criminal, "构成犯罪的"⟩
theorem rule_496d2491ef89_89 (x : Evidence) :
    review check_496d2491ef89_89 x = .criminal ↔ supported check_496d2491ef89_89 x :=
  supported_iff check_496d2491ef89_89 x
example : tests check_496d2491ef89_89 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ceba6c05c3d_29 : Rule := ⟨"9ceba6c05c3d_29", .criminal, "构成犯罪的"⟩
theorem rule_9ceba6c05c3d_29 (x : Evidence) :
    review check_9ceba6c05c3d_29 x = .criminal ↔ supported check_9ceba6c05c3d_29 x :=
  supported_iff check_9ceba6c05c3d_29 x
example : tests check_9ceba6c05c3d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48cf6f57df5d_61 : Rule := ⟨"48cf6f57df5d_61", .criminal, "构成犯罪的"⟩
theorem rule_48cf6f57df5d_61 (x : Evidence) :
    review check_48cf6f57df5d_61 x = .criminal ↔ supported check_48cf6f57df5d_61 x :=
  supported_iff check_48cf6f57df5d_61 x
example : tests check_48cf6f57df5d_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_5d84512d94fc_42 : Rule := ⟨"5d84512d94fc_42", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_5d84512d94fc_42 (x : Evidence) :
    review check_5d84512d94fc_42 x = .follow ↔ supported check_5d84512d94fc_42 x :=
  supported_iff check_5d84512d94fc_42 x
example : tests check_5d84512d94fc_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d84512d94fc_52 : Rule := ⟨"5d84512d94fc_52", .criminal, "构成犯罪的"⟩
theorem rule_5d84512d94fc_52 (x : Evidence) :
    review check_5d84512d94fc_52 x = .criminal ↔ supported check_5d84512d94fc_52 x :=
  supported_iff check_5d84512d94fc_52 x
example : tests check_5d84512d94fc_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第五十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1c8035c2d78a_53 : Rule := ⟨"1c8035c2d78a_53", .judicial, "构成犯罪的"⟩
theorem rule_1c8035c2d78a_53 (x : Evidence) :
    review check_1c8035c2d78a_53 x = .judicial ↔ supported check_1c8035c2d78a_53 x :=
  supported_iff check_1c8035c2d78a_53 x
example : tests check_1c8035c2d78a_53 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第二十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_53d5586fa099_27 : Rule := ⟨"53d5586fa099_27", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_53d5586fa099_27 (x : Evidence) :
    review check_53d5586fa099_27 x = .follow ↔ supported check_53d5586fa099_27 x :=
  supported_iff check_53d5586fa099_27 x
example : tests check_53d5586fa099_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3de8dab7a2d_53 : Rule := ⟨"e3de8dab7a2d_53", .criminal, "构成犯罪的"⟩
theorem rule_e3de8dab7a2d_53 (x : Evidence) :
    review check_e3de8dab7a2d_53 x = .criminal ↔ supported check_e3de8dab7a2d_53 x :=
  supported_iff check_e3de8dab7a2d_53 x
example : tests check_e3de8dab7a2d_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_1baaeea07f40_46 : Rule := ⟨"1baaeea07f40_46", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_1baaeea07f40_46 (x : Evidence) :
    review check_1baaeea07f40_46 x = .follow ↔ supported check_1baaeea07f40_46 x :=
  supported_iff check_1baaeea07f40_46 x
example : tests check_1baaeea07f40_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afb0a8326d07_28 : Rule := ⟨"afb0a8326d07_28", .criminal, "构成犯罪的"⟩
theorem rule_afb0a8326d07_28 (x : Evidence) :
    review check_afb0a8326d07_28 x = .criminal ↔ supported check_afb0a8326d07_28 x :=
  supported_iff check_afb0a8326d07_28 x
example : tests check_afb0a8326d07_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第七十二条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_1f012bf1d8d5_72 : Rule := ⟨"1f012bf1d8d5_72", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_1f012bf1d8d5_72 (x : Evidence) :
    review check_1f012bf1d8d5_72 x = .follow ↔ supported check_1f012bf1d8d5_72 x :=
  supported_iff check_1f012bf1d8d5_72 x
example : tests check_1f012bf1d8d5_72 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f012bf1d8d5_78 : Rule := ⟨"1f012bf1d8d5_78", .criminal, "构成犯罪的"⟩
theorem rule_1f012bf1d8d5_78 (x : Evidence) :
    review check_1f012bf1d8d5_78 x = .criminal ↔ supported check_1f012bf1d8d5_78 x :=
  supported_iff check_1f012bf1d8d5_78 x
example : tests check_1f012bf1d8d5_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0f37e75dc86_24 : Rule := ⟨"a0f37e75dc86_24", .criminal, "构成犯罪的"⟩
theorem rule_a0f37e75dc86_24 (x : Evidence) :
    review check_a0f37e75dc86_24 x = .criminal ↔ supported check_a0f37e75dc86_24 x :=
  supported_iff check_a0f37e75dc86_24 x
example : tests check_a0f37e75dc86_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fe930c4113d_51 : Rule := ⟨"1fe930c4113d_51", .criminal, "构成犯罪的"⟩
theorem rule_1fe930c4113d_51 (x : Evidence) :
    review check_1fe930c4113d_51 x = .criminal ↔ supported check_1fe930c4113d_51 x :=
  supported_iff check_1fe930c4113d_51 x
example : tests check_1fe930c4113d_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_762e8b9b192b_36 : Rule := ⟨"762e8b9b192b_36", .criminal, "构成犯罪的"⟩
theorem rule_762e8b9b192b_36 (x : Evidence) :
    review check_762e8b9b192b_36 x = .criminal ↔ supported check_762e8b9b192b_36 x :=
  supported_iff check_762e8b9b192b_36 x
example : tests check_762e8b9b192b_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第七十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6b8312be9606_75 : Rule := ⟨"6b8312be9606_75", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6b8312be9606_75 (x : Evidence) :
    review check_6b8312be9606_75 x = .follow ↔ supported check_6b8312be9606_75 x :=
  supported_iff check_6b8312be9606_75 x
example : tests check_6b8312be9606_75 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b8312be9606_78 : Rule := ⟨"6b8312be9606_78", .criminal, "构成犯罪的"⟩
theorem rule_6b8312be9606_78 (x : Evidence) :
    review check_6b8312be9606_78 x = .criminal ↔ supported check_6b8312be9606_78 x :=
  supported_iff check_6b8312be9606_78 x
example : tests check_6b8312be9606_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十八条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_42e7901bd425_38 : Rule := ⟨"42e7901bd425_38", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_42e7901bd425_38 (x : Evidence) :
    review check_42e7901bd425_38 x = .follow ↔ supported check_42e7901bd425_38 x :=
  supported_iff check_42e7901bd425_38 x
example : tests check_42e7901bd425_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42e7901bd425_41 : Rule := ⟨"42e7901bd425_41", .criminal, "构成犯罪的"⟩
theorem rule_42e7901bd425_41 (x : Evidence) :
    review check_42e7901bd425_41 x = .criminal ↔ supported check_42e7901bd425_41 x :=
  supported_iff check_42e7901bd425_41 x
example : tests check_42e7901bd425_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_744ed1c0d3b9_74 : Rule := ⟨"744ed1c0d3b9_74", .criminal, "构成犯罪的"⟩
theorem rule_744ed1c0d3b9_74 (x : Evidence) :
    review check_744ed1c0d3b9_74 x = .criminal ↔ supported check_744ed1c0d3b9_74 x :=
  supported_iff check_744ed1c0d3b9_74 x
example : tests check_744ed1c0d3b9_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e2af60b177f9_37 : Rule := ⟨"e2af60b177f9_37", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e2af60b177f9_37 (x : Evidence) :
    review check_e2af60b177f9_37 x = .follow ↔ supported check_e2af60b177f9_37 x :=
  supported_iff check_e2af60b177f9_37 x
example : tests check_e2af60b177f9_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2af60b177f9_43 : Rule := ⟨"e2af60b177f9_43", .criminal, "构成犯罪的"⟩
theorem rule_e2af60b177f9_43 (x : Evidence) :
    review check_e2af60b177f9_43 x = .criminal ↔ supported check_e2af60b177f9_43 x :=
  supported_iff check_e2af60b177f9_43 x
example : tests check_e2af60b177f9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46d6ebc11c89_56 : Rule := ⟨"46d6ebc11c89_56", .criminal, "构成犯罪的"⟩
theorem rule_46d6ebc11c89_56 (x : Evidence) :
    review check_46d6ebc11c89_56 x = .criminal ↔ supported check_46d6ebc11c89_56 x :=
  supported_iff check_46d6ebc11c89_56 x
example : tests check_46d6ebc11c89_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46d6ebc11c89_58 : Rule := ⟨"46d6ebc11c89_58", .criminal, "构成犯罪的"⟩
theorem rule_46d6ebc11c89_58 (x : Evidence) :
    review check_46d6ebc11c89_58 x = .criminal ↔ supported check_46d6ebc11c89_58 x :=
  supported_iff check_46d6ebc11c89_58 x
example : tests check_46d6ebc11c89_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46d6ebc11c89_59 : Rule := ⟨"46d6ebc11c89_59", .criminal, "构成犯罪的"⟩
theorem rule_46d6ebc11c89_59 (x : Evidence) :
    review check_46d6ebc11c89_59 x = .criminal ↔ supported check_46d6ebc11c89_59 x :=
  supported_iff check_46d6ebc11c89_59 x
example : tests check_46d6ebc11c89_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64d5cea611c1_50 : Rule := ⟨"64d5cea611c1_50", .criminal, "构成犯罪的"⟩
theorem rule_64d5cea611c1_50 (x : Evidence) :
    review check_64d5cea611c1_50 x = .criminal ↔ supported check_64d5cea611c1_50 x :=
  supported_iff check_64d5cea611c1_50 x
example : tests check_64d5cea611c1_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十八条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_e69e766c658f_58 : Rule := ⟨"e69e766c658f_58", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_e69e766c658f_58 (x : Evidence) :
    review check_e69e766c658f_58 x = .follow ↔ supported check_e69e766c658f_58 x :=
  supported_iff check_e69e766c658f_58 x
example : tests check_e69e766c658f_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e69e766c658f_66 : Rule := ⟨"e69e766c658f_66", .criminal, "构成犯罪的"⟩
theorem rule_e69e766c658f_66 (x : Evidence) :
    review check_e69e766c658f_66 x = .criminal ↔ supported check_e69e766c658f_66 x :=
  supported_iff check_e69e766c658f_66 x
example : tests check_e69e766c658f_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_933d4736365f_38 : Rule := ⟨"933d4736365f_38", .criminal, "构成犯罪的"⟩
theorem rule_933d4736365f_38 (x : Evidence) :
    review check_933d4736365f_38 x = .criminal ↔ supported check_933d4736365f_38 x :=
  supported_iff check_933d4736365f_38 x
example : tests check_933d4736365f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
