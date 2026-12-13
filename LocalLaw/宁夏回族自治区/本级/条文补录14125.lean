import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第六条（节选）　任何单位和个人有权举报财政、财务、会计违法行为。
适用语境与行使权利
-/
def check_19302e142b0f_6 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "举报财政、财务、会计违法行为", .right⟩
theorem rule_19302e142b0f_6 (e : Evidence) :
    review check_19302e142b0f_6 e = outcome check_19302e142b0f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_19302e142b0f_6.context = .yes ∧ e.party check_19302e142b0f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19302e142b0f_6.action = .yes ∧ qualification check_19302e142b0f_6 e = .yes :=
  review_iff check_19302e142b0f_6 e
example : tests check_19302e142b0f_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四条（节选）　产区保护和葡萄酒产业发展应当坚持生态优先、科学规划、质量为本、品牌引领、特色发展、产业融合的原则。
适用语境与履行义务
-/
def check_c53e3c463fea_4 : Rule :=
  ⟨"产区保护和葡萄酒产业发展", "产区保护和葡萄酒产业发展", "", "坚持生态优先、科学规划、质量为本、品牌引领、特色发展、产业融合的原则", .duty⟩
theorem rule_c53e3c463fea_4 (e : Evidence) :
    review check_c53e3c463fea_4 e = outcome check_c53e3c463fea_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_4.context = .yes ∧ e.party check_c53e3c463fea_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_4.action = .yes ∧ qualification check_c53e3c463fea_4 e = .yes :=
  review_iff check_c53e3c463fea_4 e
example : tests check_c53e3c463fea_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十二条（节选）　自然资源、生态环境、农业农村、文化和旅游、市场监督管理、林业和草原等部门应当加强联合执法，产区管理机构依据职权协调配合。
适用语境与履行义务
-/
def check_c53e3c463fea_32 : Rule :=
  ⟨"自然资源、生态环境、农业农村、文化和旅游、市场监督管理、林业和草原等部门", "自然资源、生态环境、农业农村、文化和旅游、市场监督管理、林业和草原等部门", "", "加强联合执法，产区管理机构依据职权协调配合", .duty⟩
theorem rule_c53e3c463fea_32 (e : Evidence) :
    review check_c53e3c463fea_32 e = outcome check_c53e3c463fea_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_32.context = .yes ∧ e.party check_c53e3c463fea_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_32.action = .yes ∧ qualification check_c53e3c463fea_32 e = .yes :=
  review_iff check_c53e3c463fea_32 e
example : tests check_c53e3c463fea_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四条（节选）　报刊、广播、电视、网络等新闻媒体应当加强道路交通安全法律法规等公益宣传，刊播道路交通安全信息。
适用语境与履行义务
-/
def check_50e39f718b2e_4 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", "报刊、广播、电视、网络等新闻媒体", "", "加强道路交通安全法律法规等公益宣传，刊播道路交通安全信息", .duty⟩
theorem rule_50e39f718b2e_4 (e : Evidence) :
    review check_50e39f718b2e_4 e = outcome check_50e39f718b2e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_4.context = .yes ∧ e.party check_50e39f718b2e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_4.action = .yes ∧ qualification check_50e39f718b2e_4 e = .yes :=
  review_iff check_50e39f718b2e_4 e
example : tests check_50e39f718b2e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五条（节选）　对在道路交通安全工作中有突出贡献的公民、法人和其他组织，各级人民政府应当予以表彰、奖励。
适用语境与履行义务
-/
def check_50e39f718b2e_5 : Rule :=
  ⟨"对在道路交通安全工作中有突出贡献的公民、法人和其他组织", "各级人民政府", "", "予以表彰、奖励", .duty⟩
theorem rule_50e39f718b2e_5 (e : Evidence) :
    review check_50e39f718b2e_5 e = outcome check_50e39f718b2e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_5.context = .yes ∧ e.party check_50e39f718b2e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_5.action = .yes ∧ qualification check_50e39f718b2e_5 e = .yes :=
  review_iff check_50e39f718b2e_5 e
example : tests check_50e39f718b2e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九条（节选）　机关、企事业单位、社会团体和其他组织，应当教育本单位人员遵守道路交通安全法律、法规、规章，建立本单位所属机动车和专职机动车驾驶人安全管理制度，落实道路交通安全工作目标责任。
适用语境与履行义务
-/
def check_50e39f718b2e_9 : Rule :=
  ⟨"机关、企事业单位、社会团体和其他组织", "机关、企事业单位、社会团体和其他组织", "", "教育本单位人员遵守道路交通安全法律、法规、规章，建立本单位所属机动车和专职机动车驾驶人安全管理制度，落实道路交通安全工作目标责任", .duty⟩
theorem rule_50e39f718b2e_9 (e : Evidence) :
    review check_50e39f718b2e_9 e = outcome check_50e39f718b2e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_9.context = .yes ∧ e.party check_50e39f718b2e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_9.action = .yes ∧ qualification check_50e39f718b2e_9 e = .yes :=
  review_iff check_50e39f718b2e_9 e
example : tests check_50e39f718b2e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十一条（节选）　机动车维修单位、报废机动车回收企业应当根据国家有关规定建立承修、回收登记制度。
适用语境与履行义务
-/
def check_50e39f718b2e_11 : Rule :=
  ⟨"机动车维修单位、报废机动车回收企业", "机动车维修单位、报废机动车回收企业", "", "根据国家有关规定建立承修、回收登记制度", .duty⟩
theorem rule_50e39f718b2e_11 (e : Evidence) :
    review check_50e39f718b2e_11 e = outcome check_50e39f718b2e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_11.context = .yes ∧ e.party check_50e39f718b2e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_11.action = .yes ∧ qualification check_50e39f718b2e_11 e = .yes :=
  review_iff check_50e39f718b2e_11 e
example : tests check_50e39f718b2e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十七条（节选）　未经有关部门批准，不得在道路两侧、隔离带增设或者封闭平面交叉口、通道、出入口。
适用语境与禁止行为
-/
def check_50e39f718b2e_27 : Rule :=
  ⟨"未经有关部门批准", "未经有关部门批准", "", "在道路两侧、隔离带增设或者封闭平面交叉口、通道、出入口", .ban⟩
theorem rule_50e39f718b2e_27 (e : Evidence) :
    review check_50e39f718b2e_27 e = outcome check_50e39f718b2e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_27.context = .yes ∧ e.party check_50e39f718b2e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_27.action = .yes ∧ qualification check_50e39f718b2e_27 e = .yes :=
  review_iff check_50e39f718b2e_27 e
example : tests check_50e39f718b2e_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十八条（节选）　城市市区、县（市）城区公共停车场（库）、公交场（站）建设应当纳入城市规划，并与城市建设和改造同步进行。
适用语境与履行义务
-/
def check_50e39f718b2e_28 : Rule :=
  ⟨"城市市区、县（市）城区公共停车场（库）、公交场（站）建设", "城市市区、县（市）城区公共停车场（库）、公交场（站）建设", "", "纳入城市规划，并与城市建设和改造同步进行", .duty⟩
theorem rule_50e39f718b2e_28 (e : Evidence) :
    review check_50e39f718b2e_28 e = outcome check_50e39f718b2e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_28.context = .yes ∧ e.party check_50e39f718b2e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_28.action = .yes ∧ qualification check_50e39f718b2e_28 e = .yes :=
  review_iff check_50e39f718b2e_28 e
example : tests check_50e39f718b2e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十条（节选）　设区的市、县(市、区)人民政府及有关部门应当根据城乡发展和居民交通需求，制定和实施公共交通发展规划，鼓励并优先发展公共交通，方便城乡居民出行。
适用语境与履行义务
-/
def check_50e39f718b2e_30 : Rule :=
  ⟨"设区的市、县(市、区)人民政府及有关部门", "设区的市、县(市、区)人民政府及有关部门", "", "根据城乡发展和居民交通需求，制定和实施公共交通发展规划，鼓励并优先发展公共交通，方便城乡居民出行", .duty⟩
theorem rule_50e39f718b2e_30 (e : Evidence) :
    review check_50e39f718b2e_30 e = outcome check_50e39f718b2e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_30.context = .yes ∧ e.party check_50e39f718b2e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_30.action = .yes ∧ qualification check_50e39f718b2e_30 e = .yes :=
  review_iff check_50e39f718b2e_30 e
example : tests check_50e39f718b2e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十一条（节选）　任何单位和个人不得占用道路进行买卖交易、推销商品和碾晒粮食等影响交通安全畅通的活动。
适用语境与禁止行为
-/
def check_50e39f718b2e_31 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "占用道路进行买卖交易、推销商品和碾晒粮食等影响交通安全畅通的活动", .ban⟩
theorem rule_50e39f718b2e_31 (e : Evidence) :
    review check_50e39f718b2e_31 e = outcome check_50e39f718b2e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_31.context = .yes ∧ e.party check_50e39f718b2e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_31.action = .yes ∧ qualification check_50e39f718b2e_31 e = .yes :=
  review_iff check_50e39f718b2e_31 e
example : tests check_50e39f718b2e_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十三条（节选）　未经许可，任何单位和个人不得在道路上堆放物品。
适用语境与禁止行为
-/
def check_50e39f718b2e_33 : Rule :=
  ⟨"未经许可", "任何单位和个人", "", "在道路上堆放物品", .ban⟩
theorem rule_50e39f718b2e_33 (e : Evidence) :
    review check_50e39f718b2e_33 e = outcome check_50e39f718b2e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_33.context = .yes ∧ e.party check_50e39f718b2e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_33.action = .yes ∧ qualification check_50e39f718b2e_33 e = .yes :=
  review_iff check_50e39f718b2e_33 e
example : tests check_50e39f718b2e_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车时，应当提前一百五十米至一百米开启转向灯。
适用语境与履行义务
-/
def check_50e39f718b2e_40 : Rule :=
  ⟨"机动车转弯、变更车道、超车、掉头、靠路边停车时", "机动车转弯、变更车道、超车、掉头、靠路边停车时", "", "提前一百五十米至一百米开启转向灯", .duty⟩
theorem rule_50e39f718b2e_40 (e : Evidence) :
    review check_50e39f718b2e_40 e = outcome check_50e39f718b2e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_40.context = .yes ∧ e.party check_50e39f718b2e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_40.action = .yes ∧ qualification check_50e39f718b2e_40 e = .yes :=
  review_iff check_50e39f718b2e_40 e
example : tests check_50e39f718b2e_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十七条（节选）　在未划设公交专用车道的道路上，公共汽车不得在快速车道内行驶。
适用语境与禁止行为
-/
def check_50e39f718b2e_47 : Rule :=
  ⟨"在未划设公交专用车道的道路上", "公共汽车", "", "在快速车道内行驶", .ban⟩
theorem rule_50e39f718b2e_47 (e : Evidence) :
    review check_50e39f718b2e_47 e = outcome check_50e39f718b2e_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_47.context = .yes ∧ e.party check_50e39f718b2e_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_47.action = .yes ∧ qualification check_50e39f718b2e_47 e = .yes :=
  review_iff check_50e39f718b2e_47 e
example : tests check_50e39f718b2e_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十五条（节选）　只有一个转向车轮的机动车不得进入高速公路。
适用语境与禁止行为
-/
def check_50e39f718b2e_55 : Rule :=
  ⟨"只有一个转向车轮的机动车", "只有一个转向车轮的机动车", "", "进入高速公路", .ban⟩
theorem rule_50e39f718b2e_55 (e : Evidence) :
    review check_50e39f718b2e_55 e = outcome check_50e39f718b2e_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_55.context = .yes ∧ e.party check_50e39f718b2e_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_55.action = .yes ∧ qualification check_50e39f718b2e_55 e = .yes :=
  review_iff check_50e39f718b2e_55 e
example : tests check_50e39f718b2e_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十八条（节选）　采取交通管制措施时，应当设置交通标志或者发布公告。
适用语境与履行义务
-/
def check_50e39f718b2e_58 : Rule :=
  ⟨"采取交通管制措施时", "采取交通管制措施时", "", "设置交通标志或者发布公告", .duty⟩
theorem rule_50e39f718b2e_58 (e : Evidence) :
    review check_50e39f718b2e_58 e = outcome check_50e39f718b2e_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_58.context = .yes ∧ e.party check_50e39f718b2e_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_58.action = .yes ∧ qualification check_50e39f718b2e_58 e = .yes :=
  review_iff check_50e39f718b2e_58 e
example : tests check_50e39f718b2e_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十八条（节选）　收到检举、控告的机关，应当依据职责及时查处，二十日内反馈查处结果。
适用语境与履行义务
-/
def check_50e39f718b2e_78 : Rule :=
  ⟨"收到检举、控告的机关", "收到检举、控告的机关", "", "依据职责及时查处，二十日内反馈查处结果", .duty⟩
theorem rule_50e39f718b2e_78 (e : Evidence) :
    review check_50e39f718b2e_78 e = outcome check_50e39f718b2e_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_78.context = .yes ∧ e.party check_50e39f718b2e_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_78.action = .yes ∧ qualification check_50e39f718b2e_78 e = .yes :=
  review_iff check_50e39f718b2e_78 e
example : tests check_50e39f718b2e_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三条（节选）　道路运输管理应当坚持公平、公正、公开和便民的原则。
适用语境与履行义务
-/
def check_3e211e1dfab8_3 : Rule :=
  ⟨"道路运输管理", "道路运输管理", "", "坚持公平、公正、公开和便民的原则", .duty⟩
theorem rule_3e211e1dfab8_3 (e : Evidence) :
    review check_3e211e1dfab8_3 e = outcome check_3e211e1dfab8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_3.context = .yes ∧ e.party check_3e211e1dfab8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_3.action = .yes ∧ qualification check_3e211e1dfab8_3 e = .yes :=
  review_iff check_3e211e1dfab8_3 e
example : tests check_3e211e1dfab8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十一条（节选）　道路运输经营者安全评价未达到规定等级的，在评价周期内不得新增运力。
适用语境与禁止行为
-/
def check_3e211e1dfab8_11 : Rule :=
  ⟨"道路运输经营者安全评价未达到规定等级的", "在评价周期内", "", "新增运力", .ban⟩
theorem rule_3e211e1dfab8_11 (e : Evidence) :
    review check_3e211e1dfab8_11 e = outcome check_3e211e1dfab8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_11.context = .yes ∧ e.party check_3e211e1dfab8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_11.action = .yes ∧ qualification check_3e211e1dfab8_11 e = .yes :=
  review_iff check_3e211e1dfab8_11 e
example : tests check_3e211e1dfab8_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十六条（节选）　货物运输经营者运输货物时，应当采取防扬散、防流失、防渗漏等措施，防止污染环境，保障运输安全。
适用语境与履行义务
-/
def check_3e211e1dfab8_26 : Rule :=
  ⟨"货物运输经营者运输货物时", "货物运输经营者运输货物时", "", "采取防扬散、防流失、防渗漏等措施，防止污染环境，保障运输安全", .duty⟩
theorem rule_3e211e1dfab8_26 (e : Evidence) :
    review check_3e211e1dfab8_26 e = outcome check_3e211e1dfab8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_26.context = .yes ∧ e.party check_3e211e1dfab8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_26.action = .yes ∧ qualification check_3e211e1dfab8_26 e = .yes :=
  review_iff check_3e211e1dfab8_26 e
example : tests check_3e211e1dfab8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十四条（节选）　清洁作业应当符合节能环保要求。
适用语境与履行义务
-/
def check_3e211e1dfab8_34 : Rule :=
  ⟨"清洁作业", "清洁作业", "", "符合节能环保要求", .duty⟩
theorem rule_3e211e1dfab8_34 (e : Evidence) :
    review check_3e211e1dfab8_34 e = outcome check_3e211e1dfab8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_34.context = .yes ∧ e.party check_3e211e1dfab8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_34.action = .yes ∧ qualification check_3e211e1dfab8_34 e = .yes :=
  review_iff check_3e211e1dfab8_34 e
example : tests check_3e211e1dfab8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十六条（节选）　教学车辆应当符合国家有关技术标准要求，并悬挂教学车辆标志牌证。
适用语境与履行义务
-/
def check_3e211e1dfab8_36 : Rule :=
  ⟨"教学车辆", "教学车辆", "", "符合国家有关技术标准要求，并悬挂教学车辆标志牌证", .duty⟩
theorem rule_3e211e1dfab8_36 (e : Evidence) :
    review check_3e211e1dfab8_36 e = outcome check_3e211e1dfab8_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_36.context = .yes ∧ e.party check_3e211e1dfab8_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_36.action = .yes ∧ qualification check_3e211e1dfab8_36 e = .yes :=
  review_iff check_3e211e1dfab8_36 e
example : tests check_3e211e1dfab8_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十一条（节选）　交通运输主管部门的工作人员不得参与或者变相参与道路运输及相关业务经营。
适用语境与禁止行为
-/
def check_3e211e1dfab8_41 : Rule :=
  ⟨"交通运输主管部门的工作人员", "交通运输主管部门的工作人员", "", "参与或者变相参与道路运输及相关业务经营", .ban⟩
theorem rule_3e211e1dfab8_41 (e : Evidence) :
    review check_3e211e1dfab8_41 e = outcome check_3e211e1dfab8_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_41.context = .yes ∧ e.party check_3e211e1dfab8_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_41.action = .yes ∧ qualification check_3e211e1dfab8_41 e = .yes :=
  review_iff check_3e211e1dfab8_41 e
example : tests check_3e211e1dfab8_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第八条（节选）　建设城市新区、商业区、开发区、工矿区、住宅区或者对旧城区改造、村镇建设，应当同时规划和建设配套的提供普遍服务的邮政设施。
适用语境与履行义务
-/
def check_4014c059d9c5_8 : Rule :=
  ⟨"建设城市新区、商业区、开发区、工矿区、住宅区或者对旧城区改造、村镇建设", "建设城市新区、商业区、开发区、工矿区、住宅区或者对旧城区改造、村镇建设", "", "同时规划和建设配套的提供普遍服务的邮政设施", .duty⟩
theorem rule_4014c059d9c5_8 (e : Evidence) :
    review check_4014c059d9c5_8 e = outcome check_4014c059d9c5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_8.context = .yes ∧ e.party check_4014c059d9c5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_8.action = .yes ∧ qualification check_4014c059d9c5_8 e = .yes :=
  review_iff check_4014c059d9c5_8 e
example : tests check_4014c059d9c5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十条（节选）　依法需要当面验视内件的，用户应当接受验视。
适用语境与履行义务
-/
def check_4014c059d9c5_20 : Rule :=
  ⟨"依法需要当面验视内件的", "用户", "", "接受验视", .duty⟩
theorem rule_4014c059d9c5_20 (e : Evidence) :
    review check_4014c059d9c5_20 e = outcome check_4014c059d9c5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_20.context = .yes ∧ e.party check_4014c059d9c5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_20.action = .yes ∧ qualification check_4014c059d9c5_20 e = .yes :=
  review_iff check_4014c059d9c5_20 e
example : tests check_4014c059d9c5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十五条（节选）　经自治区邮政管理部门核定的快递车辆应当喷涂快递标志。
适用语境与履行义务
-/
def check_4014c059d9c5_25 : Rule :=
  ⟨"经自治区邮政管理部门核定的快递车辆", "经自治区邮政管理部门核定的快递车辆", "", "喷涂快递标志", .duty⟩
theorem rule_4014c059d9c5_25 (e : Evidence) :
    review check_4014c059d9c5_25 e = outcome check_4014c059d9c5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_25.context = .yes ∧ e.party check_4014c059d9c5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_25.action = .yes ∧ qualification check_4014c059d9c5_25 e = .yes :=
  review_iff check_4014c059d9c5_25 e
example : tests check_4014c059d9c5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十六条（节选）　快递企业接受网络购物、电视购物和邮购等经营者委托提供快递服务的，应当与委托方签订安全保障协议，并报邮政管理部门备案。
适用语境与履行义务
-/
def check_4014c059d9c5_26 : Rule :=
  ⟨"快递企业接受网络购物、电视购物和邮购等经营者委托提供快递服务的", "快递企业接受网络购物、电视购物和邮购等经营者委托提供快递服务的", "", "与委托方签订安全保障协议，并报邮政管理部门备案", .duty⟩
theorem rule_4014c059d9c5_26 (e : Evidence) :
    review check_4014c059d9c5_26 e = outcome check_4014c059d9c5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_26.context = .yes ∧ e.party check_4014c059d9c5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_26.action = .yes ∧ qualification check_4014c059d9c5_26 e = .yes :=
  review_iff check_4014c059d9c5_26 e
example : tests check_4014c059d9c5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十四条（节选）　邮运车辆和快递车辆在揽收、投递快件时，有关部门和单位应当在其通行、停靠及进住宅区揽收、投递等方面提供便利。
适用语境与履行义务
-/
def check_4014c059d9c5_34 : Rule :=
  ⟨"邮运车辆和快递车辆在揽收、投递快件时", "有关部门和单位", "", "在其通行、停靠及进住宅区揽收、投递等方面提供便利", .duty⟩
theorem rule_4014c059d9c5_34 (e : Evidence) :
    review check_4014c059d9c5_34 e = outcome check_4014c059d9c5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_34.context = .yes ∧ e.party check_4014c059d9c5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_34.action = .yes ∧ qualification check_4014c059d9c5_34 e = .yes :=
  review_iff check_4014c059d9c5_34 e
example : tests check_4014c059d9c5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十六条（节选）　承运单位保管或者运输过程中，邮件、快件发生丢失、损毁、短少的，承运单位应当依法承担赔偿责任。
限定方式与履行义务
-/
def check_4014c059d9c5_36 : Rule :=
  ⟨"承运单位保管或者运输过程中，邮件、快件发生丢失、损毁、短少的", "承运单位", "依法", "承担赔偿责任", .duty⟩
theorem rule_4014c059d9c5_36 (e : Evidence) :
    review check_4014c059d9c5_36 e = outcome check_4014c059d9c5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_36.context = .yes ∧ e.party check_4014c059d9c5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_36.action = .yes ∧ qualification check_4014c059d9c5_36 e = .yes :=
  review_iff check_4014c059d9c5_36 e
example : tests check_4014c059d9c5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十五条（节选）　自治区邮政管理部门应当按照国家规定，指导本地区职业技能鉴定机构开展邮政业特有工种职业技能鉴定工作。
适用语境与履行义务
-/
def check_4014c059d9c5_45 : Rule :=
  ⟨"自治区邮政管理部门", "自治区邮政管理部门", "", "按照国家规定，指导本地区职业技能鉴定机构开展邮政业特有工种职业技能鉴定工作", .duty⟩
theorem rule_4014c059d9c5_45 (e : Evidence) :
    review check_4014c059d9c5_45 e = outcome check_4014c059d9c5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_4014c059d9c5_45.context = .yes ∧ e.party check_4014c059d9c5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4014c059d9c5_45.action = .yes ∧ qualification check_4014c059d9c5_45 e = .yes :=
  review_iff check_4014c059d9c5_45 e
example : tests check_4014c059d9c5_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第八条（节选）　对在长城保护中做出突出贡献的组织或者个人，长城所在地县级以上人民政府及其文物主管部门应当给予表彰奖励。
适用语境与履行义务
-/
def check_0653c7d0b8f3_8 : Rule :=
  ⟨"对在长城保护中做出突出贡献的组织或者个人", "长城所在地县级以上人民政府及其文物主管部门", "", "给予表彰奖励", .duty⟩
theorem rule_0653c7d0b8f3_8 (e : Evidence) :
    review check_0653c7d0b8f3_8 e = outcome check_0653c7d0b8f3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_8.context = .yes ∧ e.party check_0653c7d0b8f3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_8.action = .yes ∧ qualification check_0653c7d0b8f3_8 e = .yes :=
  review_iff check_0653c7d0b8f3_8 e
example : tests check_0653c7d0b8f3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十条（节选）　长城点段为省级行政区域边界的，长城所在地县级以上人民政府文物主管部门应当与毗邻省（区）县级以上人民政府文物主管部门建立健全联席会议制度，定期召开长城保护联席会议，开展联合执法巡查，协调解决长城保护工作中的重大问题。
适用语境与履行义务
-/
def check_0653c7d0b8f3_10 : Rule :=
  ⟨"长城点段为省级行政区域边界的", "长城所在地县级以上人民政府文物主管部门", "", "与毗邻省（区）县级以上人民政府文物主管部门建立健全联席会议制度，定期召开长城保护联席会议，开展联合执法巡查，协调解决长城保护工作中的重大问题", .duty⟩
theorem rule_0653c7d0b8f3_10 (e : Evidence) :
    review check_0653c7d0b8f3_10 e = outcome check_0653c7d0b8f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_10.context = .yes ∧ e.party check_0653c7d0b8f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_10.action = .yes ∧ qualification check_0653c7d0b8f3_10 e = .yes :=
  review_iff check_0653c7d0b8f3_10 e
example : tests check_0653c7d0b8f3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十一条（节选）　自治区人民政府应当依据国家长城保护总体规划制定并组织实施自治区长城保护规划。
适用语境与履行义务
-/
def check_0653c7d0b8f3_11 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "依据国家长城保护总体规划制定并组织实施自治区长城保护规划", .duty⟩
theorem rule_0653c7d0b8f3_11 (e : Evidence) :
    review check_0653c7d0b8f3_11 e = outcome check_0653c7d0b8f3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_11.context = .yes ∧ e.party check_0653c7d0b8f3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_11.action = .yes ∧ qualification check_0653c7d0b8f3_11 e = .yes :=
  review_iff check_0653c7d0b8f3_11 e
example : tests check_0653c7d0b8f3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十五条（节选）　自治区人民政府应当在长城沿线的交通路口和其他需要提示公众的地段设立长城保护标志。
适用语境与履行义务
-/
def check_0653c7d0b8f3_15 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "在长城沿线的交通路口和其他需要提示公众的地段设立长城保护标志", .duty⟩
theorem rule_0653c7d0b8f3_15 (e : Evidence) :
    review check_0653c7d0b8f3_15 e = outcome check_0653c7d0b8f3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_15.context = .yes ∧ e.party check_0653c7d0b8f3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_15.action = .yes ∧ qualification check_0653c7d0b8f3_15 e = .yes :=
  review_iff check_0653c7d0b8f3_15 e
example : tests check_0653c7d0b8f3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十八条（节选）　有长城点段分布的国家公园、自然保护区等自然保护地管理单位，应当配合县级以上人民政府文物主管部门和长城保护机构依法开展日常管护、执法巡查、保护修缮等工作。
适用语境与履行义务
-/
def check_0653c7d0b8f3_18 : Rule :=
  ⟨"有长城点段分布的国家公园、自然保护区等自然保护地管理单位", "有长城点段分布的国家公园、自然保护区等自然保护地管理单位", "", "配合县级以上人民政府文物主管部门和长城保护机构依法开展日常管护、执法巡查、保护修缮等工作", .duty⟩
theorem rule_0653c7d0b8f3_18 (e : Evidence) :
    review check_0653c7d0b8f3_18 e = outcome check_0653c7d0b8f3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_18.context = .yes ∧ e.party check_0653c7d0b8f3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_18.action = .yes ∧ qualification check_0653c7d0b8f3_18 e = .yes :=
  review_iff check_0653c7d0b8f3_18 e
example : tests check_0653c7d0b8f3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十七条（节选）　对已有的污染长城及其环境的设施，应当限期治理。
适用语境与履行义务
-/
def check_0653c7d0b8f3_27 : Rule :=
  ⟨"对已有的污染长城及其环境的设施", "对已有的污染长城及其环境的设施", "", "限期治理", .duty⟩
theorem rule_0653c7d0b8f3_27 (e : Evidence) :
    review check_0653c7d0b8f3_27 e = outcome check_0653c7d0b8f3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_27.context = .yes ∧ e.party check_0653c7d0b8f3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_27.action = .yes ∧ qualification check_0653c7d0b8f3_27 e = .yes :=
  review_iff check_0653c7d0b8f3_27 e
example : tests check_0653c7d0b8f3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十八条（节选）　建设长城国家文化公园，应当加强各类文化公园资源整合，根据文物和文化资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况，重点建设管控保护、主题展示、文旅融合、传统利用等主体功能区,系统保护和展示长城文化和古迹遗产，创新运营模式，推动融合发展，促进长城文化保护利用。
适用语境与履行义务
-/
def check_0653c7d0b8f3_28 : Rule :=
  ⟨"建设长城国家文化公园", "建设长城国家文化公园", "", "加强各类文化公园资源整合，根据文物和文化资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况，重点建设管控保护、主题展示、文旅融合、传统利用等主体功能区,系统保护和展示长城文化和古迹遗产，创新运营模式，推动融合发展，促进长城文化保护利用", .duty⟩
theorem rule_0653c7d0b8f3_28 (e : Evidence) :
    review check_0653c7d0b8f3_28 e = outcome check_0653c7d0b8f3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_28.context = .yes ∧ e.party check_0653c7d0b8f3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_28.action = .yes ∧ qualification check_0653c7d0b8f3_28 e = .yes :=
  review_iff check_0653c7d0b8f3_28 e
example : tests check_0653c7d0b8f3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十九条（节选）　长城点段辟为参观游览区前，长城所在地县级以上人民政府应当组织开展长城点段保存现状、开放可行性、可承载的利用类型以及强度等专项评估，制定参观游览区管理规定。
适用语境与履行义务
-/
def check_0653c7d0b8f3_29 : Rule :=
  ⟨"长城点段辟为参观游览区前", "长城所在地县级以上人民政府", "", "组织开展长城点段保存现状、开放可行性、可承载的利用类型以及强度等专项评估，制定参观游览区管理规定", .duty⟩
theorem rule_0653c7d0b8f3_29 (e : Evidence) :
    review check_0653c7d0b8f3_29 e = outcome check_0653c7d0b8f3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_29.context = .yes ∧ e.party check_0653c7d0b8f3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_29.action = .yes ∧ qualification check_0653c7d0b8f3_29 e = .yes :=
  review_iff check_0653c7d0b8f3_29 e
example : tests check_0653c7d0b8f3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十三条（节选）　经预防保护区所在地区县级以上人民政府有关行政管理部门批准，可以对预防保护区内林草植被进行抚育、复壮、补植等提高保护区生态功能的活动。
适用语境与选择办理
-/
def check_e821804081ee_13 : Rule :=
  ⟨"经预防保护区所在地区县级以上人民政府有关行政管理部门批准", "经预防保护区所在地区县级以上人民政府有关行政管理部门批准", "", "对预防保护区内林草植被进行抚育、复壮、补植等提高保护区生态功能的活动", .choice⟩
theorem rule_e821804081ee_13 (e : Evidence) :
    review check_e821804081ee_13 e = outcome check_e821804081ee_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e821804081ee_13.context = .yes ∧ e.party check_e821804081ee_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e821804081ee_13.action = .yes ∧ qualification check_e821804081ee_13 e = .yes :=
  review_iff check_e821804081ee_13 e
example : tests check_e821804081ee_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十四条（节选）　治理沙化土地以植树造林为主要措施的，县级以上人民政府应当鼓励和支持营造经济林，发展生态经济型林业。
适用语境与履行义务
-/
def check_e821804081ee_24 : Rule :=
  ⟨"治理沙化土地以植树造林为主要措施的", "县级以上人民政府", "", "鼓励和支持营造经济林，发展生态经济型林业", .duty⟩
theorem rule_e821804081ee_24 (e : Evidence) :
    review check_e821804081ee_24 e = outcome check_e821804081ee_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e821804081ee_24.context = .yes ∧ e.party check_e821804081ee_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e821804081ee_24.action = .yes ∧ qualification check_e821804081ee_24 e = .yes :=
  review_iff check_e821804081ee_24 e
example : tests check_e821804081ee_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十七条（节选）　自治区人民政府应当对节水灌溉、沙地旱作农业、沙区能源、沙生经济作物等方面的科学研究与技术推广给予资金补助、依法减免税费等优惠。
适用语境与履行义务
-/
def check_e821804081ee_37 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "对节水灌溉、沙地旱作农业、沙区能源、沙生经济作物等方面的科学研究与技术推广给予资金补助、依法减免税费等优惠", .duty⟩
theorem rule_e821804081ee_37 (e : Evidence) :
    review check_e821804081ee_37 e = outcome check_e821804081ee_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e821804081ee_37.context = .yes ∧ e.party check_e821804081ee_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e821804081ee_37.action = .yes ∧ qualification check_e821804081ee_37 e = .yes :=
  review_iff check_e821804081ee_37 e
example : tests check_e821804081ee_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在地震工作主管部门的指导下，组织村（居）民委员会开展宣传教育、防震避震、自救互救等防震减灾工作。
适用语境与履行义务
-/
def check_32d46db29ecb_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "在地震工作主管部门的指导下，组织村（居）民委员会开展宣传教育、防震避震、自救互救等防震减灾工作", .duty⟩
theorem rule_32d46db29ecb_5 (e : Evidence) :
    review check_32d46db29ecb_5 e = outcome check_32d46db29ecb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_5.context = .yes ∧ e.party check_32d46db29ecb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_5.action = .yes ∧ qualification check_32d46db29ecb_5 e = .yes :=
  review_iff check_32d46db29ecb_5 e
example : tests check_32d46db29ecb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第八条（节选）　自治区地震工作主管部门应当对专用地震监测台网、强震动监测设施的建设给予指导。
适用语境与履行义务
-/
def check_32d46db29ecb_8 : Rule :=
  ⟨"自治区地震工作主管部门", "自治区地震工作主管部门", "", "对专用地震监测台网、强震动监测设施的建设给予指导", .duty⟩
theorem rule_32d46db29ecb_8 (e : Evidence) :
    review check_32d46db29ecb_8 e = outcome check_32d46db29ecb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_8.context = .yes ∧ e.party check_32d46db29ecb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_8.action = .yes ∧ qualification check_32d46db29ecb_8 e = .yes :=
  review_iff check_32d46db29ecb_8 e
example : tests check_32d46db29ecb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十三条（节选）　发生地震谣传、误传事件时，地震工作主管部门应当立即采取有效措施予以澄清。
限定方式与履行义务
-/
def check_32d46db29ecb_13 : Rule :=
  ⟨"发生地震谣传、误传事件时", "地震工作主管部门", "立即", "采取有效措施予以澄清", .duty⟩
theorem rule_32d46db29ecb_13 (e : Evidence) :
    review check_32d46db29ecb_13 e = outcome check_32d46db29ecb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_13.context = .yes ∧ e.party check_32d46db29ecb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_13.action = .yes ∧ qualification check_32d46db29ecb_13 e = .yes :=
  review_iff check_32d46db29ecb_13 e
example : tests check_32d46db29ecb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十五条（节选）　建设工程在设计、施工前，地震工作主管部门应当为建设单位提供抗震设防要求。
适用语境与履行义务
-/
def check_32d46db29ecb_15 : Rule :=
  ⟨"建设工程在设计、施工前", "地震工作主管部门", "", "为建设单位提供抗震设防要求", .duty⟩
theorem rule_32d46db29ecb_15 (e : Evidence) :
    review check_32d46db29ecb_15 e = outcome check_32d46db29ecb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_15.context = .yes ∧ e.party check_32d46db29ecb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_15.action = .yes ∧ qualification check_32d46db29ecb_15 e = .yes :=
  review_iff check_32d46db29ecb_15 e
example : tests check_32d46db29ecb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十条（节选）　住房城乡建设等主管部门，应当推广应用减隔震技术和新型抗震建筑材料，加强减隔震技术应用的指导、技术服务和政策扶持。
适用语境与履行义务
-/
def check_32d46db29ecb_20 : Rule :=
  ⟨"住房城乡建设等主管部门", "住房城乡建设等主管部门", "", "推广应用减隔震技术和新型抗震建筑材料，加强减隔震技术应用的指导、技术服务和政策扶持", .duty⟩
theorem rule_32d46db29ecb_20 (e : Evidence) :
    review check_32d46db29ecb_20 e = outcome check_32d46db29ecb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_20.context = .yes ∧ e.party check_32d46db29ecb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_20.action = .yes ∧ qualification check_32d46db29ecb_20 e = .yes :=
  review_iff check_32d46db29ecb_20 e
example : tests check_32d46db29ecb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十四条（节选）　地震灾区乡（镇）人民政府、街道办事处、村（居）民委员会和企业、事业单位，应当组织本辖区居民开展自救、互救。
适用语境与履行义务
-/
def check_32d46db29ecb_34 : Rule :=
  ⟨"地震灾区乡（镇）人民政府、街道办事处、村（居）民委员会和企业、事业单位", "地震灾区乡（镇）人民政府、街道办事处、村（居）民委员会和企业、事业单位", "", "组织本辖区居民开展自救、互救", .duty⟩
theorem rule_32d46db29ecb_34 (e : Evidence) :
    review check_32d46db29ecb_34 e = outcome check_32d46db29ecb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_34.context = .yes ∧ e.party check_32d46db29ecb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_34.action = .yes ∧ qualification check_32d46db29ecb_34 e = .yes :=
  review_iff check_32d46db29ecb_34 e
example : tests check_32d46db29ecb_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十八条（节选）　地震灾害发生后，自治区人民政府应当根据震害情况和重新确定的抗震设防要求，组织编制地震灾后的恢复重建规划。
适用语境与履行义务
-/
def check_32d46db29ecb_38 : Rule :=
  ⟨"地震灾害发生后", "自治区人民政府", "", "根据震害情况和重新确定的抗震设防要求，组织编制地震灾后的恢复重建规划", .duty⟩
theorem rule_32d46db29ecb_38 (e : Evidence) :
    review check_32d46db29ecb_38 e = outcome check_32d46db29ecb_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_38.context = .yes ∧ e.party check_32d46db29ecb_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_38.action = .yes ∧ qualification check_32d46db29ecb_38 e = .yes :=
  review_iff check_32d46db29ecb_38 e
example : tests check_32d46db29ecb_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第七条（节选）　广播、电视、报刊、新闻网站等新闻媒体单位，应当宣传非物质文化遗产保护、保存工作，普及非物质文化遗产相关知识。
适用语境与履行义务
-/
def check_a37e4e8b3cfc_7 : Rule :=
  ⟨"广播、电视、报刊、新闻网站等新闻媒体单位", "广播、电视、报刊、新闻网站等新闻媒体单位", "", "宣传非物质文化遗产保护、保存工作，普及非物质文化遗产相关知识", .duty⟩
theorem rule_a37e4e8b3cfc_7 (e : Evidence) :
    review check_a37e4e8b3cfc_7 e = outcome check_a37e4e8b3cfc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a37e4e8b3cfc_7.context = .yes ∧ e.party check_a37e4e8b3cfc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a37e4e8b3cfc_7.action = .yes ∧ qualification check_a37e4e8b3cfc_7 e = .yes :=
  review_iff check_a37e4e8b3cfc_7 e
example : tests check_a37e4e8b3cfc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第九条（节选）　对在非物质文化遗产保护、保存工作中做出显著贡献的组织和个人，县级以上人民政府应当按照规定予以表彰、奖励。
适用语境与履行义务
-/
def check_a37e4e8b3cfc_9 : Rule :=
  ⟨"对在非物质文化遗产保护、保存工作中做出显著贡献的组织和个人", "县级以上人民政府", "", "按照规定予以表彰、奖励", .duty⟩
theorem rule_a37e4e8b3cfc_9 (e : Evidence) :
    review check_a37e4e8b3cfc_9 e = outcome check_a37e4e8b3cfc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a37e4e8b3cfc_9.context = .yes ∧ e.party check_a37e4e8b3cfc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a37e4e8b3cfc_9.action = .yes ∧ qualification check_a37e4e8b3cfc_9 e = .yes :=
  review_iff check_a37e4e8b3cfc_9 e
example : tests check_a37e4e8b3cfc_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十七条（节选）　自治区人民政府文化和旅游主管部门应当制定并组织实施非物质文化遗产代表性项目保护规划。
适用语境与履行义务
-/
def check_a37e4e8b3cfc_37 : Rule :=
  ⟨"自治区人民政府文化和旅游主管部门", "自治区人民政府文化和旅游主管部门", "", "制定并组织实施非物质文化遗产代表性项目保护规划", .duty⟩
theorem rule_a37e4e8b3cfc_37 (e : Evidence) :
    review check_a37e4e8b3cfc_37 e = outcome check_a37e4e8b3cfc_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a37e4e8b3cfc_37.context = .yes ∧ e.party check_a37e4e8b3cfc_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a37e4e8b3cfc_37.action = .yes ∧ qualification check_a37e4e8b3cfc_37 e = .yes :=
  review_iff check_a37e4e8b3cfc_37 e
example : tests check_a37e4e8b3cfc_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三条（节选）　预算审查监督应当坚持依法实施、公开透明、全面规范、注重实效的原则。
适用语境与履行义务
-/
def check_8df3b1e7bbc7_3 : Rule :=
  ⟨"预算审查监督", "预算审查监督", "", "坚持依法实施、公开透明、全面规范、注重实效的原则", .duty⟩
theorem rule_8df3b1e7bbc7_3 (e : Evidence) :
    review check_8df3b1e7bbc7_3 e = outcome check_8df3b1e7bbc7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df3b1e7bbc7_3.context = .yes ∧ e.party check_8df3b1e7bbc7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df3b1e7bbc7_3.action = .yes ∧ qualification check_8df3b1e7bbc7_3 e = .yes :=
  review_iff check_8df3b1e7bbc7_3 e
example : tests check_8df3b1e7bbc7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十四条（节选）　预算草案初步方案应当包括一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算的收入预算表、支出预算表和收支平衡表。
适用语境与履行义务
-/
def check_8df3b1e7bbc7_14 : Rule :=
  ⟨"预算草案初步方案", "预算草案初步方案", "", "包括一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算的收入预算表、支出预算表和收支平衡表", .duty⟩
theorem rule_8df3b1e7bbc7_14 (e : Evidence) :
    review check_8df3b1e7bbc7_14 e = outcome check_8df3b1e7bbc7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df3b1e7bbc7_14.context = .yes ∧ e.party check_8df3b1e7bbc7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df3b1e7bbc7_14.action = .yes ∧ qualification check_8df3b1e7bbc7_14 e = .yes :=
  review_iff check_8df3b1e7bbc7_14 e
example : tests check_8df3b1e7bbc7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十七条（节选）　县级以上各级人民政府在预算执行中，确需对预算进行调整的，应当编制预算调整方案，列明调整预算的原因、项目、数额、措施及有关说明，提请本级人大常委会审查和批准。
适用语境与履行义务
-/
def check_8df3b1e7bbc7_27 : Rule :=
  ⟨"县级以上各级人民政府在预算执行中，确需对预算进行调整的", "县级以上各级人民政府在预算执行中，确需对预算进行调整的", "", "编制预算调整方案，列明调整预算的原因、项目、数额、措施及有关说明，提请本级人大常委会审查和批准", .duty⟩
theorem rule_8df3b1e7bbc7_27 (e : Evidence) :
    review check_8df3b1e7bbc7_27 e = outcome check_8df3b1e7bbc7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df3b1e7bbc7_27.context = .yes ∧ e.party check_8df3b1e7bbc7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df3b1e7bbc7_27.action = .yes ∧ qualification check_8df3b1e7bbc7_27 e = .yes :=
  review_iff check_8df3b1e7bbc7_27 e
example : tests check_8df3b1e7bbc7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第五条（节选）　机关、团体、企业事业单位、乡镇、街道办事处、村（居）民委员会应当配合卫生行政主管部门开展预防接种的组织、宣传、教育工作。
适用语境与履行义务
-/
def check_e7c441122edf_5 : Rule :=
  ⟨"机关、团体、企业事业单位、乡镇、街道办事处、村（居）民委员会", "机关、团体、企业事业单位、乡镇、街道办事处、村（居）民委员会", "", "配合卫生行政主管部门开展预防接种的组织、宣传、教育工作", .duty⟩
theorem rule_e7c441122edf_5 (e : Evidence) :
    review check_e7c441122edf_5 e = outcome check_e7c441122edf_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_5.context = .yes ∧ e.party check_e7c441122edf_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_5.action = .yes ∧ qualification check_e7c441122edf_5 e = .yes :=
  review_iff check_e7c441122edf_5 e
example : tests check_e7c441122edf_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第六条（节选）　对在预防接种工作中做出显著成绩的单位和个人，县级以上人民政府和有关部门应当给予表彰、奖励。
适用语境与履行义务
-/
def check_e7c441122edf_6 : Rule :=
  ⟨"对在预防接种工作中做出显著成绩的单位和个人", "县级以上人民政府和有关部门", "", "给予表彰、奖励", .duty⟩
theorem rule_e7c441122edf_6 (e : Evidence) :
    review check_e7c441122edf_6 e = outcome check_e7c441122edf_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_6.context = .yes ∧ e.party check_e7c441122edf_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_6.action = .yes ∧ qualification check_e7c441122edf_6 e = .yes :=
  review_iff check_e7c441122edf_6 e
example : tests check_e7c441122edf_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十二条（节选）　食品小摊点应当张挂备案卡、健康证明等证件。
适用语境与履行义务
-/
def check_a1ca83c44c25_12 : Rule :=
  ⟨"食品小摊点", "食品小摊点", "", "张挂备案卡、健康证明等证件", .duty⟩
theorem rule_a1ca83c44c25_12 (e : Evidence) :
    review check_a1ca83c44c25_12 e = outcome check_a1ca83c44c25_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1ca83c44c25_12.context = .yes ∧ e.party check_a1ca83c44c25_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1ca83c44c25_12.action = .yes ∧ qualification check_a1ca83c44c25_12 e = .yes :=
  review_iff check_a1ca83c44c25_12 e
example : tests check_a1ca83c44c25_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十四条（节选）　食品小作坊不得生产登记证载明的品种范围之外的食品。
适用语境与禁止行为
-/
def check_a1ca83c44c25_14 : Rule :=
  ⟨"食品小作坊", "食品小作坊", "", "生产登记证载明的品种范围之外的食品", .ban⟩
theorem rule_a1ca83c44c25_14 (e : Evidence) :
    review check_a1ca83c44c25_14 e = outcome check_a1ca83c44c25_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1ca83c44c25_14.context = .yes ∧ e.party check_a1ca83c44c25_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1ca83c44c25_14.action = .yes ∧ qualification check_a1ca83c44c25_14 e = .yes :=
  review_iff check_a1ca83c44c25_14 e
example : tests check_a1ca83c44c25_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十二条（节选）　食品小作坊、小经营店和食品小摊点应当如实记录购进食品、食品原料、食品添加剂和食品相关产品的名称、规格、数量、生产批号或者生产日期、保质期、供货者名称及联系方式、进货日期等内容。
适用语境与履行义务
-/
def check_a1ca83c44c25_22 : Rule :=
  ⟨"食品小作坊、小经营店和食品小摊点", "食品小作坊、小经营店和食品小摊点", "", "如实记录购进食品、食品原料、食品添加剂和食品相关产品的名称、规格、数量、生产批号或者生产日期、保质期、供货者名称及联系方式、进货日期等内容", .duty⟩
theorem rule_a1ca83c44c25_22 (e : Evidence) :
    review check_a1ca83c44c25_22 e = outcome check_a1ca83c44c25_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1ca83c44c25_22.context = .yes ∧ e.party check_a1ca83c44c25_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1ca83c44c25_22.action = .yes ∧ qualification check_a1ca83c44c25_22 e = .yes :=
  review_iff check_a1ca83c44c25_22 e
example : tests check_a1ca83c44c25_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
