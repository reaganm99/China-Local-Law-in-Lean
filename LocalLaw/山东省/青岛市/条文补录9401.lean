import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十八条（节选）　供热设施由供热单位、房地产开发建设单位按照有关规定建设。
按明文援引核对办理
-/
def check_9ebeece0cf03_18 : Rule :=
  ⟨"供热设施由供热单位、房地产开发建设单位", "按照", "有关规定", "建设", .direct⟩
theorem rule_9ebeece0cf03_18 (e : Evidence) :
    review check_9ebeece0cf03_18 e = success check_9ebeece0cf03_18.mode ↔
    e.scope check_9ebeece0cf03_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9ebeece0cf03_18.authority = .yes ∧ e.version check_9ebeece0cf03_18.authority = .yes ∧
    route check_9ebeece0cf03_18 e = .yes ∧ e.performed check_9ebeece0cf03_18.act = .yes ∧
    e.conformity check_9ebeece0cf03_18.authority check_9ebeece0cf03_18.act = .yes :=
  success_iff check_9ebeece0cf03_18 e
example : tests check_9ebeece0cf03_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十一条（节选）　在城区范围内,建筑物、构筑物边缘与公路边沟外缘的最小间距,按照城市规划管理的有关规定执行。
按明文援引核对办理
-/
def check_f40cfcc2e551_21 : Rule :=
  ⟨"在城区范围内,建筑物、构筑物边缘与公路边沟外缘的最小间距,", "按照", "城市规划管理的有关规定", "执行", .direct⟩
theorem rule_f40cfcc2e551_21 (e : Evidence) :
    review check_f40cfcc2e551_21 e = success check_f40cfcc2e551_21.mode ↔
    e.scope check_f40cfcc2e551_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f40cfcc2e551_21.authority = .yes ∧ e.version check_f40cfcc2e551_21.authority = .yes ∧
    route check_f40cfcc2e551_21 e = .yes ∧ e.performed check_f40cfcc2e551_21.act = .yes ∧
    e.conformity check_f40cfcc2e551_21.authority check_f40cfcc2e551_21.act = .yes :=
  success_iff check_f40cfcc2e551_21 e
example : tests check_f40cfcc2e551_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十条（节选）　养老机构或者其他社会组织提供养老服务，依法应当减免税收的，按照规定执行。
按明文援引核对办理
-/
def check_ad080f2d3d6f_40 : Rule :=
  ⟨"养老机构或者其他社会组织提供养老服务，依法应当减免税收的，", "按照", "规定", "执行", .direct⟩
theorem rule_ad080f2d3d6f_40 (e : Evidence) :
    review check_ad080f2d3d6f_40 e = success check_ad080f2d3d6f_40.mode ↔
    e.scope check_ad080f2d3d6f_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad080f2d3d6f_40.authority = .yes ∧ e.version check_ad080f2d3d6f_40.authority = .yes ∧
    route check_ad080f2d3d6f_40 e = .yes ∧ e.performed check_ad080f2d3d6f_40.act = .yes ∧
    e.conformity check_ad080f2d3d6f_40.authority check_ad080f2d3d6f_40.act = .yes :=
  success_iff check_ad080f2d3d6f_40 e
example : tests check_ad080f2d3d6f_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十五条（节选）　养老服务从业人员参加职业培训，符合条件的，按照规定享受培训费以及职业技能鉴定费补贴。
按明文援引核对办理
-/
def check_ad080f2d3d6f_45 : Rule :=
  ⟨"养老服务从业人员参加职业培训，符合条件的，", "按照", "规定", "享受培训费以及职业技能鉴定费补贴", .direct⟩
theorem rule_ad080f2d3d6f_45 (e : Evidence) :
    review check_ad080f2d3d6f_45 e = success check_ad080f2d3d6f_45.mode ↔
    e.scope check_ad080f2d3d6f_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad080f2d3d6f_45.authority = .yes ∧ e.version check_ad080f2d3d6f_45.authority = .yes ∧
    route check_ad080f2d3d6f_45 e = .yes ∧ e.performed check_ad080f2d3d6f_45.act = .yes ∧
    e.conformity check_ad080f2d3d6f_45.authority check_ad080f2d3d6f_45.act = .yes :=
  success_iff check_ad080f2d3d6f_45 e
example : tests check_ad080f2d3d6f_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十四条（节选）　但对土地资产的经营方式应当依照《中华人民共和国土地管理法》的规定确定。
按明文援引核对办理
-/
def check_1673aa77b109_14 : Rule :=
  ⟨"但对土地资产的经营方式应当", "依照", "《中华人民共和国土地管理法》的规定", "确定", .direct⟩
theorem rule_1673aa77b109_14 (e : Evidence) :
    review check_1673aa77b109_14 e = success check_1673aa77b109_14.mode ↔
    e.scope check_1673aa77b109_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1673aa77b109_14.authority = .yes ∧ e.version check_1673aa77b109_14.authority = .yes ∧
    route check_1673aa77b109_14 e = .yes ∧ e.performed check_1673aa77b109_14.act = .yes ∧
    e.conformity check_1673aa77b109_14.authority check_1673aa77b109_14.act = .yes :=
  success_iff check_1673aa77b109_14 e
example : tests check_1673aa77b109_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第十三条（节选）　省级历史建筑的申报与认定，按照省有关规定执行。
按明文援引核对办理
-/
def check_be1e75f810e4_13 : Rule :=
  ⟨"省级历史建筑的申报与认定，", "按照", "省有关规定", "执行", .direct⟩
theorem rule_be1e75f810e4_13 (e : Evidence) :
    review check_be1e75f810e4_13 e = success check_be1e75f810e4_13.mode ↔
    e.scope check_be1e75f810e4_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_be1e75f810e4_13.authority = .yes ∧ e.version check_be1e75f810e4_13.authority = .yes ∧
    route check_be1e75f810e4_13 e = .yes ∧ e.performed check_be1e75f810e4_13.act = .yes ∧
    e.conformity check_be1e75f810e4_13.authority check_be1e75f810e4_13.act = .yes :=
  success_iff check_be1e75f810e4_13 e
example : tests check_be1e75f810e4_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十二条（节选）　历史建筑和传统风貌建筑应当实行整体保护，除保护建筑本体外，还应当依照有关法律、法规规定，保护与其相互依存的自然景观和环境。
按明文援引核对办理
-/
def check_be1e75f810e4_22 : Rule :=
  ⟨"历史建筑和传统风貌建筑应当实行整体保护，除保护建筑本体外，还应当", "依照", "有关法律、法规规定", "保护与其相互依存的自然景观和环境", .direct⟩
theorem rule_be1e75f810e4_22 (e : Evidence) :
    review check_be1e75f810e4_22 e = success check_be1e75f810e4_22.mode ↔
    e.scope check_be1e75f810e4_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_be1e75f810e4_22.authority = .yes ∧ e.version check_be1e75f810e4_22.authority = .yes ∧
    route check_be1e75f810e4_22 e = .yes ∧ e.performed check_be1e75f810e4_22.act = .yes ∧
    e.conformity check_be1e75f810e4_22.authority check_be1e75f810e4_22.act = .yes :=
  success_iff check_be1e75f810e4_22 e
example : tests check_be1e75f810e4_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十七条（节选）　城乡规划的修改，应当按照法律、法规的规定进行。
按明文援引核对办理
-/
def check_01de1bcc0d36_17 : Rule :=
  ⟨"城乡规划的修改，应当", "按照", "法律、法规的规定", "进行", .direct⟩
theorem rule_01de1bcc0d36_17 (e : Evidence) :
    review check_01de1bcc0d36_17 e = success check_01de1bcc0d36_17.mode ↔
    e.scope check_01de1bcc0d36_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_01de1bcc0d36_17.authority = .yes ∧ e.version check_01de1bcc0d36_17.authority = .yes ∧
    route check_01de1bcc0d36_17 e = .yes ∧ e.performed check_01de1bcc0d36_17.act = .yes ∧
    e.conformity check_01de1bcc0d36_17.authority check_01de1bcc0d36_17.act = .yes :=
  success_iff check_01de1bcc0d36_17 e
example : tests check_01de1bcc0d36_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十二条（节选）　所需费用按照有关规定执行。
按明文援引核对办理
-/
def check_4b925ffb6665_12 : Rule :=
  ⟨"所需费用", "按照", "有关规定", "执行", .direct⟩
theorem rule_4b925ffb6665_12 (e : Evidence) :
    review check_4b925ffb6665_12 e = success check_4b925ffb6665_12.mode ↔
    e.scope check_4b925ffb6665_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4b925ffb6665_12.authority = .yes ∧ e.version check_4b925ffb6665_12.authority = .yes ∧
    route check_4b925ffb6665_12 e = .yes ∧ e.performed check_4b925ffb6665_12.act = .yes ∧
    e.conformity check_4b925ffb6665_12.authority check_4b925ffb6665_12.act = .yes :=
  success_iff check_4b925ffb6665_12 e
example : tests check_4b925ffb6665_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第十二条（节选）　用水单位用水超过计划,按照相关规定缴纳超计划部分的加价水费。
按明文援引核对办理
-/
def check_4d2331ec7b76_12 : Rule :=
  ⟨"用水单位用水超过计划,", "按照", "相关规定", "缴纳超计划部分的加价水费", .direct⟩
theorem rule_4d2331ec7b76_12 (e : Evidence) :
    review check_4d2331ec7b76_12 e = success check_4d2331ec7b76_12.mode ↔
    e.scope check_4d2331ec7b76_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d2331ec7b76_12.authority = .yes ∧ e.version check_4d2331ec7b76_12.authority = .yes ∧
    route check_4d2331ec7b76_12 e = .yes ∧ e.performed check_4d2331ec7b76_12.act = .yes ∧
    e.conformity check_4d2331ec7b76_12.authority check_4d2331ec7b76_12.act = .yes :=
  success_iff check_4d2331ec7b76_12 e
example : tests check_4d2331ec7b76_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十四条（节选）　对涉嫌假冒伪劣的卷烟、雪茄烟,按照规定由质量监督部门委托的检测机构进行鉴别。
按明文援引核对办理
-/
def check_0c68bfe09d54_14 : Rule :=
  ⟨"对涉嫌假冒伪劣的卷烟、雪茄烟,", "按照", "规定", "由质量监督部门委托的检测机构进行鉴别", .direct⟩
theorem rule_0c68bfe09d54_14 (e : Evidence) :
    review check_0c68bfe09d54_14 e = success check_0c68bfe09d54_14.mode ↔
    e.scope check_0c68bfe09d54_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0c68bfe09d54_14.authority = .yes ∧ e.version check_0c68bfe09d54_14.authority = .yes ∧
    route check_0c68bfe09d54_14 e = .yes ∧ e.performed check_0c68bfe09d54_14.act = .yes ∧
    e.conformity check_0c68bfe09d54_14.authority check_0c68bfe09d54_14.act = .yes :=
  success_iff check_0c68bfe09d54_14 e
example : tests check_0c68bfe09d54_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第十六条（节选）　兼职督学因参加教育督导工作产生的通信、交通、食宿、劳务等费用，按照规定从教育督导经费中列支。
按明文援引核对办理
-/
def check_b1ab4f580d0f_16 : Rule :=
  ⟨"兼职督学因参加教育督导工作产生的通信、交通、食宿、劳务等费用，", "按照", "规定", "从教育督导经费中列支", .direct⟩
theorem rule_b1ab4f580d0f_16 (e : Evidence) :
    review check_b1ab4f580d0f_16 e = success check_b1ab4f580d0f_16.mode ↔
    e.scope check_b1ab4f580d0f_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b1ab4f580d0f_16.authority = .yes ∧ e.version check_b1ab4f580d0f_16.authority = .yes ∧
    route check_b1ab4f580d0f_16 e = .yes ∧ e.performed check_b1ab4f580d0f_16.act = .yes ∧
    e.conformity check_b1ab4f580d0f_16.authority check_b1ab4f580d0f_16.act = .yes :=
  success_iff check_b1ab4f580d0f_16 e
example : tests check_b1ab4f580d0f_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十条（节选）　践行低碳、绿色生活方式，主动减少日常生活废弃物对环境造成的损害，按照规定对生活垃圾进行分类投放。
按明文援引核对办理
-/
def check_4d9f38e8a458_10 : Rule :=
  ⟨"践行低碳、绿色生活方式，主动减少日常生活废弃物对环境造成的损害，", "按照", "规定", "对生活垃圾进行分类投放", .direct⟩
theorem rule_4d9f38e8a458_10 (e : Evidence) :
    review check_4d9f38e8a458_10 e = success check_4d9f38e8a458_10.mode ↔
    e.scope check_4d9f38e8a458_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d9f38e8a458_10.authority = .yes ∧ e.version check_4d9f38e8a458_10.authority = .yes ∧
    route check_4d9f38e8a458_10 e = .yes ∧ e.performed check_4d9f38e8a458_10.act = .yes ∧
    e.conformity check_4d9f38e8a458_10.authority check_4d9f38e8a458_10.act = .yes :=
  success_iff check_4d9f38e8a458_10 e
example : tests check_4d9f38e8a458_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十七条（节选）　对见义勇为人员按照有关规定予以表彰、奖励和保障。
按明文援引核对办理
-/
def check_4d9f38e8a458_17 : Rule :=
  ⟨"对见义勇为人员", "按照", "有关规定", "予以表彰、奖励和保障", .direct⟩
theorem rule_4d9f38e8a458_17 (e : Evidence) :
    review check_4d9f38e8a458_17 e = success check_4d9f38e8a458_17.mode ↔
    e.scope check_4d9f38e8a458_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d9f38e8a458_17.authority = .yes ∧ e.version check_4d9f38e8a458_17.authority = .yes ∧
    route check_4d9f38e8a458_17 e = .yes ∧ e.performed check_4d9f38e8a458_17.act = .yes ∧
    e.conformity check_4d9f38e8a458_17.authority check_4d9f38e8a458_17.act = .yes :=
  success_iff check_4d9f38e8a458_17 e
example : tests check_4d9f38e8a458_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十九条（节选）　建设项目的性质、用途、规模、地点等事项需要变更的，其建设单位应当在报经原审查的河道主管机关同意后，方可按照有关规定办理其他手续。
按明文援引核对办理
-/
def check_a4849ce809c9_19 : Rule :=
  ⟨"建设项目的性质、用途、规模、地点等事项需要变更的，其建设单位应当在报经原审查的河道主管机关同意后，方可", "按照", "有关规定", "办理其他手续", .direct⟩
theorem rule_a4849ce809c9_19 (e : Evidence) :
    review check_a4849ce809c9_19 e = success check_a4849ce809c9_19.mode ↔
    e.scope check_a4849ce809c9_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4849ce809c9_19.authority = .yes ∧ e.version check_a4849ce809c9_19.authority = .yes ∧
    route check_a4849ce809c9_19 e = .yes ∧ e.performed check_a4849ce809c9_19.act = .yes ∧
    e.conformity check_a4849ce809c9_19.authority check_a4849ce809c9_19.act = .yes :=
  success_iff check_a4849ce809c9_19 e
example : tests check_a4849ce809c9_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十三条（节选）　本条例未涉及的河道水污染防治的其他规定，按照有关水污染防治法律、法规的规定执行。
按明文援引核对办理
-/
def check_a4849ce809c9_33 : Rule :=
  ⟨"本条例未涉及的河道水污染防治的其他规定，", "按照", "有关水污染防治法律、法规的规定", "执行", .direct⟩
theorem rule_a4849ce809c9_33 (e : Evidence) :
    review check_a4849ce809c9_33 e = success check_a4849ce809c9_33.mode ↔
    e.scope check_a4849ce809c9_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a4849ce809c9_33.authority = .yes ∧ e.version check_a4849ce809c9_33.authority = .yes ∧
    route check_a4849ce809c9_33 e = .yes ∧ e.performed check_a4849ce809c9_33.act = .yes ∧
    e.conformity check_a4849ce809c9_33.authority check_a4849ce809c9_33.act = .yes :=
  success_iff check_a4849ce809c9_33 e
example : tests check_a4849ce809c9_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十三条（节选）　科研机构按照规定享有经费使用、机构设置、岗位设置、人员聘用、绩效考核与薪酬分配、职称评审、科技成果转化以及收益分配等方面的自主权。
按明文援引核对办理
-/
def check_ab0717cf7995_33 : Rule :=
  ⟨"科研机构", "按照", "规定", "享有经费使用、机构设置、岗位设置、人员聘用、绩效考核与薪酬分配、职称评审、科技成果转化以及收益分配等方面的自主权", .direct⟩
theorem rule_ab0717cf7995_33 (e : Evidence) :
    review check_ab0717cf7995_33 e = success check_ab0717cf7995_33.mode ↔
    e.scope check_ab0717cf7995_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ab0717cf7995_33.authority = .yes ∧ e.version check_ab0717cf7995_33.authority = .yes ∧
    route check_ab0717cf7995_33 e = .yes ∧ e.performed check_ab0717cf7995_33.act = .yes ∧
    e.conformity check_ab0717cf7995_33.authority check_ab0717cf7995_33.act = .yes :=
  success_iff check_ab0717cf7995_33 e
example : tests check_ab0717cf7995_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十六条（节选）　企业为接收学生实习支付的报酬等费用支出，企业职工教育经费支出和用于职业教育事业的公益性捐赠支出，按照规定在计算企业应纳税所得额时扣除。
按明文援引核对办理
-/
def check_7b4a8b7eb0a5_36 : Rule :=
  ⟨"企业为接收学生实习支付的报酬等费用支出，企业职工教育经费支出和用于职业教育事业的公益性捐赠支出，", "按照", "规定", "在计算企业应纳税所得额时扣除", .direct⟩
theorem rule_7b4a8b7eb0a5_36 (e : Evidence) :
    review check_7b4a8b7eb0a5_36 e = success check_7b4a8b7eb0a5_36.mode ↔
    e.scope check_7b4a8b7eb0a5_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7b4a8b7eb0a5_36.authority = .yes ∧ e.version check_7b4a8b7eb0a5_36.authority = .yes ∧
    route check_7b4a8b7eb0a5_36 e = .yes ∧ e.performed check_7b4a8b7eb0a5_36.act = .yes ∧
    e.conformity check_7b4a8b7eb0a5_36.authority check_7b4a8b7eb0a5_36.act = .yes :=
  success_iff check_7b4a8b7eb0a5_36 e
example : tests check_7b4a8b7eb0a5_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十一条（节选）　本市城镇登记失业人员、退役士兵、高校毕业生、未继续升学的应届初中和高中毕业生等参加职业培训，符合条件的按照规定享受职业培训补贴。
按明文援引核对办理
-/
def check_7b4a8b7eb0a5_41 : Rule :=
  ⟨"本市城镇登记失业人员、退役士兵、高校毕业生、未继续升学的应届初中和高中毕业生等参加职业培训，符合条件的", "按照", "规定", "享受职业培训补贴", .direct⟩
theorem rule_7b4a8b7eb0a5_41 (e : Evidence) :
    review check_7b4a8b7eb0a5_41 e = success check_7b4a8b7eb0a5_41.mode ↔
    e.scope check_7b4a8b7eb0a5_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7b4a8b7eb0a5_41.authority = .yes ∧ e.version check_7b4a8b7eb0a5_41.authority = .yes ∧
    route check_7b4a8b7eb0a5_41 e = .yes ∧ e.performed check_7b4a8b7eb0a5_41.act = .yes ∧
    e.conformity check_7b4a8b7eb0a5_41.authority check_7b4a8b7eb0a5_41.act = .yes :=
  success_iff check_7b4a8b7eb0a5_41 e
example : tests check_7b4a8b7eb0a5_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
