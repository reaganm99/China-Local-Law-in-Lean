import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议。
适用语境与选择办理
-/
def check_5b9d75f7c1e4_20 : Rule :=
  ⟨"常务委员会认为必要时", "常务委员会认为必要时", "", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议", .choice⟩
theorem rule_5b9d75f7c1e4_20 (e : Evidence) :
    review check_5b9d75f7c1e4_20 e = outcome check_5b9d75f7c1e4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b9d75f7c1e4_20.context = .yes ∧ e.party check_5b9d75f7c1e4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b9d75f7c1e4_20.action = .yes ∧ qualification check_5b9d75f7c1e4_20 e = .yes :=
  review_iff check_5b9d75f7c1e4_20 e
example : tests check_5b9d75f7c1e4_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第六十一条（节选）　制定与市场主体生产经营活动密切相关的地方性法规、规章、行政规范性文件，应当听取市场主体和行业协会商会意见。
适用语境与履行义务
-/
def check_abfeea60a4d5_61 : Rule :=
  ⟨"制定与市场主体生产经营活动密切相关的地方性法规、规章、行政规范性文件", "制定与市场主体生产经营活动密切相关的地方性法规、规章、行政规范性文件", "", "听取市场主体和行业协会商会意见", .duty⟩
theorem rule_abfeea60a4d5_61 (e : Evidence) :
    review check_abfeea60a4d5_61 e = outcome check_abfeea60a4d5_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_abfeea60a4d5_61.context = .yes ∧ e.party check_abfeea60a4d5_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abfeea60a4d5_61.action = .yes ∧ qualification check_abfeea60a4d5_61 e = .yes :=
  review_iff check_abfeea60a4d5_61 e
example : tests check_abfeea60a4d5_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十二条（节选）　在城市举办商品展销会、交易会、物资交流会，应当有详细的组织方案和安全措施。
适用语境与履行义务
-/
def check_7380a93e5b7d_12 : Rule :=
  ⟨"在城市举办商品展销会、交易会、物资交流会", "在城市举办商品展销会、交易会、物资交流会", "", "有详细的组织方案和安全措施", .duty⟩
theorem rule_7380a93e5b7d_12 (e : Evidence) :
    review check_7380a93e5b7d_12 e = outcome check_7380a93e5b7d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7380a93e5b7d_12.context = .yes ∧ e.party check_7380a93e5b7d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7380a93e5b7d_12.action = .yes ∧ qualification check_7380a93e5b7d_12 e = .yes :=
  review_iff check_7380a93e5b7d_12 e
example : tests check_7380a93e5b7d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十七条（节选）　承担专项地质灾害治理工程勘查、设计、施工和监理的单位，应当依法取得省级以上自然资源主管部门颁发的资质证书。
限定方式与履行义务
-/
def check_7ae6630cecfb_37 : Rule :=
  ⟨"承担专项地质灾害治理工程勘查、设计、施工和监理的单位", "承担专项地质灾害治理工程勘查、设计、施工和监理的单位", "依法", "取得省级以上自然资源主管部门颁发的资质证书", .duty⟩
theorem rule_7ae6630cecfb_37 (e : Evidence) :
    review check_7ae6630cecfb_37 e = outcome check_7ae6630cecfb_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ae6630cecfb_37.context = .yes ∧ e.party check_7ae6630cecfb_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ae6630cecfb_37.action = .yes ∧ qualification check_7ae6630cecfb_37 e = .yes :=
  review_iff check_7ae6630cecfb_37 e
example : tests check_7ae6630cecfb_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十三条（节选）　对羁押、服刑的未成年人，应当与成年人分别关押、管理、教育。
适用语境与履行义务
-/
def check_83579ad42747_63 : Rule :=
  ⟨"对羁押、服刑的未成年人", "对羁押、服刑的未成年人", "", "与成年人分别关押、管理、教育", .duty⟩
theorem rule_83579ad42747_63 (e : Evidence) :
    review check_83579ad42747_63 e = outcome check_83579ad42747_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_83579ad42747_63.context = .yes ∧ e.party check_83579ad42747_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83579ad42747_63.action = .yes ∧ qualification check_83579ad42747_63 e = .yes :=
  review_iff check_83579ad42747_63 e
example : tests check_83579ad42747_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十八条（节选）　公路通车后，由公路管理单位负责路面（含路肩）的日常管理、维护，有管辖权的水行政主管部门可以根据水利工程状况提出车辆限制通行的要求。
适用语境与选择办理
-/
def check_1719c6a94816_28 : Rule :=
  ⟨"公路通车后，由公路管理单位负责路面（含路肩）的日常管理、维护", "有管辖权的水行政主管部门", "", "根据水利工程状况提出车辆限制通行的要求", .choice⟩
theorem rule_1719c6a94816_28 (e : Evidence) :
    review check_1719c6a94816_28 e = outcome check_1719c6a94816_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1719c6a94816_28.context = .yes ∧ e.party check_1719c6a94816_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1719c6a94816_28.action = .yes ∧ qualification check_1719c6a94816_28 e = .yes :=
  review_iff check_1719c6a94816_28 e
example : tests check_1719c6a94816_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第二十条（节选）　家庭应当配合社会做好家庭成员的法制宣传教育工作。
适用语境与履行义务
-/
def check_cfff438c4e64_20 : Rule :=
  ⟨"家庭", "家庭", "", "配合社会做好家庭成员的法制宣传教育工作", .duty⟩
theorem rule_cfff438c4e64_20 (e : Evidence) :
    review check_cfff438c4e64_20 e = outcome check_cfff438c4e64_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfff438c4e64_20.context = .yes ∧ e.party check_cfff438c4e64_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfff438c4e64_20.action = .yes ∧ qualification check_cfff438c4e64_20 e = .yes :=
  review_iff check_cfff438c4e64_20 e
example : tests check_cfff438c4e64_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十三条（节选）　渡口两岸必须竖立国务院颁布的《渡口守则》牌。
适用语境与履行义务
-/
def check_d7b5c707d80f_13 : Rule :=
  ⟨"渡口两岸", "渡口两岸", "", "竖立国务院颁布的《渡口守则》牌", .duty⟩
theorem rule_d7b5c707d80f_13 (e : Evidence) :
    review check_d7b5c707d80f_13 e = outcome check_d7b5c707d80f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7b5c707d80f_13.context = .yes ∧ e.party check_d7b5c707d80f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7b5c707d80f_13.action = .yes ∧ qualification check_d7b5c707d80f_13 e = .yes :=
  review_iff check_d7b5c707d80f_13 e
example : tests check_d7b5c707d80f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十六条（节选）　渡工应当选择责任心强、驾船技术熟练、体力胜任并持有合格、有效的《渡工证书》的人担任。
适用语境与履行义务
-/
def check_d7b5c707d80f_16 : Rule :=
  ⟨"渡工", "渡工", "", "选择责任心强、驾船技术熟练、体力胜任并持有合格、有效的《渡工证书》的人担任", .duty⟩
theorem rule_d7b5c707d80f_16 (e : Evidence) :
    review check_d7b5c707d80f_16 e = outcome check_d7b5c707d80f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7b5c707d80f_16.context = .yes ∧ e.party check_d7b5c707d80f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7b5c707d80f_16.action = .yes ∧ qualification check_d7b5c707d80f_16 e = .yes :=
  review_iff check_d7b5c707d80f_16 e
example : tests check_d7b5c707d80f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第十八条（节选）　农村饲养家禽家畜提倡舍饲圈养，血吸虫病重点防治地区应当实行家畜舍饲圈养。
适用语境与履行义务
-/
def check_980be898e706_18 : Rule :=
  ⟨"农村饲养家禽家畜提倡舍饲圈养", "血吸虫病重点防治地区", "", "实行家畜舍饲圈养", .duty⟩
theorem rule_980be898e706_18 (e : Evidence) :
    review check_980be898e706_18 e = outcome check_980be898e706_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_980be898e706_18.context = .yes ∧ e.party check_980be898e706_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980be898e706_18.action = .yes ∧ qualification check_980be898e706_18 e = .yes :=
  review_iff check_980be898e706_18 e
example : tests check_980be898e706_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十五条（节选）　技师、高级技师的考核鉴定应当在理论知识考试和操作技能考核的基础上进行综合评审。
适用语境与履行义务
-/
def check_1ca409835cf5_35 : Rule :=
  ⟨"技师、高级技师的考核鉴定", "技师、高级技师的考核鉴定", "", "在理论知识考试和操作技能考核的基础上进行综合评审", .duty⟩
theorem rule_1ca409835cf5_35 (e : Evidence) :
    review check_1ca409835cf5_35 e = outcome check_1ca409835cf5_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ca409835cf5_35.context = .yes ∧ e.party check_1ca409835cf5_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ca409835cf5_35.action = .yes ∧ qualification check_1ca409835cf5_35 e = .yes :=
  review_iff check_1ca409835cf5_35 e
example : tests check_1ca409835cf5_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
