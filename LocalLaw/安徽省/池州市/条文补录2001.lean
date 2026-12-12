import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十四条（节选）　物业服务企业应当履行以下义务：（一）提供清洁卫生、公共绿化补植养护、停车秩序维护等基本服务；（二）依法维护、管理物业管理区域内的消防、电梯等共用设施设备，排查建筑物、构筑物空中坠落等风险隐患；（三）建档保存物业有关资料；（四）及时向业主、物业使用人告知安全合理使用物业的注意事项；（五）按照规定每年公布物业服务费、公共收益的收支情况；（六）接受业主和业主委员会的监督，听取业主的意见和建议，改进和完善服务；（七）协助有关部门提供社区服务，开展社区文化和便民服务等活动；（八）及时向业主委员会、物业所在地街道办事处或者乡镇人民政府告知更换物业项目负责人情况；（九）法律、法规规定和物业服务合同约定的其他义务。
清单义务适用
-/
def check_d5f2004d02a6_34 : Rule := ⟨.duty, "物业服务企业应当履行以下义务：", ["提供清洁卫生、公共绿化补植养护、停车秩序维护等基本服务", "依法维护、管理物业管理区域内的消防、电梯等共用设施设备，排查建筑物、构筑物空中坠落等风险隐患", "建档保存物业有关资料", "及时向业主、物业使用人告知安全合理使用物业的注意事项", "按照规定每年公布物业服务费、公共收益的收支情况", "接受业主和业主委员会的监督，听取业主的意见和建议，改进和完善服务", "协助有关部门提供社区服务，开展社区文化和便民服务等活动", "及时向业主委员会、物业所在地街道办事处或者乡镇人民政府告知更换物业项目负责人情况", "法律、法规规定和物业服务合同约定的其他义务"]⟩
theorem rule_d5f2004d02a6_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5f2004d02a6_34.items[k]? = some s) (a : eligible e s) :
    review check_d5f2004d02a6_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d5f2004d02a6_34 e k s h a
example : tests check_d5f2004d02a6_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十七条（节选）　城市道路管理应当达到下列要求：（一）路面保持平整，附属设施完好、整洁，发生塌陷、损毁等情形的，及时修复；（二）交通信号灯、标志、标线、护栏、隔离墩、技术监控设备等交通设施的设置，符合国家标准和道路交通安全的相关规定；（三）经批准临时占用或者挖掘城市道路的，按照批准的时间、范围进行作业并及时恢复原状。
清单义务适用
-/
def check_9ddf1a8e5ec8_17 : Rule := ⟨.duty, "城市道路管理应当达到下列要求：", ["路面保持平整，附属设施完好、整洁，发生塌陷、损毁等情形的，及时修复", "交通信号灯、标志、标线、护栏、隔离墩、技术监控设备等交通设施的设置，符合国家标准和道路交通安全的相关规定", "经批准临时占用或者挖掘城市道路的，按照批准的时间、范围进行作业并及时恢复原状"]⟩
theorem rule_9ddf1a8e5ec8_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_17.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddf1a8e5ec8_17 e k s h a
example : tests check_9ddf1a8e5ec8_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十九条（节选）　城市功能照明和景观照明设施应当达到下列要求：（一）功能完好，节能环保；（二）开闭时间、开启率、完好率符合相关规定；（三）出现损坏的，及时修复；（四）同一条道路的路灯灯杆、灯具和光源的安装，做到统一、整齐、协调。
清单义务适用
-/
def check_9ddf1a8e5ec8_19 : Rule := ⟨.duty, "城市功能照明和景观照明设施应当达到下列要求：", ["功能完好，节能环保", "开闭时间、开启率、完好率符合相关规定", "出现损坏的，及时修复", "同一条道路的路灯灯杆、灯具和光源的安装，做到统一、整齐、协调"]⟩
theorem rule_9ddf1a8e5ec8_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_19.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddf1a8e5ec8_19 e k s h a
example : tests check_9ddf1a8e5ec8_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十二条（节选）　摊点管理应当达到下列要求：（一）在规定的地点、范围和时间内经营；（二）及时处理废弃物，保持场地卫生整洁；（三）其他市容市貌、环境卫生和道路交通管理要求。
清单义务适用
-/
def check_9ddf1a8e5ec8_22 : Rule := ⟨.duty, "摊点管理应当达到下列要求：", ["在规定的地点、范围和时间内经营", "及时处理废弃物，保持场地卫生整洁", "其他市容市貌、环境卫生和道路交通管理要求"]⟩
theorem rule_9ddf1a8e5ec8_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_22.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddf1a8e5ec8_22 e k s h a
example : tests check_9ddf1a8e5ec8_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十三条（节选）　报刊亭等亭棚的设置、使用应当达到下列要求：（一）按照批准的内容设置、使用，不得擅自改变用途，不得出亭经营；（二）招牌、标志、照明灯光及遮阳篷等附属设施，符合有关规定和技术规范；（三）保持外立面清洁，出现污损、毁坏等情形的，及时清洗、修复。
清单义务适用
-/
def check_9ddf1a8e5ec8_23 : Rule := ⟨.duty, "报刊亭等亭棚的设置、使用应当达到下列要求：", ["按照批准的内容设置、使用，不得擅自改变用途，不得出亭经营", "招牌、标志、照明灯光及遮阳篷等附属设施，符合有关规定和技术规范", "保持外立面清洁，出现污损、毁坏等情形的，及时清洗、修复"]⟩
theorem rule_9ddf1a8e5ec8_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_23.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddf1a8e5ec8_23 e k s h a
example : tests check_9ddf1a8e5ec8_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十四条（节选）　公共信息标识的管理应当达到下列要求：（一）标识设置符合国家、行业和地方标准，语言文字表述规范，城市窗口区域、旅游景点、宾馆饭店等场所有规范的外文提示；（二）标识出现污损、脱落等情形的，及时清洗、修复或者更新。
清单义务适用
-/
def check_9ddf1a8e5ec8_24 : Rule := ⟨.duty, "公共信息标识的管理应当达到下列要求：", ["标识设置符合国家、行业和地方标准，语言文字表述规范，城市窗口区域、旅游景点、宾馆饭店等场所有规范的外文提示", "标识出现污损、脱落等情形的，及时清洗、修复或者更新"]⟩
theorem rule_9ddf1a8e5ec8_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_24.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddf1a8e5ec8_24 e k s h a
example : tests check_9ddf1a8e5ec8_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十五条（节选）　户外广告的设置应当达到下列要求：（一）符合户外广告设置规划，与城市风貌和格局相协调，避免产生声光污染；（二）广告内容健康、文明、规范，符合社会公德，尊重民族习惯；（三）符合设置技术规范、安全技术标准；（四）利用公共产权资源的城市公共空间设置户外广告的，公共空间使用权通过招标、拍卖等公开出让方式取得。
清单义务适用
-/
def check_9ddf1a8e5ec8_25 : Rule := ⟨.duty, "户外广告的设置应当达到下列要求：", ["符合户外广告设置规划，与城市风貌和格局相协调，避免产生声光污染", "广告内容健康、文明、规范，符合社会公德，尊重民族习惯", "符合设置技术规范、安全技术标准", "利用公共产权资源的城市公共空间设置户外广告的，公共空间使用权通过招标、拍卖等公开出让方式取得"]⟩
theorem rule_9ddf1a8e5ec8_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_25.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ddf1a8e5ec8_25 e k s h a
example : tests check_9ddf1a8e5ec8_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十九条（节选）　城市管理行政主管部门和相关行政管理部门在城市管理行政执法中，可以依法采取下列措施：（一）向当事人和其他相关人员进行调查；（二）以勘验、拍照、录音、录像等方式现场取证；（三）查阅、调取、复制与违法行为有关的文书资料；（四）查封、扣押与违法行为有关的场所、设施或者财物；（五）法律、法规规定可以采取的其他措施。
清单许可适用
-/
def check_9ddf1a8e5ec8_49 : Rule := ⟨.option, "城市管理行政主管部门和相关行政管理部门在城市管理行政执法中，可以依法采取下列措施：", ["向当事人和其他相关人员进行调查", "以勘验、拍照、录音、录像等方式现场取证", "查阅、调取、复制与违法行为有关的文书资料", "查封、扣押与违法行为有关的场所、设施或者财物", "法律、法规规定可以采取的其他措施"]⟩
theorem rule_9ddf1a8e5ec8_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ddf1a8e5ec8_49.items[k]? = some s) (a : eligible e s) :
    review check_9ddf1a8e5ec8_49 e (k+1) = resolve .option (e.acted s) :=
  applicable check_9ddf1a8e5ec8_49 e k s h a
example : tests check_9ddf1a8e5ec8_49 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十条（节选）　禁止下列不文明行为：（一）行人乱穿马路、闯红灯、跨越隔离栏，通过路口或者横穿道路时浏览手持电子设备、嬉闹；（二）非机动车闯红灯、逆向行驶、骑行通过斑马线，不按规定车道通行；（三）机动车不按规定礼让行人，随意变道、加塞，滥用远光灯、乱鸣笛；（四）不按规定停放车辆；（五）未经批准在街道两侧或者公共场地堆放物料、摆摊设点、出店经营；（六）违规饲养烈性犬，携带犬只外出不束牵引带，不即时清除犬粪，养犬影响他人正常生活；（七）在禁烟场所吸烟；（八）乱倒乱扔垃圾，随地吐痰、便溺；（九）在城市公园和风景区水域清洗车辆、衣服、拖把等物品，在禁止区域游泳、垂钓；（十）违规私拉电线为助力车、电动车等充电，从建筑物、构筑物、车辆内向外抛撒物品；（十一）违规喷涂、张贴、发放宣传品；（十二）非法猎捕、交易、运输、食用野生动物；（十三）其他应当禁止的不文明行为。
清单禁止适用
-/
def check_13d2d2e04aa2_10 : Rule := ⟨.prohibition, "禁止下列不文明行为：", ["行人乱穿马路、闯红灯、跨越隔离栏，通过路口或者横穿道路时浏览手持电子设备、嬉闹", "非机动车闯红灯、逆向行驶、骑行通过斑马线，不按规定车道通行", "机动车不按规定礼让行人，随意变道、加塞，滥用远光灯、乱鸣笛", "不按规定停放车辆", "未经批准在街道两侧或者公共场地堆放物料、摆摊设点、出店经营", "违规饲养烈性犬，携带犬只外出不束牵引带，不即时清除犬粪，养犬影响他人正常生活", "在禁烟场所吸烟", "乱倒乱扔垃圾，随地吐痰、便溺", "在城市公园和风景区水域清洗车辆、衣服、拖把等物品，在禁止区域游泳、垂钓", "违规私拉电线为助力车、电动车等充电，从建筑物、构筑物、车辆内向外抛撒物品", "违规喷涂、张贴、发放宣传品", "非法猎捕、交易、运输、食用野生动物", "其他应当禁止的不文明行为"]⟩
theorem rule_13d2d2e04aa2_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_13d2d2e04aa2_10.items[k]? = some s) (a : eligible e s) :
    review check_13d2d2e04aa2_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_13d2d2e04aa2_10 e k s h a
example : tests check_13d2d2e04aa2_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十九条（节选）　市和县、区人民政府有关部门履行河道采砂监督管理职责时，在各自职责范围内可以采取下列措施：（一）要求相关单位或者个人提供有关文件、证照、资料；（二）要求相关单位或者个人就执行本条例的有关情况作出说明；（三）进入采区进行调查；（四）责令停止违法行为；（五）法律、法规规定的其他措施。
清单许可适用
-/
def check_5d04df693b27_29 : Rule := ⟨.option, "市和县、区人民政府有关部门履行河道采砂监督管理职责时，在各自职责范围内可以采取下列措施：", ["要求相关单位或者个人提供有关文件、证照、资料", "要求相关单位或者个人就执行本条例的有关情况作出说明", "进入采区进行调查", "责令停止违法行为", "法律、法规规定的其他措施"]⟩
theorem rule_5d04df693b27_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_5d04df693b27_29.items[k]? = some s) (a : eligible e s) :
    review check_5d04df693b27_29 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5d04df693b27_29 e k s h a
example : tests check_5d04df693b27_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十四条（节选）　海绵城市建设应当达到以下要求：（一）雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高；（二）雨污实现分流，径流污染、合流制污水溢流污染有效控制，城区黑臭水体基本消除；（三）城市防洪排涝能力提升、设施逐步完善，城市易涝点基本消除；（四）自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解；（五）其他要求。
清单义务适用
-/
def check_6f9b970f7a58_14 : Rule := ⟨.duty, "海绵城市建设应当达到以下要求：", ["雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高", "雨污实现分流，径流污染、合流制污水溢流污染有效控制，城区黑臭水体基本消除", "城市防洪排涝能力提升、设施逐步完善，城市易涝点基本消除", "自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解", "其他要求"]⟩
theorem rule_6f9b970f7a58_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_6f9b970f7a58_14.items[k]? = some s) (a : eligible e s) :
    review check_6f9b970f7a58_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6f9b970f7a58_14 e k s h a
example : tests check_6f9b970f7a58_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
