import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十四条（节选）　公园内禁止机动车、电动自行车进入停车场以外的区域，但下列车辆除外：（一）老、幼、病、残者专用的非机动车；（二）正在执行任务的消防、救护、抢险等车辆；
按引导语核对前两项的归属
-/
def check_91a3e2e534f7_34 : Rule :=
  ⟨"公园内禁止机动车、电动自行车进入停车场以外的区域，但下列车辆除外", .member, "老、幼、病、残者专用的非机动车", "正在执行任务的消防、救护、抢险等车辆"⟩
theorem rule_91a3e2e534f7_34 (e : Evidence) (i : Position) :
    review check_91a3e2e534f7_34 e i = .listed ↔
    e.applies check_91a3e2e534f7_34 i (words check_91a3e2e534f7_34 i) = .yes ∧
    e.fact check_91a3e2e534f7_34 i (words check_91a3e2e534f7_34 i) = .yes :=
  positive_iff check_91a3e2e534f7_34 e i
example : tests check_91a3e2e534f7_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三十五条（节选）　驾驶员有下列情形之一的，乘客可以拒付车费：（一）不使用计价器或者不按计价器显示金额收费的；（二）不出具出租汽车专用发票的；
按引导语核对前两项的归属
-/
def check_eb2336caf7cb_35 : Rule :=
  ⟨"驾驶员有下列情形之一的，乘客可以拒付车费", .member, "不使用计价器或者不按计价器显示金额收费的", "不出具出租汽车专用发票的"⟩
theorem rule_eb2336caf7cb_35 (e : Evidence) (i : Position) :
    review check_eb2336caf7cb_35 e i = .listed ↔
    e.applies check_eb2336caf7cb_35 i (words check_eb2336caf7cb_35 i) = .yes ∧
    e.fact check_eb2336caf7cb_35 i (words check_eb2336caf7cb_35 i) = .yes :=
  positive_iff check_eb2336caf7cb_35 e i
example : tests check_eb2336caf7cb_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十条（节选）　在历史文化街区保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_606fdc3be4c2_20 : Rule :=
  ⟨"在历史文化街区保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_606fdc3be4c2_20 (e : Evidence) (i : Position) :
    review check_606fdc3be4c2_20 e i = .prohibited ↔
    e.applies check_606fdc3be4c2_20 i (words check_606fdc3be4c2_20 i) = .yes ∧
    e.fact check_606fdc3be4c2_20 i (words check_606fdc3be4c2_20 i) = .yes :=
  positive_iff check_606fdc3be4c2_20 e i
example : tests check_606fdc3be4c2_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十一条（节选）　在历史文化街区保护范围内进行下列活动，应当保护其传统格局、历史风貌和历史建筑；制订保护方案，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制或者举办展览、演艺、游乐等大型群众性活动；
按引导语核对前两项的归属
-/
def check_606fdc3be4c2_21 : Rule :=
  ⟨"在历史文化街区保护范围内进行下列活动，应当保护其传统格局、历史风貌和历史建筑；制订保护方案，并依照有关法律、法规的规定办理相关手续", .member, "改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制或者举办展览、演艺、游乐等大型群众性活动"⟩
theorem rule_606fdc3be4c2_21 (e : Evidence) (i : Position) :
    review check_606fdc3be4c2_21 e i = .listed ↔
    e.applies check_606fdc3be4c2_21 i (words check_606fdc3be4c2_21 i) = .yes ∧
    e.fact check_606fdc3be4c2_21 i (words check_606fdc3be4c2_21 i) = .yes :=
  positive_iff check_606fdc3be4c2_21 e i
example : tests check_606fdc3be4c2_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第十九条（节选）　控制性详细规划应当包括下列基本内容：（一）土地使用性质及其兼容性等用地功能控制要求；（二）容积率、建筑高度、建筑密度、绿地率等用地指标；
按引导语核对前两项的归属
-/
def check_bfbbf9ab7d58_19 : Rule :=
  ⟨"控制性详细规划应当包括下列基本内容", .member, "土地使用性质及其兼容性等用地功能控制要求", "容积率、建筑高度、建筑密度、绿地率等用地指标"⟩
theorem rule_bfbbf9ab7d58_19 (e : Evidence) (i : Position) :
    review check_bfbbf9ab7d58_19 e i = .listed ↔
    e.applies check_bfbbf9ab7d58_19 i (words check_bfbbf9ab7d58_19 i) = .yes ∧
    e.fact check_bfbbf9ab7d58_19 i (words check_bfbbf9ab7d58_19 i) = .yes :=
  positive_iff check_bfbbf9ab7d58_19 e i
example : tests check_bfbbf9ab7d58_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五十一条（节选）　有下列情形之一的，市、区城乡规划主管部门不得核发临时建设工程规划许可证：（一）占压城镇蓝线、城镇黄线、道路红线或者铁路、公路建设控制范围内土地的；（二）影响城镇道路、公路交通、景观环境、公共安全的；
按引导语核对前两项禁止事项
-/
def check_bfbbf9ab7d58_51 : Rule :=
  ⟨"有下列情形之一的，市、区城乡规划主管部门不得核发临时建设工程规划许可证", .ban, "占压城镇蓝线、城镇黄线、道路红线或者铁路、公路建设控制范围内土地的", "影响城镇道路、公路交通、景观环境、公共安全的"⟩
theorem rule_bfbbf9ab7d58_51 (e : Evidence) (i : Position) :
    review check_bfbbf9ab7d58_51 e i = .prohibited ↔
    e.applies check_bfbbf9ab7d58_51 i (words check_bfbbf9ab7d58_51 i) = .yes ∧
    e.fact check_bfbbf9ab7d58_51 i (words check_bfbbf9ab7d58_51 i) = .yes :=
  positive_iff check_bfbbf9ab7d58_51 e i
example : tests check_bfbbf9ab7d58_51 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十四条（节选）　违反本条例规定，有下列行为之一的，由水行政主管部门给予警告，处三万元的罚款：（一）城市供水企业、二次供水管理单位未按规定进行水质检测或者委托检测的;（二）城市供水企业使用未经检验或者检验不合格的净水剂及有关制水材料的;
按引导语核对前两项的归属
-/
def check_e7d249ff2f7c_74 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由水行政主管部门给予警告，处三万元的罚款", .member, "城市供水企业、二次供水管理单位未按规定进行水质检测或者委托检测的", "城市供水企业使用未经检验或者检验不合格的净水剂及有关制水材料的"⟩
theorem rule_e7d249ff2f7c_74 (e : Evidence) (i : Position) :
    review check_e7d249ff2f7c_74 e i = .listed ↔
    e.applies check_e7d249ff2f7c_74 i (words check_e7d249ff2f7c_74 i) = .yes ∧
    e.fact check_e7d249ff2f7c_74 i (words check_e7d249ff2f7c_74 i) = .yes :=
  positive_iff check_e7d249ff2f7c_74 e i
example : tests check_e7d249ff2f7c_74 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第九条（节选）　下列城市基础设施的用地应当划定城市黄线：（一）轨道交通线路、场站、车辆基地及附属设施；公共汽(电)车首末站、停车场（库）、保养维修基地；电动车充电站及其附属设施；长途汽车客运站、出租汽车停车场、大型公共停车场；水运码头；机场；交通广场、交通综合换乘枢纽等城市公共交通设施；（二）取水工程设施（取水点、取水构筑物及一级泵站）和水处理工程设施等城市供水设施；
按引导语核对前两项的归属
-/
def check_4d59b310d134_9 : Rule :=
  ⟨"下列城市基础设施的用地应当划定城市黄线", .member, "轨道交通线路、场站、车辆基地及附属设施；公共汽(电)车首末站、停车场（库）、保养维修基地；电动车充电站及其附属设施；长途汽车客运站、出租汽车停车场、大型公共停车场；水运码头；机场；交通广场、交通综合换乘枢纽等城市公共交通设施", "取水工程设施（取水点、取水构筑物及一级泵站）和水处理工程设施等城市供水设施"⟩
theorem rule_4d59b310d134_9 (e : Evidence) (i : Position) :
    review check_4d59b310d134_9 e i = .listed ↔
    e.applies check_4d59b310d134_9 i (words check_4d59b310d134_9 i) = .yes ∧
    e.fact check_4d59b310d134_9 i (words check_4d59b310d134_9 i) = .yes :=
  positive_iff check_4d59b310d134_9 e i
example : tests check_4d59b310d134_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第九条（节选）　尚未办理房屋所有权登记，但基于下列情形之一，已经合法占有该房屋的自然人、法人或者其他组织，依法承担房屋安全责任：（一）合法建造；（二）生效的法律文书；
按引导语核对前两项的归属
-/
def check_60382a2061a4_9 : Rule :=
  ⟨"尚未办理房屋所有权登记，但基于下列情形之一，已经合法占有该房屋的自然人、法人或者其他组织，依法承担房屋安全责任", .member, "合法建造", "生效的法律文书"⟩
theorem rule_60382a2061a4_9 (e : Evidence) (i : Position) :
    review check_60382a2061a4_9 e i = .listed ↔
    e.applies check_60382a2061a4_9 i (words check_60382a2061a4_9 i) = .yes ∧
    e.fact check_60382a2061a4_9 i (words check_60382a2061a4_9 i) = .yes :=
  positive_iff check_60382a2061a4_9 e i
example : tests check_60382a2061a4_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十六条（节选）　房屋有下列情形之一、危及公共安全的，房屋安全责任人应当委托房屋安全鉴定单位对房屋进行安全鉴定，确定房屋的安全状况：（一）房屋达到或者超过设计使用年限需继续使用的；（二）房屋地基基础、墙体或者其他承重构件有明显下沉、裂缝、变形、腐蚀的;
按引导语核对前两项的归属
-/
def check_60382a2061a4_16 : Rule :=
  ⟨"房屋有下列情形之一、危及公共安全的，房屋安全责任人应当委托房屋安全鉴定单位对房屋进行安全鉴定，确定房屋的安全状况", .member, "房屋达到或者超过设计使用年限需继续使用的", "房屋地基基础、墙体或者其他承重构件有明显下沉、裂缝、变形、腐蚀的"⟩
theorem rule_60382a2061a4_16 (e : Evidence) (i : Position) :
    review check_60382a2061a4_16 e i = .listed ↔
    e.applies check_60382a2061a4_16 i (words check_60382a2061a4_16 i) = .yes ∧
    e.fact check_60382a2061a4_16 i (words check_60382a2061a4_16 i) = .yes :=
  positive_iff check_60382a2061a4_16 e i
example : tests check_60382a2061a4_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第六十四条（节选）　房屋行政管理部门、管理机构、街道办事处、镇人民政府及其工作人员有下列情形之一的，由其所在单位、上级机关或者监察机关追究行政责任；构成犯罪的，由司法机关依法追究刑事责任：（一）未及时查处危害房屋安全违法行为的；（二）未按照规定向社会公告危险房屋的；
按引导语核对前两项的归属
-/
def check_60382a2061a4_64 : Rule :=
  ⟨"房屋行政管理部门、管理机构、街道办事处、镇人民政府及其工作人员有下列情形之一的，由其所在单位、上级机关或者监察机关追究行政责任；构成犯罪的，由司法机关依法追究刑事责任", .member, "未及时查处危害房屋安全违法行为的", "未按照规定向社会公告危险房屋的"⟩
theorem rule_60382a2061a4_64 (e : Evidence) (i : Position) :
    review check_60382a2061a4_64 e i = .listed ↔
    e.applies check_60382a2061a4_64 i (words check_60382a2061a4_64 i) = .yes ∧
    e.fact check_60382a2061a4_64 i (words check_60382a2061a4_64 i) = .yes :=
  positive_iff check_60382a2061a4_64 e i
example : tests check_60382a2061a4_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第四十三条（节选）　市、区爱卫会成员单位有下列情形之一的，由市、区爱卫会予以通报批评，责令限期改正；逾期不改正的，由市、区爱卫会研究提出处分建议，报送有关部门对直接负责的主管人员和直接责任人员依法处理：（一）不履行爱国卫生职责和义务的；（二）对监督、检查中发现的问题不予以整改的；
按引导语核对前两项的归属
-/
def check_6b5b02c7cf71_43 : Rule :=
  ⟨"市、区爱卫会成员单位有下列情形之一的，由市、区爱卫会予以通报批评，责令限期改正；逾期不改正的，由市、区爱卫会研究提出处分建议，报送有关部门对直接负责的主管人员和直接责任人员依法处理", .member, "不履行爱国卫生职责和义务的", "对监督、检查中发现的问题不予以整改的"⟩
theorem rule_6b5b02c7cf71_43 (e : Evidence) (i : Position) :
    review check_6b5b02c7cf71_43 e i = .listed ↔
    e.applies check_6b5b02c7cf71_43 i (words check_6b5b02c7cf71_43 i) = .yes ∧
    e.fact check_6b5b02c7cf71_43 i (words check_6b5b02c7cf71_43 i) = .yes :=
  positive_iff check_6b5b02c7cf71_43 e i
example : tests check_6b5b02c7cf71_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十三条（节选）　违反本办法第六条规定驾驶超标电动自行车的，按照下列规定处以罚款：（一）驾驶本办法施行后购买或者临时通行许可期限届满的超标电动自行车上道路行驶的，处1000元罚款；（二）驾驶本办法施行前购买未取得临时通行许可的超标电动自行车上道路行驶的，处200元罚款。
按引导语核对前两项的归属
-/
def check_c6156c519629_43 : Rule :=
  ⟨"违反本办法第六条规定驾驶超标电动自行车的，按照下列规定处以罚款", .member, "驾驶本办法施行后购买或者临时通行许可期限届满的超标电动自行车上道路行驶的，处1000元罚款", "驾驶本办法施行前购买未取得临时通行许可的超标电动自行车上道路行驶的，处200元罚款"⟩
theorem rule_c6156c519629_43 (e : Evidence) (i : Position) :
    review check_c6156c519629_43 e i = .listed ↔
    e.applies check_c6156c519629_43 i (words check_c6156c519629_43 i) = .yes ∧
    e.fact check_c6156c519629_43 i (words check_c6156c519629_43 i) = .yes :=
  positive_iff check_c6156c519629_43 e i
example : tests check_c6156c519629_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十四条（节选）　公安交通、质监、工商、环保等部门及其工作人员在电动自行车监督管理中滥用职权、玩忽职守、徇私舞弊，有下列情形之一的，由其所在单位、监察机关或者上级主管部门责令其改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）未按照规定编制《目录》的；（二）未按照规定制定相关文件的；
按引导语核对前两项的归属
-/
def check_c6156c519629_54 : Rule :=
  ⟨"公安交通、质监、工商、环保等部门及其工作人员在电动自行车监督管理中滥用职权、玩忽职守、徇私舞弊，有下列情形之一的，由其所在单位、监察机关或者上级主管部门责令其改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制《目录》的", "未按照规定制定相关文件的"⟩
theorem rule_c6156c519629_54 (e : Evidence) (i : Position) :
    review check_c6156c519629_54 e i = .listed ↔
    e.applies check_c6156c519629_54 i (words check_c6156c519629_54 i) = .yes ∧
    e.fact check_c6156c519629_54 i (words check_c6156c519629_54 i) = .yes :=
  positive_iff check_c6156c519629_54 e i
example : tests check_c6156c519629_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第二十二条（节选）　质监部门应当对下列电梯实施重点安全监督检查:（一）学校、幼儿园、医院、车站、机场、客运码头、酒店、商场、体育场馆、展览馆、公园等公众聚集场所和人员密集场所的电梯；（二）故障频率高或者发生过安全事故的电梯；
按引导语核对前两项的归属
-/
def check_fd313632330b_22 : Rule :=
  ⟨"质监部门应当对下列电梯实施重点安全监督检查", .member, "学校、幼儿园、医院、车站、机场、客运码头、酒店、商场、体育场馆、展览馆、公园等公众聚集场所和人员密集场所的电梯", "故障频率高或者发生过安全事故的电梯"⟩
theorem rule_fd313632330b_22 (e : Evidence) (i : Position) :
    review check_fd313632330b_22 e i = .listed ↔
    e.applies check_fd313632330b_22 i (words check_fd313632330b_22 i) = .yes ∧
    e.fact check_fd313632330b_22 i (words check_fd313632330b_22 i) = .yes :=
  positive_iff check_fd313632330b_22 e i
example : tests check_fd313632330b_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十七条（节选）　科普工作应当结合实际，采取下列形式组织开展：（一）根据国家、省、市的要求，举办全国科技活动周、全国科普日、省科技活动月、社科普及周、专题科普日、科普讲座、培训、科普展览、科普大集市等；（二）举办科普论坛和科普产品博览会等；
按引导语核对前两项义务
-/
def check_beea3571e9a6_27 : Rule :=
  ⟨"科普工作应当结合实际，采取下列形式组织开展", .must, "根据国家、省、市的要求，举办全国科技活动周、全国科普日、省科技活动月、社科普及周、专题科普日、科普讲座、培训、科普展览、科普大集市等", "举办科普论坛和科普产品博览会等"⟩
theorem rule_beea3571e9a6_27 (e : Evidence) (i : Position) :
    review check_beea3571e9a6_27 e i = .fulfilled ↔
    e.applies check_beea3571e9a6_27 i (words check_beea3571e9a6_27 i) = .yes ∧
    e.fact check_beea3571e9a6_27 i (words check_beea3571e9a6_27 i) = .yes :=
  positive_iff check_beea3571e9a6_27 e i
example : tests check_beea3571e9a6_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
