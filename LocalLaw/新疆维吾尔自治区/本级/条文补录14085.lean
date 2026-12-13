import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十七条（节选）　有下列情形之一的，不得新建、扩建、改建地下水取水工程：（一）不符合地下水资源保护利用和污染防治规划；（二）地下水开采达到或者超过年度计划可采总量控制指标；（三）因地下水开采可能引起地面沉降等严重地质灾害；（四）可能造成地下水资源污染；（五）供水管网覆盖范围内自来水供水可以满足需要；（六）利用地表水供水且可以满足用水需要；（七）可能对生态系统产生影响。
择一事由和适用性核对
-/
def check_3eeed51b503f_17 : Rule :=
  ⟨"有下列情形之一的，不得新建、扩建、改建地下水取水工程：", .trigger, "不符合地下水资源保护利用和污染防治规划", "地下水开采达到或者超过年度计划可采总量控制指标", ["因地下水开采可能引起地面沉降等严重地质灾害",
   "可能造成地下水资源污染",
   "供水管网覆盖范围内自来水供水可以满足需要",
   "利用地表水供水且可以满足用水需要",
   "可能对生态系统产生影响"]⟩
theorem rule_3eeed51b503f_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3eeed51b503f_17 s xs = hit check_3eeed51b503f_17.mode ↔
      s = .yes ∧ xs.length = count check_3eeed51b503f_17 ∧ witness check_3eeed51b503f_17.mode ∈ xs :=
  hit_iff check_3eeed51b503f_17 s xs
example : tests check_3eeed51b503f_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十八条（节选）　热用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：（一）擅自连接、隔断、改动、增减供热管线、供热设施；（二）擅自安装换热装置、放水阀、管道泵等影响供热系统正常运行的设备；（三）擅自开启、调节、移动、拆除、破坏供热阀门及铅封、计量器具；（四）擅自排放和取用供热设施内的热水；（五）擅自扩大供热面积或者擅自加装散热器、擅自改变用热系统；（六）阻碍供热单位对供热设施进行维修、养护、更新、改造；（七）其他影响供热设施正常运行和供热安全的行为。
逐项禁止与行为发生核对
-/
def check_ce80f8961a30_28 : Rule :=
  ⟨"热用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：", .ban, "擅自连接、隔断、改动、增减供热管线、供热设施", "擅自安装换热装置、放水阀、管道泵等影响供热系统正常运行的设备", ["擅自开启、调节、移动、拆除、破坏供热阀门及铅封、计量器具",
   "擅自排放和取用供热设施内的热水",
   "擅自扩大供热面积或者擅自加装散热器、擅自改变用热系统",
   "阻碍供热单位对供热设施进行维修、养护、更新、改造",
   "其他影响供热设施正常运行和供热安全的行为"]⟩
theorem rule_ce80f8961a30_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ce80f8961a30_28 s xs = hit check_ce80f8961a30_28.mode ↔
      s = .yes ∧ xs.length = count check_ce80f8961a30_28 ∧ witness check_ce80f8961a30_28.mode ∈ xs :=
  hit_iff check_ce80f8961a30_28 s xs
example : tests check_ce80f8961a30_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十条（节选）　农民专业合作社有下列情形之一的，三年内不得列入财政补助范围：（一）从事与章程规定无关的活动；（二）弄虚作假套取财政扶持项目资金或者改变资金用途的；（三）被登记机关列入经营异常名录的；（四）生产销售的产品存在严重质量问题，或者制假售假的；（五）有严重失信记录的；（六）未进行会计核算、未建立成员账户的；（七）其他违反法律、法规的情形。
择一事由和适用性核对
-/
def check_1bb28c7ffae0_20 : Rule :=
  ⟨"农民专业合作社有下列情形之一的，三年内不得列入财政补助范围：", .trigger, "从事与章程规定无关的活动", "弄虚作假套取财政扶持项目资金或者改变资金用途的", ["被登记机关列入经营异常名录的",
   "生产销售的产品存在严重质量问题，或者制假售假的",
   "有严重失信记录的",
   "未进行会计核算、未建立成员账户的",
   "其他违反法律、法规的情形"]⟩
theorem rule_1bb28c7ffae0_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1bb28c7ffae0_20 s xs = hit check_1bb28c7ffae0_20.mode ↔
      s = .yes ∧ xs.length = count check_1bb28c7ffae0_20 ∧ witness check_1bb28c7ffae0_20.mode ∈ xs :=
  hit_iff check_1bb28c7ffae0_20 s xs
example : tests check_1bb28c7ffae0_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十六条（节选）　机动车行驶中遇有下列情形之一的，最高行驶速度不得超过每小时30公里，其中拖拉机、电瓶车、轮式专用机械车不得超过每小时15公里：（一）进出非机动车道，通过铁路道口、急弯路、窄路、窄桥时；（二）掉头、转弯、下陡坡时；（三）遇雾、雨、雪、沙尘、冰雹，能见度在50米以内时；（四）在冰雪、泥泞的道路上行驶时；（五）牵引发生故障的机动车时。
择一事由和适用性核对
-/
def check_bed1f4886268_36 : Rule :=
  ⟨"机动车行驶中遇有下列情形之一的，最高行驶速度不得超过每小时30公里，其中拖拉机、电瓶车、轮式专用机械车不得超过每小时15公里：", .trigger, "进出非机动车道，通过铁路道口、急弯路、窄路、窄桥时", "掉头、转弯、下陡坡时", ["遇雾、雨、雪、沙尘、冰雹，能见度在50米以内时",
   "在冰雪、泥泞的道路上行驶时",
   "牵引发生故障的机动车时"]⟩
theorem rule_bed1f4886268_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bed1f4886268_36 s xs = hit check_bed1f4886268_36.mode ↔
      s = .yes ∧ xs.length = count check_bed1f4886268_36 ∧ witness check_bed1f4886268_36.mode ∈ xs :=
  hit_iff check_bed1f4886268_36 s xs
example : tests check_bed1f4886268_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第七条（节选）　妇女联合会应当履行下列职责：（一）推动居民委员会、村民委员会依托城乡社区公共服务设施，设立村（社区）家长学校等家庭教育指导服务站点；（二）依托村（社区）家长学校、妇女儿童活动中心等持续推动家庭家教家风建设；（三）组织开展家庭教育实践活动，宣传普及家庭教育知识，面向城乡家庭提供公益性家庭教育指导服务；（四）其他应当承担的家庭教育工作日常事务。
逐项履行和适用性核对
-/
def check_fc88c3d63b66_7 : Rule :=
  ⟨"妇女联合会应当履行下列职责：", .joint, "推动居民委员会、村民委员会依托城乡社区公共服务设施，设立村（社区）家长学校等家庭教育指导服务站点", "依托村（社区）家长学校、妇女儿童活动中心等持续推动家庭家教家风建设", ["组织开展家庭教育实践活动，宣传普及家庭教育知识，面向城乡家庭提供公益性家庭教育指导服务",
   "其他应当承担的家庭教育工作日常事务"]⟩
theorem rule_fc88c3d63b66_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fc88c3d63b66_7 s xs = hit check_fc88c3d63b66_7.mode ↔
      s = .yes ∧ xs.length = count check_fc88c3d63b66_7 ∧ witness check_fc88c3d63b66_7.mode ∈ xs :=
  hit_iff check_fc88c3d63b66_7 s xs
example : tests check_fc88c3d63b66_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十八条（节选）　有下列情形之一的，不列入参加选举的村民名单：（一）无民事行为能力人，限制民事行为能力人无法行使选举权和被选举权的；（二）本人书面表示不参加选举的；（三）登记期间不在本村居住，村民选举委员会无法与本人取得联系的。
择一事由和适用性核对
-/
def check_dbf913d3f972_18 : Rule :=
  ⟨"有下列情形之一的，不列入参加选举的村民名单：", .trigger, "无民事行为能力人，限制民事行为能力人无法行使选举权和被选举权的", "本人书面表示不参加选举的", ["登记期间不在本村居住，村民选举委员会无法与本人取得联系的"]⟩
theorem rule_dbf913d3f972_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_dbf913d3f972_18 s xs = hit check_dbf913d3f972_18.mode ↔
      s = .yes ∧ xs.length = count check_dbf913d3f972_18 ∧ witness check_dbf913d3f972_18.mode ∈ xs :=
  hit_iff check_dbf913d3f972_18 s xs
example : tests check_dbf913d3f972_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十六条（节选）　粮食经营者从事政策性粮食经营活动，应当严格遵守国家和自治区有关规定，不得有下列行为：（一）擅自动用政策性粮食或者以政策性粮食为债务担保或者清偿债务；（二）虚报、瞒报粮食收储数量；（三）通过以陈顶新、以次充好、低收高转、虚假购销、虚假轮换、违规倒卖等方式，套取粮食价差、财政补贴，骗取信贷资金；（四）利用政策性粮食进行除政府委托的政策性任务以外的其他商业经营；（五）在政策性粮食出库时掺杂使假、以次充好、调换标的物，拒不执行出库指令或者阻挠出库；（六）其他违反国家和自治区政策性粮食经营管理规定的行为。
逐项禁止与行为发生核对
-/
def check_66cf3fe83bc4_36 : Rule :=
  ⟨"粮食经营者从事政策性粮食经营活动，应当严格遵守国家和自治区有关规定，不得有下列行为：", .ban, "擅自动用政策性粮食或者以政策性粮食为债务担保或者清偿债务", "虚报、瞒报粮食收储数量", ["通过以陈顶新、以次充好、低收高转、虚假购销、虚假轮换、违规倒卖等方式，套取粮食价差、财政补贴，骗取信贷资金",
   "利用政策性粮食进行除政府委托的政策性任务以外的其他商业经营",
   "在政策性粮食出库时掺杂使假、以次充好、调换标的物，拒不执行出库指令或者阻挠出库",
   "其他违反国家和自治区政策性粮食经营管理规定的行为"]⟩
theorem rule_66cf3fe83bc4_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_66cf3fe83bc4_36 s xs = hit check_66cf3fe83bc4_36.mode ↔
      s = .yes ∧ xs.length = count check_66cf3fe83bc4_36 ∧ witness check_66cf3fe83bc4_36.mode ∈ xs :=
  hit_iff check_66cf3fe83bc4_36 s xs
example : tests check_66cf3fe83bc4_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十六条（节选）　生成式人工智能服务提供者应当依法履行以下义务：（一）依法承担网络信息内容生产者责任，履行网络信息安全义务；（二）对生成式人工智能服务使用者的输入信息和使用记录履行保护义务；（三）按照相关规定，对文本、图片、音频、视频等生成内容进行标识；（四）发现违法内容的，及时采取停止生成、停止传输、消除等处置措施，并向网信等有关部门报告；（五）法律、法规、规章规定的其他义务。
逐项履行和适用性核对
-/
def check_d5b18d4c8fee_26 : Rule :=
  ⟨"生成式人工智能服务提供者应当依法履行以下义务：", .joint, "依法承担网络信息内容生产者责任，履行网络信息安全义务", "对生成式人工智能服务使用者的输入信息和使用记录履行保护义务", ["按照相关规定，对文本、图片、音频、视频等生成内容进行标识",
   "发现违法内容的，及时采取停止生成、停止传输、消除等处置措施，并向网信等有关部门报告",
   "法律、法规、规章规定的其他义务"]⟩
theorem rule_d5b18d4c8fee_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d5b18d4c8fee_26 s xs = hit check_d5b18d4c8fee_26.mode ↔
      s = .yes ∧ xs.length = count check_d5b18d4c8fee_26 ∧ witness check_d5b18d4c8fee_26.mode ∈ xs :=
  hit_iff check_d5b18d4c8fee_26 s xs
example : tests check_d5b18d4c8fee_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
