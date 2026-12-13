import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十二条（节选）　市和区、县（市）人民政府及其有关主管部门应当优化不动产登记办事流程，
正向行为及其限定核对
-/
def check_1374f146715e_42 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关主管部门", .duty, none, "优化", "不动产登记办事流程"⟩
theorem rule_1374f146715e_42 (e : Evidence) :
    review check_1374f146715e_42 e = .fulfilled ∨ review check_1374f146715e_42 e = .exercised ∨
      review check_1374f146715e_42 e = .prohibited ↔ occurred check_1374f146715e_42 e :=
  event_iff check_1374f146715e_42 e
example : tests check_1374f146715e_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第十六条（节选）　再生资源回收站（点）应当保持周围环境整洁，
正向行为及其限定核对
-/
def check_66861cdfde92_16 : Rule :=
  ⟨"再生资源回收站（点）", .duty, none, "保持", "周围环境整洁"⟩
theorem rule_66861cdfde92_16 (e : Evidence) :
    review check_66861cdfde92_16 e = .fulfilled ∨ review check_66861cdfde92_16 e = .exercised ∨
      review check_66861cdfde92_16 e = .prohibited ↔ occurred check_66861cdfde92_16 e :=
  event_iff check_66861cdfde92_16 e
example : tests check_66861cdfde92_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_cbc36c1f145c_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_cbc36c1f145c_5 (e : Evidence) :
    review check_cbc36c1f145c_5 e = .fulfilled ∨ review check_cbc36c1f145c_5 e = .exercised ∨
      review check_cbc36c1f145c_5 e = .prohibited ↔ occurred check_cbc36c1f145c_5 e :=
  event_iff check_cbc36c1f145c_5 e
example : tests check_cbc36c1f145c_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_cbc36c1f145c_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_cbc36c1f145c_6 (e : Evidence) :
    review check_cbc36c1f145c_6 e = .fulfilled ∨ review check_cbc36c1f145c_6 e = .exercised ∨
      review check_cbc36c1f145c_6 e = .prohibited ↔ occurred check_cbc36c1f145c_6 e :=
  event_iff check_cbc36c1f145c_6 e
example : tests check_cbc36c1f145c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第九条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_cbc36c1f145c_9 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_cbc36c1f145c_9 (e : Evidence) :
    review check_cbc36c1f145c_9 e = .fulfilled ∨ review check_cbc36c1f145c_9 e = .exercised ∨
      review check_cbc36c1f145c_9 e = .prohibited ↔ occurred check_cbc36c1f145c_9 e :=
  event_iff check_cbc36c1f145c_9 e
example : tests check_cbc36c1f145c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六十四条（节选）　修改地方性法规，应当采取修正或者修订的方式。
正向行为及其限定核对
-/
def check_cbc36c1f145c_64 : Rule :=
  ⟨"修改地方性法规，", .duty, none, "采取", "修正或者修订的方式"⟩
theorem rule_cbc36c1f145c_64 (e : Evidence) :
    review check_cbc36c1f145c_64 e = .fulfilled ∨ review check_cbc36c1f145c_64 e = .exercised ∨
      review check_cbc36c1f145c_64 e = .prohibited ↔ occurred check_cbc36c1f145c_64 e :=
  event_iff check_cbc36c1f145c_64 e
example : tests check_cbc36c1f145c_64 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六十七条（节选）　地方性法规草案与本市的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_cbc36c1f145c_67 : Rule :=
  ⟨"地方性法规草案与本市的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_cbc36c1f145c_67 (e : Evidence) :
    review check_cbc36c1f145c_67 e = .fulfilled ∨ review check_cbc36c1f145c_67 e = .exercised ∨
      review check_cbc36c1f145c_67 e = .prohibited ↔ occurred check_cbc36c1f145c_67 e :=
  event_iff check_cbc36c1f145c_67 e
example : tests check_cbc36c1f145c_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十一条（节选）　城市规划确定的地铁用地，未经法定程序调整，不得改变用途。
禁止行为与对象同案核对
-/
def check_7cf88e5d32b3_11 : Rule :=
  ⟨"城市规划确定的地铁用地，未经法定程序调整，", .ban, none, "改变", "用途"⟩
theorem rule_7cf88e5d32b3_11 (e : Evidence) :
    review check_7cf88e5d32b3_11 e = .fulfilled ∨ review check_7cf88e5d32b3_11 e = .exercised ∨
      review check_7cf88e5d32b3_11 e = .prohibited ↔ occurred check_7cf88e5d32b3_11 e :=
  event_iff check_7cf88e5d32b3_11 e
example : tests check_7cf88e5d32b3_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第十四条（节选）　旧城区的改造建设应当优化功能布局，
正向行为及其限定核对
-/
def check_3b41a35a9a30_14 : Rule :=
  ⟨"旧城区的改造建设", .duty, none, "优化", "功能布局"⟩
theorem rule_3b41a35a9a30_14 (e : Evidence) :
    review check_3b41a35a9a30_14 e = .fulfilled ∨ review check_3b41a35a9a30_14 e = .exercised ∨
      review check_3b41a35a9a30_14 e = .prohibited ↔ occurred check_3b41a35a9a30_14 e :=
  event_iff check_3b41a35a9a30_14 e
example : tests check_3b41a35a9a30_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十四条（节选）　公共汽车客运设施的建设和维护项目应当纳入本级人民政府城市建设计划。
正向行为及其限定核对
-/
def check_d2495461dbe2_14 : Rule :=
  ⟨"公共汽车客运设施的建设和维护项目", .duty, none, "纳入", "本级人民政府城市建设计划"⟩
theorem rule_d2495461dbe2_14 (e : Evidence) :
    review check_d2495461dbe2_14 e = .fulfilled ∨ review check_d2495461dbe2_14 e = .exercised ∨
      review check_d2495461dbe2_14 e = .prohibited ↔ occurred check_d2495461dbe2_14 e :=
  event_iff check_d2495461dbe2_14 e
example : tests check_d2495461dbe2_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十五条（节选）　经营者应当服从公共交通管理机构作出的调整方案。
正向行为及其限定核对
-/
def check_d2495461dbe2_25 : Rule :=
  ⟨"经营者", .duty, none, "服从", "公共交通管理机构作出的调整方案"⟩
theorem rule_d2495461dbe2_25 (e : Evidence) :
    review check_d2495461dbe2_25 e = .fulfilled ∨ review check_d2495461dbe2_25 e = .exercised ∨
      review check_d2495461dbe2_25 e = .prohibited ↔ occurred check_d2495461dbe2_25 e :=
  event_iff check_d2495461dbe2_25 e
example : tests check_d2495461dbe2_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十条（节选）　不依附于道路的城市地下综合管廊应当分别纳入相关项目计划，
正向行为及其限定核对
-/
def check_bb6f50f8b131_20 : Rule :=
  ⟨"不依附于道路的城市地下综合管廊", .duty, (some "分别"), "纳入", "相关项目计划"⟩
theorem rule_bb6f50f8b131_20 (e : Evidence) :
    review check_bb6f50f8b131_20 e = .fulfilled ∨ review check_bb6f50f8b131_20 e = .exercised ∨
      review check_bb6f50f8b131_20 e = .prohibited ↔ occurred check_bb6f50f8b131_20 e :=
  event_iff check_bb6f50f8b131_20 e
example : tests check_bb6f50f8b131_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十九条（节选）　建筑施工现场内应当设置厕所和密闭式垃圾站或者垃圾收集容器，
正向行为及其限定核对
-/
def check_2f130a0cf90e_39 : Rule :=
  ⟨"建筑施工现场内", .duty, none, "设置", "厕所和密闭式垃圾站或者垃圾收集容器"⟩
theorem rule_2f130a0cf90e_39 (e : Evidence) :
    review check_2f130a0cf90e_39 e = .fulfilled ∨ review check_2f130a0cf90e_39 e = .exercised ∨
      review check_2f130a0cf90e_39 e = .prohibited ↔ occurred check_2f130a0cf90e_39 e :=
  event_iff check_2f130a0cf90e_39 e
example : tests check_2f130a0cf90e_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十二条（节选）　排水户及居民向城市排水设施排放污水的，应当依法缴纳城市污水处理费，
正向行为及其限定核对
-/
def check_e391dbe112de_22 : Rule :=
  ⟨"排水户及居民向城市排水设施排放污水的，", .duty, (some "依法"), "缴纳", "城市污水处理费"⟩
theorem rule_e391dbe112de_22 (e : Evidence) :
    review check_e391dbe112de_22 e = .fulfilled ∨ review check_e391dbe112de_22 e = .exercised ∨
      review check_e391dbe112de_22 e = .prohibited ↔ occurred check_e391dbe112de_22 e :=
  event_iff check_e391dbe112de_22 e
example : tests check_e391dbe112de_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十六条（节选）　城市道路的养护、维修专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_986a460e49dd_26 : Rule :=
  ⟨"城市道路的养护、维修专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_986a460e49dd_26 (e : Evidence) :
    review check_986a460e49dd_26 e = .fulfilled ∨ review check_986a460e49dd_26 e = .exercised ∨
      review check_986a460e49dd_26 e = .prohibited ↔ occurred check_986a460e49dd_26 e :=
  event_iff check_986a460e49dd_26 e
example : tests check_986a460e49dd_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第二十六条（节选）　严格按照国家高能耗、高污染行业准入条件规定，控制煤炭、钢铁、水泥等重点产能过剩行业新增项目，改建、扩建项目应当实行产能等量或者减量置换。
正向行为及其限定核对
-/
def check_98dd6e7f29af_26 : Rule :=
  ⟨"严格按照国家高能耗、高污染行业准入条件规定，控制煤炭、钢铁、水泥等重点产能过剩行业新增项目，改建、扩建项目", .duty, none, "实行", "产能等量或者减量置换"⟩
theorem rule_98dd6e7f29af_26 (e : Evidence) :
    review check_98dd6e7f29af_26 e = .fulfilled ∨ review check_98dd6e7f29af_26 e = .exercised ∨
      review check_98dd6e7f29af_26 e = .prohibited ↔ occurred check_98dd6e7f29af_26 e :=
  event_iff check_98dd6e7f29af_26 e
example : tests check_98dd6e7f29af_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十六条（节选）　装卸、运输可能产生扬尘污染的散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒，
正向行为及其限定核对
-/
def check_98dd6e7f29af_36 : Rule :=
  ⟨"装卸、运输可能产生扬尘污染的散装、流体物料的车辆，", .duty, none, "采取", "密闭或者其他措施防止物料遗撒"⟩
theorem rule_98dd6e7f29af_36 (e : Evidence) :
    review check_98dd6e7f29af_36 e = .fulfilled ∨ review check_98dd6e7f29af_36 e = .exercised ∨
      review check_98dd6e7f29af_36 e = .prohibited ↔ occurred check_98dd6e7f29af_36 e :=
  event_iff check_98dd6e7f29af_36 e
example : tests check_98dd6e7f29af_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十一条（节选）　举办幼儿园应当符合本地区学前教育发展的要求，
正向行为及其限定核对
-/
def check_7cc8d1f1f843_11 : Rule :=
  ⟨"举办幼儿园", .duty, none, "符合", "本地区学前教育发展的要求"⟩
theorem rule_7cc8d1f1f843_11 (e : Evidence) :
    review check_7cc8d1f1f843_11 e = .fulfilled ∨ review check_7cc8d1f1f843_11 e = .exercised ∨
      review check_7cc8d1f1f843_11 e = .prohibited ↔ occurred check_7cc8d1f1f843_11 e :=
  event_iff check_7cc8d1f1f843_11 e
example : tests check_7cc8d1f1f843_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十条（节选）　幼儿园教职工应当具备国家和省、市规定的任职条件或者取得相应的职业资格。
正向行为及其限定核对
-/
def check_7cc8d1f1f843_20 : Rule :=
  ⟨"幼儿园教职工", .duty, none, "具备", "国家和省、市规定的任职条件或者取得相应的职业资格"⟩
theorem rule_7cc8d1f1f843_20 (e : Evidence) :
    review check_7cc8d1f1f843_20 e = .fulfilled ∨ review check_7cc8d1f1f843_20 e = .exercised ∨
      review check_7cc8d1f1f843_20 e = .prohibited ↔ occurred check_7cc8d1f1f843_20 e :=
  event_iff check_7cc8d1f1f843_20 e
example : tests check_7cc8d1f1f843_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第二十一条（节选）　工业热力应当实行热计量。
正向行为及其限定核对
-/
def check_e37fe7aefd50_21 : Rule :=
  ⟨"工业热力", .duty, none, "实行", "热计量"⟩
theorem rule_e37fe7aefd50_21 (e : Evidence) :
    review check_e37fe7aefd50_21 e = .fulfilled ∨ review check_e37fe7aefd50_21 e = .exercised ∨
      review check_e37fe7aefd50_21 e = .prohibited ↔ occurred check_e37fe7aefd50_21 e :=
  event_iff check_e37fe7aefd50_21 e
example : tests check_e37fe7aefd50_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十条（节选）　全市应当确定统一的志愿服务标志、志愿者称呼和口号，
正向行为及其限定核对
-/
def check_f4a13763b3db_30 : Rule :=
  ⟨"全市", .duty, none, "确定", "统一的志愿服务标志、志愿者称呼和口号"⟩
theorem rule_f4a13763b3db_30 (e : Evidence) :
    review check_f4a13763b3db_30 e = .fulfilled ∨ review check_f4a13763b3db_30 e = .exercised ∨
      review check_f4a13763b3db_30 e = .prohibited ↔ occurred check_f4a13763b3db_30 e :=
  event_iff check_f4a13763b3db_30 e
example : tests check_f4a13763b3db_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第八条（节选）　设立技术贸易机构或技术贸易服务机构，应当符合本条例第七条规定的条件，
正向行为及其限定核对
-/
def check_9eb3f11d76c3_8 : Rule :=
  ⟨"设立技术贸易机构或技术贸易服务机构，", .duty, none, "符合", "本条例第七条规定的条件"⟩
theorem rule_9eb3f11d76c3_8 (e : Evidence) :
    review check_9eb3f11d76c3_8 e = .fulfilled ∨ review check_9eb3f11d76c3_8 e = .exercised ∨
      review check_9eb3f11d76c3_8 e = .prohibited ↔ occurred check_9eb3f11d76c3_8 e :=
  event_iff check_9eb3f11d76c3_8 e
example : tests check_9eb3f11d76c3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十八条（节选）　数据处理活动应当维护国家数据安全，
正向行为及其限定核对
-/
def check_290cf068bc0e_18 : Rule :=
  ⟨"数据处理活动", .duty, none, "维护", "国家数据安全"⟩
theorem rule_290cf068bc0e_18 (e : Evidence) :
    review check_290cf068bc0e_18 e = .fulfilled ∨ review check_290cf068bc0e_18 e = .exercised ∨
      review check_290cf068bc0e_18 e = .prohibited ↔ occurred check_290cf068bc0e_18 e :=
  event_iff check_290cf068bc0e_18 e
example : tests check_290cf068bc0e_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十一条（节选）　新闻媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_4d4d502c67ce_31 : Rule :=
  ⟨"新闻媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_4d4d502c67ce_31 (e : Evidence) :
    review check_4d4d502c67ce_31 e = .fulfilled ∨ review check_4d4d502c67ce_31 e = .exercised ∨
      review check_4d4d502c67ce_31 e = .prohibited ↔ occurred check_4d4d502c67ce_31 e :=
  event_iff check_4d4d502c67ce_31 e
example : tests check_4d4d502c67ce_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第十条（节选）　新建（改建、扩建）建筑工程、既有建筑节能改造应当采用优于国家民用建筑节能标准的地方民用建筑节能标准。
正向行为及其限定核对
-/
def check_55810b30d087_10 : Rule :=
  ⟨"新建（改建、扩建）建筑工程、既有建筑节能改造", .duty, none, "采用", "优于国家民用建筑节能标准的地方民用建筑节能标准"⟩
theorem rule_55810b30d087_10 (e : Evidence) :
    review check_55810b30d087_10 e = .fulfilled ∨ review check_55810b30d087_10 e = .exercised ∨
      review check_55810b30d087_10 e = .prohibited ↔ occurred check_55810b30d087_10 e :=
  event_iff check_55810b30d087_10 e
example : tests check_55810b30d087_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十二条（节选）　从事城市生活垃圾经营性运输、处置的企业，应当取得城市生活垃圾经营性运输、处置服务许可证。
正向行为及其限定核对
-/
def check_06c0477e609c_22 : Rule :=
  ⟨"从事城市生活垃圾经营性运输、处置的企业，", .duty, none, "取得", "城市生活垃圾经营性运输、处置服务许可证"⟩
theorem rule_06c0477e609c_22 (e : Evidence) :
    review check_06c0477e609c_22 e = .fulfilled ∨ review check_06c0477e609c_22 e = .exercised ∨
      review check_06c0477e609c_22 e = .prohibited ↔ occurred check_06c0477e609c_22 e :=
  event_iff check_06c0477e609c_22 e
example : tests check_06c0477e609c_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十八条（节选）　市场信用信息提供或者采集单位可以依法记录自身业务活动中产生的市场信用信息，
可选行为及其限定核对
-/
def check_7964b1f8de6f_18 : Rule :=
  ⟨"市场信用信息提供或者采集单位", .option, (some "依法"), "记录", "自身业务活动中产生的市场信用信息"⟩
theorem rule_7964b1f8de6f_18 (e : Evidence) :
    review check_7964b1f8de6f_18 e = .fulfilled ∨ review check_7964b1f8de6f_18 e = .exercised ∨
      review check_7964b1f8de6f_18 e = .prohibited ↔ occurred check_7964b1f8de6f_18 e :=
  event_iff check_7964b1f8de6f_18 e
example : tests check_7964b1f8de6f_18 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十一条（节选）　防雷装置的建设投资，应当纳入建设项目概算。
正向行为及其限定核对
-/
def check_1a042d6476bf_11 : Rule :=
  ⟨"防雷装置的建设投资，", .duty, none, "纳入", "建设项目概算"⟩
theorem rule_1a042d6476bf_11 (e : Evidence) :
    review check_1a042d6476bf_11 e = .fulfilled ∨ review check_1a042d6476bf_11 e = .exercised ∨
      review check_1a042d6476bf_11 e = .prohibited ↔ occurred check_1a042d6476bf_11 e :=
  event_iff check_1a042d6476bf_11 e
example : tests check_1a042d6476bf_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
