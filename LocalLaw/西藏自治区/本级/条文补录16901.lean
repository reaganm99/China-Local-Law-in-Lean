import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十二条（节选）　本办法所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）宣扬分裂主义、支持分裂势力或者歪曲、诋毁国家民族宗教政策等危害国家安全行为；（二）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
按共同前提逐项核对前两项归属
-/
def check_b7d1c1323c52_22 : Rule :=
  ⟨"本办法所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .member, "宣扬分裂主义、支持分裂势力或者歪曲、诋毁国家民族宗教政策等危害国家安全行为", "结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"⟩
theorem rule_b7d1c1323c52_22 (e : Evidence) (i : Position) :
    review check_b7d1c1323c52_22 e i = .listed ↔
    e.applies check_b7d1c1323c52_22 i (words check_b7d1c1323c52_22 i) = .yes ∧
    e.fact check_b7d1c1323c52_22 i (words check_b7d1c1323c52_22 i) = .yes :=
  positive_iff check_b7d1c1323c52_22 e i
example : tests check_b7d1c1323c52_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十四条（节选）　自治区和地（市）社会治安综合治理中心主要开展下列工作：（一）贯彻落实有关社会治理、维护稳定和平安建设方面的法律法规政策，开展法治宣传教育；（二）组织协调社会治安防控体系建设和矛盾纠纷多元化解工作；
按共同前提逐项核对前两项归属
-/
def check_80f33d97f99c_14 : Rule :=
  ⟨"自治区和地（市）社会治安综合治理中心主要开展下列工作", .member, "贯彻落实有关社会治理、维护稳定和平安建设方面的法律法规政策，开展法治宣传教育", "组织协调社会治安防控体系建设和矛盾纠纷多元化解工作"⟩
theorem rule_80f33d97f99c_14 (e : Evidence) (i : Position) :
    review check_80f33d97f99c_14 e i = .listed ↔
    e.applies check_80f33d97f99c_14 i (words check_80f33d97f99c_14 i) = .yes ∧
    e.fact check_80f33d97f99c_14 i (words check_80f33d97f99c_14 i) = .yes :=
  positive_iff check_80f33d97f99c_14 e i
example : tests check_80f33d97f99c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十九条（节选）　在文物保护单位的保护范围内，禁止进行下列可能影响文物保护单位安全及其环境的活动：（一）存放或者排放危害文物安全的易燃易爆和腐蚀性物品；（二）擅自从事挖砂、采石、取土；
按共同前提逐项核对前两项归属
-/
def check_51bd77633b37_19 : Rule :=
  ⟨"在文物保护单位的保护范围内，禁止进行下列可能影响文物保护单位安全及其环境的活动", .member, "存放或者排放危害文物安全的易燃易爆和腐蚀性物品", "擅自从事挖砂、采石、取土"⟩
theorem rule_51bd77633b37_19 (e : Evidence) (i : Position) :
    review check_51bd77633b37_19 e i = .listed ↔
    e.applies check_51bd77633b37_19 i (words check_51bd77633b37_19 i) = .yes ∧
    e.fact check_51bd77633b37_19 i (words check_51bd77633b37_19 i) = .yes :=
  positive_iff check_51bd77633b37_19 e i
example : tests check_51bd77633b37_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十六条（节选）　下列单位应当组建单位专职消防队：（一）大型发电厂、民用机场；（二）生产、储存易燃易爆危险品的大型企业；
按共同前提逐项核对前两项归属
-/
def check_a62c00e7ea04_26 : Rule :=
  ⟨"下列单位应当组建单位专职消防队", .member, "大型发电厂、民用机场", "生产、储存易燃易爆危险品的大型企业"⟩
theorem rule_a62c00e7ea04_26 (e : Evidence) (i : Position) :
    review check_a62c00e7ea04_26 e i = .listed ↔
    e.applies check_a62c00e7ea04_26 i (words check_a62c00e7ea04_26 i) = .yes ∧
    e.fact check_a62c00e7ea04_26 i (words check_a62c00e7ea04_26 i) = .yes :=
  positive_iff check_a62c00e7ea04_26 e i
example : tests check_a62c00e7ea04_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第五十二条（节选）　国家综合性消防救援队和专职消防队应当在县级以上人民政府的统一组织下，参加下列以抢救人员生命为主的应急救援工作：（一）水旱灾害、气象灾害、地质灾害、森林和草原火灾、地震及其次生灾害等自然灾害；（二）危险化学品泄漏、道路交通事故、重大生产安全事故、矿山事故、水上事故、空难、建筑坍塌等安全事故；
按共同前提逐项核对前两项归属
-/
def check_a62c00e7ea04_52 : Rule :=
  ⟨"国家综合性消防救援队和专职消防队应当在县级以上人民政府的统一组织下，参加下列以抢救人员生命为主的应急救援工作", .member, "水旱灾害、气象灾害、地质灾害、森林和草原火灾、地震及其次生灾害等自然灾害", "危险化学品泄漏、道路交通事故、重大生产安全事故、矿山事故、水上事故、空难、建筑坍塌等安全事故"⟩
theorem rule_a62c00e7ea04_52 (e : Evidence) (i : Position) :
    review check_a62c00e7ea04_52 e i = .listed ↔
    e.applies check_a62c00e7ea04_52 i (words check_a62c00e7ea04_52 i) = .yes ∧
    e.fact check_a62c00e7ea04_52 i (words check_a62c00e7ea04_52 i) = .yes :=
  positive_iff check_a62c00e7ea04_52 e i
example : tests check_a62c00e7ea04_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十九条（节选）　有关部门及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）对因实施见义勇为行为负伤的人员拒绝、推诿或者拖延救治的；（二）对需要保护的见义勇为人员及其近亲属，未依法采取保护措施的；
按共同前提逐项核对前两项归属
-/
def check_9964549933cd_39 : Rule :=
  ⟨"有关部门及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "对因实施见义勇为行为负伤的人员拒绝、推诿或者拖延救治的", "对需要保护的见义勇为人员及其近亲属，未依法采取保护措施的"⟩
theorem rule_9964549933cd_39 (e : Evidence) (i : Position) :
    review check_9964549933cd_39 e i = .listed ↔
    e.applies check_9964549933cd_39 i (words check_9964549933cd_39 i) = .yes ∧
    e.fact check_9964549933cd_39 i (words check_9964549933cd_39 i) = .yes :=
  positive_iff check_9964549933cd_39 e i
example : tests check_9964549933cd_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十八条（节选）　本条例中下列用语的含义：（一）通信设备：包括基站、中继站、微波站、直放站、室内分布系统、无线局域网系统、有线接入设备、路由器、交换机、无线电导航设备、卫星定位设备，以及数据中心和提供智能计算、云计算、边缘计算、区块链、网络存储以及应用的高性能计算机、服务器等物理设施；（二）通信线路：包括通信光（电）缆、电力电缆、配线、交接箱、分（配）线盒、管道、槽道、人井（手孔）、杆路（电杆、拉线、吊线）等支撑加固和保护装置，以及标石、标识牌、井盖等附属设施；
按共同前提逐项核对前两项归属
-/
def check_6c815ebee569_38 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "通信设备：包括基站、中继站、微波站、直放站、室内分布系统、无线局域网系统、有线接入设备、路由器、交换机、无线电导航设备、卫星定位设备，以及数据中心和提供智能计算、云计算、边缘计算、区块链、网络存储以及应用的高性能计算机、服务器等物理设施", "通信线路：包括通信光（电）缆、电力电缆、配线、交接箱、分（配）线盒、管道、槽道、人井（手孔）、杆路（电杆、拉线、吊线）等支撑加固和保护装置，以及标石、标识牌、井盖等附属设施"⟩
theorem rule_6c815ebee569_38 (e : Evidence) (i : Position) :
    review check_6c815ebee569_38 e i = .listed ↔
    e.applies check_6c815ebee569_38 i (words check_6c815ebee569_38 i) = .yes ∧
    e.fact check_6c815ebee569_38 i (words check_6c815ebee569_38 i) = .yes :=
  positive_iff check_6c815ebee569_38 e i
example : tests check_6c815ebee569_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
