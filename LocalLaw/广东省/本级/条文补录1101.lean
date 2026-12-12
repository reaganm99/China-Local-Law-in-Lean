import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十二条（节选）　当事人应当配合国家安全审查工作，提供必要的材料和信息，接受有关询问。
并列三项任务
-/
def check_15853e7aa7af_72 : Rule := ⟨"当事人", "配合国家安全审查工作", "提供必要的材料和信息", ["接受有关询问"]⟩
theorem rule_15853e7aa7af_72 (x : Record) :
    review check_15853e7aa7af_72 x = .missing ↔ gap check_15853e7aa7af_72 x :=
  missing_iff check_15853e7aa7af_72 x
example : tests check_15853e7aa7af_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第十三条（节选）　省人民政府市场监督管理等有关部门应当支持将国家重点产业专利快速预审服务延伸至南沙，推动南沙联合港澳培育知识产权服务机构，建设粤港澳创新创业知识产权服务平台。
并列三项任务
-/
def check_c761efce7b55_13 : Rule := ⟨"省人民政府市场监督管理等有关部门", "支持将国家重点产业专利快速预审服务延伸至南沙", "推动南沙联合港澳培育知识产权服务机构", ["建设粤港澳创新创业知识产权服务平台"]⟩
theorem rule_c761efce7b55_13 (x : Record) :
    review check_c761efce7b55_13 x = .missing ↔ gap check_c761efce7b55_13 x :=
  missing_iff check_c761efce7b55_13 x
example : tests check_c761efce7b55_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十一条（节选）　省人民政府及其有关部门、广州市人民政府及其有关部门应当支持南沙推进产业链供应链的国际合作，促进南沙与港澳产业的深度融合。
并列两项任务
-/
def check_c761efce7b55_21 : Rule := ⟨"省人民政府及其有关部门、广州市人民政府及其有关部门", "支持南沙推进产业链供应链的国际合作", "促进南沙与港澳产业的深度融合", []⟩
theorem rule_c761efce7b55_21 (x : Record) :
    review check_c761efce7b55_21 x = .missing ↔ gap check_c761efce7b55_21 x :=
  missing_iff check_c761efce7b55_21 x
example : tests check_c761efce7b55_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十四条（节选）　流域管理机构和相关市、县人民政府水行政主管部门应当加强流域水资源信息管理，完善水情水质通报机制。
并列两项任务
-/
def check_7ddfa9096da2_24 : Rule := ⟨"流域管理机构和相关市、县人民政府水行政主管部门", "加强流域水资源信息管理", "完善水情水质通报机制", []⟩
theorem rule_7ddfa9096da2_24 (x : Record) :
    review check_7ddfa9096da2_24 x = .missing ↔ gap check_7ddfa9096da2_24 x :=
  missing_iff check_7ddfa9096da2_24 x
example : tests check_7ddfa9096da2_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第二十八条（节选）　省人民政府应当推进粤港澳大湾区中医药产业合作，支持成立粤港澳大湾区中医医疗联合体和中医医院集群，深化中医药科技创新合作，建立中医药人才协同培养机制；
并列四项任务
-/
def check_a5727a6fbf98_28 : Rule := ⟨"省人民政府", "推进粤港澳大湾区中医药产业合作", "支持成立粤港澳大湾区中医医疗联合体和中医医院集群", ["深化中医药科技创新合作", "建立中医药人才协同培养机制"]⟩
theorem rule_a5727a6fbf98_28 (x : Record) :
    review check_a5727a6fbf98_28 x = .missing ↔ gap check_a5727a6fbf98_28 x :=
  missing_iff check_a5727a6fbf98_28 x
example : tests check_a5727a6fbf98_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十四条（节选）　乡镇人民代表大会应当规范人事选举工作程序，加强对被选举的国家工作人员的监督。
并列两项任务
-/
def check_771f7932214d_14 : Rule := ⟨"乡镇人民代表大会", "规范人事选举工作程序", "加强对被选举的国家工作人员的监督", []⟩
theorem rule_771f7932214d_14 (x : Record) :
    review check_771f7932214d_14 x = .missing ↔ gap check_771f7932214d_14 x :=
  missing_iff check_771f7932214d_14 x
example : tests check_771f7932214d_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十一条（节选）　省和地级以上市人民政府应当提高艰苦岗位和基层人才保障水平，引导人才向粤东粤西粤北地区、艰苦岗位和基层流动。
并列两项任务
-/
def check_e065a9c9c60c_31 : Rule := ⟨"省和地级以上市人民政府", "提高艰苦岗位和基层人才保障水平", "引导人才向粤东粤西粤北地区、艰苦岗位和基层流动", []⟩
theorem rule_e065a9c9c60c_31 (x : Record) :
    review check_e065a9c9c60c_31 x = .missing ↔ gap check_e065a9c9c60c_31 x :=
  missing_iff check_e065a9c9c60c_31 x
example : tests check_e065a9c9c60c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十六条（节选）　产业承接地地级以上市、县级人民政府及有关部门应当发展壮大主导产业，支持、引导龙头企业带动关联产业向产业承接地有序转移，吸引上下游配套企业集聚，推动产业集群化发展。
并列四项任务
-/
def check_267877168b3a_16 : Rule := ⟨"产业承接地地级以上市、县级人民政府及有关部门", "发展壮大主导产业", "支持、引导龙头企业带动关联产业向产业承接地有序转移", ["吸引上下游配套企业集聚", "推动产业集群化发展"]⟩
theorem rule_267877168b3a_16 (x : Record) :
    review check_267877168b3a_16 x = .missing ↔ gap check_267877168b3a_16 x :=
  missing_iff check_267877168b3a_16 x
example : tests check_267877168b3a_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十八条（节选）　产业承接地地级以上市、县级人民政府及有关部门应当加强数字经济产业承接能力，加快推动数字技术和实体经济深度融合，促进产业数字化、网络化、智能化。
并列三项任务
-/
def check_267877168b3a_18 : Rule := ⟨"产业承接地地级以上市、县级人民政府及有关部门", "加强数字经济产业承接能力", "加快推动数字技术和实体经济深度融合", ["促进产业数字化、网络化、智能化"]⟩
theorem rule_267877168b3a_18 (x : Record) :
    review check_267877168b3a_18 x = .missing ↔ gap check_267877168b3a_18 x :=
  missing_iff check_267877168b3a_18 x
example : tests check_267877168b3a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第七条（节选）　省人民政府及其交通运输等部门应当加强民族地区交通基础设施建设，统筹民族地区重大交通基础设施布局，完善交通网络；
并列三项任务
-/
def check_f9501bf9e19b_7 : Rule := ⟨"省人民政府及其交通运输等部门", "加强民族地区交通基础设施建设", "统筹民族地区重大交通基础设施布局", ["完善交通网络"]⟩
theorem rule_f9501bf9e19b_7 (x : Record) :
    review check_f9501bf9e19b_7 x = .missing ↔ gap check_f9501bf9e19b_7 x :=
  missing_iff check_f9501bf9e19b_7 x
example : tests check_f9501bf9e19b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第十三条（节选）　省和地级以上市人民政府及其部门应当支持民族地区产业转型升级，发展绿色经济，支持符合民族地区特点和生态环境要求的产业项目向民族地区优先布局，加大对特色产业的扶持力度；
并列四项任务
-/
def check_f9501bf9e19b_13 : Rule := ⟨"省和地级以上市人民政府及其部门", "支持民族地区产业转型升级", "发展绿色经济", ["支持符合民族地区特点和生态环境要求的产业项目向民族地区优先布局", "加大对特色产业的扶持力度"]⟩
theorem rule_f9501bf9e19b_13 (x : Record) :
    review check_f9501bf9e19b_13 x = .missing ↔ gap check_f9501bf9e19b_13 x :=
  missing_iff check_f9501bf9e19b_13 x
example : tests check_f9501bf9e19b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十五条（节选）　省和地级以上市人民政府及其教育等部门应当支持民族地区发展职业教育，加强特色专业建设；
并列两项任务
-/
def check_f9501bf9e19b_25 : Rule := ⟨"省和地级以上市人民政府及其教育等部门", "支持民族地区发展职业教育", "加强特色专业建设", []⟩
theorem rule_f9501bf9e19b_25 (x : Record) :
    review check_f9501bf9e19b_25 x = .missing ↔ gap check_f9501bf9e19b_25 x :=
  missing_iff check_f9501bf9e19b_25 x
example : tests check_f9501bf9e19b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十六条（节选）　县级以上人民政府及其人力资源社会保障等部门应当开展民族地区初高中未就业毕业生职业技术培训，加大对民族地区贫困户劳动力转移就业培训和贫困户子女技能培训帮扶力度，帮助贫困家庭成员就业；
并列三项任务
-/
def check_f9501bf9e19b_26 : Rule := ⟨"县级以上人民政府及其人力资源社会保障等部门", "开展民族地区初高中未就业毕业生职业技术培训", "加大对民族地区贫困户劳动力转移就业培训和贫困户子女技能培训帮扶力度", ["帮助贫困家庭成员就业"]⟩
theorem rule_f9501bf9e19b_26 (x : Record) :
    review check_f9501bf9e19b_26 x = .missing ↔ gap check_f9501bf9e19b_26 x :=
  missing_iff check_f9501bf9e19b_26 x
example : tests check_f9501bf9e19b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第四十条（节选）　省和地级以上市人民政府及其部门应当指导、帮助民族地区拓宽融资渠道，支持民族地区发展农村普惠金融；
并列两项任务
-/
def check_f9501bf9e19b_40 : Rule := ⟨"省和地级以上市人民政府及其部门", "指导、帮助民族地区拓宽融资渠道", "支持民族地区发展农村普惠金融", []⟩
theorem rule_f9501bf9e19b_40 (x : Record) :
    review check_f9501bf9e19b_40 x = .missing ↔ gap check_f9501bf9e19b_40 x :=
  missing_iff check_f9501bf9e19b_40 x
example : tests check_f9501bf9e19b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第四十二条（节选）　省人民政府及其有关部门应当支持民族地区融入粤港澳大湾区建设，建设跨区域合作平台；
并列两项任务
-/
def check_f9501bf9e19b_42 : Rule := ⟨"省人民政府及其有关部门", "支持民族地区融入粤港澳大湾区建设", "建设跨区域合作平台", []⟩
theorem rule_f9501bf9e19b_42 (x : Record) :
    review check_f9501bf9e19b_42 x = .missing ↔ gap check_f9501bf9e19b_42 x :=
  missing_iff check_f9501bf9e19b_42 x
example : tests check_f9501bf9e19b_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第七条（节选）　省人民政府自然资源主管部门应当完善海洋经济指标体系和运行监测评估体系，健全海洋经济统计调查制度、海洋生产总值核算制度，完善相关成果的管理、发布、共享机制。
并列三项任务
-/
def check_16d08a6506ba_7 : Rule := ⟨"省人民政府自然资源主管部门", "完善海洋经济指标体系和运行监测评估体系", "健全海洋经济统计调查制度、海洋生产总值核算制度", ["完善相关成果的管理、发布、共享机制"]⟩
theorem rule_16d08a6506ba_7 (x : Record) :
    review check_16d08a6506ba_7 x = .missing ↔ gap check_16d08a6506ba_7 x :=
  missing_iff check_16d08a6506ba_7 x
example : tests check_16d08a6506ba_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十三条（节选）　省、地级以上市人民政府工业和信息化、发展改革、科技等有关主管部门应当引导支持电子信息企业向海洋领域拓展，提升高端海洋电子装备的研发能力，加快物联网、大数据、人工智能等技术在海洋领域的融合应用。
并列三项任务
-/
def check_16d08a6506ba_13 : Rule := ⟨"省、地级以上市人民政府工业和信息化、发展改革、科技等有关主管部门", "引导支持电子信息企业向海洋领域拓展", "提升高端海洋电子装备的研发能力", ["加快物联网、大数据、人工智能等技术在海洋领域的融合应用"]⟩
theorem rule_16d08a6506ba_13 (x : Record) :
    review check_16d08a6506ba_13 x = .missing ↔ gap check_16d08a6506ba_13 x :=
  missing_iff check_16d08a6506ba_13 x
example : tests check_16d08a6506ba_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十六条（节选）　省、沿海地级以上市人民政府能源主管部门应当推动深远海海上风电技术创新和示范应用，探索漂浮式海上风电项目开发建设，鼓励海上风电向深远海拓展。
并列三项任务
-/
def check_16d08a6506ba_16 : Rule := ⟨"省、沿海地级以上市人民政府能源主管部门", "推动深远海海上风电技术创新和示范应用", "探索漂浮式海上风电项目开发建设", ["鼓励海上风电向深远海拓展"]⟩
theorem rule_16d08a6506ba_16 (x : Record) :
    review check_16d08a6506ba_16 x = .missing ↔ gap check_16d08a6506ba_16 x :=
  missing_iff check_16d08a6506ba_16 x
example : tests check_16d08a6506ba_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十七条（节选）　省、地级以上市人民政府海洋经济、工业和信息化、自然资源、能源等有关主管部门应当推动天然气水合物等勘查开采产业化发展，组织研究天然气水合物开采关键技术，推进开采装备的研发、制造。
并列三项任务
-/
def check_16d08a6506ba_17 : Rule := ⟨"省、地级以上市人民政府海洋经济、工业和信息化、自然资源、能源等有关主管部门", "推动天然气水合物等勘查开采产业化发展", "组织研究天然气水合物开采关键技术", ["推进开采装备的研发、制造"]⟩
theorem rule_16d08a6506ba_17 (x : Record) :
    review check_16d08a6506ba_17 x = .missing ↔ gap check_16d08a6506ba_17 x :=
  missing_iff check_16d08a6506ba_17 x
example : tests check_16d08a6506ba_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二十一条（节选）　省、地级以上市人民政府能源等有关主管部门应当加大海洋油气资源勘探开发力度，推进液化天然气等接收及储气设施、配套码头和配套外输管道建设，保障油气供应安全。
并列三项任务
-/
def check_16d08a6506ba_21 : Rule := ⟨"省、地级以上市人民政府能源等有关主管部门", "加大海洋油气资源勘探开发力度", "推进液化天然气等接收及储气设施、配套码头和配套外输管道建设", ["保障油气供应安全"]⟩
theorem rule_16d08a6506ba_21 (x : Record) :
    review check_16d08a6506ba_21 x = .missing ↔ gap check_16d08a6506ba_21 x :=
  missing_iff check_16d08a6506ba_21 x
example : tests check_16d08a6506ba_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二十二条（节选）　省、地级以上市人民政府发展改革、工业和信息化部门应当优化海洋化工产业布局，支持沿海产业带化工园区建设，推动海洋化工产业结构优化和产业链延伸，鼓励发展高端精细化工产品。
并列四项任务
-/
def check_16d08a6506ba_22 : Rule := ⟨"省、地级以上市人民政府发展改革、工业和信息化部门", "优化海洋化工产业布局", "支持沿海产业带化工园区建设", ["推动海洋化工产业结构优化和产业链延伸", "鼓励发展高端精细化工产品"]⟩
theorem rule_16d08a6506ba_22 (x : Record) :
    review check_16d08a6506ba_22 x = .missing ↔ gap check_16d08a6506ba_22 x :=
  missing_iff check_16d08a6506ba_22 x
example : tests check_16d08a6506ba_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二十三条（节选）　省、地级以上市人民政府工业和信息化、交通运输、能源等有关主管部门应当推动海洋船舶工业智能化、绿色化、集成化发展，开展清洁能源和新能源动力船舶示范应用，提升高技术、高附加值船舶和核心配套设备制造能力，推进散货船、油船、集装箱船优化升级，支持邮轮、游艇设计研发。
并列五项任务
-/
def check_16d08a6506ba_23 : Rule := ⟨"省、地级以上市人民政府工业和信息化、交通运输、能源等有关主管部门", "推动海洋船舶工业智能化、绿色化、集成化发展", "开展清洁能源和新能源动力船舶示范应用", ["提升高技术、高附加值船舶和核心配套设备制造能力", "推进散货船、油船、集装箱船优化升级", "支持邮轮、游艇设计研发"]⟩
theorem rule_16d08a6506ba_23 (x : Record) :
    review check_16d08a6506ba_23 x = .missing ↔ gap check_16d08a6506ba_23 x :=
  missing_iff check_16d08a6506ba_23 x
example : tests check_16d08a6506ba_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二十四条（节选）　省、地级以上市人民政府发展改革、交通运输等有关主管部门应当完善海洋交通运输网络和多式联运通道，加强港航基础设施建设，推进老旧港口升级改造，支持建设智慧港口，提升海洋交通运输能力。
并列五项任务
-/
def check_16d08a6506ba_24 : Rule := ⟨"省、地级以上市人民政府发展改革、交通运输等有关主管部门", "完善海洋交通运输网络和多式联运通道", "加强港航基础设施建设", ["推进老旧港口升级改造", "支持建设智慧港口", "提升海洋交通运输能力"]⟩
theorem rule_16d08a6506ba_24 (x : Record) :
    review check_16d08a6506ba_24 x = .missing ↔ gap check_16d08a6506ba_24 x :=
  missing_iff check_16d08a6506ba_24 x
example : tests check_16d08a6506ba_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三十五条（节选）　沿海县级以上人民政府及生态环境、林业、自然资源、渔业等有关主管部门应当加强海洋生态环境整体保护，加强涉海自然保护地和各类生态廊道建设，推进红树林、珊瑚礁、海藻场、海草床、滨海湿地、海岛、海湾、入海河口、重要渔业水域等典型海洋生态类型的系统保护。
并列三项任务
-/
def check_16d08a6506ba_35 : Rule := ⟨"沿海县级以上人民政府及生态环境、林业、自然资源、渔业等有关主管部门", "加强海洋生态环境整体保护", "加强涉海自然保护地和各类生态廊道建设", ["推进红树林、珊瑚礁、海藻场、海草床、滨海湿地、海岛、海湾、入海河口、重要渔业水域等典型海洋生态类型的系统保护"]⟩
theorem rule_16d08a6506ba_35 (x : Record) :
    review check_16d08a6506ba_35 x = .missing ↔ gap check_16d08a6506ba_35 x :=
  missing_iff check_16d08a6506ba_35 x
example : tests check_16d08a6506ba_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三十六条（节选）　沿海县级以上人民政府应当完善海岸线整治修复资金投入机制，开展海岸线整治修复，推进美丽岸线建设。
并列三项任务
-/
def check_16d08a6506ba_36 : Rule := ⟨"沿海县级以上人民政府", "完善海岸线整治修复资金投入机制", "开展海岸线整治修复", ["推进美丽岸线建设"]⟩
theorem rule_16d08a6506ba_36 (x : Record) :
    review check_16d08a6506ba_36 x = .missing ↔ gap check_16d08a6506ba_36 x :=
  missing_iff check_16d08a6506ba_36 x
example : tests check_16d08a6506ba_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第四十七条（节选）　省人民政府海洋经济、工业和信息化、自然资源、生态环境、渔业、市场监管等有关主管部门应当组织开展海洋经济领域标准体系建设，支持涉海企业、行业协会等参与海洋经济领域国家标准、行业标准、地方标准、团体标准的制定。
并列两项任务
-/
def check_16d08a6506ba_47 : Rule := ⟨"省人民政府海洋经济、工业和信息化、自然资源、生态环境、渔业、市场监管等有关主管部门", "组织开展海洋经济领域标准体系建设", "支持涉海企业、行业协会等参与海洋经济领域国家标准、行业标准、地方标准、团体标准的制定", []⟩
theorem rule_16d08a6506ba_47 (x : Record) :
    review check_16d08a6506ba_47 x = .missing ↔ gap check_16d08a6506ba_47 x :=
  missing_iff check_16d08a6506ba_47 x
example : tests check_16d08a6506ba_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第九条（节选）　省和内地九市教育、人力资源社会保障部门应当制定完善职业教育、技能培训等政策，支持港澳青年提升职业发展能力。
并列两项任务
-/
def check_7f7d8a5744a6_9 : Rule := ⟨"省和内地九市教育、人力资源社会保障部门", "制定完善职业教育、技能培训等政策", "支持港澳青年提升职业发展能力", []⟩
theorem rule_7f7d8a5744a6_9 (x : Record) :
    review check_7f7d8a5744a6_9 x = .missing ↔ gap check_7f7d8a5744a6_9 x :=
  missing_iff check_7f7d8a5744a6_9 x
example : tests check_7f7d8a5744a6_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十八条（节选）　科学技术等主管部门应当建立健全科技中介服务管理规范，加强对中介服务机构的监督管理。
并列两项任务
-/
def check_2f3252d08cc9_28 : Rule := ⟨"科学技术等主管部门", "建立健全科技中介服务管理规范", "加强对中介服务机构的监督管理", []⟩
theorem rule_2f3252d08cc9_28 (x : Record) :
    review check_2f3252d08cc9_28 x = .missing ↔ gap check_2f3252d08cc9_28 x :=
  missing_iff check_2f3252d08cc9_28 x
example : tests check_2f3252d08cc9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十条（节选）　省人民政府科学技术主管部门应当建立科技企业孵化机构运营评价体系，引导和鼓励各类科技企业孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发与管理咨询等服务。
并列两项任务
-/
def check_2f3252d08cc9_30 : Rule := ⟨"省人民政府科学技术主管部门", "建立科技企业孵化机构运营评价体系", "引导和鼓励各类科技企业孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发与管理咨询等服务", []⟩
theorem rule_2f3252d08cc9_30 (x : Record) :
    review check_2f3252d08cc9_30 x = .missing ↔ gap check_2f3252d08cc9_30 x :=
  missing_iff check_2f3252d08cc9_30 x
example : tests check_2f3252d08cc9_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十三条（节选）　省人民政府交通运输主管部门应当统筹制定本省不同层次轨道交通协同运营服务标准，推动不同层次轨道交通运营服务的协调融合。
并列两项任务
-/
def check_aa3c24ee55fb_13 : Rule := ⟨"省人民政府交通运输主管部门", "统筹制定本省不同层次轨道交通协同运营服务标准", "推动不同层次轨道交通运营服务的协调融合", []⟩
theorem rule_aa3c24ee55fb_13 (x : Record) :
    review check_aa3c24ee55fb_13 x = .missing ↔ gap check_aa3c24ee55fb_13 x :=
  missing_iff check_aa3c24ee55fb_13 x
example : tests check_aa3c24ee55fb_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二十条（节选）　省人民政府交通运输等有关部门应当统筹推进本省不同地区、不同层次轨道交通的票务互通，推动实现乘客一站购票、一票通行，提高便捷支付能力。
并列三项任务
-/
def check_aa3c24ee55fb_20 : Rule := ⟨"省人民政府交通运输等有关部门", "统筹推进本省不同地区、不同层次轨道交通的票务互通", "推动实现乘客一站购票、一票通行", ["提高便捷支付能力"]⟩
theorem rule_aa3c24ee55fb_20 (x : Record) :
    review check_aa3c24ee55fb_20 x = .missing ↔ gap check_aa3c24ee55fb_20 x :=
  missing_iff check_aa3c24ee55fb_20 x
example : tests check_aa3c24ee55fb_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二十五条（节选）　省人民政府交通运输主管部门应当组织建立轨道交通信息监管平台，推动与轨道交通运营单位的数据对接和信息共享。
并列两项任务
-/
def check_aa3c24ee55fb_25 : Rule := ⟨"省人民政府交通运输主管部门", "组织建立轨道交通信息监管平台", "推动与轨道交通运营单位的数据对接和信息共享", []⟩
theorem rule_aa3c24ee55fb_25 (x : Record) :
    review check_aa3c24ee55fb_25 x = .missing ↔ gap check_aa3c24ee55fb_25 x :=
  missing_iff check_aa3c24ee55fb_25 x
example : tests check_aa3c24ee55fb_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文节选
第二条（节选）　省人民政府应当加强对促进粤港澳大湾区消费者权益保护协作的指导，组织、协调、督促市场监督管理部门和其他有关行政部门加强跨区域消费环境建设，完善标准规范，支持省消费者委员会加强与香港特别行政区消费者委员会、澳门特别行政区政府消费者委员会的合作，推动粤港澳大湾区消费者权益保护规则衔接、机制对接。
并列五项任务
-/
def check_d5a8fe351d7d_2 : Rule := ⟨"省人民政府", "加强对促进粤港澳大湾区消费者权益保护协作的指导", "组织、协调、督促市场监督管理部门和其他有关行政部门加强跨区域消费环境建设", ["完善标准规范", "支持省消费者委员会加强与香港特别行政区消费者委员会、澳门特别行政区政府消费者委员会的合作", "推动粤港澳大湾区消费者权益保护规则衔接、机制对接"]⟩
theorem rule_d5a8fe351d7d_2 (x : Record) :
    review check_d5a8fe351d7d_2 x = .missing ↔ gap check_d5a8fe351d7d_2 x :=
  missing_iff check_d5a8fe351d7d_2 x
example : tests check_d5a8fe351d7d_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第三十三条（节选）　省人民政府应当健全区域合作机制，支持革命老区融入粤港澳大湾区建设，建设跨区域合作平台，发挥比较优势，推进区域协调发展；
并列五项任务
-/
def check_559d4d0ca74f_33 : Rule := ⟨"省人民政府", "健全区域合作机制", "支持革命老区融入粤港澳大湾区建设", ["建设跨区域合作平台", "发挥比较优势", "推进区域协调发展"]⟩
theorem rule_559d4d0ca74f_33 (x : Record) :
    review check_559d4d0ca74f_33 x = .missing ↔ gap check_559d4d0ca74f_33 x :=
  missing_iff check_559d4d0ca74f_33 x
example : tests check_559d4d0ca74f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第十六条（节选）　国家机关、社会团体、企业事业组织应当制定职工健身工作计划，提供场地、设施、经费等必要条件，组织开展工间（前）操和其他体育健身活动。
并列三项任务
-/
def check_38b348623363_16 : Rule := ⟨"国家机关、社会团体、企业事业组织", "制定职工健身工作计划", "提供场地、设施、经费等必要条件", ["组织开展工间（前）操和其他体育健身活动"]⟩
theorem rule_38b348623363_16 (x : Record) :
    review check_38b348623363_16 x = .missing ↔ gap check_38b348623363_16 x :=
  missing_iff check_38b348623363_16 x
example : tests check_38b348623363_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第二十五条（节选）　文化、教育、体育等有关主管部门应当推动公共文化服务与学校教育相结合，支持学校开展校园文化体育活动，加强对学生思想道德、文艺体育素质的培养。
并列三项任务
-/
def check_984b277318d8_25 : Rule := ⟨"文化、教育、体育等有关主管部门", "推动公共文化服务与学校教育相结合", "支持学校开展校园文化体育活动", ["加强对学生思想道德、文艺体育素质的培养"]⟩
theorem rule_984b277318d8_25 (x : Record) :
    review check_984b277318d8_25 x = .missing ↔ gap check_984b277318d8_25 x :=
  missing_iff check_984b277318d8_25 x
example : tests check_984b277318d8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十三条（节选）　农村公路建设项目的建设、施工和监理单位应当明确安全和质量管理责任，落实安全和质量保证措施。
并列两项任务
-/
def check_03304b9e1c24_23 : Rule := ⟨"农村公路建设项目的建设、施工和监理单位", "明确安全和质量管理责任", "落实安全和质量保证措施", []⟩
theorem rule_03304b9e1c24_23 (x : Record) :
    review check_03304b9e1c24_23 x = .missing ↔ gap check_03304b9e1c24_23 x :=
  missing_iff check_03304b9e1c24_23 x
example : tests check_03304b9e1c24_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十二条（节选）　县级人民政府交通运输主管部门、乡镇人民政府应当建立桥梁养护工程师制度，定期组织桥梁安全检查、检测，加强危桥动态监控，落实危桥改造工作。
并列四项任务
-/
def check_03304b9e1c24_32 : Rule := ⟨"县级人民政府交通运输主管部门、乡镇人民政府", "建立桥梁养护工程师制度", "定期组织桥梁安全检查、检测", ["加强危桥动态监控", "落实危桥改造工作"]⟩
theorem rule_03304b9e1c24_32 (x : Record) :
    review check_03304b9e1c24_32 x = .missing ↔ gap check_03304b9e1c24_32 x :=
  missing_iff check_03304b9e1c24_32 x
example : tests check_03304b9e1c24_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第二十一条（节选）　省、地级以上市人民政府工业和信息化主管部门应当建立健全制造业企业梯度培育机制，支持链主企业、单项冠军企业、专精特新企业、创新型中小企业等制造业企业发展。
并列两项任务
-/
def check_6c2d48c4bdde_21 : Rule := ⟨"省、地级以上市人民政府工业和信息化主管部门", "建立健全制造业企业梯度培育机制", "支持链主企业、单项冠军企业、专精特新企业、创新型中小企业等制造业企业发展", []⟩
theorem rule_6c2d48c4bdde_21 (x : Record) :
    review check_6c2d48c4bdde_21 x = .missing ↔ gap check_6c2d48c4bdde_21 x :=
  missing_iff check_6c2d48c4bdde_21 x
example : tests check_6c2d48c4bdde_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第七条（节选）　用人单位、劳务派遣用工单位应当遵守劳动保障法律、法规和规章，完善劳动用工管理，接受和配合劳动保障监察。
并列三项任务
-/
def check_65bb8addd3c0_7 : Rule := ⟨"用人单位、劳务派遣用工单位", "遵守劳动保障法律、法规和规章", "完善劳动用工管理", ["接受和配合劳动保障监察"]⟩
theorem rule_65bb8addd3c0_7 (x : Record) :
    review check_65bb8addd3c0_7 x = .missing ↔ gap check_65bb8addd3c0_7 x :=
  missing_iff check_65bb8addd3c0_7 x
example : tests check_65bb8addd3c0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三十七条（节选）　人民政府、监察委员会、人民法院和人民检察院应当建立内部督查制度，加强对代表建议、批评和意见办理工作的协调和督促。
并列两项任务
-/
def check_80a74871a5b7_37 : Rule := ⟨"人民政府、监察委员会、人民法院和人民检察院", "建立内部督查制度", "加强对代表建议、批评和意见办理工作的协调和督促", []⟩
theorem rule_80a74871a5b7_37 (x : Record) :
    review check_80a74871a5b7_37 x = .missing ↔ gap check_80a74871a5b7_37 x :=
  missing_iff check_80a74871a5b7_37 x
example : tests check_80a74871a5b7_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第四条（节选）　人大常委会应当建立和完善讨论、决定重大事项的议题协调、工作程序、实施监督等机制，提高讨论、决定重大事项的科学化民主化法治化水平。
并列两项任务
-/
def check_5feec32a7dcd_4 : Rule := ⟨"人大常委会", "建立和完善讨论、决定重大事项的议题协调、工作程序、实施监督等机制", "提高讨论、决定重大事项的科学化民主化法治化水平", []⟩
theorem rule_5feec32a7dcd_4 (x : Record) :
    review check_5feec32a7dcd_4 x = .missing ↔ gap check_5feec32a7dcd_4 x :=
  missing_iff check_5feec32a7dcd_4 x
example : tests check_5feec32a7dcd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第十六条（节选）　县级人民政府应当制定补充耕地项目后期管护实施方案，明确后期种植管护职责、措施、标准、期限等要求，落实乡镇村以及土地承包经营者的责任。
并列三项任务
-/
def check_1495b88b4382_16 : Rule := ⟨"县级人民政府", "制定补充耕地项目后期管护实施方案", "明确后期种植管护职责、措施、标准、期限等要求", ["落实乡镇村以及土地承包经营者的责任"]⟩
theorem rule_1495b88b4382_16 (x : Record) :
    review check_1495b88b4382_16 x = .missing ↔ gap check_1495b88b4382_16 x :=
  missing_iff check_1495b88b4382_16 x
example : tests check_1495b88b4382_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第六十条（节选）　省人民政府、地级以上市人民政府和可能发生重污染天气的县级人民政府应当制定重污染天气应对预案，建立排污单位管控清单，采取相应应急减排措施。
并列三项任务
-/
def check_2365ca7868c5_60 : Rule := ⟨"省人民政府、地级以上市人民政府和可能发生重污染天气的县级人民政府", "制定重污染天气应对预案", "建立排污单位管控清单", ["采取相应应急减排措施"]⟩
theorem rule_2365ca7868c5_60 (x : Record) :
    review check_2365ca7868c5_60 x = .missing ↔ gap check_2365ca7868c5_60 x :=
  missing_iff check_2365ca7868c5_60 x
example : tests check_2365ca7868c5_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第十二条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全家庭暴力典型案例收集、整理和发布机制，开展以案释法和警示教育活动。
并列两项任务
-/
def check_ba712d508c39_12 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "建立健全家庭暴力典型案例收集、整理和发布机制", "开展以案释法和警示教育活动", []⟩
theorem rule_ba712d508c39_12 (x : Record) :
    review check_ba712d508c39_12 x = .missing ↔ gap check_ba712d508c39_12 x :=
  missing_iff check_ba712d508c39_12 x
example : tests check_ba712d508c39_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二十九条（节选）　餐饮、娱乐、宾馆等服务性企业应当采取环保提示、房费优惠等措施，鼓励消费者减少使用一次性餐具、一次性卫浴用具等一次性消费品。
并列两项任务
-/
def check_c16cb11b4deb_29 : Rule := ⟨"餐饮、娱乐、宾馆等服务性企业", "采取环保提示、房费优惠等措施", "鼓励消费者减少使用一次性餐具、一次性卫浴用具等一次性消费品", []⟩
theorem rule_c16cb11b4deb_29 (x : Record) :
    review check_c16cb11b4deb_29 x = .missing ↔ gap check_c16cb11b4deb_29 x :=
  missing_iff check_c16cb11b4deb_29 x
example : tests check_c16cb11b4deb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第九条（节选）　残疾人的亲属、监护人应当帮助残疾人实现医疗救治、康复训练、教育培训、劳动就业、参与社会生活的权利，鼓励和帮助残疾人增强自立能力。
并列两项任务
-/
def check_effc2d126e0f_9 : Rule := ⟨"残疾人的亲属、监护人", "帮助残疾人实现医疗救治、康复训练、教育培训、劳动就业、参与社会生活的权利", "鼓励和帮助残疾人增强自立能力", []⟩
theorem rule_effc2d126e0f_9 (x : Record) :
    review check_effc2d126e0f_9 x = .missing ↔ gap check_effc2d126e0f_9 x :=
  missing_iff check_effc2d126e0f_9 x
example : tests check_effc2d126e0f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十六条（节选）　省、市人民政府及其有关部门应当帮助民族自治地方加强农业基础设施建设，推进农业结构调整和农业技术改造，发展生态农业和特色农业，加快农业产业化进程。
并列四项任务
-/
def check_20b9e05bf9b0_16 : Rule := ⟨"省、市人民政府及其有关部门", "帮助民族自治地方加强农业基础设施建设", "推进农业结构调整和农业技术改造", ["发展生态农业和特色农业", "加快农业产业化进程"]⟩
theorem rule_20b9e05bf9b0_16 (x : Record) :
    review check_20b9e05bf9b0_16 x = .missing ↔ gap check_20b9e05bf9b0_16 x :=
  missing_iff check_20b9e05bf9b0_16 x
example : tests check_20b9e05bf9b0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十七条（节选）　省、市人民政府及其有关部门应当加大民族自治地方林业建设的投入，帮助民族自治地方加快林种结构调整，发展多种经营。
并列三项任务
-/
def check_20b9e05bf9b0_17 : Rule := ⟨"省、市人民政府及其有关部门", "加大民族自治地方林业建设的投入", "帮助民族自治地方加快林种结构调整", ["发展多种经营"]⟩
theorem rule_20b9e05bf9b0_17 (x : Record) :
    review check_20b9e05bf9b0_17 x = .missing ↔ gap check_20b9e05bf9b0_17 x :=
  missing_iff check_20b9e05bf9b0_17 x
example : tests check_20b9e05bf9b0_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十九条（节选）　省、市人民政府及其有关部门应当加强对民族自治地方旅游资源开发工作的指导，帮助民族自治地方发展民族风情和自然风光等特色旅游事业，促进民族自治地方旅游业发展。
并列三项任务
-/
def check_20b9e05bf9b0_19 : Rule := ⟨"省、市人民政府及其有关部门", "加强对民族自治地方旅游资源开发工作的指导", "帮助民族自治地方发展民族风情和自然风光等特色旅游事业", ["促进民族自治地方旅游业发展"]⟩
theorem rule_20b9e05bf9b0_19 (x : Record) :
    review check_20b9e05bf9b0_19 x = .missing ↔ gap check_20b9e05bf9b0_19 x :=
  missing_iff check_20b9e05bf9b0_19 x
example : tests check_20b9e05bf9b0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十一条（节选）　省、市人民政府及其有关部门应当帮助民族自治地方加强师资培养，提高民族自治地方教师的福利和生活待遇，鼓励优秀教师和高等学校毕业生到民族自治地方任教，提高当地教育水平。
并列四项任务
-/
def check_20b9e05bf9b0_21 : Rule := ⟨"省、市人民政府及其有关部门", "帮助民族自治地方加强师资培养", "提高民族自治地方教师的福利和生活待遇", ["鼓励优秀教师和高等学校毕业生到民族自治地方任教", "提高当地教育水平"]⟩
theorem rule_20b9e05bf9b0_21 (x : Record) :
    review check_20b9e05bf9b0_21 x = .missing ↔ gap check_20b9e05bf9b0_21 x :=
  missing_iff check_20b9e05bf9b0_21 x
example : tests check_20b9e05bf9b0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十九条（节选）　省、市国家机关应当加强对少数民族和民族自治地方干部的培养，建立和完善民族自治地方与省、市国家机关以及经济发达地区干部交流制度。
并列两项任务
-/
def check_20b9e05bf9b0_29 : Rule := ⟨"省、市国家机关", "加强对少数民族和民族自治地方干部的培养", "建立和完善民族自治地方与省、市国家机关以及经济发达地区干部交流制度", []⟩
theorem rule_20b9e05bf9b0_29 (x : Record) :
    review check_20b9e05bf9b0_29 x = .missing ↔ gap check_20b9e05bf9b0_29 x :=
  missing_iff check_20b9e05bf9b0_29 x
example : tests check_20b9e05bf9b0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第三十条（节选）　省、市国家机关应当鼓励各类专业人才到民族自治地方工作，组织其他地区的教育、工程技术、医疗卫生等专业人员到民族自治地方定期对口支援工作，选派民族自治地方的教育、医疗卫生工作人员到发达地区进行培训。
并列三项任务
-/
def check_20b9e05bf9b0_30 : Rule := ⟨"省、市国家机关", "鼓励各类专业人才到民族自治地方工作", "组织其他地区的教育、工程技术、医疗卫生等专业人员到民族自治地方定期对口支援工作", ["选派民族自治地方的教育、医疗卫生工作人员到发达地区进行培训"]⟩
theorem rule_20b9e05bf9b0_30 (x : Record) :
    review check_20b9e05bf9b0_30 x = .missing ↔ gap check_20b9e05bf9b0_30 x :=
  missing_iff check_20b9e05bf9b0_30 x
example : tests check_20b9e05bf9b0_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第三十九条（节选）　城市排水主管部门应当制定城市排涝应急预案，保障防洪排涝安全。
并列两项任务
-/
def check_f60d1610963a_39 : Rule := ⟨"城市排水主管部门", "制定城市排涝应急预案", "保障防洪排涝安全", []⟩
theorem rule_f60d1610963a_39 (x : Record) :
    review check_f60d1610963a_39 x = .missing ↔ gap check_f60d1610963a_39 x :=
  missing_iff check_f60d1610963a_39 x
example : tests check_f60d1610963a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十七条（节选）　消防救援机构和应急管理、住房城乡建设、公安、市场监督管理等有关部门应当建立执法协作机制，加强在消防监督检查、消防设计审查验收、消防行政处罚、火灾隐患排查治理、火灾事故调查、消防信息化建设等方面的联合执法和信息共享。
并列两项任务
-/
def check_376e2d9f083a_37 : Rule := ⟨"消防救援机构和应急管理、住房城乡建设、公安、市场监督管理等有关部门", "建立执法协作机制", "加强在消防监督检查、消防设计审查验收、消防行政处罚、火灾隐患排查治理、火灾事故调查、消防信息化建设等方面的联合执法和信息共享", []⟩
theorem rule_376e2d9f083a_37 (x : Record) :
    review check_376e2d9f083a_37 x = .missing ↔ gap check_376e2d9f083a_37 x :=
  missing_iff check_376e2d9f083a_37 x
example : tests check_376e2d9f083a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第二十三条（节选）　省人民政府、珠江三角洲地区各级人民政府应当建立专项资金，支持人才的培养与引进、科学技术的研究开发、技术成果产业化、技术和产品的示范与推广工作。
并列两项任务
-/
def check_7ac62ae1d96d_23 : Rule := ⟨"省人民政府、珠江三角洲地区各级人民政府", "建立专项资金", "支持人才的培养与引进、科学技术的研究开发、技术成果产业化、技术和产品的示范与推广工作", []⟩
theorem rule_7ac62ae1d96d_23 (x : Record) :
    review check_7ac62ae1d96d_23 x = .missing ↔ gap check_7ac62ae1d96d_23 x :=
  missing_iff check_7ac62ae1d96d_23 x
example : tests check_7ac62ae1d96d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十四条（节选）　县级以上人民政府教育行政部门应当指导、督促中小学校、幼儿园加强学校家长学校建设，开展家庭教育指导服务工作；
并列两项任务
-/
def check_b7f049e921a7_24 : Rule := ⟨"县级以上人民政府教育行政部门", "指导、督促中小学校、幼儿园加强学校家长学校建设", "开展家庭教育指导服务工作", []⟩
theorem rule_b7f049e921a7_24 (x : Record) :
    review check_b7f049e921a7_24 x = .missing ↔ gap check_b7f049e921a7_24 x :=
  missing_iff check_b7f049e921a7_24 x
example : tests check_b7f049e921a7_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第五十六条（节选）　县级以上人民政府应当建立统一的风险预警和协调处置机制，加强监管部门之间风险信息交换共享；
并列两项任务
-/
def check_4dc9ee201108_56 : Rule := ⟨"县级以上人民政府", "建立统一的风险预警和协调处置机制", "加强监管部门之间风险信息交换共享", []⟩
theorem rule_4dc9ee201108_56 (x : Record) :
    review check_4dc9ee201108_56 x = .missing ↔ gap check_4dc9ee201108_56 x :=
  missing_iff check_4dc9ee201108_56 x
example : tests check_4dc9ee201108_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十一条（节选）　省人民政府建设、交通、水利等行政主管部门应当加强工程建设标准设计管理，组织制定省级工程建设标准设计，促进工程建设设计标准化、规范化。
并列三项任务
-/
def check_7dc95508f848_21 : Rule := ⟨"省人民政府建设、交通、水利等行政主管部门", "加强工程建设标准设计管理", "组织制定省级工程建设标准设计", ["促进工程建设设计标准化、规范化"]⟩
theorem rule_7dc95508f848_21 (x : Record) :
    review check_7dc95508f848_21 x = .missing ↔ gap check_7dc95508f848_21 x :=
  missing_iff check_7dc95508f848_21 x
example : tests check_7dc95508f848_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十五条（节选）　邮政管理机构和发展改革、科技等部门应当制定和完善相关政策，提升快递包装标准化、循环化、减量化、无害化水平，加快推进快递包装绿色转型。
并列三项任务
-/
def check_cddbaa8c4725_35 : Rule := ⟨"邮政管理机构和发展改革、科技等部门", "制定和完善相关政策", "提升快递包装标准化、循环化、减量化、无害化水平", ["加快推进快递包装绿色转型"]⟩
theorem rule_cddbaa8c4725_35 (x : Record) :
    review check_cddbaa8c4725_35 x = .missing ↔ gap check_cddbaa8c4725_35 x :=
  missing_iff check_cddbaa8c4725_35 x
example : tests check_cddbaa8c4725_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第十六条（节选）　省、地级以上市人民政府应当开展高技能人才培育，制定实施高技能领军人才培育计划，建立高技能领军人才培育信息库，支持高技能领军人才参与科研项目，组织技能研修、同业交流、名师带徒、赴境外培训等活动，提高高技能领军人才的综合素质、技能水平和实践创新能力。
并列六项任务
-/
def check_eeaad685b987_16 : Rule := ⟨"省、地级以上市人民政府", "开展高技能人才培育", "制定实施高技能领军人才培育计划", ["建立高技能领军人才培育信息库", "支持高技能领军人才参与科研项目", "组织技能研修、同业交流、名师带徒、赴境外培训等活动", "提高高技能领军人才的综合素质、技能水平和实践创新能力"]⟩
theorem rule_eeaad685b987_16 (x : Record) :
    review check_eeaad685b987_16 x = .missing ↔ gap check_eeaad685b987_16 x :=
  missing_iff check_eeaad685b987_16 x
example : tests check_eeaad685b987_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十一条（节选）　省人民政府及科技、工业和信息化等有关部门应当统筹规划软件产业发展，培育具有自主知识产权的软件产业，推进软件产品迭代、平台搭建、产业化应用、适配测试和开源开放，拓展用户市场，构建安全可控、共建共享的软件产业生态。
并列五项任务
-/
def check_d52d99da2583_11 : Rule := ⟨"省人民政府及科技、工业和信息化等有关部门", "统筹规划软件产业发展", "培育具有自主知识产权的软件产业", ["推进软件产品迭代、平台搭建、产业化应用、适配测试和开源开放", "拓展用户市场", "构建安全可控、共建共享的软件产业生态"]⟩
theorem rule_d52d99da2583_11 (x : Record) :
    review check_d52d99da2583_11 x = .missing ↔ gap check_d52d99da2583_11 x :=
  missing_iff check_d52d99da2583_11 x
example : tests check_d52d99da2583_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十二条（节选）　省人民政府及工业和信息化、通信管理等有关部门应当统筹规划新一代移动通信产业发展和应用创新，加强材料、制造工艺等领域前沿布局，构建集材料、芯片、基站、设备、终端、应用于一体的新一代移动通信产业链。
并列三项任务
-/
def check_d52d99da2583_12 : Rule := ⟨"省人民政府及工业和信息化、通信管理等有关部门", "统筹规划新一代移动通信产业发展和应用创新", "加强材料、制造工艺等领域前沿布局", ["构建集材料、芯片、基站、设备、终端、应用于一体的新一代移动通信产业链"]⟩
theorem rule_d52d99da2583_12 (x : Record) :
    review check_d52d99da2583_12 x = .missing ↔ gap check_d52d99da2583_12 x :=
  missing_iff check_d52d99da2583_12 x
example : tests check_d52d99da2583_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十二条（节选）　县级以上人民政府及网信、发展改革、工业和信息化、农业农村、商务、市场监督管理、政务服务数据管理等有关部门应当推广数据管理相关国家标准和行业标准，规范数据管理，提升数据质量。
并列三项任务
-/
def check_d52d99da2583_42 : Rule := ⟨"县级以上人民政府及网信、发展改革、工业和信息化、农业农村、商务、市场监督管理、政务服务数据管理等有关部门", "推广数据管理相关国家标准和行业标准", "规范数据管理", ["提升数据质量"]⟩
theorem rule_d52d99da2583_42 (x : Record) :
    review check_d52d99da2583_42 x = .missing ↔ gap check_d52d99da2583_42 x :=
  missing_iff check_d52d99da2583_42 x
example : tests check_d52d99da2583_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十七条（节选）　省人民政府及发展改革、科技、工业和信息化、市场监督管理等有关部门应当推动数字经济领域的科技创新平台、公共技术服务平台和重大科技基础设施建设，构建以企业为主体、市场为导向的技术创新体系。
并列两项任务
-/
def check_d52d99da2583_47 : Rule := ⟨"省人民政府及发展改革、科技、工业和信息化、市场监督管理等有关部门", "推动数字经济领域的科技创新平台、公共技术服务平台和重大科技基础设施建设", "构建以企业为主体、市场为导向的技术创新体系", []⟩
theorem rule_d52d99da2583_47 (x : Record) :
    review check_d52d99da2583_47 x = .missing ↔ gap check_d52d99da2583_47 x :=
  missing_iff check_d52d99da2583_47 x
example : tests check_d52d99da2583_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第五十五条（节选）　省人民政府及发展改革、科技、工业和信息化等有关部门应当统筹推进人工智能、区块链、云计算等新技术基础设施建设，支持建设底层技术平台、算法平台、开源平台等基础平台，建立领先的通用技术能力支撑体系。
并列三项任务
-/
def check_d52d99da2583_55 : Rule := ⟨"省人民政府及发展改革、科技、工业和信息化等有关部门", "统筹推进人工智能、区块链、云计算等新技术基础设施建设", "支持建设底层技术平台、算法平台、开源平台等基础平台", ["建立领先的通用技术能力支撑体系"]⟩
theorem rule_d52d99da2583_55 (x : Record) :
    review check_d52d99da2583_55 x = .missing ↔ gap check_d52d99da2583_55 x :=
  missing_iff check_d52d99da2583_55 x
example : tests check_d52d99da2583_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第五十六条（节选）　省人民政府及发展改革、科技、工业和信息化、通信管理等有关部门应当统筹推进数据中心、智能计算中心、超级计算中心、边缘计算节点等存储和计算基础设施建设，支持优化升级改造，提升计算能力，构建高效协同的数据处理体系。
并列四项任务
-/
def check_d52d99da2583_56 : Rule := ⟨"省人民政府及发展改革、科技、工业和信息化、通信管理等有关部门", "统筹推进数据中心、智能计算中心、超级计算中心、边缘计算节点等存储和计算基础设施建设", "支持优化升级改造", ["提升计算能力", "构建高效协同的数据处理体系"]⟩
theorem rule_d52d99da2583_56 (x : Record) :
    review check_d52d99da2583_56 x = .missing ↔ gap check_d52d99da2583_56 x :=
  missing_iff check_d52d99da2583_56 x
example : tests check_d52d99da2583_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十九条（节选）　公共文化设施管理单位应当建立健全服务经营规范，开展与文化设施功能、特点相适应的服务，保障公众使用设施的权益；
并列三项任务
-/
def check_296539ecca20_19 : Rule := ⟨"公共文化设施管理单位", "建立健全服务经营规范", "开展与文化设施功能、特点相适应的服务", ["保障公众使用设施的权益"]⟩
theorem rule_296539ecca20_19 (x : Record) :
    review check_296539ecca20_19 x = .missing ↔ gap check_296539ecca20_19 x :=
  missing_iff check_296539ecca20_19 x
example : tests check_296539ecca20_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十六条（节选）　各级人民政府及有关部门应当推进文明村镇创建，加强村镇环境整治，保护村镇自然、历史、人文风貌；
并列三项任务
-/
def check_74e9b18dd9da_26 : Rule := ⟨"各级人民政府及有关部门", "推进文明村镇创建", "加强村镇环境整治", ["保护村镇自然、历史、人文风貌"]⟩
theorem rule_74e9b18dd9da_26 (x : Record) :
    review check_74e9b18dd9da_26 x = .missing ↔ gap check_74e9b18dd9da_26 x :=
  missing_iff check_74e9b18dd9da_26 x
example : tests check_74e9b18dd9da_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十五条（节选）　生态环境部门应当加强对电磁辐射的监测和监督检查，依法查处违法行为，保障公众健康。
并列三项任务
-/
def check_ef99b9ac4dbb_15 : Rule := ⟨"生态环境部门", "加强对电磁辐射的监测和监督检查", "依法查处违法行为", ["保障公众健康"]⟩
theorem rule_ef99b9ac4dbb_15 (x : Record) :
    review check_ef99b9ac4dbb_15 x = .missing ↔ gap check_ef99b9ac4dbb_15 x :=
  missing_iff check_ef99b9ac4dbb_15 x
example : tests check_ef99b9ac4dbb_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十三条（节选）　无线电监测机构应当加强对电磁环境保护区域无线电信号的监测，保障依法设置、使用的无线电台（站）的电磁工作环境。
并列两项任务
-/
def check_ef99b9ac4dbb_23 : Rule := ⟨"无线电监测机构", "加强对电磁环境保护区域无线电信号的监测", "保障依法设置、使用的无线电台（站）的电磁工作环境", []⟩
theorem rule_ef99b9ac4dbb_23 (x : Record) :
    review check_ef99b9ac4dbb_23 x = .missing ↔ gap check_ef99b9ac4dbb_23 x :=
  missing_iff check_ef99b9ac4dbb_23 x
example : tests check_ef99b9ac4dbb_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第三十八条（节选）　县级以上人民政府应当加强诚信宣传教育，督促生产者、销售者严格守法、诚信经营；
并列两项任务
-/
def check_cc1bc7fc310f_38 : Rule := ⟨"县级以上人民政府", "加强诚信宣传教育", "督促生产者、销售者严格守法、诚信经营", []⟩
theorem rule_cc1bc7fc310f_38 (x : Record) :
    review check_cc1bc7fc310f_38 x = .missing ↔ gap check_cc1bc7fc310f_38 x :=
  missing_iff check_cc1bc7fc310f_38 x
example : tests check_cc1bc7fc310f_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十二条（节选）　省、地级以上市人民政府标准化行政主管部门应当建立标准实施第三方评估机制，开展标准化工作绩效评估和体现经济社会发展质量的标准化指数研究，采取政府购买服务等方式组织第三方机构开展评估工作。
并列三项任务
-/
def check_847b7b9ab5dc_32 : Rule := ⟨"省、地级以上市人民政府标准化行政主管部门", "建立标准实施第三方评估机制", "开展标准化工作绩效评估和体现经济社会发展质量的标准化指数研究", ["采取政府购买服务等方式组织第三方机构开展评估工作"]⟩
theorem rule_847b7b9ab5dc_32 (x : Record) :
    review check_847b7b9ab5dc_32 x = .missing ↔ gap check_847b7b9ab5dc_32 x :=
  missing_iff check_847b7b9ab5dc_32 x
example : tests check_847b7b9ab5dc_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十五条（节选）　各级各类档案馆、档案管理机构应当建立健全档案管理制度，配备适宜档案保管和利用的馆库、设施、设备。
并列两项任务
-/
def check_a0809deadbb0_25 : Rule := ⟨"各级各类档案馆、档案管理机构", "建立健全档案管理制度", "配备适宜档案保管和利用的馆库、设施、设备", []⟩
theorem rule_a0809deadbb0_25 (x : Record) :
    review check_a0809deadbb0_25 x = .missing ↔ gap check_a0809deadbb0_25 x :=
  missing_iff check_a0809deadbb0_25 x
example : tests check_a0809deadbb0_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第十四条（节选）　省、地级以上市人民政府核应急管理部门应当加强场外核事故应急设施建设，组织建设核事故应急指挥中心。
并列两项任务
-/
def check_c7da45bb7b2d_14 : Rule := ⟨"省、地级以上市人民政府核应急管理部门", "加强场外核事故应急设施建设", "组织建设核事故应急指挥中心", []⟩
theorem rule_c7da45bb7b2d_14 (x : Record) :
    review check_c7da45bb7b2d_14 x = .missing ↔ gap check_c7da45bb7b2d_14 x :=
  missing_iff check_c7da45bb7b2d_14 x
example : tests check_c7da45bb7b2d_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第六条（节选）　特种设备行业协会、燃气行业协会等社会组织应当建立行业自律机制，实施行业自律监督，发布行业诚信信息，提高行业安全管理水平。
并列四项任务
-/
def check_77abbe477540_6 : Rule := ⟨"特种设备行业协会、燃气行业协会等社会组织", "建立行业自律机制", "实施行业自律监督", ["发布行业诚信信息", "提高行业安全管理水平"]⟩
theorem rule_77abbe477540_6 (x : Record) :
    review check_77abbe477540_6 x = .missing ↔ gap check_77abbe477540_6 x :=
  missing_iff check_77abbe477540_6 x
example : tests check_77abbe477540_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第八条（节选）　水产品行业协会、渔民专业合作经济组织应当加强行业自律，建立健全行业规范和奖惩机制，提供水产品安全信息、技术等服务，宣传、普及水产品质量安全知识，引导和督促水产品生产经营者依法生产经营。
并列五项任务
-/
def check_60ca16bfb4cf_8 : Rule := ⟨"水产品行业协会、渔民专业合作经济组织", "加强行业自律", "建立健全行业规范和奖惩机制", ["提供水产品安全信息、技术等服务", "宣传、普及水产品质量安全知识", "引导和督促水产品生产经营者依法生产经营"]⟩
theorem rule_60ca16bfb4cf_8 (x : Record) :
    review check_60ca16bfb4cf_8 x = .missing ↔ gap check_60ca16bfb4cf_8 x :=
  missing_iff check_60ca16bfb4cf_8 x
example : tests check_60ca16bfb4cf_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十一条（节选）　各级河长制办公室、河湖长制成员单位应当运用信息平台，提高河湖管理保护和合理利用的信息化、智慧化水平。
并列两项任务
-/
def check_acca8ae37184_21 : Rule := ⟨"各级河长制办公室、河湖长制成员单位", "运用信息平台", "提高河湖管理保护和合理利用的信息化、智慧化水平", []⟩
theorem rule_acca8ae37184_21 (x : Record) :
    review check_acca8ae37184_21 x = .missing ↔ gap check_acca8ae37184_21 x :=
  missing_iff check_acca8ae37184_21 x
example : tests check_acca8ae37184_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十一条（节选）　国家机关、人民团体、企业事业单位和其他组织应当发挥新媒体新技术在普法工作中的作用，运用互联网等现代信息技术，开展法治宣传教育。
并列三项任务
-/
def check_b7dbaa5b76f6_21 : Rule := ⟨"国家机关、人民团体、企业事业单位和其他组织", "发挥新媒体新技术在普法工作中的作用", "运用互联网等现代信息技术", ["开展法治宣传教育"]⟩
theorem rule_b7dbaa5b76f6_21 (x : Record) :
    review check_b7dbaa5b76f6_21 x = .missing ↔ gap check_b7dbaa5b76f6_21 x :=
  missing_iff check_b7dbaa5b76f6_21 x
example : tests check_b7dbaa5b76f6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十一条（节选）　省人民政府、深圳市人民政府和汕尾市人民政府应当加强与海关、海事、边防检查、港航、气象、地震、邮政、烟草专卖等部门和单位的联系沟通，支持中央驻粤机构在合作区设置分支机构。
并列两项任务
-/
def check_4b047e1ff6a9_11 : Rule := ⟨"省人民政府、深圳市人民政府和汕尾市人民政府", "加强与海关、海事、边防检查、港航、气象、地震、邮政、烟草专卖等部门和单位的联系沟通", "支持中央驻粤机构在合作区设置分支机构", []⟩
theorem rule_4b047e1ff6a9_11 (x : Record) :
    review check_4b047e1ff6a9_11 x = .missing ↔ gap check_4b047e1ff6a9_11 x :=
  missing_iff check_4b047e1ff6a9_11 x
example : tests check_4b047e1ff6a9_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十七条（节选）　证券监督管理、财政、司法行政等有关部门和机构应当加强对专业机构的日常监管，督促专业机构履职尽责，依法查处专业机构的违法违规行为。
并列三项任务
-/
def check_ddb64f830ec8_37 : Rule := ⟨"证券监督管理、财政、司法行政等有关部门和机构", "加强对专业机构的日常监管", "督促专业机构履职尽责", ["依法查处专业机构的违法违规行为"]⟩
theorem rule_ddb64f830ec8_37 (x : Record) :
    review check_ddb64f830ec8_37 x = .missing ↔ gap check_ddb64f830ec8_37 x :=
  missing_iff check_ddb64f830ec8_37 x
example : tests check_ddb64f830ec8_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第九条（节选）　县级以上人民政府应当加强知识产权的源头保护，推进关键核心领域知识产权创造和储备，推动建立产业知识产权联盟和产业专利池；
并列三项任务
-/
def check_8e1f04055e97_9 : Rule := ⟨"县级以上人民政府", "加强知识产权的源头保护", "推进关键核心领域知识产权创造和储备", ["推动建立产业知识产权联盟和产业专利池"]⟩
theorem rule_8e1f04055e97_9 (x : Record) :
    review check_8e1f04055e97_9 x = .missing ↔ gap check_8e1f04055e97_9 x :=
  missing_iff check_8e1f04055e97_9 x
example : tests check_8e1f04055e97_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第十九条（节选）　市场监管部门应当加强对商业秘密保护的组织、协调、指导和监管执法工作，推动建立健全商业秘密保护体系；
并列两项任务
-/
def check_8e1f04055e97_19 : Rule := ⟨"市场监管部门", "加强对商业秘密保护的组织、协调、指导和监管执法工作", "推动建立健全商业秘密保护体系", []⟩
theorem rule_8e1f04055e97_19 (x : Record) :
    review check_8e1f04055e97_19 x = .missing ↔ gap check_8e1f04055e97_19 x :=
  missing_iff check_8e1f04055e97_19 x
example : tests check_8e1f04055e97_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四十四条（节选）　医疗机构、药品经营单位等社会保险服务机构行业协会应当加强行业自律，参与社会保险基金监督。
并列两项任务
-/
def check_1f31acfacfe0_44 : Rule := ⟨"医疗机构、药品经营单位等社会保险服务机构行业协会", "加强行业自律", "参与社会保险基金监督", []⟩
theorem rule_1f31acfacfe0_44 (x : Record) :
    review check_1f31acfacfe0_44 x = .missing ↔ gap check_1f31acfacfe0_44 x :=
  missing_iff check_1f31acfacfe0_44 x
example : tests check_1f31acfacfe0_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第四条（节选）　省和粤港澳大湾区内地九市人民政府及其人力资源社会保障、政务和数据等部门应当加强与香港、澳门相关机构在政务服务跨境办理、社会保障卡跨境应用方面的合作，探索构建社会保障卡跨境通用管理机制，推动一卡通在粤港澳大湾区跨境应用，提高粤港澳大湾区公共服务普惠化、便捷化水平。
并列四项任务
-/
def check_c0f52610da60_4 : Rule := ⟨"省和粤港澳大湾区内地九市人民政府及其人力资源社会保障、政务和数据等部门", "加强与香港、澳门相关机构在政务服务跨境办理、社会保障卡跨境应用方面的合作", "探索构建社会保障卡跨境通用管理机制", ["推动一卡通在粤港澳大湾区跨境应用", "提高粤港澳大湾区公共服务普惠化、便捷化水平"]⟩
theorem rule_c0f52610da60_4 (x : Record) :
    review check_c0f52610da60_4 x = .missing ↔ gap check_c0f52610da60_4 x :=
  missing_iff check_c0f52610da60_4 x
example : tests check_c0f52610da60_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十五条（节选）　社会科学研究人员应当发挥自身优势和专长，积极参与和支持社会科学普及活动。
并列两项任务
-/
def check_c2e25f8bfe74_25 : Rule := ⟨"社会科学研究人员", "发挥自身优势和专长", "积极参与和支持社会科学普及活动", []⟩
theorem rule_c2e25f8bfe74_25 (x : Record) :
    review check_c2e25f8bfe74_25 x = .missing ↔ gap check_c2e25f8bfe74_25 x :=
  missing_iff check_c2e25f8bfe74_25 x
example : tests check_c2e25f8bfe74_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第十三条（节选）　县级以上新闻出版、广播电视等主管部门应当加强科普公益宣传、科普作品创作出版发行工作，完善鼓励和支持各类科普产品制作的政策措施，指导各类报刊、广播电视以及基于互联网的各种媒体开展科普活动。
并列三项任务
-/
def check_f0bfc5e30677_13 : Rule := ⟨"县级以上新闻出版、广播电视等主管部门", "加强科普公益宣传、科普作品创作出版发行工作", "完善鼓励和支持各类科普产品制作的政策措施", ["指导各类报刊、广播电视以及基于互联网的各种媒体开展科普活动"]⟩
theorem rule_f0bfc5e30677_13 (x : Record) :
    review check_f0bfc5e30677_13 x = .missing ↔ gap check_f0bfc5e30677_13 x :=
  missing_iff check_f0bfc5e30677_13 x
example : tests check_f0bfc5e30677_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门、科学技术协会应当鼓励和扶持公民、法人、其他组织依法设立科普组织，支持其承接相关科普工作；
并列两项任务
-/
def check_f0bfc5e30677_44 : Rule := ⟨"县级以上人民政府及其有关部门、科学技术协会", "鼓励和扶持公民、法人、其他组织依法设立科普组织", "支持其承接相关科普工作", []⟩
theorem rule_f0bfc5e30677_44 (x : Record) :
    review check_f0bfc5e30677_44 x = .missing ↔ gap check_f0bfc5e30677_44 x :=
  missing_iff check_f0bfc5e30677_44 x
example : tests check_f0bfc5e30677_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十二条（节选）　省人民政府科技、教育等有关部门应当加强基础研究能力建设，支持自由探索，强化目标导向，推进战略导向的体系化基础研究、前沿导向的探索性基础研究、市场导向的应用性基础研究。
并列四项任务
-/
def check_85cd4dd0c58e_12 : Rule := ⟨"省人民政府科技、教育等有关部门", "加强基础研究能力建设", "支持自由探索", ["强化目标导向", "推进战略导向的体系化基础研究、前沿导向的探索性基础研究、市场导向的应用性基础研究"]⟩
theorem rule_85cd4dd0c58e_12 (x : Record) :
    review check_85cd4dd0c58e_12 x = .missing ↔ gap check_85cd4dd0c58e_12 x :=
  missing_iff check_85cd4dd0c58e_12 x
example : tests check_85cd4dd0c58e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十四条（节选）　省人民政府科技主管部门应当建立多渠道选题和快速立项机制，鼓励科技人员围绕非共识、新兴和交叉学科等方向进行自由探索，探索建立专家实名推荐的非共识项目筛选机制；
并列三项任务
-/
def check_85cd4dd0c58e_14 : Rule := ⟨"省人民政府科技主管部门", "建立多渠道选题和快速立项机制", "鼓励科技人员围绕非共识、新兴和交叉学科等方向进行自由探索", ["探索建立专家实名推荐的非共识项目筛选机制"]⟩
theorem rule_85cd4dd0c58e_14 (x : Record) :
    review check_85cd4dd0c58e_14 x = .missing ↔ gap check_85cd4dd0c58e_14 x :=
  missing_iff check_85cd4dd0c58e_14 x
example : tests check_85cd4dd0c58e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十五条（节选）　省人民政府科技、教育等有关部门应当建立基础研究项目资助体系，健全符合基础研究规律的长周期评价制度，强化对基础研究人才的稳定支持，提升基础研究人才队伍质量和水平。
并列四项任务
-/
def check_85cd4dd0c58e_15 : Rule := ⟨"省人民政府科技、教育等有关部门", "建立基础研究项目资助体系", "健全符合基础研究规律的长周期评价制度", ["强化对基础研究人才的稳定支持", "提升基础研究人才队伍质量和水平"]⟩
theorem rule_85cd4dd0c58e_15 (x : Record) :
    review check_85cd4dd0c58e_15 x = .missing ↔ gap check_85cd4dd0c58e_15 x :=
  missing_iff check_85cd4dd0c58e_15 x
example : tests check_85cd4dd0c58e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第十六条（节选）　省人民政府教育等有关部门应当支持高等学校建立科技发展、国家战略需求牵引的学科设置调整机制，加强基础学科、新兴学科、交叉学科建设；
并列两项任务
-/
def check_85cd4dd0c58e_16 : Rule := ⟨"省人民政府教育等有关部门", "支持高等学校建立科技发展、国家战略需求牵引的学科设置调整机制", "加强基础学科、新兴学科、交叉学科建设", []⟩
theorem rule_85cd4dd0c58e_16 (x : Record) :
    review check_85cd4dd0c58e_16 x = .missing ↔ gap check_85cd4dd0c58e_16 x :=
  missing_iff check_85cd4dd0c58e_16 x
example : tests check_85cd4dd0c58e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第五十二条（节选）　省人民政府有关部门应当完善科技特派员制度，鼓励高等学校和科研机构的科技人才深入企业和农村开展技术攻关和成果转化活动。
并列两项任务
-/
def check_85cd4dd0c58e_52 : Rule := ⟨"省人民政府有关部门", "完善科技特派员制度", "鼓励高等学校和科研机构的科技人才深入企业和农村开展技术攻关和成果转化活动", []⟩
theorem rule_85cd4dd0c58e_52 (x : Record) :
    review check_85cd4dd0c58e_52 x = .missing ↔ gap check_85cd4dd0c58e_52 x :=
  missing_iff check_85cd4dd0c58e_52 x
example : tests check_85cd4dd0c58e_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第七十条（节选）　省人民政府科技主管部门应当加强高水平科技期刊建设，支持创办和培育具有国际传播力和学术影响力的科技期刊。
并列两项任务
-/
def check_85cd4dd0c58e_70 : Rule := ⟨"省人民政府科技主管部门", "加强高水平科技期刊建设", "支持创办和培育具有国际传播力和学术影响力的科技期刊", []⟩
theorem rule_85cd4dd0c58e_70 (x : Record) :
    review check_85cd4dd0c58e_70 x = .missing ↔ gap check_85cd4dd0c58e_70 x :=
  missing_iff check_85cd4dd0c58e_70 x
example : tests check_85cd4dd0c58e_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第七条（节选）　省人民政府药品监督管理部门应当建立急需港澳药械目录管理制度，明确急需港澳药械的进入及调整机制等。
并列两项任务
-/
def check_8311c39bb2bf_7 : Rule := ⟨"省人民政府药品监督管理部门", "建立急需港澳药械目录管理制度", "明确急需港澳药械的进入及调整机制等", []⟩
theorem rule_8311c39bb2bf_7 (x : Record) :
    review check_8311c39bb2bf_7 x = .missing ↔ gap check_8311c39bb2bf_7 x :=
  missing_iff check_8311c39bb2bf_7 x
example : tests check_8311c39bb2bf_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第十三条（节选）　省和内地九市人民政府应当协调海关、民航、铁路等有关单位，优化急需港澳药械通关手续。
并列两项任务
-/
def check_8311c39bb2bf_13 : Rule := ⟨"省和内地九市人民政府", "协调海关、民航、铁路等有关单位", "优化急需港澳药械通关手续", []⟩
theorem rule_8311c39bb2bf_13 (x : Record) :
    review check_8311c39bb2bf_13 x = .missing ↔ gap check_8311c39bb2bf_13 x :=
  missing_iff check_8311c39bb2bf_13 x
example : tests check_8311c39bb2bf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十四条（节选）　省人民政府市场监督管理、商务、卫生健康等部门应当加强粤菜标准体系的规划，制定和实施粤菜标准化建设扶持措施，加快制定粤菜基础通用类标准和粤菜餐饮服务类标准，鼓励行业协会、企业制定粤菜菜品、营养等团体标准、企业标准。
并列四项任务
-/
def check_d237fbc480b7_14 : Rule := ⟨"省人民政府市场监督管理、商务、卫生健康等部门", "加强粤菜标准体系的规划", "制定和实施粤菜标准化建设扶持措施", ["加快制定粤菜基础通用类标准和粤菜餐饮服务类标准", "鼓励行业协会、企业制定粤菜菜品、营养等团体标准、企业标准"]⟩
theorem rule_d237fbc480b7_14 (x : Record) :
    review check_d237fbc480b7_14 x = .missing ↔ gap check_d237fbc480b7_14 x :=
  missing_iff check_d237fbc480b7_14 x
example : tests check_d237fbc480b7_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第十八条（节选）　职业学校（含技工学校）、培训机构应当规范开展各层次粤菜技能培训，加强师资队伍建设和教育培训教材编写，完善场地设施、实训工位等配置。
并列三项任务
-/
def check_d237fbc480b7_18 : Rule := ⟨"职业学校（含技工学校）、培训机构", "规范开展各层次粤菜技能培训", "加强师资队伍建设和教育培训教材编写", ["完善场地设施、实训工位等配置"]⟩
theorem rule_d237fbc480b7_18 (x : Record) :
    review check_d237fbc480b7_18 x = .missing ↔ gap check_d237fbc480b7_18 x :=
  missing_iff check_d237fbc480b7_18 x
example : tests check_d237fbc480b7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第十九条（节选）　职业学校应当配备相应设施设备，建设与办学规模相适应的实习实训基地。
并列两项任务
-/
def check_dcad5e46f835_19 : Rule := ⟨"职业学校", "配备相应设施设备", "建设与办学规模相适应的实习实训基地", []⟩
theorem rule_dcad5e46f835_19 (x : Record) :
    review check_dcad5e46f835_19 x = .missing ↔ gap check_dcad5e46f835_19 x :=
  missing_iff check_dcad5e46f835_19 x
example : tests check_dcad5e46f835_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十条（节选）　地级以上市人民政府应当支持职业学校与国际知名职业学校合作办学，开展中资企业境外员工的职业教育、技术技能培训工作。
并列两项任务
-/
def check_dcad5e46f835_30 : Rule := ⟨"地级以上市人民政府", "支持职业学校与国际知名职业学校合作办学", "开展中资企业境外员工的职业教育、技术技能培训工作", []⟩
theorem rule_dcad5e46f835_30 (x : Record) :
    review check_dcad5e46f835_30 x = .missing ↔ gap check_dcad5e46f835_30 x :=
  missing_iff check_dcad5e46f835_30 x
example : tests check_dcad5e46f835_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第五十五条（节选）　供水管理部门应当建立用水重点保障单位名单目录，优先保障机关、医院、学校、通信、石油化工和应急抢险等单位的用水需求；
并列两项任务
-/
def check_86217c80e785_55 : Rule := ⟨"供水管理部门", "建立用水重点保障单位名单目录", "优先保障机关、医院、学校、通信、石油化工和应急抢险等单位的用水需求", []⟩
theorem rule_86217c80e785_55 (x : Record) :
    review check_86217c80e785_55 x = .missing ↔ gap check_86217c80e785_55 x :=
  missing_iff check_86217c80e785_55 x
example : tests check_86217c80e785_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第三十四条（节选）　省人民政府和地震重点监视防御区的市、县级人民政府应当建立和完善地震应急救援指挥系统，建立由公安、地震、卫生、建设、国土资源、气象等部门参与的地震灾害紧急救援队伍。
并列两项任务
-/
def check_eb38f7e91d65_34 : Rule := ⟨"省人民政府和地震重点监视防御区的市、县级人民政府", "建立和完善地震应急救援指挥系统", "建立由公安、地震、卫生、建设、国土资源、气象等部门参与的地震灾害紧急救援队伍", []⟩
theorem rule_eb38f7e91d65_34 (x : Record) :
    review check_eb38f7e91d65_34 x = .missing ↔ gap check_eb38f7e91d65_34 x :=
  missing_iff check_eb38f7e91d65_34 x
example : tests check_eb38f7e91d65_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十四条（节选）　各级人民代表大会常务委员会应当建立预算联网监督分析、评估、预警机制，拓展联网监督查询功能和分析成果的运用。
并列两项任务
-/
def check_591612901918_24 : Rule := ⟨"各级人民代表大会常务委员会", "建立预算联网监督分析、评估、预警机制", "拓展联网监督查询功能和分析成果的运用", []⟩
theorem rule_591612901918_24 (x : Record) :
    review check_591612901918_24 x = .missing ↔ gap check_591612901918_24 x :=
  missing_iff check_591612901918_24 x
example : tests check_591612901918_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
