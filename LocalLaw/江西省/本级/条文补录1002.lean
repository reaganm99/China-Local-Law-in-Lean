import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43fb2cfbb66b_40 : Rule := ⟨"43fb2cfbb66b_40", .criminal, "构成犯罪的"⟩
theorem rule_43fb2cfbb66b_40 (x : Evidence) :
    review check_43fb2cfbb66b_40 x = .criminal ↔ supported check_43fb2cfbb66b_40 x :=
  supported_iff check_43fb2cfbb66b_40 x
example : tests check_43fb2cfbb66b_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第四十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_43fb2cfbb66b_41 : Rule := ⟨"43fb2cfbb66b_41", .regulations, "法律、法规另有规定的"⟩
theorem rule_43fb2cfbb66b_41 (x : Evidence) :
    review check_43fb2cfbb66b_41 x = .follow ↔ supported check_43fb2cfbb66b_41 x :=
  supported_iff check_43fb2cfbb66b_41 x
example : tests check_43fb2cfbb66b_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b6d3b098901_34 : Rule := ⟨"8b6d3b098901_34", .criminal, "构成犯罪的"⟩
theorem rule_8b6d3b098901_34 (x : Evidence) :
    review check_8b6d3b098901_34 x = .criminal ↔ supported check_8b6d3b098901_34 x :=
  supported_iff check_8b6d3b098901_34 x
example : tests check_8b6d3b098901_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第八十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27675f8628bd_83 : Rule := ⟨"27675f8628bd_83", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_27675f8628bd_83 (x : Evidence) :
    review check_27675f8628bd_83 x = .criminal ↔ supported check_27675f8628bd_83 x :=
  supported_iff check_27675f8628bd_83 x
example : tests check_27675f8628bd_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81daaf1c6ef2_35 : Rule := ⟨"81daaf1c6ef2_35", .criminal, "构成犯罪的"⟩
theorem rule_81daaf1c6ef2_35 (x : Evidence) :
    review check_81daaf1c6ef2_35 x = .criminal ↔ supported check_81daaf1c6ef2_35 x :=
  supported_iff check_81daaf1c6ef2_35 x
example : tests check_81daaf1c6ef2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16f0dc247c9c_56 : Rule := ⟨"16f0dc247c9c_56", .criminal, "构成犯罪的"⟩
theorem rule_16f0dc247c9c_56 (x : Evidence) :
    review check_16f0dc247c9c_56 x = .criminal ↔ supported check_16f0dc247c9c_56 x :=
  supported_iff check_16f0dc247c9c_56 x
example : tests check_16f0dc247c9c_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cee3b18c0e6e_28 : Rule := ⟨"cee3b18c0e6e_28", .criminal, "构成犯罪的"⟩
theorem rule_cee3b18c0e6e_28 (x : Evidence) :
    review check_cee3b18c0e6e_28 x = .criminal ↔ supported check_cee3b18c0e6e_28 x :=
  supported_iff check_cee3b18c0e6e_28 x
example : tests check_cee3b18c0e6e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cee3b18c0e6e_29 : Rule := ⟨"cee3b18c0e6e_29", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_cee3b18c0e6e_29 (x : Evidence) :
    review check_cee3b18c0e6e_29 x = .follow ↔ supported check_cee3b18c0e6e_29 x :=
  supported_iff check_cee3b18c0e6e_29 x
example : tests check_cee3b18c0e6e_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_def7f30fb3e0_23 : Rule := ⟨"def7f30fb3e0_23", .criminal, "构成犯罪的"⟩
theorem rule_def7f30fb3e0_23 (x : Evidence) :
    review check_def7f30fb3e0_23 x = .criminal ↔ supported check_def7f30fb3e0_23 x :=
  supported_iff check_def7f30fb3e0_23 x
example : tests check_def7f30fb3e0_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9105903affcf_38 : Rule := ⟨"9105903affcf_38", .criminal, "构成犯罪的"⟩
theorem rule_9105903affcf_38 (x : Evidence) :
    review check_9105903affcf_38 x = .criminal ↔ supported check_9105903affcf_38 x :=
  supported_iff check_9105903affcf_38 x
example : tests check_9105903affcf_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_9105903affcf_39 : Rule := ⟨"9105903affcf_39", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_9105903affcf_39 (x : Evidence) :
    review check_9105903affcf_39 x = .follow ↔ supported check_9105903affcf_39 x :=
  supported_iff check_9105903affcf_39 x
example : tests check_9105903affcf_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bed69c150c6_57 : Rule := ⟨"3bed69c150c6_57", .criminal, "构成犯罪的"⟩
theorem rule_3bed69c150c6_57 (x : Evidence) :
    review check_3bed69c150c6_57 x = .criminal ↔ supported check_3bed69c150c6_57 x :=
  supported_iff check_3bed69c150c6_57 x
example : tests check_3bed69c150c6_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十四条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b335a1bc4d0c_54 : Rule := ⟨"b335a1bc4d0c_54", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_b335a1bc4d0c_54 (x : Evidence) :
    review check_b335a1bc4d0c_54 x = .criminal ↔ supported check_b335a1bc4d0c_54 x :=
  supported_iff check_b335a1bc4d0c_54 x
example : tests check_b335a1bc4d0c_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b01f28c022a5_29 : Rule := ⟨"b01f28c022a5_29", .criminal, "构成犯罪的"⟩
theorem rule_b01f28c022a5_29 (x : Evidence) :
    review check_b01f28c022a5_29 x = .criminal ↔ supported check_b01f28c022a5_29 x :=
  supported_iff check_b01f28c022a5_29 x
example : tests check_b01f28c022a5_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ec50cc93b5b7_56 : Rule := ⟨"ec50cc93b5b7_56", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_ec50cc93b5b7_56 (x : Evidence) :
    review check_ec50cc93b5b7_56 x = .follow ↔ supported check_ec50cc93b5b7_56 x :=
  supported_iff check_ec50cc93b5b7_56 x
example : tests check_ec50cc93b5b7_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
