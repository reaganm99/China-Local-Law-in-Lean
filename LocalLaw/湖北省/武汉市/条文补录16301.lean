import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十三条（节选）　任何单位和个人不得有下列侵害企业和企业经营者合法权益的行为：（一）干预企业依法自主决策；（二）泄露企业技术秘密、商业秘密；
按引导语核对前两项禁止事项
-/
def check_eea03cf3f952_13 : Rule :=
  ⟨"任何单位和个人不得有下列侵害企业和企业经营者合法权益的行为", .ban, "干预企业依法自主决策", "泄露企业技术秘密、商业秘密"⟩
theorem rule_eea03cf3f952_13 (e : Evidence) (i : Position) :
    review check_eea03cf3f952_13 e i = .prohibited ↔
    e.applies check_eea03cf3f952_13 i (words check_eea03cf3f952_13 i) = .yes ∧
    e.fact check_eea03cf3f952_13 i (words check_eea03cf3f952_13 i) = .yes :=
  positive_iff check_eea03cf3f952_13 e i
example : tests check_eea03cf3f952_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十四条（节选）　市、区人民政府及其有关部门应当建立惠企政策目录清单，采取下列措施推进惠企政策落实：（一）完善政务服务平台、政务媒体的惠企政策集中发布、归类展示、查询搜索功能，加强政策措施的宣传解读和动态更新；（二）根据企业所属行业、规模、纳税情况等，主动精准推送政策信息，跟踪督促政策落实；
按引导语核对前两项义务
-/
def check_eea03cf3f952_14 : Rule :=
  ⟨"市、区人民政府及其有关部门应当建立惠企政策目录清单，采取下列措施推进惠企政策落实", .must, "完善政务服务平台、政务媒体的惠企政策集中发布、归类展示、查询搜索功能，加强政策措施的宣传解读和动态更新", "根据企业所属行业、规模、纳税情况等，主动精准推送政策信息，跟踪督促政策落实"⟩
theorem rule_eea03cf3f952_14 (e : Evidence) (i : Position) :
    review check_eea03cf3f952_14 e i = .fulfilled ↔
    e.applies check_eea03cf3f952_14 i (words check_eea03cf3f952_14 i) = .yes ∧
    e.fact check_eea03cf3f952_14 i (words check_eea03cf3f952_14 i) = .yes :=
  positive_iff check_eea03cf3f952_14 e i
example : tests check_eea03cf3f952_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十一条（节选）　本条例第六十条所称尚可采取改正措施消除对规划实施影响的情形是指：（一）取得建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设，采取局部拆除等整改措施能够使建设工程符合规划管理技术规定的；（二）未取得建设工程规划许可证即开工建设，但已取得城乡规划主管部门的建设工程规划设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施能够符合审查文件要求的。
按引导语核对前两项的归属
-/
def check_052e8e0f0cf3_61 : Rule :=
  ⟨"本条例第六十条所称尚可采取改正措施消除对规划实施影响的情形是指", .member, "取得建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设，采取局部拆除等整改措施能够使建设工程符合规划管理技术规定的", "未取得建设工程规划许可证即开工建设，但已取得城乡规划主管部门的建设工程规划设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施能够符合审查文件要求的"⟩
theorem rule_052e8e0f0cf3_61 (e : Evidence) (i : Position) :
    review check_052e8e0f0cf3_61 e i = .listed ↔
    e.applies check_052e8e0f0cf3_61 i (words check_052e8e0f0cf3_61 i) = .yes ∧
    e.fact check_052e8e0f0cf3_61 i (words check_052e8e0f0cf3_61 i) = .yes :=
  positive_iff check_052e8e0f0cf3_61 e i
example : tests check_052e8e0f0cf3_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十八条（节选）　在城市桥梁上、隧道内禁止下列行为：（一）擅自修建建（构）筑物或者占用、挖掘桥面和隧道路面；（二）履带车、铁轮车或者超重、超高、超长车辆擅自通行；
按引导语核对前两项禁止事项
-/
def check_3bfa5491c2b0_18 : Rule :=
  ⟨"在城市桥梁上、隧道内禁止下列行为", .ban, "擅自修建建（构）筑物或者占用、挖掘桥面和隧道路面", "履带车、铁轮车或者超重、超高、超长车辆擅自通行"⟩
theorem rule_3bfa5491c2b0_18 (e : Evidence) (i : Position) :
    review check_3bfa5491c2b0_18 e i = .prohibited ↔
    e.applies check_3bfa5491c2b0_18 i (words check_3bfa5491c2b0_18 i) = .yes ∧
    e.fact check_3bfa5491c2b0_18 i (words check_3bfa5491c2b0_18 i) = .yes :=
  positive_iff check_3bfa5491c2b0_18 e i
example : tests check_3bfa5491c2b0_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十条（节选）　在城市桥梁、隧道安全保护区内，除正常的养护维修作业和应急事件处置外，禁止从事下列活动：（一）擅自新建、改建、扩建影响城市桥梁、隧道安全的建（构）筑物；（二）倾倒废弃物；
按引导语核对前两项的归属
-/
def check_3bfa5491c2b0_20 : Rule :=
  ⟨"在城市桥梁、隧道安全保护区内，除正常的养护维修作业和应急事件处置外，禁止从事下列活动", .member, "擅自新建、改建、扩建影响城市桥梁、隧道安全的建（构）筑物", "倾倒废弃物"⟩
theorem rule_3bfa5491c2b0_20 (e : Evidence) (i : Position) :
    review check_3bfa5491c2b0_20 e i = .listed ↔
    e.applies check_3bfa5491c2b0_20 i (words check_3bfa5491c2b0_20 i) = .yes ∧
    e.fact check_3bfa5491c2b0_20 i (words check_3bfa5491c2b0_20 i) = .yes :=
  positive_iff check_3bfa5491c2b0_20 e i
example : tests check_3bfa5491c2b0_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十八条（节选）　小型餐馆、快餐店、小吃店、饮品店等小餐饮经营服务的管理应当达到下列要求：（一）依法取得食品经营许可证、营业执照等相关许可证（照）；（二）具有与制作供应的食品品种、数量相适应的食品原料处理和食品加工、贮存等固定场所和设施设备，保持场所环境整洁，并与污染源保持规定的距离；
按引导语核对前两项义务
-/
def check_3af3303b7a9b_38 : Rule :=
  ⟨"小型餐馆、快餐店、小吃店、饮品店等小餐饮经营服务的管理应当达到下列要求", .must, "依法取得食品经营许可证、营业执照等相关许可证（照）", "具有与制作供应的食品品种、数量相适应的食品原料处理和食品加工、贮存等固定场所和设施设备，保持场所环境整洁，并与污染源保持规定的距离"⟩
theorem rule_3af3303b7a9b_38 (e : Evidence) (i : Position) :
    review check_3af3303b7a9b_38 e i = .fulfilled ↔
    e.applies check_3af3303b7a9b_38 i (words check_3af3303b7a9b_38 i) = .yes ∧
    e.fact check_3af3303b7a9b_38 i (words check_3af3303b7a9b_38 i) = .yes :=
  positive_iff check_3af3303b7a9b_38 e i
example : tests check_3af3303b7a9b_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第五十八条（节选）　本条例下列用语的含义：（一）绿地，是指已建成和在建的绿地，以及规划确定的绿地。（二）公园绿地，是指向公众开放，以游憩为主要功能，兼具生态、景观、文教、体育和应急避险等功能，有一定服务设施的公园和绿地，包括综合公园、社区公园、专类公园和游园等。
按引导语核对前两项的归属
-/
def check_141d63126827_58 : Rule :=
  ⟨"本条例下列用语的含义", .member, "绿地，是指已建成和在建的绿地，以及规划确定的绿地", "公园绿地，是指向公众开放，以游憩为主要功能，兼具生态、景观、文教、体育和应急避险等功能，有一定服务设施的公园和绿地，包括综合公园、社区公园、专类公园和游园等"⟩
theorem rule_141d63126827_58 (e : Evidence) (i : Position) :
    review check_141d63126827_58 e i = .listed ↔
    e.applies check_141d63126827_58 i (words check_141d63126827_58 i) = .yes ∧
    e.fact check_141d63126827_58 i (words check_141d63126827_58 i) = .yes :=
  positive_iff check_141d63126827_58 e i
example : tests check_141d63126827_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十四条（节选）　行政机关及其工作人员在基本生态控制线管理工作中，有下列情形之一的，对行政首长、负有责任的其他领导人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法划定或者调整基本生态控制线的；（二）对不符合基本生态控制线管理规定的建设项目予以审批的；
按引导语核对前两项的归属
-/
def check_2d0221cc7fc0_44 : Rule :=
  ⟨"行政机关及其工作人员在基本生态控制线管理工作中，有下列情形之一的，对行政首长、负有责任的其他领导人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "未依法划定或者调整基本生态控制线的", "对不符合基本生态控制线管理规定的建设项目予以审批的"⟩
theorem rule_2d0221cc7fc0_44 (e : Evidence) (i : Position) :
    review check_2d0221cc7fc0_44 e i = .listed ↔
    e.applies check_2d0221cc7fc0_44 i (words check_2d0221cc7fc0_44 i) = .yes ∧
    e.fact check_2d0221cc7fc0_44 i (words check_2d0221cc7fc0_44 i) = .yes :=
  positive_iff check_2d0221cc7fc0_44 e i
example : tests check_2d0221cc7fc0_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十三条（节选）　红十字会财产的主要来源：（一）红十字会会员按照规定缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_40b5b63a820c_13 : Rule :=
  ⟨"红十字会财产的主要来源", .member, "红十字会会员按照规定缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_40b5b63a820c_13 (e : Evidence) (i : Position) :
    review check_40b5b63a820c_13 e i = .listed ↔
    e.applies check_40b5b63a820c_13 i (words check_40b5b63a820c_13 i) = .yes ∧
    e.fact check_40b5b63a820c_13 i (words check_40b5b63a820c_13 i) = .yes :=
  positive_iff check_40b5b63a820c_13 e i
example : tests check_40b5b63a820c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第二十四条（节选）　自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_40b5b63a820c_24 : Rule :=
  ⟨"自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_40b5b63a820c_24 (e : Evidence) (i : Position) :
    review check_40b5b63a820c_24 e i = .listed ↔
    e.applies check_40b5b63a820c_24 i (words check_40b5b63a820c_24 i) = .yes ∧
    e.fact check_40b5b63a820c_24 i (words check_40b5b63a820c_24 i) = .yes :=
  positive_iff check_40b5b63a820c_24 e i
example : tests check_40b5b63a820c_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第四十八条（节选）　本市行政区域内的机关、团体、企事业单位以及其他组织应当按照下列规定，落实道路交通安全责任制：（一）建立健全内部交通安全制度，明确安全责任人；（二）组织本单位所属人员学习道路交通安全法律、法规；
按引导语核对前两项的归属
-/
def check_d0d85bf6baa2_48 : Rule :=
  ⟨"本市行政区域内的机关、团体、企事业单位以及其他组织应当按照下列规定，落实道路交通安全责任制", .member, "建立健全内部交通安全制度，明确安全责任人", "组织本单位所属人员学习道路交通安全法律、法规"⟩
theorem rule_d0d85bf6baa2_48 (e : Evidence) (i : Position) :
    review check_d0d85bf6baa2_48 e i = .listed ↔
    e.applies check_d0d85bf6baa2_48 i (words check_d0d85bf6baa2_48 i) = .yes ∧
    e.fact check_d0d85bf6baa2_48 i (words check_d0d85bf6baa2_48 i) = .yes :=
  positive_iff check_d0d85bf6baa2_48 e i
example : tests check_d0d85bf6baa2_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十六条（节选）　本条例下列用语的含义：（一）本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中所产生的弃土、弃料和其他固体废物。（二）本条例所称户外广告，是指利用建筑物、构筑物及道路、交通等市政设施，交通运输工具，飞艇、气球等升空器具以及其他户外载体，以广告牌、霓虹灯、电子显示屏、电子翻板装置、橱窗、灯箱、实物模型以及张贴等形式发布的介绍商品、服务或公益性内容的设施。
按引导语核对前两项的归属
-/
def check_9ac0f760eb03_56 : Rule :=
  ⟨"本条例下列用语的含义", .member, "本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中所产生的弃土、弃料和其他固体废物", "本条例所称户外广告，是指利用建筑物、构筑物及道路、交通等市政设施，交通运输工具，飞艇、气球等升空器具以及其他户外载体，以广告牌、霓虹灯、电子显示屏、电子翻板装置、橱窗、灯箱、实物模型以及张贴等形式发布的介绍商品、服务或公益性内容的设施"⟩
theorem rule_9ac0f760eb03_56 (e : Evidence) (i : Position) :
    review check_9ac0f760eb03_56 e i = .listed ↔
    e.applies check_9ac0f760eb03_56 i (words check_9ac0f760eb03_56 i) = .yes ∧
    e.fact check_9ac0f760eb03_56 i (words check_9ac0f760eb03_56 i) = .yes :=
  positive_iff check_9ac0f760eb03_56 e i
example : tests check_9ac0f760eb03_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十五条（节选）　除下列情形外，禁止机动车在府澴河干流的堤顶、堤身通行：（一）执行防汛抗旱、应急抢险、水利工程管理和维修养护以及其他紧急任务的；（二）因生产、生活需要已形成必经通道，且无条件另行开辟通道的；
按引导语核对前两项的归属
-/
def check_adeab8e113c9_15 : Rule :=
  ⟨"除下列情形外，禁止机动车在府澴河干流的堤顶、堤身通行", .member, "执行防汛抗旱、应急抢险、水利工程管理和维修养护以及其他紧急任务的", "因生产、生活需要已形成必经通道，且无条件另行开辟通道的"⟩
theorem rule_adeab8e113c9_15 (e : Evidence) (i : Position) :
    review check_adeab8e113c9_15 e i = .listed ↔
    e.applies check_adeab8e113c9_15 i (words check_adeab8e113c9_15 i) = .yes ∧
    e.fact check_adeab8e113c9_15 i (words check_adeab8e113c9_15 i) = .yes :=
  positive_iff check_adeab8e113c9_15 e i
example : tests check_adeab8e113c9_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第三条（节选）　本条例所称违法建设，是指违反城乡规划管理有关法律、法规规定的下列情形：（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；（二）未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准的使用期限不拆除的；
按引导语核对前两项的归属
-/
def check_382b34c31b66_3 : Rule :=
  ⟨"本条例所称违法建设，是指违反城乡规划管理有关法律、法规规定的下列情形", .member, "未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准的使用期限不拆除的"⟩
theorem rule_382b34c31b66_3 (e : Evidence) (i : Position) :
    review check_382b34c31b66_3 e i = .listed ↔
    e.applies check_382b34c31b66_3 i (words check_382b34c31b66_3 i) = .yes ∧
    e.fact check_382b34c31b66_3 i (words check_382b34c31b66_3 i) = .yes :=
  positive_iff check_382b34c31b66_3 e i
example : tests check_382b34c31b66_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十七条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，执法机关应当依照下列规定予以处理：（一）责令停止建设，拒不停止建设的，依法查封施工现场；（二）经自然资源和规划主管部门认定为尚可采取改正措施消除对规划实施影响的，责令限期改正；对按期改正的处建设工程造价百分之五的罚款，对逾期不改正的处建设工程造价百分之十的罚款；
按引导语核对前两项的归属
-/
def check_382b34c31b66_17 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，执法机关应当依照下列规定予以处理", .member, "责令停止建设，拒不停止建设的，依法查封施工现场", "经自然资源和规划主管部门认定为尚可采取改正措施消除对规划实施影响的，责令限期改正；对按期改正的处建设工程造价百分之五的罚款，对逾期不改正的处建设工程造价百分之十的罚款"⟩
theorem rule_382b34c31b66_17 (e : Evidence) (i : Position) :
    review check_382b34c31b66_17 e i = .listed ↔
    e.applies check_382b34c31b66_17 i (words check_382b34c31b66_17 i) = .yes ∧
    e.fact check_382b34c31b66_17 i (words check_382b34c31b66_17 i) = .yes :=
  positive_iff check_382b34c31b66_17 e i
example : tests check_382b34c31b66_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十九条（节选）　经营图书报刊、音像制品，应遵守下列规定：（一）本市出版单位应按新闻出版行政管理部门批准的出版范围和选题计划出版图书报刊和音像制品；（二）正式出版的图书报刊、音像制品需经主管部门审批后，方可发行、销售、租赁、放映；
按引导语核对前两项义务
-/
def check_1ec5836c191b_19 : Rule :=
  ⟨"经营图书报刊、音像制品，应遵守下列规定", .must, "本市出版单位应按新闻出版行政管理部门批准的出版范围和选题计划出版图书报刊和音像制品", "正式出版的图书报刊、音像制品需经主管部门审批后，方可发行、销售、租赁、放映"⟩
theorem rule_1ec5836c191b_19 (e : Evidence) (i : Position) :
    review check_1ec5836c191b_19 e i = .fulfilled ↔
    e.applies check_1ec5836c191b_19 i (words check_1ec5836c191b_19 i) = .yes ∧
    e.fact check_1ec5836c191b_19 i (words check_1ec5836c191b_19 i) = .yes :=
  positive_iff check_1ec5836c191b_19 e i
example : tests check_1ec5836c191b_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第二十五条（节选）　学校、幼儿园发现校园及其周边出现下列活动，应当及时向有关部门或者未成年人保护综合服务平台报告，有关部门应当及时处理：（一）违章摆摊设点；（二）出售可能对学生身心健康产生不良影响的食品、药品、文具、玩具、音像制品、书刊杂志等物品；
按引导语核对前两项的归属
-/
def check_486b456528a5_25 : Rule :=
  ⟨"学校、幼儿园发现校园及其周边出现下列活动，应当及时向有关部门或者未成年人保护综合服务平台报告，有关部门应当及时处理", .member, "违章摆摊设点", "出售可能对学生身心健康产生不良影响的食品、药品、文具、玩具、音像制品、书刊杂志等物品"⟩
theorem rule_486b456528a5_25 (e : Evidence) (i : Position) :
    review check_486b456528a5_25 e i = .listed ↔
    e.applies check_486b456528a5_25 i (words check_486b456528a5_25 i) = .yes ∧
    e.fact check_486b456528a5_25 i (words check_486b456528a5_25 i) = .yes :=
  positive_iff check_486b456528a5_25 e i
example : tests check_486b456528a5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十四条（节选）　违反本条例，有下列行为之一的，由所在单位或有关主管部门对直接责任人给予行政处分；造成档案损失的，责令赔偿损失，构成犯罪的，依法追究刑事责任：（一）损毁、丢失属于国家所有的档案的；（二）擅自提供、抄录、公布和销毁属于国家所有的档案的；
按引导语核对前两项的归属
-/
def check_2b7db9dc2ddb_24 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由所在单位或有关主管部门对直接责任人给予行政处分；造成档案损失的，责令赔偿损失，构成犯罪的，依法追究刑事责任", .member, "损毁、丢失属于国家所有的档案的", "擅自提供、抄录、公布和销毁属于国家所有的档案的"⟩
theorem rule_2b7db9dc2ddb_24 (e : Evidence) (i : Position) :
    review check_2b7db9dc2ddb_24 e i = .listed ↔
    e.applies check_2b7db9dc2ddb_24 i (words check_2b7db9dc2ddb_24 i) = .yes ∧
    e.fact check_2b7db9dc2ddb_24 i (words check_2b7db9dc2ddb_24 i) = .yes :=
  positive_iff check_2b7db9dc2ddb_24 e i
example : tests check_2b7db9dc2ddb_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第六条（节选）　市、区人民政府林业主管部门保护和管理森林资源的主要职责是：（一）贯彻实施《中华人民共和国森林法》及有关法律、法规；（二）编制本行政区域林业发展规划，并组织进行环境影响评价，提出环境影响报告书，经批准后组织实施；
按引导语核对前两项义务
-/
def check_5119c85ef7da_6 : Rule :=
  ⟨"市、区人民政府林业主管部门保护和管理森林资源的主要职责是", .must, "贯彻实施《中华人民共和国森林法》及有关法律、法规", "编制本行政区域林业发展规划，并组织进行环境影响评价，提出环境影响报告书，经批准后组织实施"⟩
theorem rule_5119c85ef7da_6 (e : Evidence) (i : Position) :
    review check_5119c85ef7da_6 e i = .fulfilled ↔
    e.applies check_5119c85ef7da_6 i (words check_5119c85ef7da_6 i) = .yes ∧
    e.fact check_5119c85ef7da_6 i (words check_5119c85ef7da_6 i) = .yes :=
  positive_iff check_5119c85ef7da_6 e i
example : tests check_5119c85ef7da_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十六条（节选）　申请法律援助的公民，属于下列情形之一的，无须出具经济困难承诺书：（一）农村“五保”供养对象；（二）正在领取最低生活保障金、孤儿保障金或者生活困难救助金的；
按引导语核对前两项的归属
-/
def check_f08b8d734dc0_16 : Rule :=
  ⟨"申请法律援助的公民，属于下列情形之一的，无须出具经济困难承诺书", .member, "农村“五保”供养对象", "正在领取最低生活保障金、孤儿保障金或者生活困难救助金的"⟩
theorem rule_f08b8d734dc0_16 (e : Evidence) (i : Position) :
    review check_f08b8d734dc0_16 e i = .listed ↔
    e.applies check_f08b8d734dc0_16 i (words check_f08b8d734dc0_16 i) = .yes ∧
    e.fact check_f08b8d734dc0_16 i (words check_f08b8d734dc0_16 i) = .yes :=
  positive_iff check_f08b8d734dc0_16 e i
example : tests check_f08b8d734dc0_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第三十条（节选）　管理规约应当对下列事项作出规定：（一）建筑物及其附属设施设备的使用、维护、管理；（二）共用部位、共用设施设备的经营与收益的分配、使用；
按引导语核对前两项的归属
-/
def check_e20e554c4e88_30 : Rule :=
  ⟨"管理规约应当对下列事项作出规定", .member, "建筑物及其附属设施设备的使用、维护、管理", "共用部位、共用设施设备的经营与收益的分配、使用"⟩
theorem rule_e20e554c4e88_30 (e : Evidence) (i : Position) :
    review check_e20e554c4e88_30 e i = .listed ↔
    e.applies check_e20e554c4e88_30 i (words check_e20e554c4e88_30 i) = .yes ∧
    e.fact check_e20e554c4e88_30 i (words check_e20e554c4e88_30 i) = .yes :=
  positive_iff check_e20e554c4e88_30 e i
example : tests check_e20e554c4e88_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十条（节选）　自然人、法人或者非法人组织有下列违法行为之一，自相关行政处理决定或者司法裁判文书生效之日起三年内申报知识产权政府资助或者奖励项目的，知识产权管理部门以及有关部门不予受理，国家和省另有规定的除外：（一）骗取知识产权专项资金和奖励的；（二）经依法处理后重复侵犯他人知识产权的；
按引导语核对前两项的归属
-/
def check_be4e22bd5afe_40 : Rule :=
  ⟨"自然人、法人或者非法人组织有下列违法行为之一，自相关行政处理决定或者司法裁判文书生效之日起三年内申报知识产权政府资助或者奖励项目的，知识产权管理部门以及有关部门不予受理，国家和省另有规定的除外", .member, "骗取知识产权专项资金和奖励的", "经依法处理后重复侵犯他人知识产权的"⟩
theorem rule_be4e22bd5afe_40 (e : Evidence) (i : Position) :
    review check_be4e22bd5afe_40 e i = .listed ↔
    e.applies check_be4e22bd5afe_40 i (words check_be4e22bd5afe_40 i) = .yes ∧
    e.fact check_be4e22bd5afe_40 i (words check_be4e22bd5afe_40 i) = .yes :=
  positive_iff check_be4e22bd5afe_40 e i
example : tests check_be4e22bd5afe_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十八条（节选）　禁止下列影响轨道交通运营秩序、公共场所容貌和环境卫生的行为：（一）擅自在轨道交通车站、通道、出入口和出入口周围五米范围内停放车辆、堆放杂物、摆设摊档等；（二）在车站、列车内吸烟、随地吐痰、便溺、吐口香糖、乱扔废弃物；
按引导语核对前两项禁止事项
-/
def check_172e9ad8f38b_38 : Rule :=
  ⟨"禁止下列影响轨道交通运营秩序、公共场所容貌和环境卫生的行为", .ban, "擅自在轨道交通车站、通道、出入口和出入口周围五米范围内停放车辆、堆放杂物、摆设摊档等", "在车站、列车内吸烟、随地吐痰、便溺、吐口香糖、乱扔废弃物"⟩
theorem rule_172e9ad8f38b_38 (e : Evidence) (i : Position) :
    review check_172e9ad8f38b_38 e i = .prohibited ↔
    e.applies check_172e9ad8f38b_38 i (words check_172e9ad8f38b_38 i) = .yes ∧
    e.fact check_172e9ad8f38b_38 i (words check_172e9ad8f38b_38 i) = .yes :=
  positive_iff check_172e9ad8f38b_38 e i
example : tests check_172e9ad8f38b_38 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第九条（节选）　人民政府及其职能部门应当改革和完善行政管理机制，采取以下措施，预防职务犯罪发生：（一）规范行政执法行为，实行行政执法责任制；（二）规范审批行为，公开审批程序，依法行使行政审批权；
按引导语核对前两项义务
-/
def check_2017ff9a155f_9 : Rule :=
  ⟨"人民政府及其职能部门应当改革和完善行政管理机制，采取以下措施，预防职务犯罪发生", .must, "规范行政执法行为，实行行政执法责任制", "规范审批行为，公开审批程序，依法行使行政审批权"⟩
theorem rule_2017ff9a155f_9 (e : Evidence) (i : Position) :
    review check_2017ff9a155f_9 e i = .fulfilled ↔
    e.applies check_2017ff9a155f_9 i (words check_2017ff9a155f_9 i) = .yes ∧
    e.fact check_2017ff9a155f_9 i (words check_2017ff9a155f_9 i) = .yes :=
  positive_iff check_2017ff9a155f_9 e i
example : tests check_2017ff9a155f_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
