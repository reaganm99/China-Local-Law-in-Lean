import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第七十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4702428dd60a_72 : Rule := ⟨"4702428dd60a_72", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_4702428dd60a_72 (x : Evidence) :
    review check_4702428dd60a_72 x = .follow ↔ supported check_4702428dd60a_72 x :=
  supported_iff check_4702428dd60a_72 x
example : tests check_4702428dd60a_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第八十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_560d0390d2af_83 : Rule := ⟨"560d0390d2af_83", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_560d0390d2af_83 (x : Evidence) :
    review check_560d0390d2af_83 x = .follow ↔ supported check_560d0390d2af_83 x :=
  supported_iff check_560d0390d2af_83 x
example : tests check_560d0390d2af_83 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_aa7ebbb6ff91_27 : Rule := ⟨"aa7ebbb6ff91_27", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_aa7ebbb6ff91_27 (x : Evidence) :
    review check_aa7ebbb6ff91_27 x = .follow ↔ supported check_aa7ebbb6ff91_27 x :=
  supported_iff check_aa7ebbb6ff91_27 x
example : tests check_aa7ebbb6ff91_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第七十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_dfdc5c01499e_79 : Rule := ⟨"dfdc5c01499e_79", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_dfdc5c01499e_79 (x : Evidence) :
    review check_dfdc5c01499e_79 x = .follow ↔ supported check_dfdc5c01499e_79 x :=
  supported_iff check_dfdc5c01499e_79 x
example : tests check_dfdc5c01499e_79 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e4d9db9a20ae_49 : Rule := ⟨"e4d9db9a20ae_49", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e4d9db9a20ae_49 (x : Evidence) :
    review check_e4d9db9a20ae_49 x = .follow ↔ supported check_e4d9db9a20ae_49 x :=
  supported_iff check_e4d9db9a20ae_49 x
example : tests check_e4d9db9a20ae_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c455b91e5b79_61 : Rule := ⟨"c455b91e5b79_61", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_c455b91e5b79_61 (x : Evidence) :
    review check_c455b91e5b79_61 x = .follow ↔ supported check_c455b91e5b79_61 x :=
  supported_iff check_c455b91e5b79_61 x
example : tests check_c455b91e5b79_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_cbe903034ad2_39 : Rule := ⟨"cbe903034ad2_39", .regulations, "法律、法规另有规定的"⟩
theorem rule_cbe903034ad2_39 (x : Evidence) :
    review check_cbe903034ad2_39 x = .follow ↔ supported check_cbe903034ad2_39 x :=
  supported_iff check_cbe903034ad2_39 x
example : tests check_cbe903034ad2_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_ad01ba2e01b0_40 : Rule := ⟨"ad01ba2e01b0_40", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_ad01ba2e01b0_40 (x : Evidence) :
    review check_ad01ba2e01b0_40 x = .follow ↔ supported check_ad01ba2e01b0_40 x :=
  supported_iff check_ad01ba2e01b0_40 x
example : tests check_ad01ba2e01b0_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ab2b47c563df_46 : Rule := ⟨"ab2b47c563df_46", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_ab2b47c563df_46 (x : Evidence) :
    review check_ab2b47c563df_46 x = .follow ↔ supported check_ab2b47c563df_46 x :=
  supported_iff check_ab2b47c563df_46 x
example : tests check_ab2b47c563df_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_7fc973665ef2_42 : Rule := ⟨"7fc973665ef2_42", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_7fc973665ef2_42 (x : Evidence) :
    review check_7fc973665ef2_42 x = .follow ↔ supported check_7fc973665ef2_42 x :=
  supported_iff check_7fc973665ef2_42 x
example : tests check_7fc973665ef2_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_3b1abaed1961_52 : Rule := ⟨"3b1abaed1961_52", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_3b1abaed1961_52 (x : Evidence) :
    review check_3b1abaed1961_52 x = .follow ↔ supported check_3b1abaed1961_52 x :=
  supported_iff check_3b1abaed1961_52 x
example : tests check_3b1abaed1961_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_9e8339ab0789_56 : Rule := ⟨"9e8339ab0789_56", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_9e8339ab0789_56 (x : Evidence) :
    review check_9e8339ab0789_56 x = .follow ↔ supported check_9e8339ab0789_56 x :=
  supported_iff check_9e8339ab0789_56 x
example : tests check_9e8339ab0789_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0eed7c43ff5b_49 : Rule := ⟨"0eed7c43ff5b_49", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_0eed7c43ff5b_49 (x : Evidence) :
    review check_0eed7c43ff5b_49 x = .follow ↔ supported check_0eed7c43ff5b_49 x :=
  supported_iff check_0eed7c43ff5b_49 x
example : tests check_0eed7c43ff5b_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第八十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_452161a4cf5b_88 : Rule := ⟨"452161a4cf5b_88", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_452161a4cf5b_88 (x : Evidence) :
    review check_452161a4cf5b_88 x = .follow ↔ supported check_452161a4cf5b_88 x :=
  supported_iff check_452161a4cf5b_88 x
example : tests check_452161a4cf5b_88 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ab3ae86e2ad9_34 : Rule := ⟨"ab3ae86e2ad9_34", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_ab3ae86e2ad9_34 (x : Evidence) :
    review check_ab3ae86e2ad9_34 x = .follow ↔ supported check_ab3ae86e2ad9_34 x :=
  supported_iff check_ab3ae86e2ad9_34 x
example : tests check_ab3ae86e2ad9_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第六十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_b2202d0dd9e2_66 : Rule := ⟨"b2202d0dd9e2_66", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_b2202d0dd9e2_66 (x : Evidence) :
    review check_b2202d0dd9e2_66 x = .follow ↔ supported check_b2202d0dd9e2_66 x :=
  supported_iff check_b2202d0dd9e2_66 x
example : tests check_b2202d0dd9e2_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_3d1bfafba0a0_42 : Rule := ⟨"3d1bfafba0a0_42", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_3d1bfafba0a0_42 (x : Evidence) :
    review check_3d1bfafba0a0_42 x = .follow ↔ supported check_3d1bfafba0a0_42 x :=
  supported_iff check_3d1bfafba0a0_42 x
example : tests check_3d1bfafba0a0_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4e438a91b81e_32 : Rule := ⟨"4e438a91b81e_32", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_4e438a91b81e_32 (x : Evidence) :
    review check_4e438a91b81e_32 x = .follow ↔ supported check_4e438a91b81e_32 x :=
  supported_iff check_4e438a91b81e_32 x
example : tests check_4e438a91b81e_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_023d3308a771_27 : Rule := ⟨"023d3308a771_27", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_023d3308a771_27 (x : Evidence) :
    review check_023d3308a771_27 x = .follow ↔ supported check_023d3308a771_27 x :=
  supported_iff check_023d3308a771_27 x
example : tests check_023d3308a771_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_3bca8d2c5830_38 : Rule := ⟨"3bca8d2c5830_38", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_3bca8d2c5830_38 (x : Evidence) :
    review check_3bca8d2c5830_38 x = .follow ↔ supported check_3bca8d2c5830_38 x :=
  supported_iff check_3bca8d2c5830_38 x
example : tests check_3bca8d2c5830_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_7c4598d5db53_55 : Rule := ⟨"7c4598d5db53_55", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_7c4598d5db53_55 (x : Evidence) :
    review check_7c4598d5db53_55 x = .follow ↔ supported check_7c4598d5db53_55 x :=
  supported_iff check_7c4598d5db53_55 x
example : tests check_7c4598d5db53_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b581e6e7ef0b_59 : Rule := ⟨"b581e6e7ef0b_59", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b581e6e7ef0b_59 (x : Evidence) :
    review check_b581e6e7ef0b_59 x = .follow ↔ supported check_b581e6e7ef0b_59 x :=
  supported_iff check_b581e6e7ef0b_59 x
example : tests check_b581e6e7ef0b_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8be41f09ca4b_61 : Rule := ⟨"8be41f09ca4b_61", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8be41f09ca4b_61 (x : Evidence) :
    review check_8be41f09ca4b_61 x = .follow ↔ supported check_8be41f09ca4b_61 x :=
  supported_iff check_8be41f09ca4b_61 x
example : tests check_8be41f09ca4b_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第六十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8fb18be3bb51_62 : Rule := ⟨"8fb18be3bb51_62", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8fb18be3bb51_62 (x : Evidence) :
    review check_8fb18be3bb51_62 x = .follow ↔ supported check_8fb18be3bb51_62 x :=
  supported_iff check_8fb18be3bb51_62 x
example : tests check_8fb18be3bb51_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_351b49f9a7e9_29 : Rule := ⟨"351b49f9a7e9_29", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_351b49f9a7e9_29 (x : Evidence) :
    review check_351b49f9a7e9_29 x = .follow ↔ supported check_351b49f9a7e9_29 x :=
  supported_iff check_351b49f9a7e9_29 x
example : tests check_351b49f9a7e9_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_92bb440979f4_55 : Rule := ⟨"92bb440979f4_55", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_92bb440979f4_55 (x : Evidence) :
    review check_92bb440979f4_55 x = .follow ↔ supported check_92bb440979f4_55 x :=
  supported_iff check_92bb440979f4_55 x
example : tests check_92bb440979f4_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三十九条（节选）　违反本办法规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_4b702b7d787b_39 : Rule := ⟨"4b702b7d787b_39", .administrative, "违反本办法规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_4b702b7d787b_39 (x : Evidence) :
    review check_4b702b7d787b_39 x = .follow ↔ supported check_4b702b7d787b_39 x :=
  supported_iff check_4b702b7d787b_39 x
example : tests check_4b702b7d787b_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第四十三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_6e072db017af_43 : Rule := ⟨"6e072db017af_43", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_6e072db017af_43 (x : Evidence) :
    review check_6e072db017af_43 x = .follow ↔ supported check_6e072db017af_43 x :=
  supported_iff check_6e072db017af_43 x
example : tests check_6e072db017af_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fd9490a6d090_47 : Rule := ⟨"fd9490a6d090_47", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_fd9490a6d090_47 (x : Evidence) :
    review check_fd9490a6d090_47 x = .follow ↔ supported check_fd9490a6d090_47 x :=
  supported_iff check_fd9490a6d090_47 x
example : tests check_fd9490a6d090_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_825fbb2010b8_49 : Rule := ⟨"825fbb2010b8_49", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_825fbb2010b8_49 (x : Evidence) :
    review check_825fbb2010b8_49 x = .follow ↔ supported check_825fbb2010b8_49 x :=
  supported_iff check_825fbb2010b8_49 x
example : tests check_825fbb2010b8_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a29264758ec6_60 : Rule := ⟨"a29264758ec6_60", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a29264758ec6_60 (x : Evidence) :
    review check_a29264758ec6_60 x = .follow ↔ supported check_a29264758ec6_60 x :=
  supported_iff check_a29264758ec6_60 x
example : tests check_a29264758ec6_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第七十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_af8aece8f9ad_72 : Rule := ⟨"af8aece8f9ad_72", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_af8aece8f9ad_72 (x : Evidence) :
    review check_af8aece8f9ad_72 x = .follow ↔ supported check_af8aece8f9ad_72 x :=
  supported_iff check_af8aece8f9ad_72 x
example : tests check_af8aece8f9ad_72 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_6a8eee119388_32 : Rule := ⟨"6a8eee119388_32", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_6a8eee119388_32 (x : Evidence) :
    review check_6a8eee119388_32 x = .follow ↔ supported check_6a8eee119388_32 x :=
  supported_iff check_6a8eee119388_32 x
example : tests check_6a8eee119388_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_df810be7c986_30 : Rule := ⟨"df810be7c986_30", .regulations, "法律、法规另有规定的"⟩
theorem rule_df810be7c986_30 (x : Evidence) :
    review check_df810be7c986_30 x = .follow ↔ supported check_df810be7c986_30 x :=
  supported_iff check_df810be7c986_30 x
example : tests check_df810be7c986_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第六十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5ca8e990f689_62 : Rule := ⟨"5ca8e990f689_62", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5ca8e990f689_62 (x : Evidence) :
    review check_5ca8e990f689_62 x = .follow ↔ supported check_5ca8e990f689_62 x :=
  supported_iff check_5ca8e990f689_62 x
example : tests check_5ca8e990f689_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第二十九条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c6be35123998_29 : Rule := ⟨"c6be35123998_29", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c6be35123998_29 (x : Evidence) :
    review check_c6be35123998_29 x = .follow ↔ supported check_c6be35123998_29 x :=
  supported_iff check_c6be35123998_29 x
example : tests check_c6be35123998_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十八条（节选）　违反本办法规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8c87335f528a_48 : Rule := ⟨"8c87335f528a_48", .regulations, "违反本办法规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8c87335f528a_48 (x : Evidence) :
    review check_8c87335f528a_48 x = .follow ↔ supported check_8c87335f528a_48 x :=
  supported_iff check_8c87335f528a_48 x
example : tests check_8c87335f528a_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十八条（节选）　违反本办法规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_ed63417f03ac_28 : Rule := ⟨"ed63417f03ac_28", .administrative, "违反本办法规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_ed63417f03ac_28 (x : Evidence) :
    review check_ed63417f03ac_28 x = .follow ↔ supported check_ed63417f03ac_28 x :=
  supported_iff check_ed63417f03ac_28 x
example : tests check_ed63417f03ac_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_43176c0f8570_47 : Rule := ⟨"43176c0f8570_47", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_43176c0f8570_47 (x : Evidence) :
    review check_43176c0f8570_47 x = .follow ↔ supported check_43176c0f8570_47 x :=
  supported_iff check_43176c0f8570_47 x
example : tests check_43176c0f8570_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第三十条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_7494040a8b7c_30 : Rule := ⟨"7494040a8b7c_30", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_7494040a8b7c_30 (x : Evidence) :
    review check_7494040a8b7c_30 x = .follow ↔ supported check_7494040a8b7c_30 x :=
  supported_iff check_7494040a8b7c_30 x
example : tests check_7494040a8b7c_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_26decd41d314_27 : Rule := ⟨"26decd41d314_27", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_26decd41d314_27 (x : Evidence) :
    review check_26decd41d314_27 x = .follow ↔ supported check_26decd41d314_27 x :=
  supported_iff check_26decd41d314_27 x
example : tests check_26decd41d314_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d6c709412b76_34 : Rule := ⟨"d6c709412b76_34", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d6c709412b76_34 (x : Evidence) :
    review check_d6c709412b76_34 x = .follow ↔ supported check_d6c709412b76_34 x :=
  supported_iff check_d6c709412b76_34 x
example : tests check_d6c709412b76_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_edf5d9e01731_42 : Rule := ⟨"edf5d9e01731_42", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_edf5d9e01731_42 (x : Evidence) :
    review check_edf5d9e01731_42 x = .follow ↔ supported check_edf5d9e01731_42 x :=
  supported_iff check_edf5d9e01731_42 x
example : tests check_edf5d9e01731_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_10153274ecca_39 : Rule := ⟨"10153274ecca_39", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_10153274ecca_39 (x : Evidence) :
    review check_10153274ecca_39 x = .follow ↔ supported check_10153274ecca_39 x :=
  supported_iff check_10153274ecca_39 x
example : tests check_10153274ecca_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c368abf7ef45_71 : Rule := ⟨"c368abf7ef45_71", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_c368abf7ef45_71 (x : Evidence) :
    review check_c368abf7ef45_71 x = .follow ↔ supported check_c368abf7ef45_71 x :=
  supported_iff check_c368abf7ef45_71 x
example : tests check_c368abf7ef45_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_930d5c4b7697_48 : Rule := ⟨"930d5c4b7697_48", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_930d5c4b7697_48 (x : Evidence) :
    review check_930d5c4b7697_48 x = .follow ↔ supported check_930d5c4b7697_48 x :=
  supported_iff check_930d5c4b7697_48 x
example : tests check_930d5c4b7697_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三十九条（节选）　违反本办法规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_62ffca8ef43f_39 : Rule := ⟨"62ffca8ef43f_39", .administrative, "违反本办法规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_62ffca8ef43f_39 (x : Evidence) :
    review check_62ffca8ef43f_39 x = .follow ↔ supported check_62ffca8ef43f_39 x :=
  supported_iff check_62ffca8ef43f_39 x
example : tests check_62ffca8ef43f_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_bf9b91065aed_50 : Rule := ⟨"bf9b91065aed_50", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_bf9b91065aed_50 (x : Evidence) :
    review check_bf9b91065aed_50 x = .follow ↔ supported check_bf9b91065aed_50 x :=
  supported_iff check_bf9b91065aed_50 x
example : tests check_bf9b91065aed_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_97a7792f7b11_49 : Rule := ⟨"97a7792f7b11_49", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_97a7792f7b11_49 (x : Evidence) :
    review check_97a7792f7b11_49 x = .follow ↔ supported check_97a7792f7b11_49 x :=
  supported_iff check_97a7792f7b11_49 x
example : tests check_97a7792f7b11_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_b2061f3dfb25_27 : Rule := ⟨"b2061f3dfb25_27", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_b2061f3dfb25_27 (x : Evidence) :
    review check_b2061f3dfb25_27 x = .follow ↔ supported check_b2061f3dfb25_27 x :=
  supported_iff check_b2061f3dfb25_27 x
example : tests check_b2061f3dfb25_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第六十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8717252db81a_63 : Rule := ⟨"8717252db81a_63", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_8717252db81a_63 (x : Evidence) :
    review check_8717252db81a_63 x = .follow ↔ supported check_8717252db81a_63 x :=
  supported_iff check_8717252db81a_63 x
example : tests check_8717252db81a_63 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0b4121f8d584_52 : Rule := ⟨"0b4121f8d584_52", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_0b4121f8d584_52 (x : Evidence) :
    review check_0b4121f8d584_52 x = .follow ↔ supported check_0b4121f8d584_52 x :=
  supported_iff check_0b4121f8d584_52 x
example : tests check_0b4121f8d584_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e26f067e61cc_50 : Rule := ⟨"e26f067e61cc_50", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e26f067e61cc_50 (x : Evidence) :
    review check_e26f067e61cc_50 x = .follow ↔ supported check_e26f067e61cc_50 x :=
  supported_iff check_e26f067e61cc_50 x
example : tests check_e26f067e61cc_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_67148e06e594_52 : Rule := ⟨"67148e06e594_52", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_67148e06e594_52 (x : Evidence) :
    review check_67148e06e594_52 x = .follow ↔ supported check_67148e06e594_52 x :=
  supported_iff check_67148e06e594_52 x
example : tests check_67148e06e594_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e89378e5bdcf_61 : Rule := ⟨"e89378e5bdcf_61", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e89378e5bdcf_61 (x : Evidence) :
    review check_e89378e5bdcf_61 x = .follow ↔ supported check_e89378e5bdcf_61 x :=
  supported_iff check_e89378e5bdcf_61 x
example : tests check_e89378e5bdcf_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_662daf1c56b6_70 : Rule := ⟨"662daf1c56b6_70", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_662daf1c56b6_70 (x : Evidence) :
    review check_662daf1c56b6_70 x = .follow ↔ supported check_662daf1c56b6_70 x :=
  supported_iff check_662daf1c56b6_70 x
example : tests check_662daf1c56b6_70 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第八十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_6294190bf7d2_82 : Rule := ⟨"6294190bf7d2_82", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_6294190bf7d2_82 (x : Evidence) :
    review check_6294190bf7d2_82 x = .follow ↔ supported check_6294190bf7d2_82 x :=
  supported_iff check_6294190bf7d2_82 x
example : tests check_6294190bf7d2_82 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第六十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_99ecb89ee271_66 : Rule := ⟨"99ecb89ee271_66", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_99ecb89ee271_66 (x : Evidence) :
    review check_99ecb89ee271_66 x = .follow ↔ supported check_99ecb89ee271_66 x :=
  supported_iff check_99ecb89ee271_66 x
example : tests check_99ecb89ee271_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第七十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_66b9ba44518c_75 : Rule := ⟨"66b9ba44518c_75", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_66b9ba44518c_75 (x : Evidence) :
    review check_66b9ba44518c_75 x = .follow ↔ supported check_66b9ba44518c_75 x :=
  supported_iff check_66b9ba44518c_75 x
example : tests check_66b9ba44518c_75 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a05095de9da9_46 : Rule := ⟨"a05095de9da9_46", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a05095de9da9_46 (x : Evidence) :
    review check_a05095de9da9_46 x = .follow ↔ supported check_a05095de9da9_46 x :=
  supported_iff check_a05095de9da9_46 x
example : tests check_a05095de9da9_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_41498039b0bb_27 : Rule := ⟨"41498039b0bb_27", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_41498039b0bb_27 (x : Evidence) :
    review check_41498039b0bb_27 x = .follow ↔ supported check_41498039b0bb_27 x :=
  supported_iff check_41498039b0bb_27 x
example : tests check_41498039b0bb_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_6e85c9b5517a_38 : Rule := ⟨"6e85c9b5517a_38", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_6e85c9b5517a_38 (x : Evidence) :
    review check_6e85c9b5517a_38 x = .follow ↔ supported check_6e85c9b5517a_38 x :=
  supported_iff check_6e85c9b5517a_38 x
example : tests check_6e85c9b5517a_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_7d8b127ab40a_57 : Rule := ⟨"7d8b127ab40a_57", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_7d8b127ab40a_57 (x : Evidence) :
    review check_7d8b127ab40a_57 x = .follow ↔ supported check_7d8b127ab40a_57 x :=
  supported_iff check_7d8b127ab40a_57 x
example : tests check_7d8b127ab40a_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_12718b360098_59 : Rule := ⟨"12718b360098_59", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_12718b360098_59 (x : Evidence) :
    review check_12718b360098_59 x = .follow ↔ supported check_12718b360098_59 x :=
  supported_iff check_12718b360098_59 x
example : tests check_12718b360098_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fe6b11dfd193_34 : Rule := ⟨"fe6b11dfd193_34", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_fe6b11dfd193_34 (x : Evidence) :
    review check_fe6b11dfd193_34 x = .follow ↔ supported check_fe6b11dfd193_34 x :=
  supported_iff check_fe6b11dfd193_34 x
example : tests check_fe6b11dfd193_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_bd5939e331e1_29 : Rule := ⟨"bd5939e331e1_29", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_bd5939e331e1_29 (x : Evidence) :
    review check_bd5939e331e1_29 x = .follow ↔ supported check_bd5939e331e1_29 x :=
  supported_iff check_bd5939e331e1_29 x
example : tests check_bd5939e331e1_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_48c96caf5639_48 : Rule := ⟨"48c96caf5639_48", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_48c96caf5639_48 (x : Evidence) :
    review check_48c96caf5639_48 x = .follow ↔ supported check_48c96caf5639_48 x :=
  supported_iff check_48c96caf5639_48 x
example : tests check_48c96caf5639_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5022c4c628c6_50 : Rule := ⟨"5022c4c628c6_50", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5022c4c628c6_50 (x : Evidence) :
    review check_5022c4c628c6_50 x = .follow ↔ supported check_5022c4c628c6_50 x :=
  supported_iff check_5022c4c628c6_50 x
example : tests check_5022c4c628c6_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_de3c6091d0b1_44 : Rule := ⟨"de3c6091d0b1_44", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_de3c6091d0b1_44 (x : Evidence) :
    review check_de3c6091d0b1_44 x = .follow ↔ supported check_de3c6091d0b1_44 x :=
  supported_iff check_de3c6091d0b1_44 x
example : tests check_de3c6091d0b1_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ea27cbe79a97_28 : Rule := ⟨"ea27cbe79a97_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ea27cbe79a97_28 (x : Evidence) :
    review check_ea27cbe79a97_28 x = .follow ↔ supported check_ea27cbe79a97_28 x :=
  supported_iff check_ea27cbe79a97_28 x
example : tests check_ea27cbe79a97_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_9955a6bf07c3_48 : Rule := ⟨"9955a6bf07c3_48", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_9955a6bf07c3_48 (x : Evidence) :
    review check_9955a6bf07c3_48 x = .follow ↔ supported check_9955a6bf07c3_48 x :=
  supported_iff check_9955a6bf07c3_48 x
example : tests check_9955a6bf07c3_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第七十条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_46c6e8b741f1_70 : Rule := ⟨"46c6e8b741f1_70", .administrative, "违反本条例规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_46c6e8b741f1_70 (x : Evidence) :
    review check_46c6e8b741f1_70 x = .follow ↔ supported check_46c6e8b741f1_70 x :=
  supported_iff check_46c6e8b741f1_70 x
example : tests check_46c6e8b741f1_70 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ee156d4894e9_41 : Rule := ⟨"ee156d4894e9_41", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_ee156d4894e9_41 (x : Evidence) :
    review check_ee156d4894e9_41 x = .follow ↔ supported check_ee156d4894e9_41 x :=
  supported_iff check_ee156d4894e9_41 x
example : tests check_ee156d4894e9_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_ff441e9bcb99_10 : Rule := ⟨"ff441e9bcb99_10", .regulations, "法律、法规另有规定的"⟩
theorem rule_ff441e9bcb99_10 (x : Evidence) :
    review check_ff441e9bcb99_10 x = .follow ↔ supported check_ff441e9bcb99_10 x :=
  supported_iff check_ff441e9bcb99_10 x
example : tests check_ff441e9bcb99_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第八十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_346715be7abf_85 : Rule := ⟨"346715be7abf_85", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_346715be7abf_85 (x : Evidence) :
    review check_346715be7abf_85 x = .follow ↔ supported check_346715be7abf_85 x :=
  supported_iff check_346715be7abf_85 x
example : tests check_346715be7abf_85 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8d2333d41077_49 : Rule := ⟨"8d2333d41077_49", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8d2333d41077_49 (x : Evidence) :
    review check_8d2333d41077_49 x = .follow ↔ supported check_8d2333d41077_49 x :=
  supported_iff check_8d2333d41077_49 x
example : tests check_8d2333d41077_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_af7c70afe5e8_56 : Rule := ⟨"af7c70afe5e8_56", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_af7c70afe5e8_56 (x : Evidence) :
    review check_af7c70afe5e8_56 x = .follow ↔ supported check_af7c70afe5e8_56 x :=
  supported_iff check_af7c70afe5e8_56 x
example : tests check_af7c70afe5e8_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_e5c89c2fbe26_43 : Rule := ⟨"e5c89c2fbe26_43", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_e5c89c2fbe26_43 (x : Evidence) :
    review check_e5c89c2fbe26_43 x = .follow ↔ supported check_e5c89c2fbe26_43 x :=
  supported_iff check_e5c89c2fbe26_43 x
example : tests check_e5c89c2fbe26_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_19b0f537fac5_50 : Rule := ⟨"19b0f537fac5_50", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_19b0f537fac5_50 (x : Evidence) :
    review check_19b0f537fac5_50 x = .follow ↔ supported check_19b0f537fac5_50 x :=
  supported_iff check_19b0f537fac5_50 x
example : tests check_19b0f537fac5_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_6cdc7d1cd61b_30 : Rule := ⟨"6cdc7d1cd61b_30", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_6cdc7d1cd61b_30 (x : Evidence) :
    review check_6cdc7d1cd61b_30 x = .follow ↔ supported check_6cdc7d1cd61b_30 x :=
  supported_iff check_6cdc7d1cd61b_30 x
example : tests check_6cdc7d1cd61b_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第八十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fe71c29d6ed8_88 : Rule := ⟨"fe71c29d6ed8_88", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_fe71c29d6ed8_88 (x : Evidence) :
    review check_fe71c29d6ed8_88 x = .follow ↔ supported check_fe71c29d6ed8_88 x :=
  supported_iff check_fe71c29d6ed8_88 x
example : tests check_fe71c29d6ed8_88 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_573fc46674df_32 : Rule := ⟨"573fc46674df_32", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_573fc46674df_32 (x : Evidence) :
    review check_573fc46674df_32 x = .follow ↔ supported check_573fc46674df_32 x :=
  supported_iff check_573fc46674df_32 x
example : tests check_573fc46674df_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
