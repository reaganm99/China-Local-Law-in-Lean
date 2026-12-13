import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第三十七条（节选）　有条件的公园，可以划定宠物活动区域。
可选行为记录
-/
def check_7f49e8eb3eca_37 : Rule :=
  ⟨"有条件的公园，", "划定宠物活动区域", .ordinary⟩
theorem rule_7f49e8eb3eca_37 (e : Evidence) :
    (review check_7f49e8eb3eca_37 e = success check_7f49e8eb3eca_37.mode ↔
      e.scope check_7f49e8eb3eca_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f49e8eb3eca_37 e = .yes ∧ e.actionRecord check_7f49e8eb3eca_37.action = .yes) ∧
    (review check_7f49e8eb3eca_37 e = .unused ↔
      e.scope check_7f49e8eb3eca_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f49e8eb3eca_37 e, unused_iff check_7f49e8eb3eca_37 e⟩
example : tests check_7f49e8eb3eca_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十三条（节选）　南沙新区可以依法采用国有土地使用权作价出资或者入股等方式，与进驻南沙新区的重要项目单位进行合作。
可选行为记录
-/
def check_2779f59e98d6_23 : Rule :=
  ⟨"南沙新区", "依法采用国有土地使用权作价出资或者入股等方式，与进驻南沙新区的重要项目单位进行合作", .ordinary⟩
theorem rule_2779f59e98d6_23 (e : Evidence) :
    (review check_2779f59e98d6_23 e = success check_2779f59e98d6_23.mode ↔
      e.scope check_2779f59e98d6_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2779f59e98d6_23 e = .yes ∧ e.actionRecord check_2779f59e98d6_23.action = .yes) ∧
    (review check_2779f59e98d6_23 e = .unused ↔
      e.scope check_2779f59e98d6_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2779f59e98d6_23 e, unused_iff check_2779f59e98d6_23 e⟩
example : tests check_2779f59e98d6_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十六条（节选）　南沙新区可以将行业管理、社会事务治理、市场监督等职能依法转移给相关社会组织承接，为社会组织发展拓展空间。
可选行为记录
-/
def check_2779f59e98d6_66 : Rule :=
  ⟨"南沙新区", "将行业管理、社会事务治理、市场监督等职能依法转移给相关社会组织承接，为社会组织发展拓展空间", .ordinary⟩
theorem rule_2779f59e98d6_66 (e : Evidence) :
    (review check_2779f59e98d6_66 e = success check_2779f59e98d6_66.mode ↔
      e.scope check_2779f59e98d6_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2779f59e98d6_66 e = .yes ∧ e.actionRecord check_2779f59e98d6_66.action = .yes) ∧
    (review check_2779f59e98d6_66 e = .unused ↔
      e.scope check_2779f59e98d6_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2779f59e98d6_66 e, unused_iff check_2779f59e98d6_66 e⟩
example : tests check_2779f59e98d6_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三十二条（节选）　博物馆可以依法将数字化成果用于陈列展览、文化创意产品开发、科学研究等。
可选行为记录
-/
def check_a7d4bffbd845_32 : Rule :=
  ⟨"博物馆", "依法将数字化成果用于陈列展览、文化创意产品开发、科学研究等", .ordinary⟩
theorem rule_a7d4bffbd845_32 (e : Evidence) :
    (review check_a7d4bffbd845_32 e = success check_a7d4bffbd845_32.mode ↔
      e.scope check_a7d4bffbd845_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a7d4bffbd845_32 e = .yes ∧ e.actionRecord check_a7d4bffbd845_32.action = .yes) ∧
    (review check_a7d4bffbd845_32 e = .unused ↔
      e.scope check_a7d4bffbd845_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a7d4bffbd845_32 e, unused_iff check_a7d4bffbd845_32 e⟩
example : tests check_a7d4bffbd845_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十二条（节选）　已取得建设工程规划许可，对建设工程设计方案进行局部调整不改变建筑工程使用性质、不增加建筑面积、不改变建筑外立面风格，或者经相关主管部门、接收单位同意增加配套公共服务设施项目面积的，可以在完工后直接申请规划核实。
可选行为记录
-/
def check_394abda6a156_52 : Rule :=
  ⟨"已取得建设工程规划许可，对建设工程设计方案进行局部调整不改变建筑工程使用性质、不增加建筑面积、不改变建筑外立面风格，或者经相关主管部门、接收单位同意增加配套公共服务设施项目面积的，", "在完工后直接申请规划核实", .ordinary⟩
theorem rule_394abda6a156_52 (e : Evidence) :
    (review check_394abda6a156_52 e = success check_394abda6a156_52.mode ↔
      e.scope check_394abda6a156_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_394abda6a156_52 e = .yes ∧ e.actionRecord check_394abda6a156_52.action = .yes) ∧
    (review check_394abda6a156_52 e = .unused ↔
      e.scope check_394abda6a156_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_394abda6a156_52 e, unused_iff check_394abda6a156_52 e⟩
example : tests check_394abda6a156_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四十七条（节选）　地方性法规案经三次常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，可以暂不付表决，交法制委员会会同有关的委员会进一步审议。
暂缓表决记录
-/
def check_c864b564e634_47 : Rule :=
  ⟨"地方性法规案经三次常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，", "暂不付表决，交法制委员会会同有关的委员会进一步审议", .deferVote⟩
theorem rule_c864b564e634_47 (e : Evidence) :
    (review check_c864b564e634_47 e = success check_c864b564e634_47.mode ↔
      e.scope check_c864b564e634_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c864b564e634_47 e = .yes ∧ e.actionRecord check_c864b564e634_47.action = .yes) ∧
    (review check_c864b564e634_47 e = .unused ↔
      e.scope check_c864b564e634_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c864b564e634_47 e, unused_iff check_c864b564e634_47 e⟩
example : tests check_c864b564e634_47 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第十七条（节选）　因重大庆典、大型群众性活动等管理需要，市城市管理综合执法部门根据市人民政府的决定，可以规定限制排放建筑废弃物的时间和区域。
可选行为记录
-/
def check_a50098e4f01b_17 : Rule :=
  ⟨"因重大庆典、大型群众性活动等管理需要，市城市管理综合执法部门根据市人民政府的决定，", "规定限制排放建筑废弃物的时间和区域", .ordinary⟩
theorem rule_a50098e4f01b_17 (e : Evidence) :
    (review check_a50098e4f01b_17 e = success check_a50098e4f01b_17.mode ↔
      e.scope check_a50098e4f01b_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a50098e4f01b_17 e = .yes ∧ e.actionRecord check_a50098e4f01b_17.action = .yes) ∧
    (review check_a50098e4f01b_17 e = .unused ↔
      e.scope check_a50098e4f01b_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a50098e4f01b_17 e, unused_iff check_a50098e4f01b_17 e⟩
example : tests check_a50098e4f01b_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第二十二条（节选）　捐赠人可以与受益人、接受捐赠的慈善组织或者开展慈善活动的其他组织签订书面协议，对冠名捐赠的设立和取消条件、方式、期限等作出约定。
可选行为记录
-/
def check_c057acaf272e_22 : Rule :=
  ⟨"捐赠人", "与受益人、接受捐赠的慈善组织或者开展慈善活动的其他组织签订书面协议，对冠名捐赠的设立和取消条件、方式、期限等作出约定", .ordinary⟩
theorem rule_c057acaf272e_22 (e : Evidence) :
    (review check_c057acaf272e_22 e = success check_c057acaf272e_22.mode ↔
      e.scope check_c057acaf272e_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c057acaf272e_22 e = .yes ∧ e.actionRecord check_c057acaf272e_22.action = .yes) ∧
    (review check_c057acaf272e_22 e = .unused ↔
      e.scope check_c057acaf272e_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c057acaf272e_22 e, unused_iff check_c057acaf272e_22 e⟩
example : tests check_c057acaf272e_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第十条（节选）　政府对社会力量举办的残疾人供养、托养、康复、教育等机构给予政策优惠和扶持，并且可以通过向其购买服务的方式扶助残疾人。
可选行为记录
-/
def check_44d37c6babfb_10 : Rule :=
  ⟨"政府对社会力量举办的残疾人供养、托养、康复、教育等机构给予政策优惠和扶持，并且", "通过向其购买服务的方式扶助残疾人", .ordinary⟩
theorem rule_44d37c6babfb_10 (e : Evidence) :
    (review check_44d37c6babfb_10 e = success check_44d37c6babfb_10.mode ↔
      e.scope check_44d37c6babfb_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_44d37c6babfb_10 e = .yes ∧ e.actionRecord check_44d37c6babfb_10.action = .yes) ∧
    (review check_44d37c6babfb_10 e = .unused ↔
      e.scope check_44d37c6babfb_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_44d37c6babfb_10 e, unused_iff check_44d37c6babfb_10 e⟩
example : tests check_44d37c6babfb_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十八条（节选）　对盲人、智力残疾人、双下肢残疾人和其他重度残疾人，可以允许一名陪护人员免费或者减半缴费进入上述公共场所。
可选行为记录
-/
def check_44d37c6babfb_38 : Rule :=
  ⟨"对盲人、智力残疾人、双下肢残疾人和其他重度残疾人，", "允许一名陪护人员免费或者减半缴费进入上述公共场所", .ordinary⟩
theorem rule_44d37c6babfb_38 (e : Evidence) :
    (review check_44d37c6babfb_38 e = success check_44d37c6babfb_38.mode ↔
      e.scope check_44d37c6babfb_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_44d37c6babfb_38 e = .yes ∧ e.actionRecord check_44d37c6babfb_38.action = .yes) ∧
    (review check_44d37c6babfb_38 e = .unused ↔
      e.scope check_44d37c6babfb_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_44d37c6babfb_38 e, unused_iff check_44d37c6babfb_38 e⟩
example : tests check_44d37c6babfb_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二十三条（节选）　瓶装燃气的气瓶以及气瓶调压装置、连接管的维护、更新可以由瓶装燃气经营者和用户自行约定。
可选行为记录
-/
def check_bec106dd19b2_23 : Rule :=
  ⟨"瓶装燃气的气瓶以及气瓶调压装置、连接管的维护、更新", "由瓶装燃气经营者和用户自行约定", .ordinary⟩
theorem rule_bec106dd19b2_23 (e : Evidence) :
    (review check_bec106dd19b2_23 e = success check_bec106dd19b2_23.mode ↔
      e.scope check_bec106dd19b2_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bec106dd19b2_23 e = .yes ∧ e.actionRecord check_bec106dd19b2_23.action = .yes) ∧
    (review check_bec106dd19b2_23 e = .unused ↔
      e.scope check_bec106dd19b2_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bec106dd19b2_23 e, unused_iff check_bec106dd19b2_23 e⟩
example : tests check_bec106dd19b2_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十五条（节选）　生态公益林以外的其他森林、林木、林地，经其所有者、承包者或者经营者同意，可以纳入森林综合管护区范围实行综合管护。
可选行为记录
-/
def check_94541b94951b_35 : Rule :=
  ⟨"生态公益林以外的其他森林、林木、林地，经其所有者、承包者或者经营者同意，", "纳入森林综合管护区范围实行综合管护", .ordinary⟩
theorem rule_94541b94951b_35 (e : Evidence) :
    (review check_94541b94951b_35 e = success check_94541b94951b_35.mode ↔
      e.scope check_94541b94951b_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_94541b94951b_35 e = .yes ∧ e.actionRecord check_94541b94951b_35.action = .yes) ∧
    (review check_94541b94951b_35 e = .unused ↔
      e.scope check_94541b94951b_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_94541b94951b_35 e, unused_iff check_94541b94951b_35 e⟩
example : tests check_94541b94951b_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第十一条（节选）　村民、居民可以通过参与城乡社区协商、制定村规民约或者居民公约等途径，反映意见、协调利益、解决矛盾纠纷。
可选行为记录
-/
def check_ebb6bed89426_11 : Rule :=
  ⟨"村民、居民", "通过参与城乡社区协商、制定村规民约或者居民公约等途径，反映意见、协调利益、解决矛盾纠纷", .ordinary⟩
theorem rule_ebb6bed89426_11 (e : Evidence) :
    (review check_ebb6bed89426_11 e = success check_ebb6bed89426_11.mode ↔
      e.scope check_ebb6bed89426_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ebb6bed89426_11 e = .yes ∧ e.actionRecord check_ebb6bed89426_11.action = .yes) ∧
    (review check_ebb6bed89426_11 e = .unused ↔
      e.scope check_ebb6bed89426_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ebb6bed89426_11 e, unused_iff check_ebb6bed89426_11 e⟩
example : tests check_ebb6bed89426_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十条（节选）　对于涉及国家利益和社会公共利益的重大技术攻关项目，市人民政府可以通过下达指令性任务等方式，组织关键核心技术攻关项目。
可选行为记录
-/
def check_ff3556877d73_20 : Rule :=
  ⟨"对于涉及国家利益和社会公共利益的重大技术攻关项目，市人民政府", "通过下达指令性任务等方式，组织关键核心技术攻关项目", .ordinary⟩
theorem rule_ff3556877d73_20 (e : Evidence) :
    (review check_ff3556877d73_20 e = success check_ff3556877d73_20.mode ↔
      e.scope check_ff3556877d73_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ff3556877d73_20 e = .yes ∧ e.actionRecord check_ff3556877d73_20.action = .yes) ∧
    (review check_ff3556877d73_20 e = .unused ↔
      e.scope check_ff3556877d73_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ff3556877d73_20 e, unused_iff check_ff3556877d73_20 e⟩
example : tests check_ff3556877d73_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十条（节选）　利用本市财政资金的科技项目，项目申报期间，以科技人员提出的技术为主进行论证，项目实施期间，科技人员可以在研究方向不变、申报指标不降低的前提下，自主调整研究方案和技术路线。
可选行为记录
-/
def check_ff3556877d73_80 : Rule :=
  ⟨"利用本市财政资金的科技项目，项目申报期间，以科技人员提出的技术为主进行论证，项目实施期间，科技人员", "在研究方向不变、申报指标不降低的前提下，自主调整研究方案和技术路线", .ordinary⟩
theorem rule_ff3556877d73_80 (e : Evidence) :
    (review check_ff3556877d73_80 e = success check_ff3556877d73_80.mode ↔
      e.scope check_ff3556877d73_80.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ff3556877d73_80 e = .yes ∧ e.actionRecord check_ff3556877d73_80.action = .yes) ∧
    (review check_ff3556877d73_80 e = .unused ↔
      e.scope check_ff3556877d73_80.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ff3556877d73_80 e, unused_iff check_ff3556877d73_80 e⟩
example : tests check_ff3556877d73_80 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第二十一条（节选）　投递位置可以由邮政企业与用户协商确定。
可选行为记录
-/
def check_34af9452b85c_21 : Rule :=
  ⟨"投递位置", "由邮政企业与用户协商确定", .ordinary⟩
theorem rule_34af9452b85c_21 (e : Evidence) :
    (review check_34af9452b85c_21 e = success check_34af9452b85c_21.mode ↔
      e.scope check_34af9452b85c_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_34af9452b85c_21 e = .yes ∧ e.actionRecord check_34af9452b85c_21.action = .yes) ∧
    (review check_34af9452b85c_21 e = .unused ↔
      e.scope check_34af9452b85c_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_34af9452b85c_21 e, unused_iff check_34af9452b85c_21 e⟩
example : tests check_34af9452b85c_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
