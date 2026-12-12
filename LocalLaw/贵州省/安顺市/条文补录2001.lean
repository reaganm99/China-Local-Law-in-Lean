import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第九条（节选）　申请和推荐亚鲁王非物质文化遗产代表性项目的代表性传承人，应当向县级以上人民政府非物质文化遗产主管部门提交下列真实、准确的材料：（一）申请人或者被推荐人的基本情况；（二）亚鲁王非物质文化遗产的传承谱系以及申请人或者被推荐人的学艺与传承经历；（三）申请人或者被推荐人的技艺特点、成就及相关的证明材料；（四）申请人或者被推荐人持有亚鲁王非物质文化遗产相关实物、资料的情况；（五）其他说明申请人或者被推荐人的材料。
清单义务适用
-/
def check_4ffdf117a502_9 : Rule := ⟨.duty, "申请和推荐亚鲁王非物质文化遗产代表性项目的代表性传承人，应当向县级以上人民政府非物质文化遗产主管部门提交下列真实、准确的材料：", ["申请人或者被推荐人的基本情况", "亚鲁王非物质文化遗产的传承谱系以及申请人或者被推荐人的学艺与传承经历", "申请人或者被推荐人的技艺特点、成就及相关的证明材料", "申请人或者被推荐人持有亚鲁王非物质文化遗产相关实物、资料的情况", "其他说明申请人或者被推荐人的材料"]⟩
theorem rule_4ffdf117a502_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_4ffdf117a502_9.items[k]? = some s) (a : eligible e s) :
    review check_4ffdf117a502_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4ffdf117a502_9 e k s h a
example : tests check_4ffdf117a502_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十条（节选）　亚鲁王非物质文化遗产代表性项目的代表性传承人，享有以下权利：（一）享受人民政府规定的传承补贴；（二）开展传艺、讲学、学术研究、交流等活动；（三）按照师承形式或者其他方式选择、培养传承人；（四）参加有关活动取得相应的报酬；（五）其他与亚鲁王非物质文化遗产保护、管理、传承和利用相关的权利。
清单权利适用
-/
def check_4ffdf117a502_10 : Rule := ⟨.right, "亚鲁王非物质文化遗产代表性项目的代表性传承人，享有以下权利：", ["享受人民政府规定的传承补贴", "开展传艺、讲学、学术研究、交流等活动", "按照师承形式或者其他方式选择、培养传承人", "参加有关活动取得相应的报酬", "其他与亚鲁王非物质文化遗产保护、管理、传承和利用相关的权利"]⟩
theorem rule_4ffdf117a502_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_4ffdf117a502_10.items[k]? = some s) (a : eligible e s) :
    review check_4ffdf117a502_10 e (k+1) = resolve .right (e.acted s) :=
  applicable check_4ffdf117a502_10 e k s h a
example : tests check_4ffdf117a502_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三条（节选）　制定地方性法规应当遵循以下原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导；（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；（三）符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触，依照法定权限和程序，维护社会主义法制的统一、尊严、权威；（四）坚持和发展全过程人民民主，体现人民意志，保障人民多形式、多途径参与立法活动，尊重和保障人权，保障和促进社会公平正义；（五）适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；（六）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用；（七）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；（八）法规规范应当明确、具体，从本市实际出发，体现地方特色，解决突出问题，具有实施性、补充性、探索性。
清单义务适用
-/
def check_f014f29b09b3_3 : Rule := ⟨.duty, "制定地方性法规应当遵循以下原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念", "符合宪法的规定、原则和精神，不得与宪法、法律、行政法规和省地方性法规相抵触，依照法定权限和程序，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，体现人民意志，保障人民多形式、多途径参与立法活动，尊重和保障人权，保障和促进社会公平正义", "适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", "坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用", "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设", "法规规范应当明确、具体，从本市实际出发，体现地方特色，解决突出问题，具有实施性、补充性、探索性"]⟩
theorem rule_f014f29b09b3_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_f014f29b09b3_3.items[k]? = some s) (a : eligible e s) :
    review check_f014f29b09b3_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f014f29b09b3_3 e k s h a
example : tests check_f014f29b09b3_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十二条（节选）　法规草案的起草，应当符合以下要求：（一）不与上位法相抵触；（二）与本市地方性法规相协调；（三）行政许可、行政强制、行政处罚依法设置；（四）规定明确、具体，便于实施；（五）符合立法技术规范。
清单义务适用
-/
def check_f014f29b09b3_12 : Rule := ⟨.duty, "法规草案的起草，应当符合以下要求：", ["不与上位法相抵触", "与本市地方性法规相协调", "行政许可、行政强制、行政处罚依法设置", "规定明确、具体，便于实施", "符合立法技术规范"]⟩
theorem rule_f014f29b09b3_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_f014f29b09b3_12.items[k]? = some s) (a : eligible e s) :
    review check_f014f29b09b3_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f014f29b09b3_12 e k s h a
example : tests check_f014f29b09b3_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第九条（节选）　国家公职人员应当遵守下列公务文明行为规范：（一）着装规范、整洁、得体；（二）言谈文明、举止文雅、态度温和，写规范字、讲普通话；（三）公正、公平对待管理、服务对象；（四）主动出示工作证件表明身份；（五）其他公务文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_9 : Rule := ⟨.duty, "国家公职人员应当遵守下列公务文明行为规范：", ["着装规范、整洁、得体", "言谈文明、举止文雅、态度温和，写规范字、讲普通话", "公正、公平对待管理、服务对象", "主动出示工作证件表明身份", "其他公务文明的行为规范"]⟩
theorem rule_edc6d03ca419_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_9.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_9 e k s h a
example : tests check_edc6d03ca419_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十条（节选）　公民应当遵守下列公共秩序文明行为规范：（一）言谈举止文明，衣着大方得体；（二）等候服务有序排队，保持一米距离，文明礼让；（三）乘厢式电梯先出后进，上下楼梯靠右通行；（四）在图书馆、博物馆、影剧院、医院等公共场所保持安静，交谈时，不影响他人；（五）开展体育运动、文艺表演、商业展销等活动，合理使用场地、设施、设备，不影响他人正常生活、工作和学习；（六）文明就医就诊，尊重医学规律和医务人员，配合开展诊疗活动，通过合法途径解决医疗纠纷；（七）遇到突发事件，听从现场指挥，配合应急处置，有序疏散；（八）其他公共秩序文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_10 : Rule := ⟨.duty, "公民应当遵守下列公共秩序文明行为规范：", ["言谈举止文明，衣着大方得体", "等候服务有序排队，保持一米距离，文明礼让", "乘厢式电梯先出后进，上下楼梯靠右通行", "在图书馆、博物馆、影剧院、医院等公共场所保持安静，交谈时，不影响他人", "开展体育运动、文艺表演、商业展销等活动，合理使用场地、设施、设备，不影响他人正常生活、工作和学习", "文明就医就诊，尊重医学规律和医务人员，配合开展诊疗活动，通过合法途径解决医疗纠纷", "遇到突发事件，听从现场指挥，配合应急处置，有序疏散", "其他公共秩序文明的行为规范"]⟩
theorem rule_edc6d03ca419_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_10.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_10 e k s h a
example : tests check_edc6d03ca419_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十一条（节选）　公民应当遵守下列交通出行文明行为规范：（一）乘坐公共交通工具时，不外放电子设备声音，不得妨碍安全驾驶；（二）乘坐公共交通工具有序候车，先下后上，主动为老、弱、病、孕、幼、残等行动不便的乘客让座；（三）机动车、非机动车雨天行驶或者通过积水路段、学校路段和厂区、居民区、村寨时，要减速慢行、礼让行人、规范使用喇叭和灯光；（四）使用和停放公共交通工具，不得占用消防通道、机动车道、人行道、绿道、绿地、隔离带、无障碍设施停放处，不得随意弃置，不得妨碍车辆及行人正常通行；（五）在公共交通工具内，不食用有刺激性气味的食物；（六）公交车、出租车、网约车驾驶人语言文明、规范服务；（七）其他交通出行文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_11 : Rule := ⟨.duty, "公民应当遵守下列交通出行文明行为规范：", ["乘坐公共交通工具时，不外放电子设备声音，不得妨碍安全驾驶", "乘坐公共交通工具有序候车，先下后上，主动为老、弱、病、孕、幼、残等行动不便的乘客让座", "机动车、非机动车雨天行驶或者通过积水路段、学校路段和厂区、居民区、村寨时，要减速慢行、礼让行人、规范使用喇叭和灯光", "使用和停放公共交通工具，不得占用消防通道、机动车道、人行道、绿道、绿地、隔离带、无障碍设施停放处，不得随意弃置，不得妨碍车辆及行人正常通行", "在公共交通工具内，不食用有刺激性气味的食物", "公交车、出租车、网约车驾驶人语言文明、规范服务", "其他交通出行文明的行为规范"]⟩
theorem rule_edc6d03ca419_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_11.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_11 e k s h a
example : tests check_edc6d03ca419_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十三条（节选）　公民应当遵守下列生态环境文明行为规范：（一）节约土地资源，节地生态安葬；（二）自觉使用节能、可循环、可重复使用的环保产品；（三）不向河流、湖泊、山塘、沟渠等水体排放污水、排泄物、污染物，或者倾倒垃圾；（四）不损毁植被、绿地、花草、藤蔓，不破坏生态林、景观林等；（五）不食用野生动物，不使用野生动物制品；（六）其他生态环境文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_13 : Rule := ⟨.duty, "公民应当遵守下列生态环境文明行为规范：", ["节约土地资源，节地生态安葬", "自觉使用节能、可循环、可重复使用的环保产品", "不向河流、湖泊、山塘、沟渠等水体排放污水、排泄物、污染物，或者倾倒垃圾", "不损毁植被、绿地、花草、藤蔓，不破坏生态林、景观林等", "不食用野生动物，不使用野生动物制品", "其他生态环境文明的行为规范"]⟩
theorem rule_edc6d03ca419_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_13.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_13 e k s h a
example : tests check_edc6d03ca419_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十四条（节选）　公民应当遵守下列网络文明行为规范：（一）不编造、发布、传播虚假信息或者其他未经证实的信息；（二）自觉抵制虚假、恐怖、暴力、色情、低俗等有害身心健康的不良信息；（三）不转发、转载和宣传内容低俗、迷信、淫秽的信息；（四）网络发言使用文明语言；（五）不泄露他人的居住地、身份和通讯等个人信息；（六）其他网络文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_14 : Rule := ⟨.duty, "公民应当遵守下列网络文明行为规范：", ["不编造、发布、传播虚假信息或者其他未经证实的信息", "自觉抵制虚假、恐怖、暴力、色情、低俗等有害身心健康的不良信息", "不转发、转载和宣传内容低俗、迷信、淫秽的信息", "网络发言使用文明语言", "不泄露他人的居住地、身份和通讯等个人信息", "其他网络文明的行为规范"]⟩
theorem rule_edc6d03ca419_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_14.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_14 e k s h a
example : tests check_edc6d03ca419_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十五条（节选）　公民应当遵守下列居住小区文明行为规范：（一）邻里和谐，互助友爱；（二）支持、配合业主委员会、物业服务企业依法开展管理和服务；（三）爱护消防、物业等公用设备设施，不私拉乱接水、电、气、通讯等线路；（四）不占用居住小区内通道、绿地、林地等公共空间；（五）家庭聚会聚餐、娱乐、健身活动或者进行房屋装饰、装修，不得影响和妨碍他人正常的生活、学习、工作；（六）移风易俗，文明办理婚嫁、丧葬、祭祀活动；（七）不在阳台外、窗外等空间悬挂、摆放、晾晒物品；（八）不从建筑物内向外抛掷物品；（九）饲养宠物采取安全、卫生措施，避免伤害他人和影响公共环境；（十）其他居住小区文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_15 : Rule := ⟨.duty, "公民应当遵守下列居住小区文明行为规范：", ["邻里和谐，互助友爱", "支持、配合业主委员会、物业服务企业依法开展管理和服务", "爱护消防、物业等公用设备设施，不私拉乱接水、电、气、通讯等线路", "不占用居住小区内通道、绿地、林地等公共空间", "家庭聚会聚餐、娱乐、健身活动或者进行房屋装饰、装修，不得影响和妨碍他人正常的生活、学习、工作", "移风易俗，文明办理婚嫁、丧葬、祭祀活动", "不在阳台外、窗外等空间悬挂、摆放、晾晒物品", "不从建筑物内向外抛掷物品", "饲养宠物采取安全、卫生措施，避免伤害他人和影响公共环境", "其他居住小区文明的行为规范"]⟩
theorem rule_edc6d03ca419_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_15.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_15 e k s h a
example : tests check_edc6d03ca419_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十七条（节选）　公民应当遵守下列家庭文明行为规范：（一）培育和传承良好家风，弘扬家庭美德；（二）父母或者其他监护人要教育、引导未成年人遵守文明行为规范，养成文明行为习惯；（三）夫妻和睦，互敬互爱，尊老爱幼，勤俭持家；（四）孝敬、赡养父母，常回家探望、问候、照顾老人；（五）未达法定婚龄、不以夫妻名义共同生活；（六）其他家庭文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_17 : Rule := ⟨.duty, "公民应当遵守下列家庭文明行为规范：", ["培育和传承良好家风，弘扬家庭美德", "父母或者其他监护人要教育、引导未成年人遵守文明行为规范，养成文明行为习惯", "夫妻和睦，互敬互爱，尊老爱幼，勤俭持家", "孝敬、赡养父母，常回家探望、问候、照顾老人", "未达法定婚龄、不以夫妻名义共同生活", "其他家庭文明的行为规范"]⟩
theorem rule_edc6d03ca419_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_17.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_17 e k s h a
example : tests check_edc6d03ca419_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十八条（节选）　单位和个人应当遵守下列校园文明行为规范：（一）尊师重教、立德树人、团结友爱，培育厚重、笃学的校园文化，传承健康向上的校风、教风、学风；（二）幼儿园、中小学开展文明行为教育和实践活动，培养和提升儿童、学生的文明素养；（三）遵守教学秩序，维护校园环境，爱护教学设施；（四）关心、爱护未成年人的身心健康，建立并完善心理健康疏导机制；（五）其他校园文明的行为规范。
清单义务适用
-/
def check_edc6d03ca419_18 : Rule := ⟨.duty, "单位和个人应当遵守下列校园文明行为规范：", ["尊师重教、立德树人、团结友爱，培育厚重、笃学的校园文化，传承健康向上的校风、教风、学风", "幼儿园、中小学开展文明行为教育和实践活动，培养和提升儿童、学生的文明素养", "遵守教学秩序，维护校园环境，爱护教学设施", "关心、爱护未成年人的身心健康，建立并完善心理健康疏导机制", "其他校园文明的行为规范"]⟩
theorem rule_edc6d03ca419_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_edc6d03ca419_18.items[k]? = some s) (a : eligible e s) :
    review check_edc6d03ca419_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edc6d03ca419_18 e k s h a
example : tests check_edc6d03ca419_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
