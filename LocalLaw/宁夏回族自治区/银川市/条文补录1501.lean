import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十一条（节选）　鼓励非公有制经济组织与不同地区、不同所有制的企业联合经营、参股控股经营或者租赁、承包、购买、兼并其他所有制企业。
鼓励事项
-/
def check_00995239f6f3_21 : Rule := ⟨.encourage, "", none, "非公有制经济组织与不同地区、不同所有制的企业联合经营、参股控股经营或者租赁、承包、购买、兼并其他所有制企业"⟩
theorem rule_00995239f6f3_21 (e : Evidence) (c : Claim) :
    review check_00995239f6f3_21 e c = .matchesText ↔ applies check_00995239f6f3_21 e c :=
  matches_iff check_00995239f6f3_21 e c
example : tests check_00995239f6f3_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十九条（节选）　鼓励非公有制经济组织聘用大中专毕业生及国有、集体企业的下岗职工。
鼓励事项
-/
def check_00995239f6f3_29 : Rule := ⟨.encourage, "", none, "非公有制经济组织聘用大中专毕业生及国有、集体企业的下岗职工"⟩
theorem rule_00995239f6f3_29 (e : Evidence) (c : Claim) :
    review check_00995239f6f3_29 e c = .matchesText ↔ applies check_00995239f6f3_29 e c :=
  matches_iff check_00995239f6f3_29 e c
example : tests check_00995239f6f3_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第五条（节选）　鼓励引导社会资本参与停车场建设。
鼓励事项
-/
def check_ed070bb04c60_5 : Rule := ⟨.encourage, "", none, "引导社会资本参与停车场建设"⟩
theorem rule_ed070bb04c60_5 (e : Evidence) (c : Claim) :
    review check_ed070bb04c60_5 e c = .matchesText ↔ applies check_ed070bb04c60_5 e c :=
  matches_iff check_ed070bb04c60_5 e c
example : tests check_ed070bb04c60_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第二十条（节选）　鼓励非经营性停车场和向社会开放的专用停车场接入智慧停车管理系统。
鼓励事项
-/
def check_ed070bb04c60_20 : Rule := ⟨.encourage, "", none, "非经营性停车场和向社会开放的专用停车场接入智慧停车管理系统"⟩
theorem rule_ed070bb04c60_20 (e : Evidence) (c : Claim) :
    review check_ed070bb04c60_20 e c = .matchesText ↔ applies check_ed070bb04c60_20 e c :=
  matches_iff check_ed070bb04c60_20 e c
example : tests check_ed070bb04c60_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十五条（节选）　鼓励文化体育类社会团体依法开展多种形式的全民健身活动和比赛、培养专业人才、传授专项技能、传播专门知识。
鼓励事项
-/
def check_4e84499d2e10_15 : Rule := ⟨.encourage, "", none, "文化体育类社会团体依法开展多种形式的全民健身活动和比赛、培养专业人才、传授专项技能、传播专门知识"⟩
theorem rule_4e84499d2e10_15 (e : Evidence) (c : Claim) :
    review check_4e84499d2e10_15 e c = .matchesText ↔ applies check_4e84499d2e10_15 e c :=
  matches_iff check_4e84499d2e10_15 e c
example : tests check_4e84499d2e10_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十七条（节选）　鼓励国家机关、企业事业单位、社会团体和其他组织的体育设施免费或者低收费向公众开放。
鼓励事项
-/
def check_4e84499d2e10_27 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体和其他组织的体育设施免费或者低收费向公众开放"⟩
theorem rule_4e84499d2e10_27 (e : Evidence) (c : Claim) :
    review check_4e84499d2e10_27 e c = .matchesText ↔ applies check_4e84499d2e10_27 e c :=
  matches_iff check_4e84499d2e10_27 e c
example : tests check_4e84499d2e10_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第九条（节选）　鼓励利用荒滩、荒地、废弃地、垃圾填埋场等场所建造公园。
鼓励事项
-/
def check_136b1c01fea5_9 : Rule := ⟨.encourage, "", none, "利用荒滩、荒地、废弃地、垃圾填埋场等场所建造公园"⟩
theorem rule_136b1c01fea5_9 (e : Evidence) (c : Claim) :
    review check_136b1c01fea5_9 e c = .matchesText ↔ applies check_136b1c01fea5_9 e c :=
  matches_iff check_136b1c01fea5_9 e c
example : tests check_136b1c01fea5_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十七条（节选）　鼓励具备条件的相关行业协会、动物保护组织等依法成立的社会团体开展犬只收容、领养工作。
鼓励事项
-/
def check_16373920787c_27 : Rule := ⟨.encourage, "", some "具备条件的", "相关行业协会、动物保护组织等依法成立的社会团体开展犬只收容、领养工作"⟩
theorem rule_16373920787c_27 (e : Evidence) (c : Claim) :
    review check_16373920787c_27 e c = .matchesText ↔ applies check_16373920787c_27 e c :=
  matches_iff check_16373920787c_27 e c
example : tests check_16373920787c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第七条（节选）　鼓励单位和个人以捐赠、资助、提供技术服务、志愿服务等方式参与历史文化名城保护与利用工作。
鼓励事项
-/
def check_c0619fd4103b_7 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、提供技术服务、志愿服务等方式参与历史文化名城保护与利用工作"⟩
theorem rule_c0619fd4103b_7 (e : Evidence) (c : Claim) :
    review check_c0619fd4103b_7 e c = .matchesText ↔ applies check_c0619fd4103b_7 e c :=
  matches_iff check_c0619fd4103b_7 e c
example : tests check_c0619fd4103b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第七条（节选）　鼓励基层群众性自治组织、社会组织、公共场所管理者、业主委员会、物业服务人、志愿者等开展噪声污染防治法律法规和知识的宣传。
鼓励事项
-/
def check_7ce56fcc2d7c_7 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、社会组织、公共场所管理者、业主委员会、物业服务人、志愿者等开展噪声污染防治法律法规和知识的宣传"⟩
theorem rule_7ce56fcc2d7c_7 (e : Evidence) (c : Claim) :
    review check_7ce56fcc2d7c_7 e c = .matchesText ↔ applies check_7ce56fcc2d7c_7 e c :=
  matches_iff check_7ce56fcc2d7c_7 e c
example : tests check_7ce56fcc2d7c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第九条（节选）　鼓励市场主体通过投资、建设、运营城市更新项目等方式参与城市更新。
鼓励事项
-/
def check_919a965d6b6f_9 : Rule := ⟨.encourage, "", none, "市场主体通过投资、建设、运营城市更新项目等方式参与城市更新"⟩
theorem rule_919a965d6b6f_9 (e : Evidence) (c : Claim) :
    review check_919a965d6b6f_9 e c = .matchesText ↔ applies check_919a965d6b6f_9 e c :=
  matches_iff check_919a965d6b6f_9 e c
example : tests check_919a965d6b6f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十四条（节选）　支持国有资本、社会资本盘活存量资产。
支持事项
-/
def check_919a965d6b6f_24 : Rule := ⟨.support, "", none, "国有资本、社会资本盘活存量资产"⟩
theorem rule_919a965d6b6f_24 (e : Evidence) (c : Claim) :
    review check_919a965d6b6f_24 e c = .matchesText ↔ applies check_919a965d6b6f_24 e c :=
  matches_iff check_919a965d6b6f_24 e c
example : tests check_919a965d6b6f_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第三条（节选）　鼓励单位和个人以投资捐赠、认建认养、抚育管护等方式参与城市绿化。
鼓励事项
-/
def check_9a474c6cf8a8_3 : Rule := ⟨.encourage, "", none, "单位和个人以投资捐赠、认建认养、抚育管护等方式参与城市绿化"⟩
theorem rule_9a474c6cf8a8_3 (e : Evidence) (c : Claim) :
    review check_9a474c6cf8a8_3 e c = .matchesText ↔ applies check_9a474c6cf8a8_3 e c :=
  matches_iff check_9a474c6cf8a8_3 e c
example : tests check_9a474c6cf8a8_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十六条（节选）　鼓励道路工程的建设单位优先选用建筑垃圾作为路基垫层。
鼓励事项
-/
def check_254ddd4837d0_26 : Rule := ⟨.encourage, "", none, "道路工程的建设单位优先选用建筑垃圾作为路基垫层"⟩
theorem rule_254ddd4837d0_26 (e : Evidence) (c : Claim) :
    review check_254ddd4837d0_26 e c = .matchesText ↔ applies check_254ddd4837d0_26 e c :=
  matches_iff check_254ddd4837d0_26 e c
example : tests check_254ddd4837d0_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第二十条（节选）　鼓励文化、体育、卫生、公共交通等公共服务机构对有良好志愿服务记录的志愿者给予优待。
鼓励事项
-/
def check_ce6b0e3ee5d8_20 : Rule := ⟨.encourage, "", none, "文化、体育、卫生、公共交通等公共服务机构对有良好志愿服务记录的志愿者给予优待"⟩
theorem rule_ce6b0e3ee5d8_20 (e : Evidence) (c : Claim) :
    review check_ce6b0e3ee5d8_20 e c = .matchesText ↔ applies check_ce6b0e3ee5d8_20 e c :=
  matches_iff check_ce6b0e3ee5d8_20 e c
example : tests check_ce6b0e3ee5d8_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十三条（节选）　鼓励和支持开展文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动。
鼓励与支持事项
-/
def check_c8cd96b0ebe2_13 : Rule := ⟨.both, "", none, "开展文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动"⟩
theorem rule_c8cd96b0ebe2_13 (e : Evidence) (c : Claim) :
    review check_c8cd96b0ebe2_13 e c = .matchesText ↔ applies check_c8cd96b0ebe2_13 e c :=
  matches_iff check_c8cd96b0ebe2_13 e c
example : tests check_c8cd96b0ebe2_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十四条（节选）　鼓励和支持开展道德模范、最美银川人、优秀志愿者、日行一善等评选活动。
鼓励与支持事项
-/
def check_c8cd96b0ebe2_14 : Rule := ⟨.both, "", none, "开展道德模范、最美银川人、优秀志愿者、日行一善等评选活动"⟩
theorem rule_c8cd96b0ebe2_14 (e : Evidence) (c : Claim) :
    review check_c8cd96b0ebe2_14 e c = .matchesText ↔ applies check_c8cd96b0ebe2_14 e c :=
  matches_iff check_c8cd96b0ebe2_14 e c
example : tests check_c8cd96b0ebe2_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十五条（节选）　鼓励和支持单位和个人主动参加赈灾、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动。
鼓励与支持事项
-/
def check_c8cd96b0ebe2_15 : Rule := ⟨.both, "", none, "单位和个人主动参加赈灾、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动"⟩
theorem rule_c8cd96b0ebe2_15 (e : Evidence) (c : Claim) :
    review check_c8cd96b0ebe2_15 e c = .matchesText ↔ applies check_c8cd96b0ebe2_15 e c :=
  matches_iff check_c8cd96b0ebe2_15 e c
example : tests check_c8cd96b0ebe2_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十一条（节选）　鼓励和支持用人单位在同等条件下优先录用和聘用道德模范、最美银川人、优秀志愿者等先进人物。
鼓励与支持事项
-/
def check_c8cd96b0ebe2_21 : Rule := ⟨.both, "", none, "用人单位在同等条件下优先录用和聘用道德模范、最美银川人、优秀志愿者等先进人物"⟩
theorem rule_c8cd96b0ebe2_21 (e : Evidence) (c : Claim) :
    review check_c8cd96b0ebe2_21 e c = .matchesText ↔ applies check_c8cd96b0ebe2_21 e c :=
  matches_iff check_c8cd96b0ebe2_21 e c
example : tests check_c8cd96b0ebe2_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十三条（节选）　鼓励工业园区与再生水生产运营单位开展供水合作。
鼓励事项
-/
def check_7a952116babf_33 : Rule := ⟨.encourage, "", none, "工业园区与再生水生产运营单位开展供水合作"⟩
theorem rule_7a952116babf_33 (e : Evidence) (c : Claim) :
    review check_7a952116babf_33 e c = .matchesText ↔ applies check_7a952116babf_33 e c :=
  matches_iff check_7a952116babf_33 e c
example : tests check_7a952116babf_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十九条（节选）　鼓励支持利用收集、积蓄的雨水进行道路浇洒、园林绿地灌溉、湖泊湿地补水、河道沟道补水和工业生产。
鼓励与支持事项
-/
def check_3d73bede9706_19 : Rule := ⟨.both, "", none, "利用收集、积蓄的雨水进行道路浇洒、园林绿地灌溉、湖泊湿地补水、河道沟道补水和工业生产"⟩
theorem rule_3d73bede9706_19 (e : Evidence) (c : Claim) :
    review check_3d73bede9706_19 e c = .matchesText ↔ applies check_3d73bede9706_19 e c :=
  matches_iff check_3d73bede9706_19 e c
example : tests check_3d73bede9706_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十条（节选）　鼓励海绵城市设施运行维护单位运用数字化、智能化对海绵城市设施运行情况进行监测。
鼓励事项
-/
def check_3d73bede9706_20 : Rule := ⟨.encourage, "", none, "海绵城市设施运行维护单位运用数字化、智能化对海绵城市设施运行情况进行监测"⟩
theorem rule_3d73bede9706_20 (e : Evidence) (c : Claim) :
    review check_3d73bede9706_20 e c = .matchesText ↔ applies check_3d73bede9706_20 e c :=
  matches_iff check_3d73bede9706_20 e c
example : tests check_3d73bede9706_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十一条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾分类的宣传、示范和监督等活动。
鼓励事项
-/
def check_2ca310dfe2c6_11 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾分类的宣传、示范和监督等活动"⟩
theorem rule_2ca310dfe2c6_11 (e : Evidence) (c : Claim) :
    review check_2ca310dfe2c6_11 e c = .matchesText ↔ applies check_2ca310dfe2c6_11 e c :=
  matches_iff check_2ca310dfe2c6_11 e c
example : tests check_2ca310dfe2c6_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第二十三条（节选）　鼓励社会组织、学校和个人开展旧家电、衣物、书籍等生活用品的捐赠、交换以及其他资源循环利用的活动。
鼓励事项
-/
def check_2ca310dfe2c6_23 : Rule := ⟨.encourage, "", none, "社会组织、学校和个人开展旧家电、衣物、书籍等生活用品的捐赠、交换以及其他资源循环利用的活动"⟩
theorem rule_2ca310dfe2c6_23 (e : Evidence) (c : Claim) :
    review check_2ca310dfe2c6_23 e c = .matchesText ↔ applies check_2ca310dfe2c6_23 e c :=
  matches_iff check_2ca310dfe2c6_23 e c
example : tests check_2ca310dfe2c6_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第六条（节选）　本市鼓励、支持社会团体、企业、事业单位和个人建设防空地下室。
鼓励与支持事项
-/
def check_2057fc132fb9_6 : Rule := ⟨.both, "本市", none, "社会团体、企业、事业单位和个人建设防空地下室"⟩
theorem rule_2057fc132fb9_6 (e : Evidence) (c : Claim) :
    review check_2057fc132fb9_6 e c = .matchesText ↔ applies check_2057fc132fb9_6 e c :=
  matches_iff check_2057fc132fb9_6 e c
example : tests check_2057fc132fb9_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十二条（节选）　鼓励、支持志愿服务组织、志愿者开展与院前医疗急救相关的志愿服务活动。
鼓励与支持事项
-/
def check_ce036b029e1f_12 : Rule := ⟨.both, "", none, "志愿服务组织、志愿者开展与院前医疗急救相关的志愿服务活动"⟩
theorem rule_ce036b029e1f_12 (e : Evidence) (c : Claim) :
    review check_ce036b029e1f_12 e c = .matchesText ↔ applies check_ce036b029e1f_12 e c :=
  matches_iff check_ce036b029e1f_12 e c
example : tests check_ce036b029e1f_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十八条（节选）　鼓励具备急救技能的人员实施现场紧急救护。
鼓励事项
-/
def check_ce036b029e1f_28 : Rule := ⟨.encourage, "", none, "具备急救技能的人员实施现场紧急救护"⟩
theorem rule_ce036b029e1f_28 (e : Evidence) (c : Claim) :
    review check_ce036b029e1f_28 e c = .matchesText ↔ applies check_ce036b029e1f_28 e c :=
  matches_iff check_ce036b029e1f_28 e c
example : tests check_ce036b029e1f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
