import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十三条（节选）　市、县人民政府及有关行政部门应当扶持企业、科研机构、高等学校以及其他组织开展专利知识培训，提高专利管理人员的业务素质。
并列两项任务
-/
def check_c68baed0e66b_13 : Rule := ⟨"市、县人民政府及有关行政部门", "扶持企业、科研机构、高等学校以及其他组织开展专利知识培训", "提高专利管理人员的业务素质", []⟩
theorem rule_c68baed0e66b_13 (x : Record) :
    review check_c68baed0e66b_13 x = .missing ↔ gap check_c68baed0e66b_13 x :=
  missing_iff check_c68baed0e66b_13 x
example : tests check_c68baed0e66b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第二十七条（节选）　工程沿线市、县人民政府应当加强水政监察力量建设，健全水政监察队伍。
并列两项任务
-/
def check_16a55e2d1ea0_27 : Rule := ⟨"工程沿线市、县人民政府", "加强水政监察力量建设", "健全水政监察队伍", []⟩
theorem rule_16a55e2d1ea0_27 (x : Record) :
    review check_16a55e2d1ea0_27 x = .missing ↔ gap check_16a55e2d1ea0_27 x :=
  missing_iff check_16a55e2d1ea0_27 x
example : tests check_16a55e2d1ea0_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三十六条（节选）　省、市、县人民政府应当加大对蒙满医药等少数民族医药传承创新、科学研究和资源保护的扶持力度，推动蒙满医药等少数民族医药发展。
并列两项任务
-/
def check_83c1cf6cfbdb_36 : Rule := ⟨"省、市、县人民政府", "加大对蒙满医药等少数民族医药传承创新、科学研究和资源保护的扶持力度", "推动蒙满医药等少数民族医药发展", []⟩
theorem rule_83c1cf6cfbdb_36 (x : Record) :
    review check_83c1cf6cfbdb_36 x = .missing ↔ gap check_83c1cf6cfbdb_36 x :=
  missing_iff check_83c1cf6cfbdb_36 x
example : tests check_83c1cf6cfbdb_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第二十四条（节选）　教育行政部门应当鼓励并组织城镇学校采取师资交流、代培教师、设备、图书捐赠等方式，开展对口支援工作，帮助农村学校改善办学条件，提高教学质量。
并列四项任务
-/
def check_97cce4475a5f_24 : Rule := ⟨"教育行政部门", "鼓励并组织城镇学校采取师资交流、代培教师、设备、图书捐赠等方式", "开展对口支援工作", ["帮助农村学校改善办学条件", "提高教学质量"]⟩
theorem rule_97cce4475a5f_24 (x : Record) :
    review check_97cce4475a5f_24 x = .missing ↔ gap check_97cce4475a5f_24 x :=
  missing_iff check_97cce4475a5f_24 x
example : tests check_97cce4475a5f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第二十三条（节选）　各级人民政府应当建立鼓励各类人才参与乡村建设的激励机制，支持教育、科技、文化旅游、医疗卫生、规划建设、法律服务等人才服务乡村振兴事业；
并列两项任务
-/
def check_eb0bbe4c8b6d_23 : Rule := ⟨"各级人民政府", "建立鼓励各类人才参与乡村建设的激励机制", "支持教育、科技、文化旅游、医疗卫生、规划建设、法律服务等人才服务乡村振兴事业", []⟩
theorem rule_eb0bbe4c8b6d_23 (x : Record) :
    review check_eb0bbe4c8b6d_23 x = .missing ↔ gap check_eb0bbe4c8b6d_23 x :=
  missing_iff check_eb0bbe4c8b6d_23 x
example : tests check_eb0bbe4c8b6d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第四十条（节选）　省、市、县人民政府应当统筹规划、建设、管护农村道路交通、供水供电供气、广播电视、客运、网络、物流、消防、防灾减灾、垃圾污水处理等公共基础设施和新型基础设施，推动城乡基础设施互联互通。
并列两项任务
-/
def check_eb0bbe4c8b6d_40 : Rule := ⟨"省、市、县人民政府", "统筹规划、建设、管护农村道路交通、供水供电供气、广播电视、客运、网络、物流、消防、防灾减灾、垃圾污水处理等公共基础设施和新型基础设施", "推动城乡基础设施互联互通", []⟩
theorem rule_eb0bbe4c8b6d_40 (x : Record) :
    review check_eb0bbe4c8b6d_40 x = .missing ↔ gap check_eb0bbe4c8b6d_40 x :=
  missing_iff check_eb0bbe4c8b6d_40 x
example : tests check_eb0bbe4c8b6d_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第十四条（节选）　省、市、县人民政府及其有关部门应当采取措施，培育和发展为托育服务、养老服务、医疗护理、家政服务等生活性服务业提供服务的人力资源市场。
并列两项任务
-/
def check_7dddee3249dd_14 : Rule := ⟨"省、市、县人民政府及其有关部门", "采取措施", "培育和发展为托育服务、养老服务、医疗护理、家政服务等生活性服务业提供服务的人力资源市场", []⟩
theorem rule_7dddee3249dd_14 (x : Record) :
    review check_7dddee3249dd_14 x = .missing ↔ gap check_7dddee3249dd_14 x :=
  missing_iff check_7dddee3249dd_14 x
example : tests check_7dddee3249dd_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第八条（节选）　人力资源和社会保障主管部门、工会组织和企业代表组织应当建立会商机制，确定本区域内年度工资集体协商指导意见，研究处理工资集体协商方面的重要事项，组织工资专项集体合同履约情况的检查评估。
并列四项任务
-/
def check_872e9c994410_8 : Rule := ⟨"人力资源和社会保障主管部门、工会组织和企业代表组织", "建立会商机制", "确定本区域内年度工资集体协商指导意见", ["研究处理工资集体协商方面的重要事项", "组织工资专项集体合同履约情况的检查评估"]⟩
theorem rule_872e9c994410_8 (x : Record) :
    review check_872e9c994410_8 x = .missing ↔ gap check_872e9c994410_8 x :=
  missing_iff check_872e9c994410_8 x
example : tests check_872e9c994410_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十八条（节选）　省、市、县人民政府及其有关部门应当建立健全以知识、技术、管理、技能等创新要素按贡献参与分配的收入分配机制和人才流动前期培养补偿机制，实行股权、期权等中长期激励政策。
并列两项任务
-/
def check_53e4e1419acc_18 : Rule := ⟨"省、市、县人民政府及其有关部门", "建立健全以知识、技术、管理、技能等创新要素按贡献参与分配的收入分配机制和人才流动前期培养补偿机制", "实行股权、期权等中长期激励政策", []⟩
theorem rule_53e4e1419acc_18 (x : Record) :
    review check_53e4e1419acc_18 x = .missing ↔ gap check_53e4e1419acc_18 x :=
  missing_iff check_53e4e1419acc_18 x
example : tests check_53e4e1419acc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第十五条（节选）　省、市、县人民政府及其有关部门应当制定激励措施，引导金融机构为市场主体提供优质融资服务。
并列两项任务
-/
def check_40647c718fb4_15 : Rule := ⟨"省、市、县人民政府及其有关部门", "制定激励措施", "引导金融机构为市场主体提供优质融资服务", []⟩
theorem rule_40647c718fb4_15 (x : Record) :
    review check_40647c718fb4_15 x = .missing ↔ gap check_40647c718fb4_15 x :=
  missing_iff check_40647c718fb4_15 x
example : tests check_40647c718fb4_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第十七条（节选）　知识产权部门应当建立知识产权运营平台，开展知识产权价值评估和质押融资。
并列两项任务
-/
def check_40647c718fb4_17 : Rule := ⟨"知识产权部门", "建立知识产权运营平台", "开展知识产权价值评估和质押融资", []⟩
theorem rule_40647c718fb4_17 (x : Record) :
    review check_40647c718fb4_17 x = .missing ↔ gap check_40647c718fb4_17 x :=
  missing_iff check_40647c718fb4_17 x
example : tests check_40647c718fb4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十六条（节选）　市、县人民政府及有关部门应当加强生态环境建设，构建绿色产业体系，鼓励企业实行国际通行的环境和能源管理体系，加快绿色生态保护和修复，建设低碳循环、节水节能、持续发展的绿色城市。
并列五项任务
-/
def check_40647c718fb4_56 : Rule := ⟨"市、县人民政府及有关部门", "加强生态环境建设", "构建绿色产业体系", ["鼓励企业实行国际通行的环境和能源管理体系", "加快绿色生态保护和修复", "建设低碳循环、节水节能、持续发展的绿色城市"]⟩
theorem rule_40647c718fb4_56 (x : Record) :
    review check_40647c718fb4_56 x = .missing ↔ gap check_40647c718fb4_56 x :=
  missing_iff check_40647c718fb4_56 x
example : tests check_40647c718fb4_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第三十一条（节选）　省、市人民政府及其有关部门应当建立和完善产业损害预警机制，指导和帮助中小企业采取措施规避风险。
并列两项任务
-/
def check_4a38d5e67beb_31 : Rule := ⟨"省、市人民政府及其有关部门", "建立和完善产业损害预警机制", "指导和帮助中小企业采取措施规避风险", []⟩
theorem rule_4a38d5e67beb_31 (x : Record) :
    review check_4a38d5e67beb_31 x = .missing ↔ gap check_4a38d5e67beb_31 x :=
  missing_iff check_4a38d5e67beb_31 x
example : tests check_4a38d5e67beb_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第九条（节选）　省、市、县人民政府及其有关部门应当促进公平竞争政策与产业政策相协调，推动产业政策向普惠化和功能性转型，优化完善产业政策实施方式。
并列三项任务
-/
def check_88c94f584724_9 : Rule := ⟨"省、市、县人民政府及其有关部门", "促进公平竞争政策与产业政策相协调", "推动产业政策向普惠化和功能性转型", ["优化完善产业政策实施方式"]⟩
theorem rule_88c94f584724_9 (x : Record) :
    review check_88c94f584724_9 x = .missing ↔ gap check_88c94f584724_9 x :=
  missing_iff check_88c94f584724_9 x
example : tests check_88c94f584724_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第三十条（节选）　省、市、县人民政府及其有关部门应当倡导和培育公平竞争文化，加强竞争法律法规和政策宣传、培训，促进形成公平竞争、诚信守约的社会氛围。
并列三项任务
-/
def check_88c94f584724_30 : Rule := ⟨"省、市、县人民政府及其有关部门", "倡导和培育公平竞争文化", "加强竞争法律法规和政策宣传、培训", ["促进形成公平竞争、诚信守约的社会氛围"]⟩
theorem rule_88c94f584724_30 (x : Record) :
    review check_88c94f584724_30 x = .missing ↔ gap check_88c94f584724_30 x :=
  missing_iff check_88c94f584724_30 x
example : tests check_88c94f584724_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十八条（节选）　省、市、县人民政府应当整合利用闲置资源，改造建设养老服务设施，引导和支持社会力量将具备条件的闲置办公用房、学校、医院、培训中心、疗养院等改造为养老服务设施。
并列三项任务
-/
def check_a83ad8cdf931_18 : Rule := ⟨"省、市、县人民政府", "整合利用闲置资源", "改造建设养老服务设施", ["引导和支持社会力量将具备条件的闲置办公用房、学校、医院、培训中心、疗养院等改造为养老服务设施"]⟩
theorem rule_a83ad8cdf931_18 (x : Record) :
    review check_a83ad8cdf931_18 x = .missing ↔ gap check_a83ad8cdf931_18 x :=
  missing_iff check_a83ad8cdf931_18 x
example : tests check_a83ad8cdf931_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第三十七条（节选）　省、市、县人民政府应当建立健全卫生健康、民政、医疗保障等多部门协同推进医养结合的工作机制，统筹医疗卫生和养老服务资源，促进融合发展。
并列三项任务
-/
def check_a83ad8cdf931_37 : Rule := ⟨"省、市、县人民政府", "建立健全卫生健康、民政、医疗保障等多部门协同推进医养结合的工作机制", "统筹医疗卫生和养老服务资源", ["促进融合发展"]⟩
theorem rule_a83ad8cdf931_37 (x : Record) :
    review check_a83ad8cdf931_37 x = .missing ↔ gap check_a83ad8cdf931_37 x :=
  missing_iff check_a83ad8cdf931_37 x
example : tests check_a83ad8cdf931_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第三十九条（节选）　省卫生健康、医疗保障、民政等部门应当建立养老区、医疗区床位等转换机制，推动床位间规范转换。
并列两项任务
-/
def check_a83ad8cdf931_39 : Rule := ⟨"省卫生健康、医疗保障、民政等部门", "建立养老区、医疗区床位等转换机制", "推动床位间规范转换", []⟩
theorem rule_a83ad8cdf931_39 (x : Record) :
    review check_a83ad8cdf931_39 x = .missing ↔ gap check_a83ad8cdf931_39 x :=
  missing_iff check_a83ad8cdf931_39 x
example : tests check_a83ad8cdf931_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十五条（节选）　省、市、县人民政府及其有关部门应当整合中医、康复和护理资源，发挥中医药在健康养老中的作用，支持中医药资源进入养老机构、社区和老年人家庭，推动中医药与养老融合发展。
并列四项任务
-/
def check_a83ad8cdf931_45 : Rule := ⟨"省、市、县人民政府及其有关部门", "整合中医、康复和护理资源", "发挥中医药在健康养老中的作用", ["支持中医药资源进入养老机构、社区和老年人家庭", "推动中医药与养老融合发展"]⟩
theorem rule_a83ad8cdf931_45 (x : Record) :
    review check_a83ad8cdf931_45 x = .missing ↔ gap check_a83ad8cdf931_45 x :=
  missing_iff check_a83ad8cdf931_45 x
example : tests check_a83ad8cdf931_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第七十条（节选）　省、市、县人民政府应当建立健全养老服务综合监督管理制度，制定养老服务监督管理责任清单，明确各部门的责任分工。
并列三项任务
-/
def check_a83ad8cdf931_70 : Rule := ⟨"省、市、县人民政府", "建立健全养老服务综合监督管理制度", "制定养老服务监督管理责任清单", ["明确各部门的责任分工"]⟩
theorem rule_a83ad8cdf931_70 (x : Record) :
    review check_a83ad8cdf931_70 x = .missing ↔ gap check_a83ad8cdf931_70 x :=
  missing_iff check_a83ad8cdf931_70 x
example : tests check_a83ad8cdf931_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第六条（节选）　省、市、县人民政府有关部门应当加强植物新品种保护工作，鼓励和扶持种业科技创新、植物新品种培育及成果转化，健全知识产权保护机制。
并列三项任务
-/
def check_84f422e01734_6 : Rule := ⟨"省、市、县人民政府有关部门", "加强植物新品种保护工作", "鼓励和扶持种业科技创新、植物新品种培育及成果转化", ["健全知识产权保护机制"]⟩
theorem rule_84f422e01734_6 (x : Record) :
    review check_84f422e01734_6 x = .missing ↔ gap check_84f422e01734_6 x :=
  missing_iff check_84f422e01734_6 x
example : tests check_84f422e01734_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十一条（节选）　省、市、县人民政府应当支持种质资源保护、种业基础研究、重大科技育种攻关，扶持和服务地方特色优势农作物种业的发展，鼓励和支持花生、谷子、高粱等地方特色优势农作物良种选育、改良、引进、试验、示范、推广。
并列三项任务
-/
def check_84f422e01734_31 : Rule := ⟨"省、市、县人民政府", "支持种质资源保护、种业基础研究、重大科技育种攻关", "扶持和服务地方特色优势农作物种业的发展", ["鼓励和支持花生、谷子、高粱等地方特色优势农作物良种选育、改良、引进、试验、示范、推广"]⟩
theorem rule_84f422e01734_31 (x : Record) :
    review check_84f422e01734_31 x = .missing ↔ gap check_84f422e01734_31 x :=
  missing_iff check_84f422e01734_31 x
example : tests check_84f422e01734_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十五条（节选）　省、市人民政府应当落实国家南繁规划，支持南繁基地的建设，加大科研支持力度，完善科研育种、配套生产生活设施建设。
并列四项任务
-/
def check_84f422e01734_35 : Rule := ⟨"省、市人民政府", "落实国家南繁规划", "支持南繁基地的建设", ["加大科研支持力度", "完善科研育种、配套生产生活设施建设"]⟩
theorem rule_84f422e01734_35 (x : Record) :
    review check_84f422e01734_35 x = .missing ↔ gap check_84f422e01734_35 x :=
  missing_iff check_84f422e01734_35 x
example : tests check_84f422e01734_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第六条（节选）　各级劳动保障行政部门应当公布举报电话，设置举报信箱，设立举报接待室。
并列三项任务
-/
def check_507fe8d4dca0_6 : Rule := ⟨"各级劳动保障行政部门", "公布举报电话", "设置举报信箱", ["设立举报接待室"]⟩
theorem rule_507fe8d4dca0_6 (x : Record) :
    review check_507fe8d4dca0_6 x = .missing ↔ gap check_507fe8d4dca0_6 x :=
  missing_iff check_507fe8d4dca0_6 x
example : tests check_507fe8d4dca0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十七条（节选）　省、市、县人民政府应当统筹规划，加大医疗废物智能化管理的投入，推动人工智能等新一代信息技术在医疗废物收集、运送、贮存、处置等全流程的应用。
并列三项任务
-/
def check_fe19e983ddc7_17 : Rule := ⟨"省、市、县人民政府", "统筹规划", "加大医疗废物智能化管理的投入", ["推动人工智能等新一代信息技术在医疗废物收集、运送、贮存、处置等全流程的应用"]⟩
theorem rule_fe19e983ddc7_17 (x : Record) :
    review check_fe19e983ddc7_17 x = .missing ↔ gap check_fe19e983ddc7_17 x :=
  missing_iff check_fe19e983ddc7_17 x
example : tests check_fe19e983ddc7_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第十五条（节选）　县级人大常委会应当加强街道人大工委信息化建设，指导推动街道人大工委运用现代信息技术开展工作。
并列两项任务
-/
def check_d6cbd0c27456_15 : Rule := ⟨"县级人大常委会", "加强街道人大工委信息化建设", "指导推动街道人大工委运用现代信息技术开展工作", []⟩
theorem rule_d6cbd0c27456_15 (x : Record) :
    review check_d6cbd0c27456_15 x = .missing ↔ gap check_d6cbd0c27456_15 x :=
  missing_iff check_d6cbd0c27456_15 x
example : tests check_d6cbd0c27456_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第八条（节选）　省、市、县人民政府应当加强反走私综合治理工作区域合作，建立信息交流和执法协作机制。
并列两项任务
-/
def check_cbac84cf4eac_8 : Rule := ⟨"省、市、县人民政府", "加强反走私综合治理工作区域合作", "建立信息交流和执法协作机制", []⟩
theorem rule_cbac84cf4eac_8 (x : Record) :
    review check_cbac84cf4eac_8 x = .missing ↔ gap check_cbac84cf4eac_8 x :=
  missing_iff check_cbac84cf4eac_8 x
example : tests check_cbac84cf4eac_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十五条（节选）　省、市、县人民代表大会常务委员会应当加强备案审查工作队伍建设，明确负责规范性文件备案审查工作的机构和人员，加强人员培训，提高备案审查工作能力。
并列四项任务
-/
def check_21c4442da8a2_25 : Rule := ⟨"省、市、县人民代表大会常务委员会", "加强备案审查工作队伍建设", "明确负责规范性文件备案审查工作的机构和人员", ["加强人员培训", "提高备案审查工作能力"]⟩
theorem rule_21c4442da8a2_25 (x : Record) :
    review check_21c4442da8a2_25 x = .missing ↔ gap check_21c4442da8a2_25 x :=
  missing_iff check_21c4442da8a2_25 x
example : tests check_21c4442da8a2_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第八条（节选）　省、市、县人民政府应当组织有关部门在财税政策、用地安排、租金减免、政府采购等方面，扶持和发展固体废物综合利用项目，促进固体废物综合利用园区化、规模化和产业化。
并列三项任务
-/
def check_4ccffeecb6d9_8 : Rule := ⟨"省、市、县人民政府", "组织有关部门在财税政策、用地安排、租金减免、政府采购等方面", "扶持和发展固体废物综合利用项目", ["促进固体废物综合利用园区化、规模化和产业化"]⟩
theorem rule_4ccffeecb6d9_8 (x : Record) :
    review check_4ccffeecb6d9_8 x = .missing ↔ gap check_4ccffeecb6d9_8 x :=
  missing_iff check_4ccffeecb6d9_8 x
example : tests check_4ccffeecb6d9_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十二条（节选）　省、市、县人民政府应当加强建筑垃圾污染环境防治，实行建筑垃圾分类处理制度，依法制定包括源头减量、分类处理、消纳设施和场所布局及建设等在内的建筑垃圾污染环境防治工作规划，提升建筑垃圾治理水平。
并列四项任务
-/
def check_4ccffeecb6d9_32 : Rule := ⟨"省、市、县人民政府", "加强建筑垃圾污染环境防治", "实行建筑垃圾分类处理制度", ["依法制定包括源头减量、分类处理、消纳设施和场所布局及建设等在内的建筑垃圾污染环境防治工作规划", "提升建筑垃圾治理水平"]⟩
theorem rule_4ccffeecb6d9_32 (x : Record) :
    review check_4ccffeecb6d9_32 x = .missing ↔ gap check_4ccffeecb6d9_32 x :=
  missing_iff check_4ccffeecb6d9_32 x
example : tests check_4ccffeecb6d9_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十三条（节选）　市、县人民政府及其住房城乡建设主管部门应当完善建筑垃圾减量政策措施，推广绿色设计、绿色建材选用、绿色施工和新型建造方式，推进建筑垃圾源头减量。
并列三项任务
-/
def check_4ccffeecb6d9_33 : Rule := ⟨"市、县人民政府及其住房城乡建设主管部门", "完善建筑垃圾减量政策措施", "推广绿色设计、绿色建材选用、绿色施工和新型建造方式", ["推进建筑垃圾源头减量"]⟩
theorem rule_4ccffeecb6d9_33 (x : Record) :
    review check_4ccffeecb6d9_33 x = .missing ↔ gap check_4ccffeecb6d9_33 x :=
  missing_iff check_4ccffeecb6d9_33 x
example : tests check_4ccffeecb6d9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第十一条（节选）　省、市、县人民政府应当制定本行政区域的粮食应急预案，明确应急响应等级和地方储备粮动用方案。
并列两项任务
-/
def check_65ef02f4cd23_11 : Rule := ⟨"省、市、县人民政府", "制定本行政区域的粮食应急预案", "明确应急响应等级和地方储备粮动用方案", []⟩
theorem rule_65ef02f4cd23_11 (x : Record) :
    review check_65ef02f4cd23_11 x = .missing ↔ gap check_65ef02f4cd23_11 x :=
  missing_iff check_65ef02f4cd23_11 x
example : tests check_65ef02f4cd23_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第五条（节选）　市、县人民政府应当组织有关部门建立城市体检评估制度，加强体检评估信息平台建设，完善城市体检评估指标体系，采取城市自体检、第三方体检和社会满意度调查相结合的方式开展城市体检，确定更新范围和更新重点。
并列五项任务
-/
def check_5989b6e871b5_5 : Rule := ⟨"市、县人民政府", "组织有关部门建立城市体检评估制度", "加强体检评估信息平台建设", ["完善城市体检评估指标体系", "采取城市自体检、第三方体检和社会满意度调查相结合的方式开展城市体检", "确定更新范围和更新重点"]⟩
theorem rule_5989b6e871b5_5 (x : Record) :
    review check_5989b6e871b5_5 x = .missing ↔ gap check_5989b6e871b5_5 x :=
  missing_iff check_5989b6e871b5_5 x
example : tests check_5989b6e871b5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第八条（节选）　省、市、县人民政府应当组织有关部门完善城市更新项目建设投融资机制，保障城市更新项目资金来源。
并列两项任务
-/
def check_5989b6e871b5_8 : Rule := ⟨"省、市、县人民政府", "组织有关部门完善城市更新项目建设投融资机制", "保障城市更新项目资金来源", []⟩
theorem rule_5989b6e871b5_8 (x : Record) :
    review check_5989b6e871b5_8 x = .missing ↔ gap check_5989b6e871b5_8 x :=
  missing_iff check_5989b6e871b5_8 x
example : tests check_5989b6e871b5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十三条（节选）　市、县人民政府及其有关部门应当优化城市道路网络功能和道路等级配置，建设城市步行和自行车等慢行交通系统，提高城市绿色出行比例。
并列三项任务
-/
def check_5989b6e871b5_13 : Rule := ⟨"市、县人民政府及其有关部门", "优化城市道路网络功能和道路等级配置", "建设城市步行和自行车等慢行交通系统", ["提高城市绿色出行比例"]⟩
theorem rule_5989b6e871b5_13 (x : Record) :
    review check_5989b6e871b5_13 x = .missing ↔ gap check_5989b6e871b5_13 x :=
  missing_iff check_5989b6e871b5_13 x
example : tests check_5989b6e871b5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十四条（节选）　市、县人民政府及其有关部门应当加强城市公园、绿廊绿道、城际生态隔离带等生态基础设施建设，建立高品质绿色空间体系，完善公园绿地在人文休闲、环境保护、防灾避险、净化生态等生态宜居的综合功能。
并列三项任务
-/
def check_5989b6e871b5_14 : Rule := ⟨"市、县人民政府及其有关部门", "加强城市公园、绿廊绿道、城际生态隔离带等生态基础设施建设", "建立高品质绿色空间体系", ["完善公园绿地在人文休闲、环境保护、防灾避险、净化生态等生态宜居的综合功能"]⟩
theorem rule_5989b6e871b5_14 (x : Record) :
    review check_5989b6e871b5_14 x = .missing ↔ gap check_5989b6e871b5_14 x :=
  missing_iff check_5989b6e871b5_14 x
example : tests check_5989b6e871b5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二十四条（节选）　市、县人民政府应当组织城市更新主管部门建立城市治理风险清单管理制度，完善跨部门信息共享、协同预警的信息交流机制和联防联控机制。
并列两项任务
-/
def check_5989b6e871b5_24 : Rule := ⟨"市、县人民政府", "组织城市更新主管部门建立城市治理风险清单管理制度", "完善跨部门信息共享、协同预警的信息交流机制和联防联控机制", []⟩
theorem rule_5989b6e871b5_24 (x : Record) :
    review check_5989b6e871b5_24 x = .missing ↔ gap check_5989b6e871b5_24 x :=
  missing_iff check_5989b6e871b5_24 x
example : tests check_5989b6e871b5_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二十五条（节选）　市、县人民政府应当组织城市更新主管部门和消防救援等有关部门加强既有超高层建筑消防安全管理，提高超高层建筑消防救援能力。
并列两项任务
-/
def check_5989b6e871b5_25 : Rule := ⟨"市、县人民政府", "组织城市更新主管部门和消防救援等有关部门加强既有超高层建筑消防安全管理", "提高超高层建筑消防救援能力", []⟩
theorem rule_5989b6e871b5_25 (x : Record) :
    review check_5989b6e871b5_25 x = .missing ↔ gap check_5989b6e871b5_25 x :=
  missing_iff check_5989b6e871b5_25 x
example : tests check_5989b6e871b5_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十六条（节选）　省、市人民政府应当规范数据交易管理，培育数据交易市场和交易主体，促进数据要素市场化高效配置。
并列三项任务
-/
def check_7cf02a14d973_36 : Rule := ⟨"省、市人民政府", "规范数据交易管理", "培育数据交易市场和交易主体", ["促进数据要素市场化高效配置"]⟩
theorem rule_7cf02a14d973_36 (x : Record) :
    review check_7cf02a14d973_36 x = .missing ↔ gap check_7cf02a14d973_36 x :=
  missing_iff check_7cf02a14d973_36 x
example : tests check_7cf02a14d973_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十一条（节选）　数据收集、持有、管理、使用等数据安全责任单位应当建立本单位、本领域数据安全保护制度，落实有关数据安全的法律、行政法规和国家标准以及网络安全等级保护制度；
并列两项任务
-/
def check_7cf02a14d973_41 : Rule := ⟨"数据收集、持有、管理、使用等数据安全责任单位", "建立本单位、本领域数据安全保护制度", "落实有关数据安全的法律、行政法规和国家标准以及网络安全等级保护制度", []⟩
theorem rule_7cf02a14d973_41 (x : Record) :
    review check_7cf02a14d973_41 x = .missing ↔ gap check_7cf02a14d973_41 x :=
  missing_iff check_7cf02a14d973_41 x
example : tests check_7cf02a14d973_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十二条（节选）　数据收集、持有、管理、使用等数据安全责任单位应当制定本单位、本领域数据安全应急预案，定期组织数据安全风险评估和应急演练；
并列两项任务
-/
def check_7cf02a14d973_42 : Rule := ⟨"数据收集、持有、管理、使用等数据安全责任单位", "制定本单位、本领域数据安全应急预案", "定期组织数据安全风险评估和应急演练", []⟩
theorem rule_7cf02a14d973_42 (x : Record) :
    review check_7cf02a14d973_42 x = .missing ↔ gap check_7cf02a14d973_42 x :=
  missing_iff check_7cf02a14d973_42 x
example : tests check_7cf02a14d973_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第七条（节选）　省、市、县人民政府应当加大对大气污染防治的财政投入，加强资金监督管理，提高资金使用效益。
并列三项任务
-/
def check_c35d5f74b45e_7 : Rule := ⟨"省、市、县人民政府", "加大对大气污染防治的财政投入", "加强资金监督管理", ["提高资金使用效益"]⟩
theorem rule_c35d5f74b45e_7 (x : Record) :
    review check_c35d5f74b45e_7 x = .missing ↔ gap check_c35d5f74b45e_7 x :=
  missing_iff check_c35d5f74b45e_7 x
example : tests check_c35d5f74b45e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十七条（节选）　省、市、县人民政府应当加大对农村学前教育的投入，支持乡（镇）公办中心幼儿园建设，组织下乡支教、配备专职巡回指导教师、资助设施设备和玩具、教具以及儿童读物等，改善办园条件和水平，提高保育教育质量。
并列五项任务
-/
def check_c9f258317277_37 : Rule := ⟨"省、市、县人民政府", "加大对农村学前教育的投入", "支持乡（镇）公办中心幼儿园建设", ["组织下乡支教、配备专职巡回指导教师、资助设施设备和玩具、教具以及儿童读物等", "改善办园条件和水平", "提高保育教育质量"]⟩
theorem rule_c9f258317277_37 (x : Record) :
    review check_c9f258317277_37 x = .missing ↔ gap check_c9f258317277_37 x :=
  missing_iff check_c9f258317277_37 x
example : tests check_c9f258317277_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十一条（节选）　省、市、县人民政府及其有关部门应当鼓励和支持安全生产科学技术研究和安全生产先进技术的推广应用，提高安全生产水平。
并列两项任务
-/
def check_bc112a34703f_11 : Rule := ⟨"省、市、县人民政府及其有关部门", "鼓励和支持安全生产科学技术研究和安全生产先进技术的推广应用", "提高安全生产水平", []⟩
theorem rule_bc112a34703f_11 (x : Record) :
    review check_bc112a34703f_11 x = .missing ↔ gap check_bc112a34703f_11 x :=
  missing_iff check_bc112a34703f_11 x
example : tests check_bc112a34703f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十五条（节选）　应急管理部门应当建立与生产经营单位联网的隐患排查治理信息系统，实行生产经营单位自查自报自改与政府监督检查并网衔接，并建立健全线下配套监督管理制度。
并列三项任务
-/
def check_bc112a34703f_25 : Rule := ⟨"应急管理部门", "建立与生产经营单位联网的隐患排查治理信息系统", "实行生产经营单位自查自报自改与政府监督检查并网衔接", ["并建立健全线下配套监督管理制度"]⟩
theorem rule_bc112a34703f_25 (x : Record) :
    review check_bc112a34703f_25 x = .missing ↔ gap check_bc112a34703f_25 x :=
  missing_iff check_bc112a34703f_25 x
example : tests check_bc112a34703f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四十六条（节选）　省、市、县人民政府应当加大对工伤预防的投入，完善工伤预防、救治和康复机制。
并列两项任务
-/
def check_bc112a34703f_46 : Rule := ⟨"省、市、县人民政府", "加大对工伤预防的投入", "完善工伤预防、救治和康复机制", []⟩
theorem rule_bc112a34703f_46 (x : Record) :
    review check_bc112a34703f_46 x = .missing ↔ gap check_bc112a34703f_46 x :=
  missing_iff check_bc112a34703f_46 x
example : tests check_bc112a34703f_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十三条（节选）　省、市、县（区）人民政府应当加强国土空间生态保护和修复，建立健全生态保护补偿制度，推进山水林田湖草沙系统修复和综合治理。
并列三项任务
-/
def check_95eea9813571_13 : Rule := ⟨"省、市、县（区）人民政府", "加强国土空间生态保护和修复", "建立健全生态保护补偿制度", ["推进山水林田湖草沙系统修复和综合治理"]⟩
theorem rule_95eea9813571_13 (x : Record) :
    review check_95eea9813571_13 x = .missing ↔ gap check_95eea9813571_13 x :=
  missing_iff check_95eea9813571_13 x
example : tests check_95eea9813571_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十八条（节选）　自然资源主管部门应当建立国有建设用地使用权转让、抵押等交易市场，提高存量土地资源的配置效率。
并列两项任务
-/
def check_95eea9813571_18 : Rule := ⟨"自然资源主管部门", "建立国有建设用地使用权转让、抵押等交易市场", "提高存量土地资源的配置效率", []⟩
theorem rule_95eea9813571_18 (x : Record) :
    review check_95eea9813571_18 x = .missing ↔ gap check_95eea9813571_18 x :=
  missing_iff check_95eea9813571_18 x
example : tests check_95eea9813571_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第九条（节选）　县级以上人民政府应当制定相关扶持政策，鼓励和支持妇女就业、创业；
并列两项任务
-/
def check_41c4ef9adeeb_9 : Rule := ⟨"县级以上人民政府", "制定相关扶持政策", "鼓励和支持妇女就业、创业", []⟩
theorem rule_41c4ef9adeeb_9 (x : Record) :
    review check_41c4ef9adeeb_9 x = .missing ↔ gap check_41c4ef9adeeb_9 x :=
  missing_iff check_41c4ef9adeeb_9 x
example : tests check_41c4ef9adeeb_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第十九条（节选）　村民委员会应当采取多种形式征求村民对村务公开情况的意见，接受村民的查询；
并列两项任务
-/
def check_c28e43681fd5_19 : Rule := ⟨"村民委员会", "采取多种形式征求村民对村务公开情况的意见", "接受村民的查询", []⟩
theorem rule_c28e43681fd5_19 (x : Record) :
    review check_c28e43681fd5_19 x = .missing ↔ gap check_c28e43681fd5_19 x :=
  missing_iff check_c28e43681fd5_19 x
example : tests check_c28e43681fd5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二条（节选）　省、辖有自治县的市（以下简称市）的国家机关应当保障自治县的自治机关依法行使自治权，支持和帮助自治县加快经济发展和社会进步。
并列两项任务
-/
def check_4d8ffbd0de34_2 : Rule := ⟨"省、辖有自治县的市（以下简称市）的国家机关", "保障自治县的自治机关依法行使自治权", "支持和帮助自治县加快经济发展和社会进步", []⟩
theorem rule_4d8ffbd0de34_2 (x : Record) :
    review check_4d8ffbd0de34_2 x = .missing ↔ gap check_4d8ffbd0de34_2 x :=
  missing_iff check_4d8ffbd0de34_2 x
example : tests check_4d8ffbd0de34_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十五条（节选）　省、市的科技、发展改革、中小企业、经贸管理等部门应当增加自治县科技投入，支持自治县的科技创新和科技成果转化利用。
并列两项任务
-/
def check_4d8ffbd0de34_15 : Rule := ⟨"省、市的科技、发展改革、中小企业、经贸管理等部门", "增加自治县科技投入", "支持自治县的科技创新和科技成果转化利用", []⟩
theorem rule_4d8ffbd0de34_15 (x : Record) :
    review check_4d8ffbd0de34_15 x = .missing ↔ gap check_4d8ffbd0de34_15 x :=
  missing_iff check_4d8ffbd0de34_15 x
example : tests check_4d8ffbd0de34_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十八条（节选）　省、市林业部门应当帮助自治县制定林业发展规划，调整林业结构，扶持林业产业化经营，增加林业保护、建设的资金投入。
并列四项任务
-/
def check_4d8ffbd0de34_18 : Rule := ⟨"省、市林业部门", "帮助自治县制定林业发展规划", "调整林业结构", ["扶持林业产业化经营", "增加林业保护、建设的资金投入"]⟩
theorem rule_4d8ffbd0de34_18 (x : Record) :
    review check_4d8ffbd0de34_18 x = .missing ↔ gap check_4d8ffbd0de34_18 x :=
  missing_iff check_4d8ffbd0de34_18 x
example : tests check_4d8ffbd0de34_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十四条（节选）　省、市的教育、人事部门应当做好民族师范教育工作，帮助自治县加强教师队伍建设。
并列两项任务
-/
def check_4d8ffbd0de34_24 : Rule := ⟨"省、市的教育、人事部门", "做好民族师范教育工作", "帮助自治县加强教师队伍建设", []⟩
theorem rule_4d8ffbd0de34_24 (x : Record) :
    review check_4d8ffbd0de34_24 x = .missing ↔ gap check_4d8ffbd0de34_24 x :=
  missing_iff check_4d8ffbd0de34_24 x
example : tests check_4d8ffbd0de34_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十七条（节选）　省、市、自治县的教育、文化、广播电视、新闻出版、人事等有关部门应当做好少数民族语言文字的使用、保护和发展工作，制定相关政策，扶持少数民族语言文字出版物的翻译、整理和出版。
并列三项任务
-/
def check_4d8ffbd0de34_27 : Rule := ⟨"省、市、自治县的教育、文化、广播电视、新闻出版、人事等有关部门", "做好少数民族语言文字的使用、保护和发展工作", "制定相关政策", ["扶持少数民族语言文字出版物的翻译、整理和出版"]⟩
theorem rule_4d8ffbd0de34_27 (x : Record) :
    review check_4d8ffbd0de34_27 x = .missing ↔ gap check_4d8ffbd0de34_27 x :=
  missing_iff check_4d8ffbd0de34_27 x
example : tests check_4d8ffbd0de34_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第三十一条（节选）　省、市人事部门应当制定规划，做好少数民族和自治县干部的培训、选拔和使用工作，建立和完善自治县与省、市国家机关和发达地区之间的干部人才交流制度。
并列三项任务
-/
def check_4d8ffbd0de34_31 : Rule := ⟨"省、市人事部门", "制定规划", "做好少数民族和自治县干部的培训、选拔和使用工作", ["建立和完善自治县与省、市国家机关和发达地区之间的干部人才交流制度"]⟩
theorem rule_4d8ffbd0de34_31 (x : Record) :
    review check_4d8ffbd0de34_31 x = .missing ↔ gap check_4d8ffbd0de34_31 x :=
  missing_iff check_4d8ffbd0de34_31 x
example : tests check_4d8ffbd0de34_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十五条（节选）　省、市人民政府应当制定高新技术改造传统产业的有关政策，支持大专院校、研究开发机构与企业开展联合技术攻关。
并列两项任务
-/
def check_6624395082bc_15 : Rule := ⟨"省、市人民政府", "制定高新技术改造传统产业的有关政策", "支持大专院校、研究开发机构与企业开展联合技术攻关", []⟩
theorem rule_6624395082bc_15 (x : Record) :
    review check_6624395082bc_15 x = .missing ↔ gap check_6624395082bc_15 x :=
  missing_iff check_6624395082bc_15 x
example : tests check_6624395082bc_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第六条（节选）　市、县人民政府应当鼓励客运出租汽车行业规模化、集约化、公司化发展，推进出租汽车行业改革，促进运营服务转型升级，维护公平竞争的市场秩序，保护各方合法权益。
并列五项任务
-/
def check_88b55be550a7_6 : Rule := ⟨"市、县人民政府", "鼓励客运出租汽车行业规模化、集约化、公司化发展", "推进出租汽车行业改革", ["促进运营服务转型升级", "维护公平竞争的市场秩序", "保护各方合法权益"]⟩
theorem rule_88b55be550a7_6 (x : Record) :
    review check_88b55be550a7_6 x = .missing ↔ gap check_88b55be550a7_6 x :=
  missing_iff check_88b55be550a7_6 x
example : tests check_88b55be550a7_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第二十四条（节选）　人力资源社会保障、工商等有关行政部门应当加强对人力资源服务机构的监督检查，建立诚信评价制度，并鼓励其提供公益性就业服务。
并列三项任务
-/
def check_baf4a6cf44c1_24 : Rule := ⟨"人力资源社会保障、工商等有关行政部门", "加强对人力资源服务机构的监督检查", "建立诚信评价制度", ["并鼓励其提供公益性就业服务"]⟩
theorem rule_baf4a6cf44c1_24 (x : Record) :
    review check_baf4a6cf44c1_24 x = .missing ↔ gap check_baf4a6cf44c1_24 x :=
  missing_iff check_baf4a6cf44c1_24 x
example : tests check_baf4a6cf44c1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第十八条（节选）　施工单位应当落实质量责任制，加强施工现场的质量管理、计量、测试等基础工作；
并列两项任务
-/
def check_9b8b0c46fd08_18 : Rule := ⟨"施工单位", "落实质量责任制", "加强施工现场的质量管理、计量、测试等基础工作", []⟩
theorem rule_9b8b0c46fd08_18 (x : Record) :
    review check_9b8b0c46fd08_18 x = .missing ↔ gap check_9b8b0c46fd08_18 x :=
  missing_iff check_9b8b0c46fd08_18 x
example : tests check_9b8b0c46fd08_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十六条（节选）　省和有民族教育的市、县教育行政部门应当确定人员具体负责民族教育工作，开展民族教育研究，帮助民族学校有计划地培养师资。
并列三项任务
-/
def check_9c78eff26d9c_16 : Rule := ⟨"省和有民族教育的市、县教育行政部门", "确定人员具体负责民族教育工作", "开展民族教育研究", ["帮助民族学校有计划地培养师资"]⟩
theorem rule_9c78eff26d9c_16 (x : Record) :
    review check_9c78eff26d9c_16 x = .missing ↔ gap check_9c78eff26d9c_16 x :=
  missing_iff check_9c78eff26d9c_16 x
example : tests check_9c78eff26d9c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十四条（节选）　公安交通管理部门应当加强道路交通法律、法规和安全知识宣传教育，依法查处交通违法行为，制止交通不文明行为，引导文明出行；
并列四项任务
-/
def check_20b8f0a91543_24 : Rule := ⟨"公安交通管理部门", "加强道路交通法律、法规和安全知识宣传教育", "依法查处交通违法行为", ["制止交通不文明行为", "引导文明出行"]⟩
theorem rule_20b8f0a91543_24 (x : Record) :
    review check_20b8f0a91543_24 x = .missing ↔ gap check_20b8f0a91543_24 x :=
  missing_iff check_20b8f0a91543_24 x
example : tests check_20b8f0a91543_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十五条（节选）　大型活动的主办、承办单位应当制定文明保障方案，完善相应保障措施，加强对参加人员的文明宣传和教育。
并列三项任务
-/
def check_20b8f0a91543_25 : Rule := ⟨"大型活动的主办、承办单位", "制定文明保障方案", "完善相应保障措施", ["加强对参加人员的文明宣传和教育"]⟩
theorem rule_20b8f0a91543_25 (x : Record) :
    review check_20b8f0a91543_25 x = .missing ↔ gap check_20b8f0a91543_25 x :=
  missing_iff check_20b8f0a91543_25 x
example : tests check_20b8f0a91543_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三条（节选）　省、市、县人民政府应当制定具体措施，优化旅游投资经营环境，扶持具有本地文化特色的旅游业，推动旅游业与相关产业融合发展。
并列四项任务
-/
def check_590508e1bd80_3 : Rule := ⟨"省、市、县人民政府", "制定具体措施", "优化旅游投资经营环境", ["扶持具有本地文化特色的旅游业", "推动旅游业与相关产业融合发展"]⟩
theorem rule_590508e1bd80_3 (x : Record) :
    review check_590508e1bd80_3 x = .missing ↔ gap check_590508e1bd80_3 x :=
  missing_iff check_590508e1bd80_3 x
example : tests check_590508e1bd80_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十一条（节选）　省、市、县人民政府应当引导金融机构创新发展符合旅游业特点的信贷产品和模式，加大对旅游业的信贷支持。
并列两项任务
-/
def check_590508e1bd80_11 : Rule := ⟨"省、市、县人民政府", "引导金融机构创新发展符合旅游业特点的信贷产品和模式", "加大对旅游业的信贷支持", []⟩
theorem rule_590508e1bd80_11 (x : Record) :
    review check_590508e1bd80_11 x = .missing ↔ gap check_590508e1bd80_11 x :=
  missing_iff check_590508e1bd80_11 x
example : tests check_590508e1bd80_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十一条（节选）　省、市、县人民政府应当组织开展旅游资源普查，建立统一的旅游资源数据库，协调旅游资源的开发利用和保护。
并列三项任务
-/
def check_590508e1bd80_21 : Rule := ⟨"省、市、县人民政府", "组织开展旅游资源普查", "建立统一的旅游资源数据库", ["协调旅游资源的开发利用和保护"]⟩
theorem rule_590508e1bd80_21 (x : Record) :
    review check_590508e1bd80_21 x = .missing ↔ gap check_590508e1bd80_21 x :=
  missing_iff check_590508e1bd80_21 x
example : tests check_590508e1bd80_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四十条（节选）　省、市、县人民政府应当加强对旅游市场和旅游服务质量的监督检查，建立健全旅游市场监管部门的联合执法机制。
并列两项任务
-/
def check_590508e1bd80_40 : Rule := ⟨"省、市、县人民政府", "加强对旅游市场和旅游服务质量的监督检查", "建立健全旅游市场监管部门的联合执法机制", []⟩
theorem rule_590508e1bd80_40 (x : Record) :
    review check_590508e1bd80_40 x = .missing ↔ gap check_590508e1bd80_40 x :=
  missing_iff check_590508e1bd80_40 x
example : tests check_590508e1bd80_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第七条（节选）　省、市、县人民政府应当加强机动车使用天然气、电力等清洁能源的研究和推广工作，制定政策和措施，鼓励使用节能环保机动车。
并列三项任务
-/
def check_0d77b392756f_7 : Rule := ⟨"省、市、县人民政府", "加强机动车使用天然气、电力等清洁能源的研究和推广工作", "制定政策和措施", ["鼓励使用节能环保机动车"]⟩
theorem rule_0d77b392756f_7 (x : Record) :
    review check_0d77b392756f_7 x = .missing ↔ gap check_0d77b392756f_7 x :=
  missing_iff check_0d77b392756f_7 x
example : tests check_0d77b392756f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第四条（节选）　机关、团体、企业事业单位和其他组织应当加强本单位档案工作，履行档案工作主体责任，保障档案工作依法开展。
并列三项任务
-/
def check_d721387f8041_4 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "加强本单位档案工作", "履行档案工作主体责任", ["保障档案工作依法开展"]⟩
theorem rule_d721387f8041_4 (x : Record) :
    review check_d721387f8041_4 x = .missing ↔ gap check_d721387f8041_4 x :=
  missing_iff check_d721387f8041_4 x
example : tests check_d721387f8041_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第七条（节选）　省、市、县人民政府应当鼓励、引导、规范企业事业单位、社会组织和个人等社会力量通过捐赠、资助、提供服务等方式，参与和支持档案事业发展。
并列两项任务
-/
def check_d721387f8041_7 : Rule := ⟨"省、市、县人民政府", "鼓励、引导、规范企业事业单位、社会组织和个人等社会力量通过捐赠、资助、提供服务等方式", "参与和支持档案事业发展", []⟩
theorem rule_d721387f8041_7 (x : Record) :
    review check_d721387f8041_7 x = .missing ↔ gap check_d721387f8041_7 x :=
  missing_iff check_d721387f8041_7 x
example : tests check_d721387f8041_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十一条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制，制定档案安全应急管理制度，定期组织应急演练，强化档案安全风险防范，提高应急处置能力。
并列五项任务
-/
def check_d721387f8041_21 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立健全档案安全工作机制", "制定档案安全应急管理制度", ["定期组织应急演练", "强化档案安全风险防范", "提高应急处置能力"]⟩
theorem rule_d721387f8041_21 (x : Record) :
    review check_d721387f8041_21 x = .missing ↔ gap check_d721387f8041_21 x :=
  missing_iff check_d721387f8041_21 x
example : tests check_d721387f8041_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十九条（节选）　省、市、县档案主管部门应当定期组织档案馆和机关、团体、企业事业单位以及其他组织开展红色档案调查工作，组织有关专家开展红色档案认定，指导建立红色档案专题目录和数据库。
并列三项任务
-/
def check_d721387f8041_29 : Rule := ⟨"省、市、县档案主管部门", "定期组织档案馆和机关、团体、企业事业单位以及其他组织开展红色档案调查工作", "组织有关专家开展红色档案认定", ["指导建立红色档案专题目录和数据库"]⟩
theorem rule_d721387f8041_29 (x : Record) :
    review check_d721387f8041_29 x = .missing ↔ gap check_d721387f8041_29 x :=
  missing_iff check_d721387f8041_29 x
example : tests check_d721387f8041_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十一条（节选）　省、市、县人民政府及其有关部门应当做好台风、大风灾害防御，检查建（构）筑物和广告牌匾等设施的防风情况，做好农业设施的防风工作，加强防护林的建设和管理。
并列四项任务
-/
def check_bb2b6795256d_11 : Rule := ⟨"省、市、县人民政府及其有关部门", "做好台风、大风灾害防御", "检查建（构）筑物和广告牌匾等设施的防风情况", ["做好农业设施的防风工作", "加强防护林的建设和管理"]⟩
theorem rule_bb2b6795256d_11 (x : Record) :
    review check_bb2b6795256d_11 x = .missing ↔ gap check_bb2b6795256d_11 x :=
  missing_iff check_bb2b6795256d_11 x
example : tests check_bb2b6795256d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十二条（节选）　省、市、县人民政府及其有关部门应当做好大雾、霾灾害防御，加强对机场、港口、高速公路、铁路等重要场所和交通要道的大雾、霾的监测设施建设。
并列两项任务
-/
def check_bb2b6795256d_12 : Rule := ⟨"省、市、县人民政府及其有关部门", "做好大雾、霾灾害防御", "加强对机场、港口、高速公路、铁路等重要场所和交通要道的大雾、霾的监测设施建设", []⟩
theorem rule_bb2b6795256d_12 (x : Record) :
    review check_bb2b6795256d_12 x = .missing ↔ gap check_bb2b6795256d_12 x :=
  missing_iff check_bb2b6795256d_12 x
example : tests check_bb2b6795256d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第五条（节选）　省、市、县人民政府应当鼓励、支持水利工程管理信息化建设，提升水利工程管理信息化水平。
并列两项任务
-/
def check_9e757a629462_5 : Rule := ⟨"省、市、县人民政府", "鼓励、支持水利工程管理信息化建设", "提升水利工程管理信息化水平", []⟩
theorem rule_9e757a629462_5 (x : Record) :
    review check_9e757a629462_5 x = .missing ↔ gap check_9e757a629462_5 x :=
  missing_iff check_9e757a629462_5 x
example : tests check_9e757a629462_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十九条（节选）　水利、气象、自然资源、生态环境、交通运输等有关部门应当加强水文工作交流与合作，完善水文信息查询系统，构建水文信息综合处理共享平台。
并列三项任务
-/
def check_5448d1d67fce_19 : Rule := ⟨"水利、气象、自然资源、生态环境、交通运输等有关部门", "加强水文工作交流与合作", "完善水文信息查询系统", ["构建水文信息综合处理共享平台"]⟩
theorem rule_5448d1d67fce_19 (x : Record) :
    review check_5448d1d67fce_19 x = .missing ↔ gap check_5448d1d67fce_19 x :=
  missing_iff check_5448d1d67fce_19 x
example : tests check_5448d1d67fce_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十一条（节选）　省、市、县人民政府应当鼓励和引导社会资本参与水污染防治，研究、引进和推广水污染防治先进适用技术、设备，发展水污染防治技术评估、防治设施运营、生态环境恢复、固体废物集中处置等环保产业。
并列三项任务
-/
def check_759fe2726129_11 : Rule := ⟨"省、市、县人民政府", "鼓励和引导社会资本参与水污染防治", "研究、引进和推广水污染防治先进适用技术、设备", ["发展水污染防治技术评估、防治设施运营、生态环境恢复、固体废物集中处置等环保产业"]⟩
theorem rule_759fe2726129_11 (x : Record) :
    review check_759fe2726129_11 x = .missing ↔ gap check_759fe2726129_11 x :=
  missing_iff check_759fe2726129_11 x
example : tests check_759fe2726129_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十条（节选）　省、市、县人民政府应当强化山水林田湖草系统治理，加大江河源头区、水源涵养区、生态敏感区保护力度，维护流域水生态功能。
并列三项任务
-/
def check_759fe2726129_20 : Rule := ⟨"省、市、县人民政府", "强化山水林田湖草系统治理", "加大江河源头区、水源涵养区、生态敏感区保护力度", ["维护流域水生态功能"]⟩
theorem rule_759fe2726129_20 (x : Record) :
    review check_759fe2726129_20 x = .missing ↔ gap check_759fe2726129_20 x :=
  missing_iff check_759fe2726129_20 x
example : tests check_759fe2726129_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十一条（节选）　省、市、县人民政府应当统筹生态保护红线、环境质量底线、资源利用上线的分区管控要求，建立完善建设项目水环境准入清单制度。
并列两项任务
-/
def check_759fe2726129_21 : Rule := ⟨"省、市、县人民政府", "统筹生态保护红线、环境质量底线、资源利用上线的分区管控要求", "建立完善建设项目水环境准入清单制度", []⟩
theorem rule_759fe2726129_21 (x : Record) :
    review check_759fe2726129_21 x = .missing ↔ gap check_759fe2726129_21 x :=
  missing_iff check_759fe2726129_21 x
example : tests check_759fe2726129_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三十二条（节选）　市、县人民政府应当建立水行政、公安、自然资源、生态环境、交通运输、农业农村、林业和草原等部门参与的综合监管协作机制，健全议事会商、信息共享、联合执法以及行政执法与刑事司法衔接等工作机制，依法查处违法行为。
并列三项任务
-/
def check_5f86fcfe0080_32 : Rule := ⟨"市、县人民政府", "建立水行政、公安、自然资源、生态环境、交通运输、农业农村、林业和草原等部门参与的综合监管协作机制", "健全议事会商、信息共享、联合执法以及行政执法与刑事司法衔接等工作机制", ["依法查处违法行为"]⟩
theorem rule_5f86fcfe0080_32 (x : Record) :
    review check_5f86fcfe0080_32 x = .missing ↔ gap check_5f86fcfe0080_32 x :=
  missing_iff check_5f86fcfe0080_32 x
example : tests check_5f86fcfe0080_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第十九条（节选）　省、市、县、乡人民政府应当加强河湖保护宣传教育和舆论引导，提高全社会对河湖保护工作的责任意识参与意识；
并列两项任务
-/
def check_a4039624d036_19 : Rule := ⟨"省、市、县、乡人民政府", "加强河湖保护宣传教育和舆论引导", "提高全社会对河湖保护工作的责任意识参与意识", []⟩
theorem rule_a4039624d036_19 (x : Record) :
    review check_a4039624d036_19 x = .missing ↔ gap check_a4039624d036_19 x :=
  missing_iff check_a4039624d036_19 x
example : tests check_a4039624d036_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第五条（节选）　法律援助机构应当建立健全申请和受理审查、案件指派等法律援助工作制度，提高服务质量。
并列两项任务
-/
def check_0d78b7c20544_5 : Rule := ⟨"法律援助机构", "建立健全申请和受理审查、案件指派等法律援助工作制度", "提高服务质量", []⟩
theorem rule_0d78b7c20544_5 (x : Record) :
    review check_0d78b7c20544_5 x = .missing ↔ gap check_0d78b7c20544_5 x :=
  missing_iff check_0d78b7c20544_5 x
example : tests check_0d78b7c20544_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第三十条（节选）　省、市、县人民政府应当加强对地理信息资源共享和交换工作的组织协调，建立健全地理信息资源共建共享机制，提高地理信息资源的共享水平。
并列三项任务
-/
def check_fa85c2912a87_30 : Rule := ⟨"省、市、县人民政府", "加强对地理信息资源共享和交换工作的组织协调", "建立健全地理信息资源共建共享机制", ["提高地理信息资源的共享水平"]⟩
theorem rule_fa85c2912a87_30 (x : Record) :
    review check_fa85c2912a87_30 x = .missing ↔ gap check_fa85c2912a87_30 x :=
  missing_iff check_fa85c2912a87_30 x
example : tests check_fa85c2912a87_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第五条（节选）　省、沿海地区市、县人民政府应当采取有效措施，推动海洋渔业船舶更新改造、转型升级，鼓励和引导使用标准化船型，提高船舶安全保障能力。
并列四项任务
-/
def check_5b40b9fb44f8_5 : Rule := ⟨"省、沿海地区市、县人民政府", "采取有效措施", "推动海洋渔业船舶更新改造、转型升级", ["鼓励和引导使用标准化船型", "提高船舶安全保障能力"]⟩
theorem rule_5b40b9fb44f8_5 (x : Record) :
    review check_5b40b9fb44f8_5 x = .missing ↔ gap check_5b40b9fb44f8_5 x :=
  missing_iff check_5b40b9fb44f8_5 x
example : tests check_5b40b9fb44f8_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第二十二条（节选）　省、沿海地区市、县人民政府应当推动海洋渔业船舶安全生产基础设施、海上气象监测设施、应急救援基地等建设，加强安全生产应急体系和监管能力建设。
并列两项任务
-/
def check_5b40b9fb44f8_22 : Rule := ⟨"省、沿海地区市、县人民政府", "推动海洋渔业船舶安全生产基础设施、海上气象监测设施、应急救援基地等建设", "加强安全生产应急体系和监管能力建设", []⟩
theorem rule_5b40b9fb44f8_22 (x : Record) :
    review check_5b40b9fb44f8_22 x = .missing ↔ gap check_5b40b9fb44f8_22 x :=
  missing_iff check_5b40b9fb44f8_22 x
example : tests check_5b40b9fb44f8_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十五条（节选）　省、市、县人民政府应当建立健全湿地保护监督检查制度，定期组织检查、评估湿地保护规划实施情况，督促有关部门做好湿地保护工作。
并列三项任务
-/
def check_bf7631348d3d_35 : Rule := ⟨"省、市、县人民政府", "建立健全湿地保护监督检查制度", "定期组织检查、评估湿地保护规划实施情况", ["督促有关部门做好湿地保护工作"]⟩
theorem rule_bf7631348d3d_35 (x : Record) :
    review check_bf7631348d3d_35 x = .missing ↔ gap check_bf7631348d3d_35 x :=
  missing_iff check_bf7631348d3d_35 x
example : tests check_bf7631348d3d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第十八条（节选）　产煤地区市、县人民政府应当组织有关部门制定本行政区域内煤矿特别重大和重大生产安全事故应急救援预案，建立应急救援体系。
并列两项任务
-/
def check_80cae21d12f7_18 : Rule := ⟨"产煤地区市、县人民政府", "组织有关部门制定本行政区域内煤矿特别重大和重大生产安全事故应急救援预案", "建立应急救援体系", []⟩
theorem rule_80cae21d12f7_18 (x : Record) :
    review check_80cae21d12f7_18 x = .missing ↔ gap check_80cae21d12f7_18 x :=
  missing_iff check_80cae21d12f7_18 x
example : tests check_80cae21d12f7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会应当协助电力管理部门和其他有关行政管理部门，做好电力设施保护工作。
并列两项任务
-/
def check_28c7987d7db7_5 : Rule := ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会", "协助电力管理部门和其他有关行政管理部门", "做好电力设施保护工作", []⟩
theorem rule_28c7987d7db7_5 (x : Record) :
    review check_28c7987d7db7_5 x = .missing ↔ gap check_28c7987d7db7_5 x :=
  missing_iff check_28c7987d7db7_5 x
example : tests check_28c7987d7db7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第二十六条（节选）　省、市、县人民政府应当制定老旧住宅电梯更新、改造、大修措施，落实住宅专项维修资金使用渠道，建立紧急动用维修资金程序和维修资金缺失情况下资金筹措机制。
并列三项任务
-/
def check_e5f1bc90fe6c_26 : Rule := ⟨"省、市、县人民政府", "制定老旧住宅电梯更新、改造、大修措施", "落实住宅专项维修资金使用渠道", ["建立紧急动用维修资金程序和维修资金缺失情况下资金筹措机制"]⟩
theorem rule_e5f1bc90fe6c_26 (x : Record) :
    review check_e5f1bc90fe6c_26 x = .missing ↔ gap check_e5f1bc90fe6c_26 x :=
  missing_iff check_e5f1bc90fe6c_26 x
example : tests check_e5f1bc90fe6c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第六条（节选）　省、市、县人民政府应当推进畜牧业生产标准化、规模化、集约化发展，鼓励畜禽产品生产企业开展质量管理体系和无公害畜禽产品等认证。
并列两项任务
-/
def check_95a90ad40c50_6 : Rule := ⟨"省、市、县人民政府", "推进畜牧业生产标准化、规模化、集约化发展", "鼓励畜禽产品生产企业开展质量管理体系和无公害畜禽产品等认证", []⟩
theorem rule_95a90ad40c50_6 (x : Record) :
    review check_95a90ad40c50_6 x = .missing ↔ gap check_95a90ad40c50_6 x :=
  missing_iff check_95a90ad40c50_6 x
example : tests check_95a90ad40c50_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第十四条（节选）　省、市、县知识产权主管部门应当强化知识产权质量导向，引导申请人、代理机构依法进行商标注册申请、专利申请。
并列两项任务
-/
def check_250f920bf3a6_14 : Rule := ⟨"省、市、县知识产权主管部门", "强化知识产权质量导向", "引导申请人、代理机构依法进行商标注册申请、专利申请", []⟩
theorem rule_250f920bf3a6_14 (x : Record) :
    review check_250f920bf3a6_14 x = .missing ↔ gap check_250f920bf3a6_14 x :=
  missing_iff check_250f920bf3a6_14 x
example : tests check_250f920bf3a6_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第十七条（节选）　省高级人民法院、省人民检察院应当建立和推行知识产权司法案件类案检索制度，加强案例指导。
并列两项任务
-/
def check_250f920bf3a6_17 : Rule := ⟨"省高级人民法院、省人民检察院", "建立和推行知识产权司法案件类案检索制度", "加强案例指导", []⟩
theorem rule_250f920bf3a6_17 (x : Record) :
    review check_250f920bf3a6_17 x = .missing ↔ gap check_250f920bf3a6_17 x :=
  missing_iff check_250f920bf3a6_17 x
example : tests check_250f920bf3a6_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十条（节选）　人民法院应当加强知识产权诉讼指引，引导当事人利用公证、电子数据平台等第三方保全证据方式收集、固定证据。
并列两项任务
-/
def check_250f920bf3a6_20 : Rule := ⟨"人民法院", "加强知识产权诉讼指引", "引导当事人利用公证、电子数据平台等第三方保全证据方式收集、固定证据", []⟩
theorem rule_250f920bf3a6_20 (x : Record) :
    review check_250f920bf3a6_20 x = .missing ↔ gap check_250f920bf3a6_20 x :=
  missing_iff check_250f920bf3a6_20 x
example : tests check_250f920bf3a6_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四十条（节选）　省、市、县人民政府应当制定促进信用服务产业发展的政策和措施，鼓励社会资本进入信用服务市场，支持和规范信用服务行业发展。
并列三项任务
-/
def check_3605e77d032a_40 : Rule := ⟨"省、市、县人民政府", "制定促进信用服务产业发展的政策和措施", "鼓励社会资本进入信用服务市场", ["支持和规范信用服务行业发展"]⟩
theorem rule_3605e77d032a_40 (x : Record) :
    review check_3605e77d032a_40 x = .missing ↔ gap check_3605e77d032a_40 x :=
  missing_iff check_3605e77d032a_40 x
example : tests check_3605e77d032a_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第三十七条（节选）　省、市人民政府应当支持禁毒领域技术研究，推动前沿科技在禁毒领域的研究和应用，促进科技成果转化。
并列三项任务
-/
def check_cb6b65fc9be5_37 : Rule := ⟨"省、市人民政府", "支持禁毒领域技术研究", "推动前沿科技在禁毒领域的研究和应用", ["促进科技成果转化"]⟩
theorem rule_cb6b65fc9be5_37 (x : Record) :
    review check_cb6b65fc9be5_37 x = .missing ↔ gap check_cb6b65fc9be5_37 x :=
  missing_iff check_cb6b65fc9be5_37 x
example : tests check_cb6b65fc9be5_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十八条（节选）　县人民政府应当保障乡镇（街道）正常开展科学技术普及等工作，加大对乡镇（街道）科学技术普及等工作的财政投入。
并列两项任务
-/
def check_a273af02f0cb_28 : Rule := ⟨"县人民政府", "保障乡镇（街道）正常开展科学技术普及等工作", "加大对乡镇（街道）科学技术普及等工作的财政投入", []⟩
theorem rule_a273af02f0cb_28 (x : Record) :
    review check_a273af02f0cb_28 x = .missing ↔ gap check_a273af02f0cb_28 x :=
  missing_iff check_a273af02f0cb_28 x
example : tests check_a273af02f0cb_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十九条（节选）　省、市、县人民政府应当完善科技成果评价机制，建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，完善政府、社会组织、企业、投融资机构等共同参与的多元评价体系。
并列三项任务
-/
def check_7cb127f765c1_19 : Rule := ⟨"省、市、县人民政府", "完善科技成果评价机制", "建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向", ["完善政府、社会组织、企业、投融资机构等共同参与的多元评价体系"]⟩
theorem rule_7cb127f765c1_19 (x : Record) :
    review check_7cb127f765c1_19 x = .missing ↔ gap check_7cb127f765c1_19 x :=
  missing_iff check_7cb127f765c1_19 x
example : tests check_7cb127f765c1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十六条（节选）　省、市、县人民政府及其有关部门应当鼓励、支持和保障企业事业单位、社会组织和个人，开展基础研究、应用基础研究、技术创新、成果转化等科技创新活动，建立科研时间保障机制，依法保护各类创新主体合法权益。
并列四项任务
-/
def check_7cb127f765c1_36 : Rule := ⟨"省、市、县人民政府及其有关部门", "鼓励、支持和保障企业事业单位、社会组织和个人", "开展基础研究、应用基础研究、技术创新、成果转化等科技创新活动", ["建立科研时间保障机制", "依法保护各类创新主体合法权益"]⟩
theorem rule_7cb127f765c1_36 (x : Record) :
    review check_7cb127f765c1_36 x = .missing ↔ gap check_7cb127f765c1_36 x :=
  missing_iff check_7cb127f765c1_36 x
example : tests check_7cb127f765c1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十三条（节选）　省、市人民政府应当统筹高新技术产业开发区规划建设、产业发展和创新资源配置，建立高新技术产业开发区高质量发展评价指标体系和动态管理机制。
并列两项任务
-/
def check_7cb127f765c1_53 : Rule := ⟨"省、市人民政府", "统筹高新技术产业开发区规划建设、产业发展和创新资源配置", "建立高新技术产业开发区高质量发展评价指标体系和动态管理机制", []⟩
theorem rule_7cb127f765c1_53 (x : Record) :
    review check_7cb127f765c1_53 x = .missing ↔ gap check_7cb127f765c1_53 x :=
  missing_iff check_7cb127f765c1_53 x
example : tests check_7cb127f765c1_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第八条（节选）　省、市、县人民政府应当组织开展应急法律、法规和知识的宣传教育工作，普及应急预防、避险、自救、互救、减灾等知识。
并列两项任务
-/
def check_d8ce8b1f2201_8 : Rule := ⟨"省、市、县人民政府", "组织开展应急法律、法规和知识的宣传教育工作", "普及应急预防、避险、自救、互救、减灾等知识", []⟩
theorem rule_d8ce8b1f2201_8 (x : Record) :
    review check_d8ce8b1f2201_8 x = .missing ↔ gap check_d8ce8b1f2201_8 x :=
  missing_iff check_d8ce8b1f2201_8 x
example : tests check_d8ce8b1f2201_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十三条（节选）　省、市、县人民政府应当建立健全应急救援物资、应急处置装备和生活必需品等应急物资的储备保障制度，统筹各类应急物资日常准备和应急状态时的生产、调配、供应，并建立省内跨区域的应急物资调剂供应渠道。
并列三项任务
-/
def check_d8ce8b1f2201_23 : Rule := ⟨"省、市、县人民政府", "建立健全应急救援物资、应急处置装备和生活必需品等应急物资的储备保障制度", "统筹各类应急物资日常准备和应急状态时的生产、调配、供应", ["并建立省内跨区域的应急物资调剂供应渠道"]⟩
theorem rule_d8ce8b1f2201_23 (x : Record) :
    review check_d8ce8b1f2201_23 x = .missing ↔ gap check_d8ce8b1f2201_23 x :=
  missing_iff check_d8ce8b1f2201_23 x
example : tests check_d8ce8b1f2201_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第六条（节选）　省、市、县人民政府应当鼓励和支持绿色建筑技术的研究、开发、示范、推广和宣传教育，促进绿色建筑技术进步与创新。
并列两项任务
-/
def check_bed2fa4b6c06_6 : Rule := ⟨"省、市、县人民政府", "鼓励和支持绿色建筑技术的研究、开发、示范、推广和宣传教育", "促进绿色建筑技术进步与创新", []⟩
theorem rule_bed2fa4b6c06_6 (x : Record) :
    review check_bed2fa4b6c06_6 x = .missing ↔ gap check_bed2fa4b6c06_6 x :=
  missing_iff check_bed2fa4b6c06_6 x
example : tests check_bed2fa4b6c06_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十条（节选）　省、市、县人民政府有关部门应当推广新型节能砌体材料、保温材料、建筑节能玻璃、陶瓷砖、卫生陶瓷、预拌混凝土、预拌砂浆等绿色建材的应用，实行绿色建材评价标识制度。
并列两项任务
-/
def check_bed2fa4b6c06_30 : Rule := ⟨"省、市、县人民政府有关部门", "推广新型节能砌体材料、保温材料、建筑节能玻璃、陶瓷砖、卫生陶瓷、预拌混凝土、预拌砂浆等绿色建材的应用", "实行绿色建材评价标识制度", []⟩
theorem rule_bed2fa4b6c06_30 (x : Record) :
    review check_bed2fa4b6c06_30 x = .missing ↔ gap check_bed2fa4b6c06_30 x :=
  missing_iff check_bed2fa4b6c06_30 x
example : tests check_bed2fa4b6c06_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十条（节选）　省、市、县人民政府应当组织开展免费培训，普及照料失能、失智等老年人的护理知识和技能。
并列两项任务
-/
def check_02b3454c6206_20 : Rule := ⟨"省、市、县人民政府", "组织开展免费培训", "普及照料失能、失智等老年人的护理知识和技能", []⟩
theorem rule_02b3454c6206_20 (x : Record) :
    review check_02b3454c6206_20 x = .missing ↔ gap check_02b3454c6206_20 x :=
  missing_iff check_02b3454c6206_20 x
example : tests check_02b3454c6206_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十五条（节选）　省、市、县人民政府应当制定基本养老服务体系建设规划，建立养老服务业多元投入机制，建立和完善以居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系。
并列三项任务
-/
def check_02b3454c6206_25 : Rule := ⟨"省、市、县人民政府", "制定基本养老服务体系建设规划", "建立养老服务业多元投入机制", ["建立和完善以居家为基础、社区为依托、机构为补充、医养相结合的养老服务体系"]⟩
theorem rule_02b3454c6206_25 (x : Record) :
    review check_02b3454c6206_25 x = .missing ↔ gap check_02b3454c6206_25 x :=
  missing_iff check_02b3454c6206_25 x
example : tests check_02b3454c6206_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十六条（节选）　省、市、县人民政府及其有关部门应当加强居家养老服务网络建设，完善居家养老服务体系。
并列两项任务
-/
def check_02b3454c6206_26 : Rule := ⟨"省、市、县人民政府及其有关部门", "加强居家养老服务网络建设", "完善居家养老服务体系", []⟩
theorem rule_02b3454c6206_26 (x : Record) :
    review check_02b3454c6206_26 x = .missing ↔ gap check_02b3454c6206_26 x :=
  missing_iff check_02b3454c6206_26 x
example : tests check_02b3454c6206_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十二条（节选）　省、市、县人民政府及其民政等有关部门应当建立养老服务业风险分担机制，推进实施养老机构责任保险。
并列两项任务
-/
def check_02b3454c6206_32 : Rule := ⟨"省、市、县人民政府及其民政等有关部门", "建立养老服务业风险分担机制", "推进实施养老机构责任保险", []⟩
theorem rule_02b3454c6206_32 (x : Record) :
    review check_02b3454c6206_32 x = .missing ↔ gap check_02b3454c6206_32 x :=
  missing_iff check_02b3454c6206_32 x
example : tests check_02b3454c6206_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十五条（节选）　省、市人民政府应当采取补贴的方式，加强对养老护理人员的培训，推进养老服务人才队伍的职业化、专业化建设。
并列三项任务
-/
def check_02b3454c6206_35 : Rule := ⟨"省、市人民政府", "采取补贴的方式", "加强对养老护理人员的培训", ["推进养老服务人才队伍的职业化、专业化建设"]⟩
theorem rule_02b3454c6206_35 (x : Record) :
    review check_02b3454c6206_35 x = .missing ↔ gap check_02b3454c6206_35 x :=
  missing_iff check_02b3454c6206_35 x
example : tests check_02b3454c6206_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十五条（节选）　省、市、县人民政府应当整合社会资源，鼓励机关、企业事业单位、其他组织和个人提供所属场所和设施为老年人服务。
并列两项任务
-/
def check_02b3454c6206_45 : Rule := ⟨"省、市、县人民政府", "整合社会资源", "鼓励机关、企业事业单位、其他组织和个人提供所属场所和设施为老年人服务", []⟩
theorem rule_02b3454c6206_45 (x : Record) :
    review check_02b3454c6206_45 x = .missing ↔ gap check_02b3454c6206_45 x :=
  missing_iff check_02b3454c6206_45 x
example : tests check_02b3454c6206_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四条（节选）　省人民政府应当加强对职业教育工作的领导，明确市、县人民政府职业教育具体工作职责，建立职业教育工作协调机制，统筹协调职业教育工作，研究解决职业教育发展中的重大问题。
并列五项任务
-/
def check_b0b24fbeb586_4 : Rule := ⟨"省人民政府", "加强对职业教育工作的领导", "明确市、县人民政府职业教育具体工作职责", ["建立职业教育工作协调机制", "统筹协调职业教育工作", "研究解决职业教育发展中的重大问题"]⟩
theorem rule_b0b24fbeb586_4 (x : Record) :
    review check_b0b24fbeb586_4 x = .missing ↔ gap check_b0b24fbeb586_4 x :=
  missing_iff check_b0b24fbeb586_4 x
example : tests check_b0b24fbeb586_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十一条（节选）　省教育、人力资源社会保障行政部门应当加强职业教育数字化平台建设，推进智慧校园标准化、职业教育专业教学资源库建设，促进职业教育高质量发展，推进职业教育数字化转型。
并列四项任务
-/
def check_b0b24fbeb586_11 : Rule := ⟨"省教育、人力资源社会保障行政部门", "加强职业教育数字化平台建设", "推进智慧校园标准化、职业教育专业教学资源库建设", ["促进职业教育高质量发展", "推进职业教育数字化转型"]⟩
theorem rule_b0b24fbeb586_11 (x : Record) :
    review check_b0b24fbeb586_11 x = .missing ↔ gap check_b0b24fbeb586_11 x :=
  missing_iff check_b0b24fbeb586_11 x
example : tests check_b0b24fbeb586_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十三条（节选）　教育、财政、人力资源社会保障等行政部门应当完善职业学校资助资金管理制度，规范资金管理使用。
并列两项任务
-/
def check_b0b24fbeb586_33 : Rule := ⟨"教育、财政、人力资源社会保障等行政部门", "完善职业学校资助资金管理制度", "规范资金管理使用", []⟩
theorem rule_b0b24fbeb586_33 (x : Record) :
    review check_b0b24fbeb586_33 x = .missing ↔ gap check_b0b24fbeb586_33 x :=
  missing_iff check_b0b24fbeb586_33 x
example : tests check_b0b24fbeb586_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十五条（节选）　教育行政部门应当鼓励和支持普通中小学、普通高等学校开展职业启蒙、职业认知、职业体验教育，支持依托职业学校、企业、行业组织等建立中小学生职业体验中心；
并列两项任务
-/
def check_b0b24fbeb586_35 : Rule := ⟨"教育行政部门", "鼓励和支持普通中小学、普通高等学校开展职业启蒙、职业认知、职业体验教育", "支持依托职业学校、企业、行业组织等建立中小学生职业体验中心", []⟩
theorem rule_b0b24fbeb586_35 (x : Record) :
    review check_b0b24fbeb586_35 x = .missing ↔ gap check_b0b24fbeb586_35 x :=
  missing_iff check_b0b24fbeb586_35 x
example : tests check_b0b24fbeb586_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十二条（节选）　市、县人民政府应当采取有效措施，推进城市老旧公共供水管网改造。
并列两项任务
-/
def check_cb89febb3c18_22 : Rule := ⟨"市、县人民政府", "采取有效措施", "推进城市老旧公共供水管网改造", []⟩
theorem rule_cb89febb3c18_22 (x : Record) :
    review check_cb89febb3c18_22 x = .missing ↔ gap check_cb89febb3c18_22 x :=
  missing_iff check_cb89febb3c18_22 x
example : tests check_cb89febb3c18_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第三十条（节选）　省、市、县人民政府应当建立健全节约用水投入机制，支持节约用水技术改造、技术研发及其推广应用，引导鼓励社会资本参与节约用水项目建设。
并列三项任务
-/
def check_cb89febb3c18_30 : Rule := ⟨"省、市、县人民政府", "建立健全节约用水投入机制", "支持节约用水技术改造、技术研发及其推广应用", ["引导鼓励社会资本参与节约用水项目建设"]⟩
theorem rule_cb89febb3c18_30 (x : Record) :
    review check_cb89febb3c18_30 x = .missing ↔ gap check_cb89febb3c18_30 x :=
  missing_iff check_cb89febb3c18_30 x
example : tests check_cb89febb3c18_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第三十一条（节选）　省、市、县人民政府及其有关部门应当培育、扶持节水组织，支持开展节约用水咨询、设计、评估、检测、认证和合同节水管理等社会化服务。
并列两项任务
-/
def check_cb89febb3c18_31 : Rule := ⟨"省、市、县人民政府及其有关部门", "培育、扶持节水组织", "支持开展节约用水咨询、设计、评估、检测、认证和合同节水管理等社会化服务", []⟩
theorem rule_cb89febb3c18_31 (x : Record) :
    review check_cb89febb3c18_31 x = .missing ↔ gap check_cb89febb3c18_31 x :=
  missing_iff check_cb89febb3c18_31 x
example : tests check_cb89febb3c18_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第三十三条（节选）　市、县人民政府应当加强节约用水执法队伍建设，保障具备相应专业技术人员和监管执法装备及工作经费。
并列两项任务
-/
def check_cb89febb3c18_33 : Rule := ⟨"市、县人民政府", "加强节约用水执法队伍建设", "保障具备相应专业技术人员和监管执法装备及工作经费", []⟩
theorem rule_cb89febb3c18_33 (x : Record) :
    review check_cb89febb3c18_33 x = .missing ↔ gap check_cb89febb3c18_33 x :=
  missing_iff check_cb89febb3c18_33 x
example : tests check_cb89febb3c18_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第十七条（节选）　省市场监督管理部门应当建立全省统一的中介服务信息管理平台，建立全省中介服务机构名录库，公布中介服务事项清单、中介服务规范标准和中介服务机构信用信息，做好平台的管理和维护工作。
并列四项任务
-/
def check_01a393f85d34_17 : Rule := ⟨"省市场监督管理部门", "建立全省统一的中介服务信息管理平台", "建立全省中介服务机构名录库", ["公布中介服务事项清单、中介服务规范标准和中介服务机构信用信息", "做好平台的管理和维护工作"]⟩
theorem rule_01a393f85d34_17 (x : Record) :
    review check_01a393f85d34_17 x = .missing ↔ gap check_01a393f85d34_17 x :=
  missing_iff check_01a393f85d34_17 x
example : tests check_01a393f85d34_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第六条（节选）　交通运输、公安机关交通管理等部门应当加强超限超载治理宣传教育工作，引导货运经营者和车辆驾驶人依法装载、安全运输。
并列两项任务
-/
def check_1d06e046d1dc_6 : Rule := ⟨"交通运输、公安机关交通管理等部门", "加强超限超载治理宣传教育工作", "引导货运经营者和车辆驾驶人依法装载、安全运输", []⟩
theorem rule_1d06e046d1dc_6 (x : Record) :
    review check_1d06e046d1dc_6 x = .missing ↔ gap check_1d06e046d1dc_6 x :=
  missing_iff check_1d06e046d1dc_6 x
example : tests check_1d06e046d1dc_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第八条（节选）　交通运输主管部门应当编制道路运输应急预案，做好突发事件的应急准备、应急处置和事后恢复等工作，并建立道路应急运力储备和道路运输应急保障制度以及道路运输经营者权益保障制度，定期组织开展演练，提高道路应急运输能力。
并列五项任务
-/
def check_6d5bdf5144eb_8 : Rule := ⟨"交通运输主管部门", "编制道路运输应急预案", "做好突发事件的应急准备、应急处置和事后恢复等工作", ["并建立道路应急运力储备和道路运输应急保障制度以及道路运输经营者权益保障制度", "定期组织开展演练", "提高道路应急运输能力"]⟩
theorem rule_6d5bdf5144eb_8 (x : Record) :
    review check_6d5bdf5144eb_8 x = .missing ↔ gap check_6d5bdf5144eb_8 x :=
  missing_iff check_6d5bdf5144eb_8 x
example : tests check_6d5bdf5144eb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第二十条（节选）　邮政管理部门应当加强快递市场管理，规范快递企业行为，促进快递服务健康发展。
并列三项任务
-/
def check_d654b16c1caf_20 : Rule := ⟨"邮政管理部门", "加强快递市场管理", "规范快递企业行为", ["促进快递服务健康发展"]⟩
theorem rule_d654b16c1caf_20 (x : Record) :
    review check_d654b16c1caf_20 x = .missing ↔ gap check_d654b16c1caf_20 x :=
  missing_iff check_d654b16c1caf_20 x
example : tests check_d654b16c1caf_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十二条（节选）　铁路运输企业应当建立安全巡查制度，落实安全生产主体责任，开展隐患整治工作。
并列三项任务
-/
def check_6c13638bc8ac_12 : Rule := ⟨"铁路运输企业", "建立安全巡查制度", "落实安全生产主体责任", ["开展隐患整治工作"]⟩
theorem rule_6c13638bc8ac_12 (x : Record) :
    review check_6c13638bc8ac_12 x = .missing ↔ gap check_6c13638bc8ac_12 x :=
  missing_iff check_6c13638bc8ac_12 x
example : tests check_6c13638bc8ac_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十六条（节选）　省、市、县人民政府及其地震、教育、科技等有关部门应当开展地震安全社区、防震减灾科普宣传示范学校和科普教育基地建设，制定相应的考核验收标准并组织实施。
并列两项任务
-/
def check_9b485d3d8e26_26 : Rule := ⟨"省、市、县人民政府及其地震、教育、科技等有关部门", "开展地震安全社区、防震减灾科普宣传示范学校和科普教育基地建设", "制定相应的考核验收标准并组织实施", []⟩
theorem rule_9b485d3d8e26_26 (x : Record) :
    review check_9b485d3d8e26_26 x = .missing ↔ gap check_9b485d3d8e26_26 x :=
  missing_iff check_9b485d3d8e26_26 x
example : tests check_9b485d3d8e26_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十七条（节选）　省、市、县人民政府及其地震工作主管部门应当研究制定支持群测群防工作的各项保障措施，建立稳定的经费渠道，鼓励、支持和引导社会组织和个人开展地震群测群防活动，充分发挥群测群防在地震短期预报、临震预报、灾情信息报告和普及地震知识中的作用。
并列四项任务
-/
def check_9b485d3d8e26_27 : Rule := ⟨"省、市、县人民政府及其地震工作主管部门", "研究制定支持群测群防工作的各项保障措施", "建立稳定的经费渠道", ["鼓励、支持和引导社会组织和个人开展地震群测群防活动", "充分发挥群测群防在地震短期预报、临震预报、灾情信息报告和普及地震知识中的作用"]⟩
theorem rule_9b485d3d8e26_27 (x : Record) :
    review check_9b485d3d8e26_27 x = .missing ↔ gap check_9b485d3d8e26_27 x :=
  missing_iff check_9b485d3d8e26_27 x
example : tests check_9b485d3d8e26_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十九条（节选）　省、市、县人民政府应当加强以公安消防队伍及其他优势专业应急救援队伍为依托的综合应急救援队伍建设，提高地震、医疗、交通运输、矿山、危险化学品等相关行业专业应急救援队伍抗震设防救灾能力。
并列两项任务
-/
def check_9b485d3d8e26_29 : Rule := ⟨"省、市、县人民政府", "加强以公安消防队伍及其他优势专业应急救援队伍为依托的综合应急救援队伍建设", "提高地震、医疗、交通运输、矿山、危险化学品等相关行业专业应急救援队伍抗震设防救灾能力", []⟩
theorem rule_9b485d3d8e26_29 (x : Record) :
    review check_9b485d3d8e26_29 x = .missing ↔ gap check_9b485d3d8e26_29 x :=
  missing_iff check_9b485d3d8e26_29 x
example : tests check_9b485d3d8e26_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十一条（节选）　省、市、县人民政府应当完善地震应急物资储备保障体系，健全储备、调拨、配送、征用和监管体制，保障地震应急救援装备和应急物资供应。
并列三项任务
-/
def check_9b485d3d8e26_31 : Rule := ⟨"省、市、县人民政府", "完善地震应急物资储备保障体系", "健全储备、调拨、配送、征用和监管体制", ["保障地震应急救援装备和应急物资供应"]⟩
theorem rule_9b485d3d8e26_31 (x : Record) :
    review check_9b485d3d8e26_31 x = .missing ↔ gap check_9b485d3d8e26_31 x :=
  missing_iff check_9b485d3d8e26_31 x
example : tests check_9b485d3d8e26_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第六条（节选）　省、市、县人民代表大会及其常务委员会应当加强对预算全口径审查和全过程监管，审查监督重点向支出预算和政策拓展。
并列两项任务
-/
def check_1310e570443d_6 : Rule := ⟨"省、市、县人民代表大会及其常务委员会", "加强对预算全口径审查和全过程监管", "审查监督重点向支出预算和政策拓展", []⟩
theorem rule_1310e570443d_6 (x : Record) :
    review check_1310e570443d_6 x = .missing ↔ gap check_1310e570443d_6 x :=
  missing_iff check_1310e570443d_6 x
example : tests check_1310e570443d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第七条（节选）　省、市、县人民代表大会及其常务委员会应当建立预算审查联系代表制度，组织本级人民代表大会代表参与预算审查监督工作；
并列两项任务
-/
def check_1310e570443d_7 : Rule := ⟨"省、市、县人民代表大会及其常务委员会", "建立预算审查联系代表制度", "组织本级人民代表大会代表参与预算审查监督工作", []⟩
theorem rule_1310e570443d_7 (x : Record) :
    review check_1310e570443d_7 x = .missing ↔ gap check_1310e570443d_7 x :=
  missing_iff check_1310e570443d_7 x
example : tests check_1310e570443d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十条（节选）　省、市、县人民政府应当建立健全数据共享工作贯通协调机制，推进财政、发展改革、工业和信息化、商务、交通、统计、审计、税务、海关、金融、社会保障、医疗保险、国有资产、自然资源等部门与财经联网监督系统联通。
并列两项任务
-/
def check_1310e570443d_10 : Rule := ⟨"省、市、县人民政府", "建立健全数据共享工作贯通协调机制", "推进财政、发展改革、工业和信息化、商务、交通、统计、审计、税务、海关、金融、社会保障、医疗保险、国有资产、自然资源等部门与财经联网监督系统联通", []⟩
theorem rule_1310e570443d_10 (x : Record) :
    review check_1310e570443d_10 x = .missing ↔ gap check_1310e570443d_10 x :=
  missing_iff check_1310e570443d_10 x
example : tests check_1310e570443d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十三条（节选）　省、市、县人民代表大会常务委员会应当建立健全预算绩效管理监督机制，加强对重点支出和重大项目绩效目标、绩效评价结果的审查监督。
并列两项任务
-/
def check_1310e570443d_13 : Rule := ⟨"省、市、县人民代表大会常务委员会", "建立健全预算绩效管理监督机制", "加强对重点支出和重大项目绩效目标、绩效评价结果的审查监督", []⟩
theorem rule_1310e570443d_13 (x : Record) :
    review check_1310e570443d_13 x = .missing ↔ gap check_1310e570443d_13 x :=
  missing_iff check_1310e570443d_13 x
example : tests check_1310e570443d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第七条（节选）　省、市、县人民政府应当推进食品安全智慧监管，加快人工智能应用，提升监管效能。
并列三项任务
-/
def check_7eb974fe22eb_7 : Rule := ⟨"省、市、县人民政府", "推进食品安全智慧监管", "加快人工智能应用", ["提升监管效能"]⟩
theorem rule_7eb974fe22eb_7 (x : Record) :
    review check_7eb974fe22eb_7 x = .missing ↔ gap check_7eb974fe22eb_7 x :=
  missing_iff check_7eb974fe22eb_7 x
example : tests check_7eb974fe22eb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第十条（节选）　省、市、县人民政府应当加强食品产业相关要素保障和品牌建设，加快食品产业转型升级，推动食品产业高质量发展。
并列三项任务
-/
def check_7eb974fe22eb_10 : Rule := ⟨"省、市、县人民政府", "加强食品产业相关要素保障和品牌建设", "加快食品产业转型升级", ["推动食品产业高质量发展"]⟩
theorem rule_7eb974fe22eb_10 (x : Record) :
    review check_7eb974fe22eb_10 x = .missing ↔ gap check_7eb974fe22eb_10 x :=
  missing_iff check_7eb974fe22eb_10 x
example : tests check_7eb974fe22eb_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十条（节选）　省、市、县人民政府应当加强餐厨废弃物的管理，建立健全餐厨废弃物管理体系以及工作协调机制，支持餐厨废弃物资源化利用和无害化处理项目建设，促进资源循环利用。
并列四项任务
-/
def check_7eb974fe22eb_20 : Rule := ⟨"省、市、县人民政府", "加强餐厨废弃物的管理", "建立健全餐厨废弃物管理体系以及工作协调机制", ["支持餐厨废弃物资源化利用和无害化处理项目建设", "促进资源循环利用"]⟩
theorem rule_7eb974fe22eb_20 (x : Record) :
    review check_7eb974fe22eb_20 x = .missing ↔ gap check_7eb974fe22eb_20 x :=
  missing_iff check_7eb974fe22eb_20 x
example : tests check_7eb974fe22eb_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十九条（节选）　省、市、县人民政府应当加强食品安全检验检测能力建设，整合食品检验检测资源，建立协调、统一、高效的适应区域性检验需求的食品安全检验检测体系。
并列三项任务
-/
def check_7eb974fe22eb_59 : Rule := ⟨"省、市、县人民政府", "加强食品安全检验检测能力建设", "整合食品检验检测资源", ["建立协调、统一、高效的适应区域性检验需求的食品安全检验检测体系"]⟩
theorem rule_7eb974fe22eb_59 (x : Record) :
    review check_7eb974fe22eb_59 x = .missing ↔ gap check_7eb974fe22eb_59 x :=
  missing_iff check_7eb974fe22eb_59 x
example : tests check_7eb974fe22eb_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十一条（节选）　市场监督管理部门应当加强对集中用餐单位的食品安全监督检查，依法查处违法行为并通报同级相关部门。
并列两项任务
-/
def check_7eb974fe22eb_61 : Rule := ⟨"市场监督管理部门", "加强对集中用餐单位的食品安全监督检查", "依法查处违法行为并通报同级相关部门", []⟩
theorem rule_7eb974fe22eb_61 (x : Record) :
    review check_7eb974fe22eb_61 x = .missing ↔ gap check_7eb974fe22eb_61 x :=
  missing_iff check_7eb974fe22eb_61 x
example : tests check_7eb974fe22eb_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十八条（节选）　省、市、县人民政府应当制定食品安全事故应急预案，完善组织指挥、预防预警、事故调查、处置、报告、信息发布等工作程序，加强应急培训和演练，保障应急处置所需设施、设备和物资。
并列四项任务
-/
def check_7eb974fe22eb_68 : Rule := ⟨"省、市、县人民政府", "制定食品安全事故应急预案", "完善组织指挥、预防预警、事故调查、处置、报告、信息发布等工作程序", ["加强应急培训和演练", "保障应急处置所需设施、设备和物资"]⟩
theorem rule_7eb974fe22eb_68 (x : Record) :
    review check_7eb974fe22eb_68 x = .missing ↔ gap check_7eb974fe22eb_68 x :=
  missing_iff check_7eb974fe22eb_68 x
example : tests check_7eb974fe22eb_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第七十条（节选）　市场监督管理、农业农村等部门应当加强与公安机关、人民检察院、人民法院的沟通协调，建立食品安全行政执法与刑事司法相衔接的工作机制，建立健全线索通报、案件移送、信息共享等工作制度。
并列三项任务
-/
def check_7eb974fe22eb_70 : Rule := ⟨"市场监督管理、农业农村等部门", "加强与公安机关、人民检察院、人民法院的沟通协调", "建立食品安全行政执法与刑事司法相衔接的工作机制", ["建立健全线索通报、案件移送、信息共享等工作制度"]⟩
theorem rule_7eb974fe22eb_70 (x : Record) :
    review check_7eb974fe22eb_70 x = .missing ↔ gap check_7eb974fe22eb_70 x :=
  missing_iff check_7eb974fe22eb_70 x
example : tests check_7eb974fe22eb_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第八条（节选）　省、市、县人民政府应当鼓励和支持黑土地保护、治理、修复和利用科技创新，推动科学研究和科技成果转化应用，推广先进适用技术，强化技术服务。
并列四项任务
-/
def check_84b33b841b09_8 : Rule := ⟨"省、市、县人民政府", "鼓励和支持黑土地保护、治理、修复和利用科技创新", "推动科学研究和科技成果转化应用", ["推广先进适用技术", "强化技术服务"]⟩
theorem rule_84b33b841b09_8 (x : Record) :
    review check_84b33b841b09_8 x = .missing ↔ gap check_84b33b841b09_8 x :=
  missing_iff check_84b33b841b09_8 x
example : tests check_84b33b841b09_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
