import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第九条（节选）　开展工资集体协商应当综合参考下列因素：（一）地区、行业、企业的人工成本水平；（二）地区、行业的职工平均工资水平；（三）工资指导线、劳动力市场工资指导价位；（四）企业劳动生产率和经济效益；（五）上年度本企业职工工资总额和职工平均工资水平；（六）本企业一线职工平均工资水平与企业平均工资水平的比例；（七）其他有关情况。
按项核对办理要求
-/
def check_6678eb062d16_9 : Rule :=
  ⟨"开展工资集体协商应当综合参考下列因素：", .duty, ["地区、行业、企业的人工成本水平", "地区、行业的职工平均工资水平", "工资指导线、劳动力市场工资指导价位", "企业劳动生产率和经济效益", "上年度本企业职工工资总额和职工平均工资水平", "本企业一线职工平均工资水平与企业平均工资水平的比例", "其他有关情况"]⟩
theorem rule_6678eb062d16_9 (i : Nat) (e : Evidence) :
    review check_6678eb062d16_9 i e = positive check_6678eb062d16_9.mode ↔
    e.scope check_6678eb062d16_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6678eb062d16_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6678eb062d16_9 i e
example : tests check_6678eb062d16_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十八条（节选）　鼓励和支持下列体育经营活动：（一）开展适宜全民健身的体育活动；（二）开展培养竞技体育后备人才的体育活动；（三）开展适宜未成年人、老年人和残疾人参加的体育活动；（四）开展适宜残疾人康复训练的体育活动。
按项核对政策支持
-/
def check_5ca36d02107e_18 : Rule :=
  ⟨"鼓励和支持下列体育经营活动：", .support, ["开展适宜全民健身的体育活动", "开展培养竞技体育后备人才的体育活动", "开展适宜未成年人、老年人和残疾人参加的体育活动", "开展适宜残疾人康复训练的体育活动"]⟩
theorem rule_5ca36d02107e_18 (i : Nat) (e : Evidence) :
    review check_5ca36d02107e_18 i e = positive check_5ca36d02107e_18.mode ↔
    e.scope check_5ca36d02107e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5ca36d02107e_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5ca36d02107e_18 i e
example : tests check_5ca36d02107e_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十六条（节选）　行政区划、区域的命名按照下列程序申请与办理：（一）县级市、区行政区划名称，由市人民政府提出申请，经省人民政府审核后，报国务院审批；（二）镇行政区划名称，由县级市、区人民政府提出申请，经市人民政府审核后，报省人民政府审批；（三）街道行政区划名称，由县级市、区人民政府提出申请，报市人民政府审批；（四）建制村、社区名称，由镇人民政府、街道办事处提出申请，报县级市、区人民政府审批。
按项核对办理规定
-/
def check_38bfce2b8504_16 : Rule :=
  ⟨"行政区划、区域的命名按照下列程序申请与办理：", .standard, ["县级市、区行政区划名称，由市人民政府提出申请，经省人民政府审核后，报国务院审批", "镇行政区划名称，由县级市、区人民政府提出申请，经市人民政府审核后，报省人民政府审批", "街道行政区划名称，由县级市、区人民政府提出申请，报市人民政府审批", "建制村、社区名称，由镇人民政府、街道办事处提出申请，报县级市、区人民政府审批"]⟩
theorem rule_38bfce2b8504_16 (i : Nat) (e : Evidence) :
    review check_38bfce2b8504_16 i e = positive check_38bfce2b8504_16.mode ↔
    e.scope check_38bfce2b8504_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_38bfce2b8504_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_38bfce2b8504_16 i e
example : tests check_38bfce2b8504_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十三条（节选）　下列范围应当使用标准地名：（一）地名标志、交通标志、广告牌匾等标识；（二）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；（三）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；（四）辞书等工具类以及教材教辅等学习类公开出版物；（五）向社会公开的地图；（六）法律、行政法规规定应当使用标准地名的其他情形。
按项核对办理要求
-/
def check_38bfce2b8504_33 : Rule :=
  ⟨"下列范围应当使用标准地名：", .duty, ["地名标志、交通标志、广告牌匾等标识", "通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息", "法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件", "辞书等工具类以及教材教辅等学习类公开出版物", "向社会公开的地图", "法律、行政法规规定应当使用标准地名的其他情形"]⟩
theorem rule_38bfce2b8504_33 (i : Nat) (e : Evidence) :
    review check_38bfce2b8504_33 i e = positive check_38bfce2b8504_33.mode ↔
    e.scope check_38bfce2b8504_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_38bfce2b8504_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_38bfce2b8504_33 i e
example : tests check_38bfce2b8504_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十一条（节选）　下列地名标志应当按照规定位置设置：（一）居民区在其出入口设置；（二）集镇、自然村在主要道路经过处或者毗邻集镇、自然村边缘处设置；（三）城市道路和乡道、村道在道路起止点、交叉口设置，城市道路间距大于三百米的在中间增设；（四）道路两侧建筑物的门牌号在门框上方正中设置；（五）居民区的幢号分别在楼房两侧墙面距地面四米处设置，门牌号在出入口醒目位置设置。
按项核对办理要求
-/
def check_38bfce2b8504_41 : Rule :=
  ⟨"下列地名标志应当按照规定位置设置：", .duty, ["居民区在其出入口设置", "集镇、自然村在主要道路经过处或者毗邻集镇、自然村边缘处设置", "城市道路和乡道、村道在道路起止点、交叉口设置，城市道路间距大于三百米的在中间增设", "道路两侧建筑物的门牌号在门框上方正中设置", "居民区的幢号分别在楼房两侧墙面距地面四米处设置，门牌号在出入口醒目位置设置"]⟩
theorem rule_38bfce2b8504_41 (i : Nat) (e : Evidence) :
    review check_38bfce2b8504_41 i e = positive check_38bfce2b8504_41.mode ↔
    e.scope check_38bfce2b8504_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_38bfce2b8504_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_38bfce2b8504_41 i e
example : tests check_38bfce2b8504_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第十条（节选）　市容环卫责任人按照下列规定确定：（一）居住区（含住宅区、集中或者零散居住区等，下同）实行物业管理的由业主委托的物业服务人负责，自行管理的由业主负责，其他由镇人民政府或者街道办事处负责；（二）道路、桥梁、隧道、地下通道、公共广场、公共绿地、公共厕所等公共场地，以及开发区（园区）、风景名胜区的公共场地，由管理单位负责；（三）河道、湖泊等水域及其岸线由使用单位、管理单位负责；（四）地铁、轻轨、机场、车站、码头、停车场、公交始末站点，文化、体育、娱乐、游览等公共场所，以及商店、超市、集贸市场、展览展销场馆、金融服务网点、宾馆酒店等经营场所，由经营者、管理者负责；（五）建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责；（六）机关、团体、企业事业单位的办公、生产经营场所由本单位负责。
按项核对办理规定
-/
def check_c19bf90261c5_10 : Rule :=
  ⟨"市容环卫责任人按照下列规定确定：", .standard, ["居住区（含住宅区、集中或者零散居住区等，下同）实行物业管理的由业主委托的物业服务人负责，自行管理的由业主负责，其他由镇人民政府或者街道办事处负责", "道路、桥梁、隧道、地下通道、公共广场、公共绿地、公共厕所等公共场地，以及开发区（园区）、风景名胜区的公共场地，由管理单位负责", "河道、湖泊等水域及其岸线由使用单位、管理单位负责", "地铁、轻轨、机场、车站、码头、停车场、公交始末站点，文化、体育、娱乐、游览等公共场所，以及商店、超市、集贸市场、展览展销场馆、金融服务网点、宾馆酒店等经营场所，由经营者、管理者负责", "建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责", "机关、团体、企业事业单位的办公、生产经营场所由本单位负责"]⟩
theorem rule_c19bf90261c5_10 (i : Nat) (e : Evidence) :
    review check_c19bf90261c5_10 i e = positive check_c19bf90261c5_10.mode ↔
    e.scope check_c19bf90261c5_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c19bf90261c5_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c19bf90261c5_10 i e
example : tests check_c19bf90261c5_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十四条（节选）　市、县级市、区人民代表大会开发区委员会应当按照本级人民代表大会及其常务委员会的安排，针对以下重点事项做好监督组织工作：（一）与开发区相关的重大决策、重大改革推进落实情况；（二）开发区产业发展、科技创新、营商环境、项目建设、对外开放等重点工作进展情况；（三）开发区建设与发展中的其他重大事项。
按项核对办理要求
-/
def check_c940665d0840_14 : Rule :=
  ⟨"市、县级市、区人民代表大会开发区委员会应当按照本级人民代表大会及其常务委员会的安排，针对以下重点事项做好监督组织工作：", .duty, ["与开发区相关的重大决策、重大改革推进落实情况", "开发区产业发展、科技创新、营商环境、项目建设、对外开放等重点工作进展情况", "开发区建设与发展中的其他重大事项"]⟩
theorem rule_c940665d0840_14 (i : Nat) (e : Evidence) :
    review check_c940665d0840_14 i e = positive check_c940665d0840_14.mode ↔
    e.scope check_c940665d0840_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c940665d0840_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c940665d0840_14 i e
example : tests check_c940665d0840_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十一条（节选）　电梯使用单位按照下列规定予以确定：（一）新安装电梯未移交业主的，建设单位为使用单位；（二）电梯属于一个所有权人所有的，所有权人为使用单位；（三）电梯属于多个所有权人共有，共有人自行管理的，所有权人应当通过书面协议确定使用单位；（四）出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位，没有约定的，电梯所有权人为使用单位；（五）委托物业服务人管理的，受托人为使用单位。
按项核对办理规定
-/
def check_899c1a097606_21 : Rule :=
  ⟨"电梯使用单位按照下列规定予以确定：", .standard, ["新安装电梯未移交业主的，建设单位为使用单位", "电梯属于一个所有权人所有的，所有权人为使用单位", "电梯属于多个所有权人共有，共有人自行管理的，所有权人应当通过书面协议确定使用单位", "出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位，没有约定的，电梯所有权人为使用单位", "委托物业服务人管理的，受托人为使用单位"]⟩
theorem rule_899c1a097606_21 (i : Nat) (e : Evidence) :
    review check_899c1a097606_21 i e = positive check_899c1a097606_21.mode ↔
    e.scope check_899c1a097606_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_899c1a097606_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_899c1a097606_21 i e
example : tests check_899c1a097606_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
