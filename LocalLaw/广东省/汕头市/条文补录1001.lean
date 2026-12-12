import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ee21cddb671_34 : Rule := ⟨"6ee21cddb671_34", .criminal, "构成犯罪的"⟩
theorem rule_6ee21cddb671_34 (x : Evidence) :
    review check_6ee21cddb671_34 x = .criminal ↔ supported check_6ee21cddb671_34 x :=
  supported_iff check_6ee21cddb671_34 x
example : tests check_6ee21cddb671_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ee21cddb671_35 : Rule := ⟨"6ee21cddb671_35", .criminal, "构成犯罪的"⟩
theorem rule_6ee21cddb671_35 (x : Evidence) :
    review check_6ee21cddb671_35 x = .criminal ↔ supported check_6ee21cddb671_35 x :=
  supported_iff check_6ee21cddb671_35 x
example : tests check_6ee21cddb671_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5c10fbd45c80_29 : Rule := ⟨"5c10fbd45c80_29", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_5c10fbd45c80_29 (x : Evidence) :
    review check_5c10fbd45c80_29 x = .follow ↔ supported check_5c10fbd45c80_29 x :=
  supported_iff check_5c10fbd45c80_29 x
example : tests check_5c10fbd45c80_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1483ca679844_70 : Rule := ⟨"1483ca679844_70", .criminal, "构成犯罪的"⟩
theorem rule_1483ca679844_70 (x : Evidence) :
    review check_1483ca679844_70 x = .criminal ↔ supported check_1483ca679844_70 x :=
  supported_iff check_1483ca679844_70 x
example : tests check_1483ca679844_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1483ca679844_72 : Rule := ⟨"1483ca679844_72", .criminal, "构成犯罪的"⟩
theorem rule_1483ca679844_72 (x : Evidence) :
    review check_1483ca679844_72 x = .criminal ↔ supported check_1483ca679844_72 x :=
  supported_iff check_1483ca679844_72 x
example : tests check_1483ca679844_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_807c81afc841_25 : Rule := ⟨"807c81afc841_25", .criminal, "构成犯罪的"⟩
theorem rule_807c81afc841_25 (x : Evidence) :
    review check_807c81afc841_25 x = .criminal ↔ supported check_807c81afc841_25 x :=
  supported_iff check_807c81afc841_25 x
example : tests check_807c81afc841_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_807c81afc841_27 : Rule := ⟨"807c81afc841_27", .criminal, "构成犯罪的"⟩
theorem rule_807c81afc841_27 (x : Evidence) :
    review check_807c81afc841_27 x = .criminal ↔ supported check_807c81afc841_27 x :=
  supported_iff check_807c81afc841_27 x
example : tests check_807c81afc841_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_807c81afc841_28 : Rule := ⟨"807c81afc841_28", .criminal, "构成犯罪的"⟩
theorem rule_807c81afc841_28 (x : Evidence) :
    review check_807c81afc841_28 x = .criminal ↔ supported check_807c81afc841_28 x :=
  supported_iff check_807c81afc841_28 x
example : tests check_807c81afc841_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd6c3d1270a5_48 : Rule := ⟨"cd6c3d1270a5_48", .criminal, "构成犯罪的"⟩
theorem rule_cd6c3d1270a5_48 (x : Evidence) :
    review check_cd6c3d1270a5_48 x = .criminal ↔ supported check_cd6c3d1270a5_48 x :=
  supported_iff check_cd6c3d1270a5_48 x
example : tests check_cd6c3d1270a5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_80080adb45c9_26 : Rule := ⟨"80080adb45c9_26", .judicial, "构成犯罪的"⟩
theorem rule_80080adb45c9_26 (x : Evidence) :
    review check_80080adb45c9_26 x = .judicial ↔ supported check_80080adb45c9_26 x :=
  supported_iff check_80080adb45c9_26 x
example : tests check_80080adb45c9_26 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f739e30f605d_37 : Rule := ⟨"f739e30f605d_37", .criminal, "构成犯罪的"⟩
theorem rule_f739e30f605d_37 (x : Evidence) :
    review check_f739e30f605d_37 x = .criminal ↔ supported check_f739e30f605d_37 x :=
  supported_iff check_f739e30f605d_37 x
example : tests check_f739e30f605d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9eb90714e863_24 : Rule := ⟨"9eb90714e863_24", .criminal, "构成犯罪的"⟩
theorem rule_9eb90714e863_24 (x : Evidence) :
    review check_9eb90714e863_24 x = .criminal ↔ supported check_9eb90714e863_24 x :=
  supported_iff check_9eb90714e863_24 x
example : tests check_9eb90714e863_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35bcfddca7e8_22 : Rule := ⟨"35bcfddca7e8_22", .criminal, "构成犯罪的"⟩
theorem rule_35bcfddca7e8_22 (x : Evidence) :
    review check_35bcfddca7e8_22 x = .criminal ↔ supported check_35bcfddca7e8_22 x :=
  supported_iff check_35bcfddca7e8_22 x
example : tests check_35bcfddca7e8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efe8b96558f0_54 : Rule := ⟨"efe8b96558f0_54", .criminal, "构成犯罪的"⟩
theorem rule_efe8b96558f0_54 (x : Evidence) :
    review check_efe8b96558f0_54 x = .criminal ↔ supported check_efe8b96558f0_54 x :=
  supported_iff check_efe8b96558f0_54 x
example : tests check_efe8b96558f0_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efe8b96558f0_55 : Rule := ⟨"efe8b96558f0_55", .criminal, "构成犯罪的"⟩
theorem rule_efe8b96558f0_55 (x : Evidence) :
    review check_efe8b96558f0_55 x = .criminal ↔ supported check_efe8b96558f0_55 x :=
  supported_iff check_efe8b96558f0_55 x
example : tests check_efe8b96558f0_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_93fd6904b1ab_6 : Rule := ⟨"93fd6904b1ab_6", .statutes, "法律另有规定的"⟩
theorem rule_93fd6904b1ab_6 (x : Evidence) :
    review check_93fd6904b1ab_6 x = .follow ↔ supported check_93fd6904b1ab_6 x :=
  supported_iff check_93fd6904b1ab_6 x
example : tests check_93fd6904b1ab_6 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_86be86dab0b2_10 : Rule := ⟨"86be86dab0b2_10", .judicial, "构成犯罪的"⟩
theorem rule_86be86dab0b2_10 (x : Evidence) :
    review check_86be86dab0b2_10 x = .judicial ↔ supported check_86be86dab0b2_10 x :=
  supported_iff check_86be86dab0b2_10 x
example : tests check_86be86dab0b2_10 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b08768e9fe3f_32 : Rule := ⟨"b08768e9fe3f_32", .criminal, "构成犯罪的"⟩
theorem rule_b08768e9fe3f_32 (x : Evidence) :
    review check_b08768e9fe3f_32 x = .criminal ↔ supported check_b08768e9fe3f_32 x :=
  supported_iff check_b08768e9fe3f_32 x
example : tests check_b08768e9fe3f_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2babab9d3f5_28 : Rule := ⟨"a2babab9d3f5_28", .criminal, "构成犯罪的"⟩
theorem rule_a2babab9d3f5_28 (x : Evidence) :
    review check_a2babab9d3f5_28 x = .criminal ↔ supported check_a2babab9d3f5_28 x :=
  supported_iff check_a2babab9d3f5_28 x
example : tests check_a2babab9d3f5_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a2babab9d3f5_33 : Rule := ⟨"a2babab9d3f5_33", .criminal, "构成犯罪的"⟩
theorem rule_a2babab9d3f5_33 (x : Evidence) :
    review check_a2babab9d3f5_33 x = .criminal ↔ supported check_a2babab9d3f5_33 x :=
  supported_iff check_a2babab9d3f5_33 x
example : tests check_a2babab9d3f5_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
