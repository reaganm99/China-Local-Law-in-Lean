import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第七条（节选）　保健用品生产企业经现场核查，并对保健用品进行检测后，可以向省人民政府卫生主管部门申请《吉林省保健用品批准证书》，提交下列申请材料：（一）《吉林省保健用品批准证书》申请表；（二）《企业法人营业执照》；
按引导语核对前两项的归属
-/
def check_ab354f853351_7 : Rule :=
  ⟨"保健用品生产企业经现场核查，并对保健用品进行检测后，可以向省人民政府卫生主管部门申请《吉林省保健用品批准证书》，提交下列申请材料", .member, "《吉林省保健用品批准证书》申请表", "《企业法人营业执照》"⟩
theorem rule_ab354f853351_7 (e : Evidence) (i : Position) :
    review check_ab354f853351_7 e i = .listed ↔
    e.applies check_ab354f853351_7 i (words check_ab354f853351_7 i) = .yes ∧
    e.fact check_ab354f853351_7 i (words check_ab354f853351_7 i) = .yes :=
  positive_iff check_ab354f853351_7 e i
example : tests check_ab354f853351_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第三十五条（节选）　对被审计单位和个人违反国家和省关于财经管理、农村集体资产管理有关法律、法规和规定的行为，农村审计机构区别情况依法采取下列处理措施：（一）责令限期缴纳应当上缴农村集体经济组织的款项；（二）责令限期退还被侵占的农村集体资产；
按引导语核对前两项的归属
-/
def check_533c0384460f_35 : Rule :=
  ⟨"对被审计单位和个人违反国家和省关于财经管理、农村集体资产管理有关法律、法规和规定的行为，农村审计机构区别情况依法采取下列处理措施", .member, "责令限期缴纳应当上缴农村集体经济组织的款项", "责令限期退还被侵占的农村集体资产"⟩
theorem rule_533c0384460f_35 (e : Evidence) (i : Position) :
    review check_533c0384460f_35 e i = .listed ↔
    e.applies check_533c0384460f_35 i (words check_533c0384460f_35 i) = .yes ∧
    e.fact check_533c0384460f_35 i (words check_533c0384460f_35 i) = .yes :=
  positive_iff check_533c0384460f_35 e i
example : tests check_533c0384460f_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十条（节选）　发包方的基本权利和义务：（一）对所发包的集体所有的生产资料和国有自然资源依法分别行使所有权和监督管理权；（二）具有对生产资料的发包权；
按引导语核对前两项的归属
-/
def check_4d9ebb1a4ac5_10 : Rule :=
  ⟨"发包方的基本权利和义务", .member, "对所发包的集体所有的生产资料和国有自然资源依法分别行使所有权和监督管理权", "具有对生产资料的发包权"⟩
theorem rule_4d9ebb1a4ac5_10 (e : Evidence) (i : Position) :
    review check_4d9ebb1a4ac5_10 e i = .listed ↔
    e.applies check_4d9ebb1a4ac5_10 i (words check_4d9ebb1a4ac5_10 i) = .yes ∧
    e.fact check_4d9ebb1a4ac5_10 i (words check_4d9ebb1a4ac5_10 i) = .yes :=
  positive_iff check_4d9ebb1a4ac5_10 e i
example : tests check_4d9ebb1a4ac5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十一条（节选）　承包方的基本权利和义务：（一）行使承包合同规定的经营自主权；（二）承包期满，在同等条件下，对原承包的生产资料有优先承包的权利；
按引导语核对前两项的归属
-/
def check_4d9ebb1a4ac5_11 : Rule :=
  ⟨"承包方的基本权利和义务", .member, "行使承包合同规定的经营自主权", "承包期满，在同等条件下，对原承包的生产资料有优先承包的权利"⟩
theorem rule_4d9ebb1a4ac5_11 (e : Evidence) (i : Position) :
    review check_4d9ebb1a4ac5_11 e i = .listed ↔
    e.applies check_4d9ebb1a4ac5_11 i (words check_4d9ebb1a4ac5_11 i) = .yes ∧
    e.fact check_4d9ebb1a4ac5_11 i (words check_4d9ebb1a4ac5_11 i) = .yes :=
  positive_iff check_4d9ebb1a4ac5_11 e i
example : tests check_4d9ebb1a4ac5_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十七条（节选）　承包合同被确认为无效或者被撤销后，有关财产问题，按下列规定办理：（一）发包方依据该承包合同取得的财产，应当退还给承包方；承包方依据该承包合同占有、使用的生产资料，应当退还给发包方。（二）有过错的一方应当赔偿对方遭受的经济损失；双方都有过错的，各自承担相应的责任。
按引导语核对前两项的归属
-/
def check_4d9ebb1a4ac5_37 : Rule :=
  ⟨"承包合同被确认为无效或者被撤销后，有关财产问题，按下列规定办理", .member, "发包方依据该承包合同取得的财产，应当退还给承包方；承包方依据该承包合同占有、使用的生产资料，应当退还给发包方", "有过错的一方应当赔偿对方遭受的经济损失；双方都有过错的，各自承担相应的责任"⟩
theorem rule_4d9ebb1a4ac5_37 (e : Evidence) (i : Position) :
    review check_4d9ebb1a4ac5_37 e i = .listed ↔
    e.applies check_4d9ebb1a4ac5_37 i (words check_4d9ebb1a4ac5_37 i) = .yes ∧
    e.fact check_4d9ebb1a4ac5_37 i (words check_4d9ebb1a4ac5_37 i) = .yes :=
  positive_iff check_4d9ebb1a4ac5_37 e i
example : tests check_4d9ebb1a4ac5_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十四条（节选）　劳动保障主管部门对下列投诉或者举报不予受理：（一）经过劳动争议仲裁的；（二）经过人民法院诉讼裁决的；
按引导语核对前两项的归属
-/
def check_83574a9fca6b_14 : Rule :=
  ⟨"劳动保障主管部门对下列投诉或者举报不予受理", .member, "经过劳动争议仲裁的", "经过人民法院诉讼裁决的"⟩
theorem rule_83574a9fca6b_14 (e : Evidence) (i : Position) :
    review check_83574a9fca6b_14 e i = .listed ↔
    e.applies check_83574a9fca6b_14 i (words check_83574a9fca6b_14 i) = .yes ∧
    e.fact check_83574a9fca6b_14 i (words check_83574a9fca6b_14 i) = .yes :=
  positive_iff check_83574a9fca6b_14 e i
example : tests check_83574a9fca6b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二十九条（节选）　用人单位有下列侵害劳动者合法权益行为之一的，由劳动保障主管部门责令限期支付劳动者工资报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准向劳动者加付赔偿金：（一）克扣或者无故拖欠劳动者工资报酬的；（二）低于当地最低工资标准支付劳动者工资的；
按引导语核对前两项的归属
-/
def check_83574a9fca6b_29 : Rule :=
  ⟨"用人单位有下列侵害劳动者合法权益行为之一的，由劳动保障主管部门责令限期支付劳动者工资报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准向劳动者加付赔偿金", .member, "克扣或者无故拖欠劳动者工资报酬的", "低于当地最低工资标准支付劳动者工资的"⟩
theorem rule_83574a9fca6b_29 (e : Evidence) (i : Position) :
    review check_83574a9fca6b_29 e i = .listed ↔
    e.applies check_83574a9fca6b_29 i (words check_83574a9fca6b_29 i) = .yes ∧
    e.fact check_83574a9fca6b_29 i (words check_83574a9fca6b_29 i) = .yes :=
  positive_iff check_83574a9fca6b_29 e i
example : tests check_83574a9fca6b_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十七条（节选）　用人单位有下列情形之一的，由劳动保障主管部门责令限期支付劳动报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金：（一）未按照劳动合同约定或者国家及我省规定及时足额支付劳动者劳动报酬的；（二）低于当地最低工资标准支付劳动者工资的；
按引导语核对前两项的归属
-/
def check_3d8c3a79e706_47 : Rule :=
  ⟨"用人单位有下列情形之一的，由劳动保障主管部门责令限期支付劳动报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金", .member, "未按照劳动合同约定或者国家及我省规定及时足额支付劳动者劳动报酬的", "低于当地最低工资标准支付劳动者工资的"⟩
theorem rule_3d8c3a79e706_47 (e : Evidence) (i : Position) :
    review check_3d8c3a79e706_47 e i = .listed ↔
    e.applies check_3d8c3a79e706_47 i (words check_3d8c3a79e706_47 i) = .yes ∧
    e.fact check_3d8c3a79e706_47 i (words check_3d8c3a79e706_47 i) = .yes :=
  positive_iff check_3d8c3a79e706_47 e i
example : tests check_3d8c3a79e706_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第九条（节选）　具备下列条件的可以申报省历史文化名城：（一）保存文物比较丰富；（二）历史建筑相对集中；
按引导语核对前两项的归属
-/
def check_cb72b751a051_9 : Rule :=
  ⟨"具备下列条件的可以申报省历史文化名城", .member, "保存文物比较丰富", "历史建筑相对集中"⟩
theorem rule_cb72b751a051_9 (e : Evidence) (i : Position) :
    review check_cb72b751a051_9 e i = .listed ↔
    e.applies check_cb72b751a051_9 i (words check_cb72b751a051_9 i) = .yes ∧
    e.fact check_cb72b751a051_9 i (words check_cb72b751a051_9 i) = .yes :=
  positive_iff check_cb72b751a051_9 e i
example : tests check_cb72b751a051_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十六条（节选）　在历史文化名城、名镇、名村保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_cb72b751a051_36 : Rule :=
  ⟨"在历史文化名城、名镇、名村保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_cb72b751a051_36 (e : Evidence) (i : Position) :
    review check_cb72b751a051_36 e i = .prohibited ↔
    e.applies check_cb72b751a051_36 i (words check_cb72b751a051_36 i) = .yes ∧
    e.fact check_cb72b751a051_36 i (words check_cb72b751a051_36 i) = .yes :=
  positive_iff check_cb72b751a051_36 e i
example : tests check_cb72b751a051_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十六条（节选）　有下列行为之一的，应当依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）殴打、公然侮辱履行职务的用电检查人员或者抄表、收费人员的；（二）拒绝、阻碍电力监督执法人员和用电检查人员依法执行职务的。
按引导语核对前两项的归属
-/
def check_43d2f3050348_26 : Rule :=
  ⟨"有下列行为之一的，应当依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "殴打、公然侮辱履行职务的用电检查人员或者抄表、收费人员的", "拒绝、阻碍电力监督执法人员和用电检查人员依法执行职务的"⟩
theorem rule_43d2f3050348_26 (e : Evidence) (i : Position) :
    review check_43d2f3050348_26 e i = .listed ↔
    e.applies check_43d2f3050348_26 i (words check_43d2f3050348_26 i) = .yes ∧
    e.fact check_43d2f3050348_26 i (words check_43d2f3050348_26 i) = .yes :=
  positive_iff check_43d2f3050348_26 e i
example : tests check_43d2f3050348_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十条（节选）　任何单位、个人不得实施下列损害古树名木及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古树名木；（二）挖根、剥损树皮、过度修剪枝干；
按引导语核对前两项禁止事项
-/
def check_0a1b5ce57a17_30 : Rule :=
  ⟨"任何单位、个人不得实施下列损害古树名木及其生长环境的行为", .ban, "买卖、运输、加工非法采伐、移植的古树名木", "挖根、剥损树皮、过度修剪枝干"⟩
theorem rule_0a1b5ce57a17_30 (e : Evidence) (i : Position) :
    review check_0a1b5ce57a17_30 e i = .prohibited ↔
    e.applies check_0a1b5ce57a17_30 i (words check_0a1b5ce57a17_30 i) = .yes ∧
    e.fact check_0a1b5ce57a17_30 i (words check_0a1b5ce57a17_30 i) = .yes :=
  positive_iff check_0a1b5ce57a17_30 e i
example : tests check_0a1b5ce57a17_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十二条（节选）　下列活动应当使用普通话：（一）广播电台、电视台的播音、主持、采访等；（二）商业、邮政、电信、公路、铁路、民航、水运、旅游、餐饮、娱乐、网络、医疗、银行、保险、证券、房地产以及其他直接面向公众服务的行业的公共服务；
按引导语核对前两项的归属
-/
def check_df63dd0f45c9_12 : Rule :=
  ⟨"下列活动应当使用普通话", .member, "广播电台、电视台的播音、主持、采访等", "商业、邮政、电信、公路、铁路、民航、水运、旅游、餐饮、娱乐、网络、医疗、银行、保险、证券、房地产以及其他直接面向公众服务的行业的公共服务"⟩
theorem rule_df63dd0f45c9_12 (e : Evidence) (i : Position) :
    review check_df63dd0f45c9_12 e i = .listed ↔
    e.applies check_df63dd0f45c9_12 i (words check_df63dd0f45c9_12 i) = .yes ∧
    e.fact check_df63dd0f45c9_12 i (words check_df63dd0f45c9_12 i) = .yes :=
  positive_iff check_df63dd0f45c9_12 e i
example : tests check_df63dd0f45c9_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第九条（节选）　土地行政主管部门依法行使下列监察职权:（一）对下级人民政府或者土地行政主管部门实施的土地管理具体行政行为进行监督检查。对下级人民政府违法的土地管理具体行政行为，经提请本级人民政府批准，予以撤销或者公告无效；对下级土地行政主管部门违法的土地管理具体行政行为，予以撤销。（二）对单位和个人遵守土地法规的情况进行监督检查。
按引导语核对前两项的归属
-/
def check_f912aa76fab2_9 : Rule :=
  ⟨"土地行政主管部门依法行使下列监察职权", .member, "对下级人民政府或者土地行政主管部门实施的土地管理具体行政行为进行监督检查。对下级人民政府违法的土地管理具体行政行为，经提请本级人民政府批准，予以撤销或者公告无效；对下级土地行政主管部门违法的土地管理具体行政行为，予以撤销", "对单位和个人遵守土地法规的情况进行监督检查"⟩
theorem rule_f912aa76fab2_9 (e : Evidence) (i : Position) :
    review check_f912aa76fab2_9 e i = .listed ↔
    e.applies check_f912aa76fab2_9 i (words check_f912aa76fab2_9 i) = .yes ∧
    e.fact check_f912aa76fab2_9 i (words check_f912aa76fab2_9 i) = .yes :=
  positive_iff check_f912aa76fab2_9 e i
example : tests check_f912aa76fab2_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十五条（节选）　案件调查结束后，土地行政主管部门应当依据事实和法律、法规，分别情况予以处理:（一）无违法事实或者主要证据不足的，撤销案件；（二）违法事实清楚，证据确凿，依法作出行政处罚、处理决定；
按引导语核对前两项的归属
-/
def check_f912aa76fab2_25 : Rule :=
  ⟨"案件调查结束后，土地行政主管部门应当依据事实和法律、法规，分别情况予以处理", .member, "无违法事实或者主要证据不足的，撤销案件", "违法事实清楚，证据确凿，依法作出行政处罚、处理决定"⟩
theorem rule_f912aa76fab2_25 (e : Evidence) (i : Position) :
    review check_f912aa76fab2_25 e i = .listed ↔
    e.applies check_f912aa76fab2_25 i (words check_f912aa76fab2_25 i) = .yes ∧
    e.fact check_f912aa76fab2_25 i (words check_f912aa76fab2_25 i) = .yes :=
  positive_iff check_f912aa76fab2_25 e i
example : tests check_f912aa76fab2_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十一条（节选）　城市人民政府应当统一组织建设以下城市公共客运设施：（一）停车场（站）、调度室（亭）；（二）站台设施（含站台、候车亭、站杆、站牌）；
按引导语核对前两项的归属
-/
def check_4f7b9d5e80c3_11 : Rule :=
  ⟨"城市人民政府应当统一组织建设以下城市公共客运设施", .member, "停车场（站）、调度室（亭）", "站台设施（含站台、候车亭、站杆、站牌）"⟩
theorem rule_4f7b9d5e80c3_11 (e : Evidence) (i : Position) :
    review check_4f7b9d5e80c3_11 e i = .listed ↔
    e.applies check_4f7b9d5e80c3_11 i (words check_4f7b9d5e80c3_11 i) = .yes ∧
    e.fact check_4f7b9d5e80c3_11 i (words check_4f7b9d5e80c3_11 i) = .yes :=
  positive_iff check_4f7b9d5e80c3_11 e i
example : tests check_4f7b9d5e80c3_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第七十条（节选）　市场主体不得根据交易相对人的偏好、交易习惯等特征，利用数据分析对交易条件相同的交易相对人实施差别待遇，但是有下列情形之一的除外：（一）根据交易相对人的实际需求，且符合正当的交易习惯和行业惯例，实行不同交易条件的；（二）针对新用户在合理期限内开展优惠活动的；
按引导语核对前两项的归属
-/
def check_d64efb7df639_70 : Rule :=
  ⟨"市场主体不得根据交易相对人的偏好、交易习惯等特征，利用数据分析对交易条件相同的交易相对人实施差别待遇，但是有下列情形之一的除外", .member, "根据交易相对人的实际需求，且符合正当的交易习惯和行业惯例，实行不同交易条件的", "针对新用户在合理期限内开展优惠活动的"⟩
theorem rule_d64efb7df639_70 (e : Evidence) (i : Position) :
    review check_d64efb7df639_70 e i = .listed ↔
    e.applies check_d64efb7df639_70 i (words check_d64efb7df639_70 i) = .yes ∧
    e.fact check_d64efb7df639_70 i (words check_d64efb7df639_70 i) = .yes :=
  positive_iff check_d64efb7df639_70 e i
example : tests check_d64efb7df639_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第五十六条（节选）　违反本条例第三十六条第二款、第三十七条第一款、第四十二条、第四十七条第一款规定，学前教育机构具有下列情形之一的，由县级教育主管部门责令限期改正，给予警告；情节严重的，责令其停止办园:（一）违背儿童发展规律开展活动、教授小学教材内容、布置家庭作业的；（二）歧视残疾儿童的；
按引导语核对前两项的归属
-/
def check_fa9cb7ce2361_56 : Rule :=
  ⟨"违反本条例第三十六条第二款、第三十七条第一款、第四十二条、第四十七条第一款规定，学前教育机构具有下列情形之一的，由县级教育主管部门责令限期改正，给予警告；情节严重的，责令其停止办园", .member, "违背儿童发展规律开展活动、教授小学教材内容、布置家庭作业的", "歧视残疾儿童的"⟩
theorem rule_fa9cb7ce2361_56 (e : Evidence) (i : Position) :
    review check_fa9cb7ce2361_56 e i = .listed ↔
    e.applies check_fa9cb7ce2361_56 i (words check_fa9cb7ce2361_56 i) = .yes ∧
    e.fact check_fa9cb7ce2361_56 i (words check_fa9cb7ce2361_56 i) = .yes :=
  positive_iff check_fa9cb7ce2361_56 e i
example : tests check_fa9cb7ce2361_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十七条（节选）　常务委员会审查规范性文件时，认为有下列不适当的情形之一的，有权予以撤销：（一）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的；（二）同法律、法规规定相抵触的；
按引导语核对前两项的归属
-/
def check_8c311be551e7_47 : Rule :=
  ⟨"常务委员会审查规范性文件时，认为有下列不适当的情形之一的，有权予以撤销", .member, "超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的", "同法律、法规规定相抵触的"⟩
theorem rule_8c311be551e7_47 (e : Evidence) (i : Position) :
    review check_8c311be551e7_47 e i = .listed ↔
    e.applies check_8c311be551e7_47 i (words check_8c311be551e7_47 i) = .yes ∧
    e.fact check_8c311be551e7_47 i (words check_8c311be551e7_47 i) = .yes :=
  positive_iff check_8c311be551e7_47 e i
example : tests check_8c311be551e7_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第四条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民遵纪守法，履行依法应尽的义务；（二）办理本居住地区居民的公共事务和公益事业，开展便民利民的社区服务活动；
按引导语核对前两项的归属
-/
def check_7c539404dc9a_4 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民遵纪守法，履行依法应尽的义务", "办理本居住地区居民的公共事务和公益事业，开展便民利民的社区服务活动"⟩
theorem rule_7c539404dc9a_4 (e : Evidence) (i : Position) :
    review check_7c539404dc9a_4 e i = .listed ↔
    e.applies check_7c539404dc9a_4 i (words check_7c539404dc9a_4 i) = .yes ∧
    e.fact check_7c539404dc9a_4 i (words check_7c539404dc9a_4 i) = .yes :=
  positive_iff check_7c539404dc9a_4 e i
example : tests check_7c539404dc9a_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第九条（节选）　村民委员会应当履行以下主要职责:（一）宣传贯彻宪法、法律、法规和国家的政策，教育和推动村民履行法律规定的义务、爱护公共财产，维护村民的合法权益，发展文化教育，做好计划生育工作；（二）执行和落实村民会议、村民代表会议的决定、决议，管理日常村务，保障村民自治章程的实施；
按引导语核对前两项义务
-/
def check_0b03233960e6_9 : Rule :=
  ⟨"村民委员会应当履行以下主要职责", .must, "宣传贯彻宪法、法律、法规和国家的政策，教育和推动村民履行法律规定的义务、爱护公共财产，维护村民的合法权益，发展文化教育，做好计划生育工作", "执行和落实村民会议、村民代表会议的决定、决议，管理日常村务，保障村民自治章程的实施"⟩
theorem rule_0b03233960e6_9 (e : Evidence) (i : Position) :
    review check_0b03233960e6_9 e i = .fulfilled ↔
    e.applies check_0b03233960e6_9 i (words check_0b03233960e6_9 i) = .yes ∧
    e.fact check_0b03233960e6_9 i (words check_0b03233960e6_9 i) = .yes :=
  positive_iff check_0b03233960e6_9 e i
example : tests check_0b03233960e6_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十八条（节选）　下列情形不需要申请领取取水许可证和缴纳水资源费：（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；（二）自家生活取水的；
按引导语核对前两项的归属
-/
def check_417957edae3a_28 : Rule :=
  ⟨"下列情形不需要申请领取取水许可证和缴纳水资源费", .member, "农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的", "自家生活取水的"⟩
theorem rule_417957edae3a_28 (e : Evidence) (i : Position) :
    review check_417957edae3a_28 e i = .listed ↔
    e.applies check_417957edae3a_28 i (words check_417957edae3a_28 i) = .yes ∧
    e.fact check_417957edae3a_28 i (words check_417957edae3a_28 i) = .yes :=
  positive_iff check_417957edae3a_28 e i
example : tests check_417957edae3a_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十一条（节选）　集体、私营和个体煤矿开采必须具备以下保障安全生产的基本条件和必要的措施：（一）每个矿井有两个以上行人能通到地面的安全出口，严禁独眼井开采；（二）按规定建立独立、完整、合理的通风系统，井下作业地点有足够的新鲜风量；
按引导语核对前两项义务
-/
def check_6661b50fcd3a_11 : Rule :=
  ⟨"集体、私营和个体煤矿开采必须具备以下保障安全生产的基本条件和必要的措施", .must, "每个矿井有两个以上行人能通到地面的安全出口，严禁独眼井开采", "按规定建立独立、完整、合理的通风系统，井下作业地点有足够的新鲜风量"⟩
theorem rule_6661b50fcd3a_11 (e : Evidence) (i : Position) :
    review check_6661b50fcd3a_11 e i = .fulfilled ↔
    e.applies check_6661b50fcd3a_11 i (words check_6661b50fcd3a_11 i) = .yes ∧
    e.fact check_6661b50fcd3a_11 i (words check_6661b50fcd3a_11 i) = .yes :=
  positive_iff check_6661b50fcd3a_11 e i
example : tests check_6661b50fcd3a_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十二条（节选）　矿山开采，在下列情况下必须编制预防和治理灾害的专门设计方案，报主管部门批准，并报劳动行政部门备案，涉及有关部门的，应事先征得其同意：（一）有煤（岩）与瓦斯突出危险的；（二）有冲击地压的；
按引导语核对前两项的归属
-/
def check_6661b50fcd3a_12 : Rule :=
  ⟨"矿山开采，在下列情况下必须编制预防和治理灾害的专门设计方案，报主管部门批准，并报劳动行政部门备案，涉及有关部门的，应事先征得其同意", .member, "有煤（岩）与瓦斯突出危险的", "有冲击地压的"⟩
theorem rule_6661b50fcd3a_12 (e : Evidence) (i : Position) :
    review check_6661b50fcd3a_12 e i = .listed ↔
    e.applies check_6661b50fcd3a_12 i (words check_6661b50fcd3a_12 i) = .yes ∧
    e.fact check_6661b50fcd3a_12 i (words check_6661b50fcd3a_12 i) = .yes :=
  positive_iff check_6661b50fcd3a_12 e i
example : tests check_6661b50fcd3a_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十四条（节选）　在开采过程中，遇到下列情形之一时，必须采取可靠的安全措施，保证生产安全；不能保证安全时，必须立即撤出人员：（一）采掘作业通过断层、破碎地带时；（二）初次放顶或顶板周期来压时；
按引导语核对前两项的归属
-/
def check_6661b50fcd3a_14 : Rule :=
  ⟨"在开采过程中，遇到下列情形之一时，必须采取可靠的安全措施，保证生产安全；不能保证安全时，必须立即撤出人员", .member, "采掘作业通过断层、破碎地带时", "初次放顶或顶板周期来压时"⟩
theorem rule_6661b50fcd3a_14 (e : Evidence) (i : Position) :
    review check_6661b50fcd3a_14 e i = .listed ↔
    e.applies check_6661b50fcd3a_14 i (words check_6661b50fcd3a_14 i) = .yes ∧
    e.fact check_6661b50fcd3a_14 i (words check_6661b50fcd3a_14 i) = .yes :=
  positive_iff check_6661b50fcd3a_14 e i
example : tests check_6661b50fcd3a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十八条（节选）　矿山职工在安全生产方面承担下列义务：（一）遵守矿山安全的法律、法规、规程和规范以及各项安全生产制度与劳动纪律；（二）服从生产指挥，保证工作质量，积极处理事故隐患；
按引导语核对前两项的归属
-/
def check_6661b50fcd3a_18 : Rule :=
  ⟨"矿山职工在安全生产方面承担下列义务", .member, "遵守矿山安全的法律、法规、规程和规范以及各项安全生产制度与劳动纪律", "服从生产指挥，保证工作质量，积极处理事故隐患"⟩
theorem rule_6661b50fcd3a_18 (e : Evidence) (i : Position) :
    review check_6661b50fcd3a_18 e i = .listed ↔
    e.applies check_6661b50fcd3a_18 i (words check_6661b50fcd3a_18 i) = .yes ∧
    e.fact check_6661b50fcd3a_18 i (words check_6661b50fcd3a_18 i) = .yes :=
  positive_iff check_6661b50fcd3a_18 e i
example : tests check_6661b50fcd3a_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十二条（节选）　矿山安全监察员具有下列监察职责：（一）进入矿山现场，对安全工作进行检查；（二）参加有关的安全工作会议，调阅有关安全工作的文件和资料；
按引导语核对前两项义务
-/
def check_6661b50fcd3a_32 : Rule :=
  ⟨"矿山安全监察员具有下列监察职责", .must, "进入矿山现场，对安全工作进行检查", "参加有关的安全工作会议，调阅有关安全工作的文件和资料"⟩
theorem rule_6661b50fcd3a_32 (e : Evidence) (i : Position) :
    review check_6661b50fcd3a_32 e i = .fulfilled ↔
    e.applies check_6661b50fcd3a_32 i (words check_6661b50fcd3a_32 i) = .yes ∧
    e.fact check_6661b50fcd3a_32 i (words check_6661b50fcd3a_32 i) = .yes :=
  positive_iff check_6661b50fcd3a_32 e i
example : tests check_6661b50fcd3a_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十九条（节选）　机动车驶入、驶出道路或者变更车道的，不得影响相关道路上其他车辆或者行人的正常通行，并应当遵守下列规定:（一）不得1次连续变更2条以上机动车道；（二）2条机动车道内的机动车向同一车道变更车道时，右侧车道的机动车让左侧车道的机动车先行；
按引导语核对前两项的归属
-/
def check_cf489207f45e_49 : Rule :=
  ⟨"机动车驶入、驶出道路或者变更车道的，不得影响相关道路上其他车辆或者行人的正常通行，并应当遵守下列规定", .member, "不得1次连续变更2条以上机动车道", "2条机动车道内的机动车向同一车道变更车道时，右侧车道的机动车让左侧车道的机动车先行"⟩
theorem rule_cf489207f45e_49 (e : Evidence) (i : Position) :
    review check_cf489207f45e_49 e i = .listed ↔
    e.applies check_cf489207f45e_49 i (words check_cf489207f45e_49 i) = .yes ∧
    e.fact check_cf489207f45e_49 i (words check_cf489207f45e_49 i) = .yes :=
  positive_iff check_cf489207f45e_49 e i
example : tests check_cf489207f45e_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第七十六条（节选）　乘车人有下列行为之一的，处50元罚款:（一）机动车行驶中，干扰驾驶或者跳车的；（二）在高速公路上，不按照规定使用安全带的；
按引导语核对前两项的归属
-/
def check_cf489207f45e_76 : Rule :=
  ⟨"乘车人有下列行为之一的，处50元罚款", .member, "机动车行驶中，干扰驾驶或者跳车的", "在高速公路上，不按照规定使用安全带的"⟩
theorem rule_cf489207f45e_76 (e : Evidence) (i : Position) :
    review check_cf489207f45e_76 e i = .listed ↔
    e.applies check_cf489207f45e_76 i (words check_cf489207f45e_76 i) = .yes ∧
    e.fact check_cf489207f45e_76 i (words check_cf489207f45e_76 i) = .yes :=
  positive_iff check_cf489207f45e_76 e i
example : tests check_cf489207f45e_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第七十九条（节选）　机动车驾驶人有下列行为之一的，处100元罚款:（一）在划分机动车道的道路上，机动车不在机动车道内行驶的；（二）在划设专用车道的道路上，准许通行以外的机动车进入专用车道内行驶的；
按引导语核对前两项的归属
-/
def check_cf489207f45e_79 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处100元罚款", .member, "在划分机动车道的道路上，机动车不在机动车道内行驶的", "在划设专用车道的道路上，准许通行以外的机动车进入专用车道内行驶的"⟩
theorem rule_cf489207f45e_79 (e : Evidence) (i : Position) :
    review check_cf489207f45e_79 e i = .listed ↔
    e.applies check_cf489207f45e_79 i (words check_cf489207f45e_79 i) = .yes ∧
    e.fact check_cf489207f45e_79 i (words check_cf489207f45e_79 i) = .yes :=
  positive_iff check_cf489207f45e_79 e i
example : tests check_cf489207f45e_79 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十一条（节选）　机动车通过没有交通信号灯控制也没有交通警察指挥的交叉路口，有下列行为之一的，处机动车驾驶人100元罚款:（一）有交通标志、标线控制的，不让优先通行的一方先行的；（二）没有交通标志、标线控制的，在进入路口前不停车瞭望，或者不让右方道路的来车先行的；
按引导语核对前两项的归属
-/
def check_cf489207f45e_81 : Rule :=
  ⟨"机动车通过没有交通信号灯控制也没有交通警察指挥的交叉路口，有下列行为之一的，处机动车驾驶人100元罚款", .member, "有交通标志、标线控制的，不让优先通行的一方先行的", "没有交通标志、标线控制的，在进入路口前不停车瞭望，或者不让右方道路的来车先行的"⟩
theorem rule_cf489207f45e_81 (e : Evidence) (i : Position) :
    review check_cf489207f45e_81 e i = .listed ↔
    e.applies check_cf489207f45e_81 i (words check_cf489207f45e_81 i) = .yes ∧
    e.fact check_cf489207f45e_81 i (words check_cf489207f45e_81 i) = .yes :=
  positive_iff check_cf489207f45e_81 e i
example : tests check_cf489207f45e_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十三条（节选）　机动车驾驶人有下列行为之一的，处200元罚款:（一）逆向行驶的；（二）在设有禁停标志、标线的地点停放、临时停车，妨碍其他车辆、行人通行的；
按引导语核对前两项的归属
-/
def check_cf489207f45e_83 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处200元罚款", .member, "逆向行驶的", "在设有禁停标志、标线的地点停放、临时停车，妨碍其他车辆、行人通行的"⟩
theorem rule_cf489207f45e_83 (e : Evidence) (i : Position) :
    review check_cf489207f45e_83 e i = .listed ↔
    e.applies check_cf489207f45e_83 i (words check_cf489207f45e_83 i) = .yes ∧
    e.fact check_cf489207f45e_83 i (words check_cf489207f45e_83 i) = .yes :=
  positive_iff check_cf489207f45e_83 e i
example : tests check_cf489207f45e_83 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十七条（节选）　有下列行为之一的，责令改正，处警告或者按照下列标准罚款:（一）机动车使用声响装置、音响器材，超过规定的噪声限值的，处100元罚款；（二）机动车喷涂、粘贴标识或者车身广告，影响安全驾驶的，处100元罚款；
按引导语核对前两项的归属
-/
def check_cf489207f45e_87 : Rule :=
  ⟨"有下列行为之一的，责令改正，处警告或者按照下列标准罚款", .member, "机动车使用声响装置、音响器材，超过规定的噪声限值的，处100元罚款", "机动车喷涂、粘贴标识或者车身广告，影响安全驾驶的，处100元罚款"⟩
theorem rule_cf489207f45e_87 (e : Evidence) (i : Position) :
    review check_cf489207f45e_87 e i = .listed ↔
    e.applies check_cf489207f45e_87 i (words check_cf489207f45e_87 i) = .yes ∧
    e.fact check_cf489207f45e_87 i (words check_cf489207f45e_87 i) = .yes :=
  positive_iff check_cf489207f45e_87 e i
example : tests check_cf489207f45e_87 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十八条（节选）　有下列行为之一的，按照下列标准罚款:（一）饮酒后驾驶机动车的，处2000元罚款；（二）公路客运车辆载客超过额定乘员，未超过20％的，处500元罚款；超过20％未超过50％的，处1000元罚款；超过50％的，处2000元罚款；
按引导语核对前两项的归属
-/
def check_cf489207f45e_88 : Rule :=
  ⟨"有下列行为之一的，按照下列标准罚款", .member, "饮酒后驾驶机动车的，处2000元罚款", "公路客运车辆载客超过额定乘员，未超过20％的，处500元罚款；超过20％未超过50％的，处1000元罚款；超过50％的，处2000元罚款"⟩
theorem rule_cf489207f45e_88 (e : Evidence) (i : Position) :
    review check_cf489207f45e_88 e i = .listed ↔
    e.applies check_cf489207f45e_88 i (words check_cf489207f45e_88 i) = .yes ∧
    e.fact check_cf489207f45e_88 i (words check_cf489207f45e_88 i) = .yes :=
  positive_iff check_cf489207f45e_88 e i
example : tests check_cf489207f45e_88 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十六条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依法申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行的；
按引导语核对前两项的归属
-/
def check_2a25dc7ad2b1_26 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止", .member, "未依法申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行的"⟩
theorem rule_2a25dc7ad2b1_26 (e : Evidence) (i : Position) :
    review check_2a25dc7ad2b1_26 e i = .listed ↔
    e.applies check_2a25dc7ad2b1_26 i (words check_2a25dc7ad2b1_26 i) = .yes ∧
    e.fact check_2a25dc7ad2b1_26 i (words check_2a25dc7ad2b1_26 i) = .yes :=
  positive_iff check_2a25dc7ad2b1_26 e i
example : tests check_2a25dc7ad2b1_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第二十三条（节选）　有以下规定情形的，视为就业歧视：（一）用人单位招用人员，除国家规定不适合妇女的工种或者岗位外，以性别为由拒绝录用妇女，或者提高对妇女录用标准的；（二）无特殊岗位需要不招用残疾人的；
按引导语核对前两项的归属
-/
def check_e90f7417c287_23 : Rule :=
  ⟨"有以下规定情形的，视为就业歧视", .member, "用人单位招用人员，除国家规定不适合妇女的工种或者岗位外，以性别为由拒绝录用妇女，或者提高对妇女录用标准的", "无特殊岗位需要不招用残疾人的"⟩
theorem rule_e90f7417c287_23 (e : Evidence) (i : Position) :
    review check_e90f7417c287_23 e i = .listed ↔
    e.applies check_e90f7417c287_23 i (words check_e90f7417c287_23 i) = .yes ∧
    e.fact check_e90f7417c287_23 i (words check_e90f7417c287_23 i) = .yes :=
  positive_iff check_e90f7417c287_23 e i
example : tests check_e90f7417c287_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第三条（节选）　本条例所称广播电视设施是指下列设施：（一）广播电视信号专用接收、发射设施，包括接收与发射机房设备、转播车、天线、馈线、调配系统、塔桅（杆）、地网、拉线、卫星发射天线，天线场区的围墙、围网及其附属设备、标志物；（二）广播电视信号传输设施，包括架空或者埋设的广播电视信号传输线路及设备，多路微波覆盖系统等空中专用传输通路、微波站、卫星地面站、转播设备及其传输通路；
按引导语核对前两项的归属
-/
def check_68763c07e918_3 : Rule :=
  ⟨"本条例所称广播电视设施是指下列设施", .member, "广播电视信号专用接收、发射设施，包括接收与发射机房设备、转播车、天线、馈线、调配系统、塔桅（杆）、地网、拉线、卫星发射天线，天线场区的围墙、围网及其附属设备、标志物", "广播电视信号传输设施，包括架空或者埋设的广播电视信号传输线路及设备，多路微波覆盖系统等空中专用传输通路、微波站、卫星地面站、转播设备及其传输通路"⟩
theorem rule_68763c07e918_3 (e : Evidence) (i : Position) :
    review check_68763c07e918_3 e i = .listed ↔
    e.applies check_68763c07e918_3 i (words check_68763c07e918_3 i) = .yes ∧
    e.fact check_68763c07e918_3 i (words check_68763c07e918_3 i) = .yes :=
  positive_iff check_68763c07e918_3 e i
example : tests check_68763c07e918_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十五条（节选）　志愿者履行以下义务:（一）履行志愿服务承诺；（二）维护所在志愿服务组织及志愿者的形象和声誉；
按引导语核对前两项的归属
-/
def check_00447b73b3b8_15 : Rule :=
  ⟨"志愿者履行以下义务", .member, "履行志愿服务承诺", "维护所在志愿服务组织及志愿者的形象和声誉"⟩
theorem rule_00447b73b3b8_15 (e : Evidence) (i : Position) :
    review check_00447b73b3b8_15 e i = .listed ↔
    e.applies check_00447b73b3b8_15 i (words check_00447b73b3b8_15 i) = .yes ∧
    e.fact check_00447b73b3b8_15 i (words check_00447b73b3b8_15 i) = .yes :=
  positive_iff check_00447b73b3b8_15 e i
example : tests check_00447b73b3b8_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第三十条（节选）　本条例下列用语的含义是：（一）经营性收费，系指以营利为目的而向社会提供劳务、服务所收取的费用。（二）事业性收费，系指不以营利为目的为社会提供服务而收取的费用。
按引导语核对前两项的归属
-/
def check_bc76a49b776c_30 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "经营性收费，系指以营利为目的而向社会提供劳务、服务所收取的费用", "事业性收费，系指不以营利为目的为社会提供服务而收取的费用"⟩
theorem rule_bc76a49b776c_30 (e : Evidence) (i : Position) :
    review check_bc76a49b776c_30 e i = .listed ↔
    e.applies check_bc76a49b776c_30 i (words check_bc76a49b776c_30 i) = .yes ∧
    e.fact check_bc76a49b776c_30 i (words check_bc76a49b776c_30 i) = .yes :=
  positive_iff check_bc76a49b776c_30 e i
example : tests check_bc76a49b776c_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十二条（节选）　旅游经营者从事旅游经营活动，应当遵守下列规定：（一）按照核定的经营范围开展活动；（二）公开告知服务项目和收费标准，合理收费；
按引导语核对前两项义务
-/
def check_919056f00d1e_42 : Rule :=
  ⟨"旅游经营者从事旅游经营活动，应当遵守下列规定", .must, "按照核定的经营范围开展活动", "公开告知服务项目和收费标准，合理收费"⟩
theorem rule_919056f00d1e_42 (e : Evidence) (i : Position) :
    review check_919056f00d1e_42 e i = .fulfilled ↔
    e.applies check_919056f00d1e_42 i (words check_919056f00d1e_42 i) = .yes ∧
    e.fact check_919056f00d1e_42 i (words check_919056f00d1e_42 i) = .yes :=
  positive_iff check_919056f00d1e_42 e i
example : tests check_919056f00d1e_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第四十六条（节选）　本条例下列用语的含义：（一）无线电，是指对无线电波使用的通称。（二）无线电频率划分，是指将某个特定的频带列入频率划分表，规定该频带可以在指定的条件下供一种或者多种地面或者空间无线电通信业务或者射电天文业务使用。
按引导语核对前两项的归属
-/
def check_f7d5f7ad694b_46 : Rule :=
  ⟨"本条例下列用语的含义", .member, "无线电，是指对无线电波使用的通称", "无线电频率划分，是指将某个特定的频带列入频率划分表，规定该频带可以在指定的条件下供一种或者多种地面或者空间无线电通信业务或者射电天文业务使用"⟩
theorem rule_f7d5f7ad694b_46 (e : Evidence) (i : Position) :
    review check_f7d5f7ad694b_46 e i = .listed ↔
    e.applies check_f7d5f7ad694b_46 i (words check_f7d5f7ad694b_46 i) = .yes ∧
    e.fact check_f7d5f7ad694b_46 i (words check_f7d5f7ad694b_46 i) = .yes :=
  positive_iff check_f7d5f7ad694b_46 e i
example : tests check_f7d5f7ad694b_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十六条（节选）　有下列先进事迹之一的单位或个人，分别由各级人民政府或林业和草原主管部门，给予精神鼓励或物质奖励：（一）模范地执行林业法律、法规和政策，同违反林业法律、法规和政策的行为作斗争，有显著功绩的。（二）扑救森林火灾、制止滥砍盗伐、防止事故有显著功绩，使国家和人民财产免遭重大损失的。
按引导语核对前两项的归属
-/
def check_686679d1da66_46 : Rule :=
  ⟨"有下列先进事迹之一的单位或个人，分别由各级人民政府或林业和草原主管部门，给予精神鼓励或物质奖励", .member, "模范地执行林业法律、法规和政策，同违反林业法律、法规和政策的行为作斗争，有显著功绩的", "扑救森林火灾、制止滥砍盗伐、防止事故有显著功绩，使国家和人民财产免遭重大损失的"⟩
theorem rule_686679d1da66_46 (e : Evidence) (i : Position) :
    review check_686679d1da66_46 e i = .listed ↔
    e.applies check_686679d1da66_46 i (words check_686679d1da66_46 i) = .yes ∧
    e.fact check_686679d1da66_46 i (words check_686679d1da66_46 i) = .yes :=
  positive_iff check_686679d1da66_46 e i
example : tests check_686679d1da66_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十五条（节选）　乡（镇）人民政府负责本辖区内船舶和渡口的安全管理，并负有下列职责:（一）建立、健全水上交通安全管理责任制，落实水上交通安全管理专门人员；（二）督促村民委员会与船舶所有人签订安全管理责任书，明确各自的安全责任；
按引导语核对前两项义务
-/
def check_b768892dad70_25 : Rule :=
  ⟨"乡（镇）人民政府负责本辖区内船舶和渡口的安全管理，并负有下列职责", .must, "建立、健全水上交通安全管理责任制，落实水上交通安全管理专门人员", "督促村民委员会与船舶所有人签订安全管理责任书，明确各自的安全责任"⟩
theorem rule_b768892dad70_25 (e : Evidence) (i : Position) :
    review check_b768892dad70_25 e i = .fulfilled ↔
    e.applies check_b768892dad70_25 i (words check_b768892dad70_25 i) = .yes ∧
    e.fact check_b768892dad70_25 i (words check_b768892dad70_25 i) = .yes :=
  positive_iff check_b768892dad70_25 e i
example : tests check_b768892dad70_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第五十五条（节选）　有下列行为之一，由县级以上人民政府水行政主管部门依据职权，责令其停止违法行为，采取补救措施，查封、扣押相关设备，没收非法所得，并处以每立方米七十元至二百元罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依照刑法的有关规定追究刑事责任；给他人造成损失的，依法承担赔偿责任：（一）未经批准在河道管理范围内采砂、取土、淘金的；（二）超过批准的范围、数量采砂的；
按引导语核对前两项的归属
-/
def check_01dab53e3469_55 : Rule :=
  ⟨"有下列行为之一，由县级以上人民政府水行政主管部门依据职权，责令其停止违法行为，采取补救措施，查封、扣押相关设备，没收非法所得，并处以每立方米七十元至二百元罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依照刑法的有关规定追究刑事责任；给他人造成损失的，依法承担赔偿责任", .member, "未经批准在河道管理范围内采砂、取土、淘金的", "超过批准的范围、数量采砂的"⟩
theorem rule_01dab53e3469_55 (e : Evidence) (i : Position) :
    review check_01dab53e3469_55 e i = .listed ↔
    e.applies check_01dab53e3469_55 i (words check_01dab53e3469_55 i) = .yes ∧
    e.fact check_01dab53e3469_55 i (words check_01dab53e3469_55 i) = .yes :=
  positive_iff check_01dab53e3469_55 e i
example : tests check_01dab53e3469_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十三条（节选）　公民对下列需要代理的事项，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿的；（二）请求给予社会保险待遇或者最低生活保障待遇的；
按引导语核对前两项的归属
-/
def check_b04da6b8ebff_13 : Rule :=
  ⟨"公民对下列需要代理的事项，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助", .member, "依法请求国家赔偿的", "请求给予社会保险待遇或者最低生活保障待遇的"⟩
theorem rule_b04da6b8ebff_13 (e : Evidence) (i : Position) :
    review check_b04da6b8ebff_13 e i = .listed ↔
    e.applies check_b04da6b8ebff_13 i (words check_b04da6b8ebff_13 i) = .yes ∧
    e.fact check_b04da6b8ebff_13 i (words check_b04da6b8ebff_13 i) = .yes :=
  positive_iff check_b04da6b8ebff_13 e i
example : tests check_b04da6b8ebff_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第二十六条（节选）　申请人符合下列条件之一的，无需提交经济状况证明，但是应当提供相应证件或者证明材料：（一）享受居民最低生活保障的；（二）享受农村特困户救助或者特困供养的；
按引导语核对前两项的归属
-/
def check_b04da6b8ebff_26 : Rule :=
  ⟨"申请人符合下列条件之一的，无需提交经济状况证明，但是应当提供相应证件或者证明材料", .member, "享受居民最低生活保障的", "享受农村特困户救助或者特困供养的"⟩
theorem rule_b04da6b8ebff_26 (e : Evidence) (i : Position) :
    review check_b04da6b8ebff_26 e i = .listed ↔
    e.applies check_b04da6b8ebff_26 i (words check_b04da6b8ebff_26 i) = .yes ∧
    e.fact check_b04da6b8ebff_26 i (words check_b04da6b8ebff_26 i) = .yes :=
  positive_iff check_b04da6b8ebff_26 e i
example : tests check_b04da6b8ebff_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第十五条（节选）　物业服务企业在服务区域内应当履行下列消防安全责任：（一）制定消防安全制度，落实消防安全责任，开展消防安全宣传教育；（二）开展防火检查，消除火灾隐患；
按引导语核对前两项义务
-/
def check_25a3e998ed82_15 : Rule :=
  ⟨"物业服务企业在服务区域内应当履行下列消防安全责任", .must, "制定消防安全制度，落实消防安全责任，开展消防安全宣传教育", "开展防火检查，消除火灾隐患"⟩
theorem rule_25a3e998ed82_15 (e : Evidence) (i : Position) :
    review check_25a3e998ed82_15 e i = .fulfilled ↔
    e.applies check_25a3e998ed82_15 i (words check_25a3e998ed82_15 i) = .yes ∧
    e.fact check_25a3e998ed82_15 i (words check_25a3e998ed82_15 i) = .yes :=
  positive_iff check_25a3e998ed82_15 e i
example : tests check_25a3e998ed82_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十八条（节选）　建筑区划内的以下部分属于业主共有：（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外；（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
按引导语核对前两项的归属
-/
def check_98bb4f2a7df6_18 : Rule :=
  ⟨"建筑区划内的以下部分属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外", "占用业主共有的道路或者其他场地用于停放汽车的车位"⟩
theorem rule_98bb4f2a7df6_18 (e : Evidence) (i : Position) :
    review check_98bb4f2a7df6_18 e i = .listed ↔
    e.applies check_98bb4f2a7df6_18 i (words check_98bb4f2a7df6_18 i) = .yes ∧
    e.fact check_98bb4f2a7df6_18 i (words check_98bb4f2a7df6_18 i) = .yes :=
  positive_iff check_98bb4f2a7df6_18 e i
example : tests check_98bb4f2a7df6_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十四条（节选）　科协的经费来源:（一）各级人民政府的行政、事业、基本建设经费和学术交流、科学技术普及等专项经费；（二）国内外法人、个人或者其他组织的资助、捐款；
按引导语核对前两项的归属
-/
def check_574836463789_24 : Rule :=
  ⟨"科协的经费来源", .member, "各级人民政府的行政、事业、基本建设经费和学术交流、科学技术普及等专项经费", "国内外法人、个人或者其他组织的资助、捐款"⟩
theorem rule_574836463789_24 (e : Evidence) (i : Position) :
    review check_574836463789_24 e i = .listed ↔
    e.applies check_574836463789_24 i (words check_574836463789_24 i) = .yes ∧
    e.fact check_574836463789_24 i (words check_574836463789_24 i) = .yes :=
  positive_iff check_574836463789_24 e i
example : tests check_574836463789_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十六条（节选）　红十字会财产的主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_bdbe34b4f9a2_26 : Rule :=
  ⟨"红十字会财产的主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_bdbe34b4f9a2_26 (e : Evidence) (i : Position) :
    review check_bdbe34b4f9a2_26 e i = .listed ↔
    e.applies check_bdbe34b4f9a2_26 i (words check_bdbe34b4f9a2_26 i) = .yes ∧
    e.fact check_bdbe34b4f9a2_26 i (words check_bdbe34b4f9a2_26 i) = .yes :=
  positive_iff check_bdbe34b4f9a2_26 e i
example : tests check_bdbe34b4f9a2_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第十七条（节选）　有下列情形之一的，统计调查对象有权拒绝统计调查：（一）统计调查项目及其统计调查制度未经批准或者虽经批准但是未依法公布的；（二）统计调查表未标明法定标志或者法定标志不完整的；
按引导语核对前两项的归属
-/
def check_b0296096f321_17 : Rule :=
  ⟨"有下列情形之一的，统计调查对象有权拒绝统计调查", .member, "统计调查项目及其统计调查制度未经批准或者虽经批准但是未依法公布的", "统计调查表未标明法定标志或者法定标志不完整的"⟩
theorem rule_b0296096f321_17 (e : Evidence) (i : Position) :
    review check_b0296096f321_17 e i = .listed ↔
    e.applies check_b0296096f321_17 i (words check_b0296096f321_17 i) = .yes ∧
    e.fact check_b0296096f321_17 i (words check_b0296096f321_17 i) = .yes :=
  positive_iff check_b0296096f321_17 e i
example : tests check_b0296096f321_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第六条（节选）　执法机关对依法没收的物品，应当按照下列规定进行处理：（一）属于国家规定可以自由流通、买卖的物品，应当自没收之日起五日内上缴同级财政部门；（二）属于专管机关管理或者专营企业经营的物品，应当自没收之日起五日内会同同级财政部门按照国家和省有关规定交由专管机关或者专营企业收兑或者收购；
按引导语核对前两项的归属
-/
def check_f01f6b2c7517_6 : Rule :=
  ⟨"执法机关对依法没收的物品，应当按照下列规定进行处理", .member, "属于国家规定可以自由流通、买卖的物品，应当自没收之日起五日内上缴同级财政部门", "属于专管机关管理或者专营企业经营的物品，应当自没收之日起五日内会同同级财政部门按照国家和省有关规定交由专管机关或者专营企业收兑或者收购"⟩
theorem rule_f01f6b2c7517_6 (e : Evidence) (i : Position) :
    review check_f01f6b2c7517_6 e i = .listed ↔
    e.applies check_f01f6b2c7517_6 i (words check_f01f6b2c7517_6 i) = .yes ∧
    e.fact check_f01f6b2c7517_6 i (words check_f01f6b2c7517_6 i) = .yes :=
  positive_iff check_f01f6b2c7517_6 e i
example : tests check_f01f6b2c7517_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十三条（节选）　执法机关对扣押的物品，依照下列规定予以保管和处理：（一）机动车辆、机器设备、电器、通讯器材和金银玉器等，扣押时间超过十五日的，应当送交同级财政公物仓代为保管；（二）不易移动的大宗物品指定有关专业部门封存保管；
按引导语核对前两项的归属
-/
def check_f01f6b2c7517_13 : Rule :=
  ⟨"执法机关对扣押的物品，依照下列规定予以保管和处理", .member, "机动车辆、机器设备、电器、通讯器材和金银玉器等，扣押时间超过十五日的，应当送交同级财政公物仓代为保管", "不易移动的大宗物品指定有关专业部门封存保管"⟩
theorem rule_f01f6b2c7517_13 (e : Evidence) (i : Position) :
    review check_f01f6b2c7517_13 e i = .listed ↔
    e.applies check_f01f6b2c7517_13 i (words check_f01f6b2c7517_13 i) = .yes ∧
    e.fact check_f01f6b2c7517_13 i (words check_f01f6b2c7517_13 i) = .yes :=
  positive_iff check_f01f6b2c7517_13 e i
example : tests check_f01f6b2c7517_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第三十三条（节选）　县级以上人民政府农业农村主管部门负责下列耕地质量监督管理工作：（一）有关耕地质量保护法律法规的宣传与培训；（二）耕地质量保护规划的制定和耕地质量的保护、土壤恢复利用及相关监督管理；
按引导语核对前两项的归属
-/
def check_aed8d7f8c4bc_33 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门负责下列耕地质量监督管理工作", .member, "有关耕地质量保护法律法规的宣传与培训", "耕地质量保护规划的制定和耕地质量的保护、土壤恢复利用及相关监督管理"⟩
theorem rule_aed8d7f8c4bc_33 (e : Evidence) (i : Position) :
    review check_aed8d7f8c4bc_33 e i = .listed ↔
    e.applies check_aed8d7f8c4bc_33 i (words check_aed8d7f8c4bc_33 i) = .yes ∧
    e.fact check_aed8d7f8c4bc_33 i (words check_aed8d7f8c4bc_33 i) = .yes :=
  positive_iff check_aed8d7f8c4bc_33 e i
example : tests check_aed8d7f8c4bc_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十一条（节选）　学校和企业可以结合实际，开展以下合作：（一）学校和企业可以根据就业市场需求和产业发展方向，合作设置专业，开发课程体系、教学标准以及教材、教学辅助产品，开展专业建设，并参与1+X（学历加若干职业技能等级）证书建设工作；（二）学校和企业可以合作研究制定岗位规范、质量标准等；
按引导语核对前两项的归属
-/
def check_0cf2fb8e93ea_11 : Rule :=
  ⟨"学校和企业可以结合实际，开展以下合作", .member, "学校和企业可以根据就业市场需求和产业发展方向，合作设置专业，开发课程体系、教学标准以及教材、教学辅助产品，开展专业建设，并参与1+X（学历加若干职业技能等级）证书建设工作", "学校和企业可以合作研究制定岗位规范、质量标准等"⟩
theorem rule_0cf2fb8e93ea_11 (e : Evidence) (i : Position) :
    review check_0cf2fb8e93ea_11 e i = .listed ↔
    e.applies check_0cf2fb8e93ea_11 i (words check_0cf2fb8e93ea_11 i) = .yes ∧
    e.fact check_0cf2fb8e93ea_11 i (words check_0cf2fb8e93ea_11 i) = .yes :=
  positive_iff check_0cf2fb8e93ea_11 e i
example : tests check_0cf2fb8e93ea_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二十一条（节选）　违反本条例规定有下列行为之一的，除依照有关法律、行政法规规定给予处罚外，由县级以上人民政府的有关自然保护区行政主管部门或者其授权的自然保护区管理机构没收其违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可处以３００元以上１００００元以下罚款：（一）放牧、采药、开垦、烧荒、采石、挖沙的；（二）砍伐林木、狩猎、捕捞、开矿的。
按引导语核对前两项的归属
-/
def check_28637dc7c46c_21 : Rule :=
  ⟨"违反本条例规定有下列行为之一的，除依照有关法律、行政法规规定给予处罚外，由县级以上人民政府的有关自然保护区行政主管部门或者其授权的自然保护区管理机构没收其违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可处以３００元以上１００００元以下罚款", .member, "放牧、采药、开垦、烧荒、采石、挖沙的", "砍伐林木、狩猎、捕捞、开矿的"⟩
theorem rule_28637dc7c46c_21 (e : Evidence) (i : Position) :
    review check_28637dc7c46c_21 e i = .listed ↔
    e.applies check_28637dc7c46c_21 i (words check_28637dc7c46c_21 i) = .yes ∧
    e.fact check_28637dc7c46c_21 i (words check_28637dc7c46c_21 i) = .yes :=
  positive_iff check_28637dc7c46c_21 e i
example : tests check_28637dc7c46c_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第七条（节选）　对下列行为不服提出行政复议申请的，行政复议机关不予受理:（一）行政机关作出的行政处分或者其他人事处理决定；（二）行政机关对民事纠纷作出的调解或者其他处理。
按引导语核对前两项的归属
-/
def check_f7e7571aa064_7 : Rule :=
  ⟨"对下列行为不服提出行政复议申请的，行政复议机关不予受理", .member, "行政机关作出的行政处分或者其他人事处理决定", "行政机关对民事纠纷作出的调解或者其他处理"⟩
theorem rule_f7e7571aa064_7 (e : Evidence) (i : Position) :
    review check_f7e7571aa064_7 e i = .listed ↔
    e.applies check_f7e7571aa064_7 i (words check_f7e7571aa064_7 i) = .yes ∧
    e.fact check_f7e7571aa064_7 i (words check_f7e7571aa064_7 i) = .yes :=
  positive_iff check_f7e7571aa064_7 e i
example : tests check_f7e7571aa064_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十七条（节选）　法制机构应当对被申请人作出的具体行政行为进行审查，提出意见，经行政复议机关的负责人同意或者集体讨论通过后，按照下列规定作出行政复议决定:（一）具体行政行为认定事实清楚，证据确凿，适用依据正确，程序合法，内容适当的，决定维持；（二）被申请人不履行法定职责的，决定其在一定期限内履行；
按引导语核对前两项的归属
-/
def check_f7e7571aa064_27 : Rule :=
  ⟨"法制机构应当对被申请人作出的具体行政行为进行审查，提出意见，经行政复议机关的负责人同意或者集体讨论通过后，按照下列规定作出行政复议决定", .member, "具体行政行为认定事实清楚，证据确凿，适用依据正确，程序合法，内容适当的，决定维持", "被申请人不履行法定职责的，决定其在一定期限内履行"⟩
theorem rule_f7e7571aa064_27 (e : Evidence) (i : Position) :
    review check_f7e7571aa064_27 e i = .listed ↔
    e.applies check_f7e7571aa064_27 i (words check_f7e7571aa064_27 i) = .yes ∧
    e.fact check_f7e7571aa064_27 i (words check_f7e7571aa064_27 i) = .yes :=
  positive_iff check_f7e7571aa064_27 e i
example : tests check_f7e7571aa064_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十八条（节选）　除行政复议法第二十九条的规定以外，有下列情形之一的，行政复议机关应当作出确认该具体行政行为违法的决定:（一）被申请人不履行法定职责，但责令其履行法定职责已无实际意义的；（二）被申请人的具体行政行为违法，但是不具有可撤销内容的；
按引导语核对前两项的归属
-/
def check_f7e7571aa064_28 : Rule :=
  ⟨"除行政复议法第二十九条的规定以外，有下列情形之一的，行政复议机关应当作出确认该具体行政行为违法的决定", .member, "被申请人不履行法定职责，但责令其履行法定职责已无实际意义的", "被申请人的具体行政行为违法，但是不具有可撤销内容的"⟩
theorem rule_f7e7571aa064_28 (e : Evidence) (i : Position) :
    review check_f7e7571aa064_28 e i = .listed ↔
    e.applies check_f7e7571aa064_28 i (words check_f7e7571aa064_28 i) = .yes ∧
    e.fact check_f7e7571aa064_28 i (words check_f7e7571aa064_28 i) = .yes :=
  positive_iff check_f7e7571aa064_28 e i
example : tests check_f7e7571aa064_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十五条（节选）　见义勇为基金的来源是：（一）省、市（州）、县（市、区）人民政府财政预算拨款；（二）国家机关、社会团体、企业事业组织和个人的捐赠；
按引导语核对前两项的归属
-/
def check_3fee857051a3_25 : Rule :=
  ⟨"见义勇为基金的来源是", .member, "省、市（州）、县（市、区）人民政府财政预算拨款", "国家机关、社会团体、企业事业组织和个人的捐赠"⟩
theorem rule_3fee857051a3_25 (e : Evidence) (i : Position) :
    review check_3fee857051a3_25 e i = .listed ↔
    e.applies check_3fee857051a3_25 i (words check_3fee857051a3_25 i) = .yes ∧
    e.fact check_3fee857051a3_25 i (words check_3fee857051a3_25 i) = .yes :=
  positive_iff check_3fee857051a3_25 e i
example : tests check_3fee857051a3_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十四条（节选）　有下列事迹之一的单位和个人，可以由县级以上人民政府给予表彰或者奖励：（一）严格执行上级防汛指挥机构下达的命令，调度得当，出色完成任务的；（二）坚持巡堤查险，遇到险情及时报告，奋力抗洪抢险，成绩显著的；
按引导语核对前两项的归属
-/
def check_b7f3355d82a7_44 : Rule :=
  ⟨"有下列事迹之一的单位和个人，可以由县级以上人民政府给予表彰或者奖励", .member, "严格执行上级防汛指挥机构下达的命令，调度得当，出色完成任务的", "坚持巡堤查险，遇到险情及时报告，奋力抗洪抢险，成绩显著的"⟩
theorem rule_b7f3355d82a7_44 (e : Evidence) (i : Position) :
    review check_b7f3355d82a7_44 e i = .listed ↔
    e.applies check_b7f3355d82a7_44 i (words check_b7f3355d82a7_44 i) = .yes ∧
    e.fact check_b7f3355d82a7_44 i (words check_b7f3355d82a7_44 i) = .yes :=
  positive_iff check_b7f3355d82a7_44 e i
example : tests check_b7f3355d82a7_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五十七条（节选）　有下列行为之一，违反治安管理规定的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任:（一）向社会散布地震、火山喷发预测意见的；（二）向社会散布地震、火山喷发预报意见及其评审结果的；
按引导语核对前两项的归属
-/
def check_2d817a16367d_57 : Rule :=
  ⟨"有下列行为之一，违反治安管理规定的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任", .member, "向社会散布地震、火山喷发预测意见的", "向社会散布地震、火山喷发预报意见及其评审结果的"⟩
theorem rule_2d817a16367d_57 (e : Evidence) (i : Position) :
    review check_2d817a16367d_57 e i = .listed ↔
    e.applies check_2d817a16367d_57 i (words check_2d817a16367d_57 i) = .yes ∧
    e.fact check_2d817a16367d_57 i (words check_2d817a16367d_57 i) = .yes :=
  positive_iff check_2d817a16367d_57 e i
example : tests check_2d817a16367d_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第六条（节选）　集体和个人森林、林木的所有权和林地使用权，按照以下原则确定：（一）集体经济组织（包括所办林场）在其所有的土地上营造的人工林和天然次生林，其所有权归该集体经济组织成员共同所有；（二）个人营造的林木或通过购买等合法途径取得的林木，其所有权归个人；
按引导语核对前两项的归属
-/
def check_97747815740f_6 : Rule :=
  ⟨"集体和个人森林、林木的所有权和林地使用权，按照以下原则确定", .member, "集体经济组织（包括所办林场）在其所有的土地上营造的人工林和天然次生林，其所有权归该集体经济组织成员共同所有", "个人营造的林木或通过购买等合法途径取得的林木，其所有权归个人"⟩
theorem rule_97747815740f_6 (e : Evidence) (i : Position) :
    review check_97747815740f_6 e i = .listed ↔
    e.applies check_97747815740f_6 i (words check_97747815740f_6 i) = .yes ∧
    e.fact check_97747815740f_6 i (words check_97747815740f_6 i) = .yes :=
  positive_iff check_97747815740f_6 e i
example : tests check_97747815740f_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十六条（节选）　审判机关、检察机关、公安机关和司法行政机关在履行职责过程中，应当加强自身预防职务犯罪工作:（一）依照法律和有关规定公开其职责范围、办案程序、投诉途径、管理服务等事项，接受社会监督；（二）遵守诉讼程序和办案纪律，规范司法和执法行为；
按引导语核对前两项的归属
-/
def check_8459f33416d3_16 : Rule :=
  ⟨"审判机关、检察机关、公安机关和司法行政机关在履行职责过程中，应当加强自身预防职务犯罪工作", .member, "依照法律和有关规定公开其职责范围、办案程序、投诉途径、管理服务等事项，接受社会监督", "遵守诉讼程序和办案纪律，规范司法和执法行为"⟩
theorem rule_8459f33416d3_16 (e : Evidence) (i : Position) :
    review check_8459f33416d3_16 e i = .listed ↔
    e.applies check_8459f33416d3_16 i (words check_8459f33416d3_16 i) = .yes ∧
    e.fact check_8459f33416d3_16 i (words check_8459f33416d3_16 i) = .yes :=
  positive_iff check_8459f33416d3_16 e i
example : tests check_8459f33416d3_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
