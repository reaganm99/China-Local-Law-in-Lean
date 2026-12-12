import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee55bc2ed5d7_25 : Rule := ⟨"ee55bc2ed5d7_25", .criminal, "构成犯罪的"⟩
theorem rule_ee55bc2ed5d7_25 (x : Evidence) :
    review check_ee55bc2ed5d7_25 x = .criminal ↔ supported check_ee55bc2ed5d7_25 x :=
  supported_iff check_ee55bc2ed5d7_25 x
example : tests check_ee55bc2ed5d7_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee55bc2ed5d7_26 : Rule := ⟨"ee55bc2ed5d7_26", .criminal, "构成犯罪的"⟩
theorem rule_ee55bc2ed5d7_26 (x : Evidence) :
    review check_ee55bc2ed5d7_26 x = .criminal ↔ supported check_ee55bc2ed5d7_26 x :=
  supported_iff check_ee55bc2ed5d7_26 x
example : tests check_ee55bc2ed5d7_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee55bc2ed5d7_27 : Rule := ⟨"ee55bc2ed5d7_27", .criminal, "构成犯罪的"⟩
theorem rule_ee55bc2ed5d7_27 (x : Evidence) :
    review check_ee55bc2ed5d7_27 x = .criminal ↔ supported check_ee55bc2ed5d7_27 x :=
  supported_iff check_ee55bc2ed5d7_27 x
example : tests check_ee55bc2ed5d7_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47b0e6591889_28 : Rule := ⟨"47b0e6591889_28", .criminal, "构成犯罪的"⟩
theorem rule_47b0e6591889_28 (x : Evidence) :
    review check_47b0e6591889_28 x = .criminal ↔ supported check_47b0e6591889_28 x :=
  supported_iff check_47b0e6591889_28 x
example : tests check_47b0e6591889_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47b0e6591889_29 : Rule := ⟨"47b0e6591889_29", .criminal, "构成犯罪的"⟩
theorem rule_47b0e6591889_29 (x : Evidence) :
    review check_47b0e6591889_29 x = .criminal ↔ supported check_47b0e6591889_29 x :=
  supported_iff check_47b0e6591889_29 x
example : tests check_47b0e6591889_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e87e7ba3a0c_60 : Rule := ⟨"2e87e7ba3a0c_60", .criminal, "构成犯罪的"⟩
theorem rule_2e87e7ba3a0c_60 (x : Evidence) :
    review check_2e87e7ba3a0c_60 x = .criminal ↔ supported check_2e87e7ba3a0c_60 x :=
  supported_iff check_2e87e7ba3a0c_60 x
example : tests check_2e87e7ba3a0c_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c7313950453_36 : Rule := ⟨"0c7313950453_36", .criminal, "构成犯罪的"⟩
theorem rule_0c7313950453_36 (x : Evidence) :
    review check_0c7313950453_36 x = .criminal ↔ supported check_0c7313950453_36 x :=
  supported_iff check_0c7313950453_36 x
example : tests check_0c7313950453_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b4bde82e44b_45 : Rule := ⟨"2b4bde82e44b_45", .criminal, "构成犯罪的"⟩
theorem rule_2b4bde82e44b_45 (x : Evidence) :
    review check_2b4bde82e44b_45 x = .criminal ↔ supported check_2b4bde82e44b_45 x :=
  supported_iff check_2b4bde82e44b_45 x
example : tests check_2b4bde82e44b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b4bde82e44b_48 : Rule := ⟨"2b4bde82e44b_48", .criminal, "构成犯罪的"⟩
theorem rule_2b4bde82e44b_48 (x : Evidence) :
    review check_2b4bde82e44b_48 x = .criminal ↔ supported check_2b4bde82e44b_48 x :=
  supported_iff check_2b4bde82e44b_48 x
example : tests check_2b4bde82e44b_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7efacf4f037_57 : Rule := ⟨"a7efacf4f037_57", .criminal, "构成犯罪的"⟩
theorem rule_a7efacf4f037_57 (x : Evidence) :
    review check_a7efacf4f037_57 x = .criminal ↔ supported check_a7efacf4f037_57 x :=
  supported_iff check_a7efacf4f037_57 x
example : tests check_a7efacf4f037_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7efacf4f037_58 : Rule := ⟨"a7efacf4f037_58", .criminal, "构成犯罪的"⟩
theorem rule_a7efacf4f037_58 (x : Evidence) :
    review check_a7efacf4f037_58 x = .criminal ↔ supported check_a7efacf4f037_58 x :=
  supported_iff check_a7efacf4f037_58 x
example : tests check_a7efacf4f037_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_eb81c31c59b4_27 : Rule := ⟨"eb81c31c59b4_27", .regulations, "法律、法规另有规定的"⟩
theorem rule_eb81c31c59b4_27 (x : Evidence) :
    review check_eb81c31c59b4_27 x = .follow ↔ supported check_eb81c31c59b4_27 x :=
  supported_iff check_eb81c31c59b4_27 x
example : tests check_eb81c31c59b4_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_043e2d3e4340_20 : Rule := ⟨"043e2d3e4340_20", .criminal, "构成犯罪的"⟩
theorem rule_043e2d3e4340_20 (x : Evidence) :
    review check_043e2d3e4340_20 x = .criminal ↔ supported check_043e2d3e4340_20 x :=
  supported_iff check_043e2d3e4340_20 x
example : tests check_043e2d3e4340_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3aea6a8be44_36 : Rule := ⟨"a3aea6a8be44_36", .criminal, "构成犯罪的"⟩
theorem rule_a3aea6a8be44_36 (x : Evidence) :
    review check_a3aea6a8be44_36 x = .criminal ↔ supported check_a3aea6a8be44_36 x :=
  supported_iff check_a3aea6a8be44_36 x
example : tests check_a3aea6a8be44_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b19f1ba95a1e_32 : Rule := ⟨"b19f1ba95a1e_32", .criminal, "构成犯罪的"⟩
theorem rule_b19f1ba95a1e_32 (x : Evidence) :
    review check_b19f1ba95a1e_32 x = .criminal ↔ supported check_b19f1ba95a1e_32 x :=
  supported_iff check_b19f1ba95a1e_32 x
example : tests check_b19f1ba95a1e_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b19f1ba95a1e_33 : Rule := ⟨"b19f1ba95a1e_33", .criminal, "构成犯罪的"⟩
theorem rule_b19f1ba95a1e_33 (x : Evidence) :
    review check_b19f1ba95a1e_33 x = .criminal ↔ supported check_b19f1ba95a1e_33 x :=
  supported_iff check_b19f1ba95a1e_33 x
example : tests check_b19f1ba95a1e_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccb04b3dc651_35 : Rule := ⟨"ccb04b3dc651_35", .criminal, "构成犯罪的"⟩
theorem rule_ccb04b3dc651_35 (x : Evidence) :
    review check_ccb04b3dc651_35 x = .criminal ↔ supported check_ccb04b3dc651_35 x :=
  supported_iff check_ccb04b3dc651_35 x
example : tests check_ccb04b3dc651_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2db5647f2741_22 : Rule := ⟨"2db5647f2741_22", .criminal, "构成犯罪的"⟩
theorem rule_2db5647f2741_22 (x : Evidence) :
    review check_2db5647f2741_22 x = .criminal ↔ supported check_2db5647f2741_22 x :=
  supported_iff check_2db5647f2741_22 x
example : tests check_2db5647f2741_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2db5647f2741_24 : Rule := ⟨"2db5647f2741_24", .criminal, "构成犯罪的"⟩
theorem rule_2db5647f2741_24 (x : Evidence) :
    review check_2db5647f2741_24 x = .criminal ↔ supported check_2db5647f2741_24 x :=
  supported_iff check_2db5647f2741_24 x
example : tests check_2db5647f2741_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2db5647f2741_25 : Rule := ⟨"2db5647f2741_25", .criminal, "构成犯罪的"⟩
theorem rule_2db5647f2741_25 (x : Evidence) :
    review check_2db5647f2741_25 x = .criminal ↔ supported check_2db5647f2741_25 x :=
  supported_iff check_2db5647f2741_25 x
example : tests check_2db5647f2741_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1730cf77969b_38 : Rule := ⟨"1730cf77969b_38", .criminal, "构成犯罪的"⟩
theorem rule_1730cf77969b_38 (x : Evidence) :
    review check_1730cf77969b_38 x = .criminal ↔ supported check_1730cf77969b_38 x :=
  supported_iff check_1730cf77969b_38 x
example : tests check_1730cf77969b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb00f18dead6_13 : Rule := ⟨"fb00f18dead6_13", .criminal, "构成犯罪的"⟩
theorem rule_fb00f18dead6_13 (x : Evidence) :
    review check_fb00f18dead6_13 x = .criminal ↔ supported check_fb00f18dead6_13 x :=
  supported_iff check_fb00f18dead6_13 x
example : tests check_fb00f18dead6_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb00f18dead6_14 : Rule := ⟨"fb00f18dead6_14", .criminal, "构成犯罪的"⟩
theorem rule_fb00f18dead6_14 (x : Evidence) :
    review check_fb00f18dead6_14 x = .criminal ↔ supported check_fb00f18dead6_14 x :=
  supported_iff check_fb00f18dead6_14 x
example : tests check_fb00f18dead6_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb7a7c354e0f_87 : Rule := ⟨"eb7a7c354e0f_87", .criminal, "构成犯罪的"⟩
theorem rule_eb7a7c354e0f_87 (x : Evidence) :
    review check_eb7a7c354e0f_87 x = .criminal ↔ supported check_eb7a7c354e0f_87 x :=
  supported_iff check_eb7a7c354e0f_87 x
example : tests check_eb7a7c354e0f_87 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f03ad9ae78d_21 : Rule := ⟨"5f03ad9ae78d_21", .criminal, "构成犯罪的"⟩
theorem rule_5f03ad9ae78d_21 (x : Evidence) :
    review check_5f03ad9ae78d_21 x = .criminal ↔ supported check_5f03ad9ae78d_21 x :=
  supported_iff check_5f03ad9ae78d_21 x
example : tests check_5f03ad9ae78d_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86bf61c1e355_50 : Rule := ⟨"86bf61c1e355_50", .criminal, "构成犯罪的"⟩
theorem rule_86bf61c1e355_50 (x : Evidence) :
    review check_86bf61c1e355_50 x = .criminal ↔ supported check_86bf61c1e355_50 x :=
  supported_iff check_86bf61c1e355_50 x
example : tests check_86bf61c1e355_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
