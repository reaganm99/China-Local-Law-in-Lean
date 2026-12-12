import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d798d109d404_18 : Rule := ⟨"d798d109d404_18", .criminal, "构成犯罪的"⟩
theorem rule_d798d109d404_18 (x : Evidence) :
    review check_d798d109d404_18 x = .criminal ↔ supported check_d798d109d404_18 x :=
  supported_iff check_d798d109d404_18 x
example : tests check_d798d109d404_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十九条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d798d109d404_19 : Rule := ⟨"d798d109d404_19", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d798d109d404_19 (x : Evidence) :
    review check_d798d109d404_19 x = .follow ↔ supported check_d798d109d404_19 x :=
  supported_iff check_d798d109d404_19 x
example : tests check_d798d109d404_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_27540e950a77_33 : Rule := ⟨"27540e950a77_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_27540e950a77_33 (x : Evidence) :
    review check_27540e950a77_33 x = .follow ↔ supported check_27540e950a77_33 x :=
  supported_iff check_27540e950a77_33 x
example : tests check_27540e950a77_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7ae6a03363fe_36 : Rule := ⟨"7ae6a03363fe_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7ae6a03363fe_36 (x : Evidence) :
    review check_7ae6a03363fe_36 x = .follow ↔ supported check_7ae6a03363fe_36 x :=
  supported_iff check_7ae6a03363fe_36 x
example : tests check_7ae6a03363fe_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ae6a03363fe_40 : Rule := ⟨"7ae6a03363fe_40", .criminal, "构成犯罪的"⟩
theorem rule_7ae6a03363fe_40 (x : Evidence) :
    review check_7ae6a03363fe_40 x = .criminal ↔ supported check_7ae6a03363fe_40 x :=
  supported_iff check_7ae6a03363fe_40 x
example : tests check_7ae6a03363fe_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第三十三条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_93f837e9c1b0_33 : Rule := ⟨"93f837e9c1b0_33", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_93f837e9c1b0_33 (x : Evidence) :
    review check_93f837e9c1b0_33 x = .follow ↔ supported check_93f837e9c1b0_33 x :=
  supported_iff check_93f837e9c1b0_33 x
example : tests check_93f837e9c1b0_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93f837e9c1b0_35 : Rule := ⟨"93f837e9c1b0_35", .criminal, "构成犯罪的"⟩
theorem rule_93f837e9c1b0_35 (x : Evidence) :
    review check_93f837e9c1b0_35 x = .criminal ↔ supported check_93f837e9c1b0_35 x :=
  supported_iff check_93f837e9c1b0_35 x
example : tests check_93f837e9c1b0_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93f837e9c1b0_36 : Rule := ⟨"93f837e9c1b0_36", .criminal, "构成犯罪的"⟩
theorem rule_93f837e9c1b0_36 (x : Evidence) :
    review check_93f837e9c1b0_36 x = .criminal ↔ supported check_93f837e9c1b0_36 x :=
  supported_iff check_93f837e9c1b0_36 x
example : tests check_93f837e9c1b0_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_409e03e541f8_28 : Rule := ⟨"409e03e541f8_28", .criminal, "构成犯罪的"⟩
theorem rule_409e03e541f8_28 (x : Evidence) :
    review check_409e03e541f8_28 x = .criminal ↔ supported check_409e03e541f8_28 x :=
  supported_iff check_409e03e541f8_28 x
example : tests check_409e03e541f8_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ade3587b5d82_39 : Rule := ⟨"ade3587b5d82_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ade3587b5d82_39 (x : Evidence) :
    review check_ade3587b5d82_39 x = .follow ↔ supported check_ade3587b5d82_39 x :=
  supported_iff check_ade3587b5d82_39 x
example : tests check_ade3587b5d82_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ade3587b5d82_41 : Rule := ⟨"ade3587b5d82_41", .criminal, "构成犯罪的"⟩
theorem rule_ade3587b5d82_41 (x : Evidence) :
    review check_ade3587b5d82_41 x = .criminal ↔ supported check_ade3587b5d82_41 x :=
  supported_iff check_ade3587b5d82_41 x
example : tests check_ade3587b5d82_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0af0aa08bbe7_24 : Rule := ⟨"0af0aa08bbe7_24", .criminal, "构成犯罪的"⟩
theorem rule_0af0aa08bbe7_24 (x : Evidence) :
    review check_0af0aa08bbe7_24 x = .criminal ↔ supported check_0af0aa08bbe7_24 x :=
  supported_iff check_0af0aa08bbe7_24 x
example : tests check_0af0aa08bbe7_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文节选
第二十五条（节选）　违反本规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0af0aa08bbe7_25 : Rule := ⟨"0af0aa08bbe7_25", .regulations, "违反本规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_0af0aa08bbe7_25 (x : Evidence) :
    review check_0af0aa08bbe7_25 x = .follow ↔ supported check_0af0aa08bbe7_25 x :=
  supported_iff check_0af0aa08bbe7_25 x
example : tests check_0af0aa08bbe7_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_453af2a7422d_32 : Rule := ⟨"453af2a7422d_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_453af2a7422d_32 (x : Evidence) :
    review check_453af2a7422d_32 x = .follow ↔ supported check_453af2a7422d_32 x :=
  supported_iff check_453af2a7422d_32 x
example : tests check_453af2a7422d_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_453af2a7422d_36 : Rule := ⟨"453af2a7422d_36", .criminal, "构成犯罪的"⟩
theorem rule_453af2a7422d_36 (x : Evidence) :
    review check_453af2a7422d_36 x = .criminal ↔ supported check_453af2a7422d_36 x :=
  supported_iff check_453af2a7422d_36 x
example : tests check_453af2a7422d_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_076c07539ec0_32 : Rule := ⟨"076c07539ec0_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_076c07539ec0_32 (x : Evidence) :
    review check_076c07539ec0_32 x = .follow ↔ supported check_076c07539ec0_32 x :=
  supported_iff check_076c07539ec0_32 x
example : tests check_076c07539ec0_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_076c07539ec0_40 : Rule := ⟨"076c07539ec0_40", .criminal, "构成犯罪的"⟩
theorem rule_076c07539ec0_40 (x : Evidence) :
    review check_076c07539ec0_40 x = .criminal ↔ supported check_076c07539ec0_40 x :=
  supported_iff check_076c07539ec0_40 x
example : tests check_076c07539ec0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_049aef27d1f1_25 : Rule := ⟨"049aef27d1f1_25", .criminal, "构成犯罪的"⟩
theorem rule_049aef27d1f1_25 (x : Evidence) :
    review check_049aef27d1f1_25 x = .criminal ↔ supported check_049aef27d1f1_25 x :=
  supported_iff check_049aef27d1f1_25 x
example : tests check_049aef27d1f1_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_049aef27d1f1_26 : Rule := ⟨"049aef27d1f1_26", .criminal, "构成犯罪的"⟩
theorem rule_049aef27d1f1_26 (x : Evidence) :
    review check_049aef27d1f1_26 x = .criminal ↔ supported check_049aef27d1f1_26 x :=
  supported_iff check_049aef27d1f1_26 x
example : tests check_049aef27d1f1_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_049aef27d1f1_27 : Rule := ⟨"049aef27d1f1_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_049aef27d1f1_27 (x : Evidence) :
    review check_049aef27d1f1_27 x = .follow ↔ supported check_049aef27d1f1_27 x :=
  supported_iff check_049aef27d1f1_27 x
example : tests check_049aef27d1f1_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a5cc839d0b2_49 : Rule := ⟨"2a5cc839d0b2_49", .criminal, "构成犯罪的"⟩
theorem rule_2a5cc839d0b2_49 (x : Evidence) :
    review check_2a5cc839d0b2_49 x = .criminal ↔ supported check_2a5cc839d0b2_49 x :=
  supported_iff check_2a5cc839d0b2_49 x
example : tests check_2a5cc839d0b2_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第二十二条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5d1db6630303_22 : Rule := ⟨"5d1db6630303_22", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5d1db6630303_22 (x : Evidence) :
    review check_5d1db6630303_22 x = .follow ↔ supported check_5d1db6630303_22 x :=
  supported_iff check_5d1db6630303_22 x
example : tests check_5d1db6630303_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3577e14b683f_24 : Rule := ⟨"3577e14b683f_24", .criminal, "构成犯罪的"⟩
theorem rule_3577e14b683f_24 (x : Evidence) :
    review check_3577e14b683f_24 x = .criminal ↔ supported check_3577e14b683f_24 x :=
  supported_iff check_3577e14b683f_24 x
example : tests check_3577e14b683f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第二十五条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3577e14b683f_25 : Rule := ⟨"3577e14b683f_25", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3577e14b683f_25 (x : Evidence) :
    review check_3577e14b683f_25 x = .follow ↔ supported check_3577e14b683f_25 x :=
  supported_iff check_3577e14b683f_25 x
example : tests check_3577e14b683f_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4025a4eb01d_16 : Rule := ⟨"e4025a4eb01d_16", .criminal, "构成犯罪的"⟩
theorem rule_e4025a4eb01d_16 (x : Evidence) :
    review check_e4025a4eb01d_16 x = .criminal ↔ supported check_e4025a4eb01d_16 x :=
  supported_iff check_e4025a4eb01d_16 x
example : tests check_e4025a4eb01d_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二十五条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1c24497c05ff_25 : Rule := ⟨"1c24497c05ff_25", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1c24497c05ff_25 (x : Evidence) :
    review check_1c24497c05ff_25 x = .follow ↔ supported check_1c24497c05ff_25 x :=
  supported_iff check_1c24497c05ff_25 x
example : tests check_1c24497c05ff_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c24497c05ff_31 : Rule := ⟨"1c24497c05ff_31", .criminal, "构成犯罪的"⟩
theorem rule_1c24497c05ff_31 (x : Evidence) :
    review check_1c24497c05ff_31 x = .criminal ↔ supported check_1c24497c05ff_31 x :=
  supported_iff check_1c24497c05ff_31 x
example : tests check_1c24497c05ff_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
