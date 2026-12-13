import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第二条（节选）　本办法所称专题询问，是指常务委员会组织常务委员会组成人员、列席会议的省人民代表大会代表就省人民政府、省监察委员会、省高级人民法院和省人民检察院相关工作进行的专门询问活动。
定义的属类与限定语核对
-/
def check_02df75c25954_2 : Rule :=
  ⟨"专题询问", "常务委员会组织常务委员会组成人员、列席会议的省人民代表大会代表就省人民政府、省监察委员会、省高级人民法院和省人民检察院相关工作进行", "专门询问活动", []⟩
theorem rule_02df75c25954_2 (e : Evidence) :
    review check_02df75c25954_2 e = .matched ↔ fits check_02df75c25954_2 e :=
  matched_iff check_02df75c25954_2 e
example : tests check_02df75c25954_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三条（节选）　本条例所称人民调解，是指人民调解委员会经纠纷当事人申请或者同意，依据法律、法规、规章、政策以及社会公德，通过说服、疏导、协商等方法，促成纠纷当事人自愿达成和解协议的活动。
定义的属类与限定语核对
-/
def check_d4b4f63cb8ab_3 : Rule :=
  ⟨"人民调解", "人民调解委员会经纠纷当事人申请或者同意，依据法律、法规、规章、政策以及社会公德，通过说服、疏导、协商等方法，促成纠纷当事人自愿达成和解协议", "活动", []⟩
theorem rule_d4b4f63cb8ab_3 (e : Evidence) :
    review check_d4b4f63cb8ab_3 e = .matched ↔ fits check_d4b4f63cb8ab_3 e :=
  matched_iff check_d4b4f63cb8ab_3 e
example : tests check_d4b4f63cb8ab_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第四条（节选）　本条例所称打击报复是指被举报单位或被举报人利用职权对举报人进行错误处理，或采取其他手段实施报复，侵害举报人合法权益的行为。
定义的属类与限定语核对
-/
def check_16e73e429b23_4 : Rule :=
  ⟨"打击报复", "被举报单位或被举报人利用职权对举报人进行错误处理，或采取其他手段实施报复，侵害举报人合法权益", "行为", []⟩
theorem rule_16e73e429b23_4 (e : Evidence) :
    review check_16e73e429b23_4 e = .matched ↔ fits check_16e73e429b23_4 e :=
  matched_iff check_16e73e429b23_4 e
example : tests check_16e73e429b23_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二条（节选）　本条例所称内部审计，是指单位依法独立开展监督和评价本单位及所属单位财政收支、财务收支及其他经济活动的真实、合法和效益的行为。
定义的属类与限定语核对
-/
def check_403083af73ea_2 : Rule :=
  ⟨"内部审计", "单位依法独立开展监督和评价本单位及所属单位财政收支、财务收支及其他经济活动的真实、合法和效益", "行为", []⟩
theorem rule_403083af73ea_2 (e : Evidence) :
    review check_403083af73ea_2 e = .matched ↔ fits check_403083af73ea_2 e :=
  matched_iff check_403083af73ea_2 e
example : tests check_403083af73ea_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第三十二条（节选）　本条例所称单位主要负责人，是指国家机关的行政首长及其他法人组织的法定代表人。
定义的属类与限定语核对
-/
def check_403083af73ea_32 : Rule :=
  ⟨"单位主要负责人", "国家机关的行政首长及其他法人组织", "法定代表人", []⟩
theorem rule_403083af73ea_32 (e : Evidence) :
    review check_403083af73ea_32 e = .matched ↔ fits check_403083af73ea_32 e :=
  matched_iff check_403083af73ea_32 e
example : tests check_403083af73ea_32 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第二条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业的生产技术水平和经济效益、生态效益的过程。
定义的属类与限定语核对
-/
def check_ad99656251ee_2 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业的生产技术水平和经济效益、生态效益", "过程", []⟩
theorem rule_ad99656251ee_2 (e : Evidence) :
    review check_ad99656251ee_2 e = .matched ↔ fits check_ad99656251ee_2 e :=
  matched_iff check_ad99656251ee_2 e
example : tests check_ad99656251ee_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第三条（节选）　本条例所称建设监察，是指县（市）以上人民政府建设监察主管部门依法对公民、法人或者其他组织遵守建设法律、法规的情况进行检查，以及对违法行为进行查处的行政执法活动。
定义的属类与限定语核对
-/
def check_3ba6a20c9171_3 : Rule :=
  ⟨"建设监察", "县（市）以上人民政府建设监察主管部门依法对公民、法人或者其他组织遵守建设法律、法规的情况进行检查，以及对违法行为进行查处", "行政执法活动", []⟩
theorem rule_3ba6a20c9171_3 (e : Evidence) :
    review check_3ba6a20c9171_3 e = .matched ↔ fits check_3ba6a20c9171_3 e :=
  matched_iff check_3ba6a20c9171_3 e
example : tests check_3ba6a20c9171_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第五十八条（节选）　本条例所称二次供水，是指通过储存、加压等设施，将城镇公共供水和自建设施供水经储存、加压后向用户提供用水的方式。
定义的属类与限定语核对
-/
def check_d8df6690cc69_58 : Rule :=
  ⟨"二次供水", "通过储存、加压等设施，将城镇公共供水和自建设施供水经储存、加压后向用户提供用水", "方式", []⟩
theorem rule_d8df6690cc69_58 (e : Evidence) :
    review check_d8df6690cc69_58 e = .matched ↔ fits check_d8df6690cc69_58 e :=
  matched_iff check_d8df6690cc69_58 e
example : tests check_d8df6690cc69_58 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第三条（节选）　本条例所称基本农田保护区，是指为对基本农田实行特殊保护而依照法定程序划定的区域。
定义的属类与限定语核对
-/
def check_65c0a827f5db_3 : Rule :=
  ⟨"基本农田保护区", "为对基本农田实行特殊保护而依照法定程序划定", "区域", []⟩
theorem rule_65c0a827f5db_3 (e : Evidence) :
    review check_65c0a827f5db_3 e = .matched ↔ fits check_65c0a827f5db_3 e :=
  matched_iff check_65c0a827f5db_3 e
example : tests check_65c0a827f5db_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十八条（节选）　本条例所称大数据企业，是指开展大数据活动及其相关技术服务的企业。
定义的属类与限定语核对
-/
def check_c9e07fee6bf6_48 : Rule :=
  ⟨"大数据企业", "开展大数据活动及其相关技术服务", "企业", []⟩
theorem rule_c9e07fee6bf6_48 (e : Evidence) :
    review check_c9e07fee6bf6_48 e = .matched ↔ fits check_c9e07fee6bf6_48 e :=
  matched_iff check_c9e07fee6bf6_48 e
example : tests check_c9e07fee6bf6_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二条（节选）　本办法所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_c7d8836680aa_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_c7d8836680aa_2 (e : Evidence) :
    review check_c7d8836680aa_2 e = .matched ↔ fits check_c7d8836680aa_2 e :=
  matched_iff check_c7d8836680aa_2 e
example : tests check_c7d8836680aa_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第五十条（节选）　本条例所称效益审计，是指审计机关在对本级各部门财政收支的真实性、合法性进行审计的基础上，审查其使用财政资金所达到的效益和效率程度，并进行分析、评价和提出改进意见的专项审计活动。
定义的属类与限定语核对
-/
def check_21f3867fc71d_50 : Rule :=
  ⟨"效益审计", "审计机关在对本级各部门财政收支的真实性、合法性进行审计的基础上，审查其使用财政资金所达到的效益和效率程度，并进行分析、评价和提出改进意见", "专项审计活动", []⟩
theorem rule_21f3867fc71d_50 (e : Evidence) :
    review check_21f3867fc71d_50 e = .matched ↔ fits check_21f3867fc71d_50 e :=
  matched_iff check_21f3867fc71d_50 e
example : tests check_21f3867fc71d_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第五十一条（节选）　本条例所称审签，是指审计机关对本级各部门编制并正式上报财政部门的年度决算草案报表的真实性、合法性进行审计，并由审计机关负责人签署审计意见的专项审计活动。
定义的属类与限定语核对
-/
def check_21f3867fc71d_51 : Rule :=
  ⟨"审签", "审计机关对本级各部门编制并正式上报财政部门的年度决算草案报表的真实性、合法性进行审计，并由审计机关负责人签署审计意见", "专项审计活动", []⟩
theorem rule_21f3867fc71d_51 (e : Evidence) :
    review check_21f3867fc71d_51 e = .matched ↔ fits check_21f3867fc71d_51 e :=
  matched_iff check_21f3867fc71d_51 e
example : tests check_21f3867fc71d_51 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第四十五条（节选）　本条例所称互联网视听节目服务，是指制作、编辑、集成并通过互联网向公众提供视音频节目，以及为他人提供上载传播视听节目服务的活动。
定义的属类与限定语核对
-/
def check_a6fb4b4326b4_45 : Rule :=
  ⟨"互联网视听节目服务", "制作、编辑、集成并通过互联网向公众提供视音频节目，以及为他人提供上载传播视听节目服务", "活动", []⟩
theorem rule_a6fb4b4326b4_45 (e : Evidence) :
    review check_a6fb4b4326b4_45 e = .matched ↔ fits check_a6fb4b4326b4_45 e :=
  matched_iff check_a6fb4b4326b4_45 e
example : tests check_a6fb4b4326b4_45 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_66b8747fe55b_2 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_66b8747fe55b_2 (e : Evidence) :
    review check_66b8747fe55b_2 e = .matched ↔ fits check_66b8747fe55b_2 e :=
  matched_iff check_66b8747fe55b_2 e
example : tests check_66b8747fe55b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第七条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
定义的属类与限定语核对
-/
def check_66b8747fe55b_7 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务", "自然人", []⟩
theorem rule_66b8747fe55b_7 (e : Evidence) :
    review check_66b8747fe55b_7 e = .matched ↔ fits check_66b8747fe55b_7 e :=
  matched_iff check_66b8747fe55b_7 e
example : tests check_66b8747fe55b_7 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第三十五条（节选）　本条例所称纯公益性水工程管理单位是指承担防洪、排涝等水工程管理运行维护任务的水工程管理单位。
定义的属类与限定语核对
-/
def check_8c4a1da34f05_35 : Rule :=
  ⟨"纯公益性水工程管理单位", "承担防洪、排涝等水工程管理运行维护任务", "水工程管理单位", []⟩
theorem rule_8c4a1da34f05_35 (e : Evidence) :
    review check_8c4a1da34f05_35 e = .matched ↔ fits check_8c4a1da34f05_35 e :=
  matched_iff check_8c4a1da34f05_35 e
example : tests check_8c4a1da34f05_35 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
