import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第十二条（节选）　鼓励组织和个人依法参与步行街区历史资源挖掘和建筑活化利用。
鼓励事项
-/
def check_e068ee31c40a_12 : Rule := ⟨.encourage, "", none, "组织和个人依法参与步行街区历史资源挖掘和建筑活化利用"⟩
theorem rule_e068ee31c40a_12 (e : Evidence) (c : Claim) :
    review check_e068ee31c40a_12 e c = .matchesText ↔ applies check_e068ee31c40a_12 e c :=
  matches_iff check_e068ee31c40a_12 e c
example : tests check_e068ee31c40a_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第二十一条（节选）　鼓励步行街区经营者设置体现经营特色、具有艺术性和创意性的个性化户外广告、牌匾标识。
鼓励事项
-/
def check_e068ee31c40a_21 : Rule := ⟨.encourage, "", none, "步行街区经营者设置体现经营特色、具有艺术性和创意性的个性化户外广告、牌匾标识"⟩
theorem rule_e068ee31c40a_21 (e : Evidence) (c : Claim) :
    review check_e068ee31c40a_21 e c = .matchesText ↔ applies check_e068ee31c40a_21 e c :=
  matches_iff check_e068ee31c40a_21 e c
example : tests check_e068ee31c40a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第八条（节选）　鼓励和支持国内外有关组织和个人为保护旧址进行捐赠。
鼓励与支持事项
-/
def check_5b477d01b66e_8 : Rule := ⟨.both, "", none, "国内外有关组织和个人为保护旧址进行捐赠"⟩
theorem rule_5b477d01b66e_8 (e : Evidence) (c : Claim) :
    review check_5b477d01b66e_8 e c = .matchesText ↔ applies check_5b477d01b66e_8 e c :=
  matches_iff check_5b477d01b66e_8 e c
example : tests check_5b477d01b66e_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第九条（节选）　鼓励组织和个人对全民体育健身事业提供捐赠、赞助。
鼓励事项
-/
def check_9caed8fef630_9 : Rule := ⟨.encourage, "", none, "组织和个人对全民体育健身事业提供捐赠、赞助"⟩
theorem rule_9caed8fef630_9 (e : Evidence) (c : Claim) :
    review check_9caed8fef630_9 e c = .matchesText ↔ applies check_9caed8fef630_9 e c :=
  matches_iff check_9caed8fef630_9 e c
example : tests check_9caed8fef630_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十三条（节选）　鼓励机关、企事业单位、社会团体以及其他组织举办滑冰、滑雪、冰球、冰壶、冬泳、雪地足球等具有冰雪特色的冬季体育健身活动。
鼓励事项
-/
def check_9caed8fef630_13 : Rule := ⟨.encourage, "", none, "机关、企事业单位、社会团体以及其他组织举办滑冰、滑雪、冰球、冰壶、冬泳、雪地足球等具有冰雪特色的冬季体育健身活动"⟩
theorem rule_9caed8fef630_13 (e : Evidence) (c : Claim) :
    review check_9caed8fef630_13 e c = .matchesText ↔ applies check_9caed8fef630_13 e c :=
  matches_iff check_9caed8fef630_13 e c
example : tests check_9caed8fef630_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十八条（节选）　鼓励和支持利用历史文化街区、历史文化风貌区、历史院落、历史建筑等开发旅游和文化产业项目。
鼓励与支持事项
-/
def check_826390397154_58 : Rule := ⟨.both, "", none, "利用历史文化街区、历史文化风貌区、历史院落、历史建筑等开发旅游和文化产业项目"⟩
theorem rule_826390397154_58 (e : Evidence) (c : Claim) :
    review check_826390397154_58 e c = .matchesText ↔ applies check_826390397154_58 e c :=
  matches_iff check_826390397154_58 e c
example : tests check_826390397154_58 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第七条（节选）　鼓励社会资金依法参与城市轨道交通建设和运营。
鼓励事项
-/
def check_8bb90a4ad258_7 : Rule := ⟨.encourage, "", none, "社会资金依法参与城市轨道交通建设和运营"⟩
theorem rule_8bb90a4ad258_7 (e : Evidence) (c : Claim) :
    review check_8bb90a4ad258_7 e c = .matchesText ↔ applies check_8bb90a4ad258_7 e c :=
  matches_iff check_8bb90a4ad258_7 e c
example : tests check_8bb90a4ad258_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十条（节选）　鼓励国有、集体单位将本单位闲置的供热场地、厂房、医院、学校等场地优先用于居家养老服务设施建设。
鼓励事项
-/
def check_4e8c88a4fc02_10 : Rule := ⟨.encourage, "", none, "国有、集体单位将本单位闲置的供热场地、厂房、医院、学校等场地优先用于居家养老服务设施建设"⟩
theorem rule_4e8c88a4fc02_10 (e : Evidence) (c : Claim) :
    review check_4e8c88a4fc02_10 e c = .matchesText ↔ applies check_4e8c88a4fc02_10 e c :=
  matches_iff check_4e8c88a4fc02_10 e c
example : tests check_4e8c88a4fc02_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十七条（节选）　鼓励医疗机构、养老机构、物业服务企业、家政服务企业以及其他社会组织和个人将闲置的房屋、场地用于开展居家养老服务。
鼓励事项
-/
def check_4e8c88a4fc02_17 : Rule := ⟨.encourage, "", none, "医疗机构、养老机构、物业服务企业、家政服务企业以及其他社会组织和个人将闲置的房屋、场地用于开展居家养老服务"⟩
theorem rule_4e8c88a4fc02_17 (e : Evidence) (c : Claim) :
    review check_4e8c88a4fc02_17 e c = .matchesText ↔ applies check_4e8c88a4fc02_17 e c :=
  matches_iff check_4e8c88a4fc02_17 e c
example : tests check_4e8c88a4fc02_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十九条（节选）　鼓励公民对需要急救的人员提供必要帮助。
鼓励事项
-/
def check_0f638236db51_19 : Rule := ⟨.encourage, "", none, "公民对需要急救的人员提供必要帮助"⟩
theorem rule_0f638236db51_19 (e : Evidence) (c : Claim) :
    review check_0f638236db51_19 e c = .matchesText ↔ applies check_0f638236db51_19 e c :=
  matches_iff check_0f638236db51_19 e c
example : tests check_0f638236db51_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十条（节选）　鼓励单位和个人参加扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动。
鼓励事项
-/
def check_0f638236db51_20 : Rule := ⟨.encourage, "", none, "单位和个人参加扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动"⟩
theorem rule_0f638236db51_20 (e : Evidence) (c : Claim) :
    review check_0f638236db51_20 e c = .matchesText ↔ applies check_0f638236db51_20 e c :=
  matches_iff check_0f638236db51_20 e c
example : tests check_0f638236db51_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第五条（节选）　鼓励单位和个人向市或者区、县（市）综合档案馆和专业档案馆捐赠其所有的档案。
鼓励事项
-/
def check_0dff670eab84_5 : Rule := ⟨.encourage, "", none, "单位和个人向市或者区、县（市）综合档案馆和专业档案馆捐赠其所有的档案"⟩
theorem rule_0dff670eab84_5 (e : Evidence) (c : Claim) :
    review check_0dff670eab84_5 e c = .matchesText ↔ applies check_0dff670eab84_5 e c :=
  matches_iff check_0dff670eab84_5 e c
example : tests check_0dff670eab84_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十八条（节选）　鼓励单位将厕所免费开放。
鼓励事项
-/
def check_1f3345a79058_18 : Rule := ⟨.encourage, "", none, "单位将厕所免费开放"⟩
theorem rule_1f3345a79058_18 (e : Evidence) (c : Claim) :
    review check_1f3345a79058_18 e c = .matchesText ↔ applies check_1f3345a79058_18 e c :=
  matches_iff check_1f3345a79058_18 e c
example : tests check_1f3345a79058_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第九条（节选）　鼓励社会组织和志愿者开展生活垃圾分类知识的宣传、示范等活动。
鼓励事项
-/
def check_c24cfc0948b1_9 : Rule := ⟨.encourage, "", none, "社会组织和志愿者开展生活垃圾分类知识的宣传、示范等活动"⟩
theorem rule_c24cfc0948b1_9 (e : Evidence) (c : Claim) :
    review check_c24cfc0948b1_9 e c = .matchesText ↔ applies check_c24cfc0948b1_9 e c :=
  matches_iff check_c24cfc0948b1_9 e c
example : tests check_c24cfc0948b1_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第七条（节选）　鼓励社会力量对遗址保护进行捐赠。
鼓励事项
-/
def check_0413cc6581f6_7 : Rule := ⟨.encourage, "", none, "社会力量对遗址保护进行捐赠"⟩
theorem rule_0413cc6581f6_7 (e : Evidence) (c : Claim) :
    review check_0413cc6581f6_7 e c = .matchesText ↔ applies check_0413cc6581f6_7 e c :=
  matches_iff check_0413cc6581f6_7 e c
example : tests check_0413cc6581f6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第七条（节选）　鼓励社会组织和志愿者参与雷电灾害防御知识的宣传活动。
鼓励事项
-/
def check_3f0691cf53a6_7 : Rule := ⟨.encourage, "", none, "社会组织和志愿者参与雷电灾害防御知识的宣传活动"⟩
theorem rule_3f0691cf53a6_7 (e : Evidence) (c : Claim) :
    review check_3f0691cf53a6_7 e c = .matchesText ↔ applies check_3f0691cf53a6_7 e c :=
  matches_iff check_3f0691cf53a6_7 e c
example : tests check_3f0691cf53a6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第十三条（节选）　鼓励保险机构提供符合经济社会发展水平的雷电灾害保险服务。
鼓励事项
-/
def check_3f0691cf53a6_13 : Rule := ⟨.encourage, "", none, "保险机构提供符合经济社会发展水平的雷电灾害保险服务"⟩
theorem rule_3f0691cf53a6_13 (e : Evidence) (c : Claim) :
    review check_3f0691cf53a6_13 e c = .matchesText ↔ applies check_3f0691cf53a6_13 e c :=
  matches_iff check_3f0691cf53a6_13 e c
example : tests check_3f0691cf53a6_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
