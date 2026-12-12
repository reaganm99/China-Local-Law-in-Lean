import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十五条（节选）　市人民政府应当加强历史城区范围内和历史文化街区、历史地段保护范围内既有建筑的管理，
加强工作
-/
def check_9c6f3c48c5e0_35 : Rule := ⟨"市人民政府", .strengthen, "历史城区范围内和历史文化街区、历史地段保护范围内既有建筑的管理"⟩
theorem rule_9c6f3c48c5e0_35 (e : Evidence) :
    review check_9c6f3c48c5e0_35 e = .missing ↔ gap check_9c6f3c48c5e0_35 e :=
  gap_iff check_9c6f3c48c5e0_35 e
example : tests check_9c6f3c48c5e0_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十七条（节选）　市、区人民政府和江北新区管理机构应当加强对各类历史文化遗产的研究，
加强工作
-/
def check_9c6f3c48c5e0_47 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对各类历史文化遗产的研究"⟩
theorem rule_9c6f3c48c5e0_47 (e : Evidence) :
    review check_9c6f3c48c5e0_47 e = .missing ↔ gap check_9c6f3c48c5e0_47 e :=
  gap_iff check_9c6f3c48c5e0_47 e
example : tests check_9c6f3c48c5e0_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第十八条（节选）　市、区人民政府应当加强护城河环境整治工作，
加强工作
-/
def check_36ace71d0dac_18 : Rule := ⟨"市、区人民政府", .strengthen, "护城河环境整治工作"⟩
theorem rule_36ace71d0dac_18 (e : Evidence) :
    review check_36ace71d0dac_18 e = .missing ↔ gap check_36ace71d0dac_18 e :=
  gap_iff check_36ace71d0dac_18 e
example : tests check_36ace71d0dac_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第五十四条（节选）　物业服务企业应当加强对其从业人员的培训，
加强工作
-/
def check_0d36b2fd5de1_54 : Rule := ⟨"物业服务企业", .strengthen, "对其从业人员的培训"⟩
theorem rule_0d36b2fd5de1_54 (e : Evidence) :
    review check_0d36b2fd5de1_54 e = .missing ↔ gap check_0d36b2fd5de1_54 e :=
  gap_iff check_0d36b2fd5de1_54 e
example : tests check_0d36b2fd5de1_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对供节水工作的领导，
加强工作
-/
def check_489c86034bc0_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对供节水工作的领导"⟩
theorem rule_489c86034bc0_4 (e : Evidence) :
    review check_489c86034bc0_4 e = .missing ↔ gap check_489c86034bc0_4 e :=
  gap_iff check_489c86034bc0_4 e
example : tests check_489c86034bc0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四十九条（节选）　交通运输、公安等有关部门以及公共客运经营者应当加强安全乘车和安全应急知识宣传工作，
加强工作
-/
def check_ea838167428b_49 : Rule := ⟨"交通运输、公安等有关部门以及公共客运经营者", .strengthen, "安全乘车和安全应急知识宣传工作"⟩
theorem rule_ea838167428b_49 (e : Evidence) :
    review check_ea838167428b_49 e = .missing ↔ gap check_ea838167428b_49 e :=
  gap_iff check_ea838167428b_49 e
example : tests check_ea838167428b_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十九条（节选）　民政、统计等相关行政主管部门应当加强养老服务统计工作，
加强工作
-/
def check_bec7f38206cb_59 : Rule := ⟨"民政、统计等相关行政主管部门", .strengthen, "养老服务统计工作"⟩
theorem rule_bec7f38206cb_59 (e : Evidence) :
    review check_bec7f38206cb_59 e = .missing ↔ gap check_bec7f38206cb_59 e :=
  gap_iff check_bec7f38206cb_59 e
example : tests check_bec7f38206cb_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第十二条（节选）　交通主管部门应当加强农村公路招投标工作的指导和监督。
加强工作
-/
def check_a7603b28a18e_12 : Rule := ⟨"交通主管部门", .strengthen, "农村公路招投标工作的指导和监督"⟩
theorem rule_a7603b28a18e_12 (e : Evidence) :
    review check_a7603b28a18e_12 e = .missing ↔ gap check_a7603b28a18e_12 e :=
  gap_iff check_a7603b28a18e_12 e
example : tests check_a7603b28a18e_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第十四条（节选）　县（区）交通主管部门应当加强对农村公路建设质量的监督管理，
加强工作
-/
def check_a7603b28a18e_14 : Rule := ⟨"县（区）交通主管部门", .strengthen, "对农村公路建设质量的监督管理"⟩
theorem rule_a7603b28a18e_14 (e : Evidence) :
    review check_a7603b28a18e_14 e = .missing ↔ gap check_a7603b28a18e_14 e :=
  gap_iff check_a7603b28a18e_14 e
example : tests check_a7603b28a18e_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对农田水利工作的组织领导，
加强工作
-/
def check_48671c1c494c_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对农田水利工作的组织领导"⟩
theorem rule_48671c1c494c_4 (e : Evidence) :
    review check_48671c1c494c_4 e = .missing ↔ gap check_48671c1c494c_4 e :=
  gap_iff check_48671c1c494c_4 e
example : tests check_48671c1c494c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十九条（节选）　市人民代表大会常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_6e31a4b6b7a9_69 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_6e31a4b6b7a9_69 (e : Evidence) :
    review check_6e31a4b6b7a9_69 e = .missing ↔ gap check_6e31a4b6b7a9_69 e :=
  gap_iff check_6e31a4b6b7a9_69 e
example : tests check_6e31a4b6b7a9_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十条（节选）　区人民政府、江北新区管理机构应当组织建设病死动物无害化处置设施并建立健全收集体系，
组织活动
-/
def check_121b064c85d5_30 : Rule := ⟨"区人民政府、江北新区管理机构", .organize, "建设病死动物无害化处置设施并建立健全收集体系"⟩
theorem rule_121b064c85d5_30 (e : Evidence) :
    review check_121b064c85d5_30 e = .missing ↔ gap check_121b064c85d5_30 e :=
  gap_iff check_121b064c85d5_30 e
example : tests check_121b064c85d5_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十二条（节选）　市、区人民政府和江北新区管理机构应当加强建筑垃圾污染环境的防治。
加强工作
-/
def check_121b064c85d5_32 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "建筑垃圾污染环境的防治"⟩
theorem rule_121b064c85d5_32 (e : Evidence) :
    review check_121b064c85d5_32 e = .missing ↔ gap check_121b064c85d5_32 e :=
  gap_iff check_121b064c85d5_32 e
example : tests check_121b064c85d5_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第七条（节选）　机关、企事业单位应当加强绿化科学知识、法律法规和建设环境友好型社会的宣传，
加强工作
-/
def check_6b6011b9f5ed_7 : Rule := ⟨"机关、企事业单位", .strengthen, "绿化科学知识、法律法规和建设环境友好型社会的宣传"⟩
theorem rule_6b6011b9f5ed_7 (e : Evidence) :
    review check_6b6011b9f5ed_7 e = .missing ↔ gap check_6b6011b9f5ed_7 e :=
  gap_iff check_6b6011b9f5ed_7 e
example : tests check_6b6011b9f5ed_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十九条（节选）　市、区人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_6b6011b9f5ed_39 : Rule := ⟨"市、区人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_6b6011b9f5ed_39 (e : Evidence) :
    review check_6b6011b9f5ed_39 e = .missing ↔ gap check_6b6011b9f5ed_39 e :=
  gap_iff check_6b6011b9f5ed_39 e
example : tests check_6b6011b9f5ed_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十四条（节选）　市、区人民政府和江北新区管理机构应当加强对餐饮服务业布局和设置的引导，
加强工作
-/
def check_7be9f2a3a457_44 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对餐饮服务业布局和设置的引导"⟩
theorem rule_7be9f2a3a457_44 (e : Evidence) :
    review check_7be9f2a3a457_44 e = .missing ↔ gap check_7be9f2a3a457_44 e :=
  gap_iff check_7be9f2a3a457_44 e
example : tests check_7be9f2a3a457_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第二十八条（节选）　秦淮区人民政府、风景名胜区管理机构应当加强秦淮灯会品牌建设，
加强工作
-/
def check_76c6519fcf02_28 : Rule := ⟨"秦淮区人民政府、风景名胜区管理机构", .strengthen, "秦淮灯会品牌建设"⟩
theorem rule_76c6519fcf02_28 (e : Evidence) :
    review check_76c6519fcf02_28 e = .missing ↔ gap check_76c6519fcf02_28 e :=
  gap_iff check_76c6519fcf02_28 e
example : tests check_76c6519fcf02_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第五十一条（节选）　风景名胜区管理机构应当开展控制吸烟宣传教育活动，
开展活动
-/
def check_76c6519fcf02_51 : Rule := ⟨"风景名胜区管理机构", .conduct, "控制吸烟宣传教育活动"⟩
theorem rule_76c6519fcf02_51 (e : Evidence) :
    review check_76c6519fcf02_51 e = .missing ↔ gap check_76c6519fcf02_51 e :=
  gap_iff check_76c6519fcf02_51 e
example : tests check_76c6519fcf02_51 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第八条（节选）　学校应当开展男女平等基本国策宣传教育。
开展活动
-/
def check_b4f23f7b5c93_8 : Rule := ⟨"学校", .conduct, "男女平等基本国策宣传教育"⟩
theorem rule_b4f23f7b5c93_8 (e : Evidence) :
    review check_b4f23f7b5c93_8 e = .missing ↔ gap check_b4f23f7b5c93_8 e :=
  gap_iff check_b4f23f7b5c93_8 e
example : tests check_b4f23f7b5c93_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第六条（节选）　市、区人民政府和江北新区管理机构应当加强对安全生产工作的领导，
加强工作
-/
def check_6ccc1caf355f_6 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对安全生产工作的领导"⟩
theorem rule_6ccc1caf355f_6 (e : Evidence) :
    review check_6ccc1caf355f_6 e = .missing ↔ gap check_6ccc1caf355f_6 e :=
  gap_iff check_6ccc1caf355f_6 e
example : tests check_6ccc1caf355f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构应当加强安全生产信息化建设，
加强工作
-/
def check_6ccc1caf355f_9 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "安全生产信息化建设"⟩
theorem rule_6ccc1caf355f_9 (e : Evidence) :
    review check_6ccc1caf355f_9 e = .missing ↔ gap check_6ccc1caf355f_9 e :=
  gap_iff check_6ccc1caf355f_9 e
example : tests check_6ccc1caf355f_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十五条（节选）　安全生产协会和其他相关行业协会、社会团体应当加强行业自律，
加强工作
-/
def check_6ccc1caf355f_25 : Rule := ⟨"安全生产协会和其他相关行业协会、社会团体", .strengthen, "行业自律"⟩
theorem rule_6ccc1caf355f_25 (e : Evidence) :
    review check_6ccc1caf355f_25 e = .missing ↔ gap check_6ccc1caf355f_25 e :=
  gap_iff check_6ccc1caf355f_25 e
example : tests check_6ccc1caf355f_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对家政服务业管理工作的领导和组织协调，
加强工作
-/
def check_592ed8f3fb06_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对家政服务业管理工作的领导和组织协调"⟩
theorem rule_592ed8f3fb06_4 (e : Evidence) :
    review check_592ed8f3fb06_4 e = .missing ↔ gap check_592ed8f3fb06_4 e :=
  gap_iff check_592ed8f3fb06_4 e
example : tests check_592ed8f3fb06_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十二条（节选）　人民法院、人民检察院应当加强电子卷宗管理系统建设，
加强工作
-/
def check_b837f99564d0_32 : Rule := ⟨"人民法院、人民检察院", .strengthen, "电子卷宗管理系统建设"⟩
theorem rule_b837f99564d0_32 (e : Evidence) :
    review check_b837f99564d0_32 e = .missing ↔ gap check_b837f99564d0_32 e :=
  gap_iff check_b837f99564d0_32 e
example : tests check_b837f99564d0_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第四条（节选）　市、区人民政府应当加强对排水工作的领导，
加强工作
-/
def check_6c0d80ebec7c_4 : Rule := ⟨"市、区人民政府", .strengthen, "对排水工作的领导"⟩
theorem rule_6c0d80ebec7c_4 (e : Evidence) :
    review check_6c0d80ebec7c_4 e = .missing ↔ gap check_6c0d80ebec7c_4 e :=
  gap_iff check_6c0d80ebec7c_4 e
example : tests check_6c0d80ebec7c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第十四条（节选）　江北新区管委会、涉农的区人民政府应当加强辖区内农村污水处理设施的建设和管理，
加强工作
-/
def check_6c0d80ebec7c_14 : Rule := ⟨"江北新区管委会、涉农的区人民政府", .strengthen, "辖区内农村污水处理设施的建设和管理"⟩
theorem rule_6c0d80ebec7c_14 (e : Evidence) :
    review check_6c0d80ebec7c_14 e = .missing ↔ gap check_6c0d80ebec7c_14 e :=
  gap_iff check_6c0d80ebec7c_14 e
example : tests check_6c0d80ebec7c_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第六条（节选）　市、区人民政府和江北新区管理机构应当加强对教育督导工作的领导，
加强工作
-/
def check_b2eec7f81bf0_6 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对教育督导工作的领导"⟩
theorem rule_b2eec7f81bf0_6 (e : Evidence) :
    review check_b2eec7f81bf0_6 e = .missing ↔ gap check_b2eec7f81bf0_6 e :=
  gap_iff check_b2eec7f81bf0_6 e
example : tests check_b2eec7f81bf0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第二十三条（节选）　旅游景区、景点经营者应当加强环境保护和卫生管理，
加强工作
-/
def check_8467310cf4b0_23 : Rule := ⟨"旅游景区、景点经营者", .strengthen, "环境保护和卫生管理"⟩
theorem rule_8467310cf4b0_23 (e : Evidence) :
    review check_8467310cf4b0_23 e = .missing ↔ gap check_8467310cf4b0_23 e :=
  gap_iff check_8467310cf4b0_23 e
example : tests check_8467310cf4b0_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四条（节选）　市、区人民政府应当加强对旅游工作的组织和领导，
加强工作
-/
def check_f4392cc579cb_4 : Rule := ⟨"市、区人民政府", .strengthen, "对旅游工作的组织和领导"⟩
theorem rule_f4392cc579cb_4 (e : Evidence) :
    review check_f4392cc579cb_4 e = .missing ↔ gap check_f4392cc579cb_4 e :=
  gap_iff check_f4392cc579cb_4 e
example : tests check_f4392cc579cb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第十六条（节选）　文化广电新闻出版、工商等行政主管部门应当加强对音像制品、图书、报刊、影视节目、电子出版物、信息网络视听节目的监督检查，
加强工作
-/
def check_5e2eff7eb2ce_16 : Rule := ⟨"文化广电新闻出版、工商等行政主管部门", .strengthen, "对音像制品、图书、报刊、影视节目、电子出版物、信息网络视听节目的监督检查"⟩
theorem rule_5e2eff7eb2ce_16 (e : Evidence) :
    review check_5e2eff7eb2ce_16 e = .missing ↔ gap check_5e2eff7eb2ce_16 e :=
  gap_iff check_5e2eff7eb2ce_16 e
example : tests check_5e2eff7eb2ce_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第五条（节选）　法人和其他组织应当加强本单位的档案管理，
加强工作
-/
def check_9e9aaedc9ae2_5 : Rule := ⟨"法人和其他组织", .strengthen, "本单位的档案管理"⟩
theorem rule_9e9aaedc9ae2_5 (e : Evidence) :
    review check_9e9aaedc9ae2_5 e = .missing ↔ gap check_9e9aaedc9ae2_5 e :=
  gap_iff check_9e9aaedc9ae2_5 e
example : tests check_9e9aaedc9ae2_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构应当加强对残疾人就业工作的统筹规划，
加强工作
-/
def check_b6dd69a2af10_24 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对残疾人就业工作的统筹规划"⟩
theorem rule_b6dd69a2af10_24 (e : Evidence) :
    review check_b6dd69a2af10_24 e = .missing ↔ gap check_b6dd69a2af10_24 e :=
  gap_iff check_b6dd69a2af10_24 e
example : tests check_b6dd69a2af10_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第七条（节选）　市、区人民政府及其有关部门应当组织开展水环境保护的宣传教育，
组织开展活动
-/
def check_ef787242ea2c_7 : Rule := ⟨"市、区人民政府及其有关部门", .organizeConduct, "水环境保护的宣传教育"⟩
theorem rule_ef787242ea2c_7 (e : Evidence) :
    review check_ef787242ea2c_7 e = .missing ↔ gap check_ef787242ea2c_7 e :=
  gap_iff check_ef787242ea2c_7 e
example : tests check_ef787242ea2c_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十一条（节选）　管理机构应当组织编制汤山旅游资源保护、开发的详细规划和旅游功能区域的环境设计。
组织活动
-/
def check_4e05b612cca1_11 : Rule := ⟨"管理机构", .organize, "编制汤山旅游资源保护、开发的详细规划和旅游功能区域的环境设计"⟩
theorem rule_4e05b612cca1_11 (e : Evidence) :
    review check_4e05b612cca1_11 e = .missing ↔ gap check_4e05b612cca1_11 e :=
  gap_iff check_4e05b612cca1_11 e
example : tests check_4e05b612cca1_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第二十九条（节选）　景点景区管理单位应当加强公共卫生管理，
加强工作
-/
def check_4e05b612cca1_29 : Rule := ⟨"景点景区管理单位", .strengthen, "公共卫生管理"⟩
theorem rule_4e05b612cca1_29 (e : Evidence) :
    review check_4e05b612cca1_29 e = .missing ↔ gap check_4e05b612cca1_29 e :=
  gap_iff check_4e05b612cca1_29 e
example : tests check_4e05b612cca1_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二十七条（节选）　燃气汽车权属单位以及驾驶人应当加强对车用燃气设施的日常检查，
加强工作
-/
def check_13a148e8e314_27 : Rule := ⟨"燃气汽车权属单位以及驾驶人", .strengthen, "对车用燃气设施的日常检查"⟩
theorem rule_13a148e8e314_27 (e : Evidence) :
    review check_13a148e8e314_27 e = .missing ↔ gap check_13a148e8e314_27 e :=
  gap_iff check_13a148e8e314_27 e
example : tests check_13a148e8e314_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对电梯安全工作的领导，
加强工作
-/
def check_f55a0c3ff2b0_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_f55a0c3ff2b0_4 (e : Evidence) :
    review check_f55a0c3ff2b0_4 e = .missing ↔ gap check_f55a0c3ff2b0_4 e :=
  gap_iff check_f55a0c3ff2b0_4 e
example : tests check_f55a0c3ff2b0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对知识产权促进和保护工作的领导，
加强工作
-/
def check_719bc0378481_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对知识产权促进和保护工作的领导"⟩
theorem rule_719bc0378481_4 (e : Evidence) :
    review check_719bc0378481_4 e = .missing ↔ gap check_719bc0378481_4 e :=
  gap_iff check_719bc0378481_4 e
example : tests check_719bc0378481_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十三条（节选）　负有知识产权管理职责的部门及有关部门应当加强知识产权人才培训、完善人才政策，
加强工作
-/
def check_719bc0378481_43 : Rule := ⟨"负有知识产权管理职责的部门及有关部门", .strengthen, "知识产权人才培训、完善人才政策"⟩
theorem rule_719bc0378481_43 (e : Evidence) :
    review check_719bc0378481_43 e = .missing ↔ gap check_719bc0378481_43 e :=
  gap_iff check_719bc0378481_43 e
example : tests check_719bc0378481_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十九条（节选）　市、区人民政府、江北新区管理机构应当加强社会信用体系基础设施建设，
加强工作
-/
def check_515e0fb155dc_19 : Rule := ⟨"市、区人民政府、江北新区管理机构", .strengthen, "社会信用体系基础设施建设"⟩
theorem rule_515e0fb155dc_19 (e : Evidence) :
    review check_515e0fb155dc_19 e = .missing ↔ gap check_515e0fb155dc_19 e :=
  gap_iff check_515e0fb155dc_19 e
example : tests check_515e0fb155dc_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十三条（节选）　市、区人民政府和江北新区管理机构应当加强对社会组织的培育、扶持、服务、监管，
加强工作
-/
def check_5567adcc145b_53 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对社会组织的培育、扶持、服务、监管"⟩
theorem rule_5567adcc145b_53 (e : Evidence) :
    review check_5567adcc145b_53 e = .missing ↔ gap check_5567adcc145b_53 e :=
  gap_iff check_5567adcc145b_53 e
example : tests check_5567adcc145b_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六条（节选）　市、区人民政府和江北新区管理机构应当加强对本区域科学技术进步工作的组织和管理，
加强工作
-/
def check_3287e27298cb_6 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对本区域科学技术进步工作的组织和管理"⟩
theorem rule_3287e27298cb_6 (e : Evidence) :
    review check_3287e27298cb_6 e = .missing ↔ gap check_3287e27298cb_6 e :=
  gap_iff check_3287e27298cb_6 e
example : tests check_3287e27298cb_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第五条（节选）　市、区人民政府和江北新区管理机构应当加强本行政区域内红色文化资源保护利用工作的组织领导，
加强工作
-/
def check_95c5d8b0a110_5 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "本行政区域内红色文化资源保护利用工作的组织领导"⟩
theorem rule_95c5d8b0a110_5 (e : Evidence) :
    review check_95c5d8b0a110_5 e = .missing ↔ gap check_95c5d8b0a110_5 e :=
  gap_iff check_95c5d8b0a110_5 e
example : tests check_95c5d8b0a110_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第四条（节选）　市、区人民政府应当加强对航道管理工作的领导，
加强工作
-/
def check_24d951f38b16_4 : Rule := ⟨"市、区人民政府", .strengthen, "对航道管理工作的领导"⟩
theorem rule_24d951f38b16_4 (e : Evidence) :
    review check_24d951f38b16_4 e = .missing ↔ gap check_24d951f38b16_4 e :=
  gap_iff check_24d951f38b16_4 e
example : tests check_24d951f38b16_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十三条（节选）　公安机关交通管理部门应当加强对摩托车的管理，
加强工作
-/
def check_e3b6f3942ad4_13 : Rule := ⟨"公安机关交通管理部门", .strengthen, "对摩托车的管理"⟩
theorem rule_e3b6f3942ad4_13 (e : Evidence) :
    review check_e3b6f3942ad4_13 e = .missing ↔ gap check_e3b6f3942ad4_13 e :=
  gap_iff check_e3b6f3942ad4_13 e
example : tests check_e3b6f3942ad4_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第四条（节选）　邮政企业、快递企业应当加强服务质量管理，
加强工作
-/
def check_263f170233a2_4 : Rule := ⟨"邮政企业、快递企业", .strengthen, "服务质量管理"⟩
theorem rule_263f170233a2_4 (e : Evidence) :
    review check_263f170233a2_4 e = .missing ↔ gap check_263f170233a2_4 e :=
  gap_iff check_263f170233a2_4 e
example : tests check_263f170233a2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十七条（节选）　市、沿江各区人民政府和江北新区管理机构应当加强对长江岸线范围内水资源的保护，
加强工作
-/
def check_44474dc3f795_27 : Rule := ⟨"市、沿江各区人民政府和江北新区管理机构", .strengthen, "对长江岸线范围内水资源的保护"⟩
theorem rule_44474dc3f795_27 (e : Evidence) :
    review check_44474dc3f795_27 e = .missing ↔ gap check_44474dc3f795_27 e :=
  gap_iff check_44474dc3f795_27 e
example : tests check_44474dc3f795_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对院前医疗急救工作的领导，
加强工作
-/
def check_fffddb5d76b9_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", .strengthen, "对院前医疗急救工作的领导"⟩
theorem rule_fffddb5d76b9_4 (e : Evidence) :
    review check_fffddb5d76b9_4 e = .missing ↔ gap check_fffddb5d76b9_4 e :=
  gap_iff check_fffddb5d76b9_4 e
example : tests check_fffddb5d76b9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第四条（节选）　市、区人民政府应当加强对非物质文化遗产保护工作的领导，
加强工作
-/
def check_d17ffa001aa2_4 : Rule := ⟨"市、区人民政府", .strengthen, "对非物质文化遗产保护工作的领导"⟩
theorem rule_d17ffa001aa2_4 (e : Evidence) :
    review check_d17ffa001aa2_4 e = .missing ↔ gap check_d17ffa001aa2_4 e :=
  gap_iff check_d17ffa001aa2_4 e
example : tests check_d17ffa001aa2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第二十五条（节选）　市、区人民政府应当组织做好非物质文化遗产的宣传、展示、展演工作。
组织活动
-/
def check_d17ffa001aa2_25 : Rule := ⟨"市、区人民政府", .organize, "做好非物质文化遗产的宣传、展示、展演工作"⟩
theorem rule_d17ffa001aa2_25 (e : Evidence) :
    review check_d17ffa001aa2_25 e = .missing ↔ gap check_d17ffa001aa2_25 e :=
  gap_iff check_d17ffa001aa2_25 e
example : tests check_d17ffa001aa2_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
