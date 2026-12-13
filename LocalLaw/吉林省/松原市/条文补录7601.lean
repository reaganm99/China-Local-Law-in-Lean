import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十五条（节选）　市、县（市、区）、乡镇农村公共服务中心（站）及交通运输部门应当做好农民生产生活出行保障服务。
正向行为及其限定核对
-/
def check_76077ec60450_25 : Rule :=
  ⟨"市、县（市、区）、乡镇农村公共服务中心（站）及交通运输部门", .duty, none, "做好", "农民生产生活出行保障服务"⟩
theorem rule_76077ec60450_25 (e : Evidence) :
    review check_76077ec60450_25 e = .fulfilled ∨ review check_76077ec60450_25 e = .exercised ∨
      review check_76077ec60450_25 e = .prohibited ↔ occurred check_76077ec60450_25 e :=
  event_iff check_76077ec60450_25 e
example : tests check_76077ec60450_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十四条（节选）　建设单位对新建工程配套的供热设施，应当承担两个供热期的保修责任。
正向行为及其限定核对
-/
def check_940757cafb8c_34 : Rule :=
  ⟨"建设单位对新建工程配套的供热设施，", .duty, none, "承担", "两个供热期的保修责任"⟩
theorem rule_940757cafb8c_34 (e : Evidence) :
    review check_940757cafb8c_34 e = .fulfilled ∨ review check_940757cafb8c_34 e = .exercised ∨
      review check_940757cafb8c_34 e = .prohibited ↔ occurred check_940757cafb8c_34 e :=
  event_iff check_940757cafb8c_34 e
example : tests check_940757cafb8c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十三条（节选）　公园和广场内的供电、供热、供气、通讯、给排水及其他基础设施不得影响人身安全和植物生长，
禁止行为与对象同案核对
-/
def check_eabaa9c45c24_13 : Rule :=
  ⟨"公园和广场内的供电、供热、供气、通讯、给排水及其他基础设施", .ban, none, "影响", "人身安全和植物生长"⟩
theorem rule_eabaa9c45c24_13 (e : Evidence) :
    review check_eabaa9c45c24_13 e = .fulfilled ∨ review check_eabaa9c45c24_13 e = .exercised ∨
      review check_eabaa9c45c24_13 e = .prohibited ↔ occurred check_eabaa9c45c24_13 e :=
  event_iff check_eabaa9c45c24_13 e
example : tests check_eabaa9c45c24_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第九条（节选）　责任人应当保证责任区符合国家或者本地城市容貌标准、城市环境卫生质量标准,保持环境卫生设施整洁完好。
正向行为及其限定核对
-/
def check_aa906319a45d_9 : Rule :=
  ⟨"责任人", .duty, none, "保证", "责任区符合国家或者本地城市容貌标准、城市环境卫生质量标准,保持环境卫生设施整洁完好"⟩
theorem rule_aa906319a45d_9 (e : Evidence) :
    review check_aa906319a45d_9 e = .fulfilled ∨ review check_aa906319a45d_9 e = .exercised ∨
      review check_aa906319a45d_9 e = .prohibited ↔ occurred check_aa906319a45d_9 e :=
  event_iff check_aa906319a45d_9 e
example : tests check_aa906319a45d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十五条（节选）　设置大型户外广告，必须征得城市人民政府市容和环境卫生行政主管部门同意后,按照有关规定办理审批手续。
正向行为及其限定核对
-/
def check_aa906319a45d_15 : Rule :=
  ⟨"设置大型户外广告，", .duty, none, "征得", "城市人民政府市容和环境卫生行政主管部门同意后,按照有关规定办理审批手续"⟩
theorem rule_aa906319a45d_15 (e : Evidence) :
    review check_aa906319a45d_15 e = .fulfilled ∨ review check_aa906319a45d_15 e = .exercised ∨
      review check_aa906319a45d_15 e = .prohibited ↔ occurred check_aa906319a45d_15 e :=
  event_iff check_aa906319a45d_15 e
example : tests check_aa906319a45d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第五条（节选）　国家或集体所有的土地、矿山、绿化带、河流、水塘、堤坝、铁路、公路、桥梁等的权属单位或者管理者应当加强日常巡查，
正向行为及其限定核对
-/
def check_3ab3ac688d78_5 : Rule :=
  ⟨"国家或集体所有的土地、矿山、绿化带、河流、水塘、堤坝、铁路、公路、桥梁等的权属单位或者管理者", .duty, none, "加强", "日常巡查"⟩
theorem rule_3ab3ac688d78_5 (e : Evidence) :
    review check_3ab3ac688d78_5 e = .fulfilled ∨ review check_3ab3ac688d78_5 e = .exercised ∨
      review check_3ab3ac688d78_5 e = .prohibited ↔ occurred check_3ab3ac688d78_5 e :=
  event_iff check_3ab3ac688d78_5 e
example : tests check_3ab3ac688d78_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第二十八条（节选）　冬季清除冰雪时，严格控制使用影响植物生长的融雪剂等化学产品，含有融雪剂等化学产品的积雪不得堆放在绿地内，
禁止行为与对象同案核对
-/
def check_30543a89d603_28 : Rule :=
  ⟨"冬季清除冰雪时，严格控制使用影响植物生长的融雪剂等化学产品，含有融雪剂等化学产品的积雪", .ban, none, "堆放", "在绿地内"⟩
theorem rule_30543a89d603_28 (e : Evidence) :
    review check_30543a89d603_28 e = .fulfilled ∨ review check_30543a89d603_28 e = .exercised ∨
      review check_30543a89d603_28 e = .prohibited ↔ occurred check_30543a89d603_28 e :=
  event_iff check_30543a89d603_28 e
example : tests check_30543a89d603_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十五条（节选）　市、县（市、区）爱卫会应当建立健全爱国卫生工作监督举报制度,公开举报电话、信箱或者电子邮件地址，
正向行为及其限定核对
-/
def check_a3af22f897c6_35 : Rule :=
  ⟨"市、县（市、区）爱卫会", .duty, none, "建立健全", "爱国卫生工作监督举报制度,公开举报电话、信箱或者电子邮件地址"⟩
theorem rule_a3af22f897c6_35 (e : Evidence) :
    review check_a3af22f897c6_35 e = .fulfilled ∨ review check_a3af22f897c6_35 e = .exercised ∨
      review check_a3af22f897c6_35 e = .prohibited ↔ occurred check_a3af22f897c6_35 e :=
  event_iff check_a3af22f897c6_35 e
example : tests check_a3af22f897c6_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十二条（节选）　生活垃圾分类处理应当采取先进技术，
正向行为及其限定核对
-/
def check_ce6447a3e0bb_22 : Rule :=
  ⟨"生活垃圾分类处理", .duty, none, "采取", "先进技术"⟩
theorem rule_ce6447a3e0bb_22 (e : Evidence) :
    review check_ce6447a3e0bb_22 e = .fulfilled ∨ review check_ce6447a3e0bb_22 e = .exercised ∨
      review check_ce6447a3e0bb_22 e = .prohibited ↔ occurred check_ce6447a3e0bb_22 e :=
  event_iff check_ce6447a3e0bb_22 e
example : tests check_ce6447a3e0bb_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
