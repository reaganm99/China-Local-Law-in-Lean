import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第七条（节选）　市人民代表大会依照法律规定的权限，可以就下列事项制定地方性法规：（一）法律规定由市人民代表大会规定的事项；（二）属于本市的需要制定地方性法规的特别重大事项；（三）规范市人民代表大会自身活动需要制定地方性法规的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_9a18f0e06cd7_7 : Rule :=
  ⟨"市人民代表大会依照法律规定的权限，可以就下列事项制定地方性法规：", .candidate, ["法律规定由市人民代表大会规定的事项", "属于本市的需要制定地方性法规的特别重大事项", "规范市人民代表大会自身活动需要制定地方性法规的事项"]⟩
theorem rule_9a18f0e06cd7_7 (e : Evidence) :
    confirmed check_9a18f0e06cd7_7 e = true ↔ e.sameCase = true ∧ e.common check_9a18f0e06cd7_7.head = .yes ∧
      (∃ s ∈ check_9a18f0e06cd7_7.items, matched check_9a18f0e06cd7_7 e s = true) ∧
      (requiresAll check_9a18f0e06cd7_7.mode = true → ∀ s ∈ check_9a18f0e06cd7_7.items, accounted check_9a18f0e06cd7_7 e s = true) :=
  confirmed_iff check_9a18f0e06cd7_7 e
set_option maxRecDepth 4096 in
example : tests check_9a18f0e06cd7_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十三条（节选）　经常务委员会决定，不是市人民代表大会代表的下列人员可以列席市人民代表大会会议：（一）市级有关机关、团体负责人；（二）本市选出的省人民代表大会代表；（三）县（市、区）人民代表大会常务委员会主任、人民政府县（市、区）长；（四）常务委员会副秘书长、各工作机构和办事机构负责人；（五）邀请列席的其他有关人员。
连续编号分项核对·列举事项的分项归属
-/
def check_89354d4785b3_23 : Rule :=
  ⟨"经常务委员会决定，不是市人民代表大会代表的下列人员可以列席市人民代表大会会议：", .candidate, ["市级有关机关、团体负责人", "本市选出的省人民代表大会代表", "县（市、区）人民代表大会常务委员会主任、人民政府县（市、区）长", "常务委员会副秘书长、各工作机构和办事机构负责人", "邀请列席的其他有关人员"]⟩
theorem rule_89354d4785b3_23 (e : Evidence) :
    confirmed check_89354d4785b3_23 e = true ↔ e.sameCase = true ∧ e.common check_89354d4785b3_23.head = .yes ∧
      (∃ s ∈ check_89354d4785b3_23.items, matched check_89354d4785b3_23 e s = true) ∧
      (requiresAll check_89354d4785b3_23.mode = true → ∀ s ∈ check_89354d4785b3_23.items, accounted check_89354d4785b3_23 e s = true) :=
  confirmed_iff check_89354d4785b3_23 e
set_option maxRecDepth 4096 in
example : tests check_89354d4785b3_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十三条（节选）　住宅专项维修资金用于住宅共用部位、共用设施设备保修期满后的维修、更新和改造，以及下列相关费用的列支：（一）维修、更新和改造过程中产生的招标代理、勘察设计、监理、验收、造价审核等费用；（二）电梯、结构等住宅共用部位、共用设施设备的安全检测评估费用；（三）住宅共用部位、共用设施设备的专项保险费用；（四）业主大会依法决定的与住宅共用部位、共用设施设备维修、更新和改造有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_a7b399073dfb_23 : Rule :=
  ⟨"住宅专项维修资金用于住宅共用部位、共用设施设备保修期满后的维修、更新和改造，以及下列相关费用的列支：", .candidate, ["维修、更新和改造过程中产生的招标代理、勘察设计、监理、验收、造价审核等费用", "电梯、结构等住宅共用部位、共用设施设备的安全检测评估费用", "住宅共用部位、共用设施设备的专项保险费用", "业主大会依法决定的与住宅共用部位、共用设施设备维修、更新和改造有关的其他费用"]⟩
theorem rule_a7b399073dfb_23 (e : Evidence) :
    confirmed check_a7b399073dfb_23 e = true ↔ e.sameCase = true ∧ e.common check_a7b399073dfb_23.head = .yes ∧
      (∃ s ∈ check_a7b399073dfb_23.items, matched check_a7b399073dfb_23 e s = true) ∧
      (requiresAll check_a7b399073dfb_23.mode = true → ∀ s ∈ check_a7b399073dfb_23.items, accounted check_a7b399073dfb_23 e s = true) :=
  confirmed_iff check_a7b399073dfb_23 e
set_option maxRecDepth 4096 in
example : tests check_a7b399073dfb_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第六十八条（节选）　本条例中下列用语的含义：（一）一闸三线工程，即福建省平潭及闽江口水资源配置工程，是指通过从大樟溪引水，调水到平潭、福清、长乐和闽江南港片区的工程，其中“一闸”是指在大樟溪建设莒口拦河闸蓄水，“三线”是指一条引水线路和两条输水线路；（二）高水高排工程，即福州市江北城区山洪防治及生态补水工程，西起闽江北港荆溪浦口、东至鼓山魁岐。
连续编号分项核对·列举事项的分项归属
-/
def check_7b43cc60864e_68 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["一闸三线工程，即福建省平潭及闽江口水资源配置工程，是指通过从大樟溪引水，调水到平潭、福清、长乐和闽江南港片区的工程，其中“一闸”是指在大樟溪建设莒口拦河闸蓄水，“三线”是指一条引水线路和两条输水线路", "高水高排工程，即福州市江北城区山洪防治及生态补水工程，西起闽江北港荆溪浦口、东至鼓山魁岐"]⟩
theorem rule_7b43cc60864e_68 (e : Evidence) :
    confirmed check_7b43cc60864e_68 e = true ↔ e.sameCase = true ∧ e.common check_7b43cc60864e_68.head = .yes ∧
      (∃ s ∈ check_7b43cc60864e_68.items, matched check_7b43cc60864e_68 e s = true) ∧
      (requiresAll check_7b43cc60864e_68.mode = true → ∀ s ∈ check_7b43cc60864e_68.items, accounted check_7b43cc60864e_68 e s = true) :=
  confirmed_iff check_7b43cc60864e_68 e
set_option maxRecDepth 4096 in
example : tests check_7b43cc60864e_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第八条（节选）　下列公共场所禁止吸烟：（一）为孕妇、儿童提供专门服务的医疗卫生机构、社会福利机构的室内外场所，其他医疗卫生机构、社会福利机构的室内场所；（二）学前教育机构、中小学、少年宫及青少年活动中心的室内外场所，其他各类学校及未成年人集中的室内场所；（三）影剧院、音乐厅、档案馆、图书馆、博物馆（院）、美术馆、画院、陈列馆、展览馆、科技馆和文化馆（站）等各类公共科教文化场馆的室内场所；（四）商场（店）、超市、专业批发市场、农贸市场及金融、邮政、通讯企业的室内营业场所；（五）客运公共汽车、城市轨道交通、出租汽车、客渡轮等公共交通工具内；（六）机关、团体、事业单位的室内公共办公场所、会议厅（室）、办事厅、礼（会）堂、食堂、电梯等公共场所；（七）各类体育场馆、运动健身场所；（八）互联网上网服务营业场所；（九）药品、医疗器械经营场所；（十）文物保护单位、风景名胜区、旅游景点、公园的室内场所；（十一）市、县（市、区）人民政府根据举办大型活动的需要，临时增设的禁止吸烟场所；（十二）法律、法规规定的其他禁止吸烟的场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_c628b85c2c8b_8 : Rule :=
  ⟨"下列公共场所禁止吸烟：", .prohibited, ["为孕妇、儿童提供专门服务的医疗卫生机构、社会福利机构的室内外场所，其他医疗卫生机构、社会福利机构的室内场所", "学前教育机构、中小学、少年宫及青少年活动中心的室内外场所，其他各类学校及未成年人集中的室内场所", "影剧院、音乐厅、档案馆、图书馆、博物馆（院）、美术馆、画院、陈列馆、展览馆、科技馆和文化馆（站）等各类公共科教文化场馆的室内场所", "商场（店）、超市、专业批发市场、农贸市场及金融、邮政、通讯企业的室内营业场所", "客运公共汽车、城市轨道交通、出租汽车、客渡轮等公共交通工具内", "机关、团体、事业单位的室内公共办公场所、会议厅（室）、办事厅、礼（会）堂、食堂、电梯等公共场所", "各类体育场馆、运动健身场所", "互联网上网服务营业场所", "药品、医疗器械经营场所", "文物保护单位、风景名胜区、旅游景点、公园的室内场所", "市、县（市、区）人民政府根据举办大型活动的需要，临时增设的禁止吸烟场所", "法律、法规规定的其他禁止吸烟的场所"]⟩
theorem rule_c628b85c2c8b_8 (e : Evidence) :
    confirmed check_c628b85c2c8b_8 e = true ↔ e.sameCase = true ∧ e.common check_c628b85c2c8b_8.head = .yes ∧
      (∃ s ∈ check_c628b85c2c8b_8.items, matched check_c628b85c2c8b_8 e s = true) ∧
      (requiresAll check_c628b85c2c8b_8.mode = true → ∀ s ∈ check_c628b85c2c8b_8.items, accounted check_c628b85c2c8b_8 e s = true) :=
  confirmed_iff check_c628b85c2c8b_8 e
set_option maxRecDepth 4096 in
example : tests check_c628b85c2c8b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十七条（节选）　公园管理单位应当履行下列职责，加强公园管理，为游客提供安全文明服务：（一）制定公园管理制度和突发事件应急预案；（二）保持公园环境卫生整洁；（三）保持公园设备设施完好，定期进行维护并及时维修；（四）保护公园景观和财产，制止破坏公园景观和财产的行为；（五）在公园的醒目处设置服务指示牌及相关的警示标志；（六）规范公园管理人员的服务行为；（七）法律、法规规定的其他职责。
连续编号分项核对·逐项要求的履行记录
-/
def check_db2744900f6b_17 : Rule :=
  ⟨"公园管理单位应当履行下列职责，加强公园管理，为游客提供安全文明服务：", .duty, ["制定公园管理制度和突发事件应急预案", "保持公园环境卫生整洁", "保持公园设备设施完好，定期进行维护并及时维修", "保护公园景观和财产，制止破坏公园景观和财产的行为", "在公园的醒目处设置服务指示牌及相关的警示标志", "规范公园管理人员的服务行为", "法律、法规规定的其他职责"]⟩
theorem rule_db2744900f6b_17 (e : Evidence) :
    confirmed check_db2744900f6b_17 e = true ↔ e.sameCase = true ∧ e.common check_db2744900f6b_17.head = .yes ∧
      (∃ s ∈ check_db2744900f6b_17.items, matched check_db2744900f6b_17 e s = true) ∧
      (requiresAll check_db2744900f6b_17.mode = true → ∀ s ∈ check_db2744900f6b_17.items, accounted check_db2744900f6b_17 e s = true) :=
  confirmed_iff check_db2744900f6b_17 e
set_option maxRecDepth 4096 in
example : tests check_db2744900f6b_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十六条（节选）　禁止携犬进入下列场所：（一）党政机关、事业单位等办公场所；（二）学校、幼儿园和医院等教育医疗场所；（三）博物馆、展览馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所；（四）青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所；（五）烈士陵园、革命教育基地等场所；（六）法律、法规规定的其他场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_a9d12d9a9870_26 : Rule :=
  ⟨"禁止携犬进入下列场所：", .prohibited, ["党政机关、事业单位等办公场所", "学校、幼儿园和医院等教育医疗场所", "博物馆、展览馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所", "青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所", "烈士陵园、革命教育基地等场所", "法律、法规规定的其他场所"]⟩
theorem rule_a9d12d9a9870_26 (e : Evidence) :
    confirmed check_a9d12d9a9870_26 e = true ↔ e.sameCase = true ∧ e.common check_a9d12d9a9870_26.head = .yes ∧
      (∃ s ∈ check_a9d12d9a9870_26.items, matched check_a9d12d9a9870_26 e s = true) ∧
      (requiresAll check_a9d12d9a9870_26.mode = true → ∀ s ∈ check_a9d12d9a9870_26.items, accounted check_a9d12d9a9870_26 e s = true) :=
  confirmed_iff check_a9d12d9a9870_26 e
set_option maxRecDepth 4096 in
example : tests check_a9d12d9a9870_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十七条（节选）　下列场所，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携犬进入：（一）集贸市场、商场、宾馆和餐厅等经营场所；（二）候车室、候机室等场所；（三）法律、法规规定的其他场所。
连续编号分项核对·列举事项的分项归属
-/
def check_a9d12d9a9870_27 : Rule :=
  ⟨"下列场所，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携犬进入：", .candidate, ["集贸市场、商场、宾馆和餐厅等经营场所", "候车室、候机室等场所", "法律、法规规定的其他场所"]⟩
theorem rule_a9d12d9a9870_27 (e : Evidence) :
    confirmed check_a9d12d9a9870_27 e = true ↔ e.sameCase = true ∧ e.common check_a9d12d9a9870_27.head = .yes ∧
      (∃ s ∈ check_a9d12d9a9870_27.items, matched check_a9d12d9a9870_27 e s = true) ∧
      (requiresAll check_a9d12d9a9870_27.mode = true → ∀ s ∈ check_a9d12d9a9870_27.items, accounted check_a9d12d9a9870_27 e s = true) :=
  confirmed_iff check_a9d12d9a9870_27 e
set_option maxRecDepth 4096 in
example : tests check_a9d12d9a9870_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第五条（节选）　市和有关县（市、区）人民政府应当在年度财政预算中统筹安排资金，用于支持下列寿山石雕刻技艺保护工作：（一）寿山石雕刻技艺的调查、记录、整理；（二）寿山石雕行业人才的培养；（三）寿山石雕刻技艺的研究、交流、宣传、展示、竞赛等活动；（四）寿山石雕文化综合产业基地和文化生态保护区的建设；（五）奖励寿山石雕刻技艺发展与创新中有突出贡献的公民、法人和其他组织；（六）法律法规规定的寿山石雕刻技艺保护的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_23bec4089733_5 : Rule :=
  ⟨"市和有关县（市、区）人民政府应当在年度财政预算中统筹安排资金，用于支持下列寿山石雕刻技艺保护工作：", .candidate, ["寿山石雕刻技艺的调查、记录、整理", "寿山石雕行业人才的培养", "寿山石雕刻技艺的研究、交流、宣传、展示、竞赛等活动", "寿山石雕文化综合产业基地和文化生态保护区的建设", "奖励寿山石雕刻技艺发展与创新中有突出贡献的公民、法人和其他组织", "法律法规规定的寿山石雕刻技艺保护的其他事项"]⟩
theorem rule_23bec4089733_5 (e : Evidence) :
    confirmed check_23bec4089733_5 e = true ↔ e.sameCase = true ∧ e.common check_23bec4089733_5.head = .yes ∧
      (∃ s ∈ check_23bec4089733_5.items, matched check_23bec4089733_5 e s = true) ∧
      (requiresAll check_23bec4089733_5.mode = true → ∀ s ∈ check_23bec4089733_5.items, accounted check_23bec4089733_5 e s = true) :=
  confirmed_iff check_23bec4089733_5 e
set_option maxRecDepth 4096 in
example : tests check_23bec4089733_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十六条（节选）　下列影响交通的不文明行为列入重点治理清单：（一）驾驶机动车行经人行横道未停车让行；（二）驾驶机动车违反规定使用远光灯；（三）驾驶、乘坐机动车时向道路抛撒物品；（四）未主动避让执行紧急任务的警车、消防车、救护车、工程救险车；（五）驾驶非机动车逆向行驶、超速行驶，违规载人载物。
连续编号分项核对·列举事项的分项归属
-/
def check_f90cb62a7e56_36 : Rule :=
  ⟨"下列影响交通的不文明行为列入重点治理清单：", .candidate, ["驾驶机动车行经人行横道未停车让行", "驾驶机动车违反规定使用远光灯", "驾驶、乘坐机动车时向道路抛撒物品", "未主动避让执行紧急任务的警车、消防车、救护车、工程救险车", "驾驶非机动车逆向行驶、超速行驶，违规载人载物"]⟩
theorem rule_f90cb62a7e56_36 (e : Evidence) :
    confirmed check_f90cb62a7e56_36 e = true ↔ e.sameCase = true ∧ e.common check_f90cb62a7e56_36.head = .yes ∧
      (∃ s ∈ check_f90cb62a7e56_36.items, matched check_f90cb62a7e56_36 e s = true) ∧
      (requiresAll check_f90cb62a7e56_36.mode = true → ∀ s ∈ check_f90cb62a7e56_36.items, accounted check_f90cb62a7e56_36 e s = true) :=
  confirmed_iff check_f90cb62a7e56_36 e
set_option maxRecDepth 4096 in
example : tests check_f90cb62a7e56_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十条（节选）　重点单位应当按照下列规定履行气象灾害防御责任：（一）指定专人实时接收气象灾害预警信息，并及时处置；（二）安装、使用气象灾害预警信息接收与传播设备，并维持其正常运行；（三）制定气象灾害应急预案，应急预案应当包括单位概况、响应程序、后期处置、预案演练等内容；（四）每年至少组织开展一次气象灾害应急演练；（五）定期开展气象灾害隐患巡查，整改巡查发现的问题；（六）设计避灾路线图，建设避灾场所，并在显著位置设置相关指示标识；（七）建立健全气象灾害防御工作档案；（八）法律、法规规定的其他气象灾害防御责任。
连续编号分项核对·列举事项的分项归属
-/
def check_f0340ce2a788_10 : Rule :=
  ⟨"重点单位应当按照下列规定履行气象灾害防御责任：", .candidate, ["指定专人实时接收气象灾害预警信息，并及时处置", "安装、使用气象灾害预警信息接收与传播设备，并维持其正常运行", "制定气象灾害应急预案，应急预案应当包括单位概况、响应程序、后期处置、预案演练等内容", "每年至少组织开展一次气象灾害应急演练", "定期开展气象灾害隐患巡查，整改巡查发现的问题", "设计避灾路线图，建设避灾场所，并在显著位置设置相关指示标识", "建立健全气象灾害防御工作档案", "法律、法规规定的其他气象灾害防御责任"]⟩
theorem rule_f0340ce2a788_10 (e : Evidence) :
    confirmed check_f0340ce2a788_10 e = true ↔ e.sameCase = true ∧ e.common check_f0340ce2a788_10.head = .yes ∧
      (∃ s ∈ check_f0340ce2a788_10.items, matched check_f0340ce2a788_10 e s = true) ∧
      (requiresAll check_f0340ce2a788_10.mode = true → ∀ s ∈ check_f0340ce2a788_10.items, accounted check_f0340ce2a788_10 e s = true) :=
  confirmed_iff check_f0340ce2a788_10 e
set_option maxRecDepth 4096 in
example : tests check_f0340ce2a788_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十七条（节选）　物业服务区域内的下列设施归属全体业主所有：（一）物业服务用房；（二）垃圾集散间、厕所；（三）按照规划配建的公共绿地、道路、围墙以及其他公共用地使用权；（四）按照规划配建的公共停车场所；（五）建设单位以书面形式在出售物业时承诺归全体业主所有的其他设施。
连续编号分项核对·列举事项的分项归属
-/
def check_e2cc5eec283e_27 : Rule :=
  ⟨"物业服务区域内的下列设施归属全体业主所有：", .candidate, ["物业服务用房", "垃圾集散间、厕所", "按照规划配建的公共绿地、道路、围墙以及其他公共用地使用权", "按照规划配建的公共停车场所", "建设单位以书面形式在出售物业时承诺归全体业主所有的其他设施"]⟩
theorem rule_e2cc5eec283e_27 (e : Evidence) :
    confirmed check_e2cc5eec283e_27 e = true ↔ e.sameCase = true ∧ e.common check_e2cc5eec283e_27.head = .yes ∧
      (∃ s ∈ check_e2cc5eec283e_27.items, matched check_e2cc5eec283e_27 e s = true) ∧
      (requiresAll check_e2cc5eec283e_27.mode = true → ∀ s ∈ check_e2cc5eec283e_27.items, accounted check_e2cc5eec283e_27 e s = true) :=
  confirmed_iff check_e2cc5eec283e_27 e
set_option maxRecDepth 4096 in
example : tests check_e2cc5eec283e_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十二条（节选）　私营企业有权拒绝下列行为：(一)摊派、非法集资及省级以上物价、财政部门核准的项目和标准以外的行政事业性收费，未出示行政事业收费许可证或未使用财政部门统一印制的收费票据的收费；(二)向企业强行推销或强制购买指定商品，强制征订报刊；(三)没有法律、法规、规章依据的检查和处罚；(四)未经法定程序批准或备案的统计；(五)影响企业正常生产经营的采访、参观和企业认为不必要参加的评比、表彰活动；(六)其他损害企业合法权益的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_25865606be1a_22 : Rule :=
  ⟨"私营企业有权拒绝下列行为：", .candidate, ["摊派、非法集资及省级以上物价、财政部门核准的项目和标准以外的行政事业性收费，未出示行政事业收费许可证或未使用财政部门统一印制的收费票据的收费", "向企业强行推销或强制购买指定商品，强制征订报刊", "没有法律、法规、规章依据的检查和处罚", "未经法定程序批准或备案的统计", "影响企业正常生产经营的采访、参观和企业认为不必要参加的评比、表彰活动", "其他损害企业合法权益的行为"]⟩
theorem rule_25865606be1a_22 (e : Evidence) :
    confirmed check_25865606be1a_22 e = true ↔ e.sameCase = true ∧ e.common check_25865606be1a_22.head = .yes ∧
      (∃ s ∈ check_25865606be1a_22.items, matched check_25865606be1a_22 e s = true) ∧
      (requiresAll check_25865606be1a_22.mode = true → ∀ s ∈ check_25865606be1a_22.items, accounted check_25865606be1a_22 e s = true) :=
  confirmed_iff check_25865606be1a_22 e
set_option maxRecDepth 4096 in
example : tests check_25865606be1a_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十二条（节选）　本市优先推广应用下列科学技术成果：（一）能广泛应用，提高产业技术水平，形成一定规模效益，对经济建设或者行业技术进步有明显促进作用的；（二）能促进高产、优质、高效农业和农村经济发展的；（三）能形成高新技术产业，具有国内、国际市场竞争力的；（四）能节约能源与原材料，有效发挥本地资源优势，使资源可持续利用，保护生态环境和改善劳动条件的；（五）能促进少数民族地区、边远贫困地区社会经济发展的。
连续编号分项核对·列举事项的分项归属
-/
def check_22c06a0b0122_12 : Rule :=
  ⟨"本市优先推广应用下列科学技术成果：", .candidate, ["能广泛应用，提高产业技术水平，形成一定规模效益，对经济建设或者行业技术进步有明显促进作用的", "能促进高产、优质、高效农业和农村经济发展的", "能形成高新技术产业，具有国内、国际市场竞争力的", "能节约能源与原材料，有效发挥本地资源优势，使资源可持续利用，保护生态环境和改善劳动条件的", "能促进少数民族地区、边远贫困地区社会经济发展的"]⟩
theorem rule_22c06a0b0122_12 (e : Evidence) :
    confirmed check_22c06a0b0122_12 e = true ↔ e.sameCase = true ∧ e.common check_22c06a0b0122_12.head = .yes ∧
      (∃ s ∈ check_22c06a0b0122_12.items, matched check_22c06a0b0122_12 e s = true) ∧
      (requiresAll check_22c06a0b0122_12.mode = true → ∀ s ∈ check_22c06a0b0122_12.items, accounted check_22c06a0b0122_12 e s = true) :=
  confirmed_iff check_22c06a0b0122_12 e
set_option maxRecDepth 4096 in
example : tests check_22c06a0b0122_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十条（节选）　开发区管委会在辖区内行使以下职权：(一)制定经济和社会发展规划、年度计划，经批准后组织实施；(二)制定行政管理规定并组织实施；(三)审批(或报批)和管理国内外投资者的投资项目、基建项目和更新改造项目；(四)负责土地、基建工程和房地产业的管理；(五)管理财政、税收、工商行政和物价；(六)管理进出口业务，处理涉外经济事务；(七)为国内外投资者、企业事业提供咨询和服务；(八)对用工单位实行劳动管理，保护职工的合法权益；(九)管理环境保护工作，防治污染；(十)兴办、管理公益事业和公用基础设施；(十一)管理社会治安和消防工作；(十二)检查、监督设在开发区内市属分支机构的有关工作；(十三)协调设在开发区内非市属分支机构(含中央、省属单位)的有关工作；(十四)省、市人民政府授予的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_de5e858c9b1f_10 : Rule :=
  ⟨"开发区管委会在辖区内行使以下职权：", .candidate, ["制定经济和社会发展规划、年度计划，经批准后组织实施", "制定行政管理规定并组织实施", "审批(或报批)和管理国内外投资者的投资项目、基建项目和更新改造项目", "负责土地、基建工程和房地产业的管理", "管理财政、税收、工商行政和物价", "管理进出口业务，处理涉外经济事务", "为国内外投资者、企业事业提供咨询和服务", "对用工单位实行劳动管理，保护职工的合法权益", "管理环境保护工作，防治污染", "兴办、管理公益事业和公用基础设施", "管理社会治安和消防工作", "检查、监督设在开发区内市属分支机构的有关工作", "协调设在开发区内非市属分支机构(含中央、省属单位)的有关工作", "省、市人民政府授予的其他职权"]⟩
theorem rule_de5e858c9b1f_10 (e : Evidence) :
    confirmed check_de5e858c9b1f_10 e = true ↔ e.sameCase = true ∧ e.common check_de5e858c9b1f_10.head = .yes ∧
      (∃ s ∈ check_de5e858c9b1f_10.items, matched check_de5e858c9b1f_10 e s = true) ∧
      (requiresAll check_de5e858c9b1f_10.mode = true → ∀ s ∈ check_de5e858c9b1f_10.items, accounted check_de5e858c9b1f_10 e s = true) :=
  confirmed_iff check_de5e858c9b1f_10 e
set_option maxRecDepth 4096 in
example : tests check_de5e858c9b1f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十八条（节选）　违反本条例规定，有下列行为之一的，可以根据情节轻重，对国家机关、社会团体、国有企业事业组织的负有直接责任的领导人和直接责任人，给予行政处分：(一)虚报瞒报数量占实际数量百分之五十以上的，给予撤职处分；(二)虚报瞒报数量占实际数量百分之二十以上百分之五十以下，或者一年内拒报统计数据三次以上的，给予记大过或者降级处分；(三)虚报瞒报数量占实际数量百分之五以上百分之二十以下，或者一年内迟报统计数据三次以上的，给予警告或者记过处分；(四)伪造、篡改统计数据，或者对未经批准(备案)制发统计报表进行统计调查的，擅自公布统计资料造成严重后果的，给予记大过以上的处分；(五)擅自调动统计人员或者任用无资格证书统计人员的，给予警告处分，并责令其在限期内改正。
连续编号分项核对·择一事由的触发
-/
def check_92a800910462_18 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，可以根据情节轻重，对国家机关、社会团体、国有企业事业组织的负有直接责任的领导人和直接责任人，给予行政处分：", .reason, ["虚报瞒报数量占实际数量百分之五十以上的，给予撤职处分", "虚报瞒报数量占实际数量百分之二十以上百分之五十以下，或者一年内拒报统计数据三次以上的，给予记大过或者降级处分", "虚报瞒报数量占实际数量百分之五以上百分之二十以下，或者一年内迟报统计数据三次以上的，给予警告或者记过处分", "伪造、篡改统计数据，或者对未经批准(备案)制发统计报表进行统计调查的，擅自公布统计资料造成严重后果的，给予记大过以上的处分", "擅自调动统计人员或者任用无资格证书统计人员的，给予警告处分，并责令其在限期内改正"]⟩
theorem rule_92a800910462_18 (e : Evidence) :
    confirmed check_92a800910462_18 e = true ↔ e.sameCase = true ∧ e.common check_92a800910462_18.head = .yes ∧
      (∃ s ∈ check_92a800910462_18.items, matched check_92a800910462_18 e s = true) ∧
      (requiresAll check_92a800910462_18.mode = true → ∀ s ∈ check_92a800910462_18.items, accounted check_92a800910462_18 e s = true) :=
  confirmed_iff check_92a800910462_18 e
set_option maxRecDepth 4096 in
example : tests check_92a800910462_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第五条（节选）　市和有关县（市、区）人民政府应当在年度财政预算中统筹安排专项资金，用于支持下列脱胎漆器技艺保护工作：（一）脱胎漆器技艺的调查、记录、整理；（二）脱胎漆器行业人才的培养；（三）脱胎漆器技艺的研究、交流、宣传、展示等活动；（四）脱胎漆器行业开拓市场活动；（五）脱胎漆器技艺保护基地的建设；（六）获得大型展览、比赛荣誉或者在脱胎漆器技艺保护中有突出贡献的单位和个人的奖励；（七）法律法规规定的脱胎漆器技艺保护其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_2ad1c08051fc_5 : Rule :=
  ⟨"市和有关县（市、区）人民政府应当在年度财政预算中统筹安排专项资金，用于支持下列脱胎漆器技艺保护工作：", .candidate, ["脱胎漆器技艺的调查、记录、整理", "脱胎漆器行业人才的培养", "脱胎漆器技艺的研究、交流、宣传、展示等活动", "脱胎漆器行业开拓市场活动", "脱胎漆器技艺保护基地的建设", "获得大型展览、比赛荣誉或者在脱胎漆器技艺保护中有突出贡献的单位和个人的奖励", "法律法规规定的脱胎漆器技艺保护其他事项"]⟩
theorem rule_2ad1c08051fc_5 (e : Evidence) :
    confirmed check_2ad1c08051fc_5 e = true ↔ e.sameCase = true ∧ e.common check_2ad1c08051fc_5.head = .yes ∧
      (∃ s ∈ check_2ad1c08051fc_5.items, matched check_2ad1c08051fc_5 e s = true) ∧
      (requiresAll check_2ad1c08051fc_5.mode = true → ∀ s ∈ check_2ad1c08051fc_5.items, accounted check_2ad1c08051fc_5 e s = true) :=
  confirmed_iff check_2ad1c08051fc_5 e
set_option maxRecDepth 4096 in
example : tests check_2ad1c08051fc_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十三条（节选）　在轨道交通设施范围内禁止下列影响轨道交通运营秩序、轨道交通设施容貌和环境卫生的行为：（一）追逐打闹，大声喧哗，躺卧、踩踏坐席；（二）在自动扶梯上跑动或者逆向行走；（三）使用滑板、溜冰鞋、轮滑鞋等物品；（四）在非规定区域候车、未按规定上下车；（五）在车站付费区以及列车车厢内饮食，除婴儿饮食、病人服药外；（六）擅自从事销售活动，揽客拉客；（七）其他影响轨道交通运营秩序、轨道交通设施容貌和环境卫生的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_c1c8ed7b74ac_33 : Rule :=
  ⟨"在轨道交通设施范围内禁止下列影响轨道交通运营秩序、轨道交通设施容貌和环境卫生的行为：", .prohibited, ["追逐打闹，大声喧哗，躺卧、踩踏坐席", "在自动扶梯上跑动或者逆向行走", "使用滑板、溜冰鞋、轮滑鞋等物品", "在非规定区域候车、未按规定上下车", "在车站付费区以及列车车厢内饮食，除婴儿饮食、病人服药外", "擅自从事销售活动，揽客拉客", "其他影响轨道交通运营秩序、轨道交通设施容貌和环境卫生的行为"]⟩
theorem rule_c1c8ed7b74ac_33 (e : Evidence) :
    confirmed check_c1c8ed7b74ac_33 e = true ↔ e.sameCase = true ∧ e.common check_c1c8ed7b74ac_33.head = .yes ∧
      (∃ s ∈ check_c1c8ed7b74ac_33.items, matched check_c1c8ed7b74ac_33 e s = true) ∧
      (requiresAll check_c1c8ed7b74ac_33.mode = true → ∀ s ∈ check_c1c8ed7b74ac_33.items, accounted check_c1c8ed7b74ac_33 e s = true) :=
  confirmed_iff check_c1c8ed7b74ac_33 e
set_option maxRecDepth 4096 in
example : tests check_c1c8ed7b74ac_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第六条（节选）　市和有关县（市、区）人民政府应当在年度财政预算中统筹安排专项资金，用于支持下列软木画技艺保护工作：（一）软木画技艺的调查、记录、整理；（二）软木画行业人才的培养；（三）软木画技艺的研究、交流、宣传、展示等活动；（四）软木画技艺保护基地的建设与维护；（五）软木画精品的征集、收购；（六）获得大型展赛荣誉的软木画从艺人员的奖励；（七）符合条件的软木画从艺人员和销售网点的补助；（八）在软木画技艺保护中有突出贡献的单位和个人的奖励；（九）法律法规规定的软木画技艺保护其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_458bcebead27_6 : Rule :=
  ⟨"市和有关县（市、区）人民政府应当在年度财政预算中统筹安排专项资金，用于支持下列软木画技艺保护工作：", .candidate, ["软木画技艺的调查、记录、整理", "软木画行业人才的培养", "软木画技艺的研究、交流、宣传、展示等活动", "软木画技艺保护基地的建设与维护", "软木画精品的征集、收购", "获得大型展赛荣誉的软木画从艺人员的奖励", "符合条件的软木画从艺人员和销售网点的补助", "在软木画技艺保护中有突出贡献的单位和个人的奖励", "法律法规规定的软木画技艺保护其他事项"]⟩
theorem rule_458bcebead27_6 (e : Evidence) :
    confirmed check_458bcebead27_6 e = true ↔ e.sameCase = true ∧ e.common check_458bcebead27_6.head = .yes ∧
      (∃ s ∈ check_458bcebead27_6.items, matched check_458bcebead27_6 e s = true) ∧
      (requiresAll check_458bcebead27_6.mode = true → ∀ s ∈ check_458bcebead27_6.items, accounted check_458bcebead27_6 e s = true) :=
  confirmed_iff check_458bcebead27_6 e
set_option maxRecDepth 4096 in
example : tests check_458bcebead27_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第十三条（节选）　市教育、工业和信息化、人力资源和社会保障行政主管部门应当支持本市行政区域内的中高等职业院校采取下列措施，促进软木画技艺发展：（一）设置软木画相关专业或者专业方向，按照有关规定发放专项奖学金；（二）联合软木画生产企业建立软木画人才实训基地，培养软木画专业人才；（三）建立软木画技艺传承保护研究机构，开展软木画技艺与文化的理论研究和学术交流。
连续编号分项核对·列举事项的分项归属
-/
def check_458bcebead27_13 : Rule :=
  ⟨"市教育、工业和信息化、人力资源和社会保障行政主管部门应当支持本市行政区域内的中高等职业院校采取下列措施，促进软木画技艺发展：", .candidate, ["设置软木画相关专业或者专业方向，按照有关规定发放专项奖学金", "联合软木画生产企业建立软木画人才实训基地，培养软木画专业人才", "建立软木画技艺传承保护研究机构，开展软木画技艺与文化的理论研究和学术交流"]⟩
theorem rule_458bcebead27_13 (e : Evidence) :
    confirmed check_458bcebead27_13 e = true ↔ e.sameCase = true ∧ e.common check_458bcebead27_13.head = .yes ∧
      (∃ s ∈ check_458bcebead27_13.items, matched check_458bcebead27_13 e s = true) ∧
      (requiresAll check_458bcebead27_13.mode = true → ∀ s ∈ check_458bcebead27_13.items, accounted check_458bcebead27_13 e s = true) :=
  confirmed_iff check_458bcebead27_13 e
set_option maxRecDepth 4096 in
example : tests check_458bcebead27_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第三条（节选）　本规定所称的保护传承内容，包括下列具有历史、文学、艺术、科学价值的闽剧文化表现形式以及相关的实物和场所：（一）闽剧的福州方言声腔、优秀传统剧目、传统表演艺术、音乐、舞台美术、剧本、曲谱等；（二）与闽剧密切相关的乐器、舞台等制作技艺；（三）与闽剧密切相关的文献资料、历史档案、影音资料、器具实物、场所设施；（四）闽剧特有的传统习俗；（五）与闽剧密切相关的其他需要保护传承对象。
连续编号分项核对·列举事项的分项归属
-/
def check_1087593c9d7e_3 : Rule :=
  ⟨"本规定所称的保护传承内容，包括下列具有历史、文学、艺术、科学价值的闽剧文化表现形式以及相关的实物和场所：", .candidate, ["闽剧的福州方言声腔、优秀传统剧目、传统表演艺术、音乐、舞台美术、剧本、曲谱等", "与闽剧密切相关的乐器、舞台等制作技艺", "与闽剧密切相关的文献资料、历史档案、影音资料、器具实物、场所设施", "闽剧特有的传统习俗", "与闽剧密切相关的其他需要保护传承对象"]⟩
theorem rule_1087593c9d7e_3 (e : Evidence) :
    confirmed check_1087593c9d7e_3 e = true ↔ e.sameCase = true ∧ e.common check_1087593c9d7e_3.head = .yes ∧
      (∃ s ∈ check_1087593c9d7e_3.items, matched check_1087593c9d7e_3 e s = true) ∧
      (requiresAll check_1087593c9d7e_3.mode = true → ∀ s ∈ check_1087593c9d7e_3.items, accounted check_1087593c9d7e_3 e s = true) :=
  confirmed_iff check_1087593c9d7e_3 e
set_option maxRecDepth 4096 in
example : tests check_1087593c9d7e_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第二条（节选）　本条例所称的窃电行为是指以非法占用电能为目的，采用隐蔽或者其他手段实施的下列不计或者少计电量、电费的用电行为：(一)在供电企业的供电设施或者其他用户的用电设施上擅自接线用电；(二)绕越用电计量装置用电；(三)伪造或者开启法定或者授权的计量检定机构加封的用电计量装置封印用电；(四)故意损坏用电计量装置用电；(五)故意使用电计量装置计量不准确或者失效；(六)实行分时段电价计费的用户非法改变分时计价装置用电；(七)采用其他方法非法占用电能的。
连续编号分项核对·列举事项的分项归属
-/
def check_3bb53ac0bd19_2 : Rule :=
  ⟨"本条例所称的窃电行为是指以非法占用电能为目的，采用隐蔽或者其他手段实施的下列不计或者少计电量、电费的用电行为：", .candidate, ["在供电企业的供电设施或者其他用户的用电设施上擅自接线用电", "绕越用电计量装置用电", "伪造或者开启法定或者授权的计量检定机构加封的用电计量装置封印用电", "故意损坏用电计量装置用电", "故意使用电计量装置计量不准确或者失效", "实行分时段电价计费的用户非法改变分时计价装置用电", "采用其他方法非法占用电能的"]⟩
theorem rule_3bb53ac0bd19_2 (e : Evidence) :
    confirmed check_3bb53ac0bd19_2 e = true ↔ e.sameCase = true ∧ e.common check_3bb53ac0bd19_2.head = .yes ∧
      (∃ s ∈ check_3bb53ac0bd19_2.items, matched check_3bb53ac0bd19_2 e s = true) ∧
      (requiresAll check_3bb53ac0bd19_2.mode = true → ∀ s ∈ check_3bb53ac0bd19_2.items, accounted check_3bb53ac0bd19_2 e s = true) :=
  confirmed_iff check_3bb53ac0bd19_2 e
set_option maxRecDepth 4096 in
example : tests check_3bb53ac0bd19_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十一条（节选）　禁止在以民用航空无线电台天线为中心的范围内从事下列活动：(一)在半径700米以内架设110千伏以下的架空高压输电线；(二)在半径200米以内修建电力排灌站，架空金属线或者存放金属堆积物；(三)在半径120米以内修建高于8米的建筑物；(四)在半径50米以内修建高于3米的建筑物。
连续编号分项核对·列举事项的分项归属
-/
def check_e74110da441e_21 : Rule :=
  ⟨"禁止在以民用航空无线电台天线为中心的范围内从事下列活动：", .candidate, ["在半径700米以内架设110千伏以下的架空高压输电线", "在半径200米以内修建电力排灌站，架空金属线或者存放金属堆积物", "在半径120米以内修建高于8米的建筑物", "在半径50米以内修建高于3米的建筑物"]⟩
theorem rule_e74110da441e_21 (e : Evidence) :
    confirmed check_e74110da441e_21 e = true ↔ e.sameCase = true ∧ e.common check_e74110da441e_21.head = .yes ∧
      (∃ s ∈ check_e74110da441e_21.items, matched check_e74110da441e_21 e s = true) ∧
      (requiresAll check_e74110da441e_21.mode = true → ∀ s ∈ check_e74110da441e_21.items, accounted check_e74110da441e_21 e s = true) :=
  confirmed_iff check_e74110da441e_21 e
set_option maxRecDepth 4096 in
example : tests check_e74110da441e_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十条（节选）　福清融侨经济技术开发区管理委员会(以下简称开发区管委会)代表福清市人民政府对开发区实行统一领导和管理，依法行使下列职权：(一)编制开发区总体规划和经济、社会发展规划，经批准后组织实施；(二)制定行政管理规定并组织实施；(三)负责开发区投资项目、基建项目和更新改造项目的审核、批准或登记；(四)管理土地、建设和房产业；(五)管理财政、工商行政和物价；(六)管理进出口业务，处理涉外经济事务；(七)为国内外投资者、企事业单位提供咨询与服务；(八)负责劳动监督管理，保护企业和职工合法权益；(九)负责监督管理环境建设与保护工作，防治污染和其他公害；(十)兴办、管理公益事业和公用基础设施；(十一)管理社会治安与消防安全；(十二)检查、监督设在开发区内的福清市属分支机构或派出机构的有关工作，协调设在开发区非市属机构(含中央、省、地市属单位)的有关工作；(十三)省、福州市及福清市人民政府授予的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_30687452a989_10 : Rule :=
  ⟨"福清融侨经济技术开发区管理委员会(以下简称开发区管委会)代表福清市人民政府对开发区实行统一领导和管理，依法行使下列职权：", .candidate, ["编制开发区总体规划和经济、社会发展规划，经批准后组织实施", "制定行政管理规定并组织实施", "负责开发区投资项目、基建项目和更新改造项目的审核、批准或登记", "管理土地、建设和房产业", "管理财政、工商行政和物价", "管理进出口业务，处理涉外经济事务", "为国内外投资者、企事业单位提供咨询与服务", "负责劳动监督管理，保护企业和职工合法权益", "负责监督管理环境建设与保护工作，防治污染和其他公害", "兴办、管理公益事业和公用基础设施", "管理社会治安与消防安全", "检查、监督设在开发区内的福清市属分支机构或派出机构的有关工作，协调设在开发区非市属机构(含中央、省、地市属单位)的有关工作", "省、福州市及福清市人民政府授予的其他职权"]⟩
theorem rule_30687452a989_10 (e : Evidence) :
    confirmed check_30687452a989_10 e = true ↔ e.sameCase = true ∧ e.common check_30687452a989_10.head = .yes ∧
      (∃ s ∈ check_30687452a989_10.items, matched check_30687452a989_10 e s = true) ∧
      (requiresAll check_30687452a989_10.mode = true → ∀ s ∈ check_30687452a989_10.items, accounted check_30687452a989_10 e s = true) :=
  confirmed_iff check_30687452a989_10 e
set_option maxRecDepth 4096 in
example : tests check_30687452a989_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
