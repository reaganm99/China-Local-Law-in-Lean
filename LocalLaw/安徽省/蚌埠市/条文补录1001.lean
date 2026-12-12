import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_95f0f617c283_47 : Rule := ⟨"95f0f617c283_47", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_95f0f617c283_47 (x : Evidence) :
    review check_95f0f617c283_47 x = .follow ↔ supported check_95f0f617c283_47 x :=
  supported_iff check_95f0f617c283_47 x
example : tests check_95f0f617c283_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee42c72bc1f9_32 : Rule := ⟨"ee42c72bc1f9_32", .criminal, "构成犯罪的"⟩
theorem rule_ee42c72bc1f9_32 (x : Evidence) :
    review check_ee42c72bc1f9_32 x = .criminal ↔ supported check_ee42c72bc1f9_32 x :=
  supported_iff check_ee42c72bc1f9_32 x
example : tests check_ee42c72bc1f9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_43cdc5e12ee2_34 : Rule := ⟨"43cdc5e12ee2_34", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_43cdc5e12ee2_34 (x : Evidence) :
    review check_43cdc5e12ee2_34 x = .follow ↔ supported check_43cdc5e12ee2_34 x :=
  supported_iff check_43cdc5e12ee2_34 x
example : tests check_43cdc5e12ee2_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_2746e1b58431_22 : Rule := ⟨"2746e1b58431_22", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_2746e1b58431_22 (x : Evidence) :
    review check_2746e1b58431_22 x = .follow ↔ supported check_2746e1b58431_22 x :=
  supported_iff check_2746e1b58431_22 x
example : tests check_2746e1b58431_22 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a7985cd02ea_25 : Rule := ⟨"9a7985cd02ea_25", .criminal, "构成犯罪的"⟩
theorem rule_9a7985cd02ea_25 (x : Evidence) :
    review check_9a7985cd02ea_25 x = .criminal ↔ supported check_9a7985cd02ea_25 x :=
  supported_iff check_9a7985cd02ea_25 x
example : tests check_9a7985cd02ea_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_06a49b6dc57f_48 : Rule := ⟨"06a49b6dc57f_48", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_06a49b6dc57f_48 (x : Evidence) :
    review check_06a49b6dc57f_48 x = .follow ↔ supported check_06a49b6dc57f_48 x :=
  supported_iff check_06a49b6dc57f_48 x
example : tests check_06a49b6dc57f_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28538618fb8a_36 : Rule := ⟨"28538618fb8a_36", .criminal, "构成犯罪的"⟩
theorem rule_28538618fb8a_36 (x : Evidence) :
    review check_28538618fb8a_36 x = .criminal ↔ supported check_28538618fb8a_36 x :=
  supported_iff check_28538618fb8a_36 x
example : tests check_28538618fb8a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6d5f6a366d15_26 : Rule := ⟨"6d5f6a366d15_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6d5f6a366d15_26 (x : Evidence) :
    review check_6d5f6a366d15_26 x = .follow ↔ supported check_6d5f6a366d15_26 x :=
  supported_iff check_6d5f6a366d15_26 x
example : tests check_6d5f6a366d15_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_6bc60f43a4a2_32 : Rule := ⟨"6bc60f43a4a2_32", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_6bc60f43a4a2_32 (x : Evidence) :
    review check_6bc60f43a4a2_32 x = .follow ↔ supported check_6bc60f43a4a2_32 x :=
  supported_iff check_6bc60f43a4a2_32 x
example : tests check_6bc60f43a4a2_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第十五条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e43c8de0c809_15 : Rule := ⟨"e43c8de0c809_15", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e43c8de0c809_15 (x : Evidence) :
    review check_e43c8de0c809_15 x = .follow ↔ supported check_e43c8de0c809_15 x :=
  supported_iff check_e43c8de0c809_15 x
example : tests check_e43c8de0c809_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定。
法律法规转致
-/
def check_58d3bbc0e1b1_40 : Rule := ⟨"58d3bbc0e1b1_40", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_58d3bbc0e1b1_40 (x : Evidence) :
    review check_58d3bbc0e1b1_40 x = .follow ↔ supported check_58d3bbc0e1b1_40 x :=
  supported_iff check_58d3bbc0e1b1_40 x
example : tests check_58d3bbc0e1b1_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_c1217b4f2188_30 : Rule := ⟨"c1217b4f2188_30", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_c1217b4f2188_30 (x : Evidence) :
    review check_c1217b4f2188_30 x = .follow ↔ supported check_c1217b4f2188_30 x :=
  supported_iff check_c1217b4f2188_30 x
example : tests check_c1217b4f2188_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71a5902281b4_40 : Rule := ⟨"71a5902281b4_40", .criminal, "构成犯罪的"⟩
theorem rule_71a5902281b4_40 (x : Evidence) :
    review check_71a5902281b4_40 x = .criminal ↔ supported check_71a5902281b4_40 x :=
  supported_iff check_71a5902281b4_40 x
example : tests check_71a5902281b4_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_ec22b26bd359_31 : Rule := ⟨"ec22b26bd359_31", .criminal, "构成犯罪的"⟩
theorem rule_ec22b26bd359_31 (x : Evidence) :
    review check_ec22b26bd359_31 x = .criminal ↔ supported check_ec22b26bd359_31 x :=
  supported_iff check_ec22b26bd359_31 x
example : tests check_ec22b26bd359_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec22b26bd359_34 : Rule := ⟨"ec22b26bd359_34", .criminal, "构成犯罪的"⟩
theorem rule_ec22b26bd359_34 (x : Evidence) :
    review check_ec22b26bd359_34 x = .criminal ↔ supported check_ec22b26bd359_34 x :=
  supported_iff check_ec22b26bd359_34 x
example : tests check_ec22b26bd359_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ec22b26bd359_35 : Rule := ⟨"ec22b26bd359_35", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_ec22b26bd359_35 (x : Evidence) :
    review check_ec22b26bd359_35 x = .follow ↔ supported check_ec22b26bd359_35 x :=
  supported_iff check_ec22b26bd359_35 x
example : tests check_ec22b26bd359_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
