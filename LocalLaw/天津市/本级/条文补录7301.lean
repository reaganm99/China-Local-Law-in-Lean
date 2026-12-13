import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第三条（节选）　本条例所称工资集体协商，是指企业方与职工方依法就工资、福利等事项进行集体协商，在协商一致的基础上签订工资集体协议的行为。
定义的属类与限定语核对
-/
def check_47fa301e08d2_3 : Rule :=
  ⟨"工资集体协商", "企业方与职工方依法就工资、福利等事项进行集体协商，在协商一致的基础上签订工资集体协议", "行为", []⟩
theorem rule_47fa301e08d2_3 (e : Evidence) :
    review check_47fa301e08d2_3 e = .matched ↔ fits check_47fa301e08d2_3 e :=
  matched_iff check_47fa301e08d2_3 e
example : tests check_47fa301e08d2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第二十四条（节选）　本条例所称公共交通经营者是指从事公共交通经营的单位和个人。
定义的列明主体择一核对
-/
def check_3e00f0a7cfa9_24 : Rule :=
  ⟨"公共交通经营者", "从事公共交通经营", "单位", ["个人"]⟩
theorem rule_3e00f0a7cfa9_24 (e : Evidence) :
    review check_3e00f0a7cfa9_24 e = .matched ↔ fits check_3e00f0a7cfa9_24 e :=
  matched_iff check_3e00f0a7cfa9_24 e
example : tests check_3e00f0a7cfa9_24 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第三条（节选）　本条例所称历史风貌建筑是指建成五十年以上，具有历史、文化、科学、艺术、人文价值，反映时代特色和地域特色的建筑。
定义的属类与限定语核对
-/
def check_69180cb24895_3 : Rule :=
  ⟨"历史风貌建筑", "建成五十年以上，具有历史、文化、科学、艺术、人文价值，反映时代特色和地域特色", "建筑", []⟩
theorem rule_69180cb24895_3 (e : Evidence) :
    review check_69180cb24895_3 e = .matched ↔ fits check_69180cb24895_3 e :=
  matched_iff check_69180cb24895_3 e
example : tests check_69180cb24895_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第十五条（节选）　本条例所称商品房现售，是指房地产开发企业将已经完成所有权初始登记和取得准许交付使用证的商品房出售给购房人，由购房人支付房价款的行为。
定义的属类与限定语核对
-/
def check_9e9379235293_15 : Rule :=
  ⟨"商品房现售", "房地产开发企业将已经完成所有权初始登记和取得准许交付使用证的商品房出售给购房人，由购房人支付房价款", "行为", []⟩
theorem rule_9e9379235293_15 (e : Evidence) :
    review check_9e9379235293_15 e = .matched ↔ fits check_9e9379235293_15 e :=
  matched_iff check_9e9379235293_15 e
example : tests check_9e9379235293_15 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三条（节选）　本条例所称城市供水，是指城市供水企业通过城市供水设施向用水单位和个人（以下统称用户）提供生活、生产和其他用水的行为。
定义的属类与限定语核对
-/
def check_bbd99c4fbf77_3 : Rule :=
  ⟨"城市供水", "城市供水企业通过城市供水设施向用水单位和个人（以下统称用户）提供生活、生产和其他用水", "行为", []⟩
theorem rule_bbd99c4fbf77_3 (e : Evidence) :
    review check_bbd99c4fbf77_3 e = .matched ↔ fits check_bbd99c4fbf77_3 e :=
  matched_iff check_bbd99c4fbf77_3 e
example : tests check_bbd99c4fbf77_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十九条（节选）　本条例所称职工，是指依法与用人单位形成劳动关系并获得一个月以上工资收入的从业人员。
定义的属类与限定语核对
-/
def check_8f06f2d45a09_39 : Rule :=
  ⟨"职工", "依法与用人单位形成劳动关系并获得一个月以上工资收入", "从业人员", []⟩
theorem rule_8f06f2d45a09_39 (e : Evidence) :
    review check_8f06f2d45a09_39 e = .matched ↔ fits check_8f06f2d45a09_39 e :=
  matched_iff check_8f06f2d45a09_39 e
example : tests check_8f06f2d45a09_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第二条（节选）　本条例所称基本农田保护区，是指对基本农田实行特殊保护而依照法定程序划定的区域。
定义的属类与限定语核对
-/
def check_b05ff8383ac8_2 : Rule :=
  ⟨"基本农田保护区", "对基本农田实行特殊保护而依照法定程序划定", "区域", []⟩
theorem rule_b05ff8383ac8_2 (e : Evidence) :
    review check_b05ff8383ac8_2 e = .matched ↔ fits check_b05ff8383ac8_2 e :=
  matched_iff check_b05ff8383ac8_2 e
example : tests check_b05ff8383ac8_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二条（节选）　本办法所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等方式，把种植业、林业、畜牧业、渔业等的科研成果和实用技术，普及应用于农业生产产前、产中、产后全过程的活动。
定义的属类与限定语核对
-/
def check_dbe5e9489fa4_2 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等方式，把种植业、林业、畜牧业、渔业等的科研成果和实用技术，普及应用于农业生产产前、产中、产后全过程", "活动", []⟩
theorem rule_dbe5e9489fa4_2 (e : Evidence) :
    review check_dbe5e9489fa4_2 e = .matched ↔ fits check_dbe5e9489fa4_2 e :=
  matched_iff check_dbe5e9489fa4_2 e
example : tests check_dbe5e9489fa4_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第二条（节选）　本办法所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_cfb3ec064d78_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_cfb3ec064d78_2 (e : Evidence) :
    review check_cfb3ec064d78_2 e = .matched ↔ fits check_cfb3ec064d78_2 e :=
  matched_iff check_cfb3ec064d78_2 e
example : tests check_cfb3ec064d78_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十九条（节选）　本条例所称建设工程交易市场是指为建设工程发包、承包、分包交易活动提供工程信息服务和招标投标活动服务的场所。
定义的属类与限定语核对
-/
def check_11269947277d_19 : Rule :=
  ⟨"建设工程交易市场", "为建设工程发包、承包、分包交易活动提供工程信息服务和招标投标活动服务", "场所", []⟩
theorem rule_11269947277d_19 (e : Evidence) :
    review check_11269947277d_19 e = .matched ↔ fits check_11269947277d_19 e :=
  matched_iff check_11269947277d_19 e
example : tests check_11269947277d_19 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_b53dc4842997_3 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_b53dc4842997_3 (e : Evidence) :
    review check_b53dc4842997_3 e = .matched ↔ fits check_b53dc4842997_3 e :=
  matched_iff check_b53dc4842997_3 e
example : tests check_b53dc4842997_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第五十三条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_2f951d25b636_53 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆", []⟩
theorem rule_2f951d25b636_53 (e : Evidence) :
    review check_2f951d25b636_53 e = .matched ↔ fits check_2f951d25b636_53 e :=
  matched_iff check_2f951d25b636_53 e
example : tests check_2f951d25b636_53 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及其配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_d020bc3e5b24_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及其配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_d020bc3e5b24_3 (e : Evidence) :
    review check_d020bc3e5b24_3 e = .matched ↔ fits check_d020bc3e5b24_3 e :=
  matched_iff check_d020bc3e5b24_3 e
example : tests check_d020bc3e5b24_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十八条（节选）　本条例所称郊野公园，是指位于城市以外，以成片林地、水域、湿地、观赏农业等为主，兼具生态建设、旅游休闲等功能的公共开放区域。
定义的属类与限定语核对
-/
def check_99faa2112e8c_68 : Rule :=
  ⟨"郊野公园", "位于城市以外，以成片林地、水域、湿地、观赏农业等为主，兼具生态建设、旅游休闲等功能", "公共开放区域", []⟩
theorem rule_99faa2112e8c_68 (e : Evidence) :
    review check_99faa2112e8c_68 e = .matched ↔ fits check_99faa2112e8c_68 e :=
  matched_iff check_99faa2112e8c_68 e
example : tests check_99faa2112e8c_68 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第二条（节选）　本规定所称绿色生态屏障管控地区，是指《天津市人民代表大会常务委员会关于加强滨海新区与中心城区中间地带规划管控建设绿色生态屏障的决定》确定的实行规划管控、建设绿色生态屏障的区域。
定义的属类与限定语核对
-/
def check_61ba3e15cbbf_2 : Rule :=
  ⟨"绿色生态屏障管控地区", "《天津市人民代表大会常务委员会关于加强滨海新区与中心城区中间地带规划管控建设绿色生态屏障的决定》确定的实行规划管控、建设绿色生态屏障", "区域", []⟩
theorem rule_61ba3e15cbbf_2 (e : Evidence) :
    review check_61ba3e15cbbf_2 e = .matched ↔ fits check_61ba3e15cbbf_2 e :=
  matched_iff check_61ba3e15cbbf_2 e
example : tests check_61ba3e15cbbf_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第二条（节选）　本条例所称的老年人教育，是指以提高老年人思想道德和科学文化素质，使受教育者增长知识、丰富生活、陶冶情操、增进健康、服务社会为目的所实施的非学历的老年人学校教育和其他形式的老年人教育活动。
定义的属类与限定语核对
-/
def check_6c21e014ad3a_2 : Rule :=
  ⟨"老年人教育", "以提高老年人思想道德和科学文化素质，使受教育者增长知识、丰富生活、陶冶情操、增进健康、服务社会为目的所实施的非学历的老年人学校教育和其他形式", "老年人教育活动", []⟩
theorem rule_6c21e014ad3a_2 (e : Evidence) :
    review check_6c21e014ad3a_2 e = .matched ↔ fits check_6c21e014ad3a_2 e :=
  matched_iff check_6c21e014ad3a_2 e
example : tests check_6c21e014ad3a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
