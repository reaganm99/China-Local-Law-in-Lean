import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十七条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见；（三）必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_f406f8e72cc4_37 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用：", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见", "必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_f406f8e72cc4_37 (i : Nat) (e : Evidence) :
    review check_f406f8e72cc4_37 i e = positive check_f406f8e72cc4_37.mode ↔
    e.scope check_f406f8e72cc4_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f406f8e72cc4_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f406f8e72cc4_37 i e
example : tests check_f406f8e72cc4_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第八条（节选）　乡(镇)人民政府、街道办事处履行下列职责:(一)统筹、整合辖区内养老服务资源,协调、落实辖区内居家养老服务工作;(二)建设和管理居家养老服务设施,引进专业机构实施运营,发挥区域性居家养老服务机构的作用;(三)落实政府购买服务、经费补贴等政策,协助做好社会养老服务需求评估、服务质量评估等工作;(四)明确专门的工作人员指导村民委员会、居民委员会和其他社会组织开展居家养老服务;(五)市、县(区)人民政府规定的其他居家养老服务工作。
按项核对明列职责
-/
def check_85b183fcd6e9_8 : Rule :=
  ⟨"乡(镇)人民政府、街道办事处履行下列职责:", .role, ["统筹、整合辖区内养老服务资源,协调、落实辖区内居家养老服务工作", "建设和管理居家养老服务设施,引进专业机构实施运营,发挥区域性居家养老服务机构的作用", "落实政府购买服务、经费补贴等政策,协助做好社会养老服务需求评估、服务质量评估等工作", "明确专门的工作人员指导村民委员会、居民委员会和其他社会组织开展居家养老服务", "市、县(区)人民政府规定的其他居家养老服务工作"]⟩
theorem rule_85b183fcd6e9_8 (i : Nat) (e : Evidence) :
    review check_85b183fcd6e9_8 i e = positive check_85b183fcd6e9_8.mode ↔
    e.scope check_85b183fcd6e9_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85b183fcd6e9_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85b183fcd6e9_8 i e
example : tests check_85b183fcd6e9_8 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第九条（节选）　村民委员会、居民委员会应当发挥基层自治功能,组织开展以下工作:(一)登记居家老年人基本信息,调查居家老年人服务需求,宣传居家养老服务政策,提供居家养老服务信息;(二)管理、运营、维护居家养老服务设施,协助政府做好居家养老服务机构的监督、评议等工作;(三)组织定期走访探视八十周岁以上和独居、特困老年人;(四)引导老年人子女以及其他依法负有赡养、扶养义务的人履行赡养、扶养义务,调解养老纠纷;(五)协助建立基层老年人协会、老年志愿者服务队伍,开展适合老年人的互助养老、文化娱乐、体育健身等活动;(六)其他居家养老服务相关工作。
按项核对列明工作
-/
def check_85b183fcd6e9_9 : Rule :=
  ⟨"村民委员会、居民委员会应当发挥基层自治功能,组织开展以下工作:", .task, ["登记居家老年人基本信息,调查居家老年人服务需求,宣传居家养老服务政策,提供居家养老服务信息", "管理、运营、维护居家养老服务设施,协助政府做好居家养老服务机构的监督、评议等工作", "组织定期走访探视八十周岁以上和独居、特困老年人", "引导老年人子女以及其他依法负有赡养、扶养义务的人履行赡养、扶养义务,调解养老纠纷", "协助建立基层老年人协会、老年志愿者服务队伍,开展适合老年人的互助养老、文化娱乐、体育健身等活动", "其他居家养老服务相关工作"]⟩
theorem rule_85b183fcd6e9_9 (i : Nat) (e : Evidence) :
    review check_85b183fcd6e9_9 i e = positive check_85b183fcd6e9_9.mode ↔
    e.scope check_85b183fcd6e9_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85b183fcd6e9_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85b183fcd6e9_9 i e
example : tests check_85b183fcd6e9_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十条（节选）　区域性居家养老服务中心应当向居家老年人提供下列服务:(一)助餐、助洁、助浴、助行、短期托养、代购代缴等生活照料服务;(二)保健指导、康复护理、慢性病防治等健康服务；(三)关爱探访、情绪疏导、心理咨询等精神慰藉服务;(四)文化娱乐、知识讲座、体育健身等文体活动;(五)法律咨询、法制宣传和识骗防骗教育等法律服务;(六)其他居家养老服务。
按项核对办理要求
-/
def check_85b183fcd6e9_20 : Rule :=
  ⟨"区域性居家养老服务中心应当向居家老年人提供下列服务:", .duty, ["助餐、助洁、助浴、助行、短期托养、代购代缴等生活照料服务", "保健指导、康复护理、慢性病防治等健康服务", "关爱探访、情绪疏导、心理咨询等精神慰藉服务", "文化娱乐、知识讲座、体育健身等文体活动", "法律咨询、法制宣传和识骗防骗教育等法律服务", "其他居家养老服务"]⟩
theorem rule_85b183fcd6e9_20 (i : Nat) (e : Evidence) :
    review check_85b183fcd6e9_20 i e = positive check_85b183fcd6e9_20.mode ↔
    e.scope check_85b183fcd6e9_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85b183fcd6e9_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85b183fcd6e9_20 i e
example : tests check_85b183fcd6e9_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第五十一条（节选）　市、县(区)人民政府及其有关部门和乡(镇)人民政府、街道办事处的工作人员在居家养老服务工作中有下列行为之一的,由有权机关进行调查处理,对负有责任的主管人员和直接责任人员依法给予处分:(一)未依法办理行政许可、登记备案等有关手续的;(二)未依法履行监督检查职责,造成不良后果的;(三)未依法履行职责,侵害老年人合法权益的;(四)对接到的投诉举报,未及时处理的;(五)有其他玩忽职守、滥用职权、徇私舞弊行为的。
按项核对择一事由
-/
def check_85b183fcd6e9_51 : Rule :=
  ⟨"市、县(区)人民政府及其有关部门和乡(镇)人民政府、街道办事处的工作人员在居家养老服务工作中有下列行为之一的,由有权机关进行调查处理,对负有责任的主管人员和直接责任人员依法给予处分:", .trigger, ["未依法办理行政许可、登记备案等有关手续的", "未依法履行监督检查职责,造成不良后果的", "未依法履行职责,侵害老年人合法权益的", "对接到的投诉举报,未及时处理的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_85b183fcd6e9_51 (i : Nat) (e : Evidence) :
    review check_85b183fcd6e9_51 i e = positive check_85b183fcd6e9_51.mode ↔
    e.scope check_85b183fcd6e9_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85b183fcd6e9_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85b183fcd6e9_51 i e
example : tests check_85b183fcd6e9_51 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第二十一条（节选）　风景区管理机构和有关部门应当监督有关单位和个人做好下列环境保护工作:(一)生产经营和居民生活产生的污水,应当实行雨污分离、集中收集、规范处理,不得直接排放;(二)排放油烟的餐饮服务业经营者应当安装油烟净化装置设施并保持正常使用,或者采取其他油烟净化措施,实现油烟达标排放;(三)装运垃圾、砂石等的车辆达到密闭化运输要求,防止运载物体撒落;(四)在经营活动或者旅游活动中禁止使用高音广播喇叭以及其他发出高噪声的干扰周围环境的设施、设备;(五)对空调、锅炉以及其他电机设备采取降噪、隔噪措施;(六)限制使用一次性消费用品,禁止使用不可降解塑料袋;(七)法律、法规规定的其他有关环境保护的工作。
按项核对办理要求
-/
def check_c9b5e131215f_21 : Rule :=
  ⟨"风景区管理机构和有关部门应当监督有关单位和个人做好下列环境保护工作:", .duty, ["生产经营和居民生活产生的污水,应当实行雨污分离、集中收集、规范处理,不得直接排放", "排放油烟的餐饮服务业经营者应当安装油烟净化装置设施并保持正常使用,或者采取其他油烟净化措施,实现油烟达标排放", "装运垃圾、砂石等的车辆达到密闭化运输要求,防止运载物体撒落", "在经营活动或者旅游活动中禁止使用高音广播喇叭以及其他发出高噪声的干扰周围环境的设施、设备", "对空调、锅炉以及其他电机设备采取降噪、隔噪措施", "限制使用一次性消费用品,禁止使用不可降解塑料袋", "法律、法规规定的其他有关环境保护的工作"]⟩
theorem rule_c9b5e131215f_21 (i : Nat) (e : Evidence) :
    review check_c9b5e131215f_21 i e = positive check_c9b5e131215f_21.mode ↔
    e.scope check_c9b5e131215f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9b5e131215f_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9b5e131215f_21 i e
example : tests check_c9b5e131215f_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第二十三条（节选）　风景区内从事下列活动,应当经风景区管理机构审核同意后,按照有关法律、法规的规定办理手续:(一)设置雕像或者塑造塑像,恢复或者新增摩崖石刻、碑碣;(二)举办大型的游乐、演出、会展等活动;(三)利用文物、景物、景点拍摄电影、电视;(四)改变水资源、水环境和相关海域自然状态的活动;(五)其他影响生态和景观的活动。
按项核对办理要求
-/
def check_c9b5e131215f_23 : Rule :=
  ⟨"风景区内从事下列活动,应当经风景区管理机构审核同意后,按照有关法律、法规的规定办理手续:", .duty, ["设置雕像或者塑造塑像,恢复或者新增摩崖石刻、碑碣", "举办大型的游乐、演出、会展等活动", "利用文物、景物、景点拍摄电影、电视", "改变水资源、水环境和相关海域自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_c9b5e131215f_23 (i : Nat) (e : Evidence) :
    review check_c9b5e131215f_23 i e = positive check_c9b5e131215f_23.mode ↔
    e.scope check_c9b5e131215f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9b5e131215f_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9b5e131215f_23 i e
example : tests check_c9b5e131215f_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第三十五条（节选）　风景区内禁止下列活动:(一)以拉客、围追等方式兜售商品或者提供服务;(二)巡游出租汽车在车站、港口等客流集散地不服从调度管理,私自揽客、未按序营运;(三)以化缘、开光、套红绳、烧高香等方式诱导、胁迫旅游者施舍或者假冒僧尼变相乞讨;(四)欺诈、诱导、纠缠或者胁迫旅游者消费;(五)擅自搭棚、设摊、设点、占道或者扩大面积经营;(六)在明令禁止的区域放生、钓鱼、洗涤、游泳、游玩、攀爬、摄影、摄像;(七)未取得导游证或者不具备领队条件而从事导游、领队活动;(八)法律、法规规定的其他违反旅游管理秩序的活动。
按项核对明列禁止
-/
def check_c9b5e131215f_35 : Rule :=
  ⟨"风景区内禁止下列活动:", .ban, ["以拉客、围追等方式兜售商品或者提供服务", "巡游出租汽车在车站、港口等客流集散地不服从调度管理,私自揽客、未按序营运", "以化缘、开光、套红绳、烧高香等方式诱导、胁迫旅游者施舍或者假冒僧尼变相乞讨", "欺诈、诱导、纠缠或者胁迫旅游者消费", "擅自搭棚、设摊、设点、占道或者扩大面积经营", "在明令禁止的区域放生、钓鱼、洗涤、游泳、游玩、攀爬、摄影、摄像", "未取得导游证或者不具备领队条件而从事导游、领队活动", "法律、法规规定的其他违反旅游管理秩序的活动"]⟩
theorem rule_c9b5e131215f_35 (i : Nat) (e : Evidence) :
    review check_c9b5e131215f_35 i e = positive check_c9b5e131215f_35.mode ↔
    e.scope check_c9b5e131215f_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9b5e131215f_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9b5e131215f_35 i e
example : tests check_c9b5e131215f_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四十五条（节选）　物业服务企业对服务期间因改造、维修、养护有关物业或者配置固定设施设备而形成的以下资料，应当建档保存：（一）物业管理区域内共用部位、共用设施设备运行、维修、养护记录；（二）物业服务企业或者建设单位、业主委员会与专业单位签订的供水、供电、供气、供热、通信、有线电视、垃圾清运等书面协议；（三）物业装修管理资料；（四）物业管理服务活动中形成的与业主利益相关的其他重要资料。
按项核对办理要求
-/
def check_74c4a0b62f43_45 : Rule :=
  ⟨"物业服务企业对服务期间因改造、维修、养护有关物业或者配置固定设施设备而形成的以下资料，应当建档保存：", .duty, ["物业管理区域内共用部位、共用设施设备运行、维修、养护记录", "物业服务企业或者建设单位、业主委员会与专业单位签订的供水、供电、供气、供热、通信、有线电视、垃圾清运等书面协议", "物业装修管理资料", "物业管理服务活动中形成的与业主利益相关的其他重要资料"]⟩
theorem rule_74c4a0b62f43_45 (i : Nat) (e : Evidence) :
    review check_74c4a0b62f43_45 i e = positive check_74c4a0b62f43_45.mode ↔
    e.scope check_74c4a0b62f43_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74c4a0b62f43_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74c4a0b62f43_45 i e
example : tests check_74c4a0b62f43_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十条（节选）　网格化服务管理人员不得有下列行为:(一)泄露国家秘密、商业秘密、工作秘密、个人隐私及其他不宜公开的信息;(二)利用工作之便为自己或者他人谋取利益;(三)在工作中弄虚作假、推诿塞责;(四)在工作中刁难服务管理对象;(五)其他违法和违反有关网格化服务管理规范的行为。
按项核对明列禁止
-/
def check_17ccaf099dbb_20 : Rule :=
  ⟨"网格化服务管理人员不得有下列行为:", .ban, ["泄露国家秘密、商业秘密、工作秘密、个人隐私及其他不宜公开的信息", "利用工作之便为自己或者他人谋取利益", "在工作中弄虚作假、推诿塞责", "在工作中刁难服务管理对象", "其他违法和违反有关网格化服务管理规范的行为"]⟩
theorem rule_17ccaf099dbb_20 (i : Nat) (e : Evidence) :
    review check_17ccaf099dbb_20 i e = positive check_17ccaf099dbb_20.mode ↔
    e.scope check_17ccaf099dbb_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17ccaf099dbb_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17ccaf099dbb_20 i e
example : tests check_17ccaf099dbb_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处应当在村(居)民主要活动场所或者其他显著位置公布以下内容:(一)网格、微网格名称及其区域范围;(二)网格长、专职网格员等网格化服务管理人员的姓名和联系方式;(三)网格化服务管理工作监督举报电话;(四)其他应当公布的信息。
按项核对办理要求
-/
def check_17ccaf099dbb_22 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当在村(居)民主要活动场所或者其他显著位置公布以下内容:", .duty, ["网格、微网格名称及其区域范围", "网格长、专职网格员等网格化服务管理人员的姓名和联系方式", "网格化服务管理工作监督举报电话", "其他应当公布的信息"]⟩
theorem rule_17ccaf099dbb_22 (i : Nat) (e : Evidence) :
    review check_17ccaf099dbb_22 i e = positive check_17ccaf099dbb_22.mode ↔
    e.scope check_17ccaf099dbb_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17ccaf099dbb_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17ccaf099dbb_22 i e
example : tests check_17ccaf099dbb_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
