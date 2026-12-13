import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第三条（节选）　本条例所称义务植树，是指公民无报酬的为国家、集体种植树木的活动。
定义的属类与限定语核对
-/
def check_b451e5b27fff_3 : Rule :=
  ⟨"义务植树", "公民无报酬的为国家、集体种植树木", "活动", []⟩
theorem rule_b451e5b27fff_3 (e : Evidence) :
    review check_b451e5b27fff_3 e = .matched ↔ fits check_b451e5b27fff_3 e :=
  matched_iff check_b451e5b27fff_3 e
example : tests check_b451e5b27fff_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第八十五条（节选）　本条例所称养老机构，是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构。
定义的属类与限定语核对
-/
def check_56e31841522b_85 : Rule :=
  ⟨"养老机构", "依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上", "机构", []⟩
theorem rule_56e31841522b_85 (e : Evidence) :
    review check_56e31841522b_85 e = .matched ↔ fits check_56e31841522b_85 e :=
  matched_iff check_56e31841522b_85 e
example : tests check_56e31841522b_85 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三条（节选）　本条例所称规范性文件，是指本省有关国家机关（以下称制定机关）制定的涉及公民、法人和其他组织的权利义务，具有普遍约束力，在一定期限内反复适用的文件。
定义的属类与限定语核对
-/
def check_9e5d8d8cfb92_3 : Rule :=
  ⟨"规范性文件", "本省有关国家机关（以下称制定机关）制定的涉及公民、法人和其他组织的权利义务，具有普遍约束力，在一定期限内反复适用", "文件", []⟩
theorem rule_9e5d8d8cfb92_3 (e : Evidence) :
    review check_9e5d8d8cfb92_3 e = .matched ↔ fits check_9e5d8d8cfb92_3 e :=
  matched_iff check_9e5d8d8cfb92_3 e
example : tests check_9e5d8d8cfb92_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第五十三条（节选）　本条例所称二次供水，是指对超过城乡供水管网正常服务压力要求的建筑物，在入户前再次通过储存、加压等设施向用户提供用水的方式。
定义的属类与限定语核对
-/
def check_447d787a3cf1_53 : Rule :=
  ⟨"二次供水", "对超过城乡供水管网正常服务压力要求的建筑物，在入户前再次通过储存、加压等设施向用户提供用水", "方式", []⟩
theorem rule_447d787a3cf1_53 (e : Evidence) :
    review check_447d787a3cf1_53 e = .matched ↔ fits check_447d787a3cf1_53 e :=
  matched_iff check_447d787a3cf1_53 e
example : tests check_447d787a3cf1_53 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五十三条（节选）　本办法所称学校是指国家举办的实施义务教育的学校。
定义的属类与限定语核对
-/
def check_d8eb20f487d2_53 : Rule :=
  ⟨"学校", "国家举办的实施义务教育", "学校", []⟩
theorem rule_d8eb20f487d2_53 (e : Evidence) :
    review check_d8eb20f487d2_53 e = .matched ↔ fits check_d8eb20f487d2_53 e :=
  matched_iff check_d8eb20f487d2_53 e
example : tests check_d8eb20f487d2_53 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_1baaeea07f40_3 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_1baaeea07f40_3 (e : Evidence) :
    review check_1baaeea07f40_3 e = .matched ↔ fits check_1baaeea07f40_3 e :=
  matched_iff check_1baaeea07f40_3 e
example : tests check_1baaeea07f40_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第六十条（节选）　本条例所称的留守未成年人，是指因父母或者其他监护人外出半年以上，不能得到法定监护的未成年人。
定义的属类与限定语核对
-/
def check_46d6ebc11c89_60 : Rule :=
  ⟨"留守未成年人", "因父母或者其他监护人外出半年以上，不能得到法定监护", "未成年人", []⟩
theorem rule_46d6ebc11c89_60 (e : Evidence) :
    review check_46d6ebc11c89_60 e = .matched ↔ fits check_46d6ebc11c89_60 e :=
  matched_iff check_46d6ebc11c89_60 e
example : tests check_46d6ebc11c89_60 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三条（节选）　本条例所称检验检测，是指依据相关标准、技术规范和方法，利用仪器设备、环境设施等技术条件和专业技能，确定被检对象特性，并出具具有证明作用的数据、结果的活动。
定义的属类与限定语核对
-/
def check_b8e7e3acf88d_3 : Rule :=
  ⟨"检验检测", "依据相关标准、技术规范和方法，利用仪器设备、环境设施等技术条件和专业技能，确定被检对象特性，并出具具有证明作用的数据、结果", "活动", []⟩
theorem rule_b8e7e3acf88d_3 (e : Evidence) :
    review check_b8e7e3acf88d_3 e = .matched ↔ fits check_b8e7e3acf88d_3 e :=
  matched_iff check_b8e7e3acf88d_3 e
example : tests check_b8e7e3acf88d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第五十七条（节选）　本条例所称河道采砂是指在河道管理范围内采挖砂、石的活动。
定义的属类与限定语核对
-/
def check_8acff79b0580_57 : Rule :=
  ⟨"河道采砂", "在河道管理范围内采挖砂、石", "活动", []⟩
theorem rule_8acff79b0580_57 (e : Evidence) :
    review check_8acff79b0580_57 e = .matched ↔ fits check_8acff79b0580_57 e :=
  matched_iff check_8acff79b0580_57 e
example : tests check_8acff79b0580_57 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第五十五条（节选）　本条例所称洪泽湖集水汇水区域，是指淮安市、宿迁市行政区域内废黄河以南、洪泽湖大堤以西、盱眙山脉分水岭以北、苏皖省界以东的区域。
定义的属类与限定语核对
-/
def check_5e510dac9013_55 : Rule :=
  ⟨"洪泽湖集水汇水区域", "淮安市、宿迁市行政区域内废黄河以南、洪泽湖大堤以西、盱眙山脉分水岭以北、苏皖省界以东", "区域", []⟩
theorem rule_5e510dac9013_55 (e : Evidence) :
    review check_5e510dac9013_55 e = .matched ↔ fits check_5e510dac9013_55 e :=
  matched_iff check_5e510dac9013_55 e
example : tests check_5e510dac9013_55 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第七十二条（节选）　本条例所称信用服务机构，是指依法设立，向社会提供信用产品和服务，从事信用评级评价、信用管理咨询、信用调查等相关经营活动的专业服务机构。
定义的属类与限定语核对
-/
def check_1e7b9c7ee0a1_72 : Rule :=
  ⟨"信用服务机构", "依法设立，向社会提供信用产品和服务，从事信用评级评价、信用管理咨询、信用调查等相关经营活动", "专业服务机构", []⟩
theorem rule_1e7b9c7ee0a1_72 (e : Evidence) :
    review check_1e7b9c7ee0a1_72 e = .matched ↔ fits check_1e7b9c7ee0a1_72 e :=
  matched_iff check_1e7b9c7ee0a1_72 e
example : tests check_1e7b9c7ee0a1_72 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第六十条（节选）　本条例所称大型公共建筑，是指单体建筑面积二万平方米以上的公共建筑。
定义的属类与限定语核对
-/
def check_8714c60de370_60 : Rule :=
  ⟨"大型公共建筑", "单体建筑面积二万平方米以上", "公共建筑", []⟩
theorem rule_8714c60de370_60 (e : Evidence) :
    review check_8714c60de370_60 e = .matched ↔ fits check_8714c60de370_60 e :=
  matched_iff check_8714c60de370_60 e
example : tests check_8714c60de370_60 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第二条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_a0eebf2a4b94_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_a0eebf2a4b94_2 (e : Evidence) :
    review check_a0eebf2a4b94_2 e = .matched ↔ fits check_a0eebf2a4b94_2 e :=
  matched_iff check_a0eebf2a4b94_2 e
example : tests check_a0eebf2a4b94_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十七条（节选）　本条例所称当事人，是指与行政行为有利害关系，以自己的名义参与行政程序的公民、法人或者其他组织。
定义的列明主体择一核对
-/
def check_9058c6e11002_17 : Rule :=
  ⟨"当事人", "与行政行为有利害关系，以自己的名义参与行政程序", "公民", ["法人", "其他组织"]⟩
theorem rule_9058c6e11002_17 (e : Evidence) :
    review check_9058c6e11002_17 e = .matched ↔ fits check_9058c6e11002_17 e :=
  matched_iff check_9058c6e11002_17 e
example : tests check_9058c6e11002_17 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零二条（节选）　本条例所称行政检查，是指行政机关依照法定职权和程序，对公民、法人或者其他组织遵守法律、法规、规章和执行行政命令、行政决定的情况进行了解、调查和监督的行政行为。
定义的属类与限定语核对
-/
def check_9058c6e11002_102 : Rule :=
  ⟨"行政检查", "行政机关依照法定职权和程序，对公民、法人或者其他组织遵守法律、法规、规章和执行行政命令、行政决定的情况进行了解、调查和监督", "行政行为", []⟩
theorem rule_9058c6e11002_102 (e : Evidence) :
    review check_9058c6e11002_102 e = .matched ↔ fits check_9058c6e11002_102 e :=
  matched_iff check_9058c6e11002_102 e
example : tests check_9058c6e11002_102 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十四条（节选）　本条例所称行政奖励，是指行政机关依照法定的条件和程序，对为国家和社会作出重大贡献或者模范遵纪守法的公民、法人或者其他组织，给予物质或者精神奖励的行政行为。
定义的属类与限定语核对
-/
def check_9058c6e11002_124 : Rule :=
  ⟨"行政奖励", "行政机关依照法定的条件和程序，对为国家和社会作出重大贡献或者模范遵纪守法的公民、法人或者其他组织，给予物质或者精神奖励", "行政行为", []⟩
theorem rule_9058c6e11002_124 (e : Evidence) :
    review check_9058c6e11002_124 e = .matched ↔ fits check_9058c6e11002_124 e :=
  matched_iff check_9058c6e11002_124 e
example : tests check_9058c6e11002_124 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十条（节选）　本条例所称行政调解，是指由行政机关主持或者主导，通过说服、疏导等方式，促使公民、法人或者其他组织之间以及公民、法人或者其他组织与行政机关之间达成调解协议，依法化解与行政管理职能有关的民事纠纷和行政争议的活动。
定义的属类与限定语核对
-/
def check_9058c6e11002_130 : Rule :=
  ⟨"行政调解", "由行政机关主持或者主导，通过说服、疏导等方式，促使公民、法人或者其他组织之间以及公民、法人或者其他组织与行政机关之间达成调解协议，依法化解与行政管理职能有关的民事纠纷和行政争议", "活动", []⟩
theorem rule_9058c6e11002_130 (e : Evidence) :
    review check_9058c6e11002_130 e = .matched ↔ fits check_9058c6e11002_130 e :=
  matched_iff check_9058c6e11002_130 e
example : tests check_9058c6e11002_130 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十一条（节选）　本条例所称行政裁决，是指行政机关根据公民、法人或者其他组织申请，依据法律、法规授权，居中对与行政管理活动密切相关的民事纠纷进行裁处的行为。
定义的属类与限定语核对
-/
def check_9058c6e11002_141 : Rule :=
  ⟨"行政裁决", "行政机关根据公民、法人或者其他组织申请，依据法律、法规授权，居中对与行政管理活动密切相关的民事纠纷进行裁处", "行为", []⟩
theorem rule_9058c6e11002_141 (e : Evidence) :
    review check_9058c6e11002_141 e = .matched ↔ fits check_9058c6e11002_141 e :=
  matched_iff check_9058c6e11002_141 e
example : tests check_9058c6e11002_141 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四条（节选）　本条例所称邮政普遍服务，是指按照国家规定的业务范围、服务标准，以合理的资费标准，为中华人民共和国境内所有用户持续提供的邮政服务。
定义的属类与限定语核对
-/
def check_9bfbcb0f3f29_4 : Rule :=
  ⟨"邮政普遍服务", "按照国家规定的业务范围、服务标准，以合理的资费标准，为中华人民共和国境内所有用户持续提供", "邮政服务", []⟩
theorem rule_9bfbcb0f3f29_4 (e : Evidence) :
    review check_9bfbcb0f3f29_4 e = .matched ↔ fits check_9bfbcb0f3f29_4 e :=
  matched_iff check_9bfbcb0f3f29_4 e
example : tests check_9bfbcb0f3f29_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
