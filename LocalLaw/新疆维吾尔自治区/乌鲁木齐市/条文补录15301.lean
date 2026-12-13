import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处（片区管委会）应当配合有关行政管理部门做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9526c430861e_5 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处（片区管委会）", "本分句依上下文确定的适用主体", "", "配合有关行政管理部门做好养犬管理工作", .duty⟩
theorem rule_9526c430861e_5 (e : Evidence) :
    review check_9526c430861e_5 e = outcome check_9526c430861e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9526c430861e_5.context = .yes ∧ e.party check_9526c430861e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9526c430861e_5.action = .yes ∧ qualification check_9526c430861e_5 e = .yes :=
  review_iff check_9526c430861e_5 e
example : tests check_9526c430861e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第十三条（节选）　养犬人应当到居住地或者单位住所地的区（县）公安机关指定场所申请办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9526c430861e_13 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "到居住地或者单位住所地的区（县）公安机关指定场所申请办理养犬登记", .duty⟩
theorem rule_9526c430861e_13 (e : Evidence) :
    review check_9526c430861e_13 e = outcome check_9526c430861e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9526c430861e_13.context = .yes ∧ e.party check_9526c430861e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9526c430861e_13.action = .yes ∧ qualification check_9526c430861e_13 e = .yes :=
  review_iff check_9526c430861e_13 e
example : tests check_9526c430861e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第三十一条（节选）　从事犬只经营活动的，应当到市场监督管理部门依法办理营业执照；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9526c430861e_31 : Rule :=
  ⟨"从事犬只经营活动的，", "本分句依上下文确定的适用主体", "", "到市场监督管理部门依法办理营业执照", .duty⟩
theorem rule_9526c430861e_31 (e : Evidence) :
    review check_9526c430861e_31 e = outcome check_9526c430861e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9526c430861e_31.context = .yes ∧ e.party check_9526c430861e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9526c430861e_31.action = .yes ∧ qualification check_9526c430861e_31 e = .yes :=
  review_iff check_9526c430861e_31 e
example : tests check_9526c430861e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十三条（节选）　已建管廊区域内的管线，除根据相关技术规范和标准无法纳入管廊的管线，以及管廊与外部用户的连接管线外，应当按照国家有关规定和管廊专项规划进入管廊。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34e5a026d9a4_13 : Rule :=
  ⟨"已建管廊区域内的管线，除根据相关技术规范和标准无法纳入管廊的管线，以及管廊与外部用户的连接管线外，", "本分句依上下文确定的适用主体", "", "按照国家有关规定和管廊专项规划进入管廊", .duty⟩
theorem rule_34e5a026d9a4_13 (e : Evidence) :
    review check_34e5a026d9a4_13 e = outcome check_34e5a026d9a4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e5a026d9a4_13.context = .yes ∧ e.party check_34e5a026d9a4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e5a026d9a4_13.action = .yes ∧ qualification check_34e5a026d9a4_13 e = .yes :=
  review_iff check_34e5a026d9a4_13 e
example : tests check_34e5a026d9a4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第五十条（节选）　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县（区）人民政府可以责成有关部门依法采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c38efe96492_50 : Rule :=
  ⟨"城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "建设工程所在地县（区）人民政府", "", "责成有关部门依法采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_4c38efe96492_50 (e : Evidence) :
    review check_4c38efe96492_50 e = outcome check_4c38efe96492_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c38efe96492_50.context = .yes ∧ e.party check_4c38efe96492_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c38efe96492_50.action = .yes ∧ qualification check_4c38efe96492_50 e = .yes :=
  review_iff check_4c38efe96492_50 e
example : tests check_4c38efe96492_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十二条（节选）　自行清运生活、建筑、工业垃圾的，应向市市容环境卫生行政管理部门申请办理清运手续，按规定的路线、时间、地点倾倒，不得随便乱倒。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c566d4a0ec6d_22 : Rule :=
  ⟨"自行清运生活、建筑、工业垃圾的，应向市市容环境卫生行政管理部门申请办理清运手续，按规定的路线、时间、地点倾倒，", "本分句依上下文确定的适用主体", "", "随便乱倒", .ban⟩
theorem rule_c566d4a0ec6d_22 (e : Evidence) :
    review check_c566d4a0ec6d_22 e = outcome check_c566d4a0ec6d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c566d4a0ec6d_22.context = .yes ∧ e.party check_c566d4a0ec6d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c566d4a0ec6d_22.action = .yes ∧ qualification check_c566d4a0ec6d_22 e = .yes :=
  review_iff check_c566d4a0ec6d_22 e
example : tests check_c566d4a0ec6d_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第四十三条（节选）　由财政拨款的用热单位的热费，应专款专用，不得迟缴或欠缴。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5316fb27c78_43 : Rule :=
  ⟨"由财政拨款的用热单位的热费，应专款专用，", "本分句依上下文确定的适用主体", "", "迟缴或欠缴", .ban⟩
theorem rule_b5316fb27c78_43 (e : Evidence) :
    review check_b5316fb27c78_43 e = outcome check_b5316fb27c78_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5316fb27c78_43.context = .yes ∧ e.party check_b5316fb27c78_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5316fb27c78_43.action = .yes ∧ qualification check_b5316fb27c78_43 e = .yes :=
  review_iff check_b5316fb27c78_43 e
example : tests check_b5316fb27c78_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十五条（节选）　埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行破路抢修，并同时通知市城市道路行政主管部门和公安交通管理部门，在24小时内按规定补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5263dfcf94ea_15 : Rule :=
  ⟨"埋设在城市道路下的管线发生故障需要紧急抢修的，", "本分句依上下文确定的适用主体", "", "先行破路抢修，并同时通知市城市道路行政主管部门和公安交通管理部门，在24小时内按规定补办批准手续", .choice⟩
theorem rule_5263dfcf94ea_15 (e : Evidence) :
    review check_5263dfcf94ea_15 e = outcome check_5263dfcf94ea_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5263dfcf94ea_15.context = .yes ∧ e.party check_5263dfcf94ea_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5263dfcf94ea_15.action = .yes ∧ qualification check_5263dfcf94ea_15 e = .yes :=
  review_iff check_5263dfcf94ea_15 e
example : tests check_5263dfcf94ea_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第十五条（节选）　设置户外广告设施，应当选用节约能源、符合环境保护、消防安全要求的材料，避免对居民生活造成噪声污染、光污染以及遮挡日照等不利影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8a3b682fcd5_15 : Rule :=
  ⟨"设置户外广告设施，", "本分句依上下文确定的适用主体", "", "选用节约能源、符合环境保护、消防安全要求的材料，避免对居民生活造成噪声污染、光污染以及遮挡日照等不利影响", .duty⟩
theorem rule_b8a3b682fcd5_15 (e : Evidence) :
    review check_b8a3b682fcd5_15 e = outcome check_b8a3b682fcd5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a3b682fcd5_15.context = .yes ∧ e.party check_b8a3b682fcd5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a3b682fcd5_15.action = .yes ∧ qualification check_b8a3b682fcd5_15 e = .yes :=
  review_iff check_b8a3b682fcd5_15 e
example : tests check_b8a3b682fcd5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十六条（节选）　司法机关及其工作人员在审理、查办案件时，除依法规定的收费项目外，不得收取其他任何费用，并遵守本条例第十四条和第十五条第一款的规定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55bb1cc815a9_46 : Rule :=
  ⟨"司法机关及其工作人员在审理、查办案件时，除依法规定的收费项目外，", "本分句依上下文确定的适用主体", "", "收取其他任何费用，并遵守本条例第十四条和第十五条第一款的规定", .ban⟩
theorem rule_55bb1cc815a9_46 (e : Evidence) :
    review check_55bb1cc815a9_46 e = outcome check_55bb1cc815a9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_55bb1cc815a9_46.context = .yes ∧ e.party check_55bb1cc815a9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55bb1cc815a9_46.action = .yes ∧ qualification check_55bb1cc815a9_46 e = .yes :=
  review_iff check_55bb1cc815a9_46 e
example : tests check_55bb1cc815a9_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十一条（节选）　兴建地下工程设施或者进行地下勘探、采矿等活动，应当采取防护措施，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d381e2ed950a_11 : Rule :=
  ⟨"兴建地下工程设施或者进行地下勘探、采矿等活动，", "本分句依上下文确定的适用主体", "", "采取防护措施，防止地下水污染", .duty⟩
theorem rule_d381e2ed950a_11 (e : Evidence) :
    review check_d381e2ed950a_11 e = outcome check_d381e2ed950a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d381e2ed950a_11.context = .yes ∧ e.party check_d381e2ed950a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d381e2ed950a_11.action = .yes ∧ qualification check_d381e2ed950a_11 e = .yes :=
  review_iff check_d381e2ed950a_11 e
example : tests check_d381e2ed950a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十四条（节选）　地下水限制开采区内应当压缩地下水开采量，逐步达到采补平衡；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d381e2ed950a_14 : Rule :=
  ⟨"地下水限制开采区内", "本分句依上下文确定的适用主体", "", "压缩地下水开采量，逐步达到采补平衡", .duty⟩
theorem rule_d381e2ed950a_14 (e : Evidence) :
    review check_d381e2ed950a_14 e = outcome check_d381e2ed950a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d381e2ed950a_14.context = .yes ∧ e.party check_d381e2ed950a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d381e2ed950a_14.action = .yes ∧ qualification check_d381e2ed950a_14 e = .yes :=
  review_iff check_d381e2ed950a_14 e
example : tests check_d381e2ed950a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十二条（节选）　在建筑物外墙或者顶部设置户外广告，不得封闭外墙门窗或者顶部烟道，影响建筑物排烟和灭火救援。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1750f1c76530_12 : Rule :=
  ⟨"在建筑物外墙或者顶部设置户外广告，", "本分句依上下文确定的适用主体", "", "封闭外墙门窗或者顶部烟道，影响建筑物排烟和灭火救援", .ban⟩
theorem rule_1750f1c76530_12 (e : Evidence) :
    review check_1750f1c76530_12 e = outcome check_1750f1c76530_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1750f1c76530_12.context = .yes ∧ e.party check_1750f1c76530_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1750f1c76530_12.action = .yes ∧ qualification check_1750f1c76530_12 e = .yes :=
  review_iff check_1750f1c76530_12 e
example : tests check_1750f1c76530_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十五条（节选）　宾馆、商场、医院、公共娱乐等场所各楼层的明显位置应当设置疏散引导箱，配备安全疏散辅助器材。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1750f1c76530_15 : Rule :=
  ⟨"宾馆、商场、医院、公共娱乐等场所各楼层的明显位置", "本分句依上下文确定的适用主体", "", "设置疏散引导箱，配备安全疏散辅助器材", .duty⟩
theorem rule_1750f1c76530_15 (e : Evidence) :
    review check_1750f1c76530_15 e = outcome check_1750f1c76530_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1750f1c76530_15.context = .yes ∧ e.party check_1750f1c76530_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1750f1c76530_15.action = .yes ∧ qualification check_1750f1c76530_15 e = .yes :=
  review_iff check_1750f1c76530_15 e
example : tests check_1750f1c76530_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三十一条（节选）　市人民政府、有关部门应当根据突发事件的可控性、严重程度和影响范围启动相应应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c8ff840c3c6_31 : Rule :=
  ⟨"市人民政府、有关部门", "市人民政府、有关部门", "", "根据突发事件的可控性、严重程度和影响范围启动相应应急预案", .duty⟩
theorem rule_5c8ff840c3c6_31 (e : Evidence) :
    review check_5c8ff840c3c6_31 e = outcome check_5c8ff840c3c6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c8ff840c3c6_31.context = .yes ∧ e.party check_5c8ff840c3c6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c8ff840c3c6_31.action = .yes ∧ qualification check_5c8ff840c3c6_31 e = .yes :=
  review_iff check_5c8ff840c3c6_31 e
example : tests check_5c8ff840c3c6_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
