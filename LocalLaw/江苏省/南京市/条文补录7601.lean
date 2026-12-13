import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十九条（节选）　国有股东应当加强国有股权管理，
正向行为及其限定核对
-/
def check_7eb19cb50f17_19 : Rule :=
  ⟨"国有股东", .duty, none, "加强", "国有股权管理"⟩
theorem rule_7eb19cb50f17_19 (e : Evidence) :
    review check_7eb19cb50f17_19 e = .fulfilled ∨ review check_7eb19cb50f17_19 e = .exercised ∨
      review check_7eb19cb50f17_19 e = .prohibited ↔ occurred check_7eb19cb50f17_19 e :=
  event_iff check_7eb19cb50f17_19 e
example : tests check_7eb19cb50f17_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十一条（节选）　市、区人民政府和江北新区管理机构应当加大对节水农业设施和雨水积蓄利用设施建设的投入，
正向行为及其限定核对
-/
def check_489c86034bc0_31 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .duty, none, "加大", "对节水农业设施和雨水积蓄利用设施建设的投入"⟩
theorem rule_489c86034bc0_31 (e : Evidence) :
    review check_489c86034bc0_31 e = .fulfilled ∨ review check_489c86034bc0_31 e = .exercised ∨
      review check_489c86034bc0_31 e = .prohibited ↔ occurred check_489c86034bc0_31 e :=
  event_iff check_489c86034bc0_31 e
example : tests check_489c86034bc0_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十七条（节选）　从事技术成果评估、检测的机构应当具有法定资质，
正向行为及其限定核对
-/
def check_69fd8b4c0f87_47 : Rule :=
  ⟨"从事技术成果评估、检测的机构", .duty, none, "具有", "法定资质"⟩
theorem rule_69fd8b4c0f87_47 (e : Evidence) :
    review check_69fd8b4c0f87_47 e = .fulfilled ∨ review check_69fd8b4c0f87_47 e = .exercised ∨
      review check_69fd8b4c0f87_47 e = .prohibited ↔ occurred check_69fd8b4c0f87_47 e :=
  event_iff check_69fd8b4c0f87_47 e
example : tests check_69fd8b4c0f87_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第十八条（节选）　利用候车亭、站牌、公共客运车辆等设施设置广告的，不得影响公共客运设施安全，
禁止行为与对象同案核对
-/
def check_ea838167428b_18 : Rule :=
  ⟨"利用候车亭、站牌、公共客运车辆等设施设置广告的，", .ban, none, "影响", "公共客运设施安全"⟩
theorem rule_ea838167428b_18 (e : Evidence) :
    review check_ea838167428b_18 e = .fulfilled ∨ review check_ea838167428b_18 e = .exercised ∨
      review check_ea838167428b_18 e = .prohibited ↔ occurred check_ea838167428b_18 e :=
  event_iff check_ea838167428b_18 e
example : tests check_ea838167428b_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_6e31a4b6b7a9_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_6e31a4b6b7a9_4 (e : Evidence) :
    review check_6e31a4b6b7a9_4 e = .fulfilled ∨ review check_6e31a4b6b7a9_4 e = .exercised ∨
      review check_6e31a4b6b7a9_4 e = .prohibited ↔ occurred check_6e31a4b6b7a9_4 e :=
  event_iff check_6e31a4b6b7a9_4 e
example : tests check_6e31a4b6b7a9_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_6e31a4b6b7a9_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_6e31a4b6b7a9_5 (e : Evidence) :
    review check_6e31a4b6b7a9_5 e = .fulfilled ∨ review check_6e31a4b6b7a9_5 e = .exercised ∨
      review check_6e31a4b6b7a9_5 e = .prohibited ↔ occurred check_6e31a4b6b7a9_5 e :=
  event_iff check_6e31a4b6b7a9_5 e
example : tests check_6e31a4b6b7a9_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第八条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_6e31a4b6b7a9_8 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_6e31a4b6b7a9_8 (e : Evidence) :
    review check_6e31a4b6b7a9_8 e = .fulfilled ∨ review check_6e31a4b6b7a9_8 e = .exercised ∨
      review check_6e31a4b6b7a9_8 e = .prohibited ↔ occurred check_6e31a4b6b7a9_8 e :=
  event_iff check_6e31a4b6b7a9_8 e
example : tests check_6e31a4b6b7a9_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十一条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_6e31a4b6b7a9_71 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_6e31a4b6b7a9_71 (e : Evidence) :
    review check_6e31a4b6b7a9_71 e = .fulfilled ∨ review check_6e31a4b6b7a9_71 e = .exercised ∨
      review check_6e31a4b6b7a9_71 e = .prohibited ↔ occurred check_6e31a4b6b7a9_71 e :=
  event_iff check_6e31a4b6b7a9_71 e
example : tests check_6e31a4b6b7a9_71 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第十三条（节选）　市场经营者的企业名称应当具有市场的含义。
正向行为及其限定核对
-/
def check_6b0c94a089c5_13 : Rule :=
  ⟨"市场经营者的企业名称", .duty, none, "具有", "市场的含义"⟩
theorem rule_6b0c94a089c5_13 (e : Evidence) :
    review check_6b0c94a089c5_13 e = .fulfilled ∨ review check_6b0c94a089c5_13 e = .exercised ∨
      review check_6b0c94a089c5_13 e = .prohibited ↔ occurred check_6b0c94a089c5_13 e :=
  event_iff check_6b0c94a089c5_13 e
example : tests check_6b0c94a089c5_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第四十二条（节选）　执行公务应当出示有关证件。
正向行为及其限定核对
-/
def check_6b0c94a089c5_42 : Rule :=
  ⟨"执行公务", .duty, none, "出示", "有关证件"⟩
theorem rule_6b0c94a089c5_42 (e : Evidence) :
    review check_6b0c94a089c5_42 e = .fulfilled ∨ review check_6b0c94a089c5_42 e = .exercised ∨
      review check_6b0c94a089c5_42 e = .prohibited ↔ occurred check_6b0c94a089c5_42 e :=
  event_iff check_6b0c94a089c5_42 e
example : tests check_6b0c94a089c5_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十七条（节选）　历史文化资源和自然生态资源集中的地区，以及长江岸线、地下空间等其他特定用途的空间区域，应当加强国土空间规划管理，
正向行为及其限定核对
-/
def check_569a40208a01_27 : Rule :=
  ⟨"历史文化资源和自然生态资源集中的地区，以及长江岸线、地下空间等其他特定用途的空间区域，", .duty, none, "加强", "国土空间规划管理"⟩
theorem rule_569a40208a01_27 (e : Evidence) :
    review check_569a40208a01_27 e = .fulfilled ∨ review check_569a40208a01_27 e = .exercised ∨
      review check_569a40208a01_27 e = .prohibited ↔ occurred check_569a40208a01_27 e :=
  event_iff check_569a40208a01_27 e
example : tests check_569a40208a01_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十六条（节选）　发展和改革、规划和自然资源、生态环境、城乡建设、住房保障和房产、交通运输、城市管理、农业农村、市场监管等有关行政主管部门应当加强监管信息共享和协调联动，
正向行为及其限定核对
-/
def check_569a40208a01_56 : Rule :=
  ⟨"发展和改革、规划和自然资源、生态环境、城乡建设、住房保障和房产、交通运输、城市管理、农业农村、市场监管等有关行政主管部门", .duty, none, "加强", "监管信息共享和协调联动"⟩
theorem rule_569a40208a01_56 (e : Evidence) :
    review check_569a40208a01_56 e = .fulfilled ∨ review check_569a40208a01_56 e = .exercised ∨
      review check_569a40208a01_56 e = .prohibited ↔ occurred check_569a40208a01_56 e :=
  event_iff check_569a40208a01_56 e
example : tests check_569a40208a01_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第七条（节选）　地名管理工作经费应当列入同级财政预算，
正向行为及其限定核对
-/
def check_607306b04582_7 : Rule :=
  ⟨"地名管理工作经费", .duty, none, "列入", "同级财政预算"⟩
theorem rule_607306b04582_7 (e : Evidence) :
    review check_607306b04582_7 e = .fulfilled ∨ review check_607306b04582_7 e = .exercised ∨
      review check_607306b04582_7 e = .prohibited ↔ occurred check_607306b04582_7 e :=
  event_iff check_607306b04582_7 e
example : tests check_607306b04582_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十条（节选）　市、县规划部门应当使用经同级地名主管部门审核的名称。
正向行为及其限定核对
-/
def check_607306b04582_20 : Rule :=
  ⟨"市、县规划部门", .duty, none, "使用", "经同级地名主管部门审核的名称"⟩
theorem rule_607306b04582_20 (e : Evidence) :
    review check_607306b04582_20 e = .fulfilled ∨ review check_607306b04582_20 e = .exercised ∨
      review check_607306b04582_20 e = .prohibited ↔ occurred check_607306b04582_20 e :=
  event_iff check_607306b04582_20 e
example : tests check_607306b04582_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十条（节选）　承运建筑垃圾运输业务，应当使用符合规定的运输车辆，
正向行为及其限定核对
-/
def check_d8a6dd6de064_30 : Rule :=
  ⟨"承运建筑垃圾运输业务，", .duty, none, "使用", "符合规定的运输车辆"⟩
theorem rule_d8a6dd6de064_30 (e : Evidence) :
    review check_d8a6dd6de064_30 e = .fulfilled ∨ review check_d8a6dd6de064_30 e = .exercised ∨
      review check_d8a6dd6de064_30 e = .prohibited ↔ occurred check_d8a6dd6de064_30 e :=
  event_iff check_d8a6dd6de064_30 e
example : tests check_d8a6dd6de064_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第四十条（节选）　镇人民政府（街道办事处）应当安排专职或者兼职绿化管理人员，
正向行为及其限定核对
-/
def check_6b6011b9f5ed_40 : Rule :=
  ⟨"镇人民政府（街道办事处）", .duty, none, "安排", "专职或者兼职绿化管理人员"⟩
theorem rule_6b6011b9f5ed_40 (e : Evidence) :
    review check_6b6011b9f5ed_40 e = .fulfilled ∨ review check_6b6011b9f5ed_40 e = .exercised ∨
      review check_6b6011b9f5ed_40 e = .prohibited ↔ occurred check_6b6011b9f5ed_40 e :=
  event_iff check_6b6011b9f5ed_40 e
example : tests check_6b6011b9f5ed_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十二条（节选）　城市道路清扫保洁应当达到市容环境卫生作业质量标准，
正向行为及其限定核对
-/
def check_7be9f2a3a457_42 : Rule :=
  ⟨"城市道路清扫保洁", .duty, none, "达到", "市容环境卫生作业质量标准"⟩
theorem rule_7be9f2a3a457_42 (e : Evidence) :
    review check_7be9f2a3a457_42 e = .fulfilled ∨ review check_7be9f2a3a457_42 e = .exercised ∨
      review check_7be9f2a3a457_42 e = .prohibited ↔ occurred check_7be9f2a3a457_42 e :=
  event_iff check_7be9f2a3a457_42 e
example : tests check_7be9f2a3a457_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十条（节选）　单位和个人装修经营场所的临街立面，在临街建（构）筑物上开设门窗、变更门窗形式或者位置，不得影响景观，
禁止行为与对象同案核对
-/
def check_76c6519fcf02_40 : Rule :=
  ⟨"单位和个人装修经营场所的临街立面，在临街建（构）筑物上开设门窗、变更门窗形式或者位置，", .ban, none, "影响", "景观"⟩
theorem rule_76c6519fcf02_40 (e : Evidence) :
    review check_76c6519fcf02_40 e = .fulfilled ∨ review check_76c6519fcf02_40 e = .exercised ∨
      review check_76c6519fcf02_40 e = .prohibited ↔ occurred check_76c6519fcf02_40 e :=
  event_iff check_76c6519fcf02_40 e
example : tests check_76c6519fcf02_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十四条（节选）　政府组织或者补贴的创业培训和实用技能培训，应当保证妇女占有适当比例，
正向行为及其限定核对
-/
def check_b4f23f7b5c93_24 : Rule :=
  ⟨"政府组织或者补贴的创业培训和实用技能培训，", .duty, none, "保证", "妇女占有适当比例"⟩
theorem rule_b4f23f7b5c93_24 (e : Evidence) :
    review check_b4f23f7b5c93_24 e = .fulfilled ∨ review check_b4f23f7b5c93_24 e = .exercised ∨
      review check_b4f23f7b5c93_24 e = .prohibited ↔ occurred check_b4f23f7b5c93_24 e :=
  event_iff check_b4f23f7b5c93_24 e
example : tests check_b4f23f7b5c93_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十三条（节选）　夫妻应当共同承担养育、教育未成年子女等家庭责任。
正向行为及其限定核对
-/
def check_b4f23f7b5c93_43 : Rule :=
  ⟨"夫妻", .duty, (some "共同"), "承担", "养育、教育未成年子女等家庭责任"⟩
theorem rule_b4f23f7b5c93_43 (e : Evidence) :
    review check_b4f23f7b5c93_43 e = .fulfilled ∨ review check_b4f23f7b5c93_43 e = .exercised ∨
      review check_b4f23f7b5c93_43 e = .prohibited ↔ occurred check_b4f23f7b5c93_43 e :=
  event_iff check_b4f23f7b5c93_43 e
example : tests check_b4f23f7b5c93_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十三条（节选）　律师的合法执业活动受法律保护，任何组织和个人不得阻碍律师依法执业，
禁止行为与对象同案核对
-/
def check_b837f99564d0_23 : Rule :=
  ⟨"律师的合法执业活动受法律保护，任何组织和个人", .ban, none, "阻碍", "律师依法执业"⟩
theorem rule_b837f99564d0_23 (e : Evidence) :
    review check_b837f99564d0_23 e = .fulfilled ∨ review check_b837f99564d0_23 e = .exercised ∨
      review check_b837f99564d0_23 e = .prohibited ↔ occurred check_b837f99564d0_23 e :=
  event_iff check_b837f99564d0_23 e
example : tests check_b837f99564d0_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第四十七条（节选）　房屋安全行政主管部门应当加强对既有建筑幕墙维护检修的监督管理，
正向行为及其限定核对
-/
def check_6d2f56e34b06_47 : Rule :=
  ⟨"房屋安全行政主管部门", .duty, none, "加强", "对既有建筑幕墙维护检修的监督管理"⟩
theorem rule_6d2f56e34b06_47 (e : Evidence) :
    review check_6d2f56e34b06_47 e = .fulfilled ∨ review check_6d2f56e34b06_47 e = .exercised ∨
      review check_6d2f56e34b06_47 e = .prohibited ↔ occurred check_6d2f56e34b06_47 e :=
  event_iff check_6d2f56e34b06_47 e
example : tests check_6d2f56e34b06_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第十条（节选）　经规划确定的公共排水设施用地，未经法定程序不得改变用途。
禁止行为与对象同案核对
-/
def check_6c0d80ebec7c_10 : Rule :=
  ⟨"经规划确定的公共排水设施用地，未经法定程序", .ban, none, "改变", "用途"⟩
theorem rule_6c0d80ebec7c_10 (e : Evidence) :
    review check_6c0d80ebec7c_10 e = .fulfilled ∨ review check_6c0d80ebec7c_10 e = .exercised ∨
      review check_6c0d80ebec7c_10 e = .prohibited ↔ occurred check_6c0d80ebec7c_10 e :=
  event_iff check_6c0d80ebec7c_10 e
example : tests check_6c0d80ebec7c_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二十八条（节选）　教育督导工作应当加强信息化建设，
正向行为及其限定核对
-/
def check_b2eec7f81bf0_28 : Rule :=
  ⟨"教育督导工作", .duty, none, "加强", "信息化建设"⟩
theorem rule_b2eec7f81bf0_28 (e : Evidence) :
    review check_b2eec7f81bf0_28 e = .fulfilled ∨ review check_b2eec7f81bf0_28 e = .exercised ∨
      review check_b2eec7f81bf0_28 e = .prohibited ↔ occurred check_b2eec7f81bf0_28 e :=
  event_iff check_b2eec7f81bf0_28 e
example : tests check_b2eec7f81bf0_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第七条（节选）　国家机关、企事业单位、人民团体以及其他组织和个人，应当结合自身实际积极参与文明行为促进工作。
正向行为及其限定核对
-/
def check_df0d94c62513_7 : Rule :=
  ⟨"国家机关、企事业单位、人民团体以及其他组织和个人，", .duty, none, "结合", "自身实际积极参与文明行为促进工作"⟩
theorem rule_df0d94c62513_7 (e : Evidence) :
    review check_df0d94c62513_7 e = .fulfilled ∨ review check_df0d94c62513_7 e = .exercised ∨
      review check_df0d94c62513_7 e = .prohibited ↔ occurred check_df0d94c62513_7 e :=
  event_iff check_df0d94c62513_7 e
example : tests check_df0d94c62513_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第三十四条（节选）　网络服务提供者应当加强对网络信息的监管，
正向行为及其限定核对
-/
def check_5e2eff7eb2ce_34 : Rule :=
  ⟨"网络服务提供者", .duty, none, "加强", "对网络信息的监管"⟩
theorem rule_5e2eff7eb2ce_34 (e : Evidence) :
    review check_5e2eff7eb2ce_34 e = .fulfilled ∨ review check_5e2eff7eb2ce_34 e = .exercised ∨
      review check_5e2eff7eb2ce_34 e = .prohibited ↔ occurred check_5e2eff7eb2ce_34 e :=
  event_iff check_5e2eff7eb2ce_34 e
example : tests check_5e2eff7eb2ce_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十五条（节选）　体育、人力资源和社会保障等行政主管部门和残疾人联合会应当鼓励残疾人参与竞技体育和群众体育事业，
正向行为及其限定核对
-/
def check_b6dd69a2af10_35 : Rule :=
  ⟨"体育、人力资源和社会保障等行政主管部门和残疾人联合会", .duty, none, "鼓励", "残疾人参与竞技体育和群众体育事业"⟩
theorem rule_b6dd69a2af10_35 (e : Evidence) :
    review check_b6dd69a2af10_35 e = .fulfilled ∨ review check_b6dd69a2af10_35 e = .exercised ∨
      review check_b6dd69a2af10_35 e = .prohibited ↔ occurred check_b6dd69a2af10_35 e :=
  event_iff check_b6dd69a2af10_35 e
example : tests check_b6dd69a2af10_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十二条（节选）　农业农村、商务等行政主管部门应当推进地产洁净农产品入市。
正向行为及其限定核对
-/
def check_ed9d801dc2e4_22 : Rule :=
  ⟨"农业农村、商务等行政主管部门", .duty, none, "推进", "地产洁净农产品入市"⟩
theorem rule_ed9d801dc2e4_22 (e : Evidence) :
    review check_ed9d801dc2e4_22 e = .fulfilled ∨ review check_ed9d801dc2e4_22 e = .exercised ∨
      review check_ed9d801dc2e4_22 e = .prohibited ↔ occurred check_ed9d801dc2e4_22 e :=
  event_iff check_ed9d801dc2e4_22 e
example : tests check_ed9d801dc2e4_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七十条（节选）　本市依法成立的信用服务行业协会商会应当加强行业自律，
正向行为及其限定核对
-/
def check_515e0fb155dc_70 : Rule :=
  ⟨"本市依法成立的信用服务行业协会商会", .duty, none, "加强", "行业自律"⟩
theorem rule_515e0fb155dc_70 (e : Evidence) :
    review check_515e0fb155dc_70 e = .fulfilled ∨ review check_515e0fb155dc_70 e = .exercised ∨
      review check_515e0fb155dc_70 e = .prohibited ↔ occurred check_515e0fb155dc_70 e :=
  event_iff check_515e0fb155dc_70 e
example : tests check_515e0fb155dc_70 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第十三条（节选）　学会和企业、事业单位科协的专职工作人员，可以参照享受其所在单位工作人员的同等待遇。
可选行为及其限定核对
-/
def check_eadd4a8c392f_13 : Rule :=
  ⟨"学会和企业、事业单位科协的专职工作人员，", .option, none, "参照", "享受其所在单位工作人员的同等待遇"⟩
theorem rule_eadd4a8c392f_13 (e : Evidence) :
    review check_eadd4a8c392f_13 e = .fulfilled ∨ review check_eadd4a8c392f_13 e = .exercised ∨
      review check_eadd4a8c392f_13 e = .prohibited ↔ occurred check_eadd4a8c392f_13 e :=
  event_iff check_eadd4a8c392f_13 e
example : tests check_eadd4a8c392f_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十七条（节选）　市、区人民政府和江北新区管理机构应当保障民营企业依法参与市场公平竞争的权利，
正向行为及其限定核对
-/
def check_3287e27298cb_27 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .duty, none, "保障", "民营企业依法参与市场公平竞争的权利"⟩
theorem rule_3287e27298cb_27 (e : Evidence) :
    review check_3287e27298cb_27 e = .fulfilled ∨ review check_3287e27298cb_27 e = .exercised ∨
      review check_3287e27298cb_27 e = .prohibited ↔ occurred check_3287e27298cb_27 e :=
  event_iff check_3287e27298cb_27 e
example : tests check_3287e27298cb_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十八条（节选）　传承弘扬红色文化应当尊重历史史实，
正向行为及其限定核对
-/
def check_95c5d8b0a110_28 : Rule :=
  ⟨"传承弘扬红色文化", .duty, none, "尊重", "历史史实"⟩
theorem rule_95c5d8b0a110_28 (e : Evidence) :
    review check_95c5d8b0a110_28 e = .fulfilled ∨ review check_95c5d8b0a110_28 e = .exercised ∨
      review check_95c5d8b0a110_28 e = .prohibited ↔ occurred check_95c5d8b0a110_28 e :=
  event_iff check_95c5d8b0a110_28 e
example : tests check_95c5d8b0a110_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第五条（节选）　任何单位或者个人不得损毁邮政、快递设施或者影响其正常使用，
禁止行为与对象同案核对
-/
def check_263f170233a2_5 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "损毁", "邮政、快递设施或者影响其正常使用"⟩
theorem rule_263f170233a2_5 (e : Evidence) :
    review check_263f170233a2_5 e = .fulfilled ∨ review check_263f170233a2_5 e = .exercised ∨
      review check_263f170233a2_5 e = .prohibited ↔ occurred check_263f170233a2_5 e :=
  event_iff check_263f170233a2_5 e
example : tests check_263f170233a2_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
