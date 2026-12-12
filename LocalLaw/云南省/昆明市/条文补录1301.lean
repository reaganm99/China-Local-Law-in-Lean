import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十四条（节选）　中小学、幼儿园场地校舍不得随意拆迁或者侵占。
直接禁止行为
-/
def check_2bcc2f292a39_14 : Rule := ⟨.direct, "中小学、幼儿园场地校舍", "", "随意拆迁或者侵占"⟩
theorem rule_2bcc2f292a39_14 (e : Evidence) :
    review check_2bcc2f292a39_14 e = .conflict ↔ conflictFacts check_2bcc2f292a39_14 e :=
  conflict_iff check_2bcc2f292a39_14 e
example : tests check_2bcc2f292a39_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十七条（节选）　以划拨方式取得土地使用权的中小学、幼儿园的场地校舍，不得转让、出租；
直接禁止行为
-/
def check_2bcc2f292a39_17 : Rule := ⟨.direct, "以划拨方式取得土地使用权的中小学、幼儿园的场地校舍，", "", "转让、出租"⟩
theorem rule_2bcc2f292a39_17 (e : Evidence) :
    review check_2bcc2f292a39_17 e = .conflict ↔ conflictFacts check_2bcc2f292a39_17 e :=
  conflict_iff check_2bcc2f292a39_17 e
example : tests check_2bcc2f292a39_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第八条（节选）　禁止在公园内建设与公园功能无关的建筑物、构筑物。
直接禁止行为
-/
def check_e033b96895f6_8 : Rule := ⟨.direct, "", "", "在公园内建设与公园功能无关的建筑物、构筑物"⟩
theorem rule_e033b96895f6_8 (e : Evidence) :
    review check_e033b96895f6_8 e = .conflict ↔ conflictFacts check_e033b96895f6_8 e :=
  conflict_iff check_e033b96895f6_8 e
example : tests check_e033b96895f6_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十三条（节选）　公园内供游客游览、休憩的亭、台、廊、榭等开敞和半开敞式园林建筑，不得改变其功能和用途。
直接禁止行为
-/
def check_e033b96895f6_13 : Rule := ⟨.direct, "公园内供游客游览、休憩的亭、台、廊、榭等开敞和半开敞式园林建筑，", "", "改变其功能和用途"⟩
theorem rule_e033b96895f6_13 (e : Evidence) :
    review check_e033b96895f6_13 e = .conflict ↔ conflictFacts check_e033b96895f6_13 e :=
  conflict_iff check_e033b96895f6_13 e
example : tests check_e033b96895f6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十三条（节选）　重点区域内禁止饲养烈性犬。
直接禁止行为
-/
def check_989a2c6474d8_13 : Rule := ⟨.direct, "重点区域内", "", "饲养烈性犬"⟩
theorem rule_989a2c6474d8_13 (e : Evidence) :
    review check_989a2c6474d8_13 e = .conflict ↔ conflictFacts check_989a2c6474d8_13 e :=
  conflict_iff check_989a2c6474d8_13 e
example : tests check_989a2c6474d8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十六条（节选）　一般区域内饲养的犬只不得带入重点区域。
直接禁止行为
-/
def check_989a2c6474d8_16 : Rule := ⟨.direct, "一般区域内饲养的犬只", "", "带入重点区域"⟩
theorem rule_989a2c6474d8_16 (e : Evidence) :
    review check_989a2c6474d8_16 e = .conflict ↔ conflictFacts check_989a2c6474d8_16 e :=
  conflict_iff check_989a2c6474d8_16 e
example : tests check_989a2c6474d8_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十九条（节选）　重点区域内不得设置犬只养殖场所。
直接禁止行为
-/
def check_989a2c6474d8_19 : Rule := ⟨.direct, "重点区域内", "", "设置犬只养殖场所"⟩
theorem rule_989a2c6474d8_19 (e : Evidence) :
    review check_989a2c6474d8_19 e = .conflict ↔ conflictFacts check_989a2c6474d8_19 e :=
  conflict_iff check_989a2c6474d8_19 e
example : tests check_989a2c6474d8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十八条（节选）　建设控制地带内，新建、扩建、改建道路不得破坏传统格局和历史风貌；
直接禁止行为
-/
def check_1fb030bb8a9d_28 : Rule := ⟨.direct, "建设控制地带内，新建、扩建、改建道路", "", "破坏传统格局和历史风貌"⟩
theorem rule_1fb030bb8a9d_28 (e : Evidence) :
    review check_1fb030bb8a9d_28 e = .conflict ↔ conflictFacts check_1fb030bb8a9d_28 e :=
  conflict_iff check_1fb030bb8a9d_28 e
example : tests check_1fb030bb8a9d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十一条（节选）　在核心保护范围内和历史建筑上，禁止设置户外广告。
直接禁止行为
-/
def check_1fb030bb8a9d_31 : Rule := ⟨.direct, "在核心保护范围内和历史建筑上，", "", "设置户外广告"⟩
theorem rule_1fb030bb8a9d_31 (e : Evidence) :
    review check_1fb030bb8a9d_31 e = .conflict ↔ conflictFacts check_1fb030bb8a9d_31 e :=
  conflict_iff check_1fb030bb8a9d_31 e
example : tests check_1fb030bb8a9d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十三条（节选）　对不符合发展规划产业导向的项目，不得审批或者备案。
直接禁止行为
-/
def check_849a9b82c6da_23 : Rule := ⟨.direct, "对不符合发展规划产业导向的项目，", "", "审批或者备案"⟩
theorem rule_849a9b82c6da_23 (e : Evidence) :
    review check_849a9b82c6da_23 e = .conflict ↔ conflictFacts check_849a9b82c6da_23 e :=
  conflict_iff check_849a9b82c6da_23 e
example : tests check_849a9b82c6da_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十二条（节选）　地表水能够保障用水需求的灌区，不得取用地下水用于灌溉。
直接禁止行为
-/
def check_f8648c4fb3c6_22 : Rule := ⟨.direct, "地表水能够保障用水需求的灌区，", "", "取用地下水用于灌溉"⟩
theorem rule_f8648c4fb3c6_22 (e : Evidence) :
    review check_f8648c4fb3c6_22 e = .conflict ↔ conflictFacts check_f8648c4fb3c6_22 e :=
  conflict_iff check_f8648c4fb3c6_22 e
example : tests check_f8648c4fb3c6_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十八条（节选）　禁止污染、侵占、填埋地下水出露泉点。
直接禁止行为
-/
def check_f8648c4fb3c6_28 : Rule := ⟨.direct, "", "", "污染、侵占、填埋地下水出露泉点"⟩
theorem rule_f8648c4fb3c6_28 (e : Evidence) :
    review check_f8648c4fb3c6_28 e = .conflict ↔ conflictFacts check_f8648c4fb3c6_28 e :=
  conflict_iff check_f8648c4fb3c6_28 e
example : tests check_f8648c4fb3c6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十七条（节选）　禁止盗用或者转供城市公共供水。
直接禁止行为
-/
def check_bc9b53592022_27 : Rule := ⟨.direct, "", "", "盗用或者转供城市公共供水"⟩
theorem rule_bc9b53592022_27 (e : Evidence) :
    review check_bc9b53592022_27 e = .conflict ↔ conflictFacts check_bc9b53592022_27 e :=
  conflict_iff check_bc9b53592022_27 e
example : tests check_bc9b53592022_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二十七条（节选）　禁止生产和销售国家明令淘汰的耗水量高的设备、产品。
直接禁止行为
-/
def check_07a174633bef_27 : Rule := ⟨.direct, "", "", "生产和销售国家明令淘汰的耗水量高的设备、产品"⟩
theorem rule_07a174633bef_27 (e : Evidence) :
    review check_07a174633bef_27 e = .conflict ↔ conflictFacts check_07a174633bef_27 e :=
  conflict_iff check_07a174633bef_27 e
example : tests check_07a174633bef_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十四条（节选）　新建项目不得进行异地补绿。
直接禁止行为
-/
def check_9068056a7dfd_24 : Rule := ⟨.direct, "新建项目", "", "进行异地补绿"⟩
theorem rule_9068056a7dfd_24 (e : Evidence) :
    review check_9068056a7dfd_24 e = .conflict ↔ conflictFacts check_9068056a7dfd_24 e :=
  conflict_iff check_9068056a7dfd_24 e
example : tests check_9068056a7dfd_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十条（节选）　机动车船、非道路移动机械不得超标排放大气污染物。
直接禁止行为
-/
def check_2de1d706e95b_30 : Rule := ⟨.direct, "机动车船、非道路移动机械", "", "超标排放大气污染物"⟩
theorem rule_2de1d706e95b_30 (e : Evidence) :
    review check_2de1d706e95b_30 e = .conflict ↔ conflictFacts check_2de1d706e95b_30 e :=
  conflict_iff check_2de1d706e95b_30 e
example : tests check_2de1d706e95b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十三条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_2de1d706e95b_43 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_2de1d706e95b_43 (e : Evidence) :
    review check_2de1d706e95b_43 e = .conflict ↔ conflictFacts check_2de1d706e95b_43 e :=
  conflict_iff check_2de1d706e95b_43 e
example : tests check_2de1d706e95b_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第三十三条（节选）　禁止伪造、涂改、转借客运出租汽车营运证件。
直接禁止行为
-/
def check_b8e5cba23f30_33 : Rule := ⟨.direct, "", "", "伪造、涂改、转借客运出租汽车营运证件"⟩
theorem rule_b8e5cba23f30_33 (e : Evidence) :
    review check_b8e5cba23f30_33 e = .conflict ↔ conflictFacts check_b8e5cba23f30_33 e :=
  conflict_iff check_b8e5cba23f30_33 e
example : tests check_b8e5cba23f30_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第三十四条（节选）　规划建设的客运出租汽车综合服务区、停车场、专用泊位及临时停靠点，不得擅自改作他用；
擅自行为限制
-/
def check_b8e5cba23f30_34 : Rule := ⟨.unilateral, "规划建设的客运出租汽车综合服务区、停车场、专用泊位及临时停靠点，", "擅自", "改作他用"⟩
theorem rule_b8e5cba23f30_34 (e : Evidence) :
    review check_b8e5cba23f30_34 e = .conflict ↔ conflictFacts check_b8e5cba23f30_34 e :=
  conflict_iff check_b8e5cba23f30_34 e
example : tests check_b8e5cba23f30_34 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第三十五条（节选）　任何单位和个人不得垄断客运出租汽车经营；
直接禁止行为
-/
def check_b8e5cba23f30_35 : Rule := ⟨.direct, "任何单位和个人", "", "垄断客运出租汽车经营"⟩
theorem rule_b8e5cba23f30_35 (e : Evidence) :
    review check_b8e5cba23f30_35 e = .conflict ↔ conflictFacts check_b8e5cba23f30_35 e :=
  conflict_iff check_b8e5cba23f30_35 e
example : tests check_b8e5cba23f30_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十条（节选）　工程建设领域招用劳动者的企业为支付劳动者工资的直接责任主体，不得以工程款未到位等为由克扣或者拖欠劳动者工资。
直接禁止行为
-/
def check_3aa9a383fe68_20 : Rule := ⟨.direct, "工程建设领域招用劳动者的企业为支付劳动者工资的直接责任主体，", "", "以工程款未到位等为由克扣或者拖欠劳动者工资"⟩
theorem rule_3aa9a383fe68_20 (e : Evidence) :
    review check_3aa9a383fe68_20 e = .conflict ↔ conflictFacts check_3aa9a383fe68_20 e :=
  conflict_iff check_3aa9a383fe68_20 e
example : tests check_3aa9a383fe68_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第二十七条（节选）　禁止在公共场所、建筑物、构筑物、公共设施上乱发、乱贴、乱涂、乱挂各类信息。
直接禁止行为
-/
def check_9ba129a496f0_27 : Rule := ⟨.direct, "", "", "在公共场所、建筑物、构筑物、公共设施上乱发、乱贴、乱涂、乱挂各类信息"⟩
theorem rule_9ba129a496f0_27 (e : Evidence) :
    review check_9ba129a496f0_27 e = .conflict ↔ conflictFacts check_9ba129a496f0_27 e :=
  conflict_iff check_9ba129a496f0_27 e
example : tests check_9ba129a496f0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十一条（节选）　不可移动文物的修缮、保养、迁移，不得改变文物原状。
直接禁止行为
-/
def check_1205c19a06f3_21 : Rule := ⟨.direct, "不可移动文物的修缮、保养、迁移，", "", "改变文物原状"⟩
theorem rule_1205c19a06f3_21 (e : Evidence) :
    review check_1205c19a06f3_21 e = .conflict ↔ conflictFacts check_1205c19a06f3_21 e :=
  conflict_iff check_1205c19a06f3_21 e
example : tests check_1205c19a06f3_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第十三条（节选）　村民委员会、村民小组成员及其配偶、直系亲属不得担任村务公开监督小组、民主理财小组成员。
直接禁止行为
-/
def check_b486ba50a4e7_13 : Rule := ⟨.direct, "村民委员会、村民小组成员及其配偶、直系亲属", "", "担任村务公开监督小组、民主理财小组成员"⟩
theorem rule_b486ba50a4e7_13 (e : Evidence) :
    review check_b486ba50a4e7_13 e = .conflict ↔ conflictFacts check_b486ba50a4e7_13 e :=
  conflict_iff check_b486ba50a4e7_13 e
example : tests check_b486ba50a4e7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十四条（节选）　禁止擅自销毁档案。
擅自行为限制
-/
def check_89fe06818301_24 : Rule := ⟨.unilateral, "", "擅自", "销毁档案"⟩
theorem rule_89fe06818301_24 (e : Evidence) :
    review check_89fe06818301_24 e = .conflict ↔ conflictFacts check_89fe06818301_24 e :=
  conflict_iff check_89fe06818301_24 e
example : tests check_89fe06818301_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第五条（节选）　《中华人民共和国残疾人证》只能本人使用，不得伪造、变造、出借、转让、涂改。
直接禁止行为
-/
def check_dce70bc5af7f_5 : Rule := ⟨.direct, "《中华人民共和国残疾人证》只能本人使用，", "", "伪造、变造、出借、转让、涂改"⟩
theorem rule_dce70bc5af7f_5 (e : Evidence) :
    review check_dce70bc5af7f_5 e = .conflict ↔ conflictFacts check_dce70bc5af7f_5 e :=
  conflict_iff check_dce70bc5af7f_5 e
example : tests check_dce70bc5af7f_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第九条（节选）　学校不得拒绝接收能够适应学校学习、生活的残疾少年儿童随班就读。
直接禁止行为
-/
def check_dce70bc5af7f_9 : Rule := ⟨.direct, "学校", "", "拒绝接收能够适应学校学习、生活的残疾少年儿童随班就读"⟩
theorem rule_dce70bc5af7f_9 (e : Evidence) :
    review check_dce70bc5af7f_9 e = .conflict ↔ conflictFacts check_dce70bc5af7f_9 e :=
  conflict_iff check_dce70bc5af7f_9 e
example : tests check_dce70bc5af7f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十六条（节选）　禁止在火化区生产、销售棺木、土葬墓碑。
直接禁止行为
-/
def check_966939bbf22f_16 : Rule := ⟨.direct, "", "", "在火化区生产、销售棺木、土葬墓碑"⟩
theorem rule_966939bbf22f_16 (e : Evidence) :
    review check_966939bbf22f_16 e = .conflict ↔ conflictFacts check_966939bbf22f_16 e :=
  conflict_iff check_966939bbf22f_16 e
example : tests check_966939bbf22f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十二条（节选）　禁止在公墓外修建活人墓。
直接禁止行为
-/
def check_966939bbf22f_22 : Rule := ⟨.direct, "", "", "在公墓外修建活人墓"⟩
theorem rule_966939bbf22f_22 (e : Evidence) :
    review check_966939bbf22f_22 e = .conflict ↔ conflictFacts check_966939bbf22f_22 e :=
  conflict_iff check_966939bbf22f_22 e
example : tests check_966939bbf22f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十五条（节选）　农村公益性公墓不得收取经营性费用。
直接禁止行为
-/
def check_966939bbf22f_25 : Rule := ⟨.direct, "农村公益性公墓", "", "收取经营性费用"⟩
theorem rule_966939bbf22f_25 (e : Evidence) :
    review check_966939bbf22f_25 e = .conflict ↔ conflictFacts check_966939bbf22f_25 e :=
  conflict_iff check_966939bbf22f_25 e
example : tests check_966939bbf22f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第六条（节选）　使用财政经费、捐赠资金举办的学校不得登记为营利性民办学校。
直接禁止行为
-/
def check_21dfa473474e_6 : Rule := ⟨.direct, "使用财政经费、捐赠资金举办的学校", "", "登记为营利性民办学校"⟩
theorem rule_21dfa473474e_6 (e : Evidence) :
    review check_21dfa473474e_6 e = .conflict ↔ conflictFacts check_21dfa473474e_6 e :=
  conflict_iff check_21dfa473474e_6 e
example : tests check_21dfa473474e_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十七条（节选）　本市各级相关国家机关、事业单位、国有企业不得违约拖欠民营经济组织的货物、工程、服务等款项；
直接禁止行为
-/
def check_f4e1f81339bd_27 : Rule := ⟨.direct, "本市各级相关国家机关、事业单位、国有企业", "", "违约拖欠民营经济组织的货物、工程、服务等款项"⟩
theorem rule_f4e1f81339bd_27 (e : Evidence) :
    review check_f4e1f81339bd_27 e = .conflict ↔ conflictFacts check_f4e1f81339bd_27 e :=
  conflict_iff check_f4e1f81339bd_27 e
example : tests check_f4e1f81339bd_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第二十三条（节选）　不得拖欠、克扣工资；
直接禁止行为
-/
def check_3ea0235e0099_23 : Rule := ⟨.direct, "", "", "拖欠、克扣工资"⟩
theorem rule_3ea0235e0099_23 (e : Evidence) :
    review check_3ea0235e0099_23 e = .conflict ↔ conflictFacts check_3ea0235e0099_23 e :=
  conflict_iff check_3ea0235e0099_23 e
example : tests check_3ea0235e0099_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十六条（节选）　清真食品的生产场所不得生产经营清真禁忌食品。
直接禁止行为
-/
def check_9134a8b2eaa8_16 : Rule := ⟨.direct, "清真食品的生产场所", "", "生产经营清真禁忌食品"⟩
theorem rule_9134a8b2eaa8_16 (e : Evidence) :
    review check_9134a8b2eaa8_16 e = .conflict ↔ conflictFacts check_9134a8b2eaa8_16 e :=
  conflict_iff check_9134a8b2eaa8_16 e
example : tests check_9134a8b2eaa8_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十九条（节选）　不得携带清真禁忌食品进入清真餐厅或者清真食品专营场所。
直接禁止行为
-/
def check_9134a8b2eaa8_19 : Rule := ⟨.direct, "", "", "携带清真禁忌食品进入清真餐厅或者清真食品专营场所"⟩
theorem rule_9134a8b2eaa8_19 (e : Evidence) :
    review check_9134a8b2eaa8_19 e = .conflict ↔ conflictFacts check_9134a8b2eaa8_19 e :=
  conflict_iff check_9134a8b2eaa8_19 e
example : tests check_9134a8b2eaa8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第十九条（节选）　禁止在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告。
直接禁止行为
-/
def check_52a38d29d67c_19 : Rule := ⟨.direct, "", "", "在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告"⟩
theorem rule_52a38d29d67c_19 (e : Evidence) :
    review check_52a38d29d67c_19 e = .conflict ↔ conflictFacts check_52a38d29d67c_19 e :=
  conflict_iff check_52a38d29d67c_19 e
example : tests check_52a38d29d67c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三十四条（节选）　临时管理规约不得侵害物业买受人的合法权益。
直接禁止行为
-/
def check_d9b6de488bcc_34 : Rule := ⟨.direct, "临时管理规约", "", "侵害物业买受人的合法权益"⟩
theorem rule_d9b6de488bcc_34 (e : Evidence) :
    review check_d9b6de488bcc_34 e = .conflict ↔ conflictFacts check_d9b6de488bcc_34 e :=
  conflict_iff check_d9b6de488bcc_34 e
example : tests check_d9b6de488bcc_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十五条（节选）　禁止擅自关闭、闲置或者拆除生活垃圾处理设施、场所；
擅自行为限制
-/
def check_8e05d4791ce3_15 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除生活垃圾处理设施、场所"⟩
theorem rule_8e05d4791ce3_15 (e : Evidence) :
    review check_8e05d4791ce3_15 e = .conflict ↔ conflictFacts check_8e05d4791ce3_15 e :=
  conflict_iff check_8e05d4791ce3_15 e
example : tests check_8e05d4791ce3_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第二十条（节选）　以种猪和晚阉猪为原料的片猪肉不得用于加工包括分割鲜、冻猪瘦肉在内的分部位分割猪肉。
直接禁止行为
-/
def check_a2b58e7ec9d4_20 : Rule := ⟨.direct, "以种猪和晚阉猪为原料的片猪肉", "", "用于加工包括分割鲜、冻猪瘦肉在内的分部位分割猪肉"⟩
theorem rule_a2b58e7ec9d4_20 (e : Evidence) :
    review check_a2b58e7ec9d4_20 e = .conflict ↔ conflictFacts check_a2b58e7ec9d4_20 e :=
  conflict_iff check_a2b58e7ec9d4_20 e
example : tests check_a2b58e7ec9d4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第二十六条（节选）　严禁生猪定点屠宰厂（场）以及其他任何单位和个人对生猪、生猪产品注水或者注入其他物质。
直接禁止行为
-/
def check_a2b58e7ec9d4_26 : Rule := ⟨.direct, "", "", "生猪定点屠宰厂（场）以及其他任何单位和个人对生猪、生猪产品注水或者注入其他物质"⟩
theorem rule_a2b58e7ec9d4_26 (e : Evidence) :
    review check_a2b58e7ec9d4_26 e = .conflict ↔ conflictFacts check_a2b58e7ec9d4_26 e :=
  conflict_iff check_a2b58e7ec9d4_26 e
example : tests check_a2b58e7ec9d4_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第二十七条（节选）　严禁为对生猪、生猪产品注水或者注入其他物质的单位和个人提供场所。
直接禁止行为
-/
def check_a2b58e7ec9d4_27 : Rule := ⟨.direct, "", "", "为对生猪、生猪产品注水或者注入其他物质的单位和个人提供场所"⟩
theorem rule_a2b58e7ec9d4_27 (e : Evidence) :
    review check_a2b58e7ec9d4_27 e = .conflict ↔ conflictFacts check_a2b58e7ec9d4_27 e :=
  conflict_iff check_a2b58e7ec9d4_27 e
example : tests check_a2b58e7ec9d4_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三十条（节选）　在政府采购活动中，禁止采购侵犯知识产权的产品和服务。
直接禁止行为
-/
def check_6932ab7639aa_30 : Rule := ⟨.direct, "在政府采购活动中，", "", "采购侵犯知识产权的产品和服务"⟩
theorem rule_6932ab7639aa_30 (e : Evidence) :
    review check_6932ab7639aa_30 e = .conflict ↔ conflictFacts check_6932ab7639aa_30 e :=
  conflict_iff check_6932ab7639aa_30 e
example : tests check_6932ab7639aa_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十七条（节选）　禁止销售、购买、运输石林风景名胜区内的石峰、石芽、石笋、石钟乳、石柱等石景。
直接禁止行为
-/
def check_55771e4f3040_17 : Rule := ⟨.direct, "", "", "销售、购买、运输石林风景名胜区内的石峰、石芽、石笋、石钟乳、石柱等石景"⟩
theorem rule_55771e4f3040_17 (e : Evidence) :
    review check_55771e4f3040_17 e = .conflict ↔ conflictFacts check_55771e4f3040_17 e :=
  conflict_iff check_55771e4f3040_17 e
example : tests check_55771e4f3040_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_5e3c948f57b0_4 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_5e3c948f57b0_4 (e : Evidence) :
    review check_5e3c948f57b0_4 e = .conflict ↔ conflictFacts check_5e3c948f57b0_4 e :=
  conflict_iff check_5e3c948f57b0_4 e
example : tests check_5e3c948f57b0_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十四条（节选）　老年人的合法财产受法律保护，禁止任何组织或者个人侵占、破坏。
直接禁止行为
-/
def check_5e3c948f57b0_14 : Rule := ⟨.direct, "老年人的合法财产受法律保护，", "", "任何组织或者个人侵占、破坏"⟩
theorem rule_5e3c948f57b0_14 (e : Evidence) :
    review check_5e3c948f57b0_14 e = .conflict ↔ conflictFacts check_5e3c948f57b0_14 e :=
  conflict_iff check_5e3c948f57b0_14 e
example : tests check_5e3c948f57b0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十七条（节选）　老年人的婚姻自由受法律保护，任何人不得干涉老年人的婚姻家庭生活。
直接禁止行为
-/
def check_5e3c948f57b0_17 : Rule := ⟨.direct, "老年人的婚姻自由受法律保护，任何人", "", "干涉老年人的婚姻家庭生活"⟩
theorem rule_5e3c948f57b0_17 (e : Evidence) :
    review check_5e3c948f57b0_17 e = .conflict ↔ conflictFacts check_5e3c948f57b0_17 e :=
  conflict_iff check_5e3c948f57b0_17 e
example : tests check_5e3c948f57b0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十七条（节选）　不得擅自改变养老服务设施的性质、用途。
擅自行为限制
-/
def check_5e3c948f57b0_37 : Rule := ⟨.unilateral, "", "擅自", "改变养老服务设施的性质、用途"⟩
theorem rule_5e3c948f57b0_37 (e : Evidence) :
    review check_5e3c948f57b0_37 e = .conflict ↔ conflictFacts check_5e3c948f57b0_37 e :=
  conflict_iff check_5e3c948f57b0_37 e
example : tests check_5e3c948f57b0_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第八条（节选）　道路交通安全协管员不得对违法行为人作出行政处罚或者行政强制措施决定。
直接禁止行为
-/
def check_fbea430a187b_8 : Rule := ⟨.direct, "道路交通安全协管员", "", "对违法行为人作出行政处罚或者行政强制措施决定"⟩
theorem rule_fbea430a187b_8 (e : Evidence) :
    review check_fbea430a187b_8 e = .conflict ↔ conflictFacts check_fbea430a187b_8 e :=
  conflict_iff check_fbea430a187b_8 e
example : tests check_fbea430a187b_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第三十一条（节选）　公共交通专用车道供公共汽车行驶，其他机动车不得在公共交通专用车道内行驶或者停车。
直接禁止行为
-/
def check_fbea430a187b_31 : Rule := ⟨.direct, "公共交通专用车道供公共汽车行驶，其他机动车", "", "在公共交通专用车道内行驶或者停车"⟩
theorem rule_fbea430a187b_31 (e : Evidence) :
    review check_fbea430a187b_31 e = .conflict ↔ conflictFacts check_fbea430a187b_31 e :=
  conflict_iff check_fbea430a187b_31 e
example : tests check_fbea430a187b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第四十八条（节选）　不得在城市道路上使用电动平衡车、沙滩车、轮滑、滑板车、儿童自行车等运动娱乐和滑行器具。
直接禁止行为
-/
def check_fbea430a187b_48 : Rule := ⟨.direct, "", "", "在城市道路上使用电动平衡车、沙滩车、轮滑、滑板车、儿童自行车等运动娱乐和滑行器具"⟩
theorem rule_fbea430a187b_48 (e : Evidence) :
    review check_fbea430a187b_48 e = .conflict ↔ conflictFacts check_fbea430a187b_48 e :=
  conflict_iff check_fbea430a187b_48 e
example : tests check_fbea430a187b_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第十七条（节选）　对不符合环保标准的企业或者项目，管委会不得批准进入高新区。
直接禁止行为
-/
def check_6603e1f86389_17 : Rule := ⟨.direct, "对不符合环保标准的企业或者项目，管委会", "", "批准进入高新区"⟩
theorem rule_6603e1f86389_17 (e : Evidence) :
    review check_6603e1f86389_17 e = .conflict ↔ conflictFacts check_6603e1f86389_17 e :=
  conflict_iff check_6603e1f86389_17 e
example : tests check_6603e1f86389_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
