import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十六条（节选）　国家公园管理机构应当加强对海南热带雨林国家公园内海南长臂猿等极小种群和珍贵、濒危野生动植物、原生动植物资源的保护，
首项明确行为的履行义务
-/
def check_498efbd5e64d_16 : Rule :=
  ⟨"本条适用范围与共同条件", "国家公园管理机构", "", "加强对海南热带雨林国家公园内海南长臂猿等极小种群和珍贵、濒危野生动植物、原生动植物资源的保护", .duty⟩
theorem rule_498efbd5e64d_16 (e : Evidence) :
    review check_498efbd5e64d_16 e = outcome check_498efbd5e64d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_498efbd5e64d_16.context = .yes ∧ e.party check_498efbd5e64d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_498efbd5e64d_16.action = .yes ∧ qualification check_498efbd5e64d_16 e = .yes :=
  review_iff check_498efbd5e64d_16 e
example : tests check_498efbd5e64d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第六条（节选）　园林绿化应当加强科学研究，
首项明确行为的履行义务
-/
def check_aeadc4615c3a_6 : Rule :=
  ⟨"园林绿化", "本分句依上下文确定的适用主体", "", "加强科学研究", .duty⟩
theorem rule_aeadc4615c3a_6 (e : Evidence) :
    review check_aeadc4615c3a_6 e = outcome check_aeadc4615c3a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeadc4615c3a_6.context = .yes ∧ e.party check_aeadc4615c3a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeadc4615c3a_6.action = .yes ∧ qualification check_aeadc4615c3a_6 e = .yes :=
  review_iff check_aeadc4615c3a_6 e
example : tests check_aeadc4615c3a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第十二条（节选）　省人民政府应当帮助散居少数民族发展教育事业，
首项明确行为的履行义务
-/
def check_3922394558f4_12 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "帮助散居少数民族发展教育事业", .duty⟩
theorem rule_3922394558f4_12 (e : Evidence) :
    review check_3922394558f4_12 e = outcome check_3922394558f4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3922394558f4_12.context = .yes ∧ e.party check_3922394558f4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3922394558f4_12.action = .yes ∧ qualification check_3922394558f4_12 e = .yes :=
  review_iff check_3922394558f4_12 e
example : tests check_3922394558f4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第六条（节选）　县级以上人民政府农业农村、卫生健康、野生动物保护等主管部门以及海关应当建立无疫区建设和管理的协作机制，
首项明确行为的履行义务
-/
def check_3a76c6a7c110_6 : Rule :=
  ⟨"县级以上人民政府农业农村、卫生健康、野生动物保护等主管部门以及海关", "本分句依上下文确定的适用主体", "", "建立无疫区建设和管理的协作机制", .duty⟩
theorem rule_3a76c6a7c110_6 (e : Evidence) :
    review check_3a76c6a7c110_6 e = outcome check_3a76c6a7c110_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a76c6a7c110_6.context = .yes ∧ e.party check_3a76c6a7c110_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a76c6a7c110_6.action = .yes ∧ qualification check_3a76c6a7c110_6 e = .yes :=
  review_iff check_3a76c6a7c110_6 e
example : tests check_3a76c6a7c110_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十八条（节选）　学校、幼儿园应当每学期至少开展一次针对台风、地震、火灾、溺水、食物中毒等突发事件和意外伤害的紧急疏散和安全自救演练，
首项明确行为的履行义务
-/
def check_211c1696d7b9_18 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "每学期至少开展一次针对台风、地震、火灾、溺水、食物中毒等突发事件和意外伤害的紧急疏散和安全自救演练", .duty⟩
theorem rule_211c1696d7b9_18 (e : Evidence) :
    review check_211c1696d7b9_18 e = outcome check_211c1696d7b9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_211c1696d7b9_18.context = .yes ∧ e.party check_211c1696d7b9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211c1696d7b9_18.action = .yes ∧ qualification check_211c1696d7b9_18 e = .yes :=
  review_iff check_211c1696d7b9_18 e
example : tests check_211c1696d7b9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二十五条（节选）　城镇污水集中处理设施的运营单位或者污泥处理处置单位应当安全处理处置污泥，
首项明确行为的履行义务
-/
def check_92329498e39f_25 : Rule :=
  ⟨"本条适用范围与共同条件", "城镇污水集中处理设施的运营单位或者污泥处理处置单位", "", "安全处理处置污泥", .duty⟩
theorem rule_92329498e39f_25 (e : Evidence) :
    review check_92329498e39f_25 e = outcome check_92329498e39f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_25.context = .yes ∧ e.party check_92329498e39f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_25.action = .yes ∧ qualification check_92329498e39f_25 e = .yes :=
  review_iff check_92329498e39f_25 e
example : tests check_92329498e39f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十五条（节选）　县级以上人民政府应当合理安排、布局农村饮用水水源，
首项明确行为的履行义务
-/
def check_92329498e39f_45 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "合理", "安排、布局农村饮用水水源", .duty⟩
theorem rule_92329498e39f_45 (e : Evidence) :
    review check_92329498e39f_45 e = outcome check_92329498e39f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_45.context = .yes ∧ e.party check_92329498e39f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_45.action = .yes ∧ qualification check_92329498e39f_45 e = .yes :=
  review_iff check_92329498e39f_45 e
example : tests check_92329498e39f_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十八条（节选）　发生海事、渔事纠纷或者其他纠纷，各方应当协商解决或者报告有关部门依法处理，
首项明确行为的履行义务
-/
def check_6ac0902661c9_28 : Rule :=
  ⟨"发生海事、渔事纠纷或者其他纠纷，各方", "本分句依上下文确定的适用主体", "", "协商解决或者报告有关部门依法处理", .duty⟩
theorem rule_6ac0902661c9_28 (e : Evidence) :
    review check_6ac0902661c9_28 e = outcome check_6ac0902661c9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_28.context = .yes ∧ e.party check_6ac0902661c9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_28.action = .yes ∧ qualification check_6ac0902661c9_28 e = .yes :=
  review_iff check_6ac0902661c9_28 e
example : tests check_6ac0902661c9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三十八条（节选）　任何单位和个人都应当遵守边防治安管理的各项规定，
首项明确行为的履行义务
-/
def check_6ac0902661c9_38 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "遵守边防治安管理的各项规定", .duty⟩
theorem rule_6ac0902661c9_38 (e : Evidence) :
    review check_6ac0902661c9_38 e = outcome check_6ac0902661c9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_38.context = .yes ∧ e.party check_6ac0902661c9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_38.action = .yes ∧ qualification check_6ac0902661c9_38 e = .yes :=
  review_iff check_6ac0902661c9_38 e
example : tests check_6ac0902661c9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十二条（节选）　各级爱卫会应当宣传爱国卫生运动，
首项明确行为的履行义务
-/
def check_1e8dbf9f5a46_12 : Rule :=
  ⟨"各级爱卫会", "本分句依上下文确定的适用主体", "", "宣传爱国卫生运动", .duty⟩
theorem rule_1e8dbf9f5a46_12 (e : Evidence) :
    review check_1e8dbf9f5a46_12 e = outcome check_1e8dbf9f5a46_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_12.context = .yes ∧ e.party check_1e8dbf9f5a46_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_12.action = .yes ∧ qualification check_1e8dbf9f5a46_12 e = .yes :=
  review_iff check_1e8dbf9f5a46_12 e
example : tests check_1e8dbf9f5a46_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十六条（节选）　各部门、各单位必须实行社会治安综合治理目标管理，
首项明确行为的履行义务
-/
def check_87004d71769d_16 : Rule :=
  ⟨"本条适用范围与共同条件", "各部门、各单位", "", "实行社会治安综合治理目标管理", .duty⟩
theorem rule_87004d71769d_16 (e : Evidence) :
    review check_87004d71769d_16 e = outcome check_87004d71769d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_16.context = .yes ∧ e.party check_87004d71769d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_16.action = .yes ∧ qualification check_87004d71769d_16 e = .yes :=
  review_iff check_87004d71769d_16 e
example : tests check_87004d71769d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十七条（节选）　国际航行船舶排放压载水，应当使用压载水处理装置或者采取其他等效措施，
首项明确行为的履行义务
-/
def check_3ea86ae5dc84_17 : Rule :=
  ⟨"国际航行船舶排放压载水，", "本分句依上下文确定的适用主体", "", "使用压载水处理装置或者采取其他等效措施", .duty⟩
theorem rule_3ea86ae5dc84_17 (e : Evidence) :
    review check_3ea86ae5dc84_17 e = outcome check_3ea86ae5dc84_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea86ae5dc84_17.context = .yes ∧ e.party check_3ea86ae5dc84_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea86ae5dc84_17.action = .yes ∧ qualification check_3ea86ae5dc84_17 e = .yes :=
  review_iff check_3ea86ae5dc84_17 e
example : tests check_3ea86ae5dc84_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十六条（节选）　经营者必须对其所经营的商品、提供的计时服务或用于计酬的量值负责，
首项明确行为的履行义务
-/
def check_80853f44d315_16 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "对其所经营的商品、提供的计时服务或用于计酬的量值负责", .duty⟩
theorem rule_80853f44d315_16 (e : Evidence) :
    review check_80853f44d315_16 e = outcome check_80853f44d315_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_80853f44d315_16.context = .yes ∧ e.party check_80853f44d315_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80853f44d315_16.action = .yes ∧ qualification check_80853f44d315_16 e = .yes :=
  review_iff check_80853f44d315_16 e
example : tests check_80853f44d315_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第五条（节选）　公民、法人和其他组织应当保护邮政设施，
首项明确行为的履行义务
-/
def check_54f7ec134c97_5 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "保护邮政设施", .duty⟩
theorem rule_54f7ec134c97_5 (e : Evidence) :
    review check_54f7ec134c97_5 e = outcome check_54f7ec134c97_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f7ec134c97_5.context = .yes ∧ e.party check_54f7ec134c97_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f7ec134c97_5.action = .yes ∧ qualification check_54f7ec134c97_5 e = .yes :=
  review_iff check_54f7ec134c97_5 e
example : tests check_54f7ec134c97_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
