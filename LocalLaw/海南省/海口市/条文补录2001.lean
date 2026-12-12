import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第七条（节选）　提请市人大常委会审议的重大事项的议案、报告等应当包括以下主要内容：（一）关于该重大事项的基本情况；（二）与该重大事项有关的法律、法规、规章、政策依据；（三）该重大事项的有关统计数据、调查分析等资料；（四）与该重大事项有关的公众参与、专家论证、风险评估、合法性审查、集体讨论决定以及与有关方面协商、协调的情况等。
清单义务适用
-/
def check_c70c2068c099_7 : Rule := ⟨.duty, "提请市人大常委会审议的重大事项的议案、报告等应当包括以下主要内容：", ["关于该重大事项的基本情况", "与该重大事项有关的法律、法规、规章、政策依据", "该重大事项的有关统计数据、调查分析等资料", "与该重大事项有关的公众参与、专家论证、风险评估、合法性审查、集体讨论决定以及与有关方面协商、协调的情况等"]⟩
theorem rule_c70c2068c099_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_c70c2068c099_7.items[k]? = some s) (a : eligible e s) :
    review check_c70c2068c099_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c70c2068c099_7 e k s h a
example : tests check_c70c2068c099_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第七条（节选）　常务委员会在市人民代表大会会议举行前一般应当进行下列准备工作：（一）决定会议日期，提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员范围；（四）审议通过常务委员会工作报告；（五）审议通过常务委员会代表资格审查委员会的代表资格审查报告；（六）提出议案审查委员会的名单草案；（七）会议的其他准备事项。
清单义务适用
-/
def check_7088bbed4a44_7 : Rule := ⟨.duty, "常务委员会在市人民代表大会会议举行前一般应当进行下列准备工作：", ["决定会议日期，提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员范围", "审议通过常务委员会工作报告", "审议通过常务委员会代表资格审查委员会的代表资格审查报告", "提出议案审查委员会的名单草案", "会议的其他准备事项"]⟩
theorem rule_7088bbed4a44_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_7088bbed4a44_7.items[k]? = some s) (a : eligible e s) :
    review check_7088bbed4a44_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7088bbed4a44_7 e k s h a
example : tests check_7088bbed4a44_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十二条（节选）　公园的植被养护、景观保护和设施维护等园容园貌管理应当达到下列标准或者要求：（一）园容园貌整洁、美观；（二）植被长势良好，植物造型美观；（三）树木枯枝及时清理，植株缺损及时补种；（四）建（构）筑物和公共服务设施保持完好、整洁，损毁、缺失及时更换；（五）古树名木保护措施到位，管理规范；（六）游乐设施定期检查和维修保养；（七）其他规定标准或者要求。
清单义务适用
-/
def check_91a3e2e534f7_32 : Rule := ⟨.duty, "公园的植被养护、景观保护和设施维护等园容园貌管理应当达到下列标准或者要求：", ["园容园貌整洁、美观", "植被长势良好，植物造型美观", "树木枯枝及时清理，植株缺损及时补种", "建（构）筑物和公共服务设施保持完好、整洁，损毁、缺失及时更换", "古树名木保护措施到位，管理规范", "游乐设施定期检查和维修保养", "其他规定标准或者要求"]⟩
theorem rule_91a3e2e534f7_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_91a3e2e534f7_32.items[k]? = some s) (a : eligible e s) :
    review check_91a3e2e534f7_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_91a3e2e534f7_32 e k s h a
example : tests check_91a3e2e534f7_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十三条（节选）　公园的环境卫生管理应当达到下列标准或者要求：（一）卫生设施配备齐全，设置合理；（二）园区垃圾日产日清，全天保洁；（三）保持水体清洁，符合观赏标准；（四）服务设施干净整洁，功能正常；（五）保持公共厕所清洁卫生；（六）其他规定标准或者要求。
清单义务适用
-/
def check_91a3e2e534f7_33 : Rule := ⟨.duty, "公园的环境卫生管理应当达到下列标准或者要求：", ["卫生设施配备齐全，设置合理", "园区垃圾日产日清，全天保洁", "保持水体清洁，符合观赏标准", "服务设施干净整洁，功能正常", "保持公共厕所清洁卫生", "其他规定标准或者要求"]⟩
theorem rule_91a3e2e534f7_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_91a3e2e534f7_33.items[k]? = some s) (a : eligible e s) :
    review check_91a3e2e534f7_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_91a3e2e534f7_33 e k s h a
example : tests check_91a3e2e534f7_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第十八条（节选）　个人申请养犬，应当符合以下条件：（一）有合法身份证明；（二）有完全民事行为能力；（三）有固定住所，且独户居住；（四）饲养区域、饲养犬只的品种和数量符合本条例规定。
清单义务适用
-/
def check_46551f9efa12_18 : Rule := ⟨.duty, "个人申请养犬，应当符合以下条件：", ["有合法身份证明", "有完全民事行为能力", "有固定住所，且独户居住", "饲养区域、饲养犬只的品种和数量符合本条例规定"]⟩
theorem rule_46551f9efa12_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_46551f9efa12_18.items[k]? = some s) (a : eligible e s) :
    review check_46551f9efa12_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46551f9efa12_18 e k s h a
example : tests check_46551f9efa12_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第三十条（节选）　养犬人在重点管理区内携犬出户应当遵守以下规定：（一）由具有完全民事行为能力的人牵领或者携带；（二）为犬只佩戴智能犬牌；（三）为犬只束犬链（绳），犬链（绳）长度不得超过1.5米；（四）即时清理犬只排泄物；（五）不得放任犬只恐吓、伤害他人；（六）不得携犬乘坐公共汽车、城市轨道交通等大、中型公共交通工具；（七）携犬乘坐小型出租汽车时，征得驾驶员同意；（八）携犬乘坐电梯时，采取为犬只佩戴嘴套或者将犬只装入犬笼、犬袋等有效防护措施；（九）避让他人，特别是老年人、残疾人、孕妇和儿童；（十）法律、法规的其他规定。
清单义务适用
-/
def check_46551f9efa12_30 : Rule := ⟨.duty, "养犬人在重点管理区内携犬出户应当遵守以下规定：", ["由具有完全民事行为能力的人牵领或者携带", "为犬只佩戴智能犬牌", "为犬只束犬链（绳），犬链（绳）长度不得超过1.5米", "即时清理犬只排泄物", "不得放任犬只恐吓、伤害他人", "不得携犬乘坐公共汽车、城市轨道交通等大、中型公共交通工具", "携犬乘坐小型出租汽车时，征得驾驶员同意", "携犬乘坐电梯时，采取为犬只佩戴嘴套或者将犬只装入犬笼、犬袋等有效防护措施", "避让他人，特别是老年人、残疾人、孕妇和儿童", "法律、法规的其他规定"]⟩
theorem rule_46551f9efa12_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_46551f9efa12_30.items[k]? = some s) (a : eligible e s) :
    review check_46551f9efa12_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46551f9efa12_30 e k s h a
example : tests check_46551f9efa12_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第二十条（节选）　禁止实施下列影响农村人居环境的行为：（一）随处便溺、堆放杂物；（二）随处张贴、悬挂、喷涂广告；（三）在村庄内主要道路两侧和公共绿地、广场及周边搭建禽畜围栏（网）；（四）侵占、损毁公共绿地、广场、道路及其配套设施；（五）向河道、水库、沟渠等水体违法排放水污染物；（六）随意倾倒、抛撒、堆放或者焚烧生活垃圾；（七）擅自倾倒、抛撒或者堆放建筑垃圾；（八）法律、法规规定的其他影响农村人居环境的行为。
清单禁止适用
-/
def check_11d69a996a9d_20 : Rule := ⟨.prohibition, "禁止实施下列影响农村人居环境的行为：", ["随处便溺、堆放杂物", "随处张贴、悬挂、喷涂广告", "在村庄内主要道路两侧和公共绿地、广场及周边搭建禽畜围栏（网）", "侵占、损毁公共绿地、广场、道路及其配套设施", "向河道、水库、沟渠等水体违法排放水污染物", "随意倾倒、抛撒、堆放或者焚烧生活垃圾", "擅自倾倒、抛撒或者堆放建筑垃圾", "法律、法规规定的其他影响农村人居环境的行为"]⟩
theorem rule_11d69a996a9d_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_11d69a996a9d_20.items[k]? = some s) (a : eligible e s) :
    review check_11d69a996a9d_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_11d69a996a9d_20 e k s h a
example : tests check_11d69a996a9d_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第十五条（节选）　参加出租汽车客运经营权招投标的投标人应当向市交通部门提供下列证明和材料：（一）营业执照；（二）本条例第十条或者第十一条规定条件的相关证明材料；（三）招标文件规定的其他证明和材料。
清单义务适用
-/
def check_eb2336caf7cb_15 : Rule := ⟨.duty, "参加出租汽车客运经营权招投标的投标人应当向市交通部门提供下列证明和材料：", ["营业执照", "本条例第十条或者第十一条规定条件的相关证明材料", "招标文件规定的其他证明和材料"]⟩
theorem rule_eb2336caf7cb_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb2336caf7cb_15.items[k]? = some s) (a : eligible e s) :
    review check_eb2336caf7cb_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb2336caf7cb_15 e k s h a
example : tests check_eb2336caf7cb_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十五条（节选）　代表性传承人、代表性传承团体（群体）应当履行下列传承义务：（一）开展传承活动，培养后继人才；（二）妥善保存相关的实物、资料；（三）配合旅游和文化行政主管部门和其他有关部门进行非物质文化遗产调查；（四）参与非物质文化遗产公益性宣传；（五）国家和省规定的其他传承义务。
清单义务适用
-/
def check_606fdc3be4c2_45 : Rule := ⟨.duty, "代表性传承人、代表性传承团体（群体）应当履行下列传承义务：", ["开展传承活动，培养后继人才", "妥善保存相关的实物、资料", "配合旅游和文化行政主管部门和其他有关部门进行非物质文化遗产调查", "参与非物质文化遗产公益性宣传", "国家和省规定的其他传承义务"]⟩
theorem rule_606fdc3be4c2_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_606fdc3be4c2_45.items[k]? = some s) (a : eligible e s) :
    review check_606fdc3be4c2_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_606fdc3be4c2_45 e k s h a
example : tests check_606fdc3be4c2_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第二十一条（节选）　申领经营许可证应当向市交通部门提交下列文件材料：（一）书面申请；（二）本条例第二十条规定条件的相关材料或者资信证明。
清单义务适用
-/
def check_11d0d8697cc2_21 : Rule := ⟨.duty, "申领经营许可证应当向市交通部门提交下列文件材料：", ["书面申请", "本条例第二十条规定条件的相关材料或者资信证明"]⟩
theorem rule_11d0d8697cc2_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_11d0d8697cc2_21.items[k]? = some s) (a : eligible e s) :
    review check_11d0d8697cc2_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_11d0d8697cc2_21 e k s h a
example : tests check_11d0d8697cc2_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第七条（节选）　房地产中介服务机构应当具备以下条件：（一）有自己的名称和组织机构；（二）有固定服务场所；（三）有必要的财产和经费；（四）有符合开展业务需要的专业人员；（五）法律、行政法规规定的其他条件。
清单义务适用
-/
def check_30a32e3b248e_7 : Rule := ⟨.duty, "房地产中介服务机构应当具备以下条件：", ["有自己的名称和组织机构", "有固定服务场所", "有必要的财产和经费", "有符合开展业务需要的专业人员", "法律、行政法规规定的其他条件"]⟩
theorem rule_30a32e3b248e_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_30a32e3b248e_7.items[k]? = some s) (a : eligible e s) :
    review check_30a32e3b248e_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_30a32e3b248e_7 e k s h a
example : tests check_30a32e3b248e_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十九条（节选）　委托进行房屋安全鉴定，应当向房屋安全鉴定单位提供下列材料：（一）房屋安全鉴定委托书；（二）委托人身份证明；（三）房屋产权证或者证明房屋产权的其他有效证件，租赁合同或者证明与鉴定房屋有相关民事权利的有效证件；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_60382a2061a4_19 : Rule := ⟨.duty, "委托进行房屋安全鉴定，应当向房屋安全鉴定单位提供下列材料：", ["房屋安全鉴定委托书", "委托人身份证明", "房屋产权证或者证明房屋产权的其他有效证件，租赁合同或者证明与鉴定房屋有相关民事权利的有效证件", "法律、法规规定的其他材料"]⟩
theorem rule_60382a2061a4_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_60382a2061a4_19.items[k]? = some s) (a : eligible e s) :
    review check_60382a2061a4_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_60382a2061a4_19 e k s h a
example : tests check_60382a2061a4_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二十六条（节选）　从事生活垃圾分类处置的单位应当遵守以下规定：（一）按照有关规定接收、分类处置生活垃圾；（二）制定安全管理制度和安全应急预案，配备合格的管理人员、操作人员和必要的安全设施；（三）建立管理台账，记录每日接收、处置生活垃圾的来源、类别、数量等，并定期向环境卫生行政主管部门报告；（四）按照规定处理生活垃圾处置过程中产生的污水、废气、废渣、粉尘等，定期进行水、大气、噪声、土壤等环境影响监测，防止污染周边环境；（五）建立污染物排放实时监测制度，并定期向环境卫生和生态环境行政主管部门报告监测结果；（六）建立环境信息公开制度，定期向社会公开年度环境报告书、生活垃圾处置设施主要污染物排放数据、环境监测等信息；（七）国家、本省和本市的其他规定。
清单义务适用
-/
def check_3275fa3ccb9d_26 : Rule := ⟨.duty, "从事生活垃圾分类处置的单位应当遵守以下规定：", ["按照有关规定接收、分类处置生活垃圾", "制定安全管理制度和安全应急预案，配备合格的管理人员、操作人员和必要的安全设施", "建立管理台账，记录每日接收、处置生活垃圾的来源、类别、数量等，并定期向环境卫生行政主管部门报告", "按照规定处理生活垃圾处置过程中产生的污水、废气、废渣、粉尘等，定期进行水、大气、噪声、土壤等环境影响监测，防止污染周边环境", "建立污染物排放实时监测制度，并定期向环境卫生和生态环境行政主管部门报告监测结果", "建立环境信息公开制度，定期向社会公开年度环境报告书、生活垃圾处置设施主要污染物排放数据、环境监测等信息", "国家、本省和本市的其他规定"]⟩
theorem rule_3275fa3ccb9d_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_3275fa3ccb9d_26.items[k]? = some s) (a : eligible e s) :
    review check_3275fa3ccb9d_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3275fa3ccb9d_26 e k s h a
example : tests check_3275fa3ccb9d_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十一条（节选）　科普组织和科普工作者在开展科普工作中享有以下权利：（一）依法创办或者参加科普组织，自主开展多种形式的科普活动；（二）承担政府、企事业单位及其他组织和个人委托的科普项目；（三）依法创办经济实体，开展科普服务；（四）依法获得国内外组织和个人为发展科普事业而提供的资助、捐赠；（五）从科普有偿服务活动中获取合法报酬或合法收益；（六）获得名誉、荣誉、奖励和其他有关知识产权权益；（七）提出有关加强和改进科普工作的批评或者建议；（八）其他规定权利。
清单权利适用
-/
def check_beea3571e9a6_31 : Rule := ⟨.right, "科普组织和科普工作者在开展科普工作中享有以下权利：", ["依法创办或者参加科普组织，自主开展多种形式的科普活动", "承担政府、企事业单位及其他组织和个人委托的科普项目", "依法创办经济实体，开展科普服务", "依法获得国内外组织和个人为发展科普事业而提供的资助、捐赠", "从科普有偿服务活动中获取合法报酬或合法收益", "获得名誉、荣誉、奖励和其他有关知识产权权益", "提出有关加强和改进科普工作的批评或者建议", "其他规定权利"]⟩
theorem rule_beea3571e9a6_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_beea3571e9a6_31.items[k]? = some s) (a : eligible e s) :
    review check_beea3571e9a6_31 e (k+1) = resolve .right (e.acted s) :=
  applicable check_beea3571e9a6_31 e k s h a
example : tests check_beea3571e9a6_31 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
