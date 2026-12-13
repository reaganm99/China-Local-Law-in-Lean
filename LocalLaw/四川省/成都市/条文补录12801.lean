import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十二条（节选）　下列区域为有轨电车的特别保护区范围：（一）地面线路轨行区，含轨行区上方供电接触网范围内；（二）地下车站和隧道结构外边线外侧五米内，其中过江（河）隧道结构外边线外侧三十米内；（三）高架车站和高架线路结构外边线外侧三米内；（四）通信基站、变电所、车辆基地、电缆通道、连通车站的地下通道出入口等建（构）筑物结构外边线外侧五米内。
列举事项的分项归属
-/
def check_41d7b33bcc53_52 : Rule :=
  ⟨"下列区域为有轨电车的特别保护区范围：", .candidate, ["地面线路轨行区，含轨行区上方供电接触网范围内", "地下车站和隧道结构外边线外侧五米内，其中过江（河）隧道结构外边线外侧三十米内", "高架车站和高架线路结构外边线外侧三米内", "通信基站、变电所、车辆基地、电缆通道、连通车站的地下通道出入口等建（构）筑物结构外边线外侧五米内"]⟩
theorem rule_41d7b33bcc53_52 (e : Evidence) :
    confirmed check_41d7b33bcc53_52 e = true ↔ e.sameCase = true ∧ e.common check_41d7b33bcc53_52.head = .yes ∧
      (∃ s ∈ check_41d7b33bcc53_52.items, matched check_41d7b33bcc53_52 e s = true) ∧
      (requiresAll check_41d7b33bcc53_52.mode = true → ∀ s ∈ check_41d7b33bcc53_52.items, accounted check_41d7b33bcc53_52 e s = true) :=
  confirmed_iff check_41d7b33bcc53_52 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二条（节选）　本条例适用于本市下列区域内的市容和环境卫生管理活动：（一）市辖区和市人民政府确定的特定区域；（二）县（市）人民政府所在地建成区；（三）镇（乡）人民政府所在地建成区；（四）工业集中发展区、农村新型社区；（五）其他实行城市化管理的区域。
列举事项的分项归属
-/
def check_20990d653258_2 : Rule :=
  ⟨"本条例适用于本市下列区域内的市容和环境卫生管理活动：", .candidate, ["市辖区和市人民政府确定的特定区域", "县（市）人民政府所在地建成区", "镇（乡）人民政府所在地建成区", "工业集中发展区、农村新型社区", "其他实行城市化管理的区域"]⟩
theorem rule_20990d653258_2 (e : Evidence) :
    confirmed check_20990d653258_2 e = true ↔ e.sameCase = true ∧ e.common check_20990d653258_2.head = .yes ∧
      (∃ s ∈ check_20990d653258_2.items, matched check_20990d653258_2 e s = true) ∧
      (requiresAll check_20990d653258_2.mode = true → ∀ s ∈ check_20990d653258_2.items, accounted check_20990d653258_2 e s = true) :=
  confirmed_iff check_20990d653258_2 e
set_option maxRecDepth 4096 in
example : tests check_20990d653258_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第十条（节选）　志愿者组织的主要职责:（一）负责志愿者的招募、注册、培训、考核、表彰等管理工作;（二）组织实施志愿服务活动;（三）建立志愿服务档案，评价志愿服务绩效，出具志愿服务证明;（四）倡导志愿服务理念，宣传志愿服务活动;（五）针对志愿服务项目筹集资金和物资;（六）开展与国内外志愿者组织和机构的交流和合作;（七）维护志愿者的合法权益。
职责清单中适用项目的记录
-/
def check_f8cb3d6c8e7b_10 : Rule :=
  ⟨"志愿者组织的主要职责:", .role, ["负责志愿者的招募、注册、培训、考核、表彰等管理工作", "组织实施志愿服务活动", "建立志愿服务档案，评价志愿服务绩效，出具志愿服务证明", "倡导志愿服务理念，宣传志愿服务活动", "针对志愿服务项目筹集资金和物资", "开展与国内外志愿者组织和机构的交流和合作", "维护志愿者的合法权益"]⟩
theorem rule_f8cb3d6c8e7b_10 (e : Evidence) :
    confirmed check_f8cb3d6c8e7b_10 e = true ↔ e.sameCase = true ∧ e.common check_f8cb3d6c8e7b_10.head = .yes ∧
      (∃ s ∈ check_f8cb3d6c8e7b_10.items, matched check_f8cb3d6c8e7b_10 e s = true) ∧
      (requiresAll check_f8cb3d6c8e7b_10.mode = true → ∀ s ∈ check_f8cb3d6c8e7b_10.items, accounted check_f8cb3d6c8e7b_10 e s = true) :=
  confirmed_iff check_f8cb3d6c8e7b_10 e
set_option maxRecDepth 4096 in
example : tests check_f8cb3d6c8e7b_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第十五条（节选）　志愿者的权利:（一）参加志愿服务活动;（二）接受与志愿服务活动相关的培训;（三）对志愿者组织的工作提出批评、建议和进行监督;（四）请求志愿者组织帮助解决在志愿服务中遇到的困难和问题;（五）同等条件下，有获得志愿者组织帮助和服务的优先权;（六）获得从事志愿服务工作所需的物质保障和人身、财产受到保护的支持;（七）可以要求志愿者组织出具志愿服务证明;（八）可以退出志愿者组织。
列举事项的分项归属
-/
def check_f8cb3d6c8e7b_15 : Rule :=
  ⟨"志愿者的权利:", .candidate, ["参加志愿服务活动", "接受与志愿服务活动相关的培训", "对志愿者组织的工作提出批评、建议和进行监督", "请求志愿者组织帮助解决在志愿服务中遇到的困难和问题", "同等条件下，有获得志愿者组织帮助和服务的优先权", "获得从事志愿服务工作所需的物质保障和人身、财产受到保护的支持", "可以要求志愿者组织出具志愿服务证明", "可以退出志愿者组织"]⟩
theorem rule_f8cb3d6c8e7b_15 (e : Evidence) :
    confirmed check_f8cb3d6c8e7b_15 e = true ↔ e.sameCase = true ∧ e.common check_f8cb3d6c8e7b_15.head = .yes ∧
      (∃ s ∈ check_f8cb3d6c8e7b_15.items, matched check_f8cb3d6c8e7b_15 e s = true) ∧
      (requiresAll check_f8cb3d6c8e7b_15.mode = true → ∀ s ∈ check_f8cb3d6c8e7b_15.items, accounted check_f8cb3d6c8e7b_15 e s = true) :=
  confirmed_iff check_f8cb3d6c8e7b_15 e
set_option maxRecDepth 4096 in
example : tests check_f8cb3d6c8e7b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二条（节选）　本条例适用于本市下列区域内户外广告和招牌的设置及其监督管理活动：（一）市辖区和市人民政府确定的特定区域；（二）县（市）人民政府所在地城区；（三）镇（乡）人民政府所在地建成区；（四）工业集中发展区、农村新型社区等其他实行城市化管理的区域；（五）本市行政区域内市管高速公路和国道、省道、县道、乡道及其两侧建筑控制区范围。
列举事项的分项归属
-/
def check_1d3a7abe210d_2 : Rule :=
  ⟨"本条例适用于本市下列区域内户外广告和招牌的设置及其监督管理活动：", .candidate, ["市辖区和市人民政府确定的特定区域", "县（市）人民政府所在地城区", "镇（乡）人民政府所在地建成区", "工业集中发展区、农村新型社区等其他实行城市化管理的区域", "本市行政区域内市管高速公路和国道、省道、县道、乡道及其两侧建筑控制区范围"]⟩
theorem rule_1d3a7abe210d_2 (e : Evidence) :
    confirmed check_1d3a7abe210d_2 e = true ↔ e.sameCase = true ∧ e.common check_1d3a7abe210d_2.head = .yes ∧
      (∃ s ∈ check_1d3a7abe210d_2.items, matched check_1d3a7abe210d_2 e s = true) ∧
      (requiresAll check_1d3a7abe210d_2.mode = true → ∀ s ∈ check_1d3a7abe210d_2.items, accounted check_1d3a7abe210d_2 e s = true) :=
  confirmed_iff check_1d3a7abe210d_2 e
set_option maxRecDepth 4096 in
example : tests check_1d3a7abe210d_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第二十四条（节选）　下列建设项目的环境影响评价文件由市级以上生态环境行政主管部门负责审批：（一）在饮用水水源一级保护区内，建设与供水设施和保护水源相关的建设项目；（二）在饮用水水源二级保护区内，建设不排放污染物的建设项目。
列举事项的分项归属
-/
def check_316db6803b46_24 : Rule :=
  ⟨"下列建设项目的环境影响评价文件由市级以上生态环境行政主管部门负责审批：", .candidate, ["在饮用水水源一级保护区内，建设与供水设施和保护水源相关的建设项目", "在饮用水水源二级保护区内，建设不排放污染物的建设项目"]⟩
theorem rule_316db6803b46_24 (e : Evidence) :
    confirmed check_316db6803b46_24 e = true ↔ e.sameCase = true ∧ e.common check_316db6803b46_24.head = .yes ∧
      (∃ s ∈ check_316db6803b46_24.items, matched check_316db6803b46_24 e s = true) ∧
      (requiresAll check_316db6803b46_24.mode = true → ∀ s ∈ check_316db6803b46_24.items, accounted check_316db6803b46_24 e s = true) :=
  confirmed_iff check_316db6803b46_24 e
set_option maxRecDepth 4096 in
example : tests check_316db6803b46_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
