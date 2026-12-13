import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十四条（节选）　犬只收容所负责收容下列犬只：（一）走失犬；（二）无主犬、流浪犬；（三）养犬人送交的犬只；（四）因养犬人违反本条例规定被扣押、没收的犬只。
连续编号分项核对·列举事项的分项归属
-/
def check_9dc1ad2a1490_24 : Rule :=
  ⟨"犬只收容所负责收容下列犬只：", .candidate, ["走失犬", "无主犬、流浪犬", "养犬人送交的犬只", "因养犬人违反本条例规定被扣押、没收的犬只"]⟩
theorem rule_9dc1ad2a1490_24 (e : Evidence) :
    confirmed check_9dc1ad2a1490_24 e = true ↔ e.sameCase = true ∧ e.common check_9dc1ad2a1490_24.head = .yes ∧
      (∃ s ∈ check_9dc1ad2a1490_24.items, matched check_9dc1ad2a1490_24 e s = true) ∧
      (requiresAll check_9dc1ad2a1490_24.mode = true → ∀ s ∈ check_9dc1ad2a1490_24.items, accounted check_9dc1ad2a1490_24 e s = true) :=
  confirmed_iff check_9dc1ad2a1490_24 e
set_option maxRecDepth 4096 in
example : tests check_9dc1ad2a1490_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十九条（节选）　符合下列条件之一的单位，在本市行政区域内，可以承揽农村自建低层房屋建筑的设计、施工、监理项目:(一)有资质的建筑设计、施工、监理单位;(二)依法成立的农房建设专业合作社、农房建设公司、农房建设监理公司、建设类劳务公司等。
连续编号分项核对·择一事由的触发
-/
def check_c6a002628e8d_19 : Rule :=
  ⟨"符合下列条件之一的单位，在本市行政区域内，可以承揽农村自建低层房屋建筑的设计、施工、监理项目:", .reason, ["有资质的建筑设计、施工、监理单位", "依法成立的农房建设专业合作社、农房建设公司、农房建设监理公司、建设类劳务公司等"]⟩
theorem rule_c6a002628e8d_19 (e : Evidence) :
    confirmed check_c6a002628e8d_19 e = true ↔ e.sameCase = true ∧ e.common check_c6a002628e8d_19.head = .yes ∧
      (∃ s ∈ check_c6a002628e8d_19.items, matched check_c6a002628e8d_19 e s = true) ∧
      (requiresAll check_c6a002628e8d_19.mode = true → ∀ s ∈ check_c6a002628e8d_19.items, accounted check_c6a002628e8d_19 e s = true) :=
  confirmed_iff check_c6a002628e8d_19 e
set_option maxRecDepth 4096 in
example : tests check_c6a002628e8d_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十三条（节选）　下列事项由市人民代表大会常务委员会制定法规：（一）为执行法律、行政法规和本省的地方性法规的规定，根据本市实际需要作出具体规定的事项；（二）属于地方性事务需要制定法规的事项；（三）法律、行政法规规定由设区的市的人民代表大会常务委员会制定法规的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_ff67299ea24b_13 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定法规：", .candidate, ["为执行法律、行政法规和本省的地方性法规的规定，根据本市实际需要作出具体规定的事项", "属于地方性事务需要制定法规的事项", "法律、行政法规规定由设区的市的人民代表大会常务委员会制定法规的事项"]⟩
theorem rule_ff67299ea24b_13 (e : Evidence) :
    confirmed check_ff67299ea24b_13 e = true ↔ e.sameCase = true ∧ e.common check_ff67299ea24b_13.head = .yes ∧
      (∃ s ∈ check_ff67299ea24b_13.items, matched check_ff67299ea24b_13 e s = true) ∧
      (requiresAll check_ff67299ea24b_13.mode = true → ∀ s ∈ check_ff67299ea24b_13.items, accounted check_ff67299ea24b_13 e s = true) :=
  confirmed_iff check_ff67299ea24b_13 e
set_option maxRecDepth 4096 in
example : tests check_ff67299ea24b_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十一条（节选）　下列区域应当设置功能照明设施：（一）城市道路、城市主要出入口沿线、桥梁、隧道、涵洞、行人过街设施、绿道；（二）住宅区、城中村、城市广场、公园、公共绿地、名胜古迹、公共停车场；（三）其他无功能照明设施可能存在安全隐患的公共场所。
连续编号分项核对·列举事项的分项归属
-/
def check_d4a65dce4aa6_11 : Rule :=
  ⟨"下列区域应当设置功能照明设施：", .candidate, ["城市道路、城市主要出入口沿线、桥梁、隧道、涵洞、行人过街设施、绿道", "住宅区、城中村、城市广场、公园、公共绿地、名胜古迹、公共停车场", "其他无功能照明设施可能存在安全隐患的公共场所"]⟩
theorem rule_d4a65dce4aa6_11 (e : Evidence) :
    confirmed check_d4a65dce4aa6_11 e = true ↔ e.sameCase = true ∧ e.common check_d4a65dce4aa6_11.head = .yes ∧
      (∃ s ∈ check_d4a65dce4aa6_11.items, matched check_d4a65dce4aa6_11 e s = true) ∧
      (requiresAll check_d4a65dce4aa6_11.mode = true → ∀ s ∈ check_d4a65dce4aa6_11.items, accounted check_d4a65dce4aa6_11 e s = true) :=
  confirmed_iff check_d4a65dce4aa6_11 e
set_option maxRecDepth 4096 in
example : tests check_d4a65dce4aa6_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十三条（节选）　公民应当维护道路交通秩序，遵守下列文明行为规范：（一）驾驶机动车、非机动车应当按照道路标志、标线和交通信号指示通行，主动为执行紧急任务的军车、警车、消防车、救护车、工程救险车等车辆让行，不得使用移动电话、浏览电子设备，不得占用盲道、无障碍车位等无障碍设施通行或者停车；（二）文明驾驶机动车，机动车驾驶人以及乘车人应当系安全带，在出入口和拥堵路段相互礼让、有序通行，遇积水路段应当低速通过，不得违反规定变道、穿插、超车、使用灯光和鸣笛，不得超载和驾驶不符合规定的车辆载客，不得向车外抛撒物品，开关车门时不得妨碍其他车辆和行人通行；（三）驾驶非机动车应当在非机动车道内行驶或者靠车行道的右侧行驶，不得乱穿马路，不得逆行、抢行，不得多车并行，不得违规载人载物；（四）行人通过路口或者横过道路时应当走人行横道或者过街设施，遇机动车礼让时应当快速通过，不得横穿道路、翻越交通护栏、闯红灯，不得在道路上使用滑板、溜冰鞋、平板车、平衡车等易于诱发危险的滑行工具；（五）文明停车，不得侵占公共停车泊位，不得在公共场地私设地桩地锁，不得自行划占车位；（六）文明使用、规范停放公共便民交通工具，不得损毁、侵占、丢弃或者擅自改装相关设施设备；（七）出租车等公共交通工具停靠应当规范有序，保持车辆整洁卫生，不得拒载，不得随意涨价，不得在车站、景区等公共场所强行揽客；（八）其他维护道路交通秩序的规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_44829883b391_33 : Rule :=
  ⟨"公民应当维护道路交通秩序，遵守下列文明行为规范：", .duty, ["驾驶机动车、非机动车应当按照道路标志、标线和交通信号指示通行，主动为执行紧急任务的军车、警车、消防车、救护车、工程救险车等车辆让行，不得使用移动电话、浏览电子设备，不得占用盲道、无障碍车位等无障碍设施通行或者停车", "文明驾驶机动车，机动车驾驶人以及乘车人应当系安全带，在出入口和拥堵路段相互礼让、有序通行，遇积水路段应当低速通过，不得违反规定变道、穿插、超车、使用灯光和鸣笛，不得超载和驾驶不符合规定的车辆载客，不得向车外抛撒物品，开关车门时不得妨碍其他车辆和行人通行", "驾驶非机动车应当在非机动车道内行驶或者靠车行道的右侧行驶，不得乱穿马路，不得逆行、抢行，不得多车并行，不得违规载人载物", "行人通过路口或者横过道路时应当走人行横道或者过街设施，遇机动车礼让时应当快速通过，不得横穿道路、翻越交通护栏、闯红灯，不得在道路上使用滑板、溜冰鞋、平板车、平衡车等易于诱发危险的滑行工具", "文明停车，不得侵占公共停车泊位，不得在公共场地私设地桩地锁，不得自行划占车位", "文明使用、规范停放公共便民交通工具，不得损毁、侵占、丢弃或者擅自改装相关设施设备", "出租车等公共交通工具停靠应当规范有序，保持车辆整洁卫生，不得拒载，不得随意涨价，不得在车站、景区等公共场所强行揽客", "其他维护道路交通秩序的规范"]⟩
theorem rule_44829883b391_33 (e : Evidence) :
    confirmed check_44829883b391_33 e = true ↔ e.sameCase = true ∧ e.common check_44829883b391_33.head = .yes ∧
      (∃ s ∈ check_44829883b391_33.items, matched check_44829883b391_33 e s = true) ∧
      (requiresAll check_44829883b391_33.mode = true → ∀ s ∈ check_44829883b391_33.items, accounted check_44829883b391_33 e s = true) :=
  confirmed_iff check_44829883b391_33 e
set_option maxRecDepth 4096 in
example : tests check_44829883b391_33 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十八条（节选）　村民应当遵守下列乡村文明行为规范：（一）遵守村规民约，树立文明乡风，养成文明健康生活方式，不得在公路打场晒粮；（二）保持房前屋后卫生、整洁，保持家禽家畜圈舍卫生，不得随意堆放垃圾、粪便、土石、柴草等杂物；（三）科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染，禁止露天焚烧秸秆，不得随意丢弃病死畜禽、农药及其包装物；（四）其他乡村文明行为的规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_44829883b391_38 : Rule :=
  ⟨"村民应当遵守下列乡村文明行为规范：", .duty, ["遵守村规民约，树立文明乡风，养成文明健康生活方式，不得在公路打场晒粮", "保持房前屋后卫生、整洁，保持家禽家畜圈舍卫生，不得随意堆放垃圾、粪便、土石、柴草等杂物", "科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染，禁止露天焚烧秸秆，不得随意丢弃病死畜禽、农药及其包装物", "其他乡村文明行为的规范"]⟩
theorem rule_44829883b391_38 (e : Evidence) :
    confirmed check_44829883b391_38 e = true ↔ e.sameCase = true ∧ e.common check_44829883b391_38.head = .yes ∧
      (∃ s ∈ check_44829883b391_38.items, matched check_44829883b391_38 e s = true) ∧
      (requiresAll check_44829883b391_38.mode = true → ∀ s ∈ check_44829883b391_38.items, accounted check_44829883b391_38 e s = true) :=
  confirmed_iff check_44829883b391_38 e
set_option maxRecDepth 4096 in
example : tests check_44829883b391_38 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十条（节选）　管理责任人按照下列规定确定：（一）实行物业管理的住宅区，物业服务企业为管理责任人；业主或者单位自管的住宅区，业主委员会或者单位为管理责任人；（二）机关、企业事业单位、社会团体等单位的办公和生产经营场所，受委托的物业服务企业为管理责任人；由单位自行管理的，单位为管理责任人；（三）建设工程的施工现场，施工单位为管理责任人；尚未施工或者工程停工的，建设单位为管理责任人；（四）集贸市场、商场、展览展销、餐饮服务、商铺等经营场所，经营管理单位为管理责任人；没有经营管理单位的，所有权人为管理责任人；（五）道路、广场、公园、河湖、公共绿地、旅游景区，机场、客运站、公交场站以及文化、体育、娱乐等公共建筑或者公共场所，管理单位为管理责任人；（六）农村居住区，村民委员会为管理责任人；（七）大型群众性活动，其承办组织者或者场地经营单位为管理责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_49cfae28f287_30 : Rule :=
  ⟨"管理责任人按照下列规定确定：", .candidate, ["实行物业管理的住宅区，物业服务企业为管理责任人；业主或者单位自管的住宅区，业主委员会或者单位为管理责任人", "机关、企业事业单位、社会团体等单位的办公和生产经营场所，受委托的物业服务企业为管理责任人；由单位自行管理的，单位为管理责任人", "建设工程的施工现场，施工单位为管理责任人；尚未施工或者工程停工的，建设单位为管理责任人", "集贸市场、商场、展览展销、餐饮服务、商铺等经营场所，经营管理单位为管理责任人；没有经营管理单位的，所有权人为管理责任人", "道路、广场、公园、河湖、公共绿地、旅游景区，机场、客运站、公交场站以及文化、体育、娱乐等公共建筑或者公共场所，管理单位为管理责任人", "农村居住区，村民委员会为管理责任人", "大型群众性活动，其承办组织者或者场地经营单位为管理责任人"]⟩
theorem rule_49cfae28f287_30 (e : Evidence) :
    confirmed check_49cfae28f287_30 e = true ↔ e.sameCase = true ∧ e.common check_49cfae28f287_30.head = .yes ∧
      (∃ s ∈ check_49cfae28f287_30.items, matched check_49cfae28f287_30 e s = true) ∧
      (requiresAll check_49cfae28f287_30.mode = true → ∀ s ∈ check_49cfae28f287_30.items, accounted check_49cfae28f287_30 e s = true) :=
  confirmed_iff check_49cfae28f287_30 e
set_option maxRecDepth 4096 in
example : tests check_49cfae28f287_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十六条（节选）　对已确认的见义勇为人员应当及时予以下列单项或者多项：（一）授予荣誉称号；（二）颁发奖金；（三）其他奖励。
连续编号分项核对·列举事项的分项归属
-/
def check_510a1c28f8af_16 : Rule :=
  ⟨"对已确认的见义勇为人员应当及时予以下列单项或者多项：", .candidate, ["授予荣誉称号", "颁发奖金", "其他奖励"]⟩
theorem rule_510a1c28f8af_16 (e : Evidence) :
    confirmed check_510a1c28f8af_16 e = true ↔ e.sameCase = true ∧ e.common check_510a1c28f8af_16.head = .yes ∧
      (∃ s ∈ check_510a1c28f8af_16.items, matched check_510a1c28f8af_16 e s = true) ∧
      (requiresAll check_510a1c28f8af_16.mode = true → ∀ s ∈ check_510a1c28f8af_16.items, accounted check_510a1c28f8af_16 e s = true) :=
  confirmed_iff check_510a1c28f8af_16 e
set_option maxRecDepth 4096 in
example : tests check_510a1c28f8af_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
