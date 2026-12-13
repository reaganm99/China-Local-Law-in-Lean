import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第十七条（节选）　重点管理区公安部门养犬管理机构应当建立犬只登记电子档案，记载下列事项：（一）养犬人姓名或者名称和地址、联系方式；（二）犬只的品种、出生时间、主要体貌特征和照片；
按引导语核对前两项的归属
-/
def check_4695495632b4_17 : Rule :=
  ⟨"重点管理区公安部门养犬管理机构应当建立犬只登记电子档案，记载下列事项", .member, "养犬人姓名或者名称和地址、联系方式", "犬只的品种、出生时间、主要体貌特征和照片"⟩
theorem rule_4695495632b4_17 (e : Evidence) (i : Position) :
    review check_4695495632b4_17 e i = .listed ↔
    e.applies check_4695495632b4_17 i (words check_4695495632b4_17 i) = .yes ∧
    e.fact check_4695495632b4_17 i (words check_4695495632b4_17 i) = .yes :=
  positive_iff check_4695495632b4_17 e i
example : tests check_4695495632b4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第三十七条（节选）　有下列行为之一的，由公安部门依照《中华人民共和国治安管理处罚法》的有关规定处罚；涉嫌犯罪的，移交司法机关依法追究刑事责任：（一）伪造、变造或者买卖有关证件、牌照，买卖或者使用伪造、变造的有关证件、牌照的；（二）纵犬伤人的；
按引导语核对前两项的归属
-/
def check_4695495632b4_37 : Rule :=
  ⟨"有下列行为之一的，由公安部门依照《中华人民共和国治安管理处罚法》的有关规定处罚；涉嫌犯罪的，移交司法机关依法追究刑事责任", .member, "伪造、变造或者买卖有关证件、牌照，买卖或者使用伪造、变造的有关证件、牌照的", "纵犬伤人的"⟩
theorem rule_4695495632b4_37 (e : Evidence) (i : Position) :
    review check_4695495632b4_37 e i = .listed ↔
    e.applies check_4695495632b4_37 i (words check_4695495632b4_37 i) = .yes ∧
    e.fact check_4695495632b4_37 i (words check_4695495632b4_37 i) = .yes :=
  positive_iff check_4695495632b4_37 e i
example : tests check_4695495632b4_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十六条（节选）　在历史文化名城、名镇、名村和传统村落以及历史文化街区、历史建筑保护范围内禁止下列活动：（一）开山、开矿、采石等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_35a9ae37604f_26 : Rule :=
  ⟨"在历史文化名城、名镇、名村和传统村落以及历史文化街区、历史建筑保护范围内禁止下列活动", .ban, "开山、开矿、采石等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_35a9ae37604f_26 (e : Evidence) (i : Position) :
    review check_35a9ae37604f_26 e i = .prohibited ↔
    e.applies check_35a9ae37604f_26 i (words check_35a9ae37604f_26 i) = .yes ∧
    e.fact check_35a9ae37604f_26 i (words check_35a9ae37604f_26 i) = .yes :=
  positive_iff check_35a9ae37604f_26 e i
example : tests check_35a9ae37604f_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第七十二条（节选）　城乡规划主管部门有下列行为之一的，由主管机关或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员给予处分:（一）超越职权或者对不符合规定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；（二）对符合规定条件的申请人未在规定期限内核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
按引导语核对前两项的归属
-/
def check_9bed9089730c_72 : Rule :=
  ⟨"城乡规划主管部门有下列行为之一的，由主管机关或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员给予处分", .member, "超越职权或者对不符合规定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的", "对符合规定条件的申请人未在规定期限内核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的"⟩
theorem rule_9bed9089730c_72 (e : Evidence) (i : Position) :
    review check_9bed9089730c_72 e i = .listed ↔
    e.applies check_9bed9089730c_72 i (words check_9bed9089730c_72 i) = .yes ∧
    e.fact check_9bed9089730c_72 i (words check_9bed9089730c_72 i) = .yes :=
  positive_iff check_9bed9089730c_72 e i
example : tests check_9bed9089730c_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第二十六条（节选）　运营企业应当在运营车辆上配置下列服务设施和运营标识：（一）在规定位置公布运营线路图、价格表；（二）在规定位置张贴统一制作的乘车规则和投诉电话；
按引导语核对前两项的归属
-/
def check_ff77a28c0f33_26 : Rule :=
  ⟨"运营企业应当在运营车辆上配置下列服务设施和运营标识", .member, "在规定位置公布运营线路图、价格表", "在规定位置张贴统一制作的乘车规则和投诉电话"⟩
theorem rule_ff77a28c0f33_26 (e : Evidence) (i : Position) :
    review check_ff77a28c0f33_26 e i = .listed ↔
    e.applies check_ff77a28c0f33_26 i (words check_ff77a28c0f33_26 i) = .yes ∧
    e.fact check_ff77a28c0f33_26 i (words check_ff77a28c0f33_26 i) = .yes :=
  positive_iff check_ff77a28c0f33_26 e i
example : tests check_ff77a28c0f33_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第十九条（节选）　污水处理费按用水量计征，用水量按下列方式核定：（一）使用公共供水的单位和个人，其用水量以计量设备显示的量值为准。（二）使用自备水源的单位和个人排水、建设施工临时排水、基坑疏干排水，已安装计量设备的，其用（排）水量以计量设备显示的量值为准；未安装计量设备或者计量设备不能正常使用的，其用（排）水量按照取水设施额定流量每日运转二十四小时计算。
按引导语核对前两项的归属
-/
def check_b6fa0ff1c522_19 : Rule :=
  ⟨"污水处理费按用水量计征，用水量按下列方式核定", .member, "使用公共供水的单位和个人，其用水量以计量设备显示的量值为准", "使用自备水源的单位和个人排水、建设施工临时排水、基坑疏干排水，已安装计量设备的，其用（排）水量以计量设备显示的量值为准；未安装计量设备或者计量设备不能正常使用的，其用（排）水量按照取水设施额定流量每日运转二十四小时计算"⟩
theorem rule_b6fa0ff1c522_19 (e : Evidence) (i : Position) :
    review check_b6fa0ff1c522_19 e i = .listed ↔
    e.applies check_b6fa0ff1c522_19 i (words check_b6fa0ff1c522_19 i) = .yes ∧
    e.fact check_b6fa0ff1c522_19 i (words check_b6fa0ff1c522_19 i) = .yes :=
  positive_iff check_b6fa0ff1c522_19 e i
example : tests check_b6fa0ff1c522_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第四十条（节选）　本条例所称城市绿地包括：（一）公共绿地，指公园、小游园及街道和广场的绿地；（二）居住区绿地，指居民住宅区内除居住区公园和行道树外的绿地；
按引导语核对前两项的归属
-/
def check_1639ddf492bc_40 : Rule :=
  ⟨"本条例所称城市绿地包括", .member, "公共绿地，指公园、小游园及街道和广场的绿地", "居住区绿地，指居民住宅区内除居住区公园和行道树外的绿地"⟩
theorem rule_1639ddf492bc_40 (e : Evidence) (i : Position) :
    review check_1639ddf492bc_40 e i = .listed ↔
    e.applies check_1639ddf492bc_40 i (words check_1639ddf492bc_40 i) = .yes ∧
    e.fact check_1639ddf492bc_40 i (words check_1639ddf492bc_40 i) = .yes :=
  positive_iff check_1639ddf492bc_40 e i
example : tests check_1639ddf492bc_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第九条（节选）　下列耕地原则上应划为基本农田保护区：（一）国家和省、市、县级人民政府确定的粮食、棉花、油料、蔬菜生产基地；（二）土质、水利条件较好和高产、稳产的耕地；
按引导语核对前两项的归属
-/
def check_057d1334abd3_9 : Rule :=
  ⟨"下列耕地原则上应划为基本农田保护区", .member, "国家和省、市、县级人民政府确定的粮食、棉花、油料、蔬菜生产基地", "土质、水利条件较好和高产、稳产的耕地"⟩
theorem rule_057d1334abd3_9 (e : Evidence) (i : Position) :
    review check_057d1334abd3_9 e i = .listed ↔
    e.applies check_057d1334abd3_9 i (words check_057d1334abd3_9 i) = .yes ∧
    e.fact check_057d1334abd3_9 i (words check_057d1334abd3_9 i) = .yes :=
  positive_iff check_057d1334abd3_9 e i
example : tests check_057d1334abd3_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第八条（节选）　学校应当建立下列安全工作制度：（一）法律知识、安全教育宣传制度；（二）安全保卫、安全隐患排查和整改制度；
按引导语核对前两项义务
-/
def check_a968ed3179a0_8 : Rule :=
  ⟨"学校应当建立下列安全工作制度", .must, "法律知识、安全教育宣传制度", "安全保卫、安全隐患排查和整改制度"⟩
theorem rule_a968ed3179a0_8 (e : Evidence) (i : Position) :
    review check_a968ed3179a0_8 e i = .fulfilled ↔
    e.applies check_a968ed3179a0_8 i (words check_a968ed3179a0_8 i) = .yes ∧
    e.fact check_a968ed3179a0_8 i (words check_a968ed3179a0_8 i) = .yes :=
  positive_iff check_a968ed3179a0_8 e i
example : tests check_a968ed3179a0_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十一条（节选）　居住证持有人在居住地依法享有下列权益、服务和便利：（一）享受职业技能培训、就业失业登记、政策咨询、就业信息、职业介绍和职业指导等公共就业服务；（二）参加养老保险、医疗保险、失业保险、工伤保险、生育保险等社会保险，并享受相关待遇；
按引导语核对前两项的归属
-/
def check_6a37607592b5_21 : Rule :=
  ⟨"居住证持有人在居住地依法享有下列权益、服务和便利", .member, "享受职业技能培训、就业失业登记、政策咨询、就业信息、职业介绍和职业指导等公共就业服务", "参加养老保险、医疗保险、失业保险、工伤保险、生育保险等社会保险，并享受相关待遇"⟩
theorem rule_6a37607592b5_21 (e : Evidence) (i : Position) :
    review check_6a37607592b5_21 e i = .listed ↔
    e.applies check_6a37607592b5_21 i (words check_6a37607592b5_21 i) = .yes ∧
    e.fact check_6a37607592b5_21 i (words check_6a37607592b5_21 i) = .yes :=
  positive_iff check_6a37607592b5_21 e i
example : tests check_6a37607592b5_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十六条（节选）　公安机关和其他有关部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）符合居住证申领条件但拒绝受理、发放；（二）违反有关规定收取费用；
按引导语核对前两项的归属
-/
def check_6a37607592b5_26 : Rule :=
  ⟨"公安机关和其他有关部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "符合居住证申领条件但拒绝受理、发放", "违反有关规定收取费用"⟩
theorem rule_6a37607592b5_26 (e : Evidence) (i : Position) :
    review check_6a37607592b5_26 e i = .listed ↔
    e.applies check_6a37607592b5_26 i (words check_6a37607592b5_26 i) = .yes ∧
    e.fact check_6a37607592b5_26 i (words check_6a37607592b5_26 i) = .yes :=
  positive_iff check_6a37607592b5_26 e i
example : tests check_6a37607592b5_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第七条（节选）　国家管理的各类水利工程，应当根据管理和安全的需要，结合自然地理条件，由县级以上人民政府组织有关部门，按照下列标准划定管理范围和安全保护范围：（一）河道、蓄滞洪区堤防的管理范围从堤脚量起，堤防内5米至20米，堤防外10米至30米；安全保护范围为管理范围以外50米至100米。有堤防河道的管理范围包括两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及堤防的管理范围；无堤防河道的管理范围根据历史最高洪水位或者设计洪水位确定。（二）水库库区管理范围为正常蓄水位或者水库周围移民线或者土地征购线以下的面积；安全保护范围为校核洪水位线顺山坡向上延伸20米至100米。大坝管理范围为下游坝脚以外30米至300米，左右岸为开挖线以外30米至300米；安全保护范围为管理范围以外100米至300米。泄水建筑物两侧及其他建筑物的管理范围为建筑物外缘线以外20米至50米；安全保护范围为管理范围以外100米至200米。
按引导语核对前两项的归属
-/
def check_5c1e708df34f_7 : Rule :=
  ⟨"国家管理的各类水利工程，应当根据管理和安全的需要，结合自然地理条件，由县级以上人民政府组织有关部门，按照下列标准划定管理范围和安全保护范围", .member, "河道、蓄滞洪区堤防的管理范围从堤脚量起，堤防内5米至20米，堤防外10米至30米；安全保护范围为管理范围以外50米至100米。有堤防河道的管理范围包括两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及堤防的管理范围；无堤防河道的管理范围根据历史最高洪水位或者设计洪水位确定", "水库库区管理范围为正常蓄水位或者水库周围移民线或者土地征购线以下的面积；安全保护范围为校核洪水位线顺山坡向上延伸20米至100米。大坝管理范围为下游坝脚以外30米至300米，左右岸为开挖线以外30米至300米；安全保护范围为管理范围以外100米至300米。泄水建筑物两侧及其他建筑物的管理范围为建筑物外缘线以外20米至50米；安全保护范围为管理范围以外100米至200米"⟩
theorem rule_5c1e708df34f_7 (e : Evidence) (i : Position) :
    review check_5c1e708df34f_7 e i = .listed ↔
    e.applies check_5c1e708df34f_7 i (words check_5c1e708df34f_7 i) = .yes ∧
    e.fact check_5c1e708df34f_7 i (words check_5c1e708df34f_7 i) = .yes :=
  positive_iff check_5c1e708df34f_7 e i
example : tests check_5c1e708df34f_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十三条（节选）　水网区域内的灌排河渠及所属建筑物应当根据工程管理和安全的需要，结合工程现状和历史形成工程边界情况，按照下列标准划定管理范围和安全保护范围：（一）河道堤防的管理范围从堤脚量起，堤防内5米至20米，堤防外10米至30米；安全保护范围为管理范围以外50米至100米。（二）有堤防渠道的管理范围为两岸堤防之间的水域、渠边、堤防及护渠地；无堤防渠道的管理范围为水域、渠边及护渠地。护渠地的范围为，有堤防的从外堤脚向外量起，无堤防的从渠道上口边缘向外量起，干渠2米至5米，支渠1米至2米。安全保护范围为管理范围以外20米至50米。
按引导语核对前两项的归属
-/
def check_f6018a5a9fe2_13 : Rule :=
  ⟨"水网区域内的灌排河渠及所属建筑物应当根据工程管理和安全的需要，结合工程现状和历史形成工程边界情况，按照下列标准划定管理范围和安全保护范围", .member, "河道堤防的管理范围从堤脚量起，堤防内5米至20米，堤防外10米至30米；安全保护范围为管理范围以外50米至100米", "有堤防渠道的管理范围为两岸堤防之间的水域、渠边、堤防及护渠地；无堤防渠道的管理范围为水域、渠边及护渠地。护渠地的范围为，有堤防的从外堤脚向外量起，无堤防的从渠道上口边缘向外量起，干渠2米至5米，支渠1米至2米。安全保护范围为管理范围以外20米至50米"⟩
theorem rule_f6018a5a9fe2_13 (e : Evidence) (i : Position) :
    review check_f6018a5a9fe2_13 e i = .listed ↔
    e.applies check_f6018a5a9fe2_13 i (words check_f6018a5a9fe2_13 i) = .yes ∧
    e.fact check_f6018a5a9fe2_13 i (words check_f6018a5a9fe2_13 i) = .yes :=
  positive_iff check_f6018a5a9fe2_13 e i
example : tests check_f6018a5a9fe2_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十七条（节选）　市和县（市、区）人民政府水行政主管部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任:（一）对符合法定条件的取水申请不予受理或者不在法定期限内批准的；（二）对不符合法定条件的申请取水单位或者个人签发取水申请批准文件或者发放取水许可证的；
按引导语核对前两项的归属
-/
def check_f0d16e0372f3_37 : Rule :=
  ⟨"市和县（市、区）人民政府水行政主管部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对符合法定条件的取水申请不予受理或者不在法定期限内批准的", "对不符合法定条件的申请取水单位或者个人签发取水申请批准文件或者发放取水许可证的"⟩
theorem rule_f0d16e0372f3_37 (e : Evidence) (i : Position) :
    review check_f0d16e0372f3_37 e i = .listed ↔
    e.applies check_f0d16e0372f3_37 i (words check_f0d16e0372f3_37 i) = .yes ∧
    e.fact check_f0d16e0372f3_37 i (words check_f0d16e0372f3_37 i) = .yes :=
  positive_iff check_f0d16e0372f3_37 e i
example : tests check_f0d16e0372f3_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五十三条（节选）　燃气用户及相关单位和个人有下列盗用燃气行为之一的，由公安机关依照治安管理处罚法的有关规定进行处罚；构成犯罪的，依法追究刑事责任：（一）在供气、用气设施上擅自安装管线和设施使用燃气；（二）在燃气计量装置前接管或者绕越燃气计量装置使用燃气；
按引导语核对前两项的归属
-/
def check_d2e797ab5d2c_53 : Rule :=
  ⟨"燃气用户及相关单位和个人有下列盗用燃气行为之一的，由公安机关依照治安管理处罚法的有关规定进行处罚；构成犯罪的，依法追究刑事责任", .member, "在供气、用气设施上擅自安装管线和设施使用燃气", "在燃气计量装置前接管或者绕越燃气计量装置使用燃气"⟩
theorem rule_d2e797ab5d2c_53 (e : Evidence) (i : Position) :
    review check_d2e797ab5d2c_53 e i = .listed ↔
    e.applies check_d2e797ab5d2c_53 i (words check_d2e797ab5d2c_53 i) = .yes ∧
    e.fact check_d2e797ab5d2c_53 i (words check_d2e797ab5d2c_53 i) = .yes :=
  positive_iff check_d2e797ab5d2c_53 e i
example : tests check_d2e797ab5d2c_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十五条（节选）　承担平安建设职能的领导机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，依法移交司法机关追究刑事责任：（一）在见义勇为人员申报、举荐和确认工作中不按照规定程序办理或者弄虚作假的；（二）因泄露见义勇为人员及其近亲属要求保密的信息造成人身伤害、财产损失的；
按引导语核对前两项的归属
-/
def check_4c1e339b97ca_35 : Rule :=
  ⟨"承担平安建设职能的领导机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，依法移交司法机关追究刑事责任", .member, "在见义勇为人员申报、举荐和确认工作中不按照规定程序办理或者弄虚作假的", "因泄露见义勇为人员及其近亲属要求保密的信息造成人身伤害、财产损失的"⟩
theorem rule_4c1e339b97ca_35 (e : Evidence) (i : Position) :
    review check_4c1e339b97ca_35 e i = .listed ↔
    e.applies check_4c1e339b97ca_35 i (words check_4c1e339b97ca_35 i) = .yes ∧
    e.fact check_4c1e339b97ca_35 i (words check_4c1e339b97ca_35 i) = .yes :=
  positive_iff check_4c1e339b97ca_35 e i
example : tests check_4c1e339b97ca_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
