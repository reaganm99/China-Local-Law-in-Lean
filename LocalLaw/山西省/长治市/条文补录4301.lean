import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十二条（节选）　公民应当维护公共秩序，遵守下列文明行为规范：（一）着装整洁，举止得体，语言文明，不得大声喧哗，不得说脏话粗话，不得高声接打电话，不得在公共场所袒胸赤膊，不得躺卧公共座椅；（二）拾金不昧，主动归还他人遗失物，不得据为己有；（三）在公共场所进行文体娱乐、健身、商业促销等活动，应当符合环境噪声管理有关规定，合理选择时间，控制音量，不得危及他人人身安全，不得影响他人正常工作、生活和学习；（四）文明养犬，携犬外出牵绳，及时清理犬便，不得无证养犬，不得遗弃、虐待宠物，不得干扰他人正常生活，不得危及他人人身安全；（五）等候服务时，遵守秩序，依次排队，不得插队、拥挤、捎带、越黄线；（六）文明观看电影、比赛和演展等活动，保持安静，服从管理，爱护场地设施和卫生，尊重运动员、教练员、裁判员、演职员和其他观众，文明喝彩助威，离开时随身带走垃圾；（七）崇尚科学，反对封建迷信，抵制邪教，不得参与色情、赌博、吸毒、封建迷信等活动；（八）遇突发事件，服从现场指挥，配合应急处置，不得聚集、围观；（九）为未成年人健康成长营造良好的社会环境，不得在中小学校园周边开设互联网服务营业场所、电子游戏营业场所、经营性歌舞娱乐场所、成人用品经营场所等；（十）其他维护公共秩序的规范。
逐项履行核对
-/
def check_44829883b391_32 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列文明行为规范：", ["着装整洁，举止得体，语言文明，不得大声喧哗，不得说脏话粗话，不得高声接打电话，不得在公共场所袒胸赤膊，不得躺卧公共座椅", "拾金不昧，主动归还他人遗失物，不得据为己有", "在公共场所进行文体娱乐、健身、商业促销等活动，应当符合环境噪声管理有关规定，合理选择时间，控制音量，不得危及他人人身安全，不得影响他人正常工作、生活和学习", "文明养犬，携犬外出牵绳，及时清理犬便，不得无证养犬，不得遗弃、虐待宠物，不得干扰他人正常生活，不得危及他人人身安全", "等候服务时，遵守秩序，依次排队，不得插队、拥挤、捎带、越黄线", "文明观看电影、比赛和演展等活动，保持安静，服从管理，爱护场地设施和卫生，尊重运动员、教练员、裁判员、演职员和其他观众，文明喝彩助威，离开时随身带走垃圾", "崇尚科学，反对封建迷信，抵制邪教，不得参与色情、赌博、吸毒、封建迷信等活动", "遇突发事件，服从现场指挥，配合应急处置，不得聚集、围观", "为未成年人健康成长营造良好的社会环境，不得在中小学校园周边开设互联网服务营业场所、电子游戏营业场所、经营性歌舞娱乐场所、成人用品经营场所等", "其他维护公共秩序的规范"]⟩
theorem rule_44829883b391_32 (e : Evidence) (k : Nat) (s : String) (h : check_44829883b391_32.items[k]? = some s) :
    (review check_44829883b391_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44829883b391_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_44829883b391_32 e k s h, applicable check_44829883b391_32 e k s h⟩
example : probes check_44829883b391_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十四条（节选）　旅游者、旅游经营者应当共创文明旅游环境，遵守下列文明行为规范：（一）旅行社、导游、领队等应当遵守职业道德、维护行业形象、文明诚信服务，引导旅游者健康、文明旅游；（二）服从景区景点引导、管理，爱护景区环境设施、花草树木，不得乱扔垃圾，不得从事危及他人以及自身人身安全的活动，不得破坏名胜古迹、珍贵文物、古树名木和其他历史文化遗产；（三）尊重当地风俗习惯、文化传统，不得随意刻划、涂画、张贴，不得损坏景区景观、文物古迹和旅游设施，不得攀爬触摸文物，不得违反规定拍照摄像、野外宿营就餐，不得遗留垃圾，不得污染破坏环境；（四）尊重英雄人物和历史文化名人，在瞻仰、参观英雄烈士纪念设施、红色文化遗址、历史文化名人故居时，应当遵守礼仪规范和参观秩序，不得从事有损革命遗址和纪念设施环境、氛围的活动；（五）遵守出国(境)旅游文明行为指南，维护国家形象；（六）其他文明旅游的规范。
逐项履行核对
-/
def check_44829883b391_34 : Rule := ⟨.duty, "旅游者、旅游经营者应当共创文明旅游环境，遵守下列文明行为规范：", ["旅行社、导游、领队等应当遵守职业道德、维护行业形象、文明诚信服务，引导旅游者健康、文明旅游", "服从景区景点引导、管理，爱护景区环境设施、花草树木，不得乱扔垃圾，不得从事危及他人以及自身人身安全的活动，不得破坏名胜古迹、珍贵文物、古树名木和其他历史文化遗产", "尊重当地风俗习惯、文化传统，不得随意刻划、涂画、张贴，不得损坏景区景观、文物古迹和旅游设施，不得攀爬触摸文物，不得违反规定拍照摄像、野外宿营就餐，不得遗留垃圾，不得污染破坏环境", "尊重英雄人物和历史文化名人，在瞻仰、参观英雄烈士纪念设施、红色文化遗址、历史文化名人故居时，应当遵守礼仪规范和参观秩序，不得从事有损革命遗址和纪念设施环境、氛围的活动", "遵守出国(境)旅游文明行为指南，维护国家形象", "其他文明旅游的规范"]⟩
theorem rule_44829883b391_34 (e : Evidence) (k : Nat) (s : String) (h : check_44829883b391_34.items[k]? = some s) :
    (review check_44829883b391_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44829883b391_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_44829883b391_34 e k s h, applicable check_44829883b391_34 e k s h⟩
example : probes check_44829883b391_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十五条（节选）　经营者应当文明经商，遵守下列文明行为规范：（一）诚信经营，诚信服务，明码标价，履行约定和法定义务，保护消费者合法权益，不得销售假冒伪劣商品，不得欺诈、误导或者强迫消费者消费；（二）遵守工作制度和操作规范，尊重服务对象，提高服务水平，遵守职业道德，不得泄露、出售或者非法向他人提供消费者个人信息；（三）遵守公共管理秩序，不得擅自占用城市建成区道路、广场、桥梁、人行天桥、地下通道或者其他公共场所设摊经营、兜售物品；（四）文明宣传，不得违反规定设置门店招牌、户外广告牌、标语牌、橱窗、显示屏幕等，不得使用高音喇叭或者通过其他高噪声的方式招揽顾客；（五）其他文明经商的规范。
逐项履行核对
-/
def check_44829883b391_35 : Rule := ⟨.duty, "经营者应当文明经商，遵守下列文明行为规范：", ["诚信经营，诚信服务，明码标价，履行约定和法定义务，保护消费者合法权益，不得销售假冒伪劣商品，不得欺诈、误导或者强迫消费者消费", "遵守工作制度和操作规范，尊重服务对象，提高服务水平，遵守职业道德，不得泄露、出售或者非法向他人提供消费者个人信息", "遵守公共管理秩序，不得擅自占用城市建成区道路、广场、桥梁、人行天桥、地下通道或者其他公共场所设摊经营、兜售物品", "文明宣传，不得违反规定设置门店招牌、户外广告牌、标语牌、橱窗、显示屏幕等，不得使用高音喇叭或者通过其他高噪声的方式招揽顾客", "其他文明经商的规范"]⟩
theorem rule_44829883b391_35 (e : Evidence) (k : Nat) (s : String) (h : check_44829883b391_35.items[k]? = some s) :
    (review check_44829883b391_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44829883b391_35 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_44829883b391_35 e k s h, applicable check_44829883b391_35 e k s h⟩
example : probes check_44829883b391_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十七条（节选）　居民应当维护社区和谐，遵守下列文明行为规范：（一）维护社区安全，不得在屋顶、阳台外、窗外、平台等空间悬挂或者堆放危及他人安全的物品，不得占用、堵塞、封闭消防通道和疏散通道，不得违反规定搭建建筑物或者构筑物；（二）维护邻里和谐，不得违反规定进行房屋装饰装修，控制家庭室内活动噪声，不得利用住宅、储藏室、车库等从事经营或者其他活动，不得在共用走道、楼梯间、安全出口处等公共区域为电动车充电，避免干扰他人正常生活；（三）爱护小区环境，积极参与楼院、社区的绿化、美化活动，不得向建筑物外抖物扬尘，不得在禁养区饲养家畜家禽，不得在小区绿地种植瓜果蔬菜；（四）其他维护社区和谐的规范。
逐项履行核对
-/
def check_44829883b391_37 : Rule := ⟨.duty, "居民应当维护社区和谐，遵守下列文明行为规范：", ["维护社区安全，不得在屋顶、阳台外、窗外、平台等空间悬挂或者堆放危及他人安全的物品，不得占用、堵塞、封闭消防通道和疏散通道，不得违反规定搭建建筑物或者构筑物", "维护邻里和谐，不得违反规定进行房屋装饰装修，控制家庭室内活动噪声，不得利用住宅、储藏室、车库等从事经营或者其他活动，不得在共用走道、楼梯间、安全出口处等公共区域为电动车充电，避免干扰他人正常生活", "爱护小区环境，积极参与楼院、社区的绿化、美化活动，不得向建筑物外抖物扬尘，不得在禁养区饲养家畜家禽，不得在小区绿地种植瓜果蔬菜", "其他维护社区和谐的规范"]⟩
theorem rule_44829883b391_37 (e : Evidence) (k : Nat) (s : String) (h : check_44829883b391_37.items[k]? = some s) :
    (review check_44829883b391_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44829883b391_37 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_44829883b391_37 e k s h, applicable check_44829883b391_37 e k s h⟩
example : probes check_44829883b391_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十四条（节选）　生活垃圾分类投放管理责任人应当履行下列职责:（一）建立生活垃圾分类日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等；（二）按照相关标准规范，设置生活垃圾分类收集容器，并保持收集容器完好及周边环境整洁；（三）开展生活垃圾分类知识宣传，指导生活垃圾投放人分类投放；（四）监督检查责任区内生活垃圾分类投放情况，纠正不符合生活垃圾分类投放要求的行为；（五）建立生活垃圾分类投放管理台账，记录责任范围内实际产生的生活垃圾的种类、数量、运输单位、去向等情况；（六）将达到分类标准的生活垃圾交由符合要求的单位收集、运输；（七）法律、法规规定的其他工作。
逐项履行核对
-/
def check_49cfae28f287_34 : Rule := ⟨.duty, "生活垃圾分类投放管理责任人应当履行下列职责:", ["建立生活垃圾分类日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等", "按照相关标准规范，设置生活垃圾分类收集容器，并保持收集容器完好及周边环境整洁", "开展生活垃圾分类知识宣传，指导生活垃圾投放人分类投放", "监督检查责任区内生活垃圾分类投放情况，纠正不符合生活垃圾分类投放要求的行为", "建立生活垃圾分类投放管理台账，记录责任范围内实际产生的生活垃圾的种类、数量、运输单位、去向等情况", "将达到分类标准的生活垃圾交由符合要求的单位收集、运输", "法律、法规规定的其他工作"]⟩
theorem rule_49cfae28f287_34 (e : Evidence) (k : Nat) (s : String) (h : check_49cfae28f287_34.items[k]? = some s) :
    (review check_49cfae28f287_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_49cfae28f287_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_49cfae28f287_34 e k s h, applicable check_49cfae28f287_34 e k s h⟩
example : probes check_49cfae28f287_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十六条（节选）　市、县（区）生活垃圾分类管理部门履行下列生活垃圾监督管理职责：（一）制定生活垃圾分类管理相关制度;（二）组织生活垃圾分类指导、监督、考核、评价相关工作；（三）对生活垃圾收集、运输、处理单位的作业水平、服务质量、安全生产等情况进行定期监督检查，并及时向社会公开检查情况，并按年度对生活垃圾收运单位、处理单位进行绩效评价;（四）紧急情况下对生活垃圾收运单位、处理单位进行应急管理和调度;（五）受理社会公众对生活垃圾管理活动的投诉;（六）法律、法规规定的其他监督管理职责。
逐项分工核对
-/
def check_49cfae28f287_46 : Rule := ⟨.responsibility, "市、县（区）生活垃圾分类管理部门履行下列生活垃圾监督管理职责：", ["制定生活垃圾分类管理相关制度", "组织生活垃圾分类指导、监督、考核、评价相关工作", "对生活垃圾收集、运输、处理单位的作业水平、服务质量、安全生产等情况进行定期监督检查，并及时向社会公开检查情况，并按年度对生活垃圾收运单位、处理单位进行绩效评价", "紧急情况下对生活垃圾收运单位、处理单位进行应急管理和调度", "受理社会公众对生活垃圾管理活动的投诉", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_49cfae28f287_46 (e : Evidence) (k : Nat) (s : String) (h : check_49cfae28f287_46.items[k]? = some s) :
    (review check_49cfae28f287_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_49cfae28f287_46 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_49cfae28f287_46 e k s h, applicable check_49cfae28f287_46 e k s h⟩
example : probes check_49cfae28f287_46 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十二条（节选）　举荐、申报确认见义勇为人员应当如实提供下列材料：（一）见义勇为人员身份证明；（二）见义勇为事迹材料；（三）其他可以证明见义勇为行为的材料。
逐项履行核对
-/
def check_510a1c28f8af_12 : Rule := ⟨.duty, "举荐、申报确认见义勇为人员应当如实提供下列材料：", ["见义勇为人员身份证明", "见义勇为事迹材料", "其他可以证明见义勇为行为的材料"]⟩
theorem rule_510a1c28f8af_12 (e : Evidence) (k : Nat) (s : String) (h : check_510a1c28f8af_12.items[k]? = some s) :
    (review check_510a1c28f8af_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_510a1c28f8af_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_510a1c28f8af_12 e k s h, applicable check_510a1c28f8af_12 e k s h⟩
example : probes check_510a1c28f8af_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
