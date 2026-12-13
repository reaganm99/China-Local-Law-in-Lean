import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第八条（节选）　各级人民政府在发展中等职业教育中的主要职责：（一）制定规划、政策并组织实施；（二）鼓励、支持各方面力量办学；（三）为国家所办学校筹措经费，提供基本办学条件；（四）加强师资队伍建设；（五）建设示范性学校。
职责清单中适用项目的记录
-/
def check_a89cd1c9031c_8 : Rule :=
  ⟨"各级人民政府在发展中等职业教育中的主要职责：", .role, ["制定规划、政策并组织实施", "鼓励、支持各方面力量办学", "为国家所办学校筹措经费，提供基本办学条件", "加强师资队伍建设", "建设示范性学校"]⟩
theorem rule_a89cd1c9031c_8 (e : Evidence) :
    confirmed check_a89cd1c9031c_8 e = true ↔ e.sameCase = true ∧ e.common check_a89cd1c9031c_8.head = .yes ∧
      (∃ s ∈ check_a89cd1c9031c_8.items, matched check_a89cd1c9031c_8 e s = true) ∧
      (requiresAll check_a89cd1c9031c_8.mode = true → ∀ s ∈ check_a89cd1c9031c_8.items, accounted check_a89cd1c9031c_8 e s = true) :=
  confirmed_iff check_a89cd1c9031c_8 e
set_option maxRecDepth 4096 in
example : tests check_a89cd1c9031c_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十九条（节选）　涉及本区域、本行业职工切身利益的下列事项可以进行区域性、行业性工资集体协商，签订区域性、行业性工资集体协议：（一）本区域、本行业的最低工资标准；（二）本区域、本行业工资调整幅度；（三）本区域、本行业同类工种的定额标准；（四）本区域、本行业需要协商的其他工资事宜。
列举事项的分项归属
-/
def check_724d51797d69_29 : Rule :=
  ⟨"涉及本区域、本行业职工切身利益的下列事项可以进行区域性、行业性工资集体协商，签订区域性、行业性工资集体协议：", .candidate, ["本区域、本行业的最低工资标准", "本区域、本行业工资调整幅度", "本区域、本行业同类工种的定额标准", "本区域、本行业需要协商的其他工资事宜"]⟩
theorem rule_724d51797d69_29 (e : Evidence) :
    confirmed check_724d51797d69_29 e = true ↔ e.sameCase = true ∧ e.common check_724d51797d69_29.head = .yes ∧
      (∃ s ∈ check_724d51797d69_29.items, matched check_724d51797d69_29 e s = true) ∧
      (requiresAll check_724d51797d69_29.mode = true → ∀ s ∈ check_724d51797d69_29.items, accounted check_724d51797d69_29 e s = true) :=
  confirmed_iff check_724d51797d69_29 e
set_option maxRecDepth 4096 in
example : tests check_724d51797d69_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十七条（节选）　下列事项由业主共同决定：（一）制定和修改业主大会议事规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会成员；（四）选聘和解聘物业服务企业或者其他管理人，评价物业服务质量，决定自行管理或者终止自行管理物业；（五）使用建筑物及其附属设施的维修资金（以下称专项维修资金）；（六）筹集专项维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分的用途或者利用共有部分从事经营活动；（九）物业服务经营用房、停车收费泊位等共有部分的经营方式、经营收益的用途和分配，以及财务管理主体和相关管理制度；（十）审查通过物业服务合同；（十一）业主大会、业主委员会运作经费预算；（十二）有关共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_b4d71d310d83_17 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改业主大会议事规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会成员", "选聘和解聘物业服务企业或者其他管理人，评价物业服务质量，决定自行管理或者终止自行管理物业", "使用建筑物及其附属设施的维修资金（以下称专项维修资金）", "筹集专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "物业服务经营用房、停车收费泊位等共有部分的经营方式、经营收益的用途和分配，以及财务管理主体和相关管理制度", "审查通过物业服务合同", "业主大会、业主委员会运作经费预算", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_b4d71d310d83_17 (e : Evidence) :
    confirmed check_b4d71d310d83_17 e = true ↔ e.sameCase = true ∧ e.common check_b4d71d310d83_17.head = .yes ∧
      (∃ s ∈ check_b4d71d310d83_17.items, matched check_b4d71d310d83_17 e s = true) ∧
      (requiresAll check_b4d71d310d83_17.mode = true → ∀ s ∈ check_b4d71d310d83_17.items, accounted check_b4d71d310d83_17 e s = true) :=
  confirmed_iff check_b4d71d310d83_17 e
set_option maxRecDepth 4096 in
example : tests check_b4d71d310d83_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十二条（节选）　本市历史文化名城、街区、名镇、名村以及历史建筑的保护对象主要包括：（一）宁波、余姚等历史文化名城；（二）月湖、伏跗室永寿街、秀水街等历史文化街区；（三）慈城镇、前童镇、石浦镇、鸣鹤古镇等历史文化名镇；（四）许家山村（宁海）、龙宫村、岩头村等历史文化名村；（五）镇海口海防史迹、莲桥街、新马路等历史风貌区、历史地段；（六）历史建筑、历史街巷和近现代工业遗产、农业文化遗产、灌溉工程遗产、地名文化遗产等；（七）古河湖水系、古树名木、古运河、古桥、古井、古道、古文化遗址、古代石刻等历史环境要素；（八）国务院和省、市人民政府批准公布的其他保护对象。
列举事项的分项归属
-/
def check_584f3ba643b1_12 : Rule :=
  ⟨"本市历史文化名城、街区、名镇、名村以及历史建筑的保护对象主要包括：", .candidate, ["宁波、余姚等历史文化名城", "月湖、伏跗室永寿街、秀水街等历史文化街区", "慈城镇、前童镇、石浦镇、鸣鹤古镇等历史文化名镇", "许家山村（宁海）、龙宫村、岩头村等历史文化名村", "镇海口海防史迹、莲桥街、新马路等历史风貌区、历史地段", "历史建筑、历史街巷和近现代工业遗产、农业文化遗产、灌溉工程遗产、地名文化遗产等", "古河湖水系、古树名木、古运河、古桥、古井、古道、古文化遗址、古代石刻等历史环境要素", "国务院和省、市人民政府批准公布的其他保护对象"]⟩
theorem rule_584f3ba643b1_12 (e : Evidence) :
    confirmed check_584f3ba643b1_12 e = true ↔ e.sameCase = true ∧ e.common check_584f3ba643b1_12.head = .yes ∧
      (∃ s ∈ check_584f3ba643b1_12.items, matched check_584f3ba643b1_12 e s = true) ∧
      (requiresAll check_584f3ba643b1_12.mode = true → ∀ s ∈ check_584f3ba643b1_12.items, accounted check_584f3ba643b1_12 e s = true) :=
  confirmed_iff check_584f3ba643b1_12 e
set_option maxRecDepth 4096 in
example : tests check_584f3ba643b1_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第十四条（节选）　市住房和城乡建设部门统筹管理全市城市更新项目库，并承担下列项目入库和实施的指导工作：（一）市级财政或者市级国有资本投入的项目；（二）跨区（县、市）行政区域的项目；（三）国家、省级财政支持或者试点，并由市级部门承担实施的项目；（四）市人民政府确定的由市级部门组织实施的项目。
列举事项的分项归属
-/
def check_f29068d5e79f_14 : Rule :=
  ⟨"市住房和城乡建设部门统筹管理全市城市更新项目库，并承担下列项目入库和实施的指导工作：", .candidate, ["市级财政或者市级国有资本投入的项目", "跨区（县、市）行政区域的项目", "国家、省级财政支持或者试点，并由市级部门承担实施的项目", "市人民政府确定的由市级部门组织实施的项目"]⟩
theorem rule_f29068d5e79f_14 (e : Evidence) :
    confirmed check_f29068d5e79f_14 e = true ↔ e.sameCase = true ∧ e.common check_f29068d5e79f_14.head = .yes ∧
      (∃ s ∈ check_f29068d5e79f_14.items, matched check_f29068d5e79f_14 e s = true) ∧
      (requiresAll check_f29068d5e79f_14.mode = true → ∀ s ∈ check_f29068d5e79f_14.items, accounted check_f29068d5e79f_14 e s = true) :=
  confirmed_iff check_f29068d5e79f_14 e
set_option maxRecDepth 4096 in
example : tests check_f29068d5e79f_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第七条（节选）　倡导下列文明行为：（一）文明节庆、文明婚丧嫁娶、文明祭扫；（二）保护生态环境，践行绿色生活方式，减少废气、废水、固体废弃物等各类污染物排放；（三）节约粮食、水、电力、燃油、天然气等资源，合理消费，不铺张浪费；（四）遵守公共礼仪，在公共场所衣着得体，轻声接打电话，不大声喧哗，不说粗话脏话，不以侮辱性语言、动作挑衅他人；（五）等候服务时依次排队、按照公共场所设置的提示、标志保持间距，使用厢式电梯时先出后进，使用自动扶梯时靠右侧站立；（六）乘坐公共交通工具时，主动为老、弱、病、残、孕、幼和怀抱婴儿的乘客让座；（七）行人应当在人行道内行走，没有人行道或者人行道被占道的，靠路边行走；通过路口或者横穿道路时，按照交通信号指示从人行横道快速通过或者从行人过街设施通过，不浏览手持电子设备；（八）旅游观光时，遵循文明旅游规范，尊重当地风俗习惯、文化传统，爱护文物古迹；（九）观看电影、赛事、演出、展览时，遵守观赏礼仪，离场时自觉带走垃圾；（十）文明上网，理性表达，自觉抵制网络谣言和不良信息；（十一）遵循职业道德和商业道德规范，勤勉敬业，恪尽职守，诚信友善，团结互助；（十二）遵循敬老爱幼、平等相待、和睦相处、相互扶持等家庭美德，培育良好家风。
列举事项的分项归属
-/
def check_c76c2ac3b521_7 : Rule :=
  ⟨"倡导下列文明行为：", .candidate, ["文明节庆、文明婚丧嫁娶、文明祭扫", "保护生态环境，践行绿色生活方式，减少废气、废水、固体废弃物等各类污染物排放", "节约粮食、水、电力、燃油、天然气等资源，合理消费，不铺张浪费", "遵守公共礼仪，在公共场所衣着得体，轻声接打电话，不大声喧哗，不说粗话脏话，不以侮辱性语言、动作挑衅他人", "等候服务时依次排队、按照公共场所设置的提示、标志保持间距，使用厢式电梯时先出后进，使用自动扶梯时靠右侧站立", "乘坐公共交通工具时，主动为老、弱、病、残、孕、幼和怀抱婴儿的乘客让座", "行人应当在人行道内行走，没有人行道或者人行道被占道的，靠路边行走；通过路口或者横穿道路时，按照交通信号指示从人行横道快速通过或者从行人过街设施通过，不浏览手持电子设备", "旅游观光时，遵循文明旅游规范，尊重当地风俗习惯、文化传统，爱护文物古迹", "观看电影、赛事、演出、展览时，遵守观赏礼仪，离场时自觉带走垃圾", "文明上网，理性表达，自觉抵制网络谣言和不良信息", "遵循职业道德和商业道德规范，勤勉敬业，恪尽职守，诚信友善，团结互助", "遵循敬老爱幼、平等相待、和睦相处、相互扶持等家庭美德，培育良好家风"]⟩
theorem rule_c76c2ac3b521_7 (e : Evidence) :
    confirmed check_c76c2ac3b521_7 e = true ↔ e.sameCase = true ∧ e.common check_c76c2ac3b521_7.head = .yes ∧
      (∃ s ∈ check_c76c2ac3b521_7.items, matched check_c76c2ac3b521_7 e s = true) ∧
      (requiresAll check_c76c2ac3b521_7.mode = true → ∀ s ∈ check_c76c2ac3b521_7.items, accounted check_c76c2ac3b521_7 e s = true) :=
  confirmed_iff check_c76c2ac3b521_7 e
set_option maxRecDepth 4096 in
example : tests check_c76c2ac3b521_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第六条（节选）　市和县（市）、区人民政府设立的爱国卫生运动委员会（以下简称爱卫会）是人民政府的议事协调机构，负责组织、协调爱国卫生工作，其主要职责是:（一）监督、检查爱国卫生法律、法规、规章和政策的贯彻实施；（二）组织制定爱国卫生工作规划及年度计划；（三）组织开展爱国卫生宣传和全民健康教育；（四）组织、指导创建卫生城市（镇、街道）、卫生单位活动；（五）指导、协调开展环境卫生治理、农村改水改厕和除害防病工作；（六）组织、动员全社会参加爱国卫生活动；（七）完成同级人民政府交办的其他爱国卫生工作。
职责清单中适用项目的记录
-/
def check_6189c2d16e07_6 : Rule :=
  ⟨"市和县（市）、区人民政府设立的爱国卫生运动委员会（以下简称爱卫会）是人民政府的议事协调机构，负责组织、协调爱国卫生工作，其主要职责是:", .role, ["监督、检查爱国卫生法律、法规、规章和政策的贯彻实施", "组织制定爱国卫生工作规划及年度计划", "组织开展爱国卫生宣传和全民健康教育", "组织、指导创建卫生城市（镇、街道）、卫生单位活动", "指导、协调开展环境卫生治理、农村改水改厕和除害防病工作", "组织、动员全社会参加爱国卫生活动", "完成同级人民政府交办的其他爱国卫生工作"]⟩
theorem rule_6189c2d16e07_6 (e : Evidence) :
    confirmed check_6189c2d16e07_6 e = true ↔ e.sameCase = true ∧ e.common check_6189c2d16e07_6.head = .yes ∧
      (∃ s ∈ check_6189c2d16e07_6.items, matched check_6189c2d16e07_6 e s = true) ∧
      (requiresAll check_6189c2d16e07_6.mode = true → ∀ s ∈ check_6189c2d16e07_6.items, accounted check_6189c2d16e07_6 e s = true) :=
  confirmed_iff check_6189c2d16e07_6 e
set_option maxRecDepth 4096 in
example : tests check_6189c2d16e07_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
