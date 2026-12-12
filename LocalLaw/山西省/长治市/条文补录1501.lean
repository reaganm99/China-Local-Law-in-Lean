import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十八条（节选）　鼓励动物保护组织、相关行业协会等社会团体和动物诊疗机构以及爱犬人士积极参与犬只的收容、领养等救助活动。
鼓励事项
-/
def check_9dc1ad2a1490_28 : Rule := ⟨.encourage, "", none, "动物保护组织、相关行业协会等社会团体和动物诊疗机构以及爱犬人士积极参与犬只的收容、领养等救助活动"⟩
theorem rule_9dc1ad2a1490_28 (e : Evidence) (c : Claim) :
    review check_9dc1ad2a1490_28 e c = .matchesText ↔ applies check_9dc1ad2a1490_28 e c :=
  matches_iff check_9dc1ad2a1490_28 e c
example : tests check_9dc1ad2a1490_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第二十五条（节选）　支持社会力量为老年人提供居家适老化改造、适老性产品安装、康复辅助器具配备和使用指导、智慧养老相关硬件和软件安装使用等服务。
支持事项
-/
def check_2a31c16b0e0b_25 : Rule := ⟨.support, "", none, "社会力量为老年人提供居家适老化改造、适老性产品安装、康复辅助器具配备和使用指导、智慧养老相关硬件和软件安装使用等服务"⟩
theorem rule_2a31c16b0e0b_25 (e : Evidence) (c : Claim) :
    review check_2a31c16b0e0b_25 e c = .matchesText ↔ applies check_2a31c16b0e0b_25 e c :=
  matches_iff check_2a31c16b0e0b_25 e c
example : tests check_2a31c16b0e0b_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第二十八条（节选）　支持养老机构多元化、规模化、品牌化、连锁化发展。
支持事项
-/
def check_2a31c16b0e0b_28 : Rule := ⟨.support, "", none, "养老机构多元化、规模化、品牌化、连锁化发展"⟩
theorem rule_2a31c16b0e0b_28 (e : Evidence) (c : Claim) :
    review check_2a31c16b0e0b_28 e c = .matchesText ↔ applies check_2a31c16b0e0b_28 e c :=
  matches_iff check_2a31c16b0e0b_28 e c
example : tests check_2a31c16b0e0b_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十条（节选）　支持符合条件的执业医师和注册护士到养老机构设立的医疗机构和服务场所执业、服务。
支持事项
-/
def check_2a31c16b0e0b_40 : Rule := ⟨.support, "", some "符合条件的", "执业医师和注册护士到养老机构设立的医疗机构和服务场所执业、服务"⟩
theorem rule_2a31c16b0e0b_40 (e : Evidence) (c : Claim) :
    review check_2a31c16b0e0b_40 e c = .matchesText ↔ applies check_2a31c16b0e0b_40 e c :=
  matches_iff check_2a31c16b0e0b_40 e c
example : tests check_2a31c16b0e0b_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十七条（节选）　鼓励国家机关工作人员和企业事业单位职工、在校学生、低龄健康老年人参加养老志愿服务。
鼓励事项
-/
def check_2a31c16b0e0b_47 : Rule := ⟨.encourage, "", none, "国家机关工作人员和企业事业单位职工、在校学生、低龄健康老年人参加养老志愿服务"⟩
theorem rule_2a31c16b0e0b_47 (e : Evidence) (c : Claim) :
    review check_2a31c16b0e0b_47 e c = .matchesText ↔ applies check_2a31c16b0e0b_47 e c :=
  matches_iff check_2a31c16b0e0b_47 e c
example : tests check_2a31c16b0e0b_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第五条（节选）　鼓励社会资金参与城市照明设施的建设和运行维护。
鼓励事项
-/
def check_d4a65dce4aa6_5 : Rule := ⟨.encourage, "", none, "社会资金参与城市照明设施的建设和运行维护"⟩
theorem rule_d4a65dce4aa6_5 (e : Evidence) (c : Claim) :
    review check_d4a65dce4aa6_5 e c = .matchesText ↔ applies check_d4a65dce4aa6_5 e c :=
  matches_iff check_d4a65dce4aa6_5 e c
example : tests check_d4a65dce4aa6_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十三条（节选）　鼓励全社会关心空巢老人、留守儿童、失独家庭、外来务工人员未成年子女、残疾人等特殊群体。
鼓励事项
-/
def check_44829883b391_23 : Rule := ⟨.encourage, "", none, "全社会关心空巢老人、留守儿童、失独家庭、外来务工人员未成年子女、残疾人等特殊群体"⟩
theorem rule_44829883b391_23 (e : Evidence) (c : Claim) :
    review check_44829883b391_23 e c = .matchesText ↔ applies check_44829883b391_23 e c :=
  matches_iff check_44829883b391_23 e c
example : tests check_44829883b391_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十四条（节选）　鼓励公民对需要帮助的人士提供力所能及的问询、指路等帮助。
鼓励事项
-/
def check_44829883b391_24 : Rule := ⟨.encourage, "", none, "公民对需要帮助的人士提供力所能及的问询、指路等帮助"⟩
theorem rule_44829883b391_24 (e : Evidence) (c : Claim) :
    review check_44829883b391_24 e c = .matchesText ↔ applies check_44829883b391_24 e c :=
  matches_iff check_44829883b391_24 e c
example : tests check_44829883b391_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第二十五条（节选）　鼓励和支持机场、车站、码头、医疗机构、大型商场等公共场所配备独立的母婴室、自动体外除颤器等公共设施。
鼓励与支持事项
-/
def check_44829883b391_25 : Rule := ⟨.both, "", none, "机场、车站、码头、医疗机构、大型商场等公共场所配备独立的母婴室、自动体外除颤器等公共设施"⟩
theorem rule_44829883b391_25 (e : Evidence) (c : Claim) :
    review check_44829883b391_25 e c = .matchesText ↔ applies check_44829883b391_25 e c :=
  matches_iff check_44829883b391_25 e c
example : tests check_44829883b391_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十三条（节选）　鼓励煤炭采选企业将矿井水处理达标后优先回用于工业、农业和生态环境用水。
鼓励事项
-/
def check_c4f8107887d8_23 : Rule := ⟨.encourage, "", none, "煤炭采选企业将矿井水处理达标后优先回用于工业、农业和生态环境用水"⟩
theorem rule_c4f8107887d8_23 (e : Evidence) (c : Claim) :
    review check_c4f8107887d8_23 e c = .matchesText ↔ applies check_c4f8107887d8_23 e c :=
  matches_iff check_c4f8107887d8_23 e c
example : tests check_c4f8107887d8_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十五条（节选）　鼓励社会资本参与生活垃圾的分类收集、运输、处理等工作。
鼓励事项
-/
def check_49cfae28f287_15 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾的分类收集、运输、处理等工作"⟩
theorem rule_49cfae28f287_15 (e : Evidence) (c : Claim) :
    review check_49cfae28f287_15 e c = .matchesText ↔ applies check_49cfae28f287_15 e c :=
  matches_iff check_49cfae28f287_15 e c
example : tests check_49cfae28f287_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十一条（节选）　鼓励、支持农村采用厌氧产沼等技术对厨余垃圾进行就地生化处理。
鼓励与支持事项
-/
def check_49cfae28f287_41 : Rule := ⟨.both, "", none, "农村采用厌氧产沼等技术对厨余垃圾进行就地生化处理"⟩
theorem rule_49cfae28f287_41 (e : Evidence) (c : Claim) :
    review check_49cfae28f287_41 e c = .matchesText ↔ applies check_49cfae28f287_41 e c :=
  matches_iff check_49cfae28f287_41 e c
example : tests check_49cfae28f287_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第十六条（节选）　鼓励电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合有关国家标准的电动车。
鼓励事项
-/
def check_f3ddab4cf500_16 : Rule := ⟨.encourage, "", none, "电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合有关国家标准的电动车"⟩
theorem rule_f3ddab4cf500_16 (e : Evidence) (c : Claim) :
    review check_f3ddab4cf500_16 e c = .matchesText ↔ applies check_f3ddab4cf500_16 e c :=
  matches_iff check_f3ddab4cf500_16 e c
example : tests check_f3ddab4cf500_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十四条（节选）　鼓励电动车所有人投保第三者责任保险、人身伤害保险、财产损失保险等保险。
鼓励事项
-/
def check_f3ddab4cf500_34 : Rule := ⟨.encourage, "", none, "电动车所有人投保第三者责任保险、人身伤害保险、财产损失保险等保险"⟩
theorem rule_f3ddab4cf500_34 (e : Evidence) (c : Claim) :
    review check_f3ddab4cf500_34 e c = .matchesText ↔ applies check_f3ddab4cf500_34 e c :=
  matches_iff check_f3ddab4cf500_34 e c
example : tests check_f3ddab4cf500_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第三十三条（节选）　鼓励和支持社会团体、企业事业单位成立义务应急救援组织。
鼓励与支持事项
-/
def check_c8d1b7493e21_33 : Rule := ⟨.both, "", none, "社会团体、企业事业单位成立义务应急救援组织"⟩
theorem rule_c8d1b7493e21_33 (e : Evidence) (c : Claim) :
    review check_c8d1b7493e21_33 e c = .matchesText ↔ applies check_c8d1b7493e21_33 e c :=
  matches_iff check_c8d1b7493e21_33 e c
example : tests check_c8d1b7493e21_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第七条（节选）　鼓励志愿者、志愿服务组织和其他组织开展见义勇为志愿服务活动。
鼓励事项
-/
def check_510a1c28f8af_7 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织和其他组织开展见义勇为志愿服务活动"⟩
theorem rule_510a1c28f8af_7 (e : Evidence) (c : Claim) :
    review check_510a1c28f8af_7 e c = .matchesText ↔ applies check_510a1c28f8af_7 e c :=
  matches_iff check_510a1c28f8af_7 e c
example : tests check_510a1c28f8af_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织向见义勇为专项资金、见义勇为人员捐赠、捐助。
鼓励事项
-/
def check_510a1c28f8af_22 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向见义勇为专项资金、见义勇为人员捐赠、捐助"⟩
theorem rule_510a1c28f8af_22 (e : Evidence) (c : Claim) :
    review check_510a1c28f8af_22 e c = .matchesText ↔ applies check_510a1c28f8af_22 e c :=
  matches_iff check_510a1c28f8af_22 e c
example : tests check_510a1c28f8af_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
