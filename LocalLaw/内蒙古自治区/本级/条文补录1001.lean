import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_732d5ae21aba_51 : Rule := ⟨"732d5ae21aba_51", .criminal, "构成犯罪的"⟩
theorem rule_732d5ae21aba_51 (x : Evidence) :
    review check_732d5ae21aba_51 x = .criminal ↔ supported check_732d5ae21aba_51 x :=
  supported_iff check_732d5ae21aba_51 x
example : tests check_732d5ae21aba_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72351ed1f65a_25 : Rule := ⟨"72351ed1f65a_25", .criminal, "构成犯罪的"⟩
theorem rule_72351ed1f65a_25 (x : Evidence) :
    review check_72351ed1f65a_25 x = .criminal ↔ supported check_72351ed1f65a_25 x :=
  supported_iff check_72351ed1f65a_25 x
example : tests check_72351ed1f65a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53686dbd0bf8_38 : Rule := ⟨"53686dbd0bf8_38", .criminal, "构成犯罪的"⟩
theorem rule_53686dbd0bf8_38 (x : Evidence) :
    review check_53686dbd0bf8_38 x = .criminal ↔ supported check_53686dbd0bf8_38 x :=
  supported_iff check_53686dbd0bf8_38 x
example : tests check_53686dbd0bf8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7472505594c4_36 : Rule := ⟨"7472505594c4_36", .criminal, "构成犯罪的"⟩
theorem rule_7472505594c4_36 (x : Evidence) :
    review check_7472505594c4_36 x = .criminal ↔ supported check_7472505594c4_36 x :=
  supported_iff check_7472505594c4_36 x
example : tests check_7472505594c4_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ae0a7d47f2d_68 : Rule := ⟨"1ae0a7d47f2d_68", .criminal, "构成犯罪的"⟩
theorem rule_1ae0a7d47f2d_68 (x : Evidence) :
    review check_1ae0a7d47f2d_68 x = .criminal ↔ supported check_1ae0a7d47f2d_68 x :=
  supported_iff check_1ae0a7d47f2d_68 x
example : tests check_1ae0a7d47f2d_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_353ec9772371_18 : Rule := ⟨"353ec9772371_18", .criminal, "构成犯罪的"⟩
theorem rule_353ec9772371_18 (x : Evidence) :
    review check_353ec9772371_18 x = .criminal ↔ supported check_353ec9772371_18 x :=
  supported_iff check_353ec9772371_18 x
example : tests check_353ec9772371_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2e590ff8ada_48 : Rule := ⟨"f2e590ff8ada_48", .criminal, "构成犯罪的"⟩
theorem rule_f2e590ff8ada_48 (x : Evidence) :
    review check_f2e590ff8ada_48 x = .criminal ↔ supported check_f2e590ff8ada_48 x :=
  supported_iff check_f2e590ff8ada_48 x
example : tests check_f2e590ff8ada_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a1dbb6d9782_41 : Rule := ⟨"4a1dbb6d9782_41", .criminal, "构成犯罪的"⟩
theorem rule_4a1dbb6d9782_41 (x : Evidence) :
    review check_4a1dbb6d9782_41 x = .criminal ↔ supported check_4a1dbb6d9782_41 x :=
  supported_iff check_4a1dbb6d9782_41 x
example : tests check_4a1dbb6d9782_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29dc5e47fe27_29 : Rule := ⟨"29dc5e47fe27_29", .criminal, "构成犯罪的"⟩
theorem rule_29dc5e47fe27_29 (x : Evidence) :
    review check_29dc5e47fe27_29 x = .criminal ↔ supported check_29dc5e47fe27_29 x :=
  supported_iff check_29dc5e47fe27_29 x
example : tests check_29dc5e47fe27_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71cb23cbecdd_35 : Rule := ⟨"71cb23cbecdd_35", .criminal, "构成犯罪的"⟩
theorem rule_71cb23cbecdd_35 (x : Evidence) :
    review check_71cb23cbecdd_35 x = .criminal ↔ supported check_71cb23cbecdd_35 x :=
  supported_iff check_71cb23cbecdd_35 x
example : tests check_71cb23cbecdd_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71cb23cbecdd_36 : Rule := ⟨"71cb23cbecdd_36", .criminal, "构成犯罪的"⟩
theorem rule_71cb23cbecdd_36 (x : Evidence) :
    review check_71cb23cbecdd_36 x = .criminal ↔ supported check_71cb23cbecdd_36 x :=
  supported_iff check_71cb23cbecdd_36 x
example : tests check_71cb23cbecdd_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89fee36667d9_18 : Rule := ⟨"89fee36667d9_18", .criminal, "构成犯罪的"⟩
theorem rule_89fee36667d9_18 (x : Evidence) :
    review check_89fee36667d9_18 x = .criminal ↔ supported check_89fee36667d9_18 x :=
  supported_iff check_89fee36667d9_18 x
example : tests check_89fee36667d9_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4a016223cd9_33 : Rule := ⟨"a4a016223cd9_33", .criminal, "构成犯罪的"⟩
theorem rule_a4a016223cd9_33 (x : Evidence) :
    review check_a4a016223cd9_33 x = .criminal ↔ supported check_a4a016223cd9_33 x :=
  supported_iff check_a4a016223cd9_33 x
example : tests check_a4a016223cd9_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4a016223cd9_34 : Rule := ⟨"a4a016223cd9_34", .criminal, "构成犯罪的"⟩
theorem rule_a4a016223cd9_34 (x : Evidence) :
    review check_a4a016223cd9_34 x = .criminal ↔ supported check_a4a016223cd9_34 x :=
  supported_iff check_a4a016223cd9_34 x
example : tests check_a4a016223cd9_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_097263a8fa0a_69 : Rule := ⟨"097263a8fa0a_69", .criminal, "构成犯罪的"⟩
theorem rule_097263a8fa0a_69 (x : Evidence) :
    review check_097263a8fa0a_69 x = .criminal ↔ supported check_097263a8fa0a_69 x :=
  supported_iff check_097263a8fa0a_69 x
example : tests check_097263a8fa0a_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f430d07044b0_18 : Rule := ⟨"f430d07044b0_18", .regulations, "法律、法规另有规定的"⟩
theorem rule_f430d07044b0_18 (x : Evidence) :
    review check_f430d07044b0_18 x = .follow ↔ supported check_f430d07044b0_18 x :=
  supported_iff check_f430d07044b0_18 x
example : tests check_f430d07044b0_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03e33d7493e5_72 : Rule := ⟨"03e33d7493e5_72", .criminal, "构成犯罪的"⟩
theorem rule_03e33d7493e5_72 (x : Evidence) :
    review check_03e33d7493e5_72 x = .criminal ↔ supported check_03e33d7493e5_72 x :=
  supported_iff check_03e33d7493e5_72 x
example : tests check_03e33d7493e5_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc13c1e6f29c_53 : Rule := ⟨"fc13c1e6f29c_53", .criminal, "构成犯罪的"⟩
theorem rule_fc13c1e6f29c_53 (x : Evidence) :
    review check_fc13c1e6f29c_53 x = .criminal ↔ supported check_fc13c1e6f29c_53 x :=
  supported_iff check_fc13c1e6f29c_53 x
example : tests check_fc13c1e6f29c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_930d1af38599_65 : Rule := ⟨"930d1af38599_65", .criminal, "构成犯罪的"⟩
theorem rule_930d1af38599_65 (x : Evidence) :
    review check_930d1af38599_65 x = .criminal ↔ supported check_930d1af38599_65 x :=
  supported_iff check_930d1af38599_65 x
example : tests check_930d1af38599_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ed447b22618_53 : Rule := ⟨"1ed447b22618_53", .criminal, "构成犯罪的"⟩
theorem rule_1ed447b22618_53 (x : Evidence) :
    review check_1ed447b22618_53 x = .criminal ↔ supported check_1ed447b22618_53 x :=
  supported_iff check_1ed447b22618_53 x
example : tests check_1ed447b22618_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ed447b22618_54 : Rule := ⟨"1ed447b22618_54", .criminal, "构成犯罪的"⟩
theorem rule_1ed447b22618_54 (x : Evidence) :
    review check_1ed447b22618_54 x = .criminal ↔ supported check_1ed447b22618_54 x :=
  supported_iff check_1ed447b22618_54 x
example : tests check_1ed447b22618_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6747831494dc_24 : Rule := ⟨"6747831494dc_24", .criminal, "构成犯罪的"⟩
theorem rule_6747831494dc_24 (x : Evidence) :
    review check_6747831494dc_24 x = .criminal ↔ supported check_6747831494dc_24 x :=
  supported_iff check_6747831494dc_24 x
example : tests check_6747831494dc_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44d81e1be872_43 : Rule := ⟨"44d81e1be872_43", .criminal, "构成犯罪的"⟩
theorem rule_44d81e1be872_43 (x : Evidence) :
    review check_44d81e1be872_43 x = .criminal ↔ supported check_44d81e1be872_43 x :=
  supported_iff check_44d81e1be872_43 x
example : tests check_44d81e1be872_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44d81e1be872_45 : Rule := ⟨"44d81e1be872_45", .criminal, "构成犯罪的"⟩
theorem rule_44d81e1be872_45 (x : Evidence) :
    review check_44d81e1be872_45 x = .criminal ↔ supported check_44d81e1be872_45 x :=
  supported_iff check_44d81e1be872_45 x
example : tests check_44d81e1be872_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72f411ea4910_29 : Rule := ⟨"72f411ea4910_29", .criminal, "构成犯罪的"⟩
theorem rule_72f411ea4910_29 (x : Evidence) :
    review check_72f411ea4910_29 x = .criminal ↔ supported check_72f411ea4910_29 x :=
  supported_iff check_72f411ea4910_29 x
example : tests check_72f411ea4910_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1c634755d37_52 : Rule := ⟨"a1c634755d37_52", .criminal, "构成犯罪的"⟩
theorem rule_a1c634755d37_52 (x : Evidence) :
    review check_a1c634755d37_52 x = .criminal ↔ supported check_a1c634755d37_52 x :=
  supported_iff check_a1c634755d37_52 x
example : tests check_a1c634755d37_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4efbf2d4673e_45 : Rule := ⟨"4efbf2d4673e_45", .criminal, "构成犯罪的"⟩
theorem rule_4efbf2d4673e_45 (x : Evidence) :
    review check_4efbf2d4673e_45 x = .criminal ↔ supported check_4efbf2d4673e_45 x :=
  supported_iff check_4efbf2d4673e_45 x
example : tests check_4efbf2d4673e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91f81fe3da07_78 : Rule := ⟨"91f81fe3da07_78", .criminal, "构成犯罪的"⟩
theorem rule_91f81fe3da07_78 (x : Evidence) :
    review check_91f81fe3da07_78 x = .criminal ↔ supported check_91f81fe3da07_78 x :=
  supported_iff check_91f81fe3da07_78 x
example : tests check_91f81fe3da07_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39abc3102604_34 : Rule := ⟨"39abc3102604_34", .criminal, "构成犯罪的"⟩
theorem rule_39abc3102604_34 (x : Evidence) :
    review check_39abc3102604_34 x = .criminal ↔ supported check_39abc3102604_34 x :=
  supported_iff check_39abc3102604_34 x
example : tests check_39abc3102604_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5708e579131_44 : Rule := ⟨"f5708e579131_44", .criminal, "构成犯罪的"⟩
theorem rule_f5708e579131_44 (x : Evidence) :
    review check_f5708e579131_44 x = .criminal ↔ supported check_f5708e579131_44 x :=
  supported_iff check_f5708e579131_44 x
example : tests check_f5708e579131_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_96b796410faf_2 : Rule := ⟨"96b796410faf_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_96b796410faf_2 (x : Evidence) :
    review check_96b796410faf_2 x = .follow ↔ supported check_96b796410faf_2 x :=
  supported_iff check_96b796410faf_2 x
example : tests check_96b796410faf_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96b796410faf_60 : Rule := ⟨"96b796410faf_60", .criminal, "构成犯罪的"⟩
theorem rule_96b796410faf_60 (x : Evidence) :
    review check_96b796410faf_60 x = .criminal ↔ supported check_96b796410faf_60 x :=
  supported_iff check_96b796410faf_60 x
example : tests check_96b796410faf_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0448ab8b6778_32 : Rule := ⟨"0448ab8b6778_32", .criminal, "构成犯罪的"⟩
theorem rule_0448ab8b6778_32 (x : Evidence) :
    review check_0448ab8b6778_32 x = .criminal ↔ supported check_0448ab8b6778_32 x :=
  supported_iff check_0448ab8b6778_32 x
example : tests check_0448ab8b6778_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d63519564a1_28 : Rule := ⟨"9d63519564a1_28", .criminal, "构成犯罪的"⟩
theorem rule_9d63519564a1_28 (x : Evidence) :
    review check_9d63519564a1_28 x = .criminal ↔ supported check_9d63519564a1_28 x :=
  supported_iff check_9d63519564a1_28 x
example : tests check_9d63519564a1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d63519564a1_29 : Rule := ⟨"9d63519564a1_29", .criminal, "构成犯罪的"⟩
theorem rule_9d63519564a1_29 (x : Evidence) :
    review check_9d63519564a1_29 x = .criminal ↔ supported check_9d63519564a1_29 x :=
  supported_iff check_9d63519564a1_29 x
example : tests check_9d63519564a1_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_196bc935b676_31 : Rule := ⟨"196bc935b676_31", .criminal, "构成犯罪的"⟩
theorem rule_196bc935b676_31 (x : Evidence) :
    review check_196bc935b676_31 x = .criminal ↔ supported check_196bc935b676_31 x :=
  supported_iff check_196bc935b676_31 x
example : tests check_196bc935b676_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac0b4c0a419e_38 : Rule := ⟨"ac0b4c0a419e_38", .criminal, "构成犯罪的"⟩
theorem rule_ac0b4c0a419e_38 (x : Evidence) :
    review check_ac0b4c0a419e_38 x = .criminal ↔ supported check_ac0b4c0a419e_38 x :=
  supported_iff check_ac0b4c0a419e_38 x
example : tests check_ac0b4c0a419e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0db48b5bed72_57 : Rule := ⟨"0db48b5bed72_57", .criminal, "构成犯罪的"⟩
theorem rule_0db48b5bed72_57 (x : Evidence) :
    review check_0db48b5bed72_57 x = .criminal ↔ supported check_0db48b5bed72_57 x :=
  supported_iff check_0db48b5bed72_57 x
example : tests check_0db48b5bed72_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66d365ca3cf3_44 : Rule := ⟨"66d365ca3cf3_44", .criminal, "构成犯罪的"⟩
theorem rule_66d365ca3cf3_44 (x : Evidence) :
    review check_66d365ca3cf3_44 x = .criminal ↔ supported check_66d365ca3cf3_44 x :=
  supported_iff check_66d365ca3cf3_44 x
example : tests check_66d365ca3cf3_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36263f3e8730_51 : Rule := ⟨"36263f3e8730_51", .criminal, "构成犯罪的"⟩
theorem rule_36263f3e8730_51 (x : Evidence) :
    review check_36263f3e8730_51 x = .criminal ↔ supported check_36263f3e8730_51 x :=
  supported_iff check_36263f3e8730_51 x
example : tests check_36263f3e8730_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12c85ed2d521_45 : Rule := ⟨"12c85ed2d521_45", .criminal, "构成犯罪的"⟩
theorem rule_12c85ed2d521_45 (x : Evidence) :
    review check_12c85ed2d521_45 x = .criminal ↔ supported check_12c85ed2d521_45 x :=
  supported_iff check_12c85ed2d521_45 x
example : tests check_12c85ed2d521_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e57b1f6a8cd_41 : Rule := ⟨"9e57b1f6a8cd_41", .criminal, "构成犯罪的"⟩
theorem rule_9e57b1f6a8cd_41 (x : Evidence) :
    review check_9e57b1f6a8cd_41 x = .criminal ↔ supported check_9e57b1f6a8cd_41 x :=
  supported_iff check_9e57b1f6a8cd_41 x
example : tests check_9e57b1f6a8cd_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68fb8c479f28_37 : Rule := ⟨"68fb8c479f28_37", .criminal, "构成犯罪的"⟩
theorem rule_68fb8c479f28_37 (x : Evidence) :
    review check_68fb8c479f28_37 x = .criminal ↔ supported check_68fb8c479f28_37 x :=
  supported_iff check_68fb8c479f28_37 x
example : tests check_68fb8c479f28_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d67b3554f5c8_24 : Rule := ⟨"d67b3554f5c8_24", .criminal, "构成犯罪的"⟩
theorem rule_d67b3554f5c8_24 (x : Evidence) :
    review check_d67b3554f5c8_24 x = .criminal ↔ supported check_d67b3554f5c8_24 x :=
  supported_iff check_d67b3554f5c8_24 x
example : tests check_d67b3554f5c8_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0900a18a86fb_52 : Rule := ⟨"0900a18a86fb_52", .criminal, "构成犯罪的"⟩
theorem rule_0900a18a86fb_52 (x : Evidence) :
    review check_0900a18a86fb_52 x = .criminal ↔ supported check_0900a18a86fb_52 x :=
  supported_iff check_0900a18a86fb_52 x
example : tests check_0900a18a86fb_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06852a159302_58 : Rule := ⟨"06852a159302_58", .criminal, "构成犯罪的"⟩
theorem rule_06852a159302_58 (x : Evidence) :
    review check_06852a159302_58 x = .criminal ↔ supported check_06852a159302_58 x :=
  supported_iff check_06852a159302_58 x
example : tests check_06852a159302_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4b55fb3a4a9_66 : Rule := ⟨"d4b55fb3a4a9_66", .criminal, "构成犯罪的"⟩
theorem rule_d4b55fb3a4a9_66 (x : Evidence) :
    review check_d4b55fb3a4a9_66 x = .criminal ↔ supported check_d4b55fb3a4a9_66 x :=
  supported_iff check_d4b55fb3a4a9_66 x
example : tests check_d4b55fb3a4a9_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f312c8f03281_32 : Rule := ⟨"f312c8f03281_32", .criminal, "构成犯罪的"⟩
theorem rule_f312c8f03281_32 (x : Evidence) :
    review check_f312c8f03281_32 x = .criminal ↔ supported check_f312c8f03281_32 x :=
  supported_iff check_f312c8f03281_32 x
example : tests check_f312c8f03281_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c16d4a8301a_48 : Rule := ⟨"2c16d4a8301a_48", .criminal, "构成犯罪的"⟩
theorem rule_2c16d4a8301a_48 (x : Evidence) :
    review check_2c16d4a8301a_48 x = .criminal ↔ supported check_2c16d4a8301a_48 x :=
  supported_iff check_2c16d4a8301a_48 x
example : tests check_2c16d4a8301a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdeaff023468_61 : Rule := ⟨"fdeaff023468_61", .criminal, "构成犯罪的"⟩
theorem rule_fdeaff023468_61 (x : Evidence) :
    review check_fdeaff023468_61 x = .criminal ↔ supported check_fdeaff023468_61 x :=
  supported_iff check_fdeaff023468_61 x
example : tests check_fdeaff023468_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ea174deb3c7_41 : Rule := ⟨"1ea174deb3c7_41", .criminal, "构成犯罪的"⟩
theorem rule_1ea174deb3c7_41 (x : Evidence) :
    review check_1ea174deb3c7_41 x = .criminal ↔ supported check_1ea174deb3c7_41 x :=
  supported_iff check_1ea174deb3c7_41 x
example : tests check_1ea174deb3c7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35eaa63dfc74_53 : Rule := ⟨"35eaa63dfc74_53", .criminal, "构成犯罪的"⟩
theorem rule_35eaa63dfc74_53 (x : Evidence) :
    review check_35eaa63dfc74_53 x = .criminal ↔ supported check_35eaa63dfc74_53 x :=
  supported_iff check_35eaa63dfc74_53 x
example : tests check_35eaa63dfc74_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b478eeaee30_26 : Rule := ⟨"8b478eeaee30_26", .criminal, "构成犯罪的"⟩
theorem rule_8b478eeaee30_26 (x : Evidence) :
    review check_8b478eeaee30_26 x = .criminal ↔ supported check_8b478eeaee30_26 x :=
  supported_iff check_8b478eeaee30_26 x
example : tests check_8b478eeaee30_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4b089e6a679_69 : Rule := ⟨"f4b089e6a679_69", .criminal, "构成犯罪的"⟩
theorem rule_f4b089e6a679_69 (x : Evidence) :
    review check_f4b089e6a679_69 x = .criminal ↔ supported check_f4b089e6a679_69 x :=
  supported_iff check_f4b089e6a679_69 x
example : tests check_f4b089e6a679_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f543a1a9dfc6_49 : Rule := ⟨"f543a1a9dfc6_49", .criminal, "构成犯罪的"⟩
theorem rule_f543a1a9dfc6_49 (x : Evidence) :
    review check_f543a1a9dfc6_49 x = .criminal ↔ supported check_f543a1a9dfc6_49 x :=
  supported_iff check_f543a1a9dfc6_49 x
example : tests check_f543a1a9dfc6_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ffca3d5b83f3_24 : Rule := ⟨"ffca3d5b83f3_24", .criminal, "构成犯罪的"⟩
theorem rule_ffca3d5b83f3_24 (x : Evidence) :
    review check_ffca3d5b83f3_24 x = .criminal ↔ supported check_ffca3d5b83f3_24 x :=
  supported_iff check_ffca3d5b83f3_24 x
example : tests check_ffca3d5b83f3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5fc6387a56f_55 : Rule := ⟨"b5fc6387a56f_55", .criminal, "构成犯罪的"⟩
theorem rule_b5fc6387a56f_55 (x : Evidence) :
    review check_b5fc6387a56f_55 x = .criminal ↔ supported check_b5fc6387a56f_55 x :=
  supported_iff check_b5fc6387a56f_55 x
example : tests check_b5fc6387a56f_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19b0aed66228_55 : Rule := ⟨"19b0aed66228_55", .criminal, "构成犯罪的"⟩
theorem rule_19b0aed66228_55 (x : Evidence) :
    review check_19b0aed66228_55 x = .criminal ↔ supported check_19b0aed66228_55 x :=
  supported_iff check_19b0aed66228_55 x
example : tests check_19b0aed66228_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1465f11e94df_31 : Rule := ⟨"1465f11e94df_31", .criminal, "构成犯罪的"⟩
theorem rule_1465f11e94df_31 (x : Evidence) :
    review check_1465f11e94df_31 x = .criminal ↔ supported check_1465f11e94df_31 x :=
  supported_iff check_1465f11e94df_31 x
example : tests check_1465f11e94df_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea70e8b522a3_62 : Rule := ⟨"ea70e8b522a3_62", .criminal, "构成犯罪的"⟩
theorem rule_ea70e8b522a3_62 (x : Evidence) :
    review check_ea70e8b522a3_62 x = .criminal ↔ supported check_ea70e8b522a3_62 x :=
  supported_iff check_ea70e8b522a3_62 x
example : tests check_ea70e8b522a3_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e00354ccbff2_20 : Rule := ⟨"e00354ccbff2_20", .criminal, "构成犯罪的"⟩
theorem rule_e00354ccbff2_20 (x : Evidence) :
    review check_e00354ccbff2_20 x = .criminal ↔ supported check_e00354ccbff2_20 x :=
  supported_iff check_e00354ccbff2_20 x
example : tests check_e00354ccbff2_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3bd5ca8520a_38 : Rule := ⟨"a3bd5ca8520a_38", .criminal, "构成犯罪的"⟩
theorem rule_a3bd5ca8520a_38 (x : Evidence) :
    review check_a3bd5ca8520a_38 x = .criminal ↔ supported check_a3bd5ca8520a_38 x :=
  supported_iff check_a3bd5ca8520a_38 x
example : tests check_a3bd5ca8520a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3bd5ca8520a_39 : Rule := ⟨"a3bd5ca8520a_39", .criminal, "构成犯罪的"⟩
theorem rule_a3bd5ca8520a_39 (x : Evidence) :
    review check_a3bd5ca8520a_39 x = .criminal ↔ supported check_a3bd5ca8520a_39 x :=
  supported_iff check_a3bd5ca8520a_39 x
example : tests check_a3bd5ca8520a_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01492ff1935c_65 : Rule := ⟨"01492ff1935c_65", .criminal, "构成犯罪的"⟩
theorem rule_01492ff1935c_65 (x : Evidence) :
    review check_01492ff1935c_65 x = .criminal ↔ supported check_01492ff1935c_65 x :=
  supported_iff check_01492ff1935c_65 x
example : tests check_01492ff1935c_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01492ff1935c_72 : Rule := ⟨"01492ff1935c_72", .criminal, "构成犯罪的"⟩
theorem rule_01492ff1935c_72 (x : Evidence) :
    review check_01492ff1935c_72 x = .criminal ↔ supported check_01492ff1935c_72 x :=
  supported_iff check_01492ff1935c_72 x
example : tests check_01492ff1935c_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01492ff1935c_73 : Rule := ⟨"01492ff1935c_73", .criminal, "构成犯罪的"⟩
theorem rule_01492ff1935c_73 (x : Evidence) :
    review check_01492ff1935c_73 x = .criminal ↔ supported check_01492ff1935c_73 x :=
  supported_iff check_01492ff1935c_73 x
example : tests check_01492ff1935c_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第四十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_0f110ce352aa_41 : Rule := ⟨"0f110ce352aa_41", .criminal, "构成犯罪的"⟩
theorem rule_0f110ce352aa_41 (x : Evidence) :
    review check_0f110ce352aa_41 x = .criminal ↔ supported check_0f110ce352aa_41 x :=
  supported_iff check_0f110ce352aa_41 x
example : tests check_0f110ce352aa_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f110ce352aa_42 : Rule := ⟨"0f110ce352aa_42", .criminal, "构成犯罪的"⟩
theorem rule_0f110ce352aa_42 (x : Evidence) :
    review check_0f110ce352aa_42 x = .criminal ↔ supported check_0f110ce352aa_42 x :=
  supported_iff check_0f110ce352aa_42 x
example : tests check_0f110ce352aa_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f110ce352aa_44 : Rule := ⟨"0f110ce352aa_44", .criminal, "构成犯罪的"⟩
theorem rule_0f110ce352aa_44 (x : Evidence) :
    review check_0f110ce352aa_44 x = .criminal ↔ supported check_0f110ce352aa_44 x :=
  supported_iff check_0f110ce352aa_44 x
example : tests check_0f110ce352aa_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f69495977ac_42 : Rule := ⟨"2f69495977ac_42", .criminal, "构成犯罪的"⟩
theorem rule_2f69495977ac_42 (x : Evidence) :
    review check_2f69495977ac_42 x = .criminal ↔ supported check_2f69495977ac_42 x :=
  supported_iff check_2f69495977ac_42 x
example : tests check_2f69495977ac_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2def0354ec73_35 : Rule := ⟨"2def0354ec73_35", .criminal, "构成犯罪的"⟩
theorem rule_2def0354ec73_35 (x : Evidence) :
    review check_2def0354ec73_35 x = .criminal ↔ supported check_2def0354ec73_35 x :=
  supported_iff check_2def0354ec73_35 x
example : tests check_2def0354ec73_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f8fc2b24433_85 : Rule := ⟨"2f8fc2b24433_85", .criminal, "构成犯罪的"⟩
theorem rule_2f8fc2b24433_85 (x : Evidence) :
    review check_2f8fc2b24433_85 x = .criminal ↔ supported check_2f8fc2b24433_85 x :=
  supported_iff check_2f8fc2b24433_85 x
example : tests check_2f8fc2b24433_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27724aaca072_78 : Rule := ⟨"27724aaca072_78", .criminal, "构成犯罪的"⟩
theorem rule_27724aaca072_78 (x : Evidence) :
    review check_27724aaca072_78 x = .criminal ↔ supported check_27724aaca072_78 x :=
  supported_iff check_27724aaca072_78 x
example : tests check_27724aaca072_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ef5c8663406c_78 : Rule := ⟨"ef5c8663406c_78", .criminal, "构成犯罪的"⟩
theorem rule_ef5c8663406c_78 (x : Evidence) :
    review check_ef5c8663406c_78 x = .criminal ↔ supported check_ef5c8663406c_78 x :=
  supported_iff check_ef5c8663406c_78 x
example : tests check_ef5c8663406c_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第九十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32c322bcd58d_98 : Rule := ⟨"32c322bcd58d_98", .criminal, "构成犯罪的"⟩
theorem rule_32c322bcd58d_98 (x : Evidence) :
    review check_32c322bcd58d_98 x = .criminal ↔ supported check_32c322bcd58d_98 x :=
  supported_iff check_32c322bcd58d_98 x
example : tests check_32c322bcd58d_98 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41255d3280e0_27 : Rule := ⟨"41255d3280e0_27", .criminal, "构成犯罪的"⟩
theorem rule_41255d3280e0_27 (x : Evidence) :
    review check_41255d3280e0_27 x = .criminal ↔ supported check_41255d3280e0_27 x :=
  supported_iff check_41255d3280e0_27 x
example : tests check_41255d3280e0_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6f02c8458f9_39 : Rule := ⟨"d6f02c8458f9_39", .criminal, "构成犯罪的"⟩
theorem rule_d6f02c8458f9_39 (x : Evidence) :
    review check_d6f02c8458f9_39 x = .criminal ↔ supported check_d6f02c8458f9_39 x :=
  supported_iff check_d6f02c8458f9_39 x
example : tests check_d6f02c8458f9_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百零九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3f9693070ff_109 : Rule := ⟨"b3f9693070ff_109", .criminal, "构成犯罪的"⟩
theorem rule_b3f9693070ff_109 (x : Evidence) :
    review check_b3f9693070ff_109 x = .criminal ↔ supported check_b3f9693070ff_109 x :=
  supported_iff check_b3f9693070ff_109 x
example : tests check_b3f9693070ff_109 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dcd531c30732_75 : Rule := ⟨"dcd531c30732_75", .criminal, "构成犯罪的"⟩
theorem rule_dcd531c30732_75 (x : Evidence) :
    review check_dcd531c30732_75 x = .criminal ↔ supported check_dcd531c30732_75 x :=
  supported_iff check_dcd531c30732_75 x
example : tests check_dcd531c30732_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a8372014cb8_52 : Rule := ⟨"7a8372014cb8_52", .criminal, "构成犯罪的"⟩
theorem rule_7a8372014cb8_52 (x : Evidence) :
    review check_7a8372014cb8_52 x = .criminal ↔ supported check_7a8372014cb8_52 x :=
  supported_iff check_7a8372014cb8_52 x
example : tests check_7a8372014cb8_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98fb0441b9e6_44 : Rule := ⟨"98fb0441b9e6_44", .criminal, "构成犯罪的"⟩
theorem rule_98fb0441b9e6_44 (x : Evidence) :
    review check_98fb0441b9e6_44 x = .criminal ↔ supported check_98fb0441b9e6_44 x :=
  supported_iff check_98fb0441b9e6_44 x
example : tests check_98fb0441b9e6_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_061993441a02_75 : Rule := ⟨"061993441a02_75", .criminal, "构成犯罪的"⟩
theorem rule_061993441a02_75 (x : Evidence) :
    review check_061993441a02_75 x = .criminal ↔ supported check_061993441a02_75 x :=
  supported_iff check_061993441a02_75 x
example : tests check_061993441a02_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aee5d3896f66_43 : Rule := ⟨"aee5d3896f66_43", .criminal, "构成犯罪的"⟩
theorem rule_aee5d3896f66_43 (x : Evidence) :
    review check_aee5d3896f66_43 x = .criminal ↔ supported check_aee5d3896f66_43 x :=
  supported_iff check_aee5d3896f66_43 x
example : tests check_aee5d3896f66_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_740fc5c5dd7d_27 : Rule := ⟨"740fc5c5dd7d_27", .criminal, "构成犯罪的"⟩
theorem rule_740fc5c5dd7d_27 (x : Evidence) :
    review check_740fc5c5dd7d_27 x = .criminal ↔ supported check_740fc5c5dd7d_27 x :=
  supported_iff check_740fc5c5dd7d_27 x
example : tests check_740fc5c5dd7d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_740fc5c5dd7d_28 : Rule := ⟨"740fc5c5dd7d_28", .criminal, "构成犯罪的"⟩
theorem rule_740fc5c5dd7d_28 (x : Evidence) :
    review check_740fc5c5dd7d_28 x = .criminal ↔ supported check_740fc5c5dd7d_28 x :=
  supported_iff check_740fc5c5dd7d_28 x
example : tests check_740fc5c5dd7d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_740fc5c5dd7d_29 : Rule := ⟨"740fc5c5dd7d_29", .criminal, "构成犯罪的"⟩
theorem rule_740fc5c5dd7d_29 (x : Evidence) :
    review check_740fc5c5dd7d_29 x = .criminal ↔ supported check_740fc5c5dd7d_29 x :=
  supported_iff check_740fc5c5dd7d_29 x
example : tests check_740fc5c5dd7d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_740fc5c5dd7d_31 : Rule := ⟨"740fc5c5dd7d_31", .criminal, "构成犯罪的"⟩
theorem rule_740fc5c5dd7d_31 (x : Evidence) :
    review check_740fc5c5dd7d_31 x = .criminal ↔ supported check_740fc5c5dd7d_31 x :=
  supported_iff check_740fc5c5dd7d_31 x
example : tests check_740fc5c5dd7d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8d13eb8ca14_36 : Rule := ⟨"b8d13eb8ca14_36", .criminal, "构成犯罪的"⟩
theorem rule_b8d13eb8ca14_36 (x : Evidence) :
    review check_b8d13eb8ca14_36 x = .criminal ↔ supported check_b8d13eb8ca14_36 x :=
  supported_iff check_b8d13eb8ca14_36 x
example : tests check_b8d13eb8ca14_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83290b3f8b79_57 : Rule := ⟨"83290b3f8b79_57", .criminal, "构成犯罪的"⟩
theorem rule_83290b3f8b79_57 (x : Evidence) :
    review check_83290b3f8b79_57 x = .criminal ↔ supported check_83290b3f8b79_57 x :=
  supported_iff check_83290b3f8b79_57 x
example : tests check_83290b3f8b79_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0905180b55ea_58 : Rule := ⟨"0905180b55ea_58", .criminal, "构成犯罪的"⟩
theorem rule_0905180b55ea_58 (x : Evidence) :
    review check_0905180b55ea_58 x = .criminal ↔ supported check_0905180b55ea_58 x :=
  supported_iff check_0905180b55ea_58 x
example : tests check_0905180b55ea_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb56db333575_33 : Rule := ⟨"eb56db333575_33", .criminal, "构成犯罪的"⟩
theorem rule_eb56db333575_33 (x : Evidence) :
    review check_eb56db333575_33 x = .criminal ↔ supported check_eb56db333575_33 x :=
  supported_iff check_eb56db333575_33 x
example : tests check_eb56db333575_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5119914f213f_42 : Rule := ⟨"5119914f213f_42", .criminal, "构成犯罪的"⟩
theorem rule_5119914f213f_42 (x : Evidence) :
    review check_5119914f213f_42 x = .criminal ↔ supported check_5119914f213f_42 x :=
  supported_iff check_5119914f213f_42 x
example : tests check_5119914f213f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8611bd47808c_15 : Rule := ⟨"8611bd47808c_15", .judicial, "构成犯罪的"⟩
theorem rule_8611bd47808c_15 (x : Evidence) :
    review check_8611bd47808c_15 x = .judicial ↔ supported check_8611bd47808c_15 x :=
  supported_iff check_8611bd47808c_15 x
example : tests check_8611bd47808c_15 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8611bd47808c_17 : Rule := ⟨"8611bd47808c_17", .judicial, "构成犯罪的"⟩
theorem rule_8611bd47808c_17 (x : Evidence) :
    review check_8611bd47808c_17 x = .judicial ↔ supported check_8611bd47808c_17 x :=
  supported_iff check_8611bd47808c_17 x
example : tests check_8611bd47808c_17 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e405dbf05f4_55 : Rule := ⟨"1e405dbf05f4_55", .criminal, "构成犯罪的"⟩
theorem rule_1e405dbf05f4_55 (x : Evidence) :
    review check_1e405dbf05f4_55 x = .criminal ↔ supported check_1e405dbf05f4_55 x :=
  supported_iff check_1e405dbf05f4_55 x
example : tests check_1e405dbf05f4_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e9a8bd937d9_36 : Rule := ⟨"9e9a8bd937d9_36", .criminal, "构成犯罪的"⟩
theorem rule_9e9a8bd937d9_36 (x : Evidence) :
    review check_9e9a8bd937d9_36 x = .criminal ↔ supported check_9e9a8bd937d9_36 x :=
  supported_iff check_9e9a8bd937d9_36 x
example : tests check_9e9a8bd937d9_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b2772e0d3f8_48 : Rule := ⟨"4b2772e0d3f8_48", .criminal, "构成犯罪的"⟩
theorem rule_4b2772e0d3f8_48 (x : Evidence) :
    review check_4b2772e0d3f8_48 x = .criminal ↔ supported check_4b2772e0d3f8_48 x :=
  supported_iff check_4b2772e0d3f8_48 x
example : tests check_4b2772e0d3f8_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1006d1b24f5_67 : Rule := ⟨"f1006d1b24f5_67", .criminal, "构成犯罪的"⟩
theorem rule_f1006d1b24f5_67 (x : Evidence) :
    review check_f1006d1b24f5_67 x = .criminal ↔ supported check_f1006d1b24f5_67 x :=
  supported_iff check_f1006d1b24f5_67 x
example : tests check_f1006d1b24f5_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1006d1b24f5_68 : Rule := ⟨"f1006d1b24f5_68", .criminal, "构成犯罪的"⟩
theorem rule_f1006d1b24f5_68 (x : Evidence) :
    review check_f1006d1b24f5_68 x = .criminal ↔ supported check_f1006d1b24f5_68 x :=
  supported_iff check_f1006d1b24f5_68 x
example : tests check_f1006d1b24f5_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1bf5b9fc344_48 : Rule := ⟨"a1bf5b9fc344_48", .criminal, "构成犯罪的"⟩
theorem rule_a1bf5b9fc344_48 (x : Evidence) :
    review check_a1bf5b9fc344_48 x = .criminal ↔ supported check_a1bf5b9fc344_48 x :=
  supported_iff check_a1bf5b9fc344_48 x
example : tests check_a1bf5b9fc344_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_907ec407a9dd_49 : Rule := ⟨"907ec407a9dd_49", .criminal, "构成犯罪的"⟩
theorem rule_907ec407a9dd_49 (x : Evidence) :
    review check_907ec407a9dd_49 x = .criminal ↔ supported check_907ec407a9dd_49 x :=
  supported_iff check_907ec407a9dd_49 x
example : tests check_907ec407a9dd_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cac192cc90b_37 : Rule := ⟨"4cac192cc90b_37", .criminal, "构成犯罪的"⟩
theorem rule_4cac192cc90b_37 (x : Evidence) :
    review check_4cac192cc90b_37 x = .criminal ↔ supported check_4cac192cc90b_37 x :=
  supported_iff check_4cac192cc90b_37 x
example : tests check_4cac192cc90b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dc84a2dd00b_69 : Rule := ⟨"9dc84a2dd00b_69", .criminal, "构成犯罪的"⟩
theorem rule_9dc84a2dd00b_69 (x : Evidence) :
    review check_9dc84a2dd00b_69 x = .criminal ↔ supported check_9dc84a2dd00b_69 x :=
  supported_iff check_9dc84a2dd00b_69 x
example : tests check_9dc84a2dd00b_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf1ce8b61574_34 : Rule := ⟨"cf1ce8b61574_34", .criminal, "构成犯罪的"⟩
theorem rule_cf1ce8b61574_34 (x : Evidence) :
    review check_cf1ce8b61574_34 x = .criminal ↔ supported check_cf1ce8b61574_34 x :=
  supported_iff check_cf1ce8b61574_34 x
example : tests check_cf1ce8b61574_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9139632c2e46_45 : Rule := ⟨"9139632c2e46_45", .criminal, "构成犯罪的"⟩
theorem rule_9139632c2e46_45 (x : Evidence) :
    review check_9139632c2e46_45 x = .criminal ↔ supported check_9139632c2e46_45 x :=
  supported_iff check_9139632c2e46_45 x
example : tests check_9139632c2e46_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d307f81e550e_47 : Rule := ⟨"d307f81e550e_47", .criminal, "构成犯罪的"⟩
theorem rule_d307f81e550e_47 (x : Evidence) :
    review check_d307f81e550e_47 x = .criminal ↔ supported check_d307f81e550e_47 x :=
  supported_iff check_d307f81e550e_47 x
example : tests check_d307f81e550e_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b2c6d067d90_54 : Rule := ⟨"4b2c6d067d90_54", .criminal, "构成犯罪的"⟩
theorem rule_4b2c6d067d90_54 (x : Evidence) :
    review check_4b2c6d067d90_54 x = .criminal ↔ supported check_4b2c6d067d90_54 x :=
  supported_iff check_4b2c6d067d90_54 x
example : tests check_4b2c6d067d90_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a74ae414596f_24 : Rule := ⟨"a74ae414596f_24", .criminal, "构成犯罪的"⟩
theorem rule_a74ae414596f_24 (x : Evidence) :
    review check_a74ae414596f_24 x = .criminal ↔ supported check_a74ae414596f_24 x :=
  supported_iff check_a74ae414596f_24 x
example : tests check_a74ae414596f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a74ae414596f_25 : Rule := ⟨"a74ae414596f_25", .criminal, "构成犯罪的"⟩
theorem rule_a74ae414596f_25 (x : Evidence) :
    review check_a74ae414596f_25 x = .criminal ↔ supported check_a74ae414596f_25 x :=
  supported_iff check_a74ae414596f_25 x
example : tests check_a74ae414596f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5e4a3629762_49 : Rule := ⟨"e5e4a3629762_49", .criminal, "构成犯罪的"⟩
theorem rule_e5e4a3629762_49 (x : Evidence) :
    review check_e5e4a3629762_49 x = .criminal ↔ supported check_e5e4a3629762_49 x :=
  supported_iff check_e5e4a3629762_49 x
example : tests check_e5e4a3629762_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b2d1807d4ea_27 : Rule := ⟨"2b2d1807d4ea_27", .criminal, "构成犯罪的"⟩
theorem rule_2b2d1807d4ea_27 (x : Evidence) :
    review check_2b2d1807d4ea_27 x = .criminal ↔ supported check_2b2d1807d4ea_27 x :=
  supported_iff check_2b2d1807d4ea_27 x
example : tests check_2b2d1807d4ea_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b2d1807d4ea_29 : Rule := ⟨"2b2d1807d4ea_29", .criminal, "构成犯罪的"⟩
theorem rule_2b2d1807d4ea_29 (x : Evidence) :
    review check_2b2d1807d4ea_29 x = .criminal ↔ supported check_2b2d1807d4ea_29 x :=
  supported_iff check_2b2d1807d4ea_29 x
example : tests check_2b2d1807d4ea_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebdd3694c9a4_60 : Rule := ⟨"ebdd3694c9a4_60", .criminal, "构成犯罪的"⟩
theorem rule_ebdd3694c9a4_60 (x : Evidence) :
    review check_ebdd3694c9a4_60 x = .criminal ↔ supported check_ebdd3694c9a4_60 x :=
  supported_iff check_ebdd3694c9a4_60 x
example : tests check_ebdd3694c9a4_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6e0eb5eba3b_25 : Rule := ⟨"f6e0eb5eba3b_25", .criminal, "构成犯罪的"⟩
theorem rule_f6e0eb5eba3b_25 (x : Evidence) :
    review check_f6e0eb5eba3b_25 x = .criminal ↔ supported check_f6e0eb5eba3b_25 x :=
  supported_iff check_f6e0eb5eba3b_25 x
example : tests check_f6e0eb5eba3b_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6e0eb5eba3b_26 : Rule := ⟨"f6e0eb5eba3b_26", .criminal, "构成犯罪的"⟩
theorem rule_f6e0eb5eba3b_26 (x : Evidence) :
    review check_f6e0eb5eba3b_26 x = .criminal ↔ supported check_f6e0eb5eba3b_26 x :=
  supported_iff check_f6e0eb5eba3b_26 x
example : tests check_f6e0eb5eba3b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6e0eb5eba3b_27 : Rule := ⟨"f6e0eb5eba3b_27", .criminal, "构成犯罪的"⟩
theorem rule_f6e0eb5eba3b_27 (x : Evidence) :
    review check_f6e0eb5eba3b_27 x = .criminal ↔ supported check_f6e0eb5eba3b_27 x :=
  supported_iff check_f6e0eb5eba3b_27 x
example : tests check_f6e0eb5eba3b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6e0eb5eba3b_28 : Rule := ⟨"f6e0eb5eba3b_28", .criminal, "构成犯罪的"⟩
theorem rule_f6e0eb5eba3b_28 (x : Evidence) :
    review check_f6e0eb5eba3b_28 x = .criminal ↔ supported check_f6e0eb5eba3b_28 x :=
  supported_iff check_f6e0eb5eba3b_28 x
example : tests check_f6e0eb5eba3b_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_455e1f8db19a_77 : Rule := ⟨"455e1f8db19a_77", .criminal, "构成犯罪的"⟩
theorem rule_455e1f8db19a_77 (x : Evidence) :
    review check_455e1f8db19a_77 x = .criminal ↔ supported check_455e1f8db19a_77 x :=
  supported_iff check_455e1f8db19a_77 x
example : tests check_455e1f8db19a_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第八十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18b607b76238_88 : Rule := ⟨"18b607b76238_88", .criminal, "构成犯罪的"⟩
theorem rule_18b607b76238_88 (x : Evidence) :
    review check_18b607b76238_88 x = .criminal ↔ supported check_18b607b76238_88 x :=
  supported_iff check_18b607b76238_88 x
example : tests check_18b607b76238_88 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_feef28811da8_63 : Rule := ⟨"feef28811da8_63", .criminal, "构成犯罪的"⟩
theorem rule_feef28811da8_63 (x : Evidence) :
    review check_feef28811da8_63 x = .criminal ↔ supported check_feef28811da8_63 x :=
  supported_iff check_feef28811da8_63 x
example : tests check_feef28811da8_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_feef28811da8_64 : Rule := ⟨"feef28811da8_64", .criminal, "构成犯罪的"⟩
theorem rule_feef28811da8_64 (x : Evidence) :
    review check_feef28811da8_64 x = .criminal ↔ supported check_feef28811da8_64 x :=
  supported_iff check_feef28811da8_64 x
example : tests check_feef28811da8_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b498fa8ea938_50 : Rule := ⟨"b498fa8ea938_50", .criminal, "构成犯罪的"⟩
theorem rule_b498fa8ea938_50 (x : Evidence) :
    review check_b498fa8ea938_50 x = .criminal ↔ supported check_b498fa8ea938_50 x :=
  supported_iff check_b498fa8ea938_50 x
example : tests check_b498fa8ea938_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d56e5c5938b_46 : Rule := ⟨"6d56e5c5938b_46", .criminal, "构成犯罪的"⟩
theorem rule_6d56e5c5938b_46 (x : Evidence) :
    review check_6d56e5c5938b_46 x = .criminal ↔ supported check_6d56e5c5938b_46 x :=
  supported_iff check_6d56e5c5938b_46 x
example : tests check_6d56e5c5938b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ff5b670963e_28 : Rule := ⟨"1ff5b670963e_28", .criminal, "构成犯罪的"⟩
theorem rule_1ff5b670963e_28 (x : Evidence) :
    review check_1ff5b670963e_28 x = .criminal ↔ supported check_1ff5b670963e_28 x :=
  supported_iff check_1ff5b670963e_28 x
example : tests check_1ff5b670963e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbafc62abd6b_39 : Rule := ⟨"bbafc62abd6b_39", .criminal, "构成犯罪的"⟩
theorem rule_bbafc62abd6b_39 (x : Evidence) :
    review check_bbafc62abd6b_39 x = .criminal ↔ supported check_bbafc62abd6b_39 x :=
  supported_iff check_bbafc62abd6b_39 x
example : tests check_bbafc62abd6b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c196b277867_44 : Rule := ⟨"8c196b277867_44", .criminal, "构成犯罪的"⟩
theorem rule_8c196b277867_44 (x : Evidence) :
    review check_8c196b277867_44 x = .criminal ↔ supported check_8c196b277867_44 x :=
  supported_iff check_8c196b277867_44 x
example : tests check_8c196b277867_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca4ab8dafed7_46 : Rule := ⟨"ca4ab8dafed7_46", .criminal, "构成犯罪的"⟩
theorem rule_ca4ab8dafed7_46 (x : Evidence) :
    review check_ca4ab8dafed7_46 x = .criminal ↔ supported check_ca4ab8dafed7_46 x :=
  supported_iff check_ca4ab8dafed7_46 x
example : tests check_ca4ab8dafed7_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a9b6a3c3d84_64 : Rule := ⟨"0a9b6a3c3d84_64", .criminal, "构成犯罪的"⟩
theorem rule_0a9b6a3c3d84_64 (x : Evidence) :
    review check_0a9b6a3c3d84_64 x = .criminal ↔ supported check_0a9b6a3c3d84_64 x :=
  supported_iff check_0a9b6a3c3d84_64 x
example : tests check_0a9b6a3c3d84_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8399a4da9b8_37 : Rule := ⟨"f8399a4da9b8_37", .criminal, "构成犯罪的"⟩
theorem rule_f8399a4da9b8_37 (x : Evidence) :
    review check_f8399a4da9b8_37 x = .criminal ↔ supported check_f8399a4da9b8_37 x :=
  supported_iff check_f8399a4da9b8_37 x
example : tests check_f8399a4da9b8_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8399a4da9b8_38 : Rule := ⟨"f8399a4da9b8_38", .criminal, "构成犯罪的"⟩
theorem rule_f8399a4da9b8_38 (x : Evidence) :
    review check_f8399a4da9b8_38 x = .criminal ↔ supported check_f8399a4da9b8_38 x :=
  supported_iff check_f8399a4da9b8_38 x
example : tests check_f8399a4da9b8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8399a4da9b8_39 : Rule := ⟨"f8399a4da9b8_39", .criminal, "构成犯罪的"⟩
theorem rule_f8399a4da9b8_39 (x : Evidence) :
    review check_f8399a4da9b8_39 x = .criminal ↔ supported check_f8399a4da9b8_39 x :=
  supported_iff check_f8399a4da9b8_39 x
example : tests check_f8399a4da9b8_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e34661575be_23 : Rule := ⟨"3e34661575be_23", .criminal, "构成犯罪的"⟩
theorem rule_3e34661575be_23 (x : Evidence) :
    review check_3e34661575be_23 x = .criminal ↔ supported check_3e34661575be_23 x :=
  supported_iff check_3e34661575be_23 x
example : tests check_3e34661575be_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e34661575be_24 : Rule := ⟨"3e34661575be_24", .criminal, "构成犯罪的"⟩
theorem rule_3e34661575be_24 (x : Evidence) :
    review check_3e34661575be_24 x = .criminal ↔ supported check_3e34661575be_24 x :=
  supported_iff check_3e34661575be_24 x
example : tests check_3e34661575be_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e34661575be_25 : Rule := ⟨"3e34661575be_25", .criminal, "构成犯罪的"⟩
theorem rule_3e34661575be_25 (x : Evidence) :
    review check_3e34661575be_25 x = .criminal ↔ supported check_3e34661575be_25 x :=
  supported_iff check_3e34661575be_25 x
example : tests check_3e34661575be_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e34661575be_26 : Rule := ⟨"3e34661575be_26", .criminal, "构成犯罪的"⟩
theorem rule_3e34661575be_26 (x : Evidence) :
    review check_3e34661575be_26 x = .criminal ↔ supported check_3e34661575be_26 x :=
  supported_iff check_3e34661575be_26 x
example : tests check_3e34661575be_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67c8054eef66_32 : Rule := ⟨"67c8054eef66_32", .criminal, "构成犯罪的"⟩
theorem rule_67c8054eef66_32 (x : Evidence) :
    review check_67c8054eef66_32 x = .criminal ↔ supported check_67c8054eef66_32 x :=
  supported_iff check_67c8054eef66_32 x
example : tests check_67c8054eef66_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb974b80623e_38 : Rule := ⟨"bb974b80623e_38", .criminal, "构成犯罪的"⟩
theorem rule_bb974b80623e_38 (x : Evidence) :
    review check_bb974b80623e_38 x = .criminal ↔ supported check_bb974b80623e_38 x :=
  supported_iff check_bb974b80623e_38 x
example : tests check_bb974b80623e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_460ee8a1af61_24 : Rule := ⟨"460ee8a1af61_24", .criminal, "构成犯罪的"⟩
theorem rule_460ee8a1af61_24 (x : Evidence) :
    review check_460ee8a1af61_24 x = .criminal ↔ supported check_460ee8a1af61_24 x :=
  supported_iff check_460ee8a1af61_24 x
example : tests check_460ee8a1af61_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25760ed43daa_58 : Rule := ⟨"25760ed43daa_58", .criminal, "构成犯罪的"⟩
theorem rule_25760ed43daa_58 (x : Evidence) :
    review check_25760ed43daa_58 x = .criminal ↔ supported check_25760ed43daa_58 x :=
  supported_iff check_25760ed43daa_58 x
example : tests check_25760ed43daa_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92768b507d8b_59 : Rule := ⟨"92768b507d8b_59", .criminal, "构成犯罪的"⟩
theorem rule_92768b507d8b_59 (x : Evidence) :
    review check_92768b507d8b_59 x = .criminal ↔ supported check_92768b507d8b_59 x :=
  supported_iff check_92768b507d8b_59 x
example : tests check_92768b507d8b_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
