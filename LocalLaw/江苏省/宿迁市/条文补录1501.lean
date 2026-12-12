import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第五条（节选）　鼓励和支持共青团、妇联等人民团体和各类社会组织为产业工人提供个性化、多样化服务。
鼓励与支持事项
-/
def check_9dd47e6b6c41_5 : Rule := ⟨.both, "", none, "共青团、妇联等人民团体和各类社会组织为产业工人提供个性化、多样化服务"⟩
theorem rule_9dd47e6b6c41_5 (e : Evidence) (c : Claim) :
    review check_9dd47e6b6c41_5 e c = .matchesText ↔ applies check_9dd47e6b6c41_5 e c :=
  matches_iff check_9dd47e6b6c41_5 e c
example : tests check_9dd47e6b6c41_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十五条（节选）　鼓励产业工人参与设备改造、技术创新和工艺创新等活动。
鼓励事项
-/
def check_9dd47e6b6c41_25 : Rule := ⟨.encourage, "", none, "产业工人参与设备改造、技术创新和工艺创新等活动"⟩
theorem rule_9dd47e6b6c41_25 (e : Evidence) (c : Claim) :
    review check_9dd47e6b6c41_25 e c = .matchesText ↔ applies check_9dd47e6b6c41_25 e c :=
  matches_iff check_9dd47e6b6c41_25 e c
example : tests check_9dd47e6b6c41_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第五条（节选）　鼓励相关行业协会、动物保护组织等依法参与养犬普法宣传、培训服务和救助收容等活动。
鼓励事项
-/
def check_c80d78761488_5 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织等依法参与养犬普法宣传、培训服务和救助收容等活动"⟩
theorem rule_c80d78761488_5 (e : Evidence) (c : Claim) :
    review check_c80d78761488_5 e c = .matchesText ↔ applies check_c80d78761488_5 e c :=
  matches_iff check_c80d78761488_5 e c
example : tests check_c80d78761488_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十五条（节选）　鼓励在建设农村公路时同步建设通信、供水、燃气、电力、污水管网等市政公用设施。
鼓励事项
-/
def check_0bdce701464a_15 : Rule := ⟨.encourage, "", none, "在建设农村公路时同步建设通信、供水、燃气、电力、污水管网等市政公用设施"⟩
theorem rule_0bdce701464a_15 (e : Evidence) (c : Claim) :
    review check_0bdce701464a_15 e c = .matchesText ↔ applies check_0bdce701464a_15 e c :=
  matches_iff check_0bdce701464a_15 e c
example : tests check_0bdce701464a_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十七条（节选）　鼓励通过购买服务等方式逐步建立相对稳定的专业养护队伍。
鼓励事项
-/
def check_0bdce701464a_27 : Rule := ⟨.encourage, "", none, "通过购买服务等方式逐步建立相对稳定的专业养护队伍"⟩
theorem rule_0bdce701464a_27 (e : Evidence) (c : Claim) :
    review check_0bdce701464a_27 e c = .matchesText ↔ applies check_0bdce701464a_27 e c :=
  matches_iff check_0bdce701464a_27 e c
example : tests check_0bdce701464a_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第八条（节选）　鼓励单位和个人以公益宣传、志愿服务和捐资捐助等多种形式参与农村水体管护工作。
鼓励事项
-/
def check_29418b13b1a1_8 : Rule := ⟨.encourage, "", none, "单位和个人以公益宣传、志愿服务和捐资捐助等多种形式参与农村水体管护工作"⟩
theorem rule_29418b13b1a1_8 (e : Evidence) (c : Claim) :
    review check_29418b13b1a1_8 e c = .matchesText ↔ applies check_29418b13b1a1_8 e c :=
  matches_iff check_29418b13b1a1_8 e c
example : tests check_29418b13b1a1_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第六条（节选）　鼓励专业机构、专业人士、文化名人、乡贤、志愿者等各方主体依法参与大运河文化遗产保护、传承和利用工作。
鼓励事项
-/
def check_d5a0f0e57234_6 : Rule := ⟨.encourage, "", none, "专业机构、专业人士、文化名人、乡贤、志愿者等各方主体依法参与大运河文化遗产保护、传承和利用工作"⟩
theorem rule_d5a0f0e57234_6 (e : Evidence) (c : Claim) :
    review check_d5a0f0e57234_6 e c = .matchesText ↔ applies check_d5a0f0e57234_6 e c :=
  matches_iff check_d5a0f0e57234_6 e c
example : tests check_d5a0f0e57234_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十一条（节选）　鼓励生产经营单位、工会、行业协会等对在安全生产中取得显著成绩的单位和个人进行奖励。
鼓励事项
-/
def check_e7605cb52c4c_11 : Rule := ⟨.encourage, "", none, "生产经营单位、工会、行业协会等对在安全生产中取得显著成绩的单位和个人进行奖励"⟩
theorem rule_e7605cb52c4c_11 (e : Evidence) (c : Claim) :
    review check_e7605cb52c4c_11 e c = .matchesText ↔ applies check_e7605cb52c4c_11 e c :=
  matches_iff check_e7605cb52c4c_11 e c
example : tests check_e7605cb52c4c_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第十条（节选）　鼓励和支持扶贫、济困、扶老、扶幼、助残、助学、赈灾、环保等慈善公益活动。
鼓励与支持事项
-/
def check_8c9cd573149f_10 : Rule := ⟨.both, "", none, "扶贫、济困、扶老、扶幼、助残、助学、赈灾、环保等慈善公益活动"⟩
theorem rule_8c9cd573149f_10 (e : Evidence) (c : Claim) :
    review check_8c9cd573149f_10 e c = .matchesText ↔ applies check_8c9cd573149f_10 e c :=
  matches_iff check_8c9cd573149f_10 e c
example : tests check_8c9cd573149f_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第二十条（节选）　鼓励和支持单位和个人依法开展志愿服务活动、设立志愿服务组织。
鼓励与支持事项
-/
def check_8c9cd573149f_20 : Rule := ⟨.both, "", none, "单位和个人依法开展志愿服务活动、设立志愿服务组织"⟩
theorem rule_8c9cd573149f_20 (e : Evidence) (c : Claim) :
    review check_8c9cd573149f_20 e c = .matchesText ↔ applies check_8c9cd573149f_20 e c :=
  matches_iff check_8c9cd573149f_20 e c
example : tests check_8c9cd573149f_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第二十一条（节选）　鼓励和支持机关、企业事业单位以及其他组织利用本单位场所、设施设立爱心服务点。
鼓励与支持事项
-/
def check_8c9cd573149f_21 : Rule := ⟨.both, "", none, "机关、企业事业单位以及其他组织利用本单位场所、设施设立爱心服务点"⟩
theorem rule_8c9cd573149f_21 (e : Evidence) (c : Claim) :
    review check_8c9cd573149f_21 e c = .matchesText ↔ applies check_8c9cd573149f_21 e c :=
  matches_iff check_8c9cd573149f_21 e c
example : tests check_8c9cd573149f_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十八条（节选）　鼓励保险机构开发旅游保险产品和服务。
鼓励事项
-/
def check_7bd1d74e24e6_18 : Rule := ⟨.encourage, "", none, "保险机构开发旅游保险产品和服务"⟩
theorem rule_7bd1d74e24e6_18 (e : Evidence) (c : Claim) :
    review check_7bd1d74e24e6_18 e c = .matchesText ↔ applies check_7bd1d74e24e6_18 e c :=
  matches_iff check_7bd1d74e24e6_18 e c
example : tests check_7bd1d74e24e6_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十九条（节选）　鼓励社会资本参与旅游资源开发、旅游公共服务体系建设、旅游项目建设、旅游产品推广等。
鼓励事项
-/
def check_7bd1d74e24e6_19 : Rule := ⟨.encourage, "", none, "社会资本参与旅游资源开发、旅游公共服务体系建设、旅游项目建设、旅游产品推广等"⟩
theorem rule_7bd1d74e24e6_19 (e : Evidence) (c : Claim) :
    review check_7bd1d74e24e6_19 e c = .matchesText ↔ applies check_7bd1d74e24e6_19 e c :=
  matches_iff check_7bd1d74e24e6_19 e c
example : tests check_7bd1d74e24e6_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十条（节选）　鼓励利用荒地、荒坡、荒滩、废弃厂矿等开发旅游项目。
鼓励事项
-/
def check_7bd1d74e24e6_20 : Rule := ⟨.encourage, "", none, "利用荒地、荒坡、荒滩、废弃厂矿等开发旅游项目"⟩
theorem rule_7bd1d74e24e6_20 (e : Evidence) (c : Claim) :
    review check_7bd1d74e24e6_20 e c = .matchesText ↔ applies check_7bd1d74e24e6_20 e c :=
  matches_iff check_7bd1d74e24e6_20 e c
example : tests check_7bd1d74e24e6_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十三条（节选）　鼓励本地旅游特色商品、特色餐饮在景区（点）、游客集散地、高速公路服务区等区域展示和销售。
鼓励事项
-/
def check_7bd1d74e24e6_23 : Rule := ⟨.encourage, "", none, "本地旅游特色商品、特色餐饮在景区（点）、游客集散地、高速公路服务区等区域展示和销售"⟩
theorem rule_7bd1d74e24e6_23 (e : Evidence) (c : Claim) :
    review check_7bd1d74e24e6_23 e c = .matchesText ↔ applies check_7bd1d74e24e6_23 e c :=
  matches_iff check_7bd1d74e24e6_23 e c
example : tests check_7bd1d74e24e6_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十八条（节选）　鼓励旅游经营者开发和培育具有影响力、公众参与性强的特色节庆活动。
鼓励事项
-/
def check_7bd1d74e24e6_28 : Rule := ⟨.encourage, "", none, "旅游经营者开发和培育具有影响力、公众参与性强的特色节庆活动"⟩
theorem rule_7bd1d74e24e6_28 (e : Evidence) (c : Claim) :
    review check_7bd1d74e24e6_28 e c = .matchesText ↔ applies check_7bd1d74e24e6_28 e c :=
  matches_iff check_7bd1d74e24e6_28 e c
example : tests check_7bd1d74e24e6_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十八条（节选）　鼓励雨水收集使用和再生水回用等非传统水源的开发利用。
鼓励事项
-/
def check_ec398fad8ef5_18 : Rule := ⟨.encourage, "", none, "雨水收集使用和再生水回用等非传统水源的开发利用"⟩
theorem rule_ec398fad8ef5_18 (e : Evidence) (c : Claim) :
    review check_ec398fad8ef5_18 e c = .matchesText ↔ applies check_ec398fad8ef5_18 e c :=
  matches_iff check_ec398fad8ef5_18 e c
example : tests check_ec398fad8ef5_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第三十六条（节选）　鼓励在住宅建筑电梯内安装电动自行车进入电梯智能阻止系统。
鼓励事项
-/
def check_f98c956b8467_36 : Rule := ⟨.encourage, "", none, "在住宅建筑电梯内安装电动自行车进入电梯智能阻止系统"⟩
theorem rule_f98c956b8467_36 (e : Evidence) (c : Claim) :
    review check_f98c956b8467_36 e c = .matchesText ↔ applies check_f98c956b8467_36 e c :=
  matches_iff check_f98c956b8467_36 e c
example : tests check_f98c956b8467_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第八条（节选）　鼓励和支持志愿者、志愿服务组织依法开展湿地保护宣传等活动。
鼓励与支持事项
-/
def check_9c2b30aeec61_8 : Rule := ⟨.both, "", none, "志愿者、志愿服务组织依法开展湿地保护宣传等活动"⟩
theorem rule_9c2b30aeec61_8 (e : Evidence) (c : Claim) :
    review check_9c2b30aeec61_8 e c = .matchesText ↔ applies check_9c2b30aeec61_8 e c :=
  matches_iff check_9c2b30aeec61_8 e c
example : tests check_9c2b30aeec61_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第六条（节选）　鼓励居（村）民委员会推动将生活垃圾源头减量、分类投放要求纳入居民公约、村规民约。
鼓励事项
-/
def check_3d363891cc18_6 : Rule := ⟨.encourage, "", none, "居（村）民委员会推动将生活垃圾源头减量、分类投放要求纳入居民公约、村规民约"⟩
theorem rule_3d363891cc18_6 (e : Evidence) (c : Claim) :
    review check_3d363891cc18_6 e c = .matchesText ↔ applies check_3d363891cc18_6 e c :=
  matches_iff check_3d363891cc18_6 e c
example : tests check_3d363891cc18_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第九条（节选）　支持生活垃圾源头减量、分类投放、无害化处置以及再生资源利用等方面新技术、新工艺、新材料和新设备的研发应用。
支持事项
-/
def check_3d363891cc18_9 : Rule := ⟨.support, "", none, "生活垃圾源头减量、分类投放、无害化处置以及再生资源利用等方面新技术、新工艺、新材料和新设备的研发应用"⟩
theorem rule_3d363891cc18_9 (e : Evidence) (c : Claim) :
    review check_3d363891cc18_9 e c = .matchesText ↔ applies check_3d363891cc18_9 e c :=
  matches_iff check_3d363891cc18_9 e c
example : tests check_3d363891cc18_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十二条（节选）　鼓励分类收集、运输、处置可回收物、厨余垃圾和其他垃圾的单位投保相关保险。
鼓励事项
-/
def check_3d363891cc18_32 : Rule := ⟨.encourage, "", none, "分类收集、运输、处置可回收物、厨余垃圾和其他垃圾的单位投保相关保险"⟩
theorem rule_3d363891cc18_32 (e : Evidence) (c : Claim) :
    review check_3d363891cc18_32 e c = .matchesText ↔ applies check_3d363891cc18_32 e c :=
  matches_iff check_3d363891cc18_32 e c
example : tests check_3d363891cc18_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十七条（节选）　鼓励电子商务经营者按照规定使用区域电子商务公共品牌。
鼓励事项
-/
def check_6b46de890ed9_17 : Rule := ⟨.encourage, "", none, "电子商务经营者按照规定使用区域电子商务公共品牌"⟩
theorem rule_6b46de890ed9_17 (e : Evidence) (c : Claim) :
    review check_6b46de890ed9_17 e c = .matchesText ↔ applies check_6b46de890ed9_17 e c :=
  matches_iff check_6b46de890ed9_17 e c
example : tests check_6b46de890ed9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十九条（节选）　支持企业、高等学校、科研机构、相关行业协会等参与电子商务领域有关标准的制定和修订。
支持事项
-/
def check_6b46de890ed9_19 : Rule := ⟨.support, "", none, "企业、高等学校、科研机构、相关行业协会等参与电子商务领域有关标准的制定和修订"⟩
theorem rule_6b46de890ed9_19 (e : Evidence) (c : Claim) :
    review check_6b46de890ed9_19 e c = .matchesText ↔ applies check_6b46de890ed9_19 e c :=
  matches_iff check_6b46de890ed9_19 e c
example : tests check_6b46de890ed9_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十一条（节选）　鼓励企业事业单位、行业协会商会等与社会信用综合管理部门、行业领域信用管理部门开展社会信用信息合作。
鼓励事项
-/
def check_5079ded6f420_21 : Rule := ⟨.encourage, "", none, "企业事业单位、行业协会商会等与社会信用综合管理部门、行业领域信用管理部门开展社会信用信息合作"⟩
theorem rule_5079ded6f420_21 (e : Evidence) (c : Claim) :
    review check_5079ded6f420_21 e c = .matchesText ↔ applies check_5079ded6f420_21 e c :=
  matches_iff check_5079ded6f420_21 e c
example : tests check_5079ded6f420_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十七条（节选）　鼓励金融机构对信用状况良好的主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
鼓励事项
-/
def check_5079ded6f420_37 : Rule := ⟨.encourage, "", none, "金融机构对信用状况良好的主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_5079ded6f420_37 (e : Evidence) (c : Claim) :
    review check_5079ded6f420_37 e c = .matchesText ↔ applies check_5079ded6f420_37 e c :=
  matches_iff check_5079ded6f420_37 e c
example : tests check_5079ded6f420_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第四条（节选）　鼓励将骆马湖水环境保护相关内容纳入村规民约、居民公约、管理规约等。
鼓励事项
-/
def check_2c8c98e524ed_4 : Rule := ⟨.encourage, "", none, "将骆马湖水环境保护相关内容纳入村规民约、居民公约、管理规约等"⟩
theorem rule_2c8c98e524ed_4 (e : Evidence) (c : Claim) :
    review check_2c8c98e524ed_4 e c = .matchesText ↔ applies check_2c8c98e524ed_4 e c :=
  matches_iff check_2c8c98e524ed_4 e c
example : tests check_2c8c98e524ed_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
