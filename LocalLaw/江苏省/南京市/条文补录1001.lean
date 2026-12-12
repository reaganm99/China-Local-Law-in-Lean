import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_9c6f3c48c5e0_18 : Rule := ⟨"9c6f3c48c5e0_18", .regulations, "法律、法规另有规定的"⟩
theorem rule_9c6f3c48c5e0_18 (x : Evidence) :
    review check_9c6f3c48c5e0_18 x = .follow ↔ supported check_9c6f3c48c5e0_18 x :=
  supported_iff check_9c6f3c48c5e0_18 x
example : tests check_9c6f3c48c5e0_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9c6f3c48c5e0_50 : Rule := ⟨"9c6f3c48c5e0_50", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9c6f3c48c5e0_50 (x : Evidence) :
    review check_9c6f3c48c5e0_50 x = .follow ↔ supported check_9c6f3c48c5e0_50 x :=
  supported_iff check_9c6f3c48c5e0_50 x
example : tests check_9c6f3c48c5e0_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c6f3c48c5e0_54 : Rule := ⟨"9c6f3c48c5e0_54", .criminal, "构成犯罪的"⟩
theorem rule_9c6f3c48c5e0_54 (x : Evidence) :
    review check_9c6f3c48c5e0_54 x = .criminal ↔ supported check_9c6f3c48c5e0_54 x :=
  supported_iff check_9c6f3c48c5e0_54 x
example : tests check_9c6f3c48c5e0_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36ace71d0dac_37 : Rule := ⟨"36ace71d0dac_37", .criminal, "构成犯罪的"⟩
theorem rule_36ace71d0dac_37 (x : Evidence) :
    review check_36ace71d0dac_37 x = .criminal ↔ supported check_36ace71d0dac_37 x :=
  supported_iff check_36ace71d0dac_37 x
example : tests check_36ace71d0dac_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36ace71d0dac_38 : Rule := ⟨"36ace71d0dac_38", .criminal, "构成犯罪的"⟩
theorem rule_36ace71d0dac_38 (x : Evidence) :
    review check_36ace71d0dac_38 x = .criminal ↔ supported check_36ace71d0dac_38 x :=
  supported_iff check_36ace71d0dac_38 x
example : tests check_36ace71d0dac_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7eb19cb50f17_23 : Rule := ⟨"7eb19cb50f17_23", .criminal, "构成犯罪的"⟩
theorem rule_7eb19cb50f17_23 (x : Evidence) :
    review check_7eb19cb50f17_23 x = .criminal ↔ supported check_7eb19cb50f17_23 x :=
  supported_iff check_7eb19cb50f17_23 x
example : tests check_7eb19cb50f17_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7eb19cb50f17_24 : Rule := ⟨"7eb19cb50f17_24", .criminal, "构成犯罪的"⟩
theorem rule_7eb19cb50f17_24 (x : Evidence) :
    review check_7eb19cb50f17_24 x = .criminal ↔ supported check_7eb19cb50f17_24 x :=
  supported_iff check_7eb19cb50f17_24 x
example : tests check_7eb19cb50f17_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_74cb355ed501_19 : Rule := ⟨"74cb355ed501_19", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_74cb355ed501_19 (x : Evidence) :
    review check_74cb355ed501_19 x = .follow ↔ supported check_74cb355ed501_19 x :=
  supported_iff check_74cb355ed501_19 x
example : tests check_74cb355ed501_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_489c86034bc0_53 : Rule := ⟨"489c86034bc0_53", .criminal, "构成犯罪的"⟩
theorem rule_489c86034bc0_53 (x : Evidence) :
    review check_489c86034bc0_53 x = .criminal ↔ supported check_489c86034bc0_53 x :=
  supported_iff check_489c86034bc0_53 x
example : tests check_489c86034bc0_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69fd8b4c0f87_59 : Rule := ⟨"69fd8b4c0f87_59", .criminal, "构成犯罪的"⟩
theorem rule_69fd8b4c0f87_59 (x : Evidence) :
    review check_69fd8b4c0f87_59 x = .criminal ↔ supported check_69fd8b4c0f87_59 x :=
  supported_iff check_69fd8b4c0f87_59 x
example : tests check_69fd8b4c0f87_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea838167428b_70 : Rule := ⟨"ea838167428b_70", .criminal, "构成犯罪的"⟩
theorem rule_ea838167428b_70 (x : Evidence) :
    review check_ea838167428b_70 x = .criminal ↔ supported check_ea838167428b_70 x :=
  supported_iff check_ea838167428b_70 x
example : tests check_ea838167428b_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_62b28c224f87_33 : Rule := ⟨"62b28c224f87_33", .judicial, "构成犯罪的"⟩
theorem rule_62b28c224f87_33 (x : Evidence) :
    review check_62b28c224f87_33 x = .judicial ↔ supported check_62b28c224f87_33 x :=
  supported_iff check_62b28c224f87_33 x
example : tests check_62b28c224f87_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_25494bda036b_11 : Rule := ⟨"25494bda036b_11", .criminal, "构成犯罪的"⟩
theorem rule_25494bda036b_11 (x : Evidence) :
    review check_25494bda036b_11 x = .criminal ↔ supported check_25494bda036b_11 x :=
  supported_iff check_25494bda036b_11 x
example : tests check_25494bda036b_11 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25494bda036b_14 : Rule := ⟨"25494bda036b_14", .criminal, "构成犯罪的"⟩
theorem rule_25494bda036b_14 (x : Evidence) :
    review check_25494bda036b_14 x = .criminal ↔ supported check_25494bda036b_14 x :=
  supported_iff check_25494bda036b_14 x
example : tests check_25494bda036b_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7856588b0f28_44 : Rule := ⟨"7856588b0f28_44", .criminal, "构成犯罪的"⟩
theorem rule_7856588b0f28_44 (x : Evidence) :
    review check_7856588b0f28_44 x = .criminal ↔ supported check_7856588b0f28_44 x :=
  supported_iff check_7856588b0f28_44 x
example : tests check_7856588b0f28_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bec7f38206cb_69 : Rule := ⟨"bec7f38206cb_69", .criminal, "构成犯罪的"⟩
theorem rule_bec7f38206cb_69 (x : Evidence) :
    review check_bec7f38206cb_69 x = .criminal ↔ supported check_bec7f38206cb_69 x :=
  supported_iff check_bec7f38206cb_69 x
example : tests check_bec7f38206cb_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bec7f38206cb_70 : Rule := ⟨"bec7f38206cb_70", .criminal, "构成犯罪的"⟩
theorem rule_bec7f38206cb_70 (x : Evidence) :
    review check_bec7f38206cb_70 x = .criminal ↔ supported check_bec7f38206cb_70 x :=
  supported_iff check_bec7f38206cb_70 x
example : tests check_bec7f38206cb_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48671c1c494c_33 : Rule := ⟨"48671c1c494c_33", .criminal, "构成犯罪的"⟩
theorem rule_48671c1c494c_33 (x : Evidence) :
    review check_48671c1c494c_33 x = .criminal ↔ supported check_48671c1c494c_33 x :=
  supported_iff check_48671c1c494c_33 x
example : tests check_48671c1c494c_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e1b99f27bb0_23 : Rule := ⟨"1e1b99f27bb0_23", .criminal, "构成犯罪的"⟩
theorem rule_1e1b99f27bb0_23 (x : Evidence) :
    review check_1e1b99f27bb0_23 x = .criminal ↔ supported check_1e1b99f27bb0_23 x :=
  supported_iff check_1e1b99f27bb0_23 x
example : tests check_1e1b99f27bb0_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6b0c94a089c5_46 : Rule := ⟨"6b0c94a089c5_46", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_6b0c94a089c5_46 (x : Evidence) :
    review check_6b0c94a089c5_46 x = .follow ↔ supported check_6b0c94a089c5_46 x :=
  supported_iff check_6b0c94a089c5_46 x
example : tests check_6b0c94a089c5_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b0c94a089c5_47 : Rule := ⟨"6b0c94a089c5_47", .criminal, "构成犯罪的"⟩
theorem rule_6b0c94a089c5_47 (x : Evidence) :
    review check_6b0c94a089c5_47 x = .criminal ↔ supported check_6b0c94a089c5_47 x :=
  supported_iff check_6b0c94a089c5_47 x
example : tests check_6b0c94a089c5_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_121b064c85d5_56 : Rule := ⟨"121b064c85d5_56", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_121b064c85d5_56 (x : Evidence) :
    review check_121b064c85d5_56 x = .follow ↔ supported check_121b064c85d5_56 x :=
  supported_iff check_121b064c85d5_56 x
example : tests check_121b064c85d5_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_121b064c85d5_59 : Rule := ⟨"121b064c85d5_59", .criminal, "构成犯罪的"⟩
theorem rule_121b064c85d5_59 (x : Evidence) :
    review check_121b064c85d5_59 x = .criminal ↔ supported check_121b064c85d5_59 x :=
  supported_iff check_121b064c85d5_59 x
example : tests check_121b064c85d5_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_569a40208a01_57 : Rule := ⟨"569a40208a01_57", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_569a40208a01_57 (x : Evidence) :
    review check_569a40208a01_57 x = .follow ↔ supported check_569a40208a01_57 x :=
  supported_iff check_569a40208a01_57 x
example : tests check_569a40208a01_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_569a40208a01_63 : Rule := ⟨"569a40208a01_63", .criminal, "构成犯罪的"⟩
theorem rule_569a40208a01_63 (x : Evidence) :
    review check_569a40208a01_63 x = .criminal ↔ supported check_569a40208a01_63 x :=
  supported_iff check_569a40208a01_63 x
example : tests check_569a40208a01_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b818cb4a569f_41 : Rule := ⟨"b818cb4a569f_41", .criminal, "构成犯罪的"⟩
theorem rule_b818cb4a569f_41 (x : Evidence) :
    review check_b818cb4a569f_41 x = .criminal ↔ supported check_b818cb4a569f_41 x :=
  supported_iff check_b818cb4a569f_41 x
example : tests check_b818cb4a569f_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b818cb4a569f_43 : Rule := ⟨"b818cb4a569f_43", .criminal, "构成犯罪的"⟩
theorem rule_b818cb4a569f_43 (x : Evidence) :
    review check_b818cb4a569f_43 x = .criminal ↔ supported check_b818cb4a569f_43 x :=
  supported_iff check_b818cb4a569f_43 x
example : tests check_b818cb4a569f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b818cb4a569f_44 : Rule := ⟨"b818cb4a569f_44", .criminal, "构成犯罪的"⟩
theorem rule_b818cb4a569f_44 (x : Evidence) :
    review check_b818cb4a569f_44 x = .criminal ↔ supported check_b818cb4a569f_44 x :=
  supported_iff check_b818cb4a569f_44 x
example : tests check_b818cb4a569f_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5fb432bb24b_35 : Rule := ⟨"e5fb432bb24b_35", .criminal, "构成犯罪的"⟩
theorem rule_e5fb432bb24b_35 (x : Evidence) :
    review check_e5fb432bb24b_35 x = .criminal ↔ supported check_e5fb432bb24b_35 x :=
  supported_iff check_e5fb432bb24b_35 x
example : tests check_e5fb432bb24b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70a9780dd790_30 : Rule := ⟨"70a9780dd790_30", .criminal, "构成犯罪的"⟩
theorem rule_70a9780dd790_30 (x : Evidence) :
    review check_70a9780dd790_30 x = .criminal ↔ supported check_70a9780dd790_30 x :=
  supported_iff check_70a9780dd790_30 x
example : tests check_70a9780dd790_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70a9780dd790_34 : Rule := ⟨"70a9780dd790_34", .criminal, "构成犯罪的"⟩
theorem rule_70a9780dd790_34 (x : Evidence) :
    review check_70a9780dd790_34 x = .criminal ↔ supported check_70a9780dd790_34 x :=
  supported_iff check_70a9780dd790_34 x
example : tests check_70a9780dd790_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb4c8abab332_34 : Rule := ⟨"bb4c8abab332_34", .criminal, "构成犯罪的"⟩
theorem rule_bb4c8abab332_34 (x : Evidence) :
    review check_bb4c8abab332_34 x = .criminal ↔ supported check_bb4c8abab332_34 x :=
  supported_iff check_bb4c8abab332_34 x
example : tests check_bb4c8abab332_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb4c8abab332_35 : Rule := ⟨"bb4c8abab332_35", .criminal, "构成犯罪的"⟩
theorem rule_bb4c8abab332_35 (x : Evidence) :
    review check_bb4c8abab332_35 x = .criminal ↔ supported check_bb4c8abab332_35 x :=
  supported_iff check_bb4c8abab332_35 x
example : tests check_bb4c8abab332_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76c6519fcf02_63 : Rule := ⟨"76c6519fcf02_63", .criminal, "构成犯罪的"⟩
theorem rule_76c6519fcf02_63 (x : Evidence) :
    review check_76c6519fcf02_63 x = .criminal ↔ supported check_76c6519fcf02_63 x :=
  supported_iff check_76c6519fcf02_63 x
example : tests check_76c6519fcf02_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f7dfbdd987e_44 : Rule := ⟨"7f7dfbdd987e_44", .criminal, "构成犯罪的"⟩
theorem rule_7f7dfbdd987e_44 (x : Evidence) :
    review check_7f7dfbdd987e_44 x = .criminal ↔ supported check_7f7dfbdd987e_44 x :=
  supported_iff check_7f7dfbdd987e_44 x
example : tests check_7f7dfbdd987e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4f23f7b5c93_16 : Rule := ⟨"b4f23f7b5c93_16", .criminal, "构成犯罪的"⟩
theorem rule_b4f23f7b5c93_16 (x : Evidence) :
    review check_b4f23f7b5c93_16 x = .criminal ↔ supported check_b4f23f7b5c93_16 x :=
  supported_iff check_b4f23f7b5c93_16 x
example : tests check_b4f23f7b5c93_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4f23f7b5c93_54 : Rule := ⟨"b4f23f7b5c93_54", .criminal, "构成犯罪的"⟩
theorem rule_b4f23f7b5c93_54 (x : Evidence) :
    review check_b4f23f7b5c93_54 x = .criminal ↔ supported check_b4f23f7b5c93_54 x :=
  supported_iff check_b4f23f7b5c93_54 x
example : tests check_b4f23f7b5c93_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_6ccc1caf355f_55 : Rule := ⟨"6ccc1caf355f_55", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6ccc1caf355f_55 (x : Evidence) :
    review check_6ccc1caf355f_55 x = .follow ↔ supported check_6ccc1caf355f_55 x :=
  supported_iff check_6ccc1caf355f_55 x
example : tests check_6ccc1caf355f_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_592ed8f3fb06_37 : Rule := ⟨"592ed8f3fb06_37", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_592ed8f3fb06_37 (x : Evidence) :
    review check_592ed8f3fb06_37 x = .follow ↔ supported check_592ed8f3fb06_37 x :=
  supported_iff check_592ed8f3fb06_37 x
example : tests check_592ed8f3fb06_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b837f99564d0_45 : Rule := ⟨"b837f99564d0_45", .criminal, "构成犯罪的"⟩
theorem rule_b837f99564d0_45 (x : Evidence) :
    review check_b837f99564d0_45 x = .criminal ↔ supported check_b837f99564d0_45 x :=
  supported_iff check_b837f99564d0_45 x
example : tests check_b837f99564d0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09e123a1c40b_14 : Rule := ⟨"09e123a1c40b_14", .criminal, "构成犯罪的"⟩
theorem rule_09e123a1c40b_14 (x : Evidence) :
    review check_09e123a1c40b_14 x = .criminal ↔ supported check_09e123a1c40b_14 x :=
  supported_iff check_09e123a1c40b_14 x
example : tests check_09e123a1c40b_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b57331b048d5_22 : Rule := ⟨"b57331b048d5_22", .criminal, "构成犯罪的"⟩
theorem rule_b57331b048d5_22 (x : Evidence) :
    review check_b57331b048d5_22 x = .criminal ↔ supported check_b57331b048d5_22 x :=
  supported_iff check_b57331b048d5_22 x
example : tests check_b57331b048d5_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b57331b048d5_24 : Rule := ⟨"b57331b048d5_24", .criminal, "构成犯罪的"⟩
theorem rule_b57331b048d5_24 (x : Evidence) :
    review check_b57331b048d5_24 x = .criminal ↔ supported check_b57331b048d5_24 x :=
  supported_iff check_b57331b048d5_24 x
example : tests check_b57331b048d5_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2eec7f81bf0_34 : Rule := ⟨"b2eec7f81bf0_34", .criminal, "构成犯罪的"⟩
theorem rule_b2eec7f81bf0_34 (x : Evidence) :
    review check_b2eec7f81bf0_34 x = .criminal ↔ supported check_b2eec7f81bf0_34 x :=
  supported_iff check_b2eec7f81bf0_34 x
example : tests check_b2eec7f81bf0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df0d94c62513_49 : Rule := ⟨"df0d94c62513_49", .criminal, "构成犯罪的"⟩
theorem rule_df0d94c62513_49 (x : Evidence) :
    review check_df0d94c62513_49 x = .criminal ↔ supported check_df0d94c62513_49 x :=
  supported_iff check_df0d94c62513_49 x
example : tests check_df0d94c62513_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8467310cf4b0_33 : Rule := ⟨"8467310cf4b0_33", .criminal, "构成犯罪的"⟩
theorem rule_8467310cf4b0_33 (x : Evidence) :
    review check_8467310cf4b0_33 x = .criminal ↔ supported check_8467310cf4b0_33 x :=
  supported_iff check_8467310cf4b0_33 x
example : tests check_8467310cf4b0_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4392cc579cb_63 : Rule := ⟨"f4392cc579cb_63", .criminal, "构成犯罪的"⟩
theorem rule_f4392cc579cb_63 (x : Evidence) :
    review check_f4392cc579cb_63 x = .criminal ↔ supported check_f4392cc579cb_63 x :=
  supported_iff check_f4392cc579cb_63 x
example : tests check_f4392cc579cb_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e2eff7eb2ce_61 : Rule := ⟨"5e2eff7eb2ce_61", .criminal, "构成犯罪的"⟩
theorem rule_5e2eff7eb2ce_61 (x : Evidence) :
    review check_5e2eff7eb2ce_61 x = .criminal ↔ supported check_5e2eff7eb2ce_61 x :=
  supported_iff check_5e2eff7eb2ce_61 x
example : tests check_5e2eff7eb2ce_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e2eff7eb2ce_62 : Rule := ⟨"5e2eff7eb2ce_62", .criminal, "构成犯罪的"⟩
theorem rule_5e2eff7eb2ce_62 (x : Evidence) :
    review check_5e2eff7eb2ce_62 x = .criminal ↔ supported check_5e2eff7eb2ce_62 x :=
  supported_iff check_5e2eff7eb2ce_62 x
example : tests check_5e2eff7eb2ce_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e2eff7eb2ce_63 : Rule := ⟨"5e2eff7eb2ce_63", .criminal, "构成犯罪的"⟩
theorem rule_5e2eff7eb2ce_63 (x : Evidence) :
    review check_5e2eff7eb2ce_63 x = .criminal ↔ supported check_5e2eff7eb2ce_63 x :=
  supported_iff check_5e2eff7eb2ce_63 x
example : tests check_5e2eff7eb2ce_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9e9aaedc9ae2_28 : Rule := ⟨"9e9aaedc9ae2_28", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_9e9aaedc9ae2_28 (x : Evidence) :
    review check_9e9aaedc9ae2_28 x = .follow ↔ supported check_9e9aaedc9ae2_28 x :=
  supported_iff check_9e9aaedc9ae2_28 x
example : tests check_9e9aaedc9ae2_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e9aaedc9ae2_30 : Rule := ⟨"9e9aaedc9ae2_30", .criminal, "构成犯罪的"⟩
theorem rule_9e9aaedc9ae2_30 (x : Evidence) :
    review check_9e9aaedc9ae2_30 x = .criminal ↔ supported check_9e9aaedc9ae2_30 x :=
  supported_iff check_9e9aaedc9ae2_30 x
example : tests check_9e9aaedc9ae2_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b6dd69a2af10_53 : Rule := ⟨"b6dd69a2af10_53", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b6dd69a2af10_53 (x : Evidence) :
    review check_b6dd69a2af10_53 x = .follow ↔ supported check_b6dd69a2af10_53 x :=
  supported_iff check_b6dd69a2af10_53 x
example : tests check_b6dd69a2af10_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ac63fd6c002_49 : Rule := ⟨"4ac63fd6c002_49", .criminal, "构成犯罪的"⟩
theorem rule_4ac63fd6c002_49 (x : Evidence) :
    review check_4ac63fd6c002_49 x = .criminal ↔ supported check_4ac63fd6c002_49 x :=
  supported_iff check_4ac63fd6c002_49 x
example : tests check_4ac63fd6c002_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_92795730f937_42 : Rule := ⟨"92795730f937_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_92795730f937_42 (x : Evidence) :
    review check_92795730f937_42 x = .follow ↔ supported check_92795730f937_42 x :=
  supported_iff check_92795730f937_42 x
example : tests check_92795730f937_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92795730f937_46 : Rule := ⟨"92795730f937_46", .criminal, "构成犯罪的"⟩
theorem rule_92795730f937_46 (x : Evidence) :
    review check_92795730f937_46 x = .criminal ↔ supported check_92795730f937_46 x :=
  supported_iff check_92795730f937_46 x
example : tests check_92795730f937_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e05b612cca1_44 : Rule := ⟨"4e05b612cca1_44", .criminal, "构成犯罪的"⟩
theorem rule_4e05b612cca1_44 (x : Evidence) :
    review check_4e05b612cca1_44 x = .criminal ↔ supported check_4e05b612cca1_44 x :=
  supported_iff check_4e05b612cca1_44 x
example : tests check_4e05b612cca1_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7554387f4172_39 : Rule := ⟨"7554387f4172_39", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7554387f4172_39 (x : Evidence) :
    review check_7554387f4172_39 x = .follow ↔ supported check_7554387f4172_39 x :=
  supported_iff check_7554387f4172_39 x
example : tests check_7554387f4172_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7554387f4172_43 : Rule := ⟨"7554387f4172_43", .criminal, "构成犯罪的"⟩
theorem rule_7554387f4172_43 (x : Evidence) :
    review check_7554387f4172_43 x = .criminal ↔ supported check_7554387f4172_43 x :=
  supported_iff check_7554387f4172_43 x
example : tests check_7554387f4172_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第六十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_46663b52e1c9_69 : Rule := ⟨"46663b52e1c9_69", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_46663b52e1c9_69 (x : Evidence) :
    review check_46663b52e1c9_69 x = .follow ↔ supported check_46663b52e1c9_69 x :=
  supported_iff check_46663b52e1c9_69 x
example : tests check_46663b52e1c9_69 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46663b52e1c9_74 : Rule := ⟨"46663b52e1c9_74", .criminal, "构成犯罪的"⟩
theorem rule_46663b52e1c9_74 (x : Evidence) :
    review check_46663b52e1c9_74 x = .criminal ↔ supported check_46663b52e1c9_74 x :=
  supported_iff check_46663b52e1c9_74 x
example : tests check_46663b52e1c9_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_917950f65257_43 : Rule := ⟨"917950f65257_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_917950f65257_43 (x : Evidence) :
    review check_917950f65257_43 x = .follow ↔ supported check_917950f65257_43 x :=
  supported_iff check_917950f65257_43 x
example : tests check_917950f65257_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_917950f65257_46 : Rule := ⟨"917950f65257_46", .criminal, "构成犯罪的"⟩
theorem rule_917950f65257_46 (x : Evidence) :
    review check_917950f65257_46 x = .criminal ↔ supported check_917950f65257_46 x :=
  supported_iff check_917950f65257_46 x
example : tests check_917950f65257_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_13a148e8e314_45 : Rule := ⟨"13a148e8e314_45", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_13a148e8e314_45 (x : Evidence) :
    review check_13a148e8e314_45 x = .follow ↔ supported check_13a148e8e314_45 x :=
  supported_iff check_13a148e8e314_45 x
example : tests check_13a148e8e314_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64ce80d6b047_37 : Rule := ⟨"64ce80d6b047_37", .criminal, "构成犯罪的"⟩
theorem rule_64ce80d6b047_37 (x : Evidence) :
    review check_64ce80d6b047_37 x = .criminal ↔ supported check_64ce80d6b047_37 x :=
  supported_iff check_64ce80d6b047_37 x
example : tests check_64ce80d6b047_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9cf3b30dee67_38 : Rule := ⟨"9cf3b30dee67_38", .judicial, "构成犯罪的"⟩
theorem rule_9cf3b30dee67_38 (x : Evidence) :
    review check_9cf3b30dee67_38 x = .judicial ↔ supported check_9cf3b30dee67_38 x :=
  supported_iff check_9cf3b30dee67_38 x
example : tests check_9cf3b30dee67_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cf3b30dee67_39 : Rule := ⟨"9cf3b30dee67_39", .criminal, "构成犯罪的"⟩
theorem rule_9cf3b30dee67_39 (x : Evidence) :
    review check_9cf3b30dee67_39 x = .criminal ↔ supported check_9cf3b30dee67_39 x :=
  supported_iff check_9cf3b30dee67_39 x
example : tests check_9cf3b30dee67_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ed9d801dc2e4_46 : Rule := ⟨"ed9d801dc2e4_46", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ed9d801dc2e4_46 (x : Evidence) :
    review check_ed9d801dc2e4_46 x = .follow ↔ supported check_ed9d801dc2e4_46 x :=
  supported_iff check_ed9d801dc2e4_46 x
example : tests check_ed9d801dc2e4_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f55a0c3ff2b0_62 : Rule := ⟨"f55a0c3ff2b0_62", .criminal, "构成犯罪的"⟩
theorem rule_f55a0c3ff2b0_62 (x : Evidence) :
    review check_f55a0c3ff2b0_62 x = .criminal ↔ supported check_f55a0c3ff2b0_62 x :=
  supported_iff check_f55a0c3ff2b0_62 x
example : tests check_f55a0c3ff2b0_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_719bc0378481_53 : Rule := ⟨"719bc0378481_53", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_719bc0378481_53 (x : Evidence) :
    review check_719bc0378481_53 x = .follow ↔ supported check_719bc0378481_53 x :=
  supported_iff check_719bc0378481_53 x
example : tests check_719bc0378481_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七十一条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_515e0fb155dc_71 : Rule := ⟨"515e0fb155dc_71", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_515e0fb155dc_71 (x : Evidence) :
    review check_515e0fb155dc_71 x = .follow ↔ supported check_515e0fb155dc_71 x :=
  supported_iff check_515e0fb155dc_71 x
example : tests check_515e0fb155dc_71 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_515e0fb155dc_74 : Rule := ⟨"515e0fb155dc_74", .criminal, "构成犯罪的"⟩
theorem rule_515e0fb155dc_74 (x : Evidence) :
    review check_515e0fb155dc_74 x = .criminal ↔ supported check_515e0fb155dc_74 x :=
  supported_iff check_515e0fb155dc_74 x
example : tests check_515e0fb155dc_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5567adcc145b_65 : Rule := ⟨"5567adcc145b_65", .criminal, "构成犯罪的"⟩
theorem rule_5567adcc145b_65 (x : Evidence) :
    review check_5567adcc145b_65 x = .criminal ↔ supported check_5567adcc145b_65 x :=
  supported_iff check_5567adcc145b_65 x
example : tests check_5567adcc145b_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f49981c16bb1_38 : Rule := ⟨"f49981c16bb1_38", .criminal, "构成犯罪的"⟩
theorem rule_f49981c16bb1_38 (x : Evidence) :
    review check_f49981c16bb1_38 x = .criminal ↔ supported check_f49981c16bb1_38 x :=
  supported_iff check_f49981c16bb1_38 x
example : tests check_f49981c16bb1_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f49981c16bb1_40 : Rule := ⟨"f49981c16bb1_40", .criminal, "构成犯罪的"⟩
theorem rule_f49981c16bb1_40 (x : Evidence) :
    review check_f49981c16bb1_40 x = .criminal ↔ supported check_f49981c16bb1_40 x :=
  supported_iff check_f49981c16bb1_40 x
example : tests check_f49981c16bb1_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f49981c16bb1_41 : Rule := ⟨"f49981c16bb1_41", .criminal, "构成犯罪的"⟩
theorem rule_f49981c16bb1_41 (x : Evidence) :
    review check_f49981c16bb1_41 x = .criminal ↔ supported check_f49981c16bb1_41 x :=
  supported_iff check_f49981c16bb1_41 x
example : tests check_f49981c16bb1_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f49981c16bb1_42 : Rule := ⟨"f49981c16bb1_42", .criminal, "构成犯罪的"⟩
theorem rule_f49981c16bb1_42 (x : Evidence) :
    review check_f49981c16bb1_42 x = .criminal ↔ supported check_f49981c16bb1_42 x :=
  supported_iff check_f49981c16bb1_42 x
example : tests check_f49981c16bb1_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3287e27298cb_71 : Rule := ⟨"3287e27298cb_71", .criminal, "构成犯罪的"⟩
theorem rule_3287e27298cb_71 (x : Evidence) :
    review check_3287e27298cb_71 x = .criminal ↔ supported check_3287e27298cb_71 x :=
  supported_iff check_3287e27298cb_71 x
example : tests check_3287e27298cb_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3287e27298cb_72 : Rule := ⟨"3287e27298cb_72", .criminal, "构成犯罪的"⟩
theorem rule_3287e27298cb_72 (x : Evidence) :
    review check_3287e27298cb_72 x = .criminal ↔ supported check_3287e27298cb_72 x :=
  supported_iff check_3287e27298cb_72 x
example : tests check_3287e27298cb_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3287e27298cb_73 : Rule := ⟨"3287e27298cb_73", .criminal, "构成犯罪的"⟩
theorem rule_3287e27298cb_73 (x : Evidence) :
    review check_3287e27298cb_73 x = .criminal ↔ supported check_3287e27298cb_73 x :=
  supported_iff check_3287e27298cb_73 x
example : tests check_3287e27298cb_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6713cf1183f8_54 : Rule := ⟨"6713cf1183f8_54", .criminal, "构成犯罪的"⟩
theorem rule_6713cf1183f8_54 (x : Evidence) :
    review check_6713cf1183f8_54 x = .criminal ↔ supported check_6713cf1183f8_54 x :=
  supported_iff check_6713cf1183f8_54 x
example : tests check_6713cf1183f8_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_95c5d8b0a110_39 : Rule := ⟨"95c5d8b0a110_39", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_95c5d8b0a110_39 (x : Evidence) :
    review check_95c5d8b0a110_39 x = .follow ↔ supported check_95c5d8b0a110_39 x :=
  supported_iff check_95c5d8b0a110_39 x
example : tests check_95c5d8b0a110_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95c5d8b0a110_43 : Rule := ⟨"95c5d8b0a110_43", .criminal, "构成犯罪的"⟩
theorem rule_95c5d8b0a110_43 (x : Evidence) :
    review check_95c5d8b0a110_43 x = .criminal ↔ supported check_95c5d8b0a110_43 x :=
  supported_iff check_95c5d8b0a110_43 x
example : tests check_95c5d8b0a110_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95c5d8b0a110_44 : Rule := ⟨"95c5d8b0a110_44", .criminal, "构成犯罪的"⟩
theorem rule_95c5d8b0a110_44 (x : Evidence) :
    review check_95c5d8b0a110_44 x = .criminal ↔ supported check_95c5d8b0a110_44 x :=
  supported_iff check_95c5d8b0a110_44 x
example : tests check_95c5d8b0a110_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f727755933b9_40 : Rule := ⟨"f727755933b9_40", .criminal, "构成犯罪的"⟩
theorem rule_f727755933b9_40 (x : Evidence) :
    review check_f727755933b9_40 x = .criminal ↔ supported check_f727755933b9_40 x :=
  supported_iff check_f727755933b9_40 x
example : tests check_f727755933b9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24d951f38b16_50 : Rule := ⟨"24d951f38b16_50", .criminal, "构成犯罪的"⟩
theorem rule_24d951f38b16_50 (x : Evidence) :
    review check_24d951f38b16_50 x = .criminal ↔ supported check_24d951f38b16_50 x :=
  supported_iff check_24d951f38b16_50 x
example : tests check_24d951f38b16_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3b6f3942ad4_62 : Rule := ⟨"e3b6f3942ad4_62", .criminal, "构成犯罪的"⟩
theorem rule_e3b6f3942ad4_62 (x : Evidence) :
    review check_e3b6f3942ad4_62 x = .criminal ↔ supported check_e3b6f3942ad4_62 x :=
  supported_iff check_e3b6f3942ad4_62 x
example : tests check_e3b6f3942ad4_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3b6f3942ad4_69 : Rule := ⟨"e3b6f3942ad4_69", .criminal, "构成犯罪的"⟩
theorem rule_e3b6f3942ad4_69 (x : Evidence) :
    review check_e3b6f3942ad4_69 x = .criminal ↔ supported check_e3b6f3942ad4_69 x :=
  supported_iff check_e3b6f3942ad4_69 x
example : tests check_e3b6f3942ad4_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54df3155a453_35 : Rule := ⟨"54df3155a453_35", .criminal, "构成犯罪的"⟩
theorem rule_54df3155a453_35 (x : Evidence) :
    review check_54df3155a453_35 x = .criminal ↔ supported check_54df3155a453_35 x :=
  supported_iff check_54df3155a453_35 x
example : tests check_54df3155a453_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_263f170233a2_48 : Rule := ⟨"263f170233a2_48", .criminal, "构成犯罪的"⟩
theorem rule_263f170233a2_48 (x : Evidence) :
    review check_263f170233a2_48 x = .criminal ↔ supported check_263f170233a2_48 x :=
  supported_iff check_263f170233a2_48 x
example : tests check_263f170233a2_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_263f170233a2_49 : Rule := ⟨"263f170233a2_49", .criminal, "构成犯罪的"⟩
theorem rule_263f170233a2_49 (x : Evidence) :
    review check_263f170233a2_49 x = .criminal ↔ supported check_263f170233a2_49 x :=
  supported_iff check_263f170233a2_49 x
example : tests check_263f170233a2_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bd80b8b2bd0_60 : Rule := ⟨"0bd80b8b2bd0_60", .criminal, "构成犯罪的"⟩
theorem rule_0bd80b8b2bd0_60 (x : Evidence) :
    review check_0bd80b8b2bd0_60 x = .criminal ↔ supported check_0bd80b8b2bd0_60 x :=
  supported_iff check_0bd80b8b2bd0_60 x
example : tests check_0bd80b8b2bd0_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a06e3ccb353_28 : Rule := ⟨"4a06e3ccb353_28", .criminal, "构成犯罪的"⟩
theorem rule_4a06e3ccb353_28 (x : Evidence) :
    review check_4a06e3ccb353_28 x = .criminal ↔ supported check_4a06e3ccb353_28 x :=
  supported_iff check_4a06e3ccb353_28 x
example : tests check_4a06e3ccb353_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fffddb5d76b9_48 : Rule := ⟨"fffddb5d76b9_48", .criminal, "构成犯罪的"⟩
theorem rule_fffddb5d76b9_48 (x : Evidence) :
    review check_fffddb5d76b9_48 x = .criminal ↔ supported check_fffddb5d76b9_48 x :=
  supported_iff check_fffddb5d76b9_48 x
example : tests check_fffddb5d76b9_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fffddb5d76b9_49 : Rule := ⟨"fffddb5d76b9_49", .criminal, "构成犯罪的"⟩
theorem rule_fffddb5d76b9_49 (x : Evidence) :
    review check_fffddb5d76b9_49 x = .criminal ↔ supported check_fffddb5d76b9_49 x :=
  supported_iff check_fffddb5d76b9_49 x
example : tests check_fffddb5d76b9_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第三十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3cadbf8f573a_37 : Rule := ⟨"3cadbf8f573a_37", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_3cadbf8f573a_37 (x : Evidence) :
    review check_3cadbf8f573a_37 x = .follow ↔ supported check_3cadbf8f573a_37 x :=
  supported_iff check_3cadbf8f573a_37 x
example : tests check_3cadbf8f573a_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cadbf8f573a_42 : Rule := ⟨"3cadbf8f573a_42", .criminal, "构成犯罪的"⟩
theorem rule_3cadbf8f573a_42 (x : Evidence) :
    review check_3cadbf8f573a_42 x = .criminal ↔ supported check_3cadbf8f573a_42 x :=
  supported_iff check_3cadbf8f573a_42 x
example : tests check_3cadbf8f573a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cadbf8f573a_43 : Rule := ⟨"3cadbf8f573a_43", .criminal, "构成犯罪的"⟩
theorem rule_3cadbf8f573a_43 (x : Evidence) :
    review check_3cadbf8f573a_43 x = .criminal ↔ supported check_3cadbf8f573a_43 x :=
  supported_iff check_3cadbf8f573a_43 x
example : tests check_3cadbf8f573a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05ec6cf29c2d_27 : Rule := ⟨"05ec6cf29c2d_27", .criminal, "构成犯罪的"⟩
theorem rule_05ec6cf29c2d_27 (x : Evidence) :
    review check_05ec6cf29c2d_27 x = .criminal ↔ supported check_05ec6cf29c2d_27 x :=
  supported_iff check_05ec6cf29c2d_27 x
example : tests check_05ec6cf29c2d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05ec6cf29c2d_28 : Rule := ⟨"05ec6cf29c2d_28", .criminal, "构成犯罪的"⟩
theorem rule_05ec6cf29c2d_28 (x : Evidence) :
    review check_05ec6cf29c2d_28 x = .criminal ↔ supported check_05ec6cf29c2d_28 x :=
  supported_iff check_05ec6cf29c2d_28 x
example : tests check_05ec6cf29c2d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05ec6cf29c2d_29 : Rule := ⟨"05ec6cf29c2d_29", .criminal, "构成犯罪的"⟩
theorem rule_05ec6cf29c2d_29 (x : Evidence) :
    review check_05ec6cf29c2d_29 x = .criminal ↔ supported check_05ec6cf29c2d_29 x :=
  supported_iff check_05ec6cf29c2d_29 x
example : tests check_05ec6cf29c2d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_d2c817345546_34 : Rule := ⟨"d2c817345546_34", .judicial, "构成犯罪的"⟩
theorem rule_d2c817345546_34 (x : Evidence) :
    review check_d2c817345546_34 x = .judicial ↔ supported check_d2c817345546_34 x :=
  supported_iff check_d2c817345546_34 x
example : tests check_d2c817345546_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
