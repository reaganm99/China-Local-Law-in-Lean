import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a6084630615_19 : Rule := ⟨"3a6084630615_19", .criminal, "构成犯罪的"⟩
theorem rule_3a6084630615_19 (x : Evidence) :
    review check_3a6084630615_19 x = .criminal ↔ supported check_3a6084630615_19 x :=
  supported_iff check_3a6084630615_19 x
example : tests check_3a6084630615_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a6084630615_20 : Rule := ⟨"3a6084630615_20", .criminal, "构成犯罪的"⟩
theorem rule_3a6084630615_20 (x : Evidence) :
    review check_3a6084630615_20 x = .criminal ↔ supported check_3a6084630615_20 x :=
  supported_iff check_3a6084630615_20 x
example : tests check_3a6084630615_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第二十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_3a6084630615_21 : Rule := ⟨"3a6084630615_21", .regulations, "法律、法规另有规定的"⟩
theorem rule_3a6084630615_21 (x : Evidence) :
    review check_3a6084630615_21 x = .follow ↔ supported check_3a6084630615_21 x :=
  supported_iff check_3a6084630615_21 x
example : tests check_3a6084630615_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7117aa80d4e_77 : Rule := ⟨"e7117aa80d4e_77", .criminal, "构成犯罪的"⟩
theorem rule_e7117aa80d4e_77 (x : Evidence) :
    review check_e7117aa80d4e_77 x = .criminal ↔ supported check_e7117aa80d4e_77 x :=
  supported_iff check_e7117aa80d4e_77 x
example : tests check_e7117aa80d4e_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d1ca9f2a705_22 : Rule := ⟨"2d1ca9f2a705_22", .criminal, "构成犯罪的"⟩
theorem rule_2d1ca9f2a705_22 (x : Evidence) :
    review check_2d1ca9f2a705_22 x = .criminal ↔ supported check_2d1ca9f2a705_22 x :=
  supported_iff check_2d1ca9f2a705_22 x
example : tests check_2d1ca9f2a705_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第七十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_bd5b83cfad63_72 : Rule := ⟨"bd5b83cfad63_72", .criminal, "构成犯罪的"⟩
theorem rule_bd5b83cfad63_72 (x : Evidence) :
    review check_bd5b83cfad63_72 x = .criminal ↔ supported check_bd5b83cfad63_72 x :=
  supported_iff check_bd5b83cfad63_72 x
example : tests check_bd5b83cfad63_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第七十三条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_bd5b83cfad63_73 : Rule := ⟨"bd5b83cfad63_73", .criminal, "构成犯罪的"⟩
theorem rule_bd5b83cfad63_73 (x : Evidence) :
    review check_bd5b83cfad63_73 x = .criminal ↔ supported check_bd5b83cfad63_73 x :=
  supported_iff check_bd5b83cfad63_73 x
example : tests check_bd5b83cfad63_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_debea8418514_16 : Rule := ⟨"debea8418514_16", .criminal, "构成犯罪的"⟩
theorem rule_debea8418514_16 (x : Evidence) :
    review check_debea8418514_16 x = .criminal ↔ supported check_debea8418514_16 x :=
  supported_iff check_debea8418514_16 x
example : tests check_debea8418514_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第二十一条（节选）　违反本条例规定，构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_49b6eea29375_21 : Rule := ⟨"49b6eea29375_21", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_49b6eea29375_21 (x : Evidence) :
    review check_49b6eea29375_21 x = .criminal ↔ supported check_49b6eea29375_21 x :=
  supported_iff check_49b6eea29375_21 x
example : tests check_49b6eea29375_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b75d8a82e50c_41 : Rule := ⟨"b75d8a82e50c_41", .criminal, "构成犯罪的"⟩
theorem rule_b75d8a82e50c_41 (x : Evidence) :
    review check_b75d8a82e50c_41 x = .criminal ↔ supported check_b75d8a82e50c_41 x :=
  supported_iff check_b75d8a82e50c_41 x
example : tests check_b75d8a82e50c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b75d8a82e50c_42 : Rule := ⟨"b75d8a82e50c_42", .criminal, "构成犯罪的"⟩
theorem rule_b75d8a82e50c_42 (x : Evidence) :
    review check_b75d8a82e50c_42 x = .criminal ↔ supported check_b75d8a82e50c_42 x :=
  supported_iff check_b75d8a82e50c_42 x
example : tests check_b75d8a82e50c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aab9b8466081_25 : Rule := ⟨"aab9b8466081_25", .criminal, "构成犯罪的"⟩
theorem rule_aab9b8466081_25 (x : Evidence) :
    review check_aab9b8466081_25 x = .criminal ↔ supported check_aab9b8466081_25 x :=
  supported_iff check_aab9b8466081_25 x
example : tests check_aab9b8466081_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aab9b8466081_26 : Rule := ⟨"aab9b8466081_26", .criminal, "构成犯罪的"⟩
theorem rule_aab9b8466081_26 (x : Evidence) :
    review check_aab9b8466081_26 x = .criminal ↔ supported check_aab9b8466081_26 x :=
  supported_iff check_aab9b8466081_26 x
example : tests check_aab9b8466081_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十六条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_f6f1d07f3e52_36 : Rule := ⟨"f6f1d07f3e52_36", .criminal, "构成犯罪的"⟩
theorem rule_f6f1d07f3e52_36 (x : Evidence) :
    review check_f6f1d07f3e52_36 x = .criminal ↔ supported check_f6f1d07f3e52_36 x :=
  supported_iff check_f6f1d07f3e52_36 x
example : tests check_f6f1d07f3e52_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6f1d07f3e52_37 : Rule := ⟨"f6f1d07f3e52_37", .criminal, "构成犯罪的"⟩
theorem rule_f6f1d07f3e52_37 (x : Evidence) :
    review check_f6f1d07f3e52_37 x = .criminal ↔ supported check_f6f1d07f3e52_37 x :=
  supported_iff check_f6f1d07f3e52_37 x
example : tests check_f6f1d07f3e52_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4e2300e5ea0_44 : Rule := ⟨"e4e2300e5ea0_44", .criminal, "构成犯罪的"⟩
theorem rule_e4e2300e5ea0_44 (x : Evidence) :
    review check_e4e2300e5ea0_44 x = .criminal ↔ supported check_e4e2300e5ea0_44 x :=
  supported_iff check_e4e2300e5ea0_44 x
example : tests check_e4e2300e5ea0_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4e2300e5ea0_45 : Rule := ⟨"e4e2300e5ea0_45", .criminal, "构成犯罪的"⟩
theorem rule_e4e2300e5ea0_45 (x : Evidence) :
    review check_e4e2300e5ea0_45 x = .criminal ↔ supported check_e4e2300e5ea0_45 x :=
  supported_iff check_e4e2300e5ea0_45 x
example : tests check_e4e2300e5ea0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03d3aea62d63_26 : Rule := ⟨"03d3aea62d63_26", .criminal, "构成犯罪的"⟩
theorem rule_03d3aea62d63_26 (x : Evidence) :
    review check_03d3aea62d63_26 x = .criminal ↔ supported check_03d3aea62d63_26 x :=
  supported_iff check_03d3aea62d63_26 x
example : tests check_03d3aea62d63_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
