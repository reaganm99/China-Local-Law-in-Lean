import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第二条（节选）　本条例所称价格监督检查，是指对商品价格、服务价格和行政事业性收费进行的监督检查活动。
定义的属类与限定语核对
-/
def check_74eb9f6ab263_2 : Rule :=
  ⟨"价格监督检查", "对商品价格、服务价格和行政事业性收费进行", "监督检查活动", []⟩
theorem rule_74eb9f6ab263_2 (e : Evidence) :
    review check_74eb9f6ab263_2 e = .matched ↔ fits check_74eb9f6ab263_2 e :=
  matched_iff check_74eb9f6ab263_2 e
example : tests check_74eb9f6ab263_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三条（节选）　本条例所称工资集体协商，是指职工方与企业方就企业工资分配及相关事项进行平等协商的行为。
定义的属类与限定语核对
-/
def check_872e9c994410_3 : Rule :=
  ⟨"工资集体协商", "职工方与企业方就企业工资分配及相关事项进行平等协商", "行为", []⟩
theorem rule_872e9c994410_3 (e : Evidence) :
    review check_872e9c994410_3 e = .matched ↔ fits check_872e9c994410_3 e :=
  matched_iff check_872e9c994410_3 e
example : tests check_872e9c994410_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第三条（节选）　本条例所称企业民主管理，是指职工依照有关法律、法规的规定，通过职工代表大会、职工大会或者其他民主形式，参与企业管理的活动。
定义的属类与限定语核对
-/
def check_4b53a8c74d37_3 : Rule :=
  ⟨"企业民主管理", "职工依照有关法律、法规的规定，通过职工代表大会、职工大会或者其他民主形式，参与企业管理", "活动", []⟩
theorem rule_4b53a8c74d37_3 (e : Evidence) :
    review check_4b53a8c74d37_3 e = .matched ↔ fits check_4b53a8c74d37_3 e :=
  matched_iff check_4b53a8c74d37_3 e
example : tests check_4b53a8c74d37_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二条（节选）　本条例所称中小企业，是指在本省行政区域内依法设立的符合国家有关中小企业划分标准的各种所有制和各种形式的企业。
定义的属类与限定语核对
-/
def check_4a38d5e67beb_2 : Rule :=
  ⟨"中小企业", "在本省行政区域内依法设立的符合国家有关中小企业划分标准的各种所有制和各种形式", "企业", []⟩
theorem rule_4a38d5e67beb_2 (e : Evidence) :
    review check_4a38d5e67beb_2 e = .matched ↔ fits check_4a38d5e67beb_2 e :=
  matched_iff check_4a38d5e67beb_2 e
example : tests check_4a38d5e67beb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第三条（节选）　本条例所称规范性文件，是指在本行政区域内有关国家机关依照法定权限、程序制定并公开发布，涉及公民、法人和其他组织的权利义务，具有普遍约束力且在一定时期内反复适用的文件。
定义的属类与限定语核对
-/
def check_21c4442da8a2_3 : Rule :=
  ⟨"规范性文件", "在本行政区域内有关国家机关依照法定权限、程序制定并公开发布，涉及公民、法人和其他组织的权利义务，具有普遍约束力且在一定时期内反复适用", "文件", []⟩
theorem rule_21c4442da8a2_3 (e : Evidence) :
    review check_21c4442da8a2_3 e = .matched ↔ fits check_21c4442da8a2_3 e :=
  matched_iff check_21c4442da8a2_3 e
example : tests check_21c4442da8a2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第四十八条（节选）　本条例所称城市供热，是指在城市规划区及其他实行城市化管理的地区内由热源产生的蒸汽、热水通过管网为用户提供生产和生活用热的行为。
定义的属类与限定语核对
-/
def check_0020b69fd860_48 : Rule :=
  ⟨"城市供热", "在城市规划区及其他实行城市化管理的地区内由热源产生的蒸汽、热水通过管网为用户提供生产和生活用热", "行为", []⟩
theorem rule_0020b69fd860_48 (e : Evidence) :
    review check_0020b69fd860_48 e = .matched ↔ fits check_0020b69fd860_48 e :=
  matched_iff check_0020b69fd860_48 e
example : tests check_0020b69fd860_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_64cbf5323ab4_2 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_64cbf5323ab4_2 (e : Evidence) :
    review check_64cbf5323ab4_2 e = .matched ↔ fits check_64cbf5323ab4_2 e :=
  matched_iff check_64cbf5323ab4_2 e
example : tests check_64cbf5323ab4_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第七条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
定义的属类与限定语核对
-/
def check_64cbf5323ab4_7 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务", "自然人", []⟩
theorem rule_64cbf5323ab4_7 (e : Evidence) :
    review check_64cbf5323ab4_7 e = .matched ↔ fits check_64cbf5323ab4_7 e :=
  matched_iff check_64cbf5323ab4_7 e
example : tests check_64cbf5323ab4_7 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第十三条（节选）　本条例所称志愿服务组织，是指依法成立，以开展志愿服务为宗旨的非营利性组织。
定义的属类与限定语核对
-/
def check_64cbf5323ab4_13 : Rule :=
  ⟨"志愿服务组织", "依法成立，以开展志愿服务为宗旨", "非营利性组织", []⟩
theorem rule_64cbf5323ab4_13 (e : Evidence) :
    review check_64cbf5323ab4_13 e = .matched ↔ fits check_64cbf5323ab4_13 e :=
  matched_iff check_64cbf5323ab4_13 e
example : tests check_64cbf5323ab4_13 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十一条（节选）　本条例所称技术贸易单位是指从事技术贸易经营的单位。
定义的属类与限定语核对
-/
def check_7edd109c8392_11 : Rule :=
  ⟨"技术贸易单位", "从事技术贸易经营", "单位", []⟩
theorem rule_7edd109c8392_11 (e : Evidence) :
    review check_7edd109c8392_11 e = .matched ↔ fits check_7edd109c8392_11 e :=
  matched_iff check_7edd109c8392_11 e
example : tests check_7edd109c8392_11 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，推动社会进步的行为。
定义的属类与限定语核对
-/
def check_20b8f0a91543_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，推动社会进步", "行为", []⟩
theorem rule_20b8f0a91543_3 (e : Evidence) :
    review check_20b8f0a91543_3 e = .matched ↔ fits check_20b8f0a91543_3 e :=
  matched_iff check_20b8f0a91543_3 e
example : tests check_20b8f0a91543_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二条（节选）　本条例所称爱国卫生工作是指政府组织领导，全民参与，旨在强化公共卫生意识，提高环境质量、生活质量和公民健康水平，除害防病的群众性社会活动。
定义的属类与限定语核对
-/
def check_e67428e3329d_2 : Rule :=
  ⟨"爱国卫生工作", "政府组织领导，全民参与，旨在强化公共卫生意识，提高环境质量、生活质量和公民健康水平，除害防病", "群众性社会活动", []⟩
theorem rule_e67428e3329d_2 (e : Evidence) :
    review check_e67428e3329d_2 e = .matched ↔ fits check_e67428e3329d_2 e :=
  matched_iff check_e67428e3329d_2 e
example : tests check_e67428e3329d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四十七条（节选）　本条例所称绿色建筑，是指在全寿命期内，节约资源、保护环境、减少污染，提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生的高性能民用建筑。
定义的属类与限定语核对
-/
def check_bed2fa4b6c06_47 : Rule :=
  ⟨"绿色建筑", "在全寿命期内，节约资源、保护环境、减少污染，提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生", "高性能民用建筑", []⟩
theorem rule_bed2fa4b6c06_47 (e : Evidence) :
    review check_bed2fa4b6c06_47 e = .matched ↔ fits check_bed2fa4b6c06_47 e :=
  matched_iff check_bed2fa4b6c06_47 e
example : tests check_bed2fa4b6c06_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_02b3454c6206_3 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_02b3454c6206_3 (e : Evidence) :
    review check_02b3454c6206_3 e = .matched ↔ fits check_02b3454c6206_3 e :=
  matched_iff check_02b3454c6206_3 e
example : tests check_02b3454c6206_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二条（节选）　本条例所称行政执法，是指行政执法机关和行政执法人员在行政管理活动中执行法律、法规、规章的行为。
定义的属类与限定语核对
-/
def check_3c0159d4cd24_2 : Rule :=
  ⟨"行政执法", "行政执法机关和行政执法人员在行政管理活动中执行法律、法规、规章", "行为", []⟩
theorem rule_3c0159d4cd24_2 (e : Evidence) :
    review check_3c0159d4cd24_2 e = .matched ↔ fits check_3c0159d4cd24_2 e :=
  matched_iff check_3c0159d4cd24_2 e
example : tests check_3c0159d4cd24_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
