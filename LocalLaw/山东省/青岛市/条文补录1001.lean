import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7b60cb15b17_51 : Rule := ⟨"a7b60cb15b17_51", .criminal, "构成犯罪的"⟩
theorem rule_a7b60cb15b17_51 (x : Evidence) :
    review check_a7b60cb15b17_51 x = .criminal ↔ supported check_a7b60cb15b17_51 x :=
  supported_iff check_a7b60cb15b17_51 x
example : tests check_a7b60cb15b17_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_236e3f1c5b66_31 : Rule := ⟨"236e3f1c5b66_31", .criminal, "构成犯罪的"⟩
theorem rule_236e3f1c5b66_31 (x : Evidence) :
    review check_236e3f1c5b66_31 x = .criminal ↔ supported check_236e3f1c5b66_31 x :=
  supported_iff check_236e3f1c5b66_31 x
example : tests check_236e3f1c5b66_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第三十二条（节选）　对违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_236e3f1c5b66_32 : Rule := ⟨"236e3f1c5b66_32", .regulations, "对违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_236e3f1c5b66_32 (x : Evidence) :
    review check_236e3f1c5b66_32 x = .follow ↔ supported check_236e3f1c5b66_32 x :=
  supported_iff check_236e3f1c5b66_32 x
example : tests check_236e3f1c5b66_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第四十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_9ebeece0cf03_40 : Rule := ⟨"9ebeece0cf03_40", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_9ebeece0cf03_40 (x : Evidence) :
    review check_9ebeece0cf03_40 x = .follow ↔ supported check_9ebeece0cf03_40 x :=
  supported_iff check_9ebeece0cf03_40 x
example : tests check_9ebeece0cf03_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ebeece0cf03_60 : Rule := ⟨"9ebeece0cf03_60", .criminal, "构成犯罪的"⟩
theorem rule_9ebeece0cf03_60 (x : Evidence) :
    review check_9ebeece0cf03_60 x = .criminal ↔ supported check_9ebeece0cf03_60 x :=
  supported_iff check_9ebeece0cf03_60 x
example : tests check_9ebeece0cf03_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_709e18a77cb9_66 : Rule := ⟨"709e18a77cb9_66", .criminal, "构成犯罪的"⟩
theorem rule_709e18a77cb9_66 (x : Evidence) :
    review check_709e18a77cb9_66 x = .criminal ↔ supported check_709e18a77cb9_66 x :=
  supported_iff check_709e18a77cb9_66 x
example : tests check_709e18a77cb9_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十七条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定；
法律法规转致
-/
def check_709e18a77cb9_67 : Rule := ⟨"709e18a77cb9_67", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_709e18a77cb9_67 (x : Evidence) :
    review check_709e18a77cb9_67 x = .follow ↔ supported check_709e18a77cb9_67 x :=
  supported_iff check_709e18a77cb9_67 x
example : tests check_709e18a77cb9_67 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b79f90264988_20 : Rule := ⟨"b79f90264988_20", .criminal, "构成犯罪的"⟩
theorem rule_b79f90264988_20 (x : Evidence) :
    review check_b79f90264988_20 x = .criminal ↔ supported check_b79f90264988_20 x :=
  supported_iff check_b79f90264988_20 x
example : tests check_b79f90264988_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee8c890a4a03_48 : Rule := ⟨"ee8c890a4a03_48", .criminal, "构成犯罪的"⟩
theorem rule_ee8c890a4a03_48 (x : Evidence) :
    review check_ee8c890a4a03_48 x = .criminal ↔ supported check_ee8c890a4a03_48 x :=
  supported_iff check_ee8c890a4a03_48 x
example : tests check_ee8c890a4a03_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十八条（节选）　对违反本条例的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fd76a97fb452_48 : Rule := ⟨"fd76a97fb452_48", .regulations, "对违反本条例的行为，法律、法规有处罚规定的"⟩
theorem rule_fd76a97fb452_48 (x : Evidence) :
    review check_fd76a97fb452_48 x = .follow ↔ supported check_fd76a97fb452_48 x :=
  supported_iff check_fd76a97fb452_48 x
example : tests check_fd76a97fb452_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be1e75f810e4_49 : Rule := ⟨"be1e75f810e4_49", .criminal, "构成犯罪的"⟩
theorem rule_be1e75f810e4_49 (x : Evidence) :
    review check_be1e75f810e4_49 x = .criminal ↔ supported check_be1e75f810e4_49 x :=
  supported_iff check_be1e75f810e4_49 x
example : tests check_be1e75f810e4_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a04b8594d5d_17 : Rule := ⟨"1a04b8594d5d_17", .criminal, "构成犯罪的"⟩
theorem rule_1a04b8594d5d_17 (x : Evidence) :
    review check_1a04b8594d5d_17 x = .criminal ↔ supported check_1a04b8594d5d_17 x :=
  supported_iff check_1a04b8594d5d_17 x
example : tests check_1a04b8594d5d_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6334d38d8d0a_34 : Rule := ⟨"6334d38d8d0a_34", .criminal, "构成犯罪的"⟩
theorem rule_6334d38d8d0a_34 (x : Evidence) :
    review check_6334d38d8d0a_34 x = .criminal ↔ supported check_6334d38d8d0a_34 x :=
  supported_iff check_6334d38d8d0a_34 x
example : tests check_6334d38d8d0a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5073362bb07_48 : Rule := ⟨"a5073362bb07_48", .criminal, "构成犯罪的"⟩
theorem rule_a5073362bb07_48 (x : Evidence) :
    review check_a5073362bb07_48 x = .criminal ↔ supported check_a5073362bb07_48 x :=
  supported_iff check_a5073362bb07_48 x
example : tests check_a5073362bb07_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ec6308781b3_38 : Rule := ⟨"6ec6308781b3_38", .criminal, "构成犯罪的"⟩
theorem rule_6ec6308781b3_38 (x : Evidence) :
    review check_6ec6308781b3_38 x = .criminal ↔ supported check_6ec6308781b3_38 x :=
  supported_iff check_6ec6308781b3_38 x
example : tests check_6ec6308781b3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_757790bf5f3e_27 : Rule := ⟨"757790bf5f3e_27", .criminal, "构成犯罪的"⟩
theorem rule_757790bf5f3e_27 (x : Evidence) :
    review check_757790bf5f3e_27 x = .criminal ↔ supported check_757790bf5f3e_27 x :=
  supported_iff check_757790bf5f3e_27 x
example : tests check_757790bf5f3e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_757790bf5f3e_28 : Rule := ⟨"757790bf5f3e_28", .criminal, "构成犯罪的"⟩
theorem rule_757790bf5f3e_28 (x : Evidence) :
    review check_757790bf5f3e_28 x = .criminal ↔ supported check_757790bf5f3e_28 x :=
  supported_iff check_757790bf5f3e_28 x
example : tests check_757790bf5f3e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73108cbece54_54 : Rule := ⟨"73108cbece54_54", .criminal, "构成犯罪的"⟩
theorem rule_73108cbece54_54 (x : Evidence) :
    review check_73108cbece54_54 x = .criminal ↔ supported check_73108cbece54_54 x :=
  supported_iff check_73108cbece54_54 x
example : tests check_73108cbece54_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第五十五条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_73108cbece54_55 : Rule := ⟨"73108cbece54_55", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_73108cbece54_55 (x : Evidence) :
    review check_73108cbece54_55 x = .follow ↔ supported check_73108cbece54_55 x :=
  supported_iff check_73108cbece54_55 x
example : tests check_73108cbece54_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3758a3a7b6e2_38 : Rule := ⟨"3758a3a7b6e2_38", .criminal, "构成犯罪的"⟩
theorem rule_3758a3a7b6e2_38 (x : Evidence) :
    review check_3758a3a7b6e2_38 x = .criminal ↔ supported check_3758a3a7b6e2_38 x :=
  supported_iff check_3758a3a7b6e2_38 x
example : tests check_3758a3a7b6e2_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3758a3a7b6e2_39 : Rule := ⟨"3758a3a7b6e2_39", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_3758a3a7b6e2_39 (x : Evidence) :
    review check_3758a3a7b6e2_39 x = .follow ↔ supported check_3758a3a7b6e2_39 x :=
  supported_iff check_3758a3a7b6e2_39 x
example : tests check_3758a3a7b6e2_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_606dcbaa7d03_39 : Rule := ⟨"606dcbaa7d03_39", .criminal, "构成犯罪的"⟩
theorem rule_606dcbaa7d03_39 (x : Evidence) :
    review check_606dcbaa7d03_39 x = .criminal ↔ supported check_606dcbaa7d03_39 x :=
  supported_iff check_606dcbaa7d03_39 x
example : tests check_606dcbaa7d03_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_606dcbaa7d03_41 : Rule := ⟨"606dcbaa7d03_41", .criminal, "构成犯罪的"⟩
theorem rule_606dcbaa7d03_41 (x : Evidence) :
    review check_606dcbaa7d03_41 x = .criminal ↔ supported check_606dcbaa7d03_41 x :=
  supported_iff check_606dcbaa7d03_41 x
example : tests check_606dcbaa7d03_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_606dcbaa7d03_42 : Rule := ⟨"606dcbaa7d03_42", .criminal, "构成犯罪的"⟩
theorem rule_606dcbaa7d03_42 (x : Evidence) :
    review check_606dcbaa7d03_42 x = .criminal ↔ supported check_606dcbaa7d03_42 x :=
  supported_iff check_606dcbaa7d03_42 x
example : tests check_606dcbaa7d03_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8e0212388ad_58 : Rule := ⟨"f8e0212388ad_58", .criminal, "构成犯罪的"⟩
theorem rule_f8e0212388ad_58 (x : Evidence) :
    review check_f8e0212388ad_58 x = .criminal ↔ supported check_f8e0212388ad_58 x :=
  supported_iff check_f8e0212388ad_58 x
example : tests check_f8e0212388ad_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b3429cc2146_54 : Rule := ⟨"4b3429cc2146_54", .criminal, "构成犯罪的"⟩
theorem rule_4b3429cc2146_54 (x : Evidence) :
    review check_4b3429cc2146_54 x = .criminal ↔ supported check_4b3429cc2146_54 x :=
  supported_iff check_4b3429cc2146_54 x
example : tests check_4b3429cc2146_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f8d1c09cb9c_30 : Rule := ⟨"1f8d1c09cb9c_30", .criminal, "构成犯罪的"⟩
theorem rule_1f8d1c09cb9c_30 (x : Evidence) :
    review check_1f8d1c09cb9c_30 x = .criminal ↔ supported check_1f8d1c09cb9c_30 x :=
  supported_iff check_1f8d1c09cb9c_30 x
example : tests check_1f8d1c09cb9c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第五十九条（节选）　对违反本条例规定的其他行为，法律、法规有行政处罚规定的，从其规定。
法律法规转致
-/
def check_a2ace94286c2_59 : Rule := ⟨"a2ace94286c2_59", .regulations, "对违反本条例规定的其他行为，法律、法规有行政处罚规定的"⟩
theorem rule_a2ace94286c2_59 (x : Evidence) :
    review check_a2ace94286c2_59 x = .follow ↔ supported check_a2ace94286c2_59 x :=
  supported_iff check_a2ace94286c2_59 x
example : tests check_a2ace94286c2_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95956739203e_63 : Rule := ⟨"95956739203e_63", .criminal, "构成犯罪的"⟩
theorem rule_95956739203e_63 (x : Evidence) :
    review check_95956739203e_63 x = .criminal ↔ supported check_95956739203e_63 x :=
  supported_iff check_95956739203e_63 x
example : tests check_95956739203e_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aecad8dee743_51 : Rule := ⟨"aecad8dee743_51", .criminal, "构成犯罪的"⟩
theorem rule_aecad8dee743_51 (x : Evidence) :
    review check_aecad8dee743_51 x = .criminal ↔ supported check_aecad8dee743_51 x :=
  supported_iff check_aecad8dee743_51 x
example : tests check_aecad8dee743_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4da8b1917eb_53 : Rule := ⟨"f4da8b1917eb_53", .criminal, "构成犯罪的"⟩
theorem rule_f4da8b1917eb_53 (x : Evidence) :
    review check_f4da8b1917eb_53 x = .criminal ↔ supported check_f4da8b1917eb_53 x :=
  supported_iff check_f4da8b1917eb_53 x
example : tests check_f4da8b1917eb_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4da8b1917eb_54 : Rule := ⟨"f4da8b1917eb_54", .criminal, "构成犯罪的"⟩
theorem rule_f4da8b1917eb_54 (x : Evidence) :
    review check_f4da8b1917eb_54 x = .criminal ↔ supported check_f4da8b1917eb_54 x :=
  supported_iff check_f4da8b1917eb_54 x
example : tests check_f4da8b1917eb_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad6801cd932a_47 : Rule := ⟨"ad6801cd932a_47", .criminal, "构成犯罪的"⟩
theorem rule_ad6801cd932a_47 (x : Evidence) :
    review check_ad6801cd932a_47 x = .criminal ↔ supported check_ad6801cd932a_47 x :=
  supported_iff check_ad6801cd932a_47 x
example : tests check_ad6801cd932a_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2825c2053589_62 : Rule := ⟨"2825c2053589_62", .criminal, "构成犯罪的"⟩
theorem rule_2825c2053589_62 (x : Evidence) :
    review check_2825c2053589_62 x = .criminal ↔ supported check_2825c2053589_62 x :=
  supported_iff check_2825c2053589_62 x
example : tests check_2825c2053589_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eabe4aa2086b_61 : Rule := ⟨"eabe4aa2086b_61", .criminal, "构成犯罪的"⟩
theorem rule_eabe4aa2086b_61 (x : Evidence) :
    review check_eabe4aa2086b_61 x = .criminal ↔ supported check_eabe4aa2086b_61 x :=
  supported_iff check_eabe4aa2086b_61 x
example : tests check_eabe4aa2086b_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eabe4aa2086b_62 : Rule := ⟨"eabe4aa2086b_62", .criminal, "构成犯罪的"⟩
theorem rule_eabe4aa2086b_62 (x : Evidence) :
    review check_eabe4aa2086b_62 x = .criminal ↔ supported check_eabe4aa2086b_62 x :=
  supported_iff check_eabe4aa2086b_62 x
example : tests check_eabe4aa2086b_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_967f3f687f43_45 : Rule := ⟨"967f3f687f43_45", .criminal, "构成犯罪的"⟩
theorem rule_967f3f687f43_45 (x : Evidence) :
    review check_967f3f687f43_45 x = .criminal ↔ supported check_967f3f687f43_45 x :=
  supported_iff check_967f3f687f43_45 x
example : tests check_967f3f687f43_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_967f3f687f43_46 : Rule := ⟨"967f3f687f43_46", .criminal, "构成犯罪的"⟩
theorem rule_967f3f687f43_46 (x : Evidence) :
    review check_967f3f687f43_46 x = .criminal ↔ supported check_967f3f687f43_46 x :=
  supported_iff check_967f3f687f43_46 x
example : tests check_967f3f687f43_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_967f3f687f43_47 : Rule := ⟨"967f3f687f43_47", .criminal, "构成犯罪的"⟩
theorem rule_967f3f687f43_47 (x : Evidence) :
    review check_967f3f687f43_47 x = .criminal ↔ supported check_967f3f687f43_47 x :=
  supported_iff check_967f3f687f43_47 x
example : tests check_967f3f687f43_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1ab4f580d0f_39 : Rule := ⟨"b1ab4f580d0f_39", .criminal, "构成犯罪的"⟩
theorem rule_b1ab4f580d0f_39 (x : Evidence) :
    review check_b1ab4f580d0f_39 x = .criminal ↔ supported check_b1ab4f580d0f_39 x :=
  supported_iff check_b1ab4f580d0f_39 x
example : tests check_b1ab4f580d0f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d9f38e8a458_36 : Rule := ⟨"4d9f38e8a458_36", .criminal, "构成犯罪的"⟩
theorem rule_4d9f38e8a458_36 (x : Evidence) :
    review check_4d9f38e8a458_36 x = .criminal ↔ supported check_4d9f38e8a458_36 x :=
  supported_iff check_4d9f38e8a458_36 x
example : tests check_4d9f38e8a458_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf7935d78eee_71 : Rule := ⟨"bf7935d78eee_71", .criminal, "构成犯罪的"⟩
theorem rule_bf7935d78eee_71 (x : Evidence) :
    review check_bf7935d78eee_71 x = .criminal ↔ supported check_bf7935d78eee_71 x :=
  supported_iff check_bf7935d78eee_71 x
example : tests check_bf7935d78eee_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73d64131dfb5_32 : Rule := ⟨"73d64131dfb5_32", .criminal, "构成犯罪的"⟩
theorem rule_73d64131dfb5_32 (x : Evidence) :
    review check_73d64131dfb5_32 x = .criminal ↔ supported check_73d64131dfb5_32 x :=
  supported_iff check_73d64131dfb5_32 x
example : tests check_73d64131dfb5_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73d64131dfb5_34 : Rule := ⟨"73d64131dfb5_34", .criminal, "构成犯罪的"⟩
theorem rule_73d64131dfb5_34 (x : Evidence) :
    review check_73d64131dfb5_34 x = .criminal ↔ supported check_73d64131dfb5_34 x :=
  supported_iff check_73d64131dfb5_34 x
example : tests check_73d64131dfb5_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第四十一条（节选）　违反本条例规定，法律、法规有行政处罚规定的，从其规定；
法律法规转致
-/
def check_f571ba7bf12b_41 : Rule := ⟨"f571ba7bf12b_41", .regulations, "违反本条例规定，法律、法规有行政处罚规定的"⟩
theorem rule_f571ba7bf12b_41 (x : Evidence) :
    review check_f571ba7bf12b_41 x = .follow ↔ supported check_f571ba7bf12b_41 x :=
  supported_iff check_f571ba7bf12b_41 x
example : tests check_f571ba7bf12b_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f571ba7bf12b_42 : Rule := ⟨"f571ba7bf12b_42", .criminal, "构成犯罪的"⟩
theorem rule_f571ba7bf12b_42 (x : Evidence) :
    review check_f571ba7bf12b_42 x = .criminal ↔ supported check_f571ba7bf12b_42 x :=
  supported_iff check_f571ba7bf12b_42 x
example : tests check_f571ba7bf12b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8060134f688_40 : Rule := ⟨"b8060134f688_40", .criminal, "构成犯罪的"⟩
theorem rule_b8060134f688_40 (x : Evidence) :
    review check_b8060134f688_40 x = .criminal ↔ supported check_b8060134f688_40 x :=
  supported_iff check_b8060134f688_40 x
example : tests check_b8060134f688_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8060134f688_41 : Rule := ⟨"b8060134f688_41", .criminal, "构成犯罪的"⟩
theorem rule_b8060134f688_41 (x : Evidence) :
    review check_b8060134f688_41 x = .criminal ↔ supported check_b8060134f688_41 x :=
  supported_iff check_b8060134f688_41 x
example : tests check_b8060134f688_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4849ce809c9_49 : Rule := ⟨"a4849ce809c9_49", .criminal, "构成犯罪的"⟩
theorem rule_a4849ce809c9_49 (x : Evidence) :
    review check_a4849ce809c9_49 x = .criminal ↔ supported check_a4849ce809c9_49 x :=
  supported_iff check_a4849ce809c9_49 x
example : tests check_a4849ce809c9_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a10912f5ae98_46 : Rule := ⟨"a10912f5ae98_46", .criminal, "构成犯罪的"⟩
theorem rule_a10912f5ae98_46 (x : Evidence) :
    review check_a10912f5ae98_46 x = .criminal ↔ supported check_a10912f5ae98_46 x :=
  supported_iff check_a10912f5ae98_46 x
example : tests check_a10912f5ae98_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_639bd327ba7c_38 : Rule := ⟨"639bd327ba7c_38", .criminal, "构成犯罪的"⟩
theorem rule_639bd327ba7c_38 (x : Evidence) :
    review check_639bd327ba7c_38 x = .criminal ↔ supported check_639bd327ba7c_38 x :=
  supported_iff check_639bd327ba7c_38 x
example : tests check_639bd327ba7c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aaa49c3aa5b6_39 : Rule := ⟨"aaa49c3aa5b6_39", .criminal, "构成犯罪的"⟩
theorem rule_aaa49c3aa5b6_39 (x : Evidence) :
    review check_aaa49c3aa5b6_39 x = .criminal ↔ supported check_aaa49c3aa5b6_39 x :=
  supported_iff check_aaa49c3aa5b6_39 x
example : tests check_aaa49c3aa5b6_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8eaa158c8689_85 : Rule := ⟨"8eaa158c8689_85", .criminal, "构成犯罪的"⟩
theorem rule_8eaa158c8689_85 (x : Evidence) :
    review check_8eaa158c8689_85 x = .criminal ↔ supported check_8eaa158c8689_85 x :=
  supported_iff check_8eaa158c8689_85 x
example : tests check_8eaa158c8689_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e90c60df0fb_27 : Rule := ⟨"9e90c60df0fb_27", .criminal, "构成犯罪的"⟩
theorem rule_9e90c60df0fb_27 (x : Evidence) :
    review check_9e90c60df0fb_27 x = .criminal ↔ supported check_9e90c60df0fb_27 x :=
  supported_iff check_9e90c60df0fb_27 x
example : tests check_9e90c60df0fb_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6e3c9b6baa3_9 : Rule := ⟨"c6e3c9b6baa3_9", .criminal, "构成犯罪的"⟩
theorem rule_c6e3c9b6baa3_9 (x : Evidence) :
    review check_c6e3c9b6baa3_9 x = .criminal ↔ supported check_c6e3c9b6baa3_9 x :=
  supported_iff check_c6e3c9b6baa3_9 x
example : tests check_c6e3c9b6baa3_9 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_927fb20ea6c5_13 : Rule := ⟨"927fb20ea6c5_13", .criminal, "构成犯罪的"⟩
theorem rule_927fb20ea6c5_13 (x : Evidence) :
    review check_927fb20ea6c5_13 x = .criminal ↔ supported check_927fb20ea6c5_13 x :=
  supported_iff check_927fb20ea6c5_13 x
example : tests check_927fb20ea6c5_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d320533aa587_19 : Rule := ⟨"d320533aa587_19", .criminal, "构成犯罪的"⟩
theorem rule_d320533aa587_19 (x : Evidence) :
    review check_d320533aa587_19 x = .criminal ↔ supported check_d320533aa587_19 x :=
  supported_iff check_d320533aa587_19 x
example : tests check_d320533aa587_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f178e0000861_39 : Rule := ⟨"f178e0000861_39", .criminal, "构成犯罪的"⟩
theorem rule_f178e0000861_39 (x : Evidence) :
    review check_f178e0000861_39 x = .criminal ↔ supported check_f178e0000861_39 x :=
  supported_iff check_f178e0000861_39 x
example : tests check_f178e0000861_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7b4a8b7eb0a5_57 : Rule := ⟨"7b4a8b7eb0a5_57", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_7b4a8b7eb0a5_57 (x : Evidence) :
    review check_7b4a8b7eb0a5_57 x = .follow ↔ supported check_7b4a8b7eb0a5_57 x :=
  supported_iff check_7b4a8b7eb0a5_57 x
example : tests check_7b4a8b7eb0a5_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b4a8b7eb0a5_58 : Rule := ⟨"7b4a8b7eb0a5_58", .criminal, "构成犯罪的"⟩
theorem rule_7b4a8b7eb0a5_58 (x : Evidence) :
    review check_7b4a8b7eb0a5_58 x = .criminal ↔ supported check_7b4a8b7eb0a5_58 x :=
  supported_iff check_7b4a8b7eb0a5_58 x
example : tests check_7b4a8b7eb0a5_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e96743a807c9_15 : Rule := ⟨"e96743a807c9_15", .judicial, "构成犯罪的"⟩
theorem rule_e96743a807c9_15 (x : Evidence) :
    review check_e96743a807c9_15 x = .judicial ↔ supported check_e96743a807c9_15 x :=
  supported_iff check_e96743a807c9_15 x
example : tests check_e96743a807c9_15 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b80a31a8a63a_58 : Rule := ⟨"b80a31a8a63a_58", .criminal, "构成犯罪的"⟩
theorem rule_b80a31a8a63a_58 (x : Evidence) :
    review check_b80a31a8a63a_58 x = .criminal ↔ supported check_b80a31a8a63a_58 x :=
  supported_iff check_b80a31a8a63a_58 x
example : tests check_b80a31a8a63a_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c24146af72c0_38 : Rule := ⟨"c24146af72c0_38", .criminal, "构成犯罪的"⟩
theorem rule_c24146af72c0_38 (x : Evidence) :
    review check_c24146af72c0_38 x = .criminal ↔ supported check_c24146af72c0_38 x :=
  supported_iff check_c24146af72c0_38 x
example : tests check_c24146af72c0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c24146af72c0_40 : Rule := ⟨"c24146af72c0_40", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_c24146af72c0_40 (x : Evidence) :
    review check_c24146af72c0_40 x = .follow ↔ supported check_c24146af72c0_40 x :=
  supported_iff check_c24146af72c0_40 x
example : tests check_c24146af72c0_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第四十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6efe121ab1a_48 : Rule := ⟨"b6efe121ab1a_48", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_b6efe121ab1a_48 (x : Evidence) :
    review check_b6efe121ab1a_48 x = .criminal ↔ supported check_b6efe121ab1a_48 x :=
  supported_iff check_b6efe121ab1a_48 x
example : tests check_b6efe121ab1a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4cb8e30f921_32 : Rule := ⟨"a4cb8e30f921_32", .criminal, "构成犯罪的"⟩
theorem rule_a4cb8e30f921_32 (x : Evidence) :
    review check_a4cb8e30f921_32 x = .criminal ↔ supported check_a4cb8e30f921_32 x :=
  supported_iff check_a4cb8e30f921_32 x
example : tests check_a4cb8e30f921_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_018cd44129b4_46 : Rule := ⟨"018cd44129b4_46", .criminal, "构成犯罪的"⟩
theorem rule_018cd44129b4_46 (x : Evidence) :
    review check_018cd44129b4_46 x = .criminal ↔ supported check_018cd44129b4_46 x :=
  supported_iff check_018cd44129b4_46 x
example : tests check_018cd44129b4_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
