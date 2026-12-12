import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十九条（节选）　净月区管委会应当采取有效措施，监督常驻单位做好下列环境卫生工作：（一）污水处理达标排放；（二）垃圾及时清运、处置；（三）酒店、宾馆等安装使用油烟净化设备；（四）空调、锅炉、油烟净化设备以及其他机电设备采取降噪、隔噪措施；（五）其他环境卫生工作。
逐项履行核对
-/
def check_af72032b615f_29 : Rule := ⟨.duty, "净月区管委会应当采取有效措施，监督常驻单位做好下列环境卫生工作：", ["污水处理达标排放", "垃圾及时清运、处置", "酒店、宾馆等安装使用油烟净化设备", "空调、锅炉、油烟净化设备以及其他机电设备采取降噪、隔噪措施", "其他环境卫生工作"]⟩
theorem rule_af72032b615f_29 (e : Evidence) (k : Nat) (s : String) (h : check_af72032b615f_29.items[k]? = some s) :
    (review check_af72032b615f_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_af72032b615f_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_af72032b615f_29 e k s h, applicable check_af72032b615f_29 e k s h⟩
example : probes check_af72032b615f_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十九条（节选）　养犬管理服务信息综合系统中应当建立犬只管理电子档案，记载下列信息：（一）养犬人姓名、住址、联系方式；（二）犬只品种、出生日期、主要体貌特征，并附犬只近照；（三）犬只免疫证明号码、免疫日期和免疫有效期；（四）电子犬牌的号码，发放、换发和补发的日期；（五）养犬初始、变更、注销登记信息；（六）违反规定养犬行为记录；（七）犬只伤人情况记录；（八）需要记载的其他事项。
逐项履行核对
-/
def check_f608e370159b_29 : Rule := ⟨.duty, "养犬管理服务信息综合系统中应当建立犬只管理电子档案，记载下列信息：", ["养犬人姓名、住址、联系方式", "犬只品种、出生日期、主要体貌特征，并附犬只近照", "犬只免疫证明号码、免疫日期和免疫有效期", "电子犬牌的号码，发放、换发和补发的日期", "养犬初始、变更、注销登记信息", "违反规定养犬行为记录", "犬只伤人情况记录", "需要记载的其他事项"]⟩
theorem rule_f608e370159b_29 (e : Evidence) (k : Nat) (s : String) (h : check_f608e370159b_29.items[k]? = some s) :
    (review check_f608e370159b_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f608e370159b_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f608e370159b_29 e k s h, applicable check_f608e370159b_29 e k s h⟩
example : probes check_f608e370159b_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十六条（节选）　历史建筑保护责任主体对历史建筑履行下列保护责任：（一）保护传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性，重点保护体现其核心价值的外观、结构和构件等；（二）保障结构安全，发现险情时及时采取排险措施，并向所在地乡（镇）人民政府、街道办事处或者有关主管部门报告；（三）加强预防性保护、日常保养和保护修缮，按照相关规定进行维护、修缮、使用；（四）防渗防潮防蛀；（五）确保消防、防灾等设施、设备的正常使用；（六）保持整洁美观；（七）法律、法规规定的其他要求。
逐项分工核对
-/
def check_f7ea3c4dc2b8_26 : Rule := ⟨.responsibility, "历史建筑保护责任主体对历史建筑履行下列保护责任：", ["保护传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性，重点保护体现其核心价值的外观、结构和构件等", "保障结构安全，发现险情时及时采取排险措施，并向所在地乡（镇）人民政府、街道办事处或者有关主管部门报告", "加强预防性保护、日常保养和保护修缮，按照相关规定进行维护、修缮、使用", "防渗防潮防蛀", "确保消防、防灾等设施、设备的正常使用", "保持整洁美观", "法律、法规规定的其他要求"]⟩
theorem rule_f7ea3c4dc2b8_26 (e : Evidence) (k : Nat) (s : String) (h : check_f7ea3c4dc2b8_26.items[k]? = some s) :
    (review check_f7ea3c4dc2b8_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f7ea3c4dc2b8_26 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f7ea3c4dc2b8_26 e k s h, applicable check_f7ea3c4dc2b8_26 e k s h⟩
example : probes check_f7ea3c4dc2b8_26 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第三十一条（节选）　开发企业应当在商品房销售场所公示下列资料：（一）营业执照；（二）开发企业资质证书；（三）不动产权证书（土地使用权证）、建设用地规划许可证、建设工程规划许可证、建设工程施工许可证；（四）商品房预售许可证或者房屋首次登记证明；（五）商品房买卖合同示范文本；（六）住宅小区内各类房屋、设施、场所的物权归属公示文件；（七）可售房源及其销售价格；（八）前期物业服务合同；（九）业主临时管理规约。
逐项履行核对
-/
def check_f1305c0c50b3_31 : Rule := ⟨.duty, "开发企业应当在商品房销售场所公示下列资料：", ["营业执照", "开发企业资质证书", "不动产权证书（土地使用权证）、建设用地规划许可证、建设工程规划许可证、建设工程施工许可证", "商品房预售许可证或者房屋首次登记证明", "商品房买卖合同示范文本", "住宅小区内各类房屋、设施、场所的物权归属公示文件", "可售房源及其销售价格", "前期物业服务合同", "业主临时管理规约"]⟩
theorem rule_f1305c0c50b3_31 (e : Evidence) (k : Nat) (s : String) (h : check_f1305c0c50b3_31.items[k]? = some s) :
    (review check_f1305c0c50b3_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f1305c0c50b3_31 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f1305c0c50b3_31 e k s h, applicable check_f1305c0c50b3_31 e k s h⟩
example : probes check_f1305c0c50b3_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十九条（节选）　市、县（市）区人民政府应急管理部门履行下列职责：（一）综合分析本地区安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议，发布安全生产信息;（二）编制安全生产规划;（三）依法对涉及安全生产的事项实施审查批准，对安全生产违法行为依法实施行政处罚、行政强制;（四）组织实施本级人民政府对本级有关部门和下级人民政府的安全生产工作综合考核;（五）在职责范围内组织实施本行政区域内安全生产综合督查和专项检查;（六）依法开展生产安全事故调查处理;（七）法律、法规和本级人民政府规定的其他职责。
逐项分工核对
-/
def check_df78ac8642fc_49 : Rule := ⟨.responsibility, "市、县（市）区人民政府应急管理部门履行下列职责：", ["综合分析本地区安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议，发布安全生产信息", "编制安全生产规划", "依法对涉及安全生产的事项实施审查批准，对安全生产违法行为依法实施行政处罚、行政强制", "组织实施本级人民政府对本级有关部门和下级人民政府的安全生产工作综合考核", "在职责范围内组织实施本行政区域内安全生产综合督查和专项检查", "依法开展生产安全事故调查处理", "法律、法规和本级人民政府规定的其他职责"]⟩
theorem rule_df78ac8642fc_49 (e : Evidence) (k : Nat) (s : String) (h : check_df78ac8642fc_49.items[k]? = some s) :
    (review check_df78ac8642fc_49 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df78ac8642fc_49 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_df78ac8642fc_49 e k s h, applicable check_df78ac8642fc_49 e k s h⟩
example : probes check_df78ac8642fc_49 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第三十三条（节选）　任何单位和个人，不得有下列影响道路停车泊位使用的行为：（一）阻挠、妨碍道路停车泊位的使用；（二）在道路停车设施收费系统设备上涂抹、刻划或者张贴悬挂广告、招牌、标语等行为；（三）在道路停车泊位进行机动车清洗、装饰、维修等经营活动；（四）损坏道路停车设备、设施；（五）跨压车位线或者车身超出车位线停车；（六）法律、法规规定的其他行为。
逐项禁令核对
-/
def check_a13915b9f595_33 : Rule := ⟨.prohibition, "任何单位和个人，不得有下列影响道路停车泊位使用的行为：", ["阻挠、妨碍道路停车泊位的使用", "在道路停车设施收费系统设备上涂抹、刻划或者张贴悬挂广告、招牌、标语等行为", "在道路停车泊位进行机动车清洗、装饰、维修等经营活动", "损坏道路停车设备、设施", "跨压车位线或者车身超出车位线停车", "法律、法规规定的其他行为"]⟩
theorem rule_a13915b9f595_33 (e : Evidence) (k : Nat) (s : String) (h : check_a13915b9f595_33.items[k]? = some s) :
    (review check_a13915b9f595_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a13915b9f595_33 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a13915b9f595_33 e k s h, applicable check_a13915b9f595_33 e k s h⟩
example : probes check_a13915b9f595_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十一条（节选）　禁止在度假区内建设下列项目：（一）采石场、采砂场；（二）砖瓦厂、混凝土搅拌（预制）厂、石材加工厂；（三）垃圾处理场、废品加工提炼厂；（四）畜禽养殖场、木材加工厂；（五）火葬场、经营性墓地；（六）不符合生态环境保护规定的其他项目。
逐项禁令核对
-/
def check_1be11c7ab170_21 : Rule := ⟨.prohibition, "禁止在度假区内建设下列项目：", ["采石场、采砂场", "砖瓦厂、混凝土搅拌（预制）厂、石材加工厂", "垃圾处理场、废品加工提炼厂", "畜禽养殖场、木材加工厂", "火葬场、经营性墓地", "不符合生态环境保护规定的其他项目"]⟩
theorem rule_1be11c7ab170_21 (e : Evidence) (k : Nat) (s : String) (h : check_1be11c7ab170_21.items[k]? = some s) :
    (review check_1be11c7ab170_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1be11c7ab170_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1be11c7ab170_21 e k s h, applicable check_1be11c7ab170_21 e k s h⟩
example : probes check_1be11c7ab170_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
