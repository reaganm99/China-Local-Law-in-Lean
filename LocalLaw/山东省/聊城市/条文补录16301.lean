import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第四十八条（节选）　本条例下列用语的含义：（一）供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为。（二）供热企业，是指从事供热生产经营的单位，包括拥有热源并直接向用户供热的单位以及外购热源向用户转供热的单位。
按引导语核对前两项的归属
-/
def check_4e48627bf47d_48 : Rule :=
  ⟨"本条例下列用语的含义", .member, "供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为", "供热企业，是指从事供热生产经营的单位，包括拥有热源并直接向用户供热的单位以及外购热源向用户转供热的单位"⟩
theorem rule_4e48627bf47d_48 (e : Evidence) (i : Position) :
    review check_4e48627bf47d_48 e i = .listed ↔
    e.applies check_4e48627bf47d_48 i (words check_4e48627bf47d_48 i) = .yes ∧
    e.fact check_4e48627bf47d_48 i (words check_4e48627bf47d_48 i) = .yes :=
  positive_iff check_4e48627bf47d_48 e i
example : tests check_4e48627bf47d_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第十九条（节选）　养犬信息管理系统应当生成犬只信息电子档案，记载下列事项:（一）养犬人姓名（名称）、住所（驻地）、联系方式；（二）犬只的品种、出生时间、主要体貌特征和照片；
按引导语核对前两项的归属
-/
def check_9ff6b7dfdd39_19 : Rule :=
  ⟨"养犬信息管理系统应当生成犬只信息电子档案，记载下列事项", .member, "养犬人姓名（名称）、住所（驻地）、联系方式", "犬只的品种、出生时间、主要体貌特征和照片"⟩
theorem rule_9ff6b7dfdd39_19 (e : Evidence) (i : Position) :
    review check_9ff6b7dfdd39_19 e i = .listed ↔
    e.applies check_9ff6b7dfdd39_19 i (words check_9ff6b7dfdd39_19 i) = .yes ∧
    e.fact check_9ff6b7dfdd39_19 i (words check_9ff6b7dfdd39_19 i) = .yes :=
  positive_iff check_9ff6b7dfdd39_19 e i
example : tests check_9ff6b7dfdd39_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十八条（节选）　在历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落保护范围内禁止下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_3fcc33cad437_38 : Rule :=
  ⟨"在历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落保护范围内禁止下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_3fcc33cad437_38 (e : Evidence) (i : Position) :
    review check_3fcc33cad437_38 e i = .prohibited ↔
    e.applies check_3fcc33cad437_38 i (words check_3fcc33cad437_38 i) = .yes ∧
    e.fact check_3fcc33cad437_38 i (words check_3fcc33cad437_38 i) = .yes :=
  positive_iff check_3fcc33cad437_38 e i
example : tests check_3fcc33cad437_38 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十九条（节选）　在历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物、历史建筑和传统风貌建筑；制定保护方案，依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；
按引导语核对前两项的归属
-/
def check_3fcc33cad437_39 : Rule :=
  ⟨"在历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物、历史建筑和传统风貌建筑；制定保护方案，依照有关法律、法规的规定办理相关手续", .member, "改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动"⟩
theorem rule_3fcc33cad437_39 (e : Evidence) (i : Position) :
    review check_3fcc33cad437_39 e i = .listed ↔
    e.applies check_3fcc33cad437_39 i (words check_3fcc33cad437_39 i) = .yes ∧
    e.fact check_3fcc33cad437_39 i (words check_3fcc33cad437_39 i) = .yes :=
  positive_iff check_3fcc33cad437_39 e i
example : tests check_3fcc33cad437_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十四条（节选）　禁止下列破坏大运河文化遗产的行为：（一）刻划、涂污或者损坏文物；（二）擅自迁移、拆除不可移动文物；
按引导语核对前两项禁止事项
-/
def check_3f97e241c666_24 : Rule :=
  ⟨"禁止下列破坏大运河文化遗产的行为", .ban, "刻划、涂污或者损坏文物", "擅自迁移、拆除不可移动文物"⟩
theorem rule_3f97e241c666_24 (e : Evidence) (i : Position) :
    review check_3f97e241c666_24 e i = .prohibited ↔
    e.applies check_3f97e241c666_24 i (words check_3f97e241c666_24 i) = .yes ∧
    e.fact check_3f97e241c666_24 i (words check_3f97e241c666_24 i) = .yes :=
  positive_iff check_3f97e241c666_24 e i
example : tests check_3f97e241c666_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第八条（节选）　公民在公共场所应当自觉遵守公共秩序，爱护公共设施，维护公共环境卫生，并遵守以下规定：（一）衣着得体，举止端庄，用语礼貌，不袒胸露背，不躺卧座椅，不大声喧哗，不说脏话，文明接打电话；（二）购买商品和等候服务时依次排队，不加塞，不拥挤，不捎带，不越等待黄线；
按引导语核对前两项义务
-/
def check_fe26c23acc48_8 : Rule :=
  ⟨"公民在公共场所应当自觉遵守公共秩序，爱护公共设施，维护公共环境卫生，并遵守以下规定", .must, "衣着得体，举止端庄，用语礼貌，不袒胸露背，不躺卧座椅，不大声喧哗，不说脏话，文明接打电话", "购买商品和等候服务时依次排队，不加塞，不拥挤，不捎带，不越等待黄线"⟩
theorem rule_fe26c23acc48_8 (e : Evidence) (i : Position) :
    review check_fe26c23acc48_8 e i = .fulfilled ↔
    e.applies check_fe26c23acc48_8 i (words check_fe26c23acc48_8 i) = .yes ∧
    e.fact check_fe26c23acc48_8 i (words check_fe26c23acc48_8 i) = .yes :=
  positive_iff check_fe26c23acc48_8 e i
example : tests check_fe26c23acc48_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第十七条（节选）　公民应当自觉遵守下列社区文明行为规范：（一）邻里之间和睦相处，团结互助，不干扰他人正常生活；（二）爱护公共环境，积极参与楼院、社区的绿化、美化活动，不侵占公共绿地等场地；
按引导语核对前两项义务
-/
def check_fe26c23acc48_17 : Rule :=
  ⟨"公民应当自觉遵守下列社区文明行为规范", .must, "邻里之间和睦相处，团结互助，不干扰他人正常生活", "爱护公共环境，积极参与楼院、社区的绿化、美化活动，不侵占公共绿地等场地"⟩
theorem rule_fe26c23acc48_17 (e : Evidence) (i : Position) :
    review check_fe26c23acc48_17 e i = .fulfilled ↔
    e.applies check_fe26c23acc48_17 i (words check_fe26c23acc48_17 i) = .yes ∧
    e.fact check_fe26c23acc48_17 i (words check_fe26c23acc48_17 i) = .yes :=
  positive_iff check_fe26c23acc48_17 e i
example : tests check_fe26c23acc48_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十八条（节选）　文物执法人员实施监督检查可以依法采取下列措施，有关组织和个人应当配合，不得拒绝、妨碍：（一）进入现场；（二）查阅、调阅、复制有关资料；
按引导语核对前两项的归属
-/
def check_306def16cd77_38 : Rule :=
  ⟨"文物执法人员实施监督检查可以依法采取下列措施，有关组织和个人应当配合，不得拒绝、妨碍", .member, "进入现场", "查阅、调阅、复制有关资料"⟩
theorem rule_306def16cd77_38 (e : Evidence) (i : Position) :
    review check_306def16cd77_38 e i = .listed ↔
    e.applies check_306def16cd77_38 i (words check_306def16cd77_38 i) = .yes ∧
    e.fact check_306def16cd77_38 i (words check_306def16cd77_38 i) = .yes :=
  positive_iff check_306def16cd77_38 e i
example : tests check_306def16cd77_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第四十五条（节选）　文物主管部门和其他行政机关及其工作人员在文物保护管理中有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，移送监察或者司法机关：（一）违法实施行政许可、行政处罚或者违法采取行政强制措施的；（二）发现文物违法行为不予查处的；
按引导语核对前两项的归属
-/
def check_306def16cd77_45 : Rule :=
  ⟨"文物主管部门和其他行政机关及其工作人员在文物保护管理中有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，移送监察或者司法机关", .member, "违法实施行政许可、行政处罚或者违法采取行政强制措施的", "发现文物违法行为不予查处的"⟩
theorem rule_306def16cd77_45 (e : Evidence) (i : Position) :
    review check_306def16cd77_45 e i = .listed ↔
    e.applies check_306def16cd77_45 i (words check_306def16cd77_45 i) = .yes ∧
    e.fact check_306def16cd77_45 i (words check_306def16cd77_45 i) = .yes :=
  positive_iff check_306def16cd77_45 e i
example : tests check_306def16cd77_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十六条（节选）　生态环境主管部门和其他负有水生态环境保护监督管理职责的部门，应当通过生态环境主管部门的网站或者其他便于公众知晓的方式，及时公开下列信息：（一）水生态环境质量；（二）各级河湖长名单；
按引导语核对前两项的归属
-/
def check_c05b328b2e02_16 : Rule :=
  ⟨"生态环境主管部门和其他负有水生态环境保护监督管理职责的部门，应当通过生态环境主管部门的网站或者其他便于公众知晓的方式，及时公开下列信息", .member, "水生态环境质量", "各级河湖长名单"⟩
theorem rule_c05b328b2e02_16 (e : Evidence) (i : Position) :
    review check_c05b328b2e02_16 e i = .listed ↔
    e.applies check_c05b328b2e02_16 i (words check_c05b328b2e02_16 i) = .yes ∧
    e.fact check_c05b328b2e02_16 i (words check_c05b328b2e02_16 i) = .yes :=
  positive_iff check_c05b328b2e02_16 e i
example : tests check_c05b328b2e02_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十条（节选）　消防救援部门履行下列消防安全职责：（一）承担综合性消防救援工作，指挥调度相关灾害事故救援行动；（二）依法行使消防安全综合监管职能，承担火灾预防、消防监督执法和火灾事故调查处理工作；
按引导语核对前两项义务
-/
def check_3c46f8904565_10 : Rule :=
  ⟨"消防救援部门履行下列消防安全职责", .must, "承担综合性消防救援工作，指挥调度相关灾害事故救援行动", "依法行使消防安全综合监管职能，承担火灾预防、消防监督执法和火灾事故调查处理工作"⟩
theorem rule_3c46f8904565_10 (e : Evidence) (i : Position) :
    review check_3c46f8904565_10 e i = .fulfilled ↔
    e.applies check_3c46f8904565_10 i (words check_3c46f8904565_10 i) = .yes ∧
    e.fact check_3c46f8904565_10 i (words check_3c46f8904565_10 i) = .yes :=
  positive_iff check_3c46f8904565_10 e i
example : tests check_3c46f8904565_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十六条（节选）　人员密集场所应当采用广播或者在醒目位置设置视频、警示牌等形式，向公众提示下列事项：（一）场所消防安全注意事项；（二）场所安全逃生路线、安全出口的具体位置以及正确逃生、自救的方法；
按引导语核对前两项的归属
-/
def check_3c46f8904565_26 : Rule :=
  ⟨"人员密集场所应当采用广播或者在醒目位置设置视频、警示牌等形式，向公众提示下列事项", .member, "场所消防安全注意事项", "场所安全逃生路线、安全出口的具体位置以及正确逃生、自救的方法"⟩
theorem rule_3c46f8904565_26 (e : Evidence) (i : Position) :
    review check_3c46f8904565_26 e i = .listed ↔
    e.applies check_3c46f8904565_26 i (words check_3c46f8904565_26 i) = .yes ∧
    e.fact check_3c46f8904565_26 i (words check_3c46f8904565_26 i) = .yes :=
  positive_iff check_3c46f8904565_26 e i
example : tests check_3c46f8904565_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第十三条（节选）　物业服务区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外；（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
按引导语核对前两项的归属
-/
def check_1d5ed61d42c6_13 : Rule :=
  ⟨"物业服务区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外", "占用业主共有的道路或者其他场地用于停放汽车的车位"⟩
theorem rule_1d5ed61d42c6_13 (e : Evidence) (i : Position) :
    review check_1d5ed61d42c6_13 e i = .listed ↔
    e.applies check_1d5ed61d42c6_13 i (words check_1d5ed61d42c6_13 i) = .yes ∧
    e.fact check_1d5ed61d42c6_13 i (words check_1d5ed61d42c6_13 i) = .yes :=
  positive_iff check_1d5ed61d42c6_13 e i
example : tests check_1d5ed61d42c6_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第三十条（节选）　物业服务内容主要包括下列事项：（一）物业共用部位、共用设施设备的使用、管理和维护；（二）公共绿化的维护；
按引导语核对前两项的归属
-/
def check_1d5ed61d42c6_30 : Rule :=
  ⟨"物业服务内容主要包括下列事项", .member, "物业共用部位、共用设施设备的使用、管理和维护", "公共绿化的维护"⟩
theorem rule_1d5ed61d42c6_30 (e : Evidence) (i : Position) :
    review check_1d5ed61d42c6_30 e i = .listed ↔
    e.applies check_1d5ed61d42c6_30 i (words check_1d5ed61d42c6_30 i) = .yes ∧
    e.fact check_1d5ed61d42c6_30 i (words check_1d5ed61d42c6_30 i) = .yes :=
  positive_iff check_1d5ed61d42c6_30 e i
example : tests check_1d5ed61d42c6_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十三条（节选）　业主、物业使用人应当合理、安全、文明使用物业，不得有下列行为：（一）损坏或者擅自改变房屋承重结构、主体结构和门窗位置，超荷载存放物品；（二）违反规定装饰装修；
按引导语核对前两项的归属
-/
def check_1d5ed61d42c6_43 : Rule :=
  ⟨"业主、物业使用人应当合理、安全、文明使用物业，不得有下列行为", .member, "损坏或者擅自改变房屋承重结构、主体结构和门窗位置，超荷载存放物品", "违反规定装饰装修"⟩
theorem rule_1d5ed61d42c6_43 (e : Evidence) (i : Position) :
    review check_1d5ed61d42c6_43 e i = .listed ↔
    e.applies check_1d5ed61d42c6_43 i (words check_1d5ed61d42c6_43 i) = .yes ∧
    e.fact check_1d5ed61d42c6_43 i (words check_1d5ed61d42c6_43 i) = .yes :=
  positive_iff check_1d5ed61d42c6_43 e i
example : tests check_1d5ed61d42c6_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
