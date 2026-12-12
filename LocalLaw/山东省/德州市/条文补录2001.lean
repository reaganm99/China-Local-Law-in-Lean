import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第四十二条（节选）　供热企业对热用户室内温度检测应当符合下列条件和要求：（一）供热系统处于正常运行状态；（二）门窗关闭三十分钟以上且室温稳定；（三）测温点位于房间中心且距地面一点五米处；（四）散热装置无覆盖物；（五）避免阳光直射或者其他冷、热源干扰测温传感器；（六）测温器具稳定放置；（七）不存在影响测温的其他情形。
清单义务适用
-/
def check_43aa2e61ea56_42 : Rule := ⟨.duty, "供热企业对热用户室内温度检测应当符合下列条件和要求：", ["供热系统处于正常运行状态", "门窗关闭三十分钟以上且室温稳定", "测温点位于房间中心且距地面一点五米处", "散热装置无覆盖物", "避免阳光直射或者其他冷、热源干扰测温传感器", "测温器具稳定放置", "不存在影响测温的其他情形"]⟩
theorem rule_43aa2e61ea56_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_43aa2e61ea56_42.items[k]? = some s) (a : eligible e s) :
    review check_43aa2e61ea56_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_43aa2e61ea56_42 e k s h a
example : tests check_43aa2e61ea56_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第十四条（节选）　重点管理区内个人养犬应当符合下列条件：（一）具有本市常住户口或者居住本市的合法证明；（二）具有完全民事行为能力；（三）具有固定住所并且独户居住；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_8d0b85326c95_14 : Rule := ⟨.duty, "重点管理区内个人养犬应当符合下列条件：", ["具有本市常住户口或者居住本市的合法证明", "具有完全民事行为能力", "具有固定住所并且独户居住", "法律、法规规定的其他条件"]⟩
theorem rule_8d0b85326c95_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_8d0b85326c95_14.items[k]? = some s) (a : eligible e s) :
    review check_8d0b85326c95_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8d0b85326c95_14 e k s h a
example : tests check_8d0b85326c95_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第十五条（节选）　重点管理区内单位养犬应当符合下列条件：（一）有护卫工作需要；（二）具有单位合法主体资格；（三）具有养犬管理制度，配备管理人员；（四）有犬笼、犬舍或者围墙等圈养设施以及养犬标识；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_8d0b85326c95_15 : Rule := ⟨.duty, "重点管理区内单位养犬应当符合下列条件：", ["有护卫工作需要", "具有单位合法主体资格", "具有养犬管理制度，配备管理人员", "有犬笼、犬舍或者围墙等圈养设施以及养犬标识", "法律、法规规定的其他条件"]⟩
theorem rule_8d0b85326c95_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_8d0b85326c95_15.items[k]? = some s) (a : eligible e s) :
    review check_8d0b85326c95_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8d0b85326c95_15 e k s h a
example : tests check_8d0b85326c95_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第七条（节选）　餐饮服务经营者应当采取下列反餐饮浪费措施：（一）建立健全预防和制止餐饮浪费制度，完善反餐饮浪费服务流程和操作规范，加强从业人员厉行节约、反对餐饮浪费培训；（二）将反餐饮浪费理念纳入菜单设计，团体用餐服务、宴席服务应当科学设计菜单，合理安排宴席流程和餐台数量；（三）根据不同消费群体需求，合理确定数量、分量，提供套餐、半份餐、小份餐、小量组合等不同规格选择，引导消费者根据用餐人数理性订餐；（四）主动对消费者进行反餐饮浪费提示提醒，在醒目位置张贴或者摆放反餐饮浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐；（五）提供自助餐服务的，主动告知消费规则和反餐饮浪费要求，提醒消费者按需、少量、分次取餐；（六）通过餐饮外卖平台提供服务的，在平台页面上向消费者提供餐品份额、规格、建议食用人数等信息内容；（七）为两人以上合餐者每人或者每菜配备公筷公勺；（八）法律、法规规定的其他应当采取的措施。
清单义务适用
-/
def check_7762918f51a3_7 : Rule := ⟨.duty, "餐饮服务经营者应当采取下列反餐饮浪费措施：", ["建立健全预防和制止餐饮浪费制度，完善反餐饮浪费服务流程和操作规范，加强从业人员厉行节约、反对餐饮浪费培训", "将反餐饮浪费理念纳入菜单设计，团体用餐服务、宴席服务应当科学设计菜单，合理安排宴席流程和餐台数量", "根据不同消费群体需求，合理确定数量、分量，提供套餐、半份餐、小份餐、小量组合等不同规格选择，引导消费者根据用餐人数理性订餐", "主动对消费者进行反餐饮浪费提示提醒，在醒目位置张贴或者摆放反餐饮浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐", "提供自助餐服务的，主动告知消费规则和反餐饮浪费要求，提醒消费者按需、少量、分次取餐", "通过餐饮外卖平台提供服务的，在平台页面上向消费者提供餐品份额、规格、建议食用人数等信息内容", "为两人以上合餐者每人或者每菜配备公筷公勺", "法律、法规规定的其他应当采取的措施"]⟩
theorem rule_7762918f51a3_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_7762918f51a3_7.items[k]? = some s) (a : eligible e s) :
    review check_7762918f51a3_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7762918f51a3_7 e k s h a
example : tests check_7762918f51a3_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第二十条（节选）　水行政主管部门依法负责水源地日常的监督管理，组织水源地管理单位履行下列义务：（一）对一级保护区实行定期巡查，对二级保护区实行不定期巡查；（二）在水源地取水口安装水质自动在线监测系统，并与生态环境部门联网，保障在线监测系统正常运行；（三）在水源地安装视频设施，实行在线监控。
清单义务适用
-/
def check_85f4f6db0340_20 : Rule := ⟨.duty, "水行政主管部门依法负责水源地日常的监督管理，组织水源地管理单位履行下列义务：", ["对一级保护区实行定期巡查，对二级保护区实行不定期巡查", "在水源地取水口安装水质自动在线监测系统，并与生态环境部门联网，保障在线监测系统正常运行", "在水源地安装视频设施，实行在线监控"]⟩
theorem rule_85f4f6db0340_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_85f4f6db0340_20.items[k]? = some s) (a : eligible e s) :
    review check_85f4f6db0340_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_85f4f6db0340_20 e k s h a
example : tests check_85f4f6db0340_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第十六条（节选）　房屋建筑工程施工，除采取本条例第十五条规定的相应措施外，还应当采取下列扬尘污染防治措施：（一）建筑施工外脚手架外侧应当设置符合标准的密目防尘安全网，防止产生高空飘尘；（二）对楼层、脚手架、高处平台等进行建筑垃圾清理时，应当采取洒水、喷淋等防尘措施，建筑垃圾应当密封清运，不得高空抛撒；（三）土方开挖时采取分区、分段作业，对已完成的作业面进行覆盖。
清单义务适用
-/
def check_0470e0d492b7_16 : Rule := ⟨.duty, "房屋建筑工程施工，除采取本条例第十五条规定的相应措施外，还应当采取下列扬尘污染防治措施：", ["建筑施工外脚手架外侧应当设置符合标准的密目防尘安全网，防止产生高空飘尘", "对楼层、脚手架、高处平台等进行建筑垃圾清理时，应当采取洒水、喷淋等防尘措施，建筑垃圾应当密封清运，不得高空抛撒", "土方开挖时采取分区、分段作业，对已完成的作业面进行覆盖"]⟩
theorem rule_0470e0d492b7_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_0470e0d492b7_16.items[k]? = some s) (a : eligible e s) :
    review check_0470e0d492b7_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0470e0d492b7_16 e k s h a
example : tests check_0470e0d492b7_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第十七条（节选）　市政基础设施工程施工，除采取本条例第十五条规定的相应措施外，还应当采取下列扬尘污染防治措施：（一）采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施；（二）路面切割、开挖、破碎等作业，采取洒水、喷淋等抑尘措施；（三）路面基层清扫应当采用人工洒水清扫或者使用清洗车冲刷，道路基层养护期间采取覆盖、洒水等防尘措施；（四）道路或者绿地内各类管线敷设工程完工后，及时恢复路面或者绿化。
清单义务适用
-/
def check_0470e0d492b7_17 : Rule := ⟨.duty, "市政基础设施工程施工，除采取本条例第十五条规定的相应措施外，还应当采取下列扬尘污染防治措施：", ["采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施", "路面切割、开挖、破碎等作业，采取洒水、喷淋等抑尘措施", "路面基层清扫应当采用人工洒水清扫或者使用清洗车冲刷，道路基层养护期间采取覆盖、洒水等防尘措施", "道路或者绿地内各类管线敷设工程完工后，及时恢复路面或者绿化"]⟩
theorem rule_0470e0d492b7_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_0470e0d492b7_17.items[k]? = some s) (a : eligible e s) :
    review check_0470e0d492b7_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0470e0d492b7_17 e k s h a
example : tests check_0470e0d492b7_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第十九条（节选）　城市道路绿化作业，应当采取下列扬尘污染防治措施：（一）绿化作业土壤不得直接倾倒在道路上，种植土、弃土应当及时清运，不能及时清运的，应当采取覆盖、洒水等防尘措施；（二）栽植行道树，所挖树穴不能及时栽植的，种植土和树穴采取覆盖、洒水等防尘措施；（三）道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路缘石；（四）绿化带、行道树下的裸露地面应当覆盖或者绿化。
清单义务适用
-/
def check_0470e0d492b7_19 : Rule := ⟨.duty, "城市道路绿化作业，应当采取下列扬尘污染防治措施：", ["绿化作业土壤不得直接倾倒在道路上，种植土、弃土应当及时清运，不能及时清运的，应当采取覆盖、洒水等防尘措施", "栽植行道树，所挖树穴不能及时栽植的，种植土和树穴采取覆盖、洒水等防尘措施", "道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路缘石", "绿化带、行道树下的裸露地面应当覆盖或者绿化"]⟩
theorem rule_0470e0d492b7_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_0470e0d492b7_19.items[k]? = some s) (a : eligible e s) :
    review check_0470e0d492b7_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0470e0d492b7_19 e k s h a
example : tests check_0470e0d492b7_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十一条（节选）　预拌混凝土和预拌砂浆生产企业，除采取本条例第二十条规定的相应措施外，还应当采取下列扬尘污染防治措施：（一）粉碎、筛分、搅拌等作业，应当在密闭条件下进行，并采取有效抑尘、防尘措施；（二）罐车应当安装防止砂浆撒漏的接料装置，保持车体整洁。
清单义务适用
-/
def check_0470e0d492b7_21 : Rule := ⟨.duty, "预拌混凝土和预拌砂浆生产企业，除采取本条例第二十条规定的相应措施外，还应当采取下列扬尘污染防治措施：", ["粉碎、筛分、搅拌等作业，应当在密闭条件下进行，并采取有效抑尘、防尘措施", "罐车应当安装防止砂浆撒漏的接料装置，保持车体整洁"]⟩
theorem rule_0470e0d492b7_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_0470e0d492b7_21.items[k]? = some s) (a : eligible e s) :
    review check_0470e0d492b7_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0470e0d492b7_21 e k s h a
example : tests check_0470e0d492b7_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十二条（节选）　公民应当遵守下列家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，赡养老人；（二）关心爱护未成年人健康成长，教育其养成文明行为习惯；（三）家庭和睦、互敬互爱、勤俭持家，培育和传承良好家风；（四）应当遵守的其他家庭文明行为规范。
清单义务适用
-/
def check_ca88c5c4a100_12 : Rule := ⟨.duty, "公民应当遵守下列家庭文明行为规范：", ["弘扬孝德文化，尊敬长辈，赡养老人", "关心爱护未成年人健康成长，教育其养成文明行为习惯", "家庭和睦、互敬互爱、勤俭持家，培育和传承良好家风", "应当遵守的其他家庭文明行为规范"]⟩
theorem rule_ca88c5c4a100_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_ca88c5c4a100_12.items[k]? = some s) (a : eligible e s) :
    review check_ca88c5c4a100_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ca88c5c4a100_12 e k s h a
example : tests check_ca88c5c4a100_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十七条（节选）　学校、幼儿园等教育机构应当遵守下列校园文明行为规范：（一）坚持立德树人，培育优良校风、教风、学风；（二）加强文明校园建设，制定文明行为规范，开展文明礼仪、文明行为教育，培育学生文明行为习惯；（三）加强师德师风建设，规范教育教学行为；（四）加强对学生的法治宣传教育和心理健康教育，预防校园欺凌事件，保障学生身心健康。
清单义务适用
-/
def check_ca88c5c4a100_17 : Rule := ⟨.duty, "学校、幼儿园等教育机构应当遵守下列校园文明行为规范：", ["坚持立德树人，培育优良校风、教风、学风", "加强文明校园建设，制定文明行为规范，开展文明礼仪、文明行为教育，培育学生文明行为习惯", "加强师德师风建设，规范教育教学行为", "加强对学生的法治宣传教育和心理健康教育，预防校园欺凌事件，保障学生身心健康"]⟩
theorem rule_ca88c5c4a100_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_ca88c5c4a100_17.items[k]? = some s) (a : eligible e s) :
    review check_ca88c5c4a100_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ca88c5c4a100_17 e k s h a
example : tests check_ca88c5c4a100_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十一条（节选）　严格保护耕地，禁止下列占用耕地行为：（一）违规占用耕地绿化造林、挖湖造景等行为；（二）占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等行为；（三）占用耕地建设光伏方阵；（四）占用永久基本农田发展林果业和挖塘养鱼；（五）法律、法规禁止的其他占用耕地行为。
清单禁止适用
-/
def check_26e356267ebd_11 : Rule := ⟨.prohibition, "严格保护耕地，禁止下列占用耕地行为：", ["违规占用耕地绿化造林、挖湖造景等行为", "占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等行为", "占用耕地建设光伏方阵", "占用永久基本农田发展林果业和挖塘养鱼", "法律、法规禁止的其他占用耕地行为"]⟩
theorem rule_26e356267ebd_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_26e356267ebd_11.items[k]? = some s) (a : eligible e s) :
    review check_26e356267ebd_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_26e356267ebd_11 e k s h a
example : tests check_26e356267ebd_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
