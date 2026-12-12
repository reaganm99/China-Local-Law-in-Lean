import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二十一条（节选）　肥西县、三河镇人民政府应当通过提供场所、给予资助、促进交流与合作、授予称号等方式，支持非物质文化遗产的代表性传承人和传承单位开展传承活动。
明示途径核对
-/
def check_bc246a44de47_21 : Rule := ⟨"肥西县、三河镇人民政府", .means, "通过", "提供场所、给予资助、促进交流与合作、授予称号等方式", "支持非物质文化遗产的代表性传承人和传承单位开展传承活动"⟩
theorem rule_bc246a44de47_21 (e : Evidence) :
    review check_bc246a44de47_21 e = .met ↔ fulfilled check_bc246a44de47_21 e :=
  met_iff check_bc246a44de47_21 e
example : tests check_bc246a44de47_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十条（节选）　市、县（市）区人民政府应当采取措施，鼓励金融机构加大对民营企业、中小微企业的支持力度，
明示途径核对
-/
def check_b99e924cb398_30 : Rule := ⟨"市、县（市）区人民政府", .means, "采取", "措施", "鼓励金融机构加大对民营企业、中小微企业的支持力度"⟩
theorem rule_b99e924cb398_30 (e : Evidence) :
    review check_b99e924cb398_30 e = .met ↔ fulfilled check_b99e924cb398_30 e :=
  met_iff check_b99e924cb398_30 e
example : tests check_b99e924cb398_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第八条（节选）　市、县（市）区人民政府及其有关部门应当采取多种方式，加强对民营经济发展以及民营企业创业创新典型、民营企业家先进事迹的宣传，
明示途径核对
-/
def check_a9054735f30c_8 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .means, "采取", "多种方式", "加强对民营经济发展以及民营企业创业创新典型、民营企业家先进事迹的宣传"⟩
theorem rule_a9054735f30c_8 (e : Evidence) :
    review check_a9054735f30c_8 e = .met ↔ fulfilled check_a9054735f30c_8 e :=
  met_iff check_a9054735f30c_8 e
example : tests check_a9054735f30c_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第十三条（节选）　市、县（市）区人民政府应当采取措施，严格控制噪声污染严重的工业企业向乡村居住区转移。
明示途径核对
-/
def check_c18dfeedc321_13 : Rule := ⟨"市、县（市）区人民政府", .means, "采取", "措施", "严格控制噪声污染严重的工业企业向乡村居住区转移"⟩
theorem rule_c18dfeedc321_13 (e : Evidence) :
    review check_c18dfeedc321_13 e = .met ↔ fulfilled check_c18dfeedc321_13 e :=
  met_iff check_c18dfeedc321_13 e
example : tests check_c18dfeedc321_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十三条（节选）　建设单位在居民住宅区建设地下车库、有关设备间时应当采取隔声、防振等措施，避免对相邻居民造成影响。
明示途径核对
-/
def check_c18dfeedc321_23 : Rule := ⟨"建设单位在居民住宅区建设地下车库、有关设备间时", .means, "采取", "隔声、防振等措施", "避免对相邻居民造成影响"⟩
theorem rule_c18dfeedc321_23 (e : Evidence) :
    review check_c18dfeedc321_23 e = .met ↔ fulfilled check_c18dfeedc321_23 e :=
  met_iff check_c18dfeedc321_23 e
example : tests check_c18dfeedc321_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十五条（节选）　地下管线综合管理信息系统和各专业管线信息系统应当按照统一的数据标准，实现信息的即时交换、共建共享、动态更新，
遵照依据核对
-/
def check_7e4dea7042cf_35 : Rule := ⟨"地下管线综合管理信息系统和各专业管线信息系统", .source, "按照", "统一的数据标准", "实现信息的即时交换、共建共享、动态更新"⟩
theorem rule_7e4dea7042cf_35 (e : Evidence) :
    review check_7e4dea7042cf_35 e = .met ↔ fulfilled check_7e4dea7042cf_35 e :=
  met_iff check_7e4dea7042cf_35 e
example : tests check_7e4dea7042cf_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十三条（节选）　市、县（市）区人民政府应当通过多种方式鼓励和引导入廊管线单位以及社会资本参与管廊的投资建设。
明示途径核对
-/
def check_b6de4ce093af_13 : Rule := ⟨"市、县（市）区人民政府", .means, "通过", "多种方式", "鼓励和引导入廊管线单位以及社会资本参与管廊的投资建设"⟩
theorem rule_b6de4ce093af_13 (e : Evidence) :
    review check_b6de4ce093af_13 e = .met ↔ fulfilled check_b6de4ce093af_13 e :=
  met_iff check_b6de4ce093af_13 e
example : tests check_b6de4ce093af_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十一条（节选）　市、县（市）区人民政府应当根据城市供水发展规划制定城市供水设施建设及改造年度计划、老旧居民住宅区供水管网和二次供水设施改造计划。
遵照依据核对
-/
def check_26073ceee461_11 : Rule := ⟨"市、县（市）区人民政府", .source, "根据", "城市供水发展规划", "制定城市供水设施建设及改造年度计划、老旧居民住宅区供水管网和二次供水设施改造计划"⟩
theorem rule_26073ceee461_11 (e : Evidence) :
    review check_26073ceee461_11 e = .met ↔ fulfilled check_26073ceee461_11 e :=
  met_iff check_26073ceee461_11 e
example : tests check_26073ceee461_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十三条（节选）　市、县（区）和乡（镇）人民政府应当采取措施，确保土地利用总体规划确定的本行政区域内基本农田的数量不减少，
明示途径核对
-/
def check_3f953737490f_13 : Rule := ⟨"市、县（区）和乡（镇）人民政府", .means, "采取", "措施", "确保土地利用总体规划确定的本行政区域内基本农田的数量不减少"⟩
theorem rule_3f953737490f_13 (e : Evidence) :
    review check_3f953737490f_13 e = .met ↔ fulfilled check_3f953737490f_13 e :=
  met_iff check_3f953737490f_13 e
example : tests check_3f953737490f_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十条（节选）　加油站、储油库、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_efcd18cdaea5_20 : Rule := ⟨"加油站、储油库、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_efcd18cdaea5_20 (e : Evidence) :
    review check_efcd18cdaea5_20 e = .met ↔ fulfilled check_efcd18cdaea5_20 e :=
  met_iff check_efcd18cdaea5_20 e
example : tests check_efcd18cdaea5_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十七条（节选）　非道路移动机械大气污染防治，应当按照国家和省、市有关规定执行。
遵照依据核对
-/
def check_efcd18cdaea5_27 : Rule := ⟨"非道路移动机械大气污染防治，", .source, "按照", "国家和省、市有关规定", "执行"⟩
theorem rule_efcd18cdaea5_27 (e : Evidence) :
    review check_efcd18cdaea5_27 e = .met ↔ fulfilled check_efcd18cdaea5_27 e :=
  met_iff check_efcd18cdaea5_27 e
example : tests check_efcd18cdaea5_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十条（节选）　市、县（市）区人民政府应当采取措施支持老年人家庭进行日常生活设施适老化、无障碍改造和维护，
明示途径核对
-/
def check_de787ca0874e_30 : Rule := ⟨"市、县（市）区人民政府", .means, "采取", "措施", "支持老年人家庭进行日常生活设施适老化、无障碍改造和维护"⟩
theorem rule_de787ca0874e_30 (e : Evidence) :
    review check_de787ca0874e_30 e = .met ↔ fulfilled check_de787ca0874e_30 e :=
  met_iff check_de787ca0874e_30 e
example : tests check_de787ca0874e_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十五条（节选）　市、县（市）区人民政府应当采取措施，支持养老机构专业化服务向居家养老服务延伸，
明示途径核对
-/
def check_de787ca0874e_35 : Rule := ⟨"市、县（市）区人民政府", .means, "采取", "措施", "支持养老机构专业化服务向居家养老服务延伸"⟩
theorem rule_de787ca0874e_35 (e : Evidence) :
    review check_de787ca0874e_35 e = .met ↔ fulfilled check_de787ca0874e_35 e :=
  met_iff check_de787ca0874e_35 e
example : tests check_de787ca0874e_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第三条（节选）　学校规划、建设应当与城市经济发展和人口增长相适应，
适应关系核对
-/
def check_86919fe9a9e0_3 : Rule := ⟨"学校规划、建设", .relation, "与", "城市经济发展和人口增长", "相适应"⟩
theorem rule_86919fe9a9e0_3 (e : Evidence) :
    review check_86919fe9a9e0_3 e = .met ↔ fulfilled check_86919fe9a9e0_3 e :=
  met_iff check_86919fe9a9e0_3 e
example : tests check_86919fe9a9e0_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十八条（节选）　城市中的照明、供电、给排水、供气、供热、道路交通、通讯、园林绿化、雕塑、防洪、防震等市政公用设施应当与周围环境相协调，
协调关系核对
-/
def check_de04d8fbddfd_18 : Rule := ⟨"城市中的照明、供电、给排水、供气、供热、道路交通、通讯、园林绿化、雕塑、防洪、防震等市政公用设施", .relation, "与", "周围环境", "相协调"⟩
theorem rule_de04d8fbddfd_18 (e : Evidence) :
    review check_de04d8fbddfd_18 e = .met ↔ fulfilled check_de04d8fbddfd_18 e :=
  met_iff check_de04d8fbddfd_18 e
example : tests check_de04d8fbddfd_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十四条（节选）　从事饮食、车辆清洗、维修以及再生资源回收和废弃物接纳作业的单位和个人，应当采取有效措施防止污水、油污外泄和废弃物向外洒落，
明示途径核对
-/
def check_de04d8fbddfd_34 : Rule := ⟨"从事饮食、车辆清洗、维修以及再生资源回收和废弃物接纳作业的单位和个人，", .means, "采取", "有效措施", "防止污水、油污外泄和废弃物向外洒落"⟩
theorem rule_de04d8fbddfd_34 (e : Evidence) :
    review check_de04d8fbddfd_34 e = .met ↔ fulfilled check_de04d8fbddfd_34 e :=
  met_iff check_de04d8fbddfd_34 e
example : tests check_de04d8fbddfd_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十一条（节选）　建筑垃圾污染环境防治工作规划应当与国土空间规划相衔接，
衔接关系核对
-/
def check_5a8f058c4f93_21 : Rule := ⟨"建筑垃圾污染环境防治工作规划", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_5a8f058c4f93_21 (e : Evidence) :
    review check_5a8f058c4f93_21 e = .met ↔ fulfilled check_5a8f058c4f93_21 e :=
  met_iff check_5a8f058c4f93_21 e
example : tests check_5a8f058c4f93_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十九条（节选）　志愿服务组织应当根据志愿服务活动的需要，为志愿者办理必要的人身意外伤害保险。
遵照依据核对
-/
def check_badc40058ed6_19 : Rule := ⟨"志愿服务组织", .source, "根据", "志愿服务活动的需要", "为志愿者办理必要的人身意外伤害保险"⟩
theorem rule_badc40058ed6_19 (e : Evidence) :
    review check_badc40058ed6_19 e = .met ↔ fulfilled check_badc40058ed6_19 e :=
  met_iff check_badc40058ed6_19 e
example : tests check_badc40058ed6_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第九条（节选）　国家机关、企业事业单位和其他组织应当结合自身实际，积极参与文明行为促进工作。
结合情形核对
-/
def check_78a127bf9176_9 : Rule := ⟨"国家机关、企业事业单位和其他组织", .circumstance, "结合", "自身实际", "积极参与文明行为促进工作"⟩
theorem rule_78a127bf9176_9 (e : Evidence) :
    review check_78a127bf9176_9 e = .met ↔ fulfilled check_78a127bf9176_9 e :=
  met_iff check_78a127bf9176_9 e
example : tests check_78a127bf9176_9 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第八条（节选）　在学校、医院、办公楼、商业区、旅游景区等重点区域，应当结合公共交通发展情况和周边区域交通条件，合理规划机动车公共停车场规模。
结合情形核对
-/
def check_f48c7f0b6012_8 : Rule := ⟨"在学校、医院、办公楼、商业区、旅游景区等重点区域，", .circumstance, "结合", "公共交通发展情况和周边区域交通条件", "合理规划机动车公共停车场规模"⟩
theorem rule_f48c7f0b6012_8 (e : Evidence) :
    review check_f48c7f0b6012_8 e = .met ↔ fulfilled check_f48c7f0b6012_8 e :=
  met_iff check_f48c7f0b6012_8 e
example : tests check_f48c7f0b6012_8 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第十八条（节选）　水费应当按国家有关规定使用，
遵照依据核对
-/
def check_5f508ca6ec35_18 : Rule := ⟨"水费", .source, "按", "国家有关规定", "使用"⟩
theorem rule_5f508ca6ec35_18 (e : Evidence) :
    review check_5f508ca6ec35_18 e = .met ↔ fulfilled check_5f508ca6ec35_18 e :=
  met_iff check_5f508ca6ec35_18 e
example : tests check_5f508ca6ec35_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十六条（节选）　市、县（市）区水行政主管部门应当按照水功能区对水质的要求和水体的自然净化能力，核定纳污能力，
遵照依据核对
-/
def check_9dc5c5065217_26 : Rule := ⟨"市、县（市）区水行政主管部门", .source, "按照", "水功能区对水质的要求和水体的自然净化能力", "核定纳污能力"⟩
theorem rule_9dc5c5065217_26 (e : Evidence) :
    review check_9dc5c5065217_26 e = .met ↔ fulfilled check_9dc5c5065217_26 e :=
  met_iff check_9dc5c5065217_26 e
example : tests check_9dc5c5065217_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十八条（节选）　规模以下畜禽养殖场（户）应当采取必要的防止污染方法，生态环境、水务、畜牧水产、农业、林业和园林等行政部门在职责范围内负有监督管理责任。
明示途径核对
-/
def check_9dc5c5065217_38 : Rule := ⟨"规模以下畜禽养殖场（户）", .means, "采取", "必要的防止污染方法", "生态环境、水务、畜牧水产、农业、林业和园林等行政部门在职责范围内负有监督管理责任"⟩
theorem rule_9dc5c5065217_38 (e : Evidence) :
    review check_9dc5c5065217_38 e = .met ↔ fulfilled check_9dc5c5065217_38 e :=
  met_iff check_9dc5c5065217_38 e
example : tests check_9dc5c5065217_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十五条（节选）　市、县（市）区人民政府以及有关部门和单位应当采取有效措施，植树种草，
明示途径核对
-/
def check_c6737056e579_35 : Rule := ⟨"市、县（市）区人民政府以及有关部门和单位", .means, "采取", "有效措施", "植树种草"⟩
theorem rule_c6737056e579_35 (e : Evidence) :
    review check_c6737056e579_35 e = .met ↔ fulfilled check_c6737056e579_35 e :=
  met_iff check_c6737056e579_35 e
example : tests check_c6737056e579_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十七条（节选）　划定河道管理范围应当与划定河道蓝线、生态保护红线、自然保护地相衔接，
衔接关系核对
-/
def check_537a7c9d3a5a_17 : Rule := ⟨"划定河道管理范围", .relation, "与", "划定河道蓝线、生态保护红线、自然保护地", "相衔接"⟩
theorem rule_537a7c9d3a5a_17 (e : Evidence) :
    review check_537a7c9d3a5a_17 e = .met ↔ fulfilled check_537a7c9d3a5a_17 e :=
  met_iff check_537a7c9d3a5a_17 e
example : tests check_537a7c9d3a5a_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十二条（节选）　专职消防队员的待遇水平应当与本市经济社会发展和所从事的职业相适应。
适应关系核对
-/
def check_d236f17a97c9_42 : Rule := ⟨"专职消防队员的待遇水平", .relation, "与", "本市经济社会发展和所从事的职业", "相适应"⟩
theorem rule_d236f17a97c9_42 (e : Evidence) :
    review check_d236f17a97c9_42 e = .met ↔ fulfilled check_d236f17a97c9_42 e :=
  met_iff check_d236f17a97c9_42 e
example : tests check_d236f17a97c9_42 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十条（节选）　商品生产者、销售者应当按照规定，对列入国家强制回收目录的产品和包装物予以标注并明确回收方式。
遵照依据核对
-/
def check_e29b95f24a95_10 : Rule := ⟨"商品生产者、销售者", .source, "按照", "规定", "对列入国家强制回收目录的产品和包装物予以标注并明确回收方式"⟩
theorem rule_e29b95f24a95_10 (e : Evidence) :
    review check_e29b95f24a95_10 e = .met ↔ fulfilled check_e29b95f24a95_10 e :=
  met_iff check_e29b95f24a95_10 e
example : tests check_e29b95f24a95_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十八条（节选）　厨余垃圾以及农贸市场、农产品批发市场产生的垃圾，应当按照规定，采用密闭专用车辆运送至专业单位处理。
遵照依据核对
-/
def check_e29b95f24a95_18 : Rule := ⟨"厨余垃圾以及农贸市场、农产品批发市场产生的垃圾，", .source, "按照", "规定", "采用密闭专用车辆运送至专业单位处理"⟩
theorem rule_e29b95f24a95_18 (e : Evidence) :
    review check_e29b95f24a95_18 e = .met ↔ fulfilled check_e29b95f24a95_18 e :=
  met_iff check_e29b95f24a95_18 e
example : tests check_e29b95f24a95_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十三条（节选）　市、县（市）区人民政府应当通过规划引导、政策支持等措施，支持基础研究和应用基础研究，
明示途径核对
-/
def check_f5d3abf38a96_23 : Rule := ⟨"市、县（市）区人民政府", .means, "通过", "规划引导、政策支持等措施", "支持基础研究和应用基础研究"⟩
theorem rule_f5d3abf38a96_23 (e : Evidence) :
    review check_f5d3abf38a96_23 e = .met ↔ fulfilled check_f5d3abf38a96_23 e :=
  met_iff check_f5d3abf38a96_23 e
example : tests check_f5d3abf38a96_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十二条（节选）　市、县（市）区人民政府应当采取措施，推动专精特新等中小企业对接优质投资机构，
明示途径核对
-/
def check_f5d3abf38a96_32 : Rule := ⟨"市、县（市）区人民政府", .means, "采取", "措施", "推动专精特新等中小企业对接优质投资机构"⟩
theorem rule_f5d3abf38a96_32 (e : Evidence) :
    review check_f5d3abf38a96_32 e = .met ↔ fulfilled check_f5d3abf38a96_32 e :=
  met_iff check_f5d3abf38a96_32 e
example : tests check_f5d3abf38a96_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
