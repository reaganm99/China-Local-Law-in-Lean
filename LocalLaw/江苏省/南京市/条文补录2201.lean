import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十四条（节选）　国家和省没有规定的，由保护对象主管部门制定保护管理办法，
制定编制主体
-/
def check_9c6f3c48c5e0_34 : Rule := ⟨"国家和省没有规定的，", "保护对象主管部门", .prepare, "制定保护管理办法", false, false⟩
theorem rule_9c6f3c48c5e0_34 (e : Evidence) :
    review check_9c6f3c48c5e0_34 e = .missing ↔ gap check_9c6f3c48c5e0_34 e :=
  gap_iff check_9c6f3c48c5e0_34 e
example : tests check_9c6f3c48c5e0_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五条（节选）　市人民代表大会会议一般于每年第一季度举行，会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_7790d977aa8b_5 : Rule := ⟨"市人民代表大会会议一般于每年第一季度举行，会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_7790d977aa8b_5 (e : Evidence) :
    review check_7790d977aa8b_5 e = .missing ↔ gap check_7790d977aa8b_5 e :=
  gap_iff check_7790d977aa8b_5 e
example : tests check_7790d977aa8b_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十八条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_7790d977aa8b_48 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_7790d977aa8b_48 (e : Evidence) :
    review check_7790d977aa8b_48 e = .missing ↔ gap check_7790d977aa8b_48 e :=
  gap_iff check_7790d977aa8b_48 e
example : tests check_7790d977aa8b_48 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第六十七条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_0d36b2fd5de1_67 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_0d36b2fd5de1_67 (e : Evidence) :
    review check_0d36b2fd5de1_67 e = .missing ↔ gap check_0d36b2fd5de1_67 e :=
  gap_iff check_0d36b2fd5de1_67 e
example : tests check_0d36b2fd5de1_67 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八十五条（节选）　老旧住宅小区的范围由市、区人民政府和江北新区管理机构确定。
决定审批主体
-/
def check_0d36b2fd5de1_85 : Rule := ⟨"老旧住宅小区的范围", "市、区人民政府和江北新区管理机构", .decide, "确定", false, false⟩
theorem rule_0d36b2fd5de1_85 (e : Evidence) :
    review check_0d36b2fd5de1_85 e = .missing ↔ gap check_0d36b2fd5de1_85 e :=
  gap_iff check_0d36b2fd5de1_85 e
example : tests check_0d36b2fd5de1_85 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十九条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_6e31a4b6b7a9_39 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_6e31a4b6b7a9_39 (e : Evidence) :
    review check_6e31a4b6b7a9_39 e = .missing ↔ gap check_6e31a4b6b7a9_39 e :=
  gap_iff check_6e31a4b6b7a9_39 e
example : tests check_6e31a4b6b7a9_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十五条（节选）　已列入常务委员会会议议程的法规草案涉及重大利益调整的，由法制工作委员会组织开展论证咨询的具体工作。
组织实施主体
-/
def check_6e31a4b6b7a9_65 : Rule := ⟨"已列入常务委员会会议议程的法规草案涉及重大利益调整的，", "法制工作委员会", .organize, "组织开展论证咨询的具体工作", false, false⟩
theorem rule_6e31a4b6b7a9_65 (e : Evidence) :
    review check_6e31a4b6b7a9_65 e = .missing ↔ gap check_6e31a4b6b7a9_65 e :=
  gap_iff check_6e31a4b6b7a9_65 e
example : tests check_6e31a4b6b7a9_65 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第三十二条（节选）　动物卫生监督机构及其工作人员未依照第二十三条、第二十七条履行职责的，由兽医主管部门责令改正；
责令改正主体
-/
def check_7d869faea8dd_32 : Rule := ⟨"动物卫生监督机构及其工作人员未依照第二十三条、第二十七条履行职责的，", "兽医主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_7d869faea8dd_32 (e : Evidence) :
    review check_7d869faea8dd_32 e = .missing ↔ gap check_7d869faea8dd_32 e :=
  gap_iff check_7d869faea8dd_32 e
example : tests check_7d869faea8dd_32 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第三十三条（节选）　动物疫病预防控制机构及其工作人员未依照第十一条、第十八条和第二十五条履行职责的，由兽医主管部门责令改正；
责令改正主体
-/
def check_7d869faea8dd_33 : Rule := ⟨"动物疫病预防控制机构及其工作人员未依照第十一条、第十八条和第二十五条履行职责的，", "兽医主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_7d869faea8dd_33 (e : Evidence) :
    review check_7d869faea8dd_33 e = .missing ↔ gap check_7d869faea8dd_33 e :=
  gap_iff check_7d869faea8dd_33 e
example : tests check_7d869faea8dd_33 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十四条（节选）　分区规划由区人民政府组织编制，
组织实施主体
-/
def check_569a40208a01_14 : Rule := ⟨"分区规划", "区人民政府", .organize, "组织编制", false, false⟩
theorem rule_569a40208a01_14 (e : Evidence) :
    review check_569a40208a01_14 e = .missing ↔ gap check_569a40208a01_14 e :=
  gap_iff check_569a40208a01_14 e
example : tests check_569a40208a01_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十二条（节选）　城市更新的具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_569a40208a01_32 : Rule := ⟨"城市更新的具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_569a40208a01_32 (e : Evidence) :
    review check_569a40208a01_32 e = .missing ↔ gap check_569a40208a01_32 e :=
  gap_iff check_569a40208a01_32 e
example : tests check_569a40208a01_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十六条（节选）　非建设项目抢救性发掘中发现重要文物的，依法由相关文物行政主管部门组织实施保护工作，
组织实施主体
-/
def check_e5fb432bb24b_16 : Rule := ⟨"非建设项目抢救性发掘中发现重要文物的，依法", "相关文物行政主管部门", .organize, "组织实施保护工作", false, false⟩
theorem rule_e5fb432bb24b_16 (e : Evidence) :
    review check_e5fb432bb24b_16 e = .missing ↔ gap check_e5fb432bb24b_16 e :=
  gap_iff check_e5fb432bb24b_16 e
example : tests check_e5fb432bb24b_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第十八条（节选）　地名有偿冠名的具体办法，由市人民政府制定。
制定编制主体
-/
def check_607306b04582_18 : Rule := ⟨"地名有偿冠名的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_607306b04582_18 (e : Evidence) :
    review check_607306b04582_18 e = .missing ↔ gap check_607306b04582_18 e :=
  gap_iff check_607306b04582_18 e
example : tests check_607306b04582_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十五条（节选）　历史地名保护名录中极具历史文化价值的地名，由市地名委员会组织评审，
组织实施主体
-/
def check_607306b04582_35 : Rule := ⟨"历史地名保护名录中极具历史文化价值的地名，", "市地名委员会", .organize, "组织评审", false, false⟩
theorem rule_607306b04582_35 (e : Evidence) :
    review check_607306b04582_35 e = .missing ↔ gap check_607306b04582_35 e :=
  gap_iff check_607306b04582_35 e
example : tests check_607306b04582_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十二条（节选）　拥有农村集体土地承包权的城市居民家庭，保障标准由市人民政府另行规定。
制定编制主体
-/
def check_70a9780dd790_12 : Rule := ⟨"拥有农村集体土地承包权的城市居民家庭，保障标准", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_70a9780dd790_12 (e : Evidence) :
    review check_70a9780dd790_12 e = .missing ↔ gap check_70a9780dd790_12 e :=
  gap_iff check_70a9780dd790_12 e
example : tests check_70a9780dd790_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十二条（节选）　未实行物业管理的区域，由街道办事处、镇人民政府组织逐步实行物业管理，
组织实施主体
-/
def check_d8a6dd6de064_32 : Rule := ⟨"未实行物业管理的区域，", "街道办事处、镇人民政府", .organize, "组织逐步实行物业管理", false, false⟩
theorem rule_d8a6dd6de064_32 (e : Evidence) :
    review check_d8a6dd6de064_32 e = .missing ↔ gap check_d8a6dd6de064_32 e :=
  gap_iff check_d8a6dd6de064_32 e
example : tests check_d8a6dd6de064_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十七条（节选）　已完成移交的，由有关部门负责养护管理。
办理管理主体
-/
def check_d8a6dd6de064_37 : Rule := ⟨"已完成移交的，", "有关部门", .administer, "负责养护管理", false, false⟩
theorem rule_d8a6dd6de064_37 (e : Evidence) :
    review check_d8a6dd6de064_37 e = .missing ↔ gap check_d8a6dd6de064_37 e :=
  gap_iff check_d8a6dd6de064_37 e
example : tests check_d8a6dd6de064_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十七条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_6b6011b9f5ed_37 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6b6011b9f5ed_37 (e : Evidence) :
    review check_6b6011b9f5ed_37 e = .missing ↔ gap check_6b6011b9f5ed_37 e :=
  gap_iff check_6b6011b9f5ed_37 e
example : tests check_6b6011b9f5ed_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十条（节选）　确需利用城市道路设施设置停车场的，其审批和管理办法由市人民政府另行规定。
制定编制主体
-/
def check_bb4c8abab332_10 : Rule := ⟨"确需利用城市道路设施设置停车场的，其审批和管理办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_bb4c8abab332_10 (e : Evidence) :
    review check_bb4c8abab332_10 e = .missing ↔ gap check_bb4c8abab332_10 e :=
  gap_iff check_bb4c8abab332_10 e
example : tests check_bb4c8abab332_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十八条（节选）　扬尘大气污染防治的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_7be9f2a3a457_38 : Rule := ⟨"扬尘大气污染防治的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_7be9f2a3a457_38 (e : Evidence) :
    review check_7be9f2a3a457_38 e = .missing ↔ gap check_7be9f2a3a457_38 e :=
  gap_iff check_7be9f2a3a457_38 e
example : tests check_7be9f2a3a457_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十八条（节选）　志愿者在志愿者组织安排的志愿服务过程中对志愿服务对象造成损害的，由志愿者组织依法承担责任；
办理管理主体
-/
def check_da3237635d9a_28 : Rule := ⟨"志愿者在志愿者组织安排的志愿服务过程中对志愿服务对象造成损害的，", "志愿者组织", .administer, "承担责任", true, false⟩
theorem rule_da3237635d9a_28 (e : Evidence) :
    review check_da3237635d9a_28 e = .missing ↔ gap check_da3237635d9a_28 e :=
  gap_iff check_da3237635d9a_28 e
example : tests check_da3237635d9a_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第八条（节选）　具体办法由市人民政府另行制定，
制定编制主体
-/
def check_6d2f56e34b06_8 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6d2f56e34b06_8 (e : Evidence) :
    review check_6d2f56e34b06_8 e = .missing ↔ gap check_6d2f56e34b06_8 e :=
  gap_iff check_6d2f56e34b06_8 e
example : tests check_6d2f56e34b06_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第八条（节选）　市人民政府提出的授予荣誉市民称号的议案，由市人民代表大会常务委员会主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_09e123a1c40b_8 : Rule := ⟨"市人民政府提出的授予荣誉市民称号的议案，", "市人民代表大会常务委员会主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_09e123a1c40b_8 (e : Evidence) :
    review check_09e123a1c40b_8 e = .missing ↔ gap check_09e123a1c40b_8 e :=
  gap_iff check_09e123a1c40b_8 e
example : tests check_09e123a1c40b_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十六条（节选）　残疾人就业保障金由用人单位所在地的税务机关负责征收，
办理管理主体
-/
def check_b6dd69a2af10_26 : Rule := ⟨"残疾人就业保障金", "用人单位所在地的税务机关", .administer, "负责征收", false, false⟩
theorem rule_b6dd69a2af10_26 (e : Evidence) :
    review check_b6dd69a2af10_26 e = .missing ↔ gap check_b6dd69a2af10_26 e :=
  gap_iff check_b6dd69a2af10_26 e
example : tests check_b6dd69a2af10_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第二十九条（节选）　公共机构的办公建筑节能改造工作，由管理机关事务工作的机构组织推进。
组织实施主体
-/
def check_4ac63fd6c002_29 : Rule := ⟨"公共机构的办公建筑节能改造工作，", "管理机关事务工作的机构", .organize, "组织推进", false, false⟩
theorem rule_4ac63fd6c002_29 (e : Evidence) :
    review check_4ac63fd6c002_29 e = .missing ↔ gap check_4ac63fd6c002_29 e :=
  gap_iff check_4ac63fd6c002_29 e
example : tests check_4ac63fd6c002_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第七条（节选）　协商不成的，由共同上一级人民政府确定。
决定审批主体
-/
def check_92795730f937_7 : Rule := ⟨"协商不成的，", "共同上一级人民政府", .decide, "确定", false, false⟩
theorem rule_92795730f937_7 (e : Evidence) :
    review check_92795730f937_7 e = .missing ↔ gap check_92795730f937_7 e :=
  gap_iff check_92795730f937_7 e
example : tests check_92795730f937_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_ef787242ea2c_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_ef787242ea2c_10 (e : Evidence) :
    review check_ef787242ea2c_10 e = .missing ↔ gap check_ef787242ea2c_10 e :=
  gap_iff check_ef787242ea2c_10 e
example : tests check_ef787242ea2c_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第二条（节选）　汤山旅游资源保护名录由江宁区人民政府制定并向社会公布。
制定编制主体
-/
def check_4e05b612cca1_2 : Rule := ⟨"汤山旅游资源保护名录", "江宁区人民政府", .prepare, "制定并向社会公布", false, false⟩
theorem rule_4e05b612cca1_2 (e : Evidence) :
    review check_4e05b612cca1_2 e = .missing ↔ gap check_4e05b612cca1_2 e :=
  gap_iff check_4e05b612cca1_2 e
example : tests check_4e05b612cca1_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十九条（节选）　本市重要渔业水域由市人民政府向社会公布。
公告发布主体
-/
def check_1e05d82c6c55_19 : Rule := ⟨"本市重要渔业水域", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_1e05d82c6c55_19 (e : Evidence) :
    review check_1e05d82c6c55_19 e = .missing ↔ gap check_1e05d82c6c55_19 e :=
  gap_iff check_1e05d82c6c55_19 e
example : tests check_1e05d82c6c55_19 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第四十九条（节选）　住宅电梯需要更新、改造、重大修理，相关方对费用筹集、实施方案等无法达成一致的，由镇人民政府、街道办事处组织协调，
组织实施主体
-/
def check_f55a0c3ff2b0_49 : Rule := ⟨"住宅电梯需要更新、改造、重大修理，相关方对费用筹集、实施方案等无法达成一致的，", "镇人民政府、街道办事处", .organize, "组织协调", false, false⟩
theorem rule_f55a0c3ff2b0_49 (e : Evidence) :
    review check_f55a0c3ff2b0_49 e = .missing ↔ gap check_f55a0c3ff2b0_49 e :=
  gap_iff check_f55a0c3ff2b0_49 e
example : tests check_f55a0c3ff2b0_49 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十六条（节选）　具体办法由市应急管理行政主管部门制定，
制定编制主体
-/
def check_5567adcc145b_36 : Rule := ⟨"具体办法", "市应急管理行政主管部门", .prepare, "制定", false, false⟩
theorem rule_5567adcc145b_36 (e : Evidence) :
    review check_5567adcc145b_36 e = .missing ↔ gap check_5567adcc145b_36 e :=
  gap_iff check_5567adcc145b_36 e
example : tests check_5567adcc145b_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第十七条（节选）　属于不可移动红色文化资源的，由规划和自然资源行政主管部门实施规划控制保护。
组织实施主体
-/
def check_95c5d8b0a110_17 : Rule := ⟨"属于不可移动红色文化资源的，", "规划和自然资源行政主管部门", .organize, "实施规划控制保护", false, false⟩
theorem rule_95c5d8b0a110_17 (e : Evidence) :
    review check_95c5d8b0a110_17 e = .missing ↔ gap check_95c5d8b0a110_17 e :=
  gap_iff check_95c5d8b0a110_17 e
example : tests check_95c5d8b0a110_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第十三条（节选）　景区内建设项目的规划审批由市规划行政主管部门实施。
组织实施主体
-/
def check_f727755933b9_13 : Rule := ⟨"景区内建设项目的规划审批", "市规划行政主管部门", .organize, "实施", false, false⟩
theorem rule_f727755933b9_13 (e : Evidence) :
    review check_f727755933b9_13 e = .missing ↔ gap check_f727755933b9_13 e :=
  gap_iff check_f727755933b9_13 e
example : tests check_f727755933b9_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第二十八条（节选）　商业服务网点的设置由景区管理机构组织有关部门统一规划、合理布局，
组织实施主体
-/
def check_f727755933b9_28 : Rule := ⟨"商业服务网点的设置", "景区管理机构", .organize, "组织有关部门统一规划、合理布局", false, false⟩
theorem rule_f727755933b9_28 (e : Evidence) :
    review check_f727755933b9_28 e = .missing ↔ gap check_f727755933b9_28 e :=
  gap_iff check_f727755933b9_28 e
example : tests check_f727755933b9_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十条（节选）　城区段航道由市人民政府确定。
决定审批主体
-/
def check_24d951f38b16_10 : Rule := ⟨"城区段航道", "市人民政府", .decide, "确定", false, false⟩
theorem rule_24d951f38b16_10 (e : Evidence) :
    review check_24d951f38b16_10 e = .missing ↔ gap check_24d951f38b16_10 e :=
  gap_iff check_24d951f38b16_10 e
example : tests check_24d951f38b16_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第八条（节选）　企事业单位按照受益范围投资建设的防洪堤，经验收合格后纳入本市防洪工程体系，由水行政主管部门负责监督管理，
办理管理主体
-/
def check_4a06e3ccb353_8 : Rule := ⟨"企事业单位按照受益范围投资建设的防洪堤，经验收合格后纳入本市防洪工程体系，", "水行政主管部门", .administer, "负责监督管理", false, false⟩
theorem rule_4a06e3ccb353_8 (e : Evidence) :
    review check_4a06e3ccb353_8 e = .missing ↔ gap check_4a06e3ccb353_8 e :=
  gap_iff check_4a06e3ccb353_8 e
example : tests check_4a06e3ccb353_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十二条（节选）　急救站（点）的配置标准，由市卫生健康行政主管部门制定，
制定编制主体
-/
def check_fffddb5d76b9_12 : Rule := ⟨"急救站（点）的配置标准，", "市卫生健康行政主管部门", .prepare, "制定", false, false⟩
theorem rule_fffddb5d76b9_12 (e : Evidence) :
    review check_fffddb5d76b9_12 e = .missing ↔ gap check_fffddb5d76b9_12 e :=
  gap_iff check_fffddb5d76b9_12 e
example : tests check_fffddb5d76b9_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第三十五条（节选）　具体礼遇规定由陵园管理机构另行制定。
制定编制主体
-/
def check_3cadbf8f573a_35 : Rule := ⟨"具体礼遇规定", "陵园管理机构", .prepare, "制定", false, true⟩
theorem rule_3cadbf8f573a_35 (e : Evidence) :
    review check_3cadbf8f573a_35 e = .missing ↔ gap check_3cadbf8f573a_35 e :=
  gap_iff check_3cadbf8f573a_35 e
example : tests check_3cadbf8f573a_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第六条（节选）　非物质文化遗产保护专项资金由文化、财政行政主管部门负责管理、监督，
办理管理主体
-/
def check_d17ffa001aa2_6 : Rule := ⟨"非物质文化遗产保护专项资金", "文化、财政行政主管部门", .administer, "负责管理、监督", false, false⟩
theorem rule_d17ffa001aa2_6 (e : Evidence) :
    review check_d17ffa001aa2_6 e = .missing ↔ gap check_d17ffa001aa2_6 e :=
  gap_iff check_d17ffa001aa2_6 e
example : tests check_d17ffa001aa2_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第五条（节选）　台湾同胞投资者身份由市人民政府台湾事务管理部门确认。
决定审批主体
-/
def check_d2c817345546_5 : Rule := ⟨"台湾同胞投资者身份", "市人民政府台湾事务管理部门", .decide, "确认", false, false⟩
theorem rule_d2c817345546_5 (e : Evidence) :
    review check_d2c817345546_5 e = .missing ↔ gap check_d2c817345546_5 e :=
  gap_iff check_d2c817345546_5 e
example : tests check_d2c817345546_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
