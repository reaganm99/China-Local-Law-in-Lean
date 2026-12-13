import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第三条（节选）　本条例所称公共汽车客运，是指利用符合国家有关标准和规定的公共汽车（含电车）等交通工具和公共汽车客运服务设施，按照核定的线路、编号、站点、时间和票价运营，为社会公众提供基本出行服务的活动。
定义的属类与限定语核对
-/
def check_deb1de553f84_3 : Rule :=
  ⟨"公共汽车客运", "利用符合国家有关标准和规定的公共汽车（含电车）等交通工具和公共汽车客运服务设施，按照核定的线路、编号、站点、时间和票价运营，为社会公众提供基本出行服务", "活动", []⟩
theorem rule_deb1de553f84_3 (e : Evidence) :
    review check_deb1de553f84_3 e = .matched ↔ fits check_deb1de553f84_3 e :=
  matched_iff check_deb1de553f84_3 e
example : tests check_deb1de553f84_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第三条（节选）　本条例所称养老服务，是指在家庭成员承担赡养、扶养法定义务的基础上，由政府基本公共服务、社会组织的公益性和互助性服务、企业的市场化服务共同组成的为老年人提供的社会化养老服务。
定义的属类与限定语核对
-/
def check_9d9c457ca49c_3 : Rule :=
  ⟨"养老服务", "在家庭成员承担赡养、扶养法定义务的基础上，由政府基本公共服务、社会组织的公益性和互助性服务、企业的市场化服务共同组成的为老年人提供", "社会化养老服务", []⟩
theorem rule_9d9c457ca49c_3 (e : Evidence) :
    review check_9d9c457ca49c_3 e = .matched ↔ fits check_9d9c457ca49c_3 e :=
  matched_iff check_9d9c457ca49c_3 e
example : tests check_9d9c457ca49c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三条（节选）　本条例所称二次供水，是指将城市公共供水、自建设施供水通过储存、加压等措施再供给用户的供水方式。
定义的属类与限定语核对
-/
def check_ae05c865e4a8_3 : Rule :=
  ⟨"二次供水", "将城市公共供水、自建设施供水通过储存、加压等措施再供给用户", "供水方式", []⟩
theorem rule_ae05c865e4a8_3 (e : Evidence) :
    review check_ae05c865e4a8_3 e = .matched ↔ fits check_ae05c865e4a8_3 e :=
  matched_iff check_ae05c865e4a8_3 e
example : tests check_ae05c865e4a8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第三条（节选）　本条例所称城市污水处理，是指通过一定的系统和设备，采用相应的技术方法，对生活污水、生产经营废水、入流雨水等进行净化的过程。
定义的属类与限定语核对
-/
def check_c71cad8116bb_3 : Rule :=
  ⟨"城市污水处理", "通过一定的系统和设备，采用相应的技术方法，对生活污水、生产经营废水、入流雨水等进行净化", "过程", []⟩
theorem rule_c71cad8116bb_3 (e : Evidence) :
    review check_c71cad8116bb_3 e = .matched ↔ fits check_c71cad8116bb_3 e :=
  matched_iff check_c71cad8116bb_3 e
example : tests check_c71cad8116bb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十七条（节选）　本条例所称建筑垃圾运输人，是指依法取得建筑垃圾营运资质，专门从事建筑垃圾运输的企业。
定义的属类与限定语核对
-/
def check_d115a318d2bd_67 : Rule :=
  ⟨"建筑垃圾运输人", "依法取得建筑垃圾营运资质，专门从事建筑垃圾运输", "企业", []⟩
theorem rule_d115a318d2bd_67 (e : Evidence) :
    review check_d115a318d2bd_67 e = .matched ↔ fits check_d115a318d2bd_67 e :=
  matched_iff check_d115a318d2bd_67 e
example : tests check_d115a318d2bd_67 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二条（节选）　本条例所称建设工程勘察，是指根据建设工程要求，查明、分析、评价建设场地的地理地质环境特征和岩土工程条件，编制建设工程勘察文件的活动。
定义的属类与限定语核对
-/
def check_09679902a487_2 : Rule :=
  ⟨"建设工程勘察", "根据建设工程要求，查明、分析、评价建设场地的地理地质环境特征和岩土工程条件，编制建设工程勘察文件", "活动", []⟩
theorem rule_09679902a487_2 (e : Evidence) :
    review check_09679902a487_2 e = .matched ↔ fits check_09679902a487_2 e :=
  matched_iff check_09679902a487_2 e
example : tests check_09679902a487_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二条（节选）　本条例所称改革创新是指本市范围内体制机制的变革和工作方式方法的首创活动。
定义的属类与限定语核对
-/
def check_9d14d03d1de7_2 : Rule :=
  ⟨"改革创新", "本市范围内体制机制的变革和工作方式方法", "首创活动", []⟩
theorem rule_9d14d03d1de7_2 (e : Evidence) :
    review check_9d14d03d1de7_2 e = .matched ↔ fits check_9d14d03d1de7_2 e :=
  matched_iff check_9d14d03d1de7_2 e
example : tests check_9d14d03d1de7_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三条（节选）　本条例所称民用建筑节能，是指在民用建筑的规划、设计、建设、改造、使用过程中，按照有关法律法规和技术标准，采取有效措施，降低建筑能源消耗，提高能源利用效率的活动。
定义的属类与限定语核对
-/
def check_954c46650cc6_3 : Rule :=
  ⟨"民用建筑节能", "在民用建筑的规划、设计、建设、改造、使用过程中，按照有关法律法规和技术标准，采取有效措施，降低建筑能源消耗，提高能源利用效率", "活动", []⟩
theorem rule_954c46650cc6_3 (e : Evidence) :
    review check_954c46650cc6_3 e = .matched ↔ fits check_954c46650cc6_3 e :=
  matched_iff check_954c46650cc6_3 e
example : tests check_954c46650cc6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及其配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_299bd6a0a564_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及其配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_299bd6a0a564_3 (e : Evidence) :
    review check_299bd6a0a564_3 e = .matched ↔ fits check_299bd6a0a564_3 e :=
  matched_iff check_299bd6a0a564_3 e
example : tests check_299bd6a0a564_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三条（节选）　本条例所称集中供热，是指集中热源所产生的蒸汽、热水，通过管网向城市（镇）或者部分区域的用户有偿提供用热的行为。
定义的属类与限定语核对
-/
def check_e4c0864c3966_3 : Rule :=
  ⟨"集中供热", "集中热源所产生的蒸汽、热水，通过管网向城市（镇）或者部分区域的用户有偿提供用热", "行为", []⟩
theorem rule_e4c0864c3966_3 (e : Evidence) :
    review check_e4c0864c3966_3 e = .matched ↔ fits check_e4c0864c3966_3 e :=
  matched_iff check_e4c0864c3966_3 e
example : tests check_e4c0864c3966_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
