import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业的生产技术水平和经济效益、生态效益的过程。
定义的属类与限定语核对
-/
def check_7a1870422274_2 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业的生产技术水平和经济效益、生态效益", "过程", []⟩
theorem rule_7a1870422274_2 (e : Evidence) :
    review check_7a1870422274_2 e = .matched ↔ fits check_7a1870422274_2 e :=
  matched_iff check_7a1870422274_2 e
example : tests check_7a1870422274_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二条（节选）　本条例所称司法鉴定是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
定义的属类与限定语核对
-/
def check_366595abd7c7_2 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动", []⟩
theorem rule_366595abd7c7_2 (e : Evidence) :
    review check_366595abd7c7_2 e = .matched ↔ fits check_366595abd7c7_2 e :=
  matched_iff check_366595abd7c7_2 e
example : tests check_366595abd7c7_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二条（节选）　本条例所称图书馆，是指收集、整理、保存、开发、利用图书、报纸、期刊、音像制品、微缩胶片、电子出版物和网络信息等文献信息资源为读者服务的公益性机构。
定义的属类与限定语核对
-/
def check_f4d13b260f20_2 : Rule :=
  ⟨"图书馆", "收集、整理、保存、开发、利用图书、报纸、期刊、音像制品、微缩胶片、电子出版物和网络信息等文献信息资源为读者服务", "公益性机构", []⟩
theorem rule_f4d13b260f20_2 (e : Evidence) :
    review check_f4d13b260f20_2 e = .matched ↔ fits check_f4d13b260f20_2 e :=
  matched_iff check_f4d13b260f20_2 e
example : tests check_f4d13b260f20_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二条（节选）　本条例所称基本农田是指依据国民经济和社会发展以及规划人口增长的需求，依法划定、特殊保护、长期稳定的耕地。
定义的属类与限定语核对
-/
def check_afff081e271e_2 : Rule :=
  ⟨"基本农田", "依据国民经济和社会发展以及规划人口增长的需求，依法划定、特殊保护、长期稳定", "耕地", []⟩
theorem rule_afff081e271e_2 (e : Evidence) :
    review check_afff081e271e_2 e = .matched ↔ fits check_afff081e271e_2 e :=
  matched_iff check_afff081e271e_2 e
example : tests check_afff081e271e_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三条（节选）　本办法所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
定义的属类与限定语核对
-/
def check_964a54902e2e_3 : Rule :=
  ⟨"农民专业合作社", "在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理", "互助性经济组织", []⟩
theorem rule_964a54902e2e_3 (e : Evidence) :
    review check_964a54902e2e_3 e = .matched ↔ fits check_964a54902e2e_3 e :=
  matched_iff check_964a54902e2e_3 e
example : tests check_964a54902e2e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第一百零四条（节选）　本条例所称建设单位是指与勘察单位、设计单位、总承包单位、监理单位等签订建设工程合同的法人。
定义的属类与限定语核对
-/
def check_635dcb8af2d1_104 : Rule :=
  ⟨"建设单位", "与勘察单位、设计单位、总承包单位、监理单位等签订建设工程合同", "法人", []⟩
theorem rule_635dcb8af2d1_104 (e : Evidence) :
    review check_635dcb8af2d1_104 e = .matched ↔ fits check_635dcb8af2d1_104 e :=
  matched_iff check_635dcb8af2d1_104 e
example : tests check_635dcb8af2d1_104 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_1c2eccfbe339_2 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_1c2eccfbe339_2 (e : Evidence) :
    review check_1c2eccfbe339_2 e = .matched ↔ fits check_1c2eccfbe339_2 e :=
  matched_iff check_1c2eccfbe339_2 e
example : tests check_1c2eccfbe339_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十六条（节选）　本条例所称的技术经纪人是指为促成他人技术交易而从事中介、行纪或者代理活动，并取得合理佣金的自然人、法人和非法人组织。
定义的列明主体择一核对
-/
def check_c045ca4c6261_16 : Rule :=
  ⟨"技术经纪人", "为促成他人技术交易而从事中介、行纪或者代理活动，并取得合理佣金", "自然人", ["法人", "非法人组织"]⟩
theorem rule_c045ca4c6261_16 (e : Evidence) :
    review check_c045ca4c6261_16 e = .matched ↔ fits check_c045ca4c6261_16 e :=
  matched_iff check_c045ca4c6261_16 e
example : tests check_c045ca4c6261_16 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十六条（节选）　本条例所称民宿，是指城乡居民利用自己拥有所有权或者使用权的住宅，结合本地人文环境、自然景观、生态资源以及生产、生活方式，为旅游者提供住宿服务的经营场所。
定义的属类与限定语核对
-/
def check_4c578a87a59e_56 : Rule :=
  ⟨"民宿", "城乡居民利用自己拥有所有权或者使用权的住宅，结合本地人文环境、自然景观、生态资源以及生产、生活方式，为旅游者提供住宿服务", "经营场所", []⟩
theorem rule_4c578a87a59e_56 (e : Evidence) :
    review check_4c578a87a59e_56 e = .matched ↔ fits check_4c578a87a59e_56 e :=
  matched_iff check_4c578a87a59e_56 e
example : tests check_4c578a87a59e_56 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二条（节选）　本条例所称无障碍环境建设，是指为便于残疾人、老年人等社会成员自主安全地通行道路、出入相关建筑物、搭乘公共交通工具、交流信息、获得社会服务所进行的建设活动。
定义的属类与限定语核对
-/
def check_79c697495497_2 : Rule :=
  ⟨"无障碍环境建设", "为便于残疾人、老年人等社会成员自主安全地通行道路、出入相关建筑物、搭乘公共交通工具、交流信息、获得社会服务所进行", "建设活动", []⟩
theorem rule_79c697495497_2 (e : Evidence) :
    review check_79c697495497_2 e = .matched ↔ fits check_79c697495497_2 e :=
  matched_iff check_79c697495497_2 e
example : tests check_79c697495497_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第五十条（节选）　本条例所称机动车是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_bb673a918136_50 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆", []⟩
theorem rule_bb673a918136_50 (e : Evidence) :
    review check_bb673a918136_50 e = .matched ↔ fits check_bb673a918136_50 e :=
  matched_iff check_bb673a918136_50 e
example : tests check_bb673a918136_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第九十四条（节选）　本条例所称公共污水处理设施，是指城镇集中污水处理设施及开发区、工业园区的集中污水处理设施。
定义的属类与限定语核对
-/
def check_c07088b7d566_94 : Rule :=
  ⟨"公共污水处理设施", "城镇集中污水处理设施及开发区、工业园区", "集中污水处理设施", []⟩
theorem rule_c07088b7d566_94 (e : Evidence) :
    review check_c07088b7d566_94 e = .matched ↔ fits check_c07088b7d566_94 e :=
  matched_iff check_c07088b7d566_94 e
example : tests check_c07088b7d566_94 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二条（节选）　本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_f6387d871123_2 : Rule :=
  ⟨"物业管理", "业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序", "活动", []⟩
theorem rule_f6387d871123_2 (e : Evidence) :
    review check_f6387d871123_2 e = .matched ↔ fits check_f6387d871123_2 e :=
  matched_iff check_f6387d871123_2 e
example : tests check_f6387d871123_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二条（节选）　本条例所称的老年人是指60周岁以上的公民。
定义的属类与限定语核对
-/
def check_e5aafec255f5_2 : Rule :=
  ⟨"老年人", "60周岁以上", "公民", []⟩
theorem rule_e5aafec255f5_2 (e : Evidence) :
    review check_e5aafec255f5_2 e = .matched ↔ fits check_e5aafec255f5_2 e :=
  matched_iff check_e5aafec255f5_2 e
example : tests check_e5aafec255f5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十七条（节选）　本条例所称试运行是指在轨道交通建设工程完工、冷滑和热滑实验成功，系统联调结束，行车基本条件具备的情况下，通过不载客运行，对运营组织管理和设备设施系统的可用性、安全性和可靠性进行检验的活动。
定义的属类与限定语核对
-/
def check_74c873796ae2_77 : Rule :=
  ⟨"试运行", "在轨道交通建设工程完工、冷滑和热滑实验成功，系统联调结束，行车基本条件具备的情况下，通过不载客运行，对运营组织管理和设备设施系统的可用性、安全性和可靠性进行检验", "活动", []⟩
theorem rule_74c873796ae2_77 (e : Evidence) :
    review check_74c873796ae2_77 e = .matched ↔ fits check_74c873796ae2_77 e :=
  matched_iff check_74c873796ae2_77 e
example : tests check_74c873796ae2_77 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
