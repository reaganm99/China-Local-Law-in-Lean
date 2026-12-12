import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1bd7a1e7e2e0_48 : Rule := ⟨"1bd7a1e7e2e0_48", .criminal, "构成犯罪的"⟩
theorem rule_1bd7a1e7e2e0_48 (x : Evidence) :
    review check_1bd7a1e7e2e0_48 x = .criminal ↔ supported check_1bd7a1e7e2e0_48 x :=
  supported_iff check_1bd7a1e7e2e0_48 x
example : tests check_1bd7a1e7e2e0_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65ac9a69cffc_30 : Rule := ⟨"65ac9a69cffc_30", .criminal, "构成犯罪的"⟩
theorem rule_65ac9a69cffc_30 (x : Evidence) :
    review check_65ac9a69cffc_30 x = .criminal ↔ supported check_65ac9a69cffc_30 x :=
  supported_iff check_65ac9a69cffc_30 x
example : tests check_65ac9a69cffc_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd1639866ec0_60 : Rule := ⟨"bd1639866ec0_60", .criminal, "构成犯罪的"⟩
theorem rule_bd1639866ec0_60 (x : Evidence) :
    review check_bd1639866ec0_60 x = .criminal ↔ supported check_bd1639866ec0_60 x :=
  supported_iff check_bd1639866ec0_60 x
example : tests check_bd1639866ec0_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd1639866ec0_61 : Rule := ⟨"bd1639866ec0_61", .criminal, "构成犯罪的"⟩
theorem rule_bd1639866ec0_61 (x : Evidence) :
    review check_bd1639866ec0_61 x = .criminal ↔ supported check_bd1639866ec0_61 x :=
  supported_iff check_bd1639866ec0_61 x
example : tests check_bd1639866ec0_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f80de44b6b3_25 : Rule := ⟨"9f80de44b6b3_25", .criminal, "构成犯罪的"⟩
theorem rule_9f80de44b6b3_25 (x : Evidence) :
    review check_9f80de44b6b3_25 x = .criminal ↔ supported check_9f80de44b6b3_25 x :=
  supported_iff check_9f80de44b6b3_25 x
example : tests check_9f80de44b6b3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_331ac3496683_43 : Rule := ⟨"331ac3496683_43", .criminal, "构成犯罪的"⟩
theorem rule_331ac3496683_43 (x : Evidence) :
    review check_331ac3496683_43 x = .criminal ↔ supported check_331ac3496683_43 x :=
  supported_iff check_331ac3496683_43 x
example : tests check_331ac3496683_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7fc810291c8b_33 : Rule := ⟨"7fc810291c8b_33", .criminal, "构成犯罪的"⟩
theorem rule_7fc810291c8b_33 (x : Evidence) :
    review check_7fc810291c8b_33 x = .criminal ↔ supported check_7fc810291c8b_33 x :=
  supported_iff check_7fc810291c8b_33 x
example : tests check_7fc810291c8b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07aa9b60418a_47 : Rule := ⟨"07aa9b60418a_47", .criminal, "构成犯罪的"⟩
theorem rule_07aa9b60418a_47 (x : Evidence) :
    review check_07aa9b60418a_47 x = .criminal ↔ supported check_07aa9b60418a_47 x :=
  supported_iff check_07aa9b60418a_47 x
example : tests check_07aa9b60418a_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07aa9b60418a_49 : Rule := ⟨"07aa9b60418a_49", .criminal, "构成犯罪的"⟩
theorem rule_07aa9b60418a_49 (x : Evidence) :
    review check_07aa9b60418a_49 x = .criminal ↔ supported check_07aa9b60418a_49 x :=
  supported_iff check_07aa9b60418a_49 x
example : tests check_07aa9b60418a_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e22afbcfe0a_61 : Rule := ⟨"2e22afbcfe0a_61", .criminal, "构成犯罪的"⟩
theorem rule_2e22afbcfe0a_61 (x : Evidence) :
    review check_2e22afbcfe0a_61 x = .criminal ↔ supported check_2e22afbcfe0a_61 x :=
  supported_iff check_2e22afbcfe0a_61 x
example : tests check_2e22afbcfe0a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4325cb4e769_43 : Rule := ⟨"b4325cb4e769_43", .criminal, "构成犯罪的"⟩
theorem rule_b4325cb4e769_43 (x : Evidence) :
    review check_b4325cb4e769_43 x = .criminal ↔ supported check_b4325cb4e769_43 x :=
  supported_iff check_b4325cb4e769_43 x
example : tests check_b4325cb4e769_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5b0635233d0_29 : Rule := ⟨"e5b0635233d0_29", .criminal, "构成犯罪的"⟩
theorem rule_e5b0635233d0_29 (x : Evidence) :
    review check_e5b0635233d0_29 x = .criminal ↔ supported check_e5b0635233d0_29 x :=
  supported_iff check_e5b0635233d0_29 x
example : tests check_e5b0635233d0_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8f28f0c95a6_52 : Rule := ⟨"f8f28f0c95a6_52", .criminal, "构成犯罪的"⟩
theorem rule_f8f28f0c95a6_52 (x : Evidence) :
    review check_f8f28f0c95a6_52 x = .criminal ↔ supported check_f8f28f0c95a6_52 x :=
  supported_iff check_f8f28f0c95a6_52 x
example : tests check_f8f28f0c95a6_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b89890049c7_30 : Rule := ⟨"3b89890049c7_30", .criminal, "构成犯罪的"⟩
theorem rule_3b89890049c7_30 (x : Evidence) :
    review check_3b89890049c7_30 x = .criminal ↔ supported check_3b89890049c7_30 x :=
  supported_iff check_3b89890049c7_30 x
example : tests check_3b89890049c7_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e4c982dcb40d_44 : Rule := ⟨"e4c982dcb40d_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e4c982dcb40d_44 (x : Evidence) :
    review check_e4c982dcb40d_44 x = .follow ↔ supported check_e4c982dcb40d_44 x :=
  supported_iff check_e4c982dcb40d_44 x
example : tests check_e4c982dcb40d_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4c982dcb40d_45 : Rule := ⟨"e4c982dcb40d_45", .criminal, "构成犯罪的"⟩
theorem rule_e4c982dcb40d_45 (x : Evidence) :
    review check_e4c982dcb40d_45 x = .criminal ↔ supported check_e4c982dcb40d_45 x :=
  supported_iff check_e4c982dcb40d_45 x
example : tests check_e4c982dcb40d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc5d019adc77_25 : Rule := ⟨"dc5d019adc77_25", .criminal, "构成犯罪的"⟩
theorem rule_dc5d019adc77_25 (x : Evidence) :
    review check_dc5d019adc77_25 x = .criminal ↔ supported check_dc5d019adc77_25 x :=
  supported_iff check_dc5d019adc77_25 x
example : tests check_dc5d019adc77_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06939bf37118_17 : Rule := ⟨"06939bf37118_17", .criminal, "构成犯罪的"⟩
theorem rule_06939bf37118_17 (x : Evidence) :
    review check_06939bf37118_17 x = .criminal ↔ supported check_06939bf37118_17 x :=
  supported_iff check_06939bf37118_17 x
example : tests check_06939bf37118_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6401d47f0ce9_37 : Rule := ⟨"6401d47f0ce9_37", .criminal, "构成犯罪的"⟩
theorem rule_6401d47f0ce9_37 (x : Evidence) :
    review check_6401d47f0ce9_37 x = .criminal ↔ supported check_6401d47f0ce9_37 x :=
  supported_iff check_6401d47f0ce9_37 x
example : tests check_6401d47f0ce9_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80597f13aeed_24 : Rule := ⟨"80597f13aeed_24", .criminal, "构成犯罪的"⟩
theorem rule_80597f13aeed_24 (x : Evidence) :
    review check_80597f13aeed_24 x = .criminal ↔ supported check_80597f13aeed_24 x :=
  supported_iff check_80597f13aeed_24 x
example : tests check_80597f13aeed_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9ce413369ea_25 : Rule := ⟨"d9ce413369ea_25", .criminal, "构成犯罪的"⟩
theorem rule_d9ce413369ea_25 (x : Evidence) :
    review check_d9ce413369ea_25 x = .criminal ↔ supported check_d9ce413369ea_25 x :=
  supported_iff check_d9ce413369ea_25 x
example : tests check_d9ce413369ea_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20a4169b798d_26 : Rule := ⟨"20a4169b798d_26", .criminal, "构成犯罪的"⟩
theorem rule_20a4169b798d_26 (x : Evidence) :
    review check_20a4169b798d_26 x = .criminal ↔ supported check_20a4169b798d_26 x :=
  supported_iff check_20a4169b798d_26 x
example : tests check_20a4169b798d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20a4169b798d_27 : Rule := ⟨"20a4169b798d_27", .criminal, "构成犯罪的"⟩
theorem rule_20a4169b798d_27 (x : Evidence) :
    review check_20a4169b798d_27 x = .criminal ↔ supported check_20a4169b798d_27 x :=
  supported_iff check_20a4169b798d_27 x
example : tests check_20a4169b798d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
