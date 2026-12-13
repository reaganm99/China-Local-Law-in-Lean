import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第十条（节选）　乡（镇）人民政府负责组织实施辖区范围内的乡村清洁工作，主要职责是：（一）制定和组织实施本乡（镇）的乡村清洁工作计划；（二）结合村庄规划实施乡村清洁基础设施建设；（三）对乡村垃圾进行转运、处置；（四）对乡（镇）清洁设施进行维护和管理；（五）对乡村清洁进行巡查，督促村（居）民委员会、自然村村民自治组织、村民小组和有关单位履行乡村清洁工作职责；（六）对乡村清洁投入的资金、收取的费用和支出情况进行监督检查；（七）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_aa0fa60bb8b3_10 : Rule :=
  ⟨"乡（镇）人民政府负责组织实施辖区范围内的乡村清洁工作，主要职责是：", .role, ["制定和组织实施本乡（镇）的乡村清洁工作计划", "结合村庄规划实施乡村清洁基础设施建设", "对乡村垃圾进行转运、处置", "对乡（镇）清洁设施进行维护和管理", "对乡村清洁进行巡查，督促村（居）民委员会、自然村村民自治组织、村民小组和有关单位履行乡村清洁工作职责", "对乡村清洁投入的资金、收取的费用和支出情况进行监督检查", "其他有关乡村清洁的事项"]⟩
theorem rule_aa0fa60bb8b3_10 (e : Evidence) :
    confirmed check_aa0fa60bb8b3_10 e = true ↔ e.sameCase = true ∧ e.common check_aa0fa60bb8b3_10.head = .yes ∧
      (∃ s ∈ check_aa0fa60bb8b3_10.items, matched check_aa0fa60bb8b3_10 e s = true) ∧
      (requiresAll check_aa0fa60bb8b3_10.mode = true → ∀ s ∈ check_aa0fa60bb8b3_10.items, accounted check_aa0fa60bb8b3_10 e s = true) :=
  confirmed_iff check_aa0fa60bb8b3_10 e
set_option maxRecDepth 4096 in
example : tests check_aa0fa60bb8b3_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第十一条（节选）　村（居）民委员会、自然村村民自治组织、村民小组负责组织村民开展乡村清洁工作，主要职责是：（一）统筹协调本村乡村清洁工作；（二）通过民主决策、村规民约等方式建立乡村清洁管理制度；（三）落实乡村清洁责任制；（四）对乡村垃圾进行收集、处置；（五）对垃圾、污水处理设施和公共厕所等进行日常维护和管理；（六）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_aa0fa60bb8b3_11 : Rule :=
  ⟨"村（居）民委员会、自然村村民自治组织、村民小组负责组织村民开展乡村清洁工作，主要职责是：", .role, ["统筹协调本村乡村清洁工作", "通过民主决策、村规民约等方式建立乡村清洁管理制度", "落实乡村清洁责任制", "对乡村垃圾进行收集、处置", "对垃圾、污水处理设施和公共厕所等进行日常维护和管理", "其他有关乡村清洁的事项"]⟩
theorem rule_aa0fa60bb8b3_11 (e : Evidence) :
    confirmed check_aa0fa60bb8b3_11 e = true ↔ e.sameCase = true ∧ e.common check_aa0fa60bb8b3_11.head = .yes ∧
      (∃ s ∈ check_aa0fa60bb8b3_11.items, matched check_aa0fa60bb8b3_11 e s = true) ∧
      (requiresAll check_aa0fa60bb8b3_11.mode = true → ∀ s ∈ check_aa0fa60bb8b3_11.items, accounted check_aa0fa60bb8b3_11 e s = true) :=
  confirmed_iff check_aa0fa60bb8b3_11 e
set_option maxRecDepth 4096 in
example : tests check_aa0fa60bb8b3_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第七条（节选）　名城保护范围主要包括：（一）剑川古城；（二）沙溪古镇；（三）县级以上文物保护单位以及历史建筑的保护范围和建设控制地带；（四）大理风景名胜区中石宝山风景名胜区，剑湖风景名胜区。
列举事项的分项归属
-/
def check_5fc6dee5a2ec_7 : Rule :=
  ⟨"名城保护范围主要包括：", .candidate, ["剑川古城", "沙溪古镇", "县级以上文物保护单位以及历史建筑的保护范围和建设控制地带", "大理风景名胜区中石宝山风景名胜区，剑湖风景名胜区"]⟩
theorem rule_5fc6dee5a2ec_7 (e : Evidence) :
    confirmed check_5fc6dee5a2ec_7 e = true ↔ e.sameCase = true ∧ e.common check_5fc6dee5a2ec_7.head = .yes ∧
      (∃ s ∈ check_5fc6dee5a2ec_7.items, matched check_5fc6dee5a2ec_7 e s = true) ∧
      (requiresAll check_5fc6dee5a2ec_7.mode = true → ∀ s ∈ check_5fc6dee5a2ec_7.items, accounted check_5fc6dee5a2ec_7 e s = true) :=
  confirmed_iff check_5fc6dee5a2ec_7 e
set_option maxRecDepth 4096 in
example : tests check_5fc6dee5a2ec_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第八条（节选）　名城保护对象包括：（一）以象鼻洞旧石器遗址、海门口遗址等为代表的各个历史时期有价值的遗迹、遗存；（二）以石钟山石窟、沙溪兴教寺、茶马古道云南剑川段等为代表的县级以上文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物；（三）剑川古城历史文化街区、西门外街历史文化街区；（四）名镇、名村、传统村落；（五）历史建筑以及优秀近现代建筑、农业遗存、工业遗产、挂牌保护院落、名人旧（故）居、戏台、牌坊等；（六）革命遗址和革命纪念建筑物；（七）古城墙（城门）、历史街巷、传统地名；（八）古道、古桥、古井、古树名木等历史环境要素；（九）以剑川木雕、石宝山歌会、剑川楹联等为代表的非物质文化遗产；（十）“金华山——剑湖”环抱的古城、沙溪古镇山水格局、田园风光；（十一）法律、法规规定的其他保护对象。
列举事项的分项归属
-/
def check_5fc6dee5a2ec_8 : Rule :=
  ⟨"名城保护对象包括：", .candidate, ["以象鼻洞旧石器遗址、海门口遗址等为代表的各个历史时期有价值的遗迹、遗存", "以石钟山石窟、沙溪兴教寺、茶马古道云南剑川段等为代表的县级以上文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物", "剑川古城历史文化街区、西门外街历史文化街区", "名镇、名村、传统村落", "历史建筑以及优秀近现代建筑、农业遗存、工业遗产、挂牌保护院落、名人旧（故）居、戏台、牌坊等", "革命遗址和革命纪念建筑物", "古城墙（城门）、历史街巷、传统地名", "古道、古桥、古井、古树名木等历史环境要素", "以剑川木雕、石宝山歌会、剑川楹联等为代表的非物质文化遗产", "“金华山——剑湖”环抱的古城、沙溪古镇山水格局、田园风光", "法律、法规规定的其他保护对象"]⟩
theorem rule_5fc6dee5a2ec_8 (e : Evidence) :
    confirmed check_5fc6dee5a2ec_8 e = true ↔ e.sameCase = true ∧ e.common check_5fc6dee5a2ec_8.head = .yes ∧
      (∃ s ∈ check_5fc6dee5a2ec_8.items, matched check_5fc6dee5a2ec_8 e s = true) ∧
      (requiresAll check_5fc6dee5a2ec_8.mode = true → ∀ s ∈ check_5fc6dee5a2ec_8.items, accounted check_5fc6dee5a2ec_8 e s = true) :=
  confirmed_iff check_5fc6dee5a2ec_8 e
set_option maxRecDepth 4096 in
example : tests check_5fc6dee5a2ec_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十七条（节选）　核心保护区内禁止下列行为：（一）擅自改变建筑主体承重结构、开挖地下空间、抬高地基地上部分水平高度等建设活动；（二）在建筑物屋顶以及外立面使用反光材料，安装影响历史风貌的太阳能、水箱、水塔、烟囱、电视塔、通讯和电力设备等设施；（三）安装使用卷闸及其他影响整体风貌的设施；（四）摆放、设置与历史风貌不相协调的广告牌匾、遮阳棚；（五）使用高音喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传等活动；（六）擅自占道经营、摆摊设点，乱停乱放机动车、非机动车；（七）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_5fc6dee5a2ec_17 : Rule :=
  ⟨"核心保护区内禁止下列行为：", .prohibited, ["擅自改变建筑主体承重结构、开挖地下空间、抬高地基地上部分水平高度等建设活动", "在建筑物屋顶以及外立面使用反光材料，安装影响历史风貌的太阳能、水箱、水塔、烟囱、电视塔、通讯和电力设备等设施", "安装使用卷闸及其他影响整体风貌的设施", "摆放、设置与历史风貌不相协调的广告牌匾、遮阳棚", "使用高音喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传等活动", "擅自占道经营、摆摊设点，乱停乱放机动车、非机动车", "法律、法规禁止的其他行为"]⟩
theorem rule_5fc6dee5a2ec_17 (e : Evidence) :
    confirmed check_5fc6dee5a2ec_17 e = true ↔ e.sameCase = true ∧ e.common check_5fc6dee5a2ec_17.head = .yes ∧
      (∃ s ∈ check_5fc6dee5a2ec_17.items, matched check_5fc6dee5a2ec_17 e s = true) ∧
      (requiresAll check_5fc6dee5a2ec_17.mode = true → ∀ s ∈ check_5fc6dee5a2ec_17.items, accounted check_5fc6dee5a2ec_17 e s = true) :=
  confirmed_iff check_5fc6dee5a2ec_17 e
set_option maxRecDepth 4096 in
example : tests check_5fc6dee5a2ec_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十三条（节选）　代表性项目的保护责任单位，应当履行下列职责：（一）收集该项目的实物、资料，并登记、整理和建档；（二）推荐该项目代表性传承人；（三）保护与该项目有关的实物和场所；（四）开展该项目的研究、展示和宣传活动；（五）为该项目传承及相关活动提供必要条件；（六）制定该项目的具体保护方案并组织实施；（七）其他应当履行的职责。
职责清单中适用项目的记录
-/
def check_c2540e3171f2_13 : Rule :=
  ⟨"代表性项目的保护责任单位，应当履行下列职责：", .role, ["收集该项目的实物、资料，并登记、整理和建档", "推荐该项目代表性传承人", "保护与该项目有关的实物和场所", "开展该项目的研究、展示和宣传活动", "为该项目传承及相关活动提供必要条件", "制定该项目的具体保护方案并组织实施", "其他应当履行的职责"]⟩
theorem rule_c2540e3171f2_13 (e : Evidence) :
    confirmed check_c2540e3171f2_13 e = true ↔ e.sameCase = true ∧ e.common check_c2540e3171f2_13.head = .yes ∧
      (∃ s ∈ check_c2540e3171f2_13.items, matched check_c2540e3171f2_13 e s = true) ∧
      (requiresAll check_c2540e3171f2_13.mode = true → ∀ s ∈ check_c2540e3171f2_13.items, accounted check_c2540e3171f2_13 e s = true) :=
  confirmed_iff check_c2540e3171f2_13 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十九条（节选）　代表性传承人享有下列权利：（一）开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动；（二）合理利用非物质文化遗产代表性项目，提供相关产品和服务；（三）依法取得传承、传播工作或者其他活动相应的报酬；（四）其他与非物质文化遗产保护相关的权利。
列举事项的分项归属
-/
def check_c2540e3171f2_19 : Rule :=
  ⟨"代表性传承人享有下列权利：", .candidate, ["开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动", "合理利用非物质文化遗产代表性项目，提供相关产品和服务", "依法取得传承、传播工作或者其他活动相应的报酬", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_c2540e3171f2_19 (e : Evidence) :
    confirmed check_c2540e3171f2_19 e = true ↔ e.sameCase = true ∧ e.common check_c2540e3171f2_19.head = .yes ∧
      (∃ s ∈ check_c2540e3171f2_19.items, matched check_c2540e3171f2_19 e s = true) ∧
      (requiresAll check_c2540e3171f2_19.mode = true → ∀ s ∈ check_c2540e3171f2_19.items, accounted check_c2540e3171f2_19 e s = true) :=
  confirmed_iff check_c2540e3171f2_19 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十二条（节选）　代表性传承人有下列情形之一的，经自治州、县（市）人民政府文化行政主管部门核实后，取消本级该项目代表性传承人资格，向社会公布，重新认定该项目代表性传承人：（一）丧失中华人民共和国国籍的；（二）采取弄虚作假等不正当手段取得资格的；（三）无正当理由不履行义务，累计两次评估不合格的；（四）违反法律、法规或者违背社会公德，造成重大不良社会影响的；（五）自愿放弃或者其他应当取消代表性传承人资格的。
择一事由的触发
-/
def check_c2540e3171f2_22 : Rule :=
  ⟨"代表性传承人有下列情形之一的，经自治州、县（市）人民政府文化行政主管部门核实后，取消本级该项目代表性传承人资格，向社会公布，重新认定该项目代表性传承人：", .reason, ["丧失中华人民共和国国籍的", "采取弄虚作假等不正当手段取得资格的", "无正当理由不履行义务，累计两次评估不合格的", "违反法律、法规或者违背社会公德，造成重大不良社会影响的", "自愿放弃或者其他应当取消代表性传承人资格的"]⟩
theorem rule_c2540e3171f2_22 (e : Evidence) :
    confirmed check_c2540e3171f2_22 e = true ↔ e.sameCase = true ∧ e.common check_c2540e3171f2_22.head = .yes ∧
      (∃ s ∈ check_c2540e3171f2_22.items, matched check_c2540e3171f2_22 e s = true) ∧
      (requiresAll check_c2540e3171f2_22.mode = true → ∀ s ∈ check_c2540e3171f2_22.items, accounted check_c2540e3171f2_22 e s = true) :=
  confirmed_iff check_c2540e3171f2_22 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
