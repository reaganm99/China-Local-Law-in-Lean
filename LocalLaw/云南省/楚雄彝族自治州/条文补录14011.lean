import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第四条（节选）　州、县（市）人民政府应当加强对乡村清洁工作的领导，将乡村清洁纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算，主要职责是：（一）制定推进乡村清洁的政策措施；（二）制定乡村清洁基础设施建设规划和年度计划；（三）统筹建设垃圾无害化处置和污水处理设施；（四）扶持乡村清洁基础设施建设；（五）鼓励、支持社会投资主体参与乡村清洁基础设施的建设、运营管理和资源化利用；（六）鼓励创新乡村清洁管理机制，推广使用垃圾、污水处理新技术；（七）对乡村清洁工作进行监督管理和检查考核；（八）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_d0d36481cb91_4 : Rule :=
  ⟨"州、县（市）人民政府应当加强对乡村清洁工作的领导，将乡村清洁纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算，主要职责是：", .role, ["制定推进乡村清洁的政策措施", "制定乡村清洁基础设施建设规划和年度计划", "统筹建设垃圾无害化处置和污水处理设施", "扶持乡村清洁基础设施建设", "鼓励、支持社会投资主体参与乡村清洁基础设施的建设、运营管理和资源化利用", "鼓励创新乡村清洁管理机制，推广使用垃圾、污水处理新技术", "对乡村清洁工作进行监督管理和检查考核", "其他有关乡村清洁的事项"]⟩
theorem rule_d0d36481cb91_4 (e : Evidence) :
    confirmed check_d0d36481cb91_4 e = true ↔ e.sameCase = true ∧ e.common check_d0d36481cb91_4.head = .yes ∧
      (∃ s ∈ check_d0d36481cb91_4.items, matched check_d0d36481cb91_4 e s = true) ∧
      (requiresAll check_d0d36481cb91_4.mode = true → ∀ s ∈ check_d0d36481cb91_4.items, accounted check_d0d36481cb91_4 e s = true) :=
  confirmed_iff check_d0d36481cb91_4 e
set_option maxRecDepth 4096 in
example : tests check_d0d36481cb91_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第六条（节选）　乡（镇）人民政府具体组织实施本行政区域内的乡村清洁工作，履行下列职责：（一）制定和组织实施乡村清洁工作计划；（二）建立落实乡村清洁巡查、监督和举报等制度；（三）组织实施乡村清洁基础设施建设，并进行维护和管理；（四）组织开展垃圾清扫、分类收集、转运和处理；（五）逐步建设污水管网和处理设施，推进乡村污水处理；（六）督促村（居）民委员会、村（居）民小组和有关单位履行乡村清洁工作职责；（七）对乡村清洁资金收支情况进行监督；（八）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_d0d36481cb91_6 : Rule :=
  ⟨"乡（镇）人民政府具体组织实施本行政区域内的乡村清洁工作，履行下列职责：", .role, ["制定和组织实施乡村清洁工作计划", "建立落实乡村清洁巡查、监督和举报等制度", "组织实施乡村清洁基础设施建设，并进行维护和管理", "组织开展垃圾清扫、分类收集、转运和处理", "逐步建设污水管网和处理设施，推进乡村污水处理", "督促村（居）民委员会、村（居）民小组和有关单位履行乡村清洁工作职责", "对乡村清洁资金收支情况进行监督", "其他有关乡村清洁的事项"]⟩
theorem rule_d0d36481cb91_6 (e : Evidence) :
    confirmed check_d0d36481cb91_6 e = true ↔ e.sameCase = true ∧ e.common check_d0d36481cb91_6.head = .yes ∧
      (∃ s ∈ check_d0d36481cb91_6.items, matched check_d0d36481cb91_6 e s = true) ∧
      (requiresAll check_d0d36481cb91_6.mode = true → ∀ s ∈ check_d0d36481cb91_6.items, accounted check_d0d36481cb91_6 e s = true) :=
  confirmed_iff check_d0d36481cb91_6 e
set_option maxRecDepth 4096 in
example : tests check_d0d36481cb91_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第七条（节选）　村（居）民委员会、村（居）民小组负责辖区范围内的乡村清洁工作，履行下列职责：（一）通过村规民约（居民公约）等形式，建立和落实卫生保洁、门前三包、公益性清扫、经费收支管理等制度；（二）负责公共场所清扫和公厕等清洁设施的日常管理；（三）对村庄垃圾进行分类收集、清运和处理；（四）落实村庄污水处理的相关要求；（五）组织开展乡村清洁公益活动；（六）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_d0d36481cb91_7 : Rule :=
  ⟨"村（居）民委员会、村（居）民小组负责辖区范围内的乡村清洁工作，履行下列职责：", .role, ["通过村规民约（居民公约）等形式，建立和落实卫生保洁、门前三包、公益性清扫、经费收支管理等制度", "负责公共场所清扫和公厕等清洁设施的日常管理", "对村庄垃圾进行分类收集、清运和处理", "落实村庄污水处理的相关要求", "组织开展乡村清洁公益活动", "其他有关乡村清洁的事项"]⟩
theorem rule_d0d36481cb91_7 (e : Evidence) :
    confirmed check_d0d36481cb91_7 e = true ↔ e.sameCase = true ∧ e.common check_d0d36481cb91_7.head = .yes ∧
      (∃ s ∈ check_d0d36481cb91_7.items, matched check_d0d36481cb91_7 e s = true) ∧
      (requiresAll check_d0d36481cb91_7.mode = true → ∀ s ∈ check_d0d36481cb91_7.items, accounted check_d0d36481cb91_7 e s = true) :=
  confirmed_iff check_d0d36481cb91_7 e
set_option maxRecDepth 4096 in
example : tests check_d0d36481cb91_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十条（节选）　资金来源包括：（一）本级财政预算资金；（二）上级扶持资金；（三）捐赠资金；（四）其他资金。
列举事项的分项归属
-/
def check_bbf0491bf909_10 : Rule :=
  ⟨"资金来源包括：", .candidate, ["本级财政预算资金", "上级扶持资金", "捐赠资金", "其他资金"]⟩
theorem rule_bbf0491bf909_10 (e : Evidence) :
    confirmed check_bbf0491bf909_10 e = true ↔ e.sameCase = true ∧ e.common check_bbf0491bf909_10.head = .yes ∧
      (∃ s ∈ check_bbf0491bf909_10.items, matched check_bbf0491bf909_10 e s = true) ∧
      (requiresAll check_bbf0491bf909_10.mode = true → ∀ s ∈ check_bbf0491bf909_10.items, accounted check_bbf0491bf909_10 e s = true) :=
  confirmed_iff check_bbf0491bf909_10 e
set_option maxRecDepth 4096 in
example : tests check_bbf0491bf909_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十六条（节选）　开发利用元谋土林应当具备以下条件：（一）符合元谋土林保护总体规划、开发利用规划和其他相关规划；（二）经有关部门批准的具体开发利用规划、方案和其他必要的审批文件；（三）有保护管理方案和与开发利用活动相适应的资质、资金、组织机构、经营管理人员；（四）与开发利用范围内的土地、林地、林木等自然资源和房屋等财产的所有权人、使用权人协商的内容和结果；（五）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_bbf0491bf909_26 : Rule :=
  ⟨"开发利用元谋土林应当具备以下条件：", .duty, ["符合元谋土林保护总体规划、开发利用规划和其他相关规划", "经有关部门批准的具体开发利用规划、方案和其他必要的审批文件", "有保护管理方案和与开发利用活动相适应的资质、资金、组织机构、经营管理人员", "与开发利用范围内的土地、林地、林木等自然资源和房屋等财产的所有权人、使用权人协商的内容和结果", "法律、法规规定的其他条件"]⟩
theorem rule_bbf0491bf909_26 (e : Evidence) :
    confirmed check_bbf0491bf909_26 e = true ↔ e.sameCase = true ∧ e.common check_bbf0491bf909_26.head = .yes ∧
      (∃ s ∈ check_bbf0491bf909_26.items, matched check_bbf0491bf909_26 e s = true) ∧
      (requiresAll check_bbf0491bf909_26.mode = true → ∀ s ∈ check_bbf0491bf909_26.items, accounted check_bbf0491bf909_26 e s = true) :=
  confirmed_iff check_bbf0491bf909_26 e
set_option maxRecDepth 4096 in
example : tests check_bbf0491bf909_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十七条（节选）　雕塑、景观小品、壁画、公交车站台、户外广告、店面招牌、街道路牌、指示牌等环境设施应当符合以下规定：（一）突出区域主题文化，并与该区域整体风貌相协调；（二）同一街区环境设施风貌应当相互协调；（三）公共识别系统的文字采用国家通用文字和规范的彝族文字，民族乡、民族聚居区可以使用国家通用文字和规范的本民族文字。
逐项要求的履行记录
-/
def check_0425870c453e_17 : Rule :=
  ⟨"雕塑、景观小品、壁画、公交车站台、户外广告、店面招牌、街道路牌、指示牌等环境设施应当符合以下规定：", .duty, ["突出区域主题文化，并与该区域整体风貌相协调", "同一街区环境设施风貌应当相互协调", "公共识别系统的文字采用国家通用文字和规范的彝族文字，民族乡、民族聚居区可以使用国家通用文字和规范的本民族文字"]⟩
theorem rule_0425870c453e_17 (e : Evidence) :
    confirmed check_0425870c453e_17 e = true ↔ e.sameCase = true ∧ e.common check_0425870c453e_17.head = .yes ∧
      (∃ s ∈ check_0425870c453e_17.items, matched check_0425870c453e_17 e s = true) ∧
      (requiresAll check_0425870c453e_17.mode = true → ∀ s ∈ check_0425870c453e_17.items, accounted check_0425870c453e_17 e s = true) :=
  confirmed_iff check_0425870c453e_17 e
set_option maxRecDepth 4096 in
example : tests check_0425870c453e_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第七条（节选）　城乡特色规划编制应当符合下列要求：（一）科学、文明、协调和可持续发展；（二）彝族文化为主体，多民族文化并存；（三）传承历史文脉，保护为主，适度开发；（四）彝族建筑元素和现代建筑技术、生产生活方式相结合。
逐项要求的履行记录
-/
def check_64ed5c446ae3_7 : Rule :=
  ⟨"城乡特色规划编制应当符合下列要求：", .duty, ["科学、文明、协调和可持续发展", "彝族文化为主体，多民族文化并存", "传承历史文脉，保护为主，适度开发", "彝族建筑元素和现代建筑技术、生产生活方式相结合"]⟩
theorem rule_64ed5c446ae3_7 (e : Evidence) :
    confirmed check_64ed5c446ae3_7 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_7.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_7.items, matched check_64ed5c446ae3_7 e s = true) ∧
      (requiresAll check_64ed5c446ae3_7.mode = true → ∀ s ∈ check_64ed5c446ae3_7.items, accounted check_64ed5c446ae3_7 e s = true) :=
  confirmed_iff check_64ed5c446ae3_7 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十九条（节选）　城镇规划区新建项目工程应当符合下列规定：（一）凡涉及绿地率指标要求的建设工程，下沉式绿地应当占建设工程绿地总面积的50%；（二）下沉式绿地应当低于周围地面10-20厘米，并设置预留口，其顶部标高应高于绿地5-10厘米；（三）建筑物室外可渗透地面不得低于项目硬化地面的40%；人行道、室外停车场、步行街和建设工程的外部庭院透水铺装率不得低于50%。
逐项要求的履行记录
-/
def check_64ed5c446ae3_29 : Rule :=
  ⟨"城镇规划区新建项目工程应当符合下列规定：", .duty, ["凡涉及绿地率指标要求的建设工程，下沉式绿地应当占建设工程绿地总面积的50%", "下沉式绿地应当低于周围地面10-20厘米，并设置预留口，其顶部标高应高于绿地5-10厘米", "建筑物室外可渗透地面不得低于项目硬化地面的40%；人行道、室外停车场、步行街和建设工程的外部庭院透水铺装率不得低于50%"]⟩
theorem rule_64ed5c446ae3_29 (e : Evidence) :
    confirmed check_64ed5c446ae3_29 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_29.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_29.items, matched check_64ed5c446ae3_29 e s = true) ∧
      (requiresAll check_64ed5c446ae3_29.mode = true → ∀ s ∈ check_64ed5c446ae3_29.items, accounted check_64ed5c446ae3_29 e s = true) :=
  confirmed_iff check_64ed5c446ae3_29 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_29 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十一条（节选）　城镇规划区禁止下列破坏园林绿化的行为:（一）践踏草坪、攀折花木、采摘果实；（二）在公共绿地内摆摊设点、堆放物料、停放车辆；（三）向公共绿地、水体倾倒垃圾、废液；（四）侵占、毁损公共绿地、树木、水体、绿化设施；（五）在水体管理范围内从事餐饮、食品加工等污染水体的经营活动；（六）其他损害园林绿化的行为。
列举禁令的行为命中
-/
def check_64ed5c446ae3_31 : Rule :=
  ⟨"城镇规划区禁止下列破坏园林绿化的行为:", .prohibited, ["践踏草坪、攀折花木、采摘果实", "在公共绿地内摆摊设点、堆放物料、停放车辆", "向公共绿地、水体倾倒垃圾、废液", "侵占、毁损公共绿地、树木、水体、绿化设施", "在水体管理范围内从事餐饮、食品加工等污染水体的经营活动", "其他损害园林绿化的行为"]⟩
theorem rule_64ed5c446ae3_31 (e : Evidence) :
    confirmed check_64ed5c446ae3_31 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_31.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_31.items, matched check_64ed5c446ae3_31 e s = true) ∧
      (requiresAll check_64ed5c446ae3_31.mode = true → ∀ s ∈ check_64ed5c446ae3_31.items, accounted check_64ed5c446ae3_31 e s = true) :=
  confirmed_iff check_64ed5c446ae3_31 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十九条（节选）　城镇建成区禁止下列活动：（一）晚11点至次日晨7点之间擅自进行建设施工、加工作业产生噪声扰民的；（二）晚11点至次日晨7点之间在城镇街道、广场、公园等公共场所进行产生噪声扰民的娱乐活动；（三）使用高音广播喇叭或者其他发出高噪声的方法和装置招揽顾客、宣传、促销商品的；（四）文化娱乐场所产生超出规定标准的噪声。
列举禁令的行为命中
-/
def check_64ed5c446ae3_39 : Rule :=
  ⟨"城镇建成区禁止下列活动：", .prohibited, ["晚11点至次日晨7点之间擅自进行建设施工、加工作业产生噪声扰民的", "晚11点至次日晨7点之间在城镇街道、广场、公园等公共场所进行产生噪声扰民的娱乐活动", "使用高音广播喇叭或者其他发出高噪声的方法和装置招揽顾客、宣传、促销商品的", "文化娱乐场所产生超出规定标准的噪声"]⟩
theorem rule_64ed5c446ae3_39 (e : Evidence) :
    confirmed check_64ed5c446ae3_39 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_39.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_39.items, matched check_64ed5c446ae3_39 e s = true) ∧
      (requiresAll check_64ed5c446ae3_39.mode = true → ∀ s ∈ check_64ed5c446ae3_39.items, accounted check_64ed5c446ae3_39 e s = true) :=
  confirmed_iff check_64ed5c446ae3_39 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十六条（节选）　城市管理综合执法机构查处下列违法行为时，可以采取以下措施：（一）对违反城镇容貌和市容环境卫生管理有关规定通过悬挂、张贴、涂写、刻画发布信息的，要求当事人在规定期限内接受处理；当事人逾期未按要求接受处理的，可以书面通知通信运营商配合处理；（二）不按规定在城乡规划区道路及人行道上停放（含临时停放）的机动车，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，可以将机动车拖离现场，并及时告知机动车驾驶人；对不妨碍交通的，可以锁定机动车车轮，锁定后4小时不接受处理的，可以拖离；（三）对不按规定使用专用运输车辆运输散装流体物品，造成环境污染的，可以暂扣违法车辆至指定场所；暂扣车辆行为不得影响交通安全、畅通，违法行为处理结束后应当予以放行。
列举事项的分项归属
-/
def check_64ed5c446ae3_46 : Rule :=
  ⟨"城市管理综合执法机构查处下列违法行为时，可以采取以下措施：", .candidate, ["对违反城镇容貌和市容环境卫生管理有关规定通过悬挂、张贴、涂写、刻画发布信息的，要求当事人在规定期限内接受处理；当事人逾期未按要求接受处理的，可以书面通知通信运营商配合处理", "不按规定在城乡规划区道路及人行道上停放（含临时停放）的机动车，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，可以将机动车拖离现场，并及时告知机动车驾驶人；对不妨碍交通的，可以锁定机动车车轮，锁定后4小时不接受处理的，可以拖离", "对不按规定使用专用运输车辆运输散装流体物品，造成环境污染的，可以暂扣违法车辆至指定场所；暂扣车辆行为不得影响交通安全、畅通，违法行为处理结束后应当予以放行"]⟩
theorem rule_64ed5c446ae3_46 (e : Evidence) :
    confirmed check_64ed5c446ae3_46 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_46.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_46.items, matched check_64ed5c446ae3_46 e s = true) ∧
      (requiresAll check_64ed5c446ae3_46.mode = true → ∀ s ∈ check_64ed5c446ae3_46.items, accounted check_64ed5c446ae3_46 e s = true) :=
  confirmed_iff check_64ed5c446ae3_46 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十五条（节选）　倡导、鼓励下列校园文明行为：（一）尊师重教，培育优良校风、教风、学风；（二）遵守教师职业道德，关注学生身心健康，引导学生养成良好行为习惯；（三）遵守学生行为规范，尊敬师长，团结同学；（四）维护校园及其周边安宁，文明接送学生；（五）家校之间理性沟通，保持良性互动。
列举事项的分项归属
-/
def check_5982e5ac7c04_15 : Rule :=
  ⟨"倡导、鼓励下列校园文明行为：", .candidate, ["尊师重教，培育优良校风、教风、学风", "遵守教师职业道德，关注学生身心健康，引导学生养成良好行为习惯", "遵守学生行为规范，尊敬师长，团结同学", "维护校园及其周边安宁，文明接送学生", "家校之间理性沟通，保持良性互动"]⟩
theorem rule_5982e5ac7c04_15 (e : Evidence) :
    confirmed check_5982e5ac7c04_15 e = true ↔ e.sameCase = true ∧ e.common check_5982e5ac7c04_15.head = .yes ∧
      (∃ s ∈ check_5982e5ac7c04_15.items, matched check_5982e5ac7c04_15 e s = true) ∧
      (requiresAll check_5982e5ac7c04_15.mode = true → ∀ s ∈ check_5982e5ac7c04_15.items, accounted check_5982e5ac7c04_15 e s = true) :=
  confirmed_iff check_5982e5ac7c04_15 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十八条（节选）　倡导、鼓励下列家庭文明行为：（一）培育传承良好家风家训；（二）孝敬父母，尊重长辈；（三）夫妻和睦，平等相待，勤俭持家；（四）关爱未成年人，教育、引导未成年人养成文明行为习惯。
列举事项的分项归属
-/
def check_5982e5ac7c04_18 : Rule :=
  ⟨"倡导、鼓励下列家庭文明行为：", .candidate, ["培育传承良好家风家训", "孝敬父母，尊重长辈", "夫妻和睦，平等相待，勤俭持家", "关爱未成年人，教育、引导未成年人养成文明行为习惯"]⟩
theorem rule_5982e5ac7c04_18 (e : Evidence) :
    confirmed check_5982e5ac7c04_18 e = true ↔ e.sameCase = true ∧ e.common check_5982e5ac7c04_18.head = .yes ∧
      (∃ s ∈ check_5982e5ac7c04_18.items, matched check_5982e5ac7c04_18 e s = true) ∧
      (requiresAll check_5982e5ac7c04_18.mode = true → ∀ s ∈ check_5982e5ac7c04_18.items, accounted check_5982e5ac7c04_18 e s = true) :=
  confirmed_iff check_5982e5ac7c04_18 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十九条（节选）　倡导、鼓励下列文明经营行为：（一）诚实守信、文明服务，自觉维护市场秩序；（二）广告宣传规范有序，符合城镇街区和乡村风貌管控要求；（三）自觉落实“门前三包”责任制，保持经营场所门前整洁卫生、秩序规范。
列举事项的分项归属
-/
def check_5982e5ac7c04_19 : Rule :=
  ⟨"倡导、鼓励下列文明经营行为：", .candidate, ["诚实守信、文明服务，自觉维护市场秩序", "广告宣传规范有序，符合城镇街区和乡村风貌管控要求", "自觉落实“门前三包”责任制，保持经营场所门前整洁卫生、秩序规范"]⟩
theorem rule_5982e5ac7c04_19 (e : Evidence) :
    confirmed check_5982e5ac7c04_19 e = true ↔ e.sameCase = true ∧ e.common check_5982e5ac7c04_19.head = .yes ∧
      (∃ s ∈ check_5982e5ac7c04_19.items, matched check_5982e5ac7c04_19 e s = true) ∧
      (requiresAll check_5982e5ac7c04_19.mode = true → ∀ s ∈ check_5982e5ac7c04_19.items, accounted check_5982e5ac7c04_19 e s = true) :=
  confirmed_iff check_5982e5ac7c04_19 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第九条（节选）　河湖岸线保护规划应当明确以下内容:（一）保护利用的原则、目标和任务；（二）临水边界线、外缘边界线和功能区划及其保护措施；（三）重点保护区域；（四）其他应当纳入岸线保护规划的内容。
逐项要求的履行记录
-/
def check_bb2e60a752e5_9 : Rule :=
  ⟨"河湖岸线保护规划应当明确以下内容:", .duty, ["保护利用的原则、目标和任务", "临水边界线、外缘边界线和功能区划及其保护措施", "重点保护区域", "其他应当纳入岸线保护规划的内容"]⟩
theorem rule_bb2e60a752e5_9 (e : Evidence) :
    confirmed check_bb2e60a752e5_9 e = true ↔ e.sameCase = true ∧ e.common check_bb2e60a752e5_9.head = .yes ∧
      (∃ s ∈ check_bb2e60a752e5_9.items, matched check_bb2e60a752e5_9 e s = true) ∧
      (requiresAll check_bb2e60a752e5_9.mode = true → ∀ s ∈ check_bb2e60a752e5_9.items, accounted check_bb2e60a752e5_9 e s = true) :=
  confirmed_iff check_bb2e60a752e5_9 e
set_option maxRecDepth 4096 in
example : tests check_bb2e60a752e5_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十二条（节选）　城镇公共景观水体岸线范围内禁止下列行为：（一）新建、改建、扩建商品房、生产用房、商业用房等与岸线保护管理无关的建筑物；（二）侵占或者缩小城镇公共景观水体及绿地；（三）损毁公共景观设施、花草、树木；（四）排放污水，堆放、倾倒垃圾；（五）擅自拆除、移动、封闭、挪用或者损坏环境卫生设施；（六）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_bb2e60a752e5_22 : Rule :=
  ⟨"城镇公共景观水体岸线范围内禁止下列行为：", .prohibited, ["新建、改建、扩建商品房、生产用房、商业用房等与岸线保护管理无关的建筑物", "侵占或者缩小城镇公共景观水体及绿地", "损毁公共景观设施、花草、树木", "排放污水，堆放、倾倒垃圾", "擅自拆除、移动、封闭、挪用或者损坏环境卫生设施", "法律、法规禁止的其他行为"]⟩
theorem rule_bb2e60a752e5_22 (e : Evidence) :
    confirmed check_bb2e60a752e5_22 e = true ↔ e.sameCase = true ∧ e.common check_bb2e60a752e5_22.head = .yes ∧
      (∃ s ∈ check_bb2e60a752e5_22.items, matched check_bb2e60a752e5_22 e s = true) ∧
      (requiresAll check_bb2e60a752e5_22.mode = true → ∀ s ∈ check_bb2e60a752e5_22.items, accounted check_bb2e60a752e5_22 e s = true) :=
  confirmed_iff check_bb2e60a752e5_22 e
set_option maxRecDepth 4096 in
example : tests check_bb2e60a752e5_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
