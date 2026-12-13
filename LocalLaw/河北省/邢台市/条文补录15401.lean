import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十四条（节选）　下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：(一)党政机关、企事业单位等办公场所；(二)医疗机构、教育机构及青少年儿童活动场所；(三)博物馆、美术馆、图书馆、展览馆、影剧院、体育场馆、公园、广场等公共场所；(四)市场、商场、超市、商业街区、餐饮、网吧等公共营业场所；(五)公交车、客运汽车等公共交通工具和售票厅、候车室；(六)法律、法规规定的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_b4d157941a6c_24 : Rule :=
  ⟨"下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：", .candidate, ["党政机关、企事业单位等办公场所", "医疗机构、教育机构及青少年儿童活动场所", "博物馆、美术馆、图书馆、展览馆、影剧院、体育场馆、公园、广场等公共场所", "市场、商场、超市、商业街区、餐饮、网吧等公共营业场所", "公交车、客运汽车等公共交通工具和售票厅、候车室", "法律、法规规定的其他区域"]⟩
theorem rule_b4d157941a6c_24 (e : Evidence) :
    confirmed check_b4d157941a6c_24 e = true ↔ e.sameCase = true ∧ e.common check_b4d157941a6c_24.head = .yes ∧
      (∃ s ∈ check_b4d157941a6c_24.items, matched check_b4d157941a6c_24 e s = true) ∧
      (requiresAll check_b4d157941a6c_24.mode = true → ∀ s ∈ check_b4d157941a6c_24.items, accounted check_b4d157941a6c_24 e s = true) :=
  confirmed_iff check_b4d157941a6c_24 e
set_option maxRecDepth 4096 in
example : tests check_b4d157941a6c_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第四十九条（节选）　地方性法规解释要求应当以书面形式提出，并载明下列事项：（一）地方性法规名称以及需要解释的具体条款；（二）主要争议内容及其理由；（三）常务委员会法制工作机构认为需要了解的其他情况。
连续编号分项核对·逐项要求的履行记录
-/
def check_fa1053320658_49 : Rule :=
  ⟨"地方性法规解释要求应当以书面形式提出，并载明下列事项：", .duty, ["地方性法规名称以及需要解释的具体条款", "主要争议内容及其理由", "常务委员会法制工作机构认为需要了解的其他情况"]⟩
theorem rule_fa1053320658_49 (e : Evidence) :
    confirmed check_fa1053320658_49 e = true ↔ e.sameCase = true ∧ e.common check_fa1053320658_49.head = .yes ∧
      (∃ s ∈ check_fa1053320658_49.items, matched check_fa1053320658_49 e s = true) ∧
      (requiresAll check_fa1053320658_49.mode = true → ∀ s ∈ check_fa1053320658_49.items, accounted check_fa1053320658_49 e s = true) :=
  confirmed_iff check_fa1053320658_49 e
set_option maxRecDepth 4096 in
example : tests check_fa1053320658_49 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十三条（节选）　热用户室内供热温度因下列情形不达标的，供热单位不承担责任：（一）热用户门窗敞开不能保温的；（二）室内管网不符合供热设计规范或气堵、物堵不畅通的；（三）室内装修或者其他设施严重遮挡散热器，影响供热效果的；（四）室外最低温度连续五日低于供热设计规范温度的；（五）非供热单位事故故障造成供热中断的；（六）房屋围护结构和门窗等不符合保温技术规范的；（七）建筑物入住率过低的；（八）其他由热用户自身原因造成室内温度达不到规定标准的。
连续编号分项核对·列举事项的分项归属
-/
def check_80c65d310abd_23 : Rule :=
  ⟨"热用户室内供热温度因下列情形不达标的，供热单位不承担责任：", .candidate, ["热用户门窗敞开不能保温的", "室内管网不符合供热设计规范或气堵、物堵不畅通的", "室内装修或者其他设施严重遮挡散热器，影响供热效果的", "室外最低温度连续五日低于供热设计规范温度的", "非供热单位事故故障造成供热中断的", "房屋围护结构和门窗等不符合保温技术规范的", "建筑物入住率过低的", "其他由热用户自身原因造成室内温度达不到规定标准的"]⟩
theorem rule_80c65d310abd_23 (e : Evidence) :
    confirmed check_80c65d310abd_23 e = true ↔ e.sameCase = true ∧ e.common check_80c65d310abd_23.head = .yes ∧
      (∃ s ∈ check_80c65d310abd_23.items, matched check_80c65d310abd_23 e s = true) ∧
      (requiresAll check_80c65d310abd_23.mode = true → ∀ s ∈ check_80c65d310abd_23.items, accounted check_80c65d310abd_23 e s = true) :=
  confirmed_iff check_80c65d310abd_23 e
set_option maxRecDepth 4096 in
example : tests check_80c65d310abd_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第三十九条（节选）　本条例下列用语的含义是：（一）城市供热是指在城市规划区及其他实行城市化管理的地区内，由供热单位利用热电联产、区域锅炉、工业余热、地热、分布式能源等方式所产生的热水、蒸汽等热源，通过管网及其他设施向热用户有偿提供生产和生活用热的行为；（二）热源单位是指为供热单位提供热能的单位；（三）供热单位是指取得供热经营许可证，利用热源单位提供或者自行生产的热能从事供热经营的单位；（四）热用户是指消费供热单位热能的单位和个人；（五）供热设施是指热源输配设施、供热管网、换热站、室内管道、散热设备及附件等。
连续编号分项核对·列举事项的分项归属
-/
def check_80c65d310abd_39 : Rule :=
  ⟨"本条例下列用语的含义是：", .candidate, ["城市供热是指在城市规划区及其他实行城市化管理的地区内，由供热单位利用热电联产、区域锅炉、工业余热、地热、分布式能源等方式所产生的热水、蒸汽等热源，通过管网及其他设施向热用户有偿提供生产和生活用热的行为", "热源单位是指为供热单位提供热能的单位", "供热单位是指取得供热经营许可证，利用热源单位提供或者自行生产的热能从事供热经营的单位", "热用户是指消费供热单位热能的单位和个人", "供热设施是指热源输配设施、供热管网、换热站、室内管道、散热设备及附件等"]⟩
theorem rule_80c65d310abd_39 (e : Evidence) :
    confirmed check_80c65d310abd_39 e = true ↔ e.sameCase = true ∧ e.common check_80c65d310abd_39.head = .yes ∧
      (∃ s ∈ check_80c65d310abd_39.items, matched check_80c65d310abd_39 e s = true) ∧
      (requiresAll check_80c65d310abd_39.mode = true → ∀ s ∈ check_80c65d310abd_39.items, accounted check_80c65d310abd_39 e s = true) :=
  confirmed_iff check_80c65d310abd_39 e
set_option maxRecDepth 4096 in
example : tests check_80c65d310abd_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四十六条（节选）　违反本条例规定，有下列行为之一的，由城镇供水主管部门责令停止违法行为，处二万以上十万元以下罚款：（一）无证或者超越资质证书规定的经营范围进行城镇供水工程的设计或者施工的；（二）未按国家规定的技术标准和规范进行城镇供水工程的设计或者施工的。
连续编号分项核对·择一事由的触发
-/
def check_70730fdfe497_46 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由城镇供水主管部门责令停止违法行为，处二万以上十万元以下罚款：", .reason, ["无证或者超越资质证书规定的经营范围进行城镇供水工程的设计或者施工的", "未按国家规定的技术标准和规范进行城镇供水工程的设计或者施工的"]⟩
theorem rule_70730fdfe497_46 (e : Evidence) :
    confirmed check_70730fdfe497_46 e = true ↔ e.sameCase = true ∧ e.common check_70730fdfe497_46.head = .yes ∧
      (∃ s ∈ check_70730fdfe497_46.items, matched check_70730fdfe497_46 e s = true) ∧
      (requiresAll check_70730fdfe497_46.mode = true → ∀ s ∈ check_70730fdfe497_46.items, accounted check_70730fdfe497_46 e s = true) :=
  confirmed_iff check_70730fdfe497_46 e
set_option maxRecDepth 4096 in
example : tests check_70730fdfe497_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十六条（节选）　重点治理下列影响社区、乡村秩序的不文明行为：（一）在住宅小区公共区域乱贴小广告、乱堆杂物、停放车辆，私自布设电动车充电装置；（二）在住宅小区公共区域搭设灵棚，抛撒冥纸、焚烧祭品；（三）违反规定装修作业或者室内产生超标噪声，干扰他人生产生活；（四）向路边、沟渠、河塘、场院等乡村公共场所或者区域随意丢弃病死畜禽尸体，倾倒、弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物；（五）露天焚烧秸秆、枯草、垃圾等产生烟尘污染的物质。
连续编号分项核对·列举事项的分项归属
-/
def check_21bfd8a7fbb4_16 : Rule :=
  ⟨"重点治理下列影响社区、乡村秩序的不文明行为：", .candidate, ["在住宅小区公共区域乱贴小广告、乱堆杂物、停放车辆，私自布设电动车充电装置", "在住宅小区公共区域搭设灵棚，抛撒冥纸、焚烧祭品", "违反规定装修作业或者室内产生超标噪声，干扰他人生产生活", "向路边、沟渠、河塘、场院等乡村公共场所或者区域随意丢弃病死畜禽尸体，倾倒、弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物", "露天焚烧秸秆、枯草、垃圾等产生烟尘污染的物质"]⟩
theorem rule_21bfd8a7fbb4_16 (e : Evidence) :
    confirmed check_21bfd8a7fbb4_16 e = true ↔ e.sameCase = true ∧ e.common check_21bfd8a7fbb4_16.head = .yes ∧
      (∃ s ∈ check_21bfd8a7fbb4_16.items, matched check_21bfd8a7fbb4_16 e s = true) ∧
      (requiresAll check_21bfd8a7fbb4_16.mode = true → ∀ s ∈ check_21bfd8a7fbb4_16.items, accounted check_21bfd8a7fbb4_16 e s = true) :=
  confirmed_iff check_21bfd8a7fbb4_16 e
set_option maxRecDepth 4096 in
example : tests check_21bfd8a7fbb4_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
