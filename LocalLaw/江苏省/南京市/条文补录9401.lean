import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_7790d977aa8b_42 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_7790d977aa8b_42 (e : Evidence) :
    review check_7790d977aa8b_42 e = success check_7790d977aa8b_42.mode ↔
    e.scope check_7790d977aa8b_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7790d977aa8b_42.authority = .yes ∧ e.version check_7790d977aa8b_42.authority = .yes ∧
    route check_7790d977aa8b_42 e = .yes ∧ e.performed check_7790d977aa8b_42.act = .yes ∧
    e.conformity check_7790d977aa8b_42.authority check_7790d977aa8b_42.act = .yes :=
  success_iff check_7790d977aa8b_42 e
example : tests check_7790d977aa8b_42 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十条（节选）　企业开发新技术、新产品、新工艺发生的研发费用，以及在一个纳税年度中引进用于研发活动的软件、专利技术、非专利技术的支出，可以作为研发、开发投入，按照有关规定享受加计扣除税收优惠政策。
按明文援引核对办理
-/
def check_69fd8b4c0f87_40 : Rule :=
  ⟨"企业开发新技术、新产品、新工艺发生的研发费用，以及在一个纳税年度中引进用于研发活动的软件、专利技术、非专利技术的支出，可以作为研发、开发投入，", "按照", "有关规定", "享受加计扣除税收优惠政策", .direct⟩
theorem rule_69fd8b4c0f87_40 (e : Evidence) :
    review check_69fd8b4c0f87_40 e = success check_69fd8b4c0f87_40.mode ↔
    e.scope check_69fd8b4c0f87_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_69fd8b4c0f87_40.authority = .yes ∧ e.version check_69fd8b4c0f87_40.authority = .yes ∧
    route check_69fd8b4c0f87_40 e = .yes ∧ e.performed check_69fd8b4c0f87_40.act = .yes ∧
    e.conformity check_69fd8b4c0f87_40.authority check_69fd8b4c0f87_40.act = .yes :=
  success_iff check_69fd8b4c0f87_40 e
example : tests check_69fd8b4c0f87_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十六条（节选）　市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_6e31a4b6b7a9_36 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_6e31a4b6b7a9_36 (e : Evidence) :
    review check_6e31a4b6b7a9_36 e = success check_6e31a4b6b7a9_36.mode ↔
    e.scope check_6e31a4b6b7a9_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e31a4b6b7a9_36.authority = .yes ∧ e.version check_6e31a4b6b7a9_36.authority = .yes ∧
    route check_6e31a4b6b7a9_36 e = .yes ∧ e.performed check_6e31a4b6b7a9_36.act = .yes ∧
    e.conformity check_6e31a4b6b7a9_36.authority check_6e31a4b6b7a9_36.act = .yes :=
  success_iff check_6e31a4b6b7a9_36 e
example : tests check_6e31a4b6b7a9_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第八条（节选）　华侨要求在本市定居的，可以由本人或者经由国内亲属向市侨务部门提出申请，市侨务部门应当按照规定办理。
按明文援引核对办理
-/
def check_1e1b99f27bb0_8 : Rule :=
  ⟨"华侨要求在本市定居的，可以由本人或者经由国内亲属向市侨务部门提出申请，市侨务部门应当", "按照", "规定", "办理", .direct⟩
theorem rule_1e1b99f27bb0_8 (e : Evidence) :
    review check_1e1b99f27bb0_8 e = success check_1e1b99f27bb0_8.mode ↔
    e.scope check_1e1b99f27bb0_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1e1b99f27bb0_8.authority = .yes ∧ e.version check_1e1b99f27bb0_8.authority = .yes ∧
    route check_1e1b99f27bb0_8 e = .yes ∧ e.performed check_1e1b99f27bb0_8.act = .yes ∧
    e.conformity check_1e1b99f27bb0_8.authority check_1e1b99f27bb0_8.act = .yes :=
  success_iff check_1e1b99f27bb0_8 e
example : tests check_1e1b99f27bb0_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十一条（节选）　华侨子女接受学前教育或者义务教育的，享受与本市监护人户口所在地居民同等待遇，教育行政主管部门应当按照规定办理入园、入学手续。
按明文援引核对办理
-/
def check_1e1b99f27bb0_11 : Rule :=
  ⟨"华侨子女接受学前教育或者义务教育的，享受与本市监护人户口所在地居民同等待遇，教育行政主管部门应当", "按照", "规定", "办理入园、入学手续", .direct⟩
theorem rule_1e1b99f27bb0_11 (e : Evidence) :
    review check_1e1b99f27bb0_11 e = success check_1e1b99f27bb0_11.mode ↔
    e.scope check_1e1b99f27bb0_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1e1b99f27bb0_11.authority = .yes ∧ e.version check_1e1b99f27bb0_11.authority = .yes ∧
    route check_1e1b99f27bb0_11 e = .yes ∧ e.performed check_1e1b99f27bb0_11.act = .yes ∧
    e.conformity check_1e1b99f27bb0_11.authority check_1e1b99f27bb0_11.act = .yes :=
  success_iff check_1e1b99f27bb0_11 e
example : tests check_1e1b99f27bb0_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十三条（节选）　经省人民政府批准的生态空间管控区域内，允许开展不破坏生态功能的有限人为活动，具体情形按照省有关规定执行。
按明文援引核对办理
-/
def check_569a40208a01_23 : Rule :=
  ⟨"经省人民政府批准的生态空间管控区域内，允许开展不破坏生态功能的有限人为活动，具体情形", "按照", "省有关规定", "执行", .direct⟩
theorem rule_569a40208a01_23 (e : Evidence) :
    review check_569a40208a01_23 e = success check_569a40208a01_23.mode ↔
    e.scope check_569a40208a01_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_569a40208a01_23.authority = .yes ∧ e.version check_569a40208a01_23.authority = .yes ∧
    route check_569a40208a01_23 e = .yes ∧ e.performed check_569a40208a01_23.act = .yes ∧
    e.conformity check_569a40208a01_23.authority check_569a40208a01_23.act = .yes :=
  success_iff check_569a40208a01_23 e
example : tests check_569a40208a01_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十四条（节选）　其他建设项目依照本条例第三十九条的规定申请办理建设工程规划许可证。
按明文援引核对办理
-/
def check_569a40208a01_44 : Rule :=
  ⟨"其他建设项目", "依照", "本条例第三十九条的规定", "申请办理建设工程规划许可证", .direct⟩
theorem rule_569a40208a01_44 (e : Evidence) :
    review check_569a40208a01_44 e = success check_569a40208a01_44.mode ↔
    e.scope check_569a40208a01_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_569a40208a01_44.authority = .yes ∧ e.version check_569a40208a01_44.authority = .yes ∧
    route check_569a40208a01_44 e = .yes ∧ e.performed check_569a40208a01_44.act = .yes ∧
    e.conformity check_569a40208a01_44.authority check_569a40208a01_44.act = .yes :=
  success_iff check_569a40208a01_44 e
example : tests check_569a40208a01_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第二条（节选）　涉及文物保护的，依照文物保护相关法律、法规的规定执行。
按明文援引核对办理
-/
def check_76c6519fcf02_2 : Rule :=
  ⟨"涉及文物保护的，", "依照", "文物保护相关法律、法规的规定", "执行", .direct⟩
theorem rule_76c6519fcf02_2 (e : Evidence) :
    review check_76c6519fcf02_2 e = success check_76c6519fcf02_2.mode ↔
    e.scope check_76c6519fcf02_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76c6519fcf02_2.authority = .yes ∧ e.version check_76c6519fcf02_2.authority = .yes ∧
    route check_76c6519fcf02_2 e = .yes ∧ e.performed check_76c6519fcf02_2.act = .yes ∧
    e.conformity check_76c6519fcf02_2.authority check_76c6519fcf02_2.act = .yes :=
  success_iff check_76c6519fcf02_2 e
example : tests check_76c6519fcf02_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第二十九条（节选）　鼓励科研机构、高等院校与企业开展产、学、研合作，鼓励自主知识产权进入技术市场，促进技术成果转化，对符合条件的技术转让、技术开发业务和与之相关的技术咨询、技术服务业务所取得的收入，按照国家有关规定享受税收优惠。
按明文援引核对办理
-/
def check_6746d94ace10_29 : Rule :=
  ⟨"鼓励科研机构、高等院校与企业开展产、学、研合作，鼓励自主知识产权进入技术市场，促进技术成果转化，对符合条件的技术转让、技术开发业务和与之相关的技术咨询、技术服务业务所取得的收入，", "按照", "国家有关规定", "享受税收优惠", .direct⟩
theorem rule_6746d94ace10_29 (e : Evidence) :
    review check_6746d94ace10_29 e = success check_6746d94ace10_29.mode ↔
    e.scope check_6746d94ace10_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6746d94ace10_29.authority = .yes ∧ e.version check_6746d94ace10_29.authority = .yes ∧
    route check_6746d94ace10_29 e = .yes ∧ e.performed check_6746d94ace10_29.act = .yes ∧
    e.conformity check_6746d94ace10_29.authority check_6746d94ace10_29.act = .yes :=
  success_iff check_6746d94ace10_29 e
example : tests check_6746d94ace10_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第七十六条（节选）　绕城公路等城市快速路以及高速公路连接线的道路交通安全管理，参照国家和省高速公路的相关规定进行管理。
按参照援引核对办理
-/
def check_e3b6f3942ad4_76 : Rule :=
  ⟨"绕城公路等城市快速路以及高速公路连接线的道路交通安全管理，", "参照", "国家和省高速公路的相关规定", "进行管理", .analogous⟩
theorem rule_e3b6f3942ad4_76 (e : Evidence) :
    review check_e3b6f3942ad4_76 e = success check_e3b6f3942ad4_76.mode ↔
    e.scope check_e3b6f3942ad4_76.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e3b6f3942ad4_76.authority = .yes ∧ e.version check_e3b6f3942ad4_76.authority = .yes ∧
    route check_e3b6f3942ad4_76 e = .yes ∧ e.performed check_e3b6f3942ad4_76.act = .yes ∧
    e.conformity check_e3b6f3942ad4_76.authority check_e3b6f3942ad4_76.act = .yes :=
  success_iff check_e3b6f3942ad4_76 e
example : tests check_e3b6f3942ad4_76 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
