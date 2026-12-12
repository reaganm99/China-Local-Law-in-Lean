import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_820066c043cf_41 : Rule := ⟨"820066c043cf_41", .criminal, "构成犯罪的"⟩
theorem rule_820066c043cf_41 (x : Evidence) :
    review check_820066c043cf_41 x = .criminal ↔ supported check_820066c043cf_41 x :=
  supported_iff check_820066c043cf_41 x
example : tests check_820066c043cf_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1f0c753829c_36 : Rule := ⟨"b1f0c753829c_36", .criminal, "构成犯罪的"⟩
theorem rule_b1f0c753829c_36 (x : Evidence) :
    review check_b1f0c753829c_36 x = .criminal ↔ supported check_b1f0c753829c_36 x :=
  supported_iff check_b1f0c753829c_36 x
example : tests check_b1f0c753829c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4c35e0d212c_38 : Rule := ⟨"c4c35e0d212c_38", .criminal, "构成犯罪的"⟩
theorem rule_c4c35e0d212c_38 (x : Evidence) :
    review check_c4c35e0d212c_38 x = .criminal ↔ supported check_c4c35e0d212c_38 x :=
  supported_iff check_c4c35e0d212c_38 x
example : tests check_c4c35e0d212c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0aad0ee87cbc_40 : Rule := ⟨"0aad0ee87cbc_40", .criminal, "构成犯罪的"⟩
theorem rule_0aad0ee87cbc_40 (x : Evidence) :
    review check_0aad0ee87cbc_40 x = .criminal ↔ supported check_0aad0ee87cbc_40 x :=
  supported_iff check_0aad0ee87cbc_40 x
example : tests check_0aad0ee87cbc_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa6d0d64f364_50 : Rule := ⟨"aa6d0d64f364_50", .criminal, "构成犯罪的"⟩
theorem rule_aa6d0d64f364_50 (x : Evidence) :
    review check_aa6d0d64f364_50 x = .criminal ↔ supported check_aa6d0d64f364_50 x :=
  supported_iff check_aa6d0d64f364_50 x
example : tests check_aa6d0d64f364_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9d788f9021c_61 : Rule := ⟨"f9d788f9021c_61", .criminal, "构成犯罪的"⟩
theorem rule_f9d788f9021c_61 (x : Evidence) :
    review check_f9d788f9021c_61 x = .criminal ↔ supported check_f9d788f9021c_61 x :=
  supported_iff check_f9d788f9021c_61 x
example : tests check_f9d788f9021c_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7605d4e0e6dc_58 : Rule := ⟨"7605d4e0e6dc_58", .criminal, "构成犯罪的"⟩
theorem rule_7605d4e0e6dc_58 (x : Evidence) :
    review check_7605d4e0e6dc_58 x = .criminal ↔ supported check_7605d4e0e6dc_58 x :=
  supported_iff check_7605d4e0e6dc_58 x
example : tests check_7605d4e0e6dc_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1b72052fde5_40 : Rule := ⟨"f1b72052fde5_40", .criminal, "构成犯罪的"⟩
theorem rule_f1b72052fde5_40 (x : Evidence) :
    review check_f1b72052fde5_40 x = .criminal ↔ supported check_f1b72052fde5_40 x :=
  supported_iff check_f1b72052fde5_40 x
example : tests check_f1b72052fde5_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58940e2b3e6b_31 : Rule := ⟨"58940e2b3e6b_31", .criminal, "构成犯罪的"⟩
theorem rule_58940e2b3e6b_31 (x : Evidence) :
    review check_58940e2b3e6b_31 x = .criminal ↔ supported check_58940e2b3e6b_31 x :=
  supported_iff check_58940e2b3e6b_31 x
example : tests check_58940e2b3e6b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dd54055c470_35 : Rule := ⟨"1dd54055c470_35", .criminal, "构成犯罪的"⟩
theorem rule_1dd54055c470_35 (x : Evidence) :
    review check_1dd54055c470_35 x = .criminal ↔ supported check_1dd54055c470_35 x :=
  supported_iff check_1dd54055c470_35 x
example : tests check_1dd54055c470_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fc48d1f0467_49 : Rule := ⟨"8fc48d1f0467_49", .criminal, "构成犯罪的"⟩
theorem rule_8fc48d1f0467_49 (x : Evidence) :
    review check_8fc48d1f0467_49 x = .criminal ↔ supported check_8fc48d1f0467_49 x :=
  supported_iff check_8fc48d1f0467_49 x
example : tests check_8fc48d1f0467_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_329ec2c4b1d8_37 : Rule := ⟨"329ec2c4b1d8_37", .criminal, "构成犯罪的"⟩
theorem rule_329ec2c4b1d8_37 (x : Evidence) :
    review check_329ec2c4b1d8_37 x = .criminal ↔ supported check_329ec2c4b1d8_37 x :=
  supported_iff check_329ec2c4b1d8_37 x
example : tests check_329ec2c4b1d8_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5cae19aab85_26 : Rule := ⟨"d5cae19aab85_26", .criminal, "构成犯罪的"⟩
theorem rule_d5cae19aab85_26 (x : Evidence) :
    review check_d5cae19aab85_26 x = .criminal ↔ supported check_d5cae19aab85_26 x :=
  supported_iff check_d5cae19aab85_26 x
example : tests check_d5cae19aab85_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5aebaae81f5b_27 : Rule := ⟨"5aebaae81f5b_27", .criminal, "构成犯罪的"⟩
theorem rule_5aebaae81f5b_27 (x : Evidence) :
    review check_5aebaae81f5b_27 x = .criminal ↔ supported check_5aebaae81f5b_27 x :=
  supported_iff check_5aebaae81f5b_27 x
example : tests check_5aebaae81f5b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bcd00716b3e_19 : Rule := ⟨"4bcd00716b3e_19", .criminal, "构成犯罪的"⟩
theorem rule_4bcd00716b3e_19 (x : Evidence) :
    review check_4bcd00716b3e_19 x = .criminal ↔ supported check_4bcd00716b3e_19 x :=
  supported_iff check_4bcd00716b3e_19 x
example : tests check_4bcd00716b3e_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a351da003a05_79 : Rule := ⟨"a351da003a05_79", .criminal, "构成犯罪的"⟩
theorem rule_a351da003a05_79 (x : Evidence) :
    review check_a351da003a05_79 x = .criminal ↔ supported check_a351da003a05_79 x :=
  supported_iff check_a351da003a05_79 x
example : tests check_a351da003a05_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96c2df1d4fe3_47 : Rule := ⟨"96c2df1d4fe3_47", .criminal, "构成犯罪的"⟩
theorem rule_96c2df1d4fe3_47 (x : Evidence) :
    review check_96c2df1d4fe3_47 x = .criminal ↔ supported check_96c2df1d4fe3_47 x :=
  supported_iff check_96c2df1d4fe3_47 x
example : tests check_96c2df1d4fe3_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccbaa8488601_33 : Rule := ⟨"ccbaa8488601_33", .criminal, "构成犯罪的"⟩
theorem rule_ccbaa8488601_33 (x : Evidence) :
    review check_ccbaa8488601_33 x = .criminal ↔ supported check_ccbaa8488601_33 x :=
  supported_iff check_ccbaa8488601_33 x
example : tests check_ccbaa8488601_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
