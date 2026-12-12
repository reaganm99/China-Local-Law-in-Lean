import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第二十一条（节选）　县级以上人民政府林业草原、农业农村、科学技术等部门应当加强中药材种植养殖的科学引导和技术指导。
县级以上职责
-/
def check_2856aecad94c_21 : Rule := ⟨.countyUp, "县级以上人民政府林业草原、农业农村、科学技术等部门", "加强中药材种植养殖的科学引导和技术指导", false⟩
theorem rule_2856aecad94c_21 (xs : List Entry) :
    review check_2856aecad94c_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2856aecad94c_21 x :=
  witness _ _
example : tests check_2856aecad94c_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第四条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，研究、协调乡村振兴促进工作中的重大事项，建立乡村振兴考核评价、工作年度报告和监督检查制度。
各级职责
-/
def check_442e73224606_4 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，研究、协调乡村振兴促进工作中的重大事项，建立乡村振兴考核评价、工作年度报告和监督检查制度", false⟩
theorem rule_442e73224606_4 (xs : List Entry) :
    review check_442e73224606_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_442e73224606_4 x :=
  witness _ _
example : tests check_442e73224606_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第十条（节选）　各级人民政府应当围绕品种培优、品质提升、品牌打造和标准化生产，扶持发展现代种养、农产品加工、商贸流通、乡村旅游等特色产业，支持优化牦牛、藏羊、青稞、油菜、马铃薯、冷凉蔬菜、饲草、枸杞、藜麦、冷水鱼等特色优势产业布局，增加绿色有机地理标志农畜产品有效供给，加快打造绿色有机农畜产品输出地。
各级职责
-/
def check_442e73224606_10 : Rule := ⟨.localLevels, "各级人民政府", "围绕品种培优、品质提升、品牌打造和标准化生产，扶持发展现代种养、农产品加工、商贸流通、乡村旅游等特色产业，支持优化牦牛、藏羊、青稞、油菜、马铃薯、冷凉蔬菜、饲草、枸杞、藜麦、冷水鱼等特色优势产业布局，增加绿色有机地理标志农畜产品有效供给，加快打造绿色有机农畜产品输出地", false⟩
theorem rule_442e73224606_10 (xs : List Entry) :
    review check_442e73224606_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_442e73224606_10 x :=
  witness _ _
example : tests check_442e73224606_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第十三条（节选）　各级人民政府应当落实永久基本农田保护制度，推进高标准农田建设。
各级职责
-/
def check_442e73224606_13 : Rule := ⟨.localLevels, "各级人民政府", "落实永久基本农田保护制度，推进高标准农田建设", false⟩
theorem rule_442e73224606_13 (xs : List Entry) :
    review check_442e73224606_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_442e73224606_13 x :=
  witness _ _
example : tests check_442e73224606_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第六十八条（节选）　县级以上人民政府应当优化协作帮扶机制，统筹援青人才、资金、项目、技术向乡村振兴促进工作倾斜。
县级以上职责
-/
def check_442e73224606_68 : Rule := ⟨.countyUp, "县级以上人民政府", "优化协作帮扶机制，统筹援青人才、资金、项目、技术向乡村振兴促进工作倾斜", false⟩
theorem rule_442e73224606_68 (xs : List Entry) :
    review check_442e73224606_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_442e73224606_68 x :=
  witness _ _
example : tests check_442e73224606_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当依法做好本辖区内促进民族团结进步的相关工作。
乡镇和街道职责
-/
def check_6692b44af5fb_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法做好本辖区内促进民族团结进步的相关工作", false⟩
theorem rule_6692b44af5fb_6 (xs : List Entry) :
    review check_6692b44af5fb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6692b44af5fb_6 x :=
  witness _ _
example : tests check_6692b44af5fb_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第八条（节选）　县级以上人民政府其他部门应当在各自职责范围内做好促进民族团结进步的相关工作。
县级以上职责
-/
def check_6692b44af5fb_8 : Rule := ⟨.countyUp, "县级以上人民政府其他部门", "在各自职责范围内做好促进民族团结进步的相关工作", false⟩
theorem rule_6692b44af5fb_8 (xs : List Entry) :
    review check_6692b44af5fb_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6692b44af5fb_8 x :=
  witness _ _
example : tests check_6692b44af5fb_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第四条（节选）　县级以上人民政府科学技术主管部门应当按照职责，做好科技成果转化管理、指导、协调、服务等具体工作。
县级以上职责
-/
def check_ea0b539ec18d_4 : Rule := ⟨.countyUp, "县级以上人民政府科学技术主管部门", "按照职责，做好科技成果转化管理、指导、协调、服务等具体工作", false⟩
theorem rule_ea0b539ec18d_4 (xs : List Entry) :
    review check_ea0b539ec18d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea0b539ec18d_4 x :=
  witness _ _
example : tests check_ea0b539ec18d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第七条（节选）　各级人民政府和体育、教育、卫生健康等部门应当加强全民健身宣传，普及科学健身知识，增强公民健身意识。
各级职责
-/
def check_525242599ec7_7 : Rule := ⟨.localLevels, "各级人民政府和体育、教育、卫生健康等部门", "加强全民健身宣传，普及科学健身知识，增强公民健身意识", false⟩
theorem rule_525242599ec7_7 (xs : List Entry) :
    review check_525242599ec7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_525242599ec7_7 x :=
  witness _ _
example : tests check_525242599ec7_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十条（节选）　县级以上人民政府体育主管部门应当在全民健身月加强全民健身宣传，集中组织开展全民健身展演、竞赛等活动，提供免费健身指导、咨询服务。
县级以上职责
-/
def check_525242599ec7_10 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "在全民健身月加强全民健身宣传，集中组织开展全民健身展演、竞赛等活动，提供免费健身指导、咨询服务", false⟩
theorem rule_525242599ec7_10 (xs : List Entry) :
    review check_525242599ec7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_525242599ec7_10 x :=
  witness _ _
example : tests check_525242599ec7_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第三十条（节选）　县级以上人民政府体育、市场监管等部门应当加强对体育健身场馆的监督管理。
县级以上职责
-/
def check_525242599ec7_30 : Rule := ⟨.countyUp, "县级以上人民政府体育、市场监管等部门", "加强对体育健身场馆的监督管理", false⟩
theorem rule_525242599ec7_30 (xs : List Entry) :
    review check_525242599ec7_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_525242599ec7_30 x :=
  witness _ _
example : tests check_525242599ec7_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第十七条（节选）　县级以上人民政府卫生健康、民政、医疗保障等部门应当对符合救助条件的包虫病患者及其家庭进行医疗和生活救助。
县级以上职责
-/
def check_98067b9f4748_17 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障等部门", "对符合救助条件的包虫病患者及其家庭进行医疗和生活救助", false⟩
theorem rule_98067b9f4748_17 (xs : List Entry) :
    review check_98067b9f4748_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98067b9f4748_17 x :=
  witness _ _
example : tests check_98067b9f4748_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第十八条（节选）　县级以上人民政府公安机关应当会同农业农村、城市管理、卫生健康等部门完善犬只管理机制，加强流浪犬管理工作，阻断包虫病传播途径。
县级以上职责
-/
def check_98067b9f4748_18 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "会同农业农村、城市管理、卫生健康等部门完善犬只管理机制，加强流浪犬管理工作，阻断包虫病传播途径", false⟩
theorem rule_98067b9f4748_18 (xs : List Entry) :
    review check_98067b9f4748_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98067b9f4748_18 x :=
  witness _ _
example : tests check_98067b9f4748_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十三条（节选）　县级以上人民政府民政部门应当对临时庇护场所进行监督、管理。
县级以上职责
-/
def check_a22419e101fd_23 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "对临时庇护场所进行监督、管理", false⟩
theorem rule_a22419e101fd_23 (xs : List Entry) :
    review check_a22419e101fd_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a22419e101fd_23 x :=
  witness _ _
example : tests check_a22419e101fd_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自职责分工，负责国家生态文明高地建设工作。
县级以上职责
-/
def check_725980c6b219_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责分工，负责国家生态文明高地建设工作", false⟩
theorem rule_725980c6b219_5 (xs : List Entry) :
    review check_725980c6b219_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_725980c6b219_5 x :=
  witness _ _
example : tests check_725980c6b219_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第四十三条（节选）　县级以上人民政府应当推动能源清洁低碳高效利用，推进既有建筑和市政基础设施节能降碳改造、建筑光伏一体化建设，加快城乡清洁取暖，推动绿色铁路、绿色公路、绿色机场建设，提升公共领域新能源汽车比例。
县级以上职责
-/
def check_725980c6b219_43 : Rule := ⟨.countyUp, "县级以上人民政府", "推动能源清洁低碳高效利用，推进既有建筑和市政基础设施节能降碳改造、建筑光伏一体化建设，加快城乡清洁取暖，推动绿色铁路、绿色公路、绿色机场建设，提升公共领域新能源汽车比例", false⟩
theorem rule_725980c6b219_43 (xs : List Entry) :
    review check_725980c6b219_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_725980c6b219_43 x :=
  witness _ _
example : tests check_725980c6b219_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十二条（节选）　任何单位和个人不得采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁。
普遍禁止
-/
def check_4379b9a28128_42 : Rule := ⟨.publicActors, "任何单位和个人", "采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁", true⟩
theorem rule_4379b9a28128_42 (xs : List Entry) :
    review check_4379b9a28128_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4379b9a28128_42 x :=
  witness _ _
example : tests check_4379b9a28128_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十八条（节选）　县级以上人民政府自然资源主管部门应当会同农业农村主管部门按照国家和省有关规定，组织划定永久基本农田储备区，作为重大建设项目占用永久基本农田和永久基本农田保护红线优化调整的主要补充划定来源。
县级以上职责
-/
def check_97e01ac587f5_18 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "会同农业农村主管部门按照国家和省有关规定，组织划定永久基本农田储备区，作为重大建设项目占用永久基本农田和永久基本农田保护红线优化调整的主要补充划定来源", false⟩
theorem rule_97e01ac587f5_18 (xs : List Entry) :
    review check_97e01ac587f5_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97e01ac587f5_18 x :=
  witness _ _
example : tests check_97e01ac587f5_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十三条（节选）　县级以上人民政府农业农村主管部门应当采取措施引导农村集体经济组织及其成员通过全程托管、联耕联种、代耕代种等模式，恢复闲置、荒芜耕地耕种。
县级以上职责
-/
def check_97e01ac587f5_23 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "采取措施引导农村集体经济组织及其成员通过全程托管、联耕联种、代耕代种等模式，恢复闲置、荒芜耕地耕种", false⟩
theorem rule_97e01ac587f5_23 (xs : List Entry) :
    review check_97e01ac587f5_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97e01ac587f5_23 x :=
  witness _ _
example : tests check_97e01ac587f5_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第六条（节选）　县级以上人民政府应当将大气环境质量改善目标、大气污染防治重点任务完成情况，纳入对本级人民政府负有大气污染防治监督管理职责的部门及其负责人、下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据。
县级以上职责
-/
def check_938f4dc14bcd_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将大气环境质量改善目标、大气污染防治重点任务完成情况，纳入对本级人民政府负有大气污染防治监督管理职责的部门及其负责人、下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据", false⟩
theorem rule_938f4dc14bcd_6 (xs : List Entry) :
    review check_938f4dc14bcd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_938f4dc14bcd_6 x :=
  witness _ _
example : tests check_938f4dc14bcd_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第二十条（节选）　县级以上人民政府应当制定重污染天气应急预案，根据重污染天气预警等级，依法启动应急预案，实施相应的应急措施。
县级以上职责
-/
def check_938f4dc14bcd_20 : Rule := ⟨.countyUp, "县级以上人民政府", "制定重污染天气应急预案，根据重污染天气预警等级，依法启动应急预案，实施相应的应急措施", false⟩
theorem rule_938f4dc14bcd_20 (xs : List Entry) :
    review check_938f4dc14bcd_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_938f4dc14bcd_20 x :=
  witness _ _
example : tests check_938f4dc14bcd_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十五条（节选）　任何单位和个人不得擅自拆除、闲置或者更改油气回收装置。
普遍禁止
-/
def check_938f4dc14bcd_45 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、闲置或者更改油气回收装置", true⟩
theorem rule_938f4dc14bcd_45 (xs : List Entry) :
    review check_938f4dc14bcd_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_938f4dc14bcd_45 x :=
  witness _ _
example : tests check_938f4dc14bcd_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十六条（节选）　县级以上人民政府农业农村、林业和草原等主管部门应当指导农业生产经营者改进施肥方式，科学合理施用农药、化肥等农业投入品，减少氨、挥发性有机物等大气污染物的排放。
县级以上职责
-/
def check_938f4dc14bcd_46 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业和草原等主管部门", "指导农业生产经营者改进施肥方式，科学合理施用农药、化肥等农业投入品，减少氨、挥发性有机物等大气污染物的排放", false⟩
theorem rule_938f4dc14bcd_46 (xs : List Entry) :
    review check_938f4dc14bcd_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_938f4dc14bcd_46 x :=
  witness _ _
example : tests check_938f4dc14bcd_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内的宗教事务管理工作，落实宗教工作责任制，协调化解涉及宗教的矛盾纠纷。
乡镇和街道职责
-/
def check_f3c20823b84a_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内的宗教事务管理工作，落实宗教工作责任制，协调化解涉及宗教的矛盾纠纷", false⟩
theorem rule_f3c20823b84a_9 (xs : List Entry) :
    review check_f3c20823b84a_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3c20823b84a_9 x :=
  witness _ _
example : tests check_f3c20823b84a_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三十六条（节选）　任何组织或者个人不得擅自开展藏传佛教活佛传承继位的有关活动。
普遍禁止
-/
def check_f3c20823b84a_36 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自开展藏传佛教活佛传承继位的有关活动", true⟩
theorem rule_f3c20823b84a_36 (xs : List Entry) :
    review check_f3c20823b84a_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3c20823b84a_36 x :=
  witness _ _
example : tests check_f3c20823b84a_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十九条（节选）　任何组织或者个人不得诱使、强迫未成年人参加宗教活动。
普遍禁止
-/
def check_f3c20823b84a_49 : Rule := ⟨.publicActors, "任何组织或者个人", "诱使、强迫未成年人参加宗教活动", true⟩
theorem rule_f3c20823b84a_49 (xs : List Entry) :
    review check_f3c20823b84a_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3c20823b84a_49 x :=
  witness _ _
example : tests check_f3c20823b84a_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十七条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_f3c20823b84a_57 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_f3c20823b84a_57 (xs : List Entry) :
    review check_f3c20823b84a_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3c20823b84a_57 x :=
  witness _ _
example : tests check_f3c20823b84a_57 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十二条（节选）　县级以上人民政府应当组织有关部门和单位，做好城市疏散人口安置和物资储运、供应的准备工作。
县级以上职责
-/
def check_68c14068fbf3_22 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门和单位，做好城市疏散人口安置和物资储运、供应的准备工作", false⟩
theorem rule_68c14068fbf3_22 (xs : List Entry) :
    review check_68c14068fbf3_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68c14068fbf3_22 x :=
  witness _ _
example : tests check_68c14068fbf3_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十条（节选）　地方各级人民政府、监察委员会、人民法院、人民检察院应当建立健全联系代表工作机制，加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_934efe060df5_10 : Rule := ⟨.localLevels, "地方各级人民政府、监察委员会、人民法院、人民检察院", "建立健全联系代表工作机制，加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_934efe060df5_10 (xs : List Entry) :
    review check_934efe060df5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_934efe060df5_10 x :=
  witness _ _
example : tests check_934efe060df5_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十一条（节选）　本省各级人民政府、监察委员会、人民法院、人民检察院及相关部门应当按照代表和选举单位的要求，及时向代表提供本单位工作重点和主要安排及代表履职所需的资料和数据。
各级职责
-/
def check_934efe060df5_21 : Rule := ⟨.localLevels, "本省各级人民政府、监察委员会、人民法院、人民检察院及相关部门", "按照代表和选举单位的要求，及时向代表提供本单位工作重点和主要安排及代表履职所需的资料和数据", false⟩
theorem rule_934efe060df5_21 (xs : List Entry) :
    review check_934efe060df5_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_934efe060df5_21 x :=
  witness _ _
example : tests check_934efe060df5_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十二条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_3f133be2ef77_42 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_3f133be2ef77_42 (xs : List Entry) :
    review check_3f133be2ef77_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f133be2ef77_42 x :=
  witness _ _
example : tests check_3f133be2ef77_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第四条（节选）　任何组织和个人不得剥夺和非法限制农村牧区集体经济组织成员承包土地的权利。
普遍禁止
-/
def check_3f743455ffc4_4 : Rule := ⟨.publicActors, "任何组织和个人", "剥夺和非法限制农村牧区集体经济组织成员承包土地的权利", true⟩
theorem rule_3f743455ffc4_4 (xs : List Entry) :
    review check_3f743455ffc4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f743455ffc4_4 x :=
  witness _ _
example : tests check_3f743455ffc4_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十六条（节选）　县级以上地方各级人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。
县级以上职责
-/
def check_29cdf146ee94_16 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", false⟩
theorem rule_29cdf146ee94_16 (xs : List Entry) :
    review check_29cdf146ee94_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29cdf146ee94_16 x :=
  witness _ _
example : tests check_29cdf146ee94_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十七条（节选）　县级以上地方各级人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。
县级以上职责
-/
def check_29cdf146ee94_17 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", false⟩
theorem rule_29cdf146ee94_17 (xs : List Entry) :
    review check_29cdf146ee94_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29cdf146ee94_17 x :=
  witness _ _
example : tests check_29cdf146ee94_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第七条（节选）　县级以上人民政府有关部门应当按照各自职责，做好城乡规划管理的相关工作。
县级以上职责
-/
def check_06da40a84176_7 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，做好城乡规划管理的相关工作", false⟩
theorem rule_06da40a84176_7 (xs : List Entry) :
    review check_06da40a84176_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06da40a84176_7 x :=
  witness _ _
example : tests check_06da40a84176_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十七条（节选）　县级以上人民政府及其城乡规划主管部门应当依法加强对城乡规划编制、审查、审批、实施、修改的监督检查，及时查处违反城乡规划的行为，公开监督检查情况和处理结果，接受社会监督。
县级以上职责
-/
def check_06da40a84176_57 : Rule := ⟨.countyUp, "县级以上人民政府及其城乡规划主管部门", "依法加强对城乡规划编制、审查、审批、实施、修改的监督检查，及时查处违反城乡规划的行为，公开监督检查情况和处理结果，接受社会监督", false⟩
theorem rule_06da40a84176_57 (xs : List Entry) :
    review check_06da40a84176_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06da40a84176_57 x :=
  witness _ _
example : tests check_06da40a84176_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第四条（节选）　各级人民政府应当加强植树造林、城市绿化工作，改善生态环境，提高大气环境质量。
各级职责
-/
def check_3bce4ed058a1_4 : Rule := ⟨.localLevels, "各级人民政府", "加强植树造林、城市绿化工作，改善生态环境，提高大气环境质量", false⟩
theorem rule_3bce4ed058a1_4 (xs : List Entry) :
    review check_3bce4ed058a1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bce4ed058a1_4 x :=
  witness _ _
example : tests check_3bce4ed058a1_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三条（节选）　县级以上人民政府应当将妇女权益保障工作经费列入本级财政预算。
县级以上职责
-/
def check_dfad5a081c20_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将妇女权益保障工作经费列入本级财政预算", false⟩
theorem rule_dfad5a081c20_3 (xs : List Entry) :
    review check_dfad5a081c20_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfad5a081c20_3 x :=
  witness _ _
example : tests check_dfad5a081c20_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配备专（兼）职人员负责妇女权益保障工作。
乡镇和街道职责
-/
def check_dfad5a081c20_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配备专（兼）职人员负责妇女权益保障工作", false⟩
theorem rule_dfad5a081c20_5 (xs : List Entry) :
    review check_dfad5a081c20_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfad5a081c20_5 x :=
  witness _ _
example : tests check_dfad5a081c20_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四条（节选）　任何组织和个人不得以户籍、就业形式、就业期限等为理由，以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠、限制劳动者依法参加和组织工会。
普遍禁止
-/
def check_caa763980188_4 : Rule := ⟨.publicActors, "任何组织和个人", "以户籍、就业形式、就业期限等为理由，以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠、限制劳动者依法参加和组织工会", true⟩
theorem rule_caa763980188_4 (xs : List Entry) :
    review check_caa763980188_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_caa763980188_4 x :=
  witness _ _
example : tests check_caa763980188_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十条（节选）　任何单位和个人不得拖延或者阻挠。
普遍禁止
-/
def check_caa763980188_10 : Rule := ⟨.publicActors, "任何单位和个人", "拖延或者阻挠", true⟩
theorem rule_caa763980188_10 (xs : List Entry) :
    review check_caa763980188_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_caa763980188_10 x :=
  witness _ _
example : tests check_caa763980188_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四条（节选）　县级以上人民政府有关部门应当在各自的职责范围内，做好文物保护的相关工作。
县级以上职责
-/
def check_b050fcd417b2_4 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自的职责范围内，做好文物保护的相关工作", false⟩
theorem rule_b050fcd417b2_4 (xs : List Entry) :
    review check_b050fcd417b2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b050fcd417b2_4 x :=
  witness _ _
example : tests check_b050fcd417b2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、损毁文物保护标志。
普遍禁止
-/
def check_b050fcd417b2_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁文物保护标志", true⟩
theorem rule_b050fcd417b2_14 (xs : List Entry) :
    review check_b050fcd417b2_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b050fcd417b2_14 x :=
  witness _ _
example : tests check_b050fcd417b2_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第十六条（节选）　任何组织和个人不得指定、委派或者随意更换村民代表。
普遍禁止
-/
def check_655de84c6799_16 : Rule := ⟨.publicActors, "任何组织和个人", "指定、委派或者随意更换村民代表", true⟩
theorem rule_655de84c6799_16 (xs : List Entry) :
    review check_655de84c6799_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_655de84c6799_16 x :=
  witness _ _
example : tests check_655de84c6799_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十四条（节选）　任何单位和个人不得破坏或者擅自占用、填堵、拆除水土保持设施。
普遍禁止
-/
def check_c2d07e3a94ca_24 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自占用、填堵、拆除水土保持设施", true⟩
theorem rule_c2d07e3a94ca_24 (xs : List Entry) :
    review check_c2d07e3a94ca_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2d07e3a94ca_24 x :=
  witness _ _
example : tests check_c2d07e3a94ca_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十九条（节选）　县级以上人民政府应当创造条件，提高污水再生利用率。
县级以上职责
-/
def check_df3cae04d503_39 : Rule := ⟨.countyUp, "县级以上人民政府", "创造条件，提高污水再生利用率", false⟩
theorem rule_df3cae04d503_39 (xs : List Entry) :
    review check_df3cae04d503_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df3cae04d503_39 x :=
  witness _ _
example : tests check_df3cae04d503_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第二十七条（节选）　县级以上人民政府住房和城乡建设主管部门应当会同有关部门根据建筑节能规划，组织制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，报本级人民政府批准后实施。
县级以上职责
-/
def check_c7cf16e358ea_27 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设主管部门", "会同有关部门根据建筑节能规划，组织制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，报本级人民政府批准后实施", false⟩
theorem rule_c7cf16e358ea_27 (xs : List Entry) :
    review check_c7cf16e358ea_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7cf16e358ea_27 x :=
  witness _ _
example : tests check_c7cf16e358ea_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四十七条（节选）　县级以上人民政府财政、审计部门应当对节能专项资金的使用情况和节能专项资金支持项目的执行情况进行监督检查和审计。
县级以上职责
-/
def check_c7cf16e358ea_47 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计部门", "对节能专项资金的使用情况和节能专项资金支持项目的执行情况进行监督检查和审计", false⟩
theorem rule_c7cf16e358ea_47 (xs : List Entry) :
    review check_c7cf16e358ea_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7cf16e358ea_47 x :=
  witness _ _
example : tests check_c7cf16e358ea_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十三条（节选）　县级以上人民政府应当组织教育行政、人力资源和社会保障、卫生健康等部门和妇女联合会，建设专业化家庭教育指导工作队伍，开展家庭教育指导人才培训，提高家庭教育指导工作人员的业务能力。
县级以上职责
-/
def check_640598eb8fb8_23 : Rule := ⟨.countyUp, "县级以上人民政府", "组织教育行政、人力资源和社会保障、卫生健康等部门和妇女联合会，建设专业化家庭教育指导工作队伍，开展家庭教育指导人才培训，提高家庭教育指导工作人员的业务能力", false⟩
theorem rule_640598eb8fb8_23 (xs : List Entry) :
    review check_640598eb8fb8_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_640598eb8fb8_23 x :=
  witness _ _
example : tests check_640598eb8fb8_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第八条（节选）　任何单位和个人不得伪造、涂改或者出租、出借、转让资质证书或者资格证书。
普遍禁止
-/
def check_37664d9b87a1_8 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改或者出租、出借、转让资质证书或者资格证书", true⟩
theorem rule_37664d9b87a1_8 (xs : List Entry) :
    review check_37664d9b87a1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37664d9b87a1_8 x :=
  witness _ _
example : tests check_37664d9b87a1_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第十四条（节选）　县级以上人民政府市场监督管理部门和有关部门应当按照各自职责，加强对过度包装的监督管理。
县级以上职责
-/
def check_a8790f13aa39_14 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门和有关部门", "按照各自职责，加强对过度包装的监督管理", false⟩
theorem rule_a8790f13aa39_14 (xs : List Entry) :
    review check_a8790f13aa39_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8790f13aa39_14 x :=
  witness _ _
example : tests check_a8790f13aa39_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第十六条（节选）　县级以上人民政府及其住房城乡建设主管部门应当按照国家和本省有关规定，推动绿色建筑发展，制定并组织实施民用建筑节能规划和既有建筑节能改造计划，逐步推进既有建筑节能改造。
县级以上职责
-/
def check_a8790f13aa39_16 : Rule := ⟨.countyUp, "县级以上人民政府及其住房城乡建设主管部门", "按照国家和本省有关规定，推动绿色建筑发展，制定并组织实施民用建筑节能规划和既有建筑节能改造计划，逐步推进既有建筑节能改造", false⟩
theorem rule_a8790f13aa39_16 (xs : List Entry) :
    review check_a8790f13aa39_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8790f13aa39_16 x :=
  witness _ _
example : tests check_a8790f13aa39_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当做好未成年人保护工作，支持、指导村（居）民委员会做好未成年人保护工作，引导村（居）民委员会将未成年人保护内容纳入村规民约、居民公约。
乡镇和街道职责
-/
def check_d6fcc620bbf9_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好未成年人保护工作，支持、指导村（居）民委员会做好未成年人保护工作，引导村（居）民委员会将未成年人保护内容纳入村规民约、居民公约", false⟩
theorem rule_d6fcc620bbf9_8 (xs : List Entry) :
    review check_d6fcc620bbf9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6fcc620bbf9_8 x :=
  witness _ _
example : tests check_d6fcc620bbf9_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_a93a589f7836_3 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_a93a589f7836_3 (xs : List Entry) :
    review check_a93a589f7836_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a93a589f7836_3 x :=
  witness _ _
example : tests check_a93a589f7836_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十二条（节选）　任何单位和个人不得违反有关环境保护法律、法规的规定向枸杞产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质。
普遍禁止
-/
def check_bc22e5c01edd_12 : Rule := ⟨.publicActors, "任何单位和个人", "违反有关环境保护法律、法规的规定向枸杞产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质", true⟩
theorem rule_bc22e5c01edd_12 (xs : List Entry) :
    review check_bc22e5c01edd_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc22e5c01edd_12 x :=
  witness _ _
example : tests check_bc22e5c01edd_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第三条（节选）　各级人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入政府预算，确保档案事业发展与国民经济和社会发展水平相适应。
各级职责
-/
def check_fe9300b3a859_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入政府预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_fe9300b3a859_3 (xs : List Entry) :
    review check_fe9300b3a859_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe9300b3a859_3 x :=
  witness _ _
example : tests check_fe9300b3a859_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当建立健全档案工作制度规范，指定人员负责管理本机关档案，按照规定向有关档案馆移交档案，并对所属单位和基层群众性自治组织等档案工作进行监督、指导。
乡镇和街道职责
-/
def check_fe9300b3a859_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全档案工作制度规范，指定人员负责管理本机关档案，按照规定向有关档案馆移交档案，并对所属单位和基层群众性自治组织等档案工作进行监督、指导", false⟩
theorem rule_fe9300b3a859_7 (xs : List Entry) :
    review check_fe9300b3a859_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe9300b3a859_7 x :=
  witness _ _
example : tests check_fe9300b3a859_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第十三条（节选）　任何单位和个人不得在运输机场内擅自新建、改建、扩建建（构）筑物。
普遍禁止
-/
def check_a87929740bc3_13 : Rule := ⟨.publicActors, "任何单位和个人", "在运输机场内擅自新建、改建、扩建建（构）筑物", true⟩
theorem rule_a87929740bc3_13 (xs : List Entry) :
    review check_a87929740bc3_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a87929740bc3_13 x :=
  witness _ _
example : tests check_a87929740bc3_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十八条（节选）　任何单位和个人不得从事影响通用机场净空与电磁环境保护的活动。
普遍禁止
-/
def check_a87929740bc3_48 : Rule := ⟨.publicActors, "任何单位和个人", "从事影响通用机场净空与电磁环境保护的活动", true⟩
theorem rule_a87929740bc3_48 (xs : List Entry) :
    review check_a87929740bc3_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a87929740bc3_48 x :=
  witness _ _
example : tests check_a87929740bc3_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第三条（节选）　县级以上人民政府有关部门应当按照各自职责，协助做好气象工作。
县级以上职责
-/
def check_88d50fc3e043_3 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，协助做好气象工作", false⟩
theorem rule_88d50fc3e043_3 (xs : List Entry) :
    review check_88d50fc3e043_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88d50fc3e043_3 x :=
  witness _ _
example : tests check_88d50fc3e043_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第四条（节选）　县级以上人民政府应当坚持地方气象事业与经济社会发展相适应、与国家气象事业共同发展的原则，加强对气象工作的领导和协调，支持气象基础设施建设，并根据本地区气象事业发展需要，逐步增加气象事业投入。
县级以上职责
-/
def check_88d50fc3e043_4 : Rule := ⟨.countyUp, "县级以上人民政府", "坚持地方气象事业与经济社会发展相适应、与国家气象事业共同发展的原则，加强对气象工作的领导和协调，支持气象基础设施建设，并根据本地区气象事业发展需要，逐步增加气象事业投入", false⟩
theorem rule_88d50fc3e043_4 (xs : List Entry) :
    review check_88d50fc3e043_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88d50fc3e043_4 x :=
  witness _ _
example : tests check_88d50fc3e043_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第九条（节选）　县级以上人民政府应当按照国务院气象主管机构规定的气象设施和探测环境保护范围的标准，划定当地气象台站设施和探测环境保护范围，并纳入城市、集镇和村庄规划。
县级以上职责
-/
def check_88d50fc3e043_9 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国务院气象主管机构规定的气象设施和探测环境保护范围的标准，划定当地气象台站设施和探测环境保护范围，并纳入城市、集镇和村庄规划", false⟩
theorem rule_88d50fc3e043_9 (xs : List Entry) :
    review check_88d50fc3e043_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88d50fc3e043_9 x :=
  witness _ _
example : tests check_88d50fc3e043_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第十八条（节选）　县级以上人民政府及其水利、农业农村等有关部门应当加强抗旱水利基础设施建设，合理调度水资源，推广节约用水和抗旱耕种先进技术，引进耐旱品种，预防、减轻干旱灾害。
县级以上职责
-/
def check_6da46b3c6fbf_18 : Rule := ⟨.countyUp, "县级以上人民政府及其水利、农业农村等有关部门", "加强抗旱水利基础设施建设，合理调度水资源，推广节约用水和抗旱耕种先进技术，引进耐旱品种，预防、减轻干旱灾害", false⟩
theorem rule_6da46b3c6fbf_18 (xs : List Entry) :
    review check_6da46b3c6fbf_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6da46b3c6fbf_18 x :=
  witness _ _
example : tests check_6da46b3c6fbf_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十条（节选）　县级以上人民政府水行政、文化和旅游部门应当加强水文化的挖掘、保护、弘扬和利用，统筹利用水利工程、博物馆、纪念馆、展览馆、教育基地等资源，综合运用信息化手段，展示水文化。
县级以上职责
-/
def check_a5ccae2ed23d_10 : Rule := ⟨.countyUp, "县级以上人民政府水行政、文化和旅游部门", "加强水文化的挖掘、保护、弘扬和利用，统筹利用水利工程、博物馆、纪念馆、展览馆、教育基地等资源，综合运用信息化手段，展示水文化", false⟩
theorem rule_a5ccae2ed23d_10 (xs : List Entry) :
    review check_a5ccae2ed23d_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5ccae2ed23d_10 x :=
  witness _ _
example : tests check_a5ccae2ed23d_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十九条（节选）　任何单位和个人不得擅自移动、喷涂、覆盖、损坏水利工程界桩、公告牌、警示标志等标识标牌。
普遍禁止
-/
def check_a5ccae2ed23d_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、喷涂、覆盖、损坏水利工程界桩、公告牌、警示标志等标识标牌", true⟩
theorem rule_a5ccae2ed23d_29 (xs : List Entry) :
    review check_a5ccae2ed23d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5ccae2ed23d_29 x :=
  witness _ _
example : tests check_a5ccae2ed23d_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第九条（节选）　县级以上人民政府交通运输、公安等部门应当建立健全货物运输车辆超限超载投诉举报制度，公布举报电话、电子信箱等，及时受理投诉举报，按照职责权限依法作出处理，及时反馈投诉和举报人。
县级以上职责
-/
def check_673cae17021f_9 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、公安等部门", "建立健全货物运输车辆超限超载投诉举报制度，公布举报电话、电子信箱等，及时受理投诉举报，按照职责权限依法作出处理，及时反馈投诉和举报人", false⟩
theorem rule_673cae17021f_9 (xs : List Entry) :
    review check_673cae17021f_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_673cae17021f_9 x :=
  witness _ _
example : tests check_673cae17021f_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十一条（节选）　县级以上人民政府交通运输主管部门、公安机关应当加强与本行政区域内重大装备制造、运输企业和重点项目建设管理单位的联系，了解和掌握运输需求，为重大装备运输提供便利条件。
县级以上职责
-/
def check_673cae17021f_21 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门、公安机关", "加强与本行政区域内重大装备制造、运输企业和重点项目建设管理单位的联系，了解和掌握运输需求，为重大装备运输提供便利条件", false⟩
theorem rule_673cae17021f_21 (xs : List Entry) :
    review check_673cae17021f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_673cae17021f_21 x :=
  witness _ _
example : tests check_673cae17021f_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十四条（节选）　县级以上人民政府交通运输主管部门、公安机关应当在公路超限检测站派驻执法人员开展治理货物运输车辆超限超载联合执法。
县级以上职责
-/
def check_673cae17021f_24 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门、公安机关", "在公路超限检测站派驻执法人员开展治理货物运输车辆超限超载联合执法", false⟩
theorem rule_673cae17021f_24 (xs : List Entry) :
    review check_673cae17021f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_673cae17021f_24 x :=
  witness _ _
example : tests check_673cae17021f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十八条（节选）　县级以上人民政府交通运输主管部门应当在不停车检测技术监控设备投入使用三十日前向社会公告。
县级以上职责
-/
def check_673cae17021f_28 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "在不停车检测技术监控设备投入使用三十日前向社会公告", false⟩
theorem rule_673cae17021f_28 (xs : List Entry) :
    review check_673cae17021f_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_673cae17021f_28 x :=
  witness _ _
example : tests check_673cae17021f_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第十六条（节选）　乡镇人民政府和街道办事处应当组织、指导、督促本行政区域内的单位和个人做好消防工作，指导、支持、帮助村（居）民委员会开展群众性消防工作，协助做好火灾事故善后处理工作。
乡镇和街道职责
-/
def check_355d2b53d59e_16 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "组织、指导、督促本行政区域内的单位和个人做好消防工作，指导、支持、帮助村（居）民委员会开展群众性消防工作，协助做好火灾事故善后处理工作", false⟩
theorem rule_355d2b53d59e_16 (xs : List Entry) :
    review check_355d2b53d59e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_355d2b53d59e_16 x :=
  witness _ _
example : tests check_355d2b53d59e_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十五条（节选）　乡镇人民政府、街道办事处应当指导村（居）民委员会建立志愿消防队。
乡镇和街道职责
-/
def check_355d2b53d59e_45 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村（居）民委员会建立志愿消防队", false⟩
theorem rule_355d2b53d59e_45 (xs : List Entry) :
    review check_355d2b53d59e_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_355d2b53d59e_45 x :=
  witness _ _
example : tests check_355d2b53d59e_45 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第十二条（节选）　县级以上人民政府相关部门应当组织实施清洁能源产业发展相关规划，分解落实目标任务，明确实施主体和责任。
县级以上职责
-/
def check_949359fca10f_12 : Rule := ⟨.countyUp, "县级以上人民政府相关部门", "组织实施清洁能源产业发展相关规划，分解落实目标任务，明确实施主体和责任", false⟩
theorem rule_949359fca10f_12 (xs : List Entry) :
    review check_949359fca10f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_949359fca10f_12 x :=
  witness _ _
example : tests check_949359fca10f_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第三十条（节选）　县级以上人民政府发展改革、科技、工业和信息化等部门应当推动清洁能源产业关键技术、关键装备等的科技创新和示范应用，加强创新平台建设，将清洁能源技术创新项目纳入重点支持范围，促进清洁能源产业新技术、新材料、新产品的研发应用。
县级以上职责
-/
def check_949359fca10f_30 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、科技、工业和信息化等部门", "推动清洁能源产业关键技术、关键装备等的科技创新和示范应用，加强创新平台建设，将清洁能源技术创新项目纳入重点支持范围，促进清洁能源产业新技术、新材料、新产品的研发应用", false⟩
theorem rule_949359fca10f_30 (xs : List Entry) :
    review check_949359fca10f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_949359fca10f_30 x :=
  witness _ _
example : tests check_949359fca10f_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第四十条（节选）　县级以上人民政府发展改革、自然资源、水利、林草等部门应当建立项目用地用林用草审查协调联动机制，按照国家有关规定保障用地、用林、用草、用水等合理需求。
县级以上职责
-/
def check_949359fca10f_40 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、自然资源、水利、林草等部门", "建立项目用地用林用草审查协调联动机制，按照国家有关规定保障用地、用林、用草、用水等合理需求", false⟩
theorem rule_949359fca10f_40 (xs : List Entry) :
    review check_949359fca10f_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_949359fca10f_40 x :=
  witness _ _
example : tests check_949359fca10f_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第四十一条（节选）　县级以上人民政府及其科技、教育、人力资源和社会保障等部门应当加强清洁能源领域的人才培养和引进，为清洁能源产业发展提供智力支撑。
县级以上职责
-/
def check_949359fca10f_41 : Rule := ⟨.countyUp, "县级以上人民政府及其科技、教育、人力资源和社会保障等部门", "加强清洁能源领域的人才培养和引进，为清洁能源产业发展提供智力支撑", false⟩
theorem rule_949359fca10f_41 (xs : List Entry) :
    review check_949359fca10f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_949359fca10f_41 x :=
  witness _ _
example : tests check_949359fca10f_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十四条（节选）　县级以上人民政府和有关部门应当为生态环境公益诉讼提供查阅、复制相关资料等便利条件。
县级以上职责
-/
def check_d11045ed66cf_24 : Rule := ⟨.countyUp, "县级以上人民政府和有关部门", "为生态环境公益诉讼提供查阅、复制相关资料等便利条件", false⟩
theorem rule_d11045ed66cf_24 (xs : List Entry) :
    review check_d11045ed66cf_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d11045ed66cf_24 x :=
  witness _ _
example : tests check_d11045ed66cf_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当将生态保护红线、环境质量底线、资源利用上线、生态环境准入清单作为经济社会发展综合决策和生态环境目标管理的重要依据。
县级以上职责
-/
def check_d11045ed66cf_26 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将生态保护红线、环境质量底线、资源利用上线、生态环境准入清单作为经济社会发展综合决策和生态环境目标管理的重要依据", false⟩
theorem rule_d11045ed66cf_26 (xs : List Entry) :
    review check_d11045ed66cf_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d11045ed66cf_26 x :=
  witness _ _
example : tests check_d11045ed66cf_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第三十七条（节选）　县级以上人民政府生态环境、自然资源、农业农村、水利、林业草原等主管部门应当依照法律法规规定，加强土壤污染防治，强化土壤污染风险管控和修复，确保土壤资源安全利用。
县级以上职责
-/
def check_d11045ed66cf_37 : Rule := ⟨.countyUp, "县级以上人民政府生态环境、自然资源、农业农村、水利、林业草原等主管部门", "依照法律法规规定，加强土壤污染防治，强化土壤污染风险管控和修复，确保土壤资源安全利用", false⟩
theorem rule_d11045ed66cf_37 (xs : List Entry) :
    review check_d11045ed66cf_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d11045ed66cf_37 x :=
  witness _ _
example : tests check_d11045ed66cf_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第五十四条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_d11045ed66cf_54 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_d11045ed66cf_54 (xs : List Entry) :
    review check_d11045ed66cf_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d11045ed66cf_54 x :=
  witness _ _
example : tests check_d11045ed66cf_54 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第十七条（节选）　县级以上人民政府应当制定完善既有住宅加装电梯的相关政策，通过财政补贴、简化审批程序等措施，支持符合建筑物结构和消防安全等标准规范要求的既有住宅加装电梯。
县级以上职责
-/
def check_f59bb485620d_17 : Rule := ⟨.countyUp, "县级以上人民政府", "制定完善既有住宅加装电梯的相关政策，通过财政补贴、简化审批程序等措施，支持符合建筑物结构和消防安全等标准规范要求的既有住宅加装电梯", false⟩
theorem rule_f59bb485620d_17 (xs : List Entry) :
    review check_f59bb485620d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59bb485620d_17 x :=
  witness _ _
example : tests check_f59bb485620d_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第二十三条（节选）　县级以上人民政府农业农村主管部门应当根据监测结果，确定畜禽屠宰监督管理重点、方式和频次，组织开展畜禽屠宰质量安全监督检查。
县级以上职责
-/
def check_0c10d2f0eeb1_23 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "根据监测结果，确定畜禽屠宰监督管理重点、方式和频次，组织开展畜禽屠宰质量安全监督检查", false⟩
theorem rule_0c10d2f0eeb1_23 (xs : List Entry) :
    review check_0c10d2f0eeb1_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c10d2f0eeb1_23 x :=
  witness _ _
example : tests check_0c10d2f0eeb1_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第二十五条（节选）　任何单位和个人不得出借、转让或者冒用、使用伪造的畜禽定点屠宰证书和定点屠宰标志牌。
普遍禁止
-/
def check_0c10d2f0eeb1_25 : Rule := ⟨.publicActors, "任何单位和个人", "出借、转让或者冒用、使用伪造的畜禽定点屠宰证书和定点屠宰标志牌", true⟩
theorem rule_0c10d2f0eeb1_25 (xs : List Entry) :
    review check_0c10d2f0eeb1_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c10d2f0eeb1_25 x :=
  witness _ _
example : tests check_0c10d2f0eeb1_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第十六条（节选）　县级以上人民政府及其发展改革、工业和信息化等部门应当支持盐湖产业与新能源、能源化工、新材料等耦合发展，形成资源互补、产业融合、科技融通的产业集群。
县级以上职责
-/
def check_39a728ffefc6_16 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化等部门", "支持盐湖产业与新能源、能源化工、新材料等耦合发展，形成资源互补、产业融合、科技融通的产业集群", false⟩
theorem rule_39a728ffefc6_16 (xs : List Entry) :
    review check_39a728ffefc6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a728ffefc6_16 x :=
  witness _ _
example : tests check_39a728ffefc6_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第十九条（节选）　县级以上人民政府及其工业和信息化、自然资源等部门应当支持盐湖企业对现有设备、工艺等进行改造升级，推动节能降碳，提升盐湖资源盐田采收率、选矿回收率、尾矿尾液综合利用率，促进盐湖资源综合利用。
县级以上职责
-/
def check_39a728ffefc6_19 : Rule := ⟨.countyUp, "县级以上人民政府及其工业和信息化、自然资源等部门", "支持盐湖企业对现有设备、工艺等进行改造升级，推动节能降碳，提升盐湖资源盐田采收率、选矿回收率、尾矿尾液综合利用率，促进盐湖资源综合利用", false⟩
theorem rule_39a728ffefc6_19 (xs : List Entry) :
    review check_39a728ffefc6_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a728ffefc6_19 x :=
  witness _ _
example : tests check_39a728ffefc6_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第二十条（节选）　县级以上人民政府及其有关部门应当支持盐湖企业建立健全盐湖产品设计、物料管理、生产加工、物流运输等全流程的绿色制造标准化管理体系。
县级以上职责
-/
def check_39a728ffefc6_20 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "支持盐湖企业建立健全盐湖产品设计、物料管理、生产加工、物流运输等全流程的绿色制造标准化管理体系", false⟩
theorem rule_39a728ffefc6_20 (xs : List Entry) :
    review check_39a728ffefc6_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a728ffefc6_20 x :=
  witness _ _
example : tests check_39a728ffefc6_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当明确禁毒工作人员，依法做好禁毒宣传教育、社区戒毒、社区康复等工作，指导村（居）民委员会落实禁毒防范措施。
乡镇和街道职责
-/
def check_dc3f6704bba5_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确禁毒工作人员，依法做好禁毒宣传教育、社区戒毒、社区康复等工作，指导村（居）民委员会落实禁毒防范措施", false⟩
theorem rule_dc3f6704bba5_11 (xs : List Entry) :
    review check_dc3f6704bba5_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc3f6704bba5_11 x :=
  witness _ _
example : tests check_dc3f6704bba5_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第九条（节选）　县级以上人民政府有关行政部门应当按照各自的职责范围，负责有关的科普工作。
县级以上职责
-/
def check_1c0ae4883950_9 : Rule := ⟨.countyUp, "县级以上人民政府有关行政部门", "按照各自的职责范围，负责有关的科普工作", false⟩
theorem rule_1c0ae4883950_9 (xs : List Entry) :
    review check_1c0ae4883950_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c0ae4883950_9 x :=
  witness _ _
example : tests check_1c0ae4883950_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第五十一条（节选）　县级以上人民政府财政、科技行政部门应当会同有关行政部门建立财政性科学技术资金和科学技术发展专项基金的使用办法，完善科学技术计划项目的申报、专家评审、立项、中期评估和项目验收等管理制度，提高财政性科学技术资金和科学技术发展专项基金的使用效益。
县级以上职责
-/
def check_522700cae99f_51 : Rule := ⟨.countyUp, "县级以上人民政府财政、科技行政部门", "会同有关行政部门建立财政性科学技术资金和科学技术发展专项基金的使用办法，完善科学技术计划项目的申报、专家评审、立项、中期评估和项目验收等管理制度，提高财政性科学技术资金和科学技术发展专项基金的使用效益", false⟩
theorem rule_522700cae99f_51 (xs : List Entry) :
    review check_522700cae99f_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_522700cae99f_51 x :=
  witness _ _
example : tests check_522700cae99f_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第九条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当根据国家有关规定，将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，建立健全相关责任制，加强对领导干部统计工作的考核管理，依法对统计造假、弄虚作假行为追究法律责任。
县级以上职责
-/
def check_2cfdc4feda78_9 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "根据国家有关规定，将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，建立健全相关责任制，加强对领导干部统计工作的考核管理，依法对统计造假、弄虚作假行为追究法律责任", false⟩
theorem rule_2cfdc4feda78_9 (xs : List Entry) :
    review check_2cfdc4feda78_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cfdc4feda78_9 x :=
  witness _ _
example : tests check_2cfdc4feda78_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当明确人员负责老年人权益保障工作。
乡镇和街道职责
-/
def check_c62b7ada4f1a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确人员负责老年人权益保障工作", false⟩
theorem rule_c62b7ada4f1a_4 (xs : List Entry) :
    review check_c62b7ada4f1a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c62b7ada4f1a_4 x :=
  witness _ _
example : tests check_c62b7ada4f1a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第二十二条（节选）　县级以上人民政府应当对生活长期不能自理、经济困难的老年人，根据失能程度等情况给予护理补贴或者为其购买服务。
县级以上职责
-/
def check_c62b7ada4f1a_22 : Rule := ⟨.countyUp, "县级以上人民政府", "对生活长期不能自理、经济困难的老年人，根据失能程度等情况给予护理补贴或者为其购买服务", false⟩
theorem rule_c62b7ada4f1a_22 (xs : List Entry) :
    review check_c62b7ada4f1a_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c62b7ada4f1a_22 x :=
  witness _ _
example : tests check_c62b7ada4f1a_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当引导、支持老年宜居住宅的开发，推进家庭适老化改造，支持老旧小区既有多层住宅加装电梯或者其他无障碍设施，为老年人创造宜居环境。
县级以上职责
-/
def check_c62b7ada4f1a_38 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "引导、支持老年宜居住宅的开发，推进家庭适老化改造，支持老旧小区既有多层住宅加装电梯或者其他无障碍设施，为老年人创造宜居环境", false⟩
theorem rule_c62b7ada4f1a_38 (xs : List Entry) :
    review check_c62b7ada4f1a_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c62b7ada4f1a_38 x :=
  witness _ _
example : tests check_c62b7ada4f1a_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第十二条（节选）　县级以上人民政府应当组织有关方面对行政许可进行专项评价。
县级以上职责
-/
def check_3b67ee5ada2f_12 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关方面对行政许可进行专项评价", false⟩
theorem rule_3b67ee5ada2f_12 (xs : List Entry) :
    review check_3b67ee5ada2f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b67ee5ada2f_12 x :=
  witness _ _
example : tests check_3b67ee5ada2f_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当确定专人负责防震减灾日常工作。
乡镇和街道职责
-/
def check_53400582515a_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定专人负责防震减灾日常工作", false⟩
theorem rule_53400582515a_5 (xs : List Entry) :
    review check_53400582515a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53400582515a_5 x :=
  witness _ _
example : tests check_53400582515a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十二条（节选）　县级以上人民政府教育主管部门应当将防震减灾知识纳入学校公共安全教育内容。
县级以上职责
-/
def check_53400582515a_42 : Rule := ⟨.countyUp, "县级以上人民政府教育主管部门", "将防震减灾知识纳入学校公共安全教育内容", false⟩
theorem rule_53400582515a_42 (xs : List Entry) :
    review check_53400582515a_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53400582515a_42 x :=
  witness _ _
example : tests check_53400582515a_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十三条（节选）　县级以上人民政府应当统筹利用社会资源，加强防震减灾宣传教育基地、地震科普展馆（厅）、科技馆地震科普展区、地震遗址遗迹等设施建设。
县级以上职责
-/
def check_53400582515a_43 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹利用社会资源，加强防震减灾宣传教育基地、地震科普展馆（厅）、科技馆地震科普展区、地震遗址遗迹等设施建设", false⟩
theorem rule_53400582515a_43 (xs : List Entry) :
    review check_53400582515a_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53400582515a_43 x :=
  witness _ _
example : tests check_53400582515a_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当配合做好辖区内非物质文化遗产保护、保存工作。
乡镇和街道职责
-/
def check_5c83bb455641_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好辖区内非物质文化遗产保护、保存工作", false⟩
theorem rule_5c83bb455641_7 (xs : List Entry) :
    review check_5c83bb455641_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c83bb455641_7 x :=
  witness _ _
example : tests check_5c83bb455641_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第二十条（节选）　县级以上人民政府财政部门应当按照预算及时核拨执收单位的正常经费。
县级以上职责
-/
def check_a90a90ede142_20 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "按照预算及时核拨执收单位的正常经费", false⟩
theorem rule_a90a90ede142_20 (xs : List Entry) :
    review check_a90a90ede142_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a90a90ede142_20 x :=
  witness _ _
example : tests check_a90a90ede142_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第十条（节选）　县级以上人民政府应当在两个月内将研究处理情况向本级人民代表大会常务委员会提出书面报告。
县级以上职责
-/
def check_0da8de37db15_10 : Rule := ⟨.countyUp, "县级以上人民政府", "在两个月内将研究处理情况向本级人民代表大会常务委员会提出书面报告", false⟩
theorem rule_0da8de37db15_10 (xs : List Entry) :
    review check_0da8de37db15_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0da8de37db15_10 x :=
  witness _ _
example : tests check_0da8de37db15_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第二十五条（节选）　县级以上人民政府财政部门应当每半年向本级人民代表大会财政经济委员会书面报告本级政府债务管理情况，说明政府债券的发行使用、规模结构、资金投向、资金管理、项目运行、项目库建设和债务风险等情况。
县级以上职责
-/
def check_0da8de37db15_25 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "每半年向本级人民代表大会财政经济委员会书面报告本级政府债务管理情况，说明政府债券的发行使用、规模结构、资金投向、资金管理、项目运行、项目库建设和债务风险等情况", false⟩
theorem rule_0da8de37db15_25 (xs : List Entry) :
    review check_0da8de37db15_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0da8de37db15_25 x :=
  witness _ _
example : tests check_0da8de37db15_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助食品安全监管等部门，做好本行政区域内食品小作坊和食品摊贩食品安全监督管理的有关工作。
乡镇和街道职责
-/
def check_356f829d330f_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助食品安全监管等部门，做好本行政区域内食品小作坊和食品摊贩食品安全监督管理的有关工作", false⟩
theorem rule_356f829d330f_3 (xs : List Entry) :
    review check_356f829d330f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_356f829d330f_3 x :=
  witness _ _
example : tests check_356f829d330f_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第九条（节选）　县级以上人民政府及其水行政、生态环境等部门应当组织开展饮用水水源保护的宣传教育。
县级以上职责
-/
def check_138ffd036f79_9 : Rule := ⟨.countyUp, "县级以上人民政府及其水行政、生态环境等部门", "组织开展饮用水水源保护的宣传教育", false⟩
theorem rule_138ffd036f79_9 (xs : List Entry) :
    review check_138ffd036f79_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_138ffd036f79_9 x :=
  witness _ _
example : tests check_138ffd036f79_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第二十二条（节选）　县级以上人民政府水行政主管部门应当根据批准的饮用水水量分配方案和年度预测来水量，制定年度饮用水水量统一调度计划。
县级以上职责
-/
def check_138ffd036f79_22 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "根据批准的饮用水水量分配方案和年度预测来水量，制定年度饮用水水量统一调度计划", false⟩
theorem rule_138ffd036f79_22 (xs : List Entry) :
    review check_138ffd036f79_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_138ffd036f79_22 x :=
  witness _ _
example : tests check_138ffd036f79_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当发挥群防群控作用，依法做好本辖区内鼠疫防控工作。
乡镇和街道职责
-/
def check_58cc30052bb3_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "发挥群防群控作用，依法做好本辖区内鼠疫防控工作", false⟩
theorem rule_58cc30052bb3_8 (xs : List Entry) :
    review check_58cc30052bb3_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58cc30052bb3_8 x :=
  witness _ _
example : tests check_58cc30052bb3_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第十九条（节选）　县级以上人民政府卫生健康主管部门应当公布公共卫生热线电话，及时受理、调查和处理相关报告信息。
县级以上职责
-/
def check_58cc30052bb3_19 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "公布公共卫生热线电话，及时受理、调查和处理相关报告信息", false⟩
theorem rule_58cc30052bb3_19 (xs : List Entry) :
    review check_58cc30052bb3_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58cc30052bb3_19 x :=
  witness _ _
example : tests check_58cc30052bb3_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
