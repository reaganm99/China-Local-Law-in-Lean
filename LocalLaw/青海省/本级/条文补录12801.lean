import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第二十一条（节选）　代表小组活动的主要内容：（一）学习宣传宪法、法律、法规；学习宣传全国人大、省人大及其常委会的决议和决定。（二）贯彻执行全国人大、省人大及其常委会的决议和决定。（三）协助省人大常委会和本级人民政府推进工作。（四）开展就地视察活动。（五）交流代表活动和联系群众的经验。
列举事项的分项归属
-/
def check_aab7dead4818_21 : Rule :=
  ⟨"代表小组活动的主要内容：", .candidate, ["学习宣传宪法、法律、法规；学习宣传全国人大、省人大及其常委会的决议和决定", "贯彻执行全国人大、省人大及其常委会的决议和决定", "协助省人大常委会和本级人民政府推进工作", "开展就地视察活动", "交流代表活动和联系群众的经验"]⟩
theorem rule_aab7dead4818_21 (e : Evidence) :
    confirmed check_aab7dead4818_21 e = true ↔ e.sameCase = true ∧ e.common check_aab7dead4818_21.head = .yes ∧
      (∃ s ∈ check_aab7dead4818_21.items, matched check_aab7dead4818_21 e s = true) ∧
      (requiresAll check_aab7dead4818_21.mode = true → ∀ s ∈ check_aab7dead4818_21.items, accounted check_aab7dead4818_21 e s = true) :=
  confirmed_iff check_aab7dead4818_21 e
set_option maxRecDepth 4096 in
example : tests check_aab7dead4818_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十八条（节选）　主任会议的职责：（一）拟订常务委员会会议的议程草案和日程草案，决定常务委员会会议的日期；（二）向常务委员会会议提出属于常务委员会职权范围内的议案，提议组织关于特定问题的调查委员会；（三）决定提请常务委员会会议审议的决议、决定草案；（四）决定议案是否交付常务委员会会议审议，决定质询案的答复方式；（五）听取省人民政府、省监察委员会、省高级人民法院、省人民检察院的专题工作汇报；（六）通过常务委员会年度工作要点、立法工作计划、监督工作计划、代表工作计划等；（七）指导和协调各专门委员会的工作，讨论、决定各专门委员会、常务委员会办公厅和工作委员会提出的重要事项；（八）研究处理省人民代表大会代表和人民群众重要的建议、批评、意见和来信来访；（九）决定组织视察和调查并听取情况汇报；（十）研究地方性法规的解释意见；（十一）处理常务委员会授权的事项；（十二）处理常务委员会其他重要日常工作。
职责清单中适用项目的记录
-/
def check_07c7abefa00e_28 : Rule :=
  ⟨"主任会议的职责：", .role, ["拟订常务委员会会议的议程草案和日程草案，决定常务委员会会议的日期", "向常务委员会会议提出属于常务委员会职权范围内的议案，提议组织关于特定问题的调查委员会", "决定提请常务委员会会议审议的决议、决定草案", "决定议案是否交付常务委员会会议审议，决定质询案的答复方式", "听取省人民政府、省监察委员会、省高级人民法院、省人民检察院的专题工作汇报", "通过常务委员会年度工作要点、立法工作计划、监督工作计划、代表工作计划等", "指导和协调各专门委员会的工作，讨论、决定各专门委员会、常务委员会办公厅和工作委员会提出的重要事项", "研究处理省人民代表大会代表和人民群众重要的建议、批评、意见和来信来访", "决定组织视察和调查并听取情况汇报", "研究地方性法规的解释意见", "处理常务委员会授权的事项", "处理常务委员会其他重要日常工作"]⟩
theorem rule_07c7abefa00e_28 (e : Evidence) :
    confirmed check_07c7abefa00e_28 e = true ↔ e.sameCase = true ∧ e.common check_07c7abefa00e_28.head = .yes ∧
      (∃ s ∈ check_07c7abefa00e_28.items, matched check_07c7abefa00e_28 e s = true) ∧
      (requiresAll check_07c7abefa00e_28.mode = true → ∀ s ∈ check_07c7abefa00e_28.items, accounted check_07c7abefa00e_28 e s = true) :=
  confirmed_iff check_07c7abefa00e_28 e
set_option maxRecDepth 4096 in
example : tests check_07c7abefa00e_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四十四条（节选）　人事代表选举工作委员会是常务委员会的工作机构，主要职责：（一）受主任会议委托，拟订有关地方性法规草案和决议决定草案；承办全国人民代表大会常务委员会有关法律草案征求意见的有关工作；（二）拟订常务委员会代表工作计划草案；（三）承办提请常务委员会审议人事任免事项的具体工作；（四）承办常务委员会代表资格审查委员会的日常工作；（五）办理本省选举的全国人民代表大会代表和省人民代表大会代表的选举、辞职、补选和罢免的相关事宜；办理常务委员会确定设区的市、自治州、县（市、区）、乡镇人民代表大会代表名额及其常务委员会组成人员名额的有关工作；（六）联系本省选举的全国人民代表大会代表和省人民代表大会代表；承办代表视察、调研、培训的组织和服务保障工作；（七）收集代表提出的议案和建议，做好交办督办及跟踪了解等工作；协调省人民政府、省监察委员会、省高级人民法院、省人民检察院及省人民代表大会各专门委员会、常务委员会各工作委员会，研究提出拟重点督办的代表建议；（八）联系在本省的全国人民代表大会代表和省人民代表大会代表列席常务委员会会议；（九）办理常务委员会指导县级以下人民代表大会代表选举的具体工作；（十）受理代表的来信来访；（十一）办理常务委员会、主任会议交办的其他事项。
职责清单中适用项目的记录
-/
def check_07c7abefa00e_44 : Rule :=
  ⟨"人事代表选举工作委员会是常务委员会的工作机构，主要职责：", .role, ["受主任会议委托，拟订有关地方性法规草案和决议决定草案；承办全国人民代表大会常务委员会有关法律草案征求意见的有关工作", "拟订常务委员会代表工作计划草案", "承办提请常务委员会审议人事任免事项的具体工作", "承办常务委员会代表资格审查委员会的日常工作", "办理本省选举的全国人民代表大会代表和省人民代表大会代表的选举、辞职、补选和罢免的相关事宜；办理常务委员会确定设区的市、自治州、县（市、区）、乡镇人民代表大会代表名额及其常务委员会组成人员名额的有关工作", "联系本省选举的全国人民代表大会代表和省人民代表大会代表；承办代表视察、调研、培训的组织和服务保障工作", "收集代表提出的议案和建议，做好交办督办及跟踪了解等工作；协调省人民政府、省监察委员会、省高级人民法院、省人民检察院及省人民代表大会各专门委员会、常务委员会各工作委员会，研究提出拟重点督办的代表建议", "联系在本省的全国人民代表大会代表和省人民代表大会代表列席常务委员会会议", "办理常务委员会指导县级以下人民代表大会代表选举的具体工作", "受理代表的来信来访", "办理常务委员会、主任会议交办的其他事项"]⟩
theorem rule_07c7abefa00e_44 (e : Evidence) :
    confirmed check_07c7abefa00e_44 e = true ↔ e.sameCase = true ∧ e.common check_07c7abefa00e_44.head = .yes ∧
      (∃ s ∈ check_07c7abefa00e_44.items, matched check_07c7abefa00e_44 e s = true) ∧
      (requiresAll check_07c7abefa00e_44.mode = true → ∀ s ∈ check_07c7abefa00e_44.items, accounted check_07c7abefa00e_44 e s = true) :=
  confirmed_iff check_07c7abefa00e_44 e
set_option maxRecDepth 4096 in
example : tests check_07c7abefa00e_44 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第二十四条（节选）　职工代表的权利：（一）在职工代表大会上有选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构组织的民主管理活动；（三）因参加职工代表大会及其工作机构组织的民主管理活动而占用生产或者工作时间，按照正常出勤对待，享有应得待遇；（四）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_33061315807e_24 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["在职工代表大会上有选举权、被选举权和表决权", "参加职工代表大会及其工作机构组织的民主管理活动", "因参加职工代表大会及其工作机构组织的民主管理活动而占用生产或者工作时间，按照正常出勤对待，享有应得待遇", "法律、法规规定的其他权利"]⟩
theorem rule_33061315807e_24 (e : Evidence) :
    confirmed check_33061315807e_24 e = true ↔ e.sameCase = true ∧ e.common check_33061315807e_24.head = .yes ∧
      (∃ s ∈ check_33061315807e_24.items, matched check_33061315807e_24 e s = true) ∧
      (requiresAll check_33061315807e_24.mode = true → ∀ s ∈ check_33061315807e_24.items, accounted check_33061315807e_24 e s = true) :=
  confirmed_iff check_33061315807e_24 e
set_option maxRecDepth 4096 in
example : tests check_33061315807e_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第六条（节选）　交通运输主管部门及其所属的交通运输综合行政执法机构依法行使下列公路路政管理职责：（一）宣传、贯彻执行公路管理的法律、法规；（二）保护和管理公路路产；（三）实施公路路政巡查；（四）管理公路两侧建筑控制区；（五）维持公路养护作业现场秩序；（六）依法查处违反路政管理法律、法规的行为；（七）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_15f3f914075c_6 : Rule :=
  ⟨"交通运输主管部门及其所属的交通运输综合行政执法机构依法行使下列公路路政管理职责：", .role, ["宣传、贯彻执行公路管理的法律、法规", "保护和管理公路路产", "实施公路路政巡查", "管理公路两侧建筑控制区", "维持公路养护作业现场秩序", "依法查处违反路政管理法律、法规的行为", "法律、法规规定的其他职责"]⟩
theorem rule_15f3f914075c_6 (e : Evidence) :
    confirmed check_15f3f914075c_6 e = true ↔ e.sameCase = true ∧ e.common check_15f3f914075c_6.head = .yes ∧
      (∃ s ∈ check_15f3f914075c_6.items, matched check_15f3f914075c_6 e s = true) ∧
      (requiresAll check_15f3f914075c_6.mode = true → ∀ s ∈ check_15f3f914075c_6.items, accounted check_15f3f914075c_6 e s = true) :=
  confirmed_iff check_15f3f914075c_6 e
set_option maxRecDepth 4096 in
example : tests check_15f3f914075c_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十八条（节选）　停产停业损失补偿范围：（一）停产停业期间净利润损失的补偿；（二）停产停业期间员工基本生活补助；（三）可搬迁设施设备的拆卸、运输、安装、调试费用；（四）无法恢复设施设备的残余价值补偿。
列举事项的分项归属
-/
def check_4379b9a28128_38 : Rule :=
  ⟨"停产停业损失补偿范围：", .candidate, ["停产停业期间净利润损失的补偿", "停产停业期间员工基本生活补助", "可搬迁设施设备的拆卸、运输、安装、调试费用", "无法恢复设施设备的残余价值补偿"]⟩
theorem rule_4379b9a28128_38 (e : Evidence) :
    confirmed check_4379b9a28128_38 e = true ↔ e.sameCase = true ∧ e.common check_4379b9a28128_38.head = .yes ∧
      (∃ s ∈ check_4379b9a28128_38.items, matched check_4379b9a28128_38 e s = true) ∧
      (requiresAll check_4379b9a28128_38.mode = true → ∀ s ∈ check_4379b9a28128_38.items, accounted check_4379b9a28128_38 e s = true) :=
  confirmed_iff check_4379b9a28128_38 e
set_option maxRecDepth 4096 in
example : tests check_4379b9a28128_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十二条（节选）　选区选举工作领导小组的职责：（一）宣传选举法和本细则；（二）汇总本选区提出的代表候选人名单，并将选民酝酿、讨论、协商代表候选人的意见报告选举委员会；（三）办理选民登记、投票选举等事项；（四）办理选举委员会交办的其他工作。
职责清单中适用项目的记录
-/
def check_3f133be2ef77_12 : Rule :=
  ⟨"选区选举工作领导小组的职责：", .role, ["宣传选举法和本细则", "汇总本选区提出的代表候选人名单，并将选民酝酿、讨论、协商代表候选人的意见报告选举委员会", "办理选民登记、投票选举等事项", "办理选举委员会交办的其他工作"]⟩
theorem rule_3f133be2ef77_12 (e : Evidence) :
    confirmed check_3f133be2ef77_12 e = true ↔ e.sameCase = true ∧ e.common check_3f133be2ef77_12.head = .yes ∧
      (∃ s ∈ check_3f133be2ef77_12.items, matched check_3f133be2ef77_12 e s = true) ∧
      (requiresAll check_3f133be2ef77_12.mode = true → ∀ s ∈ check_3f133be2ef77_12.items, accounted check_3f133be2ef77_12 e s = true) :=
  confirmed_iff check_3f133be2ef77_12 e
set_option maxRecDepth 4096 in
example : tests check_3f133be2ef77_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十八条（节选）　常务委员会通过下列方式向社会公布本办法第五十六条规定的有关事项：（一）当地新闻媒体；（二）常务委员会及其他相关国家机关的网站；（三）常务委员会公报；（四）召开新闻发布会；（五）其他适当方式。
列举事项的分项归属
-/
def check_29cdf146ee94_58 : Rule :=
  ⟨"常务委员会通过下列方式向社会公布本办法第五十六条规定的有关事项：", .candidate, ["当地新闻媒体", "常务委员会及其他相关国家机关的网站", "常务委员会公报", "召开新闻发布会", "其他适当方式"]⟩
theorem rule_29cdf146ee94_58 (e : Evidence) :
    confirmed check_29cdf146ee94_58 e = true ↔ e.sameCase = true ∧ e.common check_29cdf146ee94_58.head = .yes ∧
      (∃ s ∈ check_29cdf146ee94_58.items, matched check_29cdf146ee94_58 e s = true) ∧
      (requiresAll check_29cdf146ee94_58.mode = true → ∀ s ∈ check_29cdf146ee94_58.items, accounted check_29cdf146ee94_58 e s = true) :=
  confirmed_iff check_29cdf146ee94_58 e
set_option maxRecDepth 4096 in
example : tests check_29cdf146ee94_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第十五条（节选）　县级以上人民代表大会财政经济委员会对预算草案初步方案进行初步审查的主要内容：（一）上一年度预算执行情况是否符合本级人民代表大会的预算决议的要求；（二）预算编制是否完整，是否符合预算法第四十六条的规定;（三）财政政策贯彻落实中央方针政策和党委决策部署的情况，财政政策的合理性、可行性、可持续性情况；（四）一般公共预算收入安排与经济社会发展目标、国家宏观调控总体要求相适应的情况，一般公共预算支出总量、结构及其增减情况，调整优化支出结构、重点支出预算和支出政策相衔接的情况，重大投资项目资金安排和实施效果情况；（五）政府性基金收支政策和预算安排的合理性、可行性、可持续性的情况，政府性基金支出使用情况；（六）国有资本经营预算范围和制度建设情况，国有资本足额上缴收益和产权转让等收入的情况，支出使用方向和项目执行情况；（七）社会保险基金收支安排、财政补助和预算平衡的情况，预算安排贯彻落实社会保障政策的情况；（八）部门各项收支全部纳入预算的情况，部门预算与支出政策、部门职责衔接匹配的情况，部门重点项目预算安排和绩效的情况，新增资产配置情况，结转资金使用情况，审计查出问题整改落实情况；（九）转移支付预算下达和使用的情况，保障本级财政事权和支出责任的情况，健全规范转移支付制度、优化转移支付结构的情况，转移支付绩效情况；（十）地方政府债务限额分配、新增债务规模合理性、纳入预算管理情况，政府债务资金投向和使用情况，债务偿还情况，化解地方政府债务风险情况。
列举事项的分项归属
-/
def check_0da8de37db15_15 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会对预算草案初步方案进行初步审查的主要内容：", .candidate, ["上一年度预算执行情况是否符合本级人民代表大会的预算决议的要求", "预算编制是否完整，是否符合预算法第四十六条的规定", "财政政策贯彻落实中央方针政策和党委决策部署的情况，财政政策的合理性、可行性、可持续性情况", "一般公共预算收入安排与经济社会发展目标、国家宏观调控总体要求相适应的情况，一般公共预算支出总量、结构及其增减情况，调整优化支出结构、重点支出预算和支出政策相衔接的情况，重大投资项目资金安排和实施效果情况", "政府性基金收支政策和预算安排的合理性、可行性、可持续性的情况，政府性基金支出使用情况", "国有资本经营预算范围和制度建设情况，国有资本足额上缴收益和产权转让等收入的情况，支出使用方向和项目执行情况", "社会保险基金收支安排、财政补助和预算平衡的情况，预算安排贯彻落实社会保障政策的情况", "部门各项收支全部纳入预算的情况，部门预算与支出政策、部门职责衔接匹配的情况，部门重点项目预算安排和绩效的情况，新增资产配置情况，结转资金使用情况，审计查出问题整改落实情况", "转移支付预算下达和使用的情况，保障本级财政事权和支出责任的情况，健全规范转移支付制度、优化转移支付结构的情况，转移支付绩效情况", "地方政府债务限额分配、新增债务规模合理性、纳入预算管理情况，政府债务资金投向和使用情况，债务偿还情况，化解地方政府债务风险情况"]⟩
theorem rule_0da8de37db15_15 (e : Evidence) :
    confirmed check_0da8de37db15_15 e = true ↔ e.sameCase = true ∧ e.common check_0da8de37db15_15.head = .yes ∧
      (∃ s ∈ check_0da8de37db15_15.items, matched check_0da8de37db15_15 e s = true) ∧
      (requiresAll check_0da8de37db15_15.mode = true → ∀ s ∈ check_0da8de37db15_15.items, accounted check_0da8de37db15_15 e s = true) :=
  confirmed_iff check_0da8de37db15_15 e
set_option maxRecDepth 4096 in
example : tests check_0da8de37db15_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
