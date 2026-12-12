import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第八条（节选）　支持有条件的乡镇和农村社区配套建设供热设施。
支持事项
-/
def check_baf467034e26_8 : Rule := ⟨.support, "", some "有条件的", "乡镇和农村社区配套建设供热设施"⟩
theorem rule_baf467034e26_8 (e : Evidence) (c : Claim) :
    review check_baf467034e26_8 e c = .matchesText ↔ applies check_baf467034e26_8 e c :=
  matches_iff check_baf467034e26_8 e c
example : tests check_baf467034e26_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第六条（节选）　鼓励各类市场主体参与停车设施的建设、运营、维护、保养等工作。
鼓励事项
-/
def check_7604100afbcc_6 : Rule := ⟨.encourage, "", none, "各类市场主体参与停车设施的建设、运营、维护、保养等工作"⟩
theorem rule_7604100afbcc_6 (e : Evidence) (c : Claim) :
    review check_7604100afbcc_6 e c = .matchesText ↔ applies check_7604100afbcc_6 e c :=
  matches_iff check_7604100afbcc_6 e c
example : tests check_7604100afbcc_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十条（节选）　支持建设停车楼、地下停车场、机械停车库等集约化停车设施。
支持事项
-/
def check_7604100afbcc_10 : Rule := ⟨.support, "", none, "建设停车楼、地下停车场、机械停车库等集约化停车设施"⟩
theorem rule_7604100afbcc_10 (e : Evidence) (c : Claim) :
    review check_7604100afbcc_10 e c = .matchesText ↔ applies check_7604100afbcc_10 e c :=
  matches_iff check_7604100afbcc_10 e c
example : tests check_7604100afbcc_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二十条（节选）　支持村民委员会、居民委员会、业主委员会、物业服务企业等在居住小区利用合理空间依法设置非机动车停放点。
支持事项
-/
def check_7604100afbcc_20 : Rule := ⟨.support, "", none, "村民委员会、居民委员会、业主委员会、物业服务企业等在居住小区利用合理空间依法设置非机动车停放点"⟩
theorem rule_7604100afbcc_20 (e : Evidence) (c : Claim) :
    review check_7604100afbcc_20 e c = .matchesText ↔ applies check_7604100afbcc_20 e c :=
  matches_iff check_7604100afbcc_20 e c
example : tests check_7604100afbcc_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第十一条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_c99f1a381330_11 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_c99f1a381330_11 (e : Evidence) (c : Claim) :
    review check_c99f1a381330_11 e c = .matchesText ↔ applies check_c99f1a381330_11 e c :=
  matches_iff check_c99f1a381330_11 e c
example : tests check_c99f1a381330_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十三条（节选）　鼓励委托有关专家、教学科研单位、社会组织等进行评估。
鼓励事项
-/
def check_deea71102baa_53 : Rule := ⟨.encourage, "", none, "委托有关专家、教学科研单位、社会组织等进行评估"⟩
theorem rule_deea71102baa_53 (e : Evidence) (c : Claim) :
    review check_deea71102baa_53 e c = .matchesText ↔ applies check_deea71102baa_53 e c :=
  matches_iff check_deea71102baa_53 e c
example : tests check_deea71102baa_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十六条（节选）　鼓励运用人工智能、虚拟现实等信息技术手段对大汶口文化遗址进行数据采集、复原展示、创新利用。
鼓励事项
-/
def check_99aad82d84eb_26 : Rule := ⟨.encourage, "", none, "运用人工智能、虚拟现实等信息技术手段对大汶口文化遗址进行数据采集、复原展示、创新利用"⟩
theorem rule_99aad82d84eb_26 (e : Evidence) (c : Claim) :
    review check_99aad82d84eb_26 e c = .matchesText ↔ applies check_99aad82d84eb_26 e c :=
  matches_iff check_99aad82d84eb_26 e c
example : tests check_99aad82d84eb_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十七条（节选）　支持医疗卫生机构设立养老机构、设置老年病专科和门诊。
支持事项
-/
def check_640fdb30557a_27 : Rule := ⟨.support, "", none, "医疗卫生机构设立养老机构、设置老年病专科和门诊"⟩
theorem rule_640fdb30557a_27 (e : Evidence) (c : Claim) :
    review check_640fdb30557a_27 e c = .matchesText ↔ applies check_640fdb30557a_27 e c :=
  matches_iff check_640fdb30557a_27 e c
example : tests check_640fdb30557a_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十八条（节选）　鼓励、支持金融和商业保险机构开发与长期护理相衔接的金融和保险产品。
鼓励与支持事项
-/
def check_640fdb30557a_28 : Rule := ⟨.both, "", none, "金融和商业保险机构开发与长期护理相衔接的金融和保险产品"⟩
theorem rule_640fdb30557a_28 (e : Evidence) (c : Claim) :
    review check_640fdb30557a_28 e c = .matchesText ↔ applies check_640fdb30557a_28 e c :=
  matches_iff check_640fdb30557a_28 e c
example : tests check_640fdb30557a_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十九条（节选）　鼓励志愿服务组织、志愿者为老年人提供基础生活、精神慰藉、特殊需求等相关服务。
鼓励事项
-/
def check_640fdb30557a_29 : Rule := ⟨.encourage, "", none, "志愿服务组织、志愿者为老年人提供基础生活、精神慰藉、特殊需求等相关服务"⟩
theorem rule_640fdb30557a_29 (e : Evidence) (c : Claim) :
    review check_640fdb30557a_29 e c = .matchesText ↔ applies check_640fdb30557a_29 e c :=
  matches_iff check_640fdb30557a_29 e c
example : tests check_640fdb30557a_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第四条（节选）　鼓励单位和个人积极参与与之能力相适应的志愿服务活动。
鼓励事项
-/
def check_bac16612ad55_4 : Rule := ⟨.encourage, "", none, "单位和个人积极参与与之能力相适应的志愿服务活动"⟩
theorem rule_bac16612ad55_4 (e : Evidence) (c : Claim) :
    review check_bac16612ad55_4 e c = .matchesText ↔ applies check_bac16612ad55_4 e c :=
  matches_iff check_bac16612ad55_4 e c
example : tests check_bac16612ad55_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十三条（节选）　鼓励高等学校、科研院所和社会组织开展志愿服务相关研究。
鼓励事项
-/
def check_bac16612ad55_13 : Rule := ⟨.encourage, "", none, "高等学校、科研院所和社会组织开展志愿服务相关研究"⟩
theorem rule_bac16612ad55_13 (e : Evidence) (c : Claim) :
    review check_bac16612ad55_13 e c = .matchesText ↔ applies check_bac16612ad55_13 e c :=
  matches_iff check_bac16612ad55_13 e c
example : tests check_bac16612ad55_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十八条（节选）　鼓励具备医学、心理、法律、科技、文艺、体育等专业知识、技能的志愿者积极参与相关专业志愿服务活动。
鼓励事项
-/
def check_bac16612ad55_18 : Rule := ⟨.encourage, "", none, "具备医学、心理、法律、科技、文艺、体育等专业知识、技能的志愿者积极参与相关专业志愿服务活动"⟩
theorem rule_bac16612ad55_18 (e : Evidence) (c : Claim) :
    review check_bac16612ad55_18 e c = .matchesText ↔ applies check_bac16612ad55_18 e c :=
  matches_iff check_bac16612ad55_18 e c
example : tests check_bac16612ad55_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十五条（节选）　鼓励乡镇、街道、城乡社区及有关单位为志愿服务组织提供服务场所等公共资源。
鼓励事项
-/
def check_bac16612ad55_25 : Rule := ⟨.encourage, "", none, "乡镇、街道、城乡社区及有关单位为志愿服务组织提供服务场所等公共资源"⟩
theorem rule_bac16612ad55_25 (e : Evidence) (c : Claim) :
    review check_bac16612ad55_25 e c = .matchesText ↔ applies check_bac16612ad55_25 e c :=
  matches_iff check_bac16612ad55_25 e c
example : tests check_bac16612ad55_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十六条（节选）　鼓励志愿服务组织使用全市统一的志愿服务标志。
鼓励事项
-/
def check_bac16612ad55_26 : Rule := ⟨.encourage, "", none, "志愿服务组织使用全市统一的志愿服务标志"⟩
theorem rule_bac16612ad55_26 (e : Evidence) (c : Claim) :
    review check_bac16612ad55_26 e c = .matchesText ↔ applies check_bac16612ad55_26 e c :=
  matches_iff check_bac16612ad55_26 e c
example : tests check_bac16612ad55_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第三十条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_bac16612ad55_30 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_bac16612ad55_30 (e : Evidence) (c : Claim) :
    review check_bac16612ad55_30 e c = .matchesText ↔ applies check_bac16612ad55_30 e c :=
  matches_iff check_bac16612ad55_30 e c
example : tests check_bac16612ad55_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十六条（节选）　鼓励单位和个人开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动。
鼓励事项
-/
def check_b547e52de0d2_26 : Rule := ⟨.encourage, "", none, "单位和个人开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动"⟩
theorem rule_b547e52de0d2_26 (e : Evidence) (c : Claim) :
    review check_b547e52de0d2_26 e c = .matchesText ↔ applies check_b547e52de0d2_26 e c :=
  matches_iff check_b547e52de0d2_26 e c
example : tests check_b547e52de0d2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十七条（节选）　鼓励企业、个人参与设计、制作与城市景观相融合、与城市历史文化相承接、与市民接受方式和欣赏习惯相契合的公益广告。
鼓励事项
-/
def check_b547e52de0d2_27 : Rule := ⟨.encourage, "", none, "企业、个人参与设计、制作与城市景观相融合、与城市历史文化相承接、与市民接受方式和欣赏习惯相契合的公益广告"⟩
theorem rule_b547e52de0d2_27 (e : Evidence) (c : Claim) :
    review check_b547e52de0d2_27 e c = .matchesText ↔ applies check_b547e52de0d2_27 e c :=
  matches_iff check_b547e52de0d2_27 e c
example : tests check_b547e52de0d2_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十八条（节选）　鼓励单位和个人向见义勇为基金会、见义勇为人员进行捐赠或者捐助。
鼓励事项
-/
def check_b547e52de0d2_28 : Rule := ⟨.encourage, "", none, "单位和个人向见义勇为基金会、见义勇为人员进行捐赠或者捐助"⟩
theorem rule_b547e52de0d2_28 (e : Evidence) (c : Claim) :
    review check_b547e52de0d2_28 e c = .matchesText ↔ applies check_b547e52de0d2_28 e c :=
  matches_iff check_b547e52de0d2_28 e c
example : tests check_b547e52de0d2_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十条（节选）　鼓励支持单位、个人参与志愿服务活动。
鼓励与支持事项
-/
def check_b547e52de0d2_30 : Rule := ⟨.both, "", none, "单位、个人参与志愿服务活动"⟩
theorem rule_b547e52de0d2_30 (e : Evidence) (c : Claim) :
    review check_b547e52de0d2_30 e c = .matchesText ↔ applies check_b547e52de0d2_30 e c :=
  matches_iff check_b547e52de0d2_30 e c
example : tests check_b547e52de0d2_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十二条（节选）　鼓励全社会关爱空巢老人、留守儿童、困境儿童、失独家庭、残疾人和外来务工人员的未成年子女。
鼓励事项
-/
def check_b547e52de0d2_32 : Rule := ⟨.encourage, "", none, "全社会关爱空巢老人、留守儿童、困境儿童、失独家庭、残疾人和外来务工人员的未成年子女"⟩
theorem rule_b547e52de0d2_32 (e : Evidence) (c : Claim) :
    review check_b547e52de0d2_32 e c = .matchesText ↔ applies check_b547e52de0d2_32 e c :=
  matches_iff check_b547e52de0d2_32 e c
example : tests check_b547e52de0d2_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十二条（节选）　鼓励国家机关、企业事业单位、社会团体和其他组织对其职工、成员的文明行为进行奖励。
鼓励事项
-/
def check_b547e52de0d2_42 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体和其他组织对其职工、成员的文明行为进行奖励"⟩
theorem rule_b547e52de0d2_42 (e : Evidence) (c : Claim) :
    review check_b547e52de0d2_42 e c = .matchesText ↔ applies check_b547e52de0d2_42 e c :=
  matches_iff check_b547e52de0d2_42 e c
example : tests check_b547e52de0d2_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十三条（节选）　鼓励有条件的企业牵头建设特色产业园区。
鼓励事项
-/
def check_54774c10cd03_13 : Rule := ⟨.encourage, "", some "有条件的", "企业牵头建设特色产业园区"⟩
theorem rule_54774c10cd03_13 (e : Evidence) (c : Claim) :
    review check_54774c10cd03_13 e c = .matchesText ↔ applies check_54774c10cd03_13 e c :=
  matches_iff check_54774c10cd03_13 e c
example : tests check_54774c10cd03_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十七条（节选）　支持新型工业化企业通过首发上市和发行公司债、企业债、非金融企业债务融资工具等公司信用类债券进行融资。
支持事项
-/
def check_54774c10cd03_27 : Rule := ⟨.support, "", none, "新型工业化企业通过首发上市和发行公司债、企业债、非金融企业债务融资工具等公司信用类债券进行融资"⟩
theorem rule_54774c10cd03_27 (e : Evidence) (c : Claim) :
    review check_54774c10cd03_27 e c = .matchesText ↔ applies check_54774c10cd03_27 e c :=
  matches_iff check_54774c10cd03_27 e c
example : tests check_54774c10cd03_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第八条（节选）　鼓励保险机构开展汶阳田保护相关保险业务。
鼓励事项
-/
def check_cc68abffa4dd_8 : Rule := ⟨.encourage, "", none, "保险机构开展汶阳田保护相关保险业务"⟩
theorem rule_cc68abffa4dd_8 (e : Evidence) (c : Claim) :
    review check_cc68abffa4dd_8 e c = .matchesText ↔ applies check_cc68abffa4dd_8 e c :=
  matches_iff check_cc68abffa4dd_8 e c
example : tests check_cc68abffa4dd_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第十二条（节选）　鼓励社会组织和个人无偿提供临时献血场所。
鼓励事项
-/
def check_9d554cd35a04_12 : Rule := ⟨.encourage, "", none, "社会组织和个人无偿提供临时献血场所"⟩
theorem rule_9d554cd35a04_12 (e : Evidence) (c : Claim) :
    review check_9d554cd35a04_12 e c = .matchesText ↔ applies check_9d554cd35a04_12 e c :=
  matches_iff check_9d554cd35a04_12 e c
example : tests check_9d554cd35a04_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第十三条（节选）　鼓励国家机关、国有企业事业单位、社会团体、社会组织及其他组织成立无偿献血志愿服务组织。
鼓励事项
-/
def check_9d554cd35a04_13 : Rule := ⟨.encourage, "", none, "国家机关、国有企业事业单位、社会团体、社会组织及其他组织成立无偿献血志愿服务组织"⟩
theorem rule_9d554cd35a04_13 (e : Evidence) (c : Claim) :
    review check_9d554cd35a04_13 e c = .matchesText ↔ applies check_9d554cd35a04_13 e c :=
  matches_iff check_9d554cd35a04_13 e c
example : tests check_9d554cd35a04_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第八条（节选）　鼓励通过社会帮扶、捐资、捐赠等方式治理农村垃圾。
鼓励事项
-/
def check_0b36fc171dda_8 : Rule := ⟨.encourage, "", none, "通过社会帮扶、捐资、捐赠等方式治理农村垃圾"⟩
theorem rule_0b36fc171dda_8 (e : Evidence) (c : Claim) :
    review check_0b36fc171dda_8 e c = .matchesText ↔ applies check_0b36fc171dda_8 e c :=
  matches_iff check_0b36fc171dda_8 e c
example : tests check_0b36fc171dda_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第三十六条（节选）　鼓励果蔬生产基地、果蔬批发市场、集贸市场配置果蔬菜皮就地处理设施。
鼓励事项
-/
def check_0b36fc171dda_36 : Rule := ⟨.encourage, "", none, "果蔬生产基地、果蔬批发市场、集贸市场配置果蔬菜皮就地处理设施"⟩
theorem rule_0b36fc171dda_36 (e : Evidence) (c : Claim) :
    review check_0b36fc171dda_36 e c = .matchesText ↔ applies check_0b36fc171dda_36 e c :=
  matches_iff check_0b36fc171dda_36 e c
example : tests check_0b36fc171dda_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第八条（节选）　鼓励和支持企事业单位、社会组织、村（社区）和个人参与泰山景区生态保护工作。
鼓励与支持事项
-/
def check_5d28ef99fd9b_8 : Rule := ⟨.both, "", none, "企事业单位、社会组织、村（社区）和个人参与泰山景区生态保护工作"⟩
theorem rule_5d28ef99fd9b_8 (e : Evidence) (c : Claim) :
    review check_5d28ef99fd9b_8 e c = .matchesText ↔ applies check_5d28ef99fd9b_8 e c :=
  matches_iff check_5d28ef99fd9b_8 e c
example : tests check_5d28ef99fd9b_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
