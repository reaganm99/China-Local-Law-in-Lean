import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_fd93cda3a578_37 : Rule := ⟨"fd93cda3a578_37", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_fd93cda3a578_37 (x : Evidence) :
    review check_fd93cda3a578_37 x = .follow ↔ supported check_fd93cda3a578_37 x :=
  supported_iff check_fd93cda3a578_37 x
example : tests check_fd93cda3a578_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_44591fc634ca_34 : Rule := ⟨"44591fc634ca_34", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_44591fc634ca_34 (x : Evidence) :
    review check_44591fc634ca_34 x = .follow ↔ supported check_44591fc634ca_34 x :=
  supported_iff check_44591fc634ca_34 x
example : tests check_44591fc634ca_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第七十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_aafa900937ca_71 : Rule := ⟨"aafa900937ca_71", .regulations, "法律、法规另有规定的"⟩
theorem rule_aafa900937ca_71 (x : Evidence) :
    review check_aafa900937ca_71 x = .follow ↔ supported check_aafa900937ca_71 x :=
  supported_iff check_aafa900937ca_71 x
example : tests check_aafa900937ca_71 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5fd4f1b8ea7f_41 : Rule := ⟨"5fd4f1b8ea7f_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5fd4f1b8ea7f_41 (x : Evidence) :
    review check_5fd4f1b8ea7f_41 x = .follow ↔ supported check_5fd4f1b8ea7f_41 x :=
  supported_iff check_5fd4f1b8ea7f_41 x
example : tests check_5fd4f1b8ea7f_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2b41c3236617_38 : Rule := ⟨"2b41c3236617_38", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_2b41c3236617_38 (x : Evidence) :
    review check_2b41c3236617_38 x = .follow ↔ supported check_2b41c3236617_38 x :=
  supported_iff check_2b41c3236617_38 x
example : tests check_2b41c3236617_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ec88b77a0d40_22 : Rule := ⟨"ec88b77a0d40_22", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ec88b77a0d40_22 (x : Evidence) :
    review check_ec88b77a0d40_22 x = .follow ↔ supported check_ec88b77a0d40_22 x :=
  supported_iff check_ec88b77a0d40_22 x
example : tests check_ec88b77a0d40_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_a88d2e34a41d_19 : Rule := ⟨"a88d2e34a41d_19", .regulations, "法律、法规另有规定的"⟩
theorem rule_a88d2e34a41d_19 (x : Evidence) :
    review check_a88d2e34a41d_19 x = .follow ↔ supported check_a88d2e34a41d_19 x :=
  supported_iff check_a88d2e34a41d_19 x
example : tests check_a88d2e34a41d_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c70095156d47_23 : Rule := ⟨"c70095156d47_23", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c70095156d47_23 (x : Evidence) :
    review check_c70095156d47_23 x = .follow ↔ supported check_c70095156d47_23 x :=
  supported_iff check_c70095156d47_23 x
example : tests check_c70095156d47_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bad9d2312979_20 : Rule := ⟨"bad9d2312979_20", .criminal, "构成犯罪的"⟩
theorem rule_bad9d2312979_20 (x : Evidence) :
    review check_bad9d2312979_20 x = .criminal ↔ supported check_bad9d2312979_20 x :=
  supported_iff check_bad9d2312979_20 x
example : tests check_bad9d2312979_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bad9d2312979_21 : Rule := ⟨"bad9d2312979_21", .criminal, "构成犯罪的"⟩
theorem rule_bad9d2312979_21 (x : Evidence) :
    review check_bad9d2312979_21 x = .criminal ↔ supported check_bad9d2312979_21 x :=
  supported_iff check_bad9d2312979_21 x
example : tests check_bad9d2312979_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4c9598dcd48e_32 : Rule := ⟨"4c9598dcd48e_32", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4c9598dcd48e_32 (x : Evidence) :
    review check_4c9598dcd48e_32 x = .follow ↔ supported check_4c9598dcd48e_32 x :=
  supported_iff check_4c9598dcd48e_32 x
example : tests check_4c9598dcd48e_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ee8c05b55d4d_45 : Rule := ⟨"ee8c05b55d4d_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ee8c05b55d4d_45 (x : Evidence) :
    review check_ee8c05b55d4d_45 x = .follow ↔ supported check_ee8c05b55d4d_45 x :=
  supported_iff check_ee8c05b55d4d_45 x
example : tests check_ee8c05b55d4d_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f429f881d0e9_61 : Rule := ⟨"f429f881d0e9_61", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f429f881d0e9_61 (x : Evidence) :
    review check_f429f881d0e9_61 x = .follow ↔ supported check_f429f881d0e9_61 x :=
  supported_iff check_f429f881d0e9_61 x
example : tests check_f429f881d0e9_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9df9ff1376d5_37 : Rule := ⟨"9df9ff1376d5_37", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_9df9ff1376d5_37 (x : Evidence) :
    review check_9df9ff1376d5_37 x = .follow ↔ supported check_9df9ff1376d5_37 x :=
  supported_iff check_9df9ff1376d5_37 x
example : tests check_9df9ff1376d5_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8b551e7085db_39 : Rule := ⟨"8b551e7085db_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8b551e7085db_39 (x : Evidence) :
    review check_8b551e7085db_39 x = .follow ↔ supported check_8b551e7085db_39 x :=
  supported_iff check_8b551e7085db_39 x
example : tests check_8b551e7085db_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3c7f56a488ab_31 : Rule := ⟨"3c7f56a488ab_31", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_3c7f56a488ab_31 (x : Evidence) :
    review check_3c7f56a488ab_31 x = .follow ↔ supported check_3c7f56a488ab_31 x :=
  supported_iff check_3c7f56a488ab_31 x
example : tests check_3c7f56a488ab_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c61c57343173_45 : Rule := ⟨"c61c57343173_45", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c61c57343173_45 (x : Evidence) :
    review check_c61c57343173_45 x = .follow ↔ supported check_c61c57343173_45 x :=
  supported_iff check_c61c57343173_45 x
example : tests check_c61c57343173_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0dc2fec6ae05_29 : Rule := ⟨"0dc2fec6ae05_29", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_0dc2fec6ae05_29 (x : Evidence) :
    review check_0dc2fec6ae05_29 x = .follow ↔ supported check_0dc2fec6ae05_29 x :=
  supported_iff check_0dc2fec6ae05_29 x
example : tests check_0dc2fec6ae05_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6703b884312d_23 : Rule := ⟨"6703b884312d_23", .criminal, "构成犯罪的"⟩
theorem rule_6703b884312d_23 (x : Evidence) :
    review check_6703b884312d_23 x = .criminal ↔ supported check_6703b884312d_23 x :=
  supported_iff check_6703b884312d_23 x
example : tests check_6703b884312d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6703b884312d_27 : Rule := ⟨"6703b884312d_27", .criminal, "构成犯罪的"⟩
theorem rule_6703b884312d_27 (x : Evidence) :
    review check_6703b884312d_27 x = .criminal ↔ supported check_6703b884312d_27 x :=
  supported_iff check_6703b884312d_27 x
example : tests check_6703b884312d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第七十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_113683b3c590_72 : Rule := ⟨"113683b3c590_72", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_113683b3c590_72 (x : Evidence) :
    review check_113683b3c590_72 x = .follow ↔ supported check_113683b3c590_72 x :=
  supported_iff check_113683b3c590_72 x
example : tests check_113683b3c590_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第七十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_20990d653258_73 : Rule := ⟨"20990d653258_73", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_20990d653258_73 (x : Evidence) :
    review check_20990d653258_73 x = .follow ↔ supported check_20990d653258_73 x :=
  supported_iff check_20990d653258_73 x
example : tests check_20990d653258_73 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdf4e9e1e583_57 : Rule := ⟨"fdf4e9e1e583_57", .criminal, "构成犯罪的"⟩
theorem rule_fdf4e9e1e583_57 (x : Evidence) :
    review check_fdf4e9e1e583_57 x = .criminal ↔ supported check_fdf4e9e1e583_57 x :=
  supported_iff check_fdf4e9e1e583_57 x
example : tests check_fdf4e9e1e583_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4e65d7c4a9f_12 : Rule := ⟨"e4e65d7c4a9f_12", .criminal, "构成犯罪的"⟩
theorem rule_e4e65d7c4a9f_12 (x : Evidence) :
    review check_e4e65d7c4a9f_12 x = .criminal ↔ supported check_e4e65d7c4a9f_12 x :=
  supported_iff check_e4e65d7c4a9f_12 x
example : tests check_e4e65d7c4a9f_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d102e837a934_44 : Rule := ⟨"d102e837a934_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d102e837a934_44 (x : Evidence) :
    review check_d102e837a934_44 x = .follow ↔ supported check_d102e837a934_44 x :=
  supported_iff check_d102e837a934_44 x
example : tests check_d102e837a934_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fb6b8ec3676f_42 : Rule := ⟨"fb6b8ec3676f_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fb6b8ec3676f_42 (x : Evidence) :
    review check_fb6b8ec3676f_42 x = .follow ↔ supported check_fb6b8ec3676f_42 x :=
  supported_iff check_fb6b8ec3676f_42 x
example : tests check_fb6b8ec3676f_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ebf144c54044_24 : Rule := ⟨"ebf144c54044_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ebf144c54044_24 (x : Evidence) :
    review check_ebf144c54044_24 x = .follow ↔ supported check_ebf144c54044_24 x :=
  supported_iff check_ebf144c54044_24 x
example : tests check_ebf144c54044_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_999769ae7558_57 : Rule := ⟨"999769ae7558_57", .criminal, "构成犯罪的"⟩
theorem rule_999769ae7558_57 (x : Evidence) :
    review check_999769ae7558_57 x = .criminal ↔ supported check_999769ae7558_57 x :=
  supported_iff check_999769ae7558_57 x
example : tests check_999769ae7558_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_999769ae7558_58 : Rule := ⟨"999769ae7558_58", .criminal, "构成犯罪的"⟩
theorem rule_999769ae7558_58 (x : Evidence) :
    review check_999769ae7558_58 x = .criminal ↔ supported check_999769ae7558_58 x :=
  supported_iff check_999769ae7558_58 x
example : tests check_999769ae7558_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7ec8d810156a_50 : Rule := ⟨"7ec8d810156a_50", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_7ec8d810156a_50 (x : Evidence) :
    review check_7ec8d810156a_50 x = .follow ↔ supported check_7ec8d810156a_50 x :=
  supported_iff check_7ec8d810156a_50 x
example : tests check_7ec8d810156a_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第五十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_709a0cf85ff7_53 : Rule := ⟨"709a0cf85ff7_53", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_709a0cf85ff7_53 (x : Evidence) :
    review check_709a0cf85ff7_53 x = .follow ↔ supported check_709a0cf85ff7_53 x :=
  supported_iff check_709a0cf85ff7_53 x
example : tests check_709a0cf85ff7_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十五条（节选）　违反本条例的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_a0564e1806c3_35 : Rule := ⟨"a0564e1806c3_35", .regulations, "违反本条例的其他行为，法律、法规已有规定的"⟩
theorem rule_a0564e1806c3_35 (x : Evidence) :
    review check_a0564e1806c3_35 x = .follow ↔ supported check_a0564e1806c3_35 x :=
  supported_iff check_a0564e1806c3_35 x
example : tests check_a0564e1806c3_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1fe73089caaf_41 : Rule := ⟨"1fe73089caaf_41", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_1fe73089caaf_41 (x : Evidence) :
    review check_1fe73089caaf_41 x = .follow ↔ supported check_1fe73089caaf_41 x :=
  supported_iff check_1fe73089caaf_41 x
example : tests check_1fe73089caaf_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9deddc531d50_16 : Rule := ⟨"9deddc531d50_16", .criminal, "构成犯罪的"⟩
theorem rule_9deddc531d50_16 (x : Evidence) :
    review check_9deddc531d50_16 x = .criminal ↔ supported check_9deddc531d50_16 x :=
  supported_iff check_9deddc531d50_16 x
example : tests check_9deddc531d50_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第十三条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_700df2560ef4_13 : Rule := ⟨"700df2560ef4_13", .criminal, "构成犯罪的"⟩
theorem rule_700df2560ef4_13 (x : Evidence) :
    review check_700df2560ef4_13 x = .criminal ↔ supported check_700df2560ef4_13 x :=
  supported_iff check_700df2560ef4_13 x
example : tests check_700df2560ef4_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_700df2560ef4_14 : Rule := ⟨"700df2560ef4_14", .criminal, "构成犯罪的"⟩
theorem rule_700df2560ef4_14 (x : Evidence) :
    review check_700df2560ef4_14 x = .criminal ↔ supported check_700df2560ef4_14 x :=
  supported_iff check_700df2560ef4_14 x
example : tests check_700df2560ef4_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4188d2d5268c_49 : Rule := ⟨"4188d2d5268c_49", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4188d2d5268c_49 (x : Evidence) :
    review check_4188d2d5268c_49 x = .follow ↔ supported check_4188d2d5268c_49 x :=
  supported_iff check_4188d2d5268c_49 x
example : tests check_4188d2d5268c_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第九十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_82d30cd49249_96 : Rule := ⟨"82d30cd49249_96", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_82d30cd49249_96 (x : Evidence) :
    review check_82d30cd49249_96 x = .follow ↔ supported check_82d30cd49249_96 x :=
  supported_iff check_82d30cd49249_96 x
example : tests check_82d30cd49249_96 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_946588ca726c_37 : Rule := ⟨"946588ca726c_37", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_946588ca726c_37 (x : Evidence) :
    review check_946588ca726c_37 x = .follow ↔ supported check_946588ca726c_37 x :=
  supported_iff check_946588ca726c_37 x
example : tests check_946588ca726c_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_dc9e860d555c_57 : Rule := ⟨"dc9e860d555c_57", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_dc9e860d555c_57 (x : Evidence) :
    review check_dc9e860d555c_57 x = .follow ↔ supported check_dc9e860d555c_57 x :=
  supported_iff check_dc9e860d555c_57 x
example : tests check_dc9e860d555c_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f0914e60044f_17 : Rule := ⟨"f0914e60044f_17", .regulations, "法律、法规另有规定的"⟩
theorem rule_f0914e60044f_17 (x : Evidence) :
    review check_f0914e60044f_17 x = .follow ↔ supported check_f0914e60044f_17 x :=
  supported_iff check_f0914e60044f_17 x
example : tests check_f0914e60044f_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f0914e60044f_59 : Rule := ⟨"f0914e60044f_59", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_f0914e60044f_59 (x : Evidence) :
    review check_f0914e60044f_59 x = .follow ↔ supported check_f0914e60044f_59 x :=
  supported_iff check_f0914e60044f_59 x
example : tests check_f0914e60044f_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62f076ed3d17_38 : Rule := ⟨"62f076ed3d17_38", .criminal, "构成犯罪的"⟩
theorem rule_62f076ed3d17_38 (x : Evidence) :
    review check_62f076ed3d17_38 x = .criminal ↔ supported check_62f076ed3d17_38 x :=
  supported_iff check_62f076ed3d17_38 x
example : tests check_62f076ed3d17_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_007131cf00a5_10 : Rule := ⟨"007131cf00a5_10", .regulations, "法律、法规另有规定的"⟩
theorem rule_007131cf00a5_10 (x : Evidence) :
    review check_007131cf00a5_10 x = .follow ↔ supported check_007131cf00a5_10 x :=
  supported_iff check_007131cf00a5_10 x
example : tests check_007131cf00a5_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_007131cf00a5_33 : Rule := ⟨"007131cf00a5_33", .criminal, "构成犯罪的"⟩
theorem rule_007131cf00a5_33 (x : Evidence) :
    review check_007131cf00a5_33 x = .criminal ↔ supported check_007131cf00a5_33 x :=
  supported_iff check_007131cf00a5_33 x
example : tests check_007131cf00a5_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_0cf9e7f12707_2 : Rule := ⟨"0cf9e7f12707_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_0cf9e7f12707_2 (x : Evidence) :
    review check_0cf9e7f12707_2 x = .follow ↔ supported check_0cf9e7f12707_2 x :=
  supported_iff check_0cf9e7f12707_2 x
example : tests check_0cf9e7f12707_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_096caa27ca8f_40 : Rule := ⟨"096caa27ca8f_40", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_096caa27ca8f_40 (x : Evidence) :
    review check_096caa27ca8f_40 x = .follow ↔ supported check_096caa27ca8f_40 x :=
  supported_iff check_096caa27ca8f_40 x
example : tests check_096caa27ca8f_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c42001855f0_36 : Rule := ⟨"1c42001855f0_36", .criminal, "构成犯罪的"⟩
theorem rule_1c42001855f0_36 (x : Evidence) :
    review check_1c42001855f0_36 x = .criminal ↔ supported check_1c42001855f0_36 x :=
  supported_iff check_1c42001855f0_36 x
example : tests check_1c42001855f0_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
