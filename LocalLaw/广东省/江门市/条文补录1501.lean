import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第六条（节选）　鼓励村民委员会、居民委员会将出租屋安全使用要求纳入村规民约、居民公约。
鼓励事项
-/
def check_acdd724711be_6 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会将出租屋安全使用要求纳入村规民约、居民公约"⟩
theorem rule_acdd724711be_6 (e : Evidence) (c : Claim) :
    review check_acdd724711be_6 e c = .matchesText ↔ applies check_acdd724711be_6 e c :=
  matches_iff check_acdd724711be_6 e c
example : tests check_acdd724711be_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第七条（节选）　鼓励和支持华侨华人及其企业、社会团体依法捐资捐物用于公益事业。
鼓励与支持事项
-/
def check_145441482432_7 : Rule := ⟨.both, "", none, "华侨华人及其企业、社会团体依法捐资捐物用于公益事业"⟩
theorem rule_145441482432_7 (e : Evidence) (c : Claim) :
    review check_145441482432_7 e c = .matchesText ↔ applies check_145441482432_7 e c :=
  matches_iff check_145441482432_7 e c
example : tests check_145441482432_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十二条（节选）　鼓励本市学校聘请符合条件与需求的华侨华人教师任教；
鼓励事项
-/
def check_145441482432_12 : Rule := ⟨.encourage, "", none, "本市学校聘请符合条件与需求的华侨华人教师任教"⟩
theorem rule_145441482432_12 (e : Evidence) (c : Claim) :
    review check_145441482432_12 e c = .matchesText ↔ applies check_145441482432_12 e c :=
  matches_iff check_145441482432_12 e c
example : tests check_145441482432_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十一条（节选）　鼓励社会力量通过新建、租赁或者改造闲置用房用于居家社区养老服务。
鼓励事项
-/
def check_84d14424f208_11 : Rule := ⟨.encourage, "", none, "社会力量通过新建、租赁或者改造闲置用房用于居家社区养老服务"⟩
theorem rule_84d14424f208_11 (e : Evidence) (c : Claim) :
    review check_84d14424f208_11 e c = .matchesText ↔ applies check_84d14424f208_11 e c :=
  matches_iff check_84d14424f208_11 e c
example : tests check_84d14424f208_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十七条（节选）　鼓励镇（街道）卫生院、社区卫生服务中心与居家社区养老服务中心、服务站点以及养老机构统筹规划、毗邻建设。
鼓励事项
-/
def check_84d14424f208_27 : Rule := ⟨.encourage, "", none, "镇（街道）卫生院、社区卫生服务中心与居家社区养老服务中心、服务站点以及养老机构统筹规划、毗邻建设"⟩
theorem rule_84d14424f208_27 (e : Evidence) (c : Claim) :
    review check_84d14424f208_27 e c = .matchesText ↔ applies check_84d14424f208_27 e c :=
  matches_iff check_84d14424f208_27 e c
example : tests check_84d14424f208_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十四条（节选）　鼓励设置人在户外商业广告设施空置期发布公益广告。
鼓励事项
-/
def check_4b2525276af1_24 : Rule := ⟨.encourage, "", none, "设置人在户外商业广告设施空置期发布公益广告"⟩
theorem rule_4b2525276af1_24 (e : Evidence) (c : Claim) :
    review check_4b2525276af1_24 e c = .matchesText ↔ applies check_4b2525276af1_24 e c :=
  matches_iff check_4b2525276af1_24 e c
example : tests check_4b2525276af1_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十三条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好文明行为记录积分的人员。
鼓励事项
-/
def check_a3288ac936e8_33 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好文明行为记录积分的人员"⟩
theorem rule_a3288ac936e8_33 (e : Evidence) (c : Claim) :
    review check_a3288ac936e8_33 e c = .matchesText ↔ applies check_a3288ac936e8_33 e c :=
  matches_iff check_a3288ac936e8_33 e c
example : tests check_a3288ac936e8_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十六条（节选）　鼓励沿街单位向社会免费开放停车场、厕所。
鼓励事项
-/
def check_a3288ac936e8_36 : Rule := ⟨.encourage, "", none, "沿街单位向社会免费开放停车场、厕所"⟩
theorem rule_a3288ac936e8_36 (e : Evidence) (c : Claim) :
    review check_a3288ac936e8_36 e c = .matchesText ↔ applies check_a3288ac936e8_36 e c :=
  matches_iff check_a3288ac936e8_36 e c
example : tests check_a3288ac936e8_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第八条（节选）　鼓励志愿者参与气象灾害防御知识宣传、应急演练等气象灾害防御活动。
鼓励事项
-/
def check_253c90111840_8 : Rule := ⟨.encourage, "", none, "志愿者参与气象灾害防御知识宣传、应急演练等气象灾害防御活动"⟩
theorem rule_253c90111840_8 (e : Evidence) (c : Claim) :
    review check_253c90111840_8 e c = .matchesText ↔ applies check_253c90111840_8 e c :=
  matches_iff check_253c90111840_8 e c
example : tests check_253c90111840_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十条（节选）　鼓励各级人民政府、有关部门以及保险机构共同推广气象指数型的巨灾保险、政策性农业保险等产品。
鼓励事项
-/
def check_253c90111840_10 : Rule := ⟨.encourage, "", none, "各级人民政府、有关部门以及保险机构共同推广气象指数型的巨灾保险、政策性农业保险等产品"⟩
theorem rule_253c90111840_10 (e : Evidence) (c : Claim) :
    review check_253c90111840_10 e c = .matchesText ↔ applies check_253c90111840_10 e c :=
  matches_iff check_253c90111840_10 e c
example : tests check_253c90111840_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第二十三条（节选）　鼓励和支持设立展示和传播海丝史迹文化的博物馆、陈列馆等文化场馆。
鼓励与支持事项
-/
def check_a943fb54a33d_23 : Rule := ⟨.both, "", none, "设立展示和传播海丝史迹文化的博物馆、陈列馆等文化场馆"⟩
theorem rule_a943fb54a33d_23 (e : Evidence) (c : Claim) :
    review check_a943fb54a33d_23 e c = .matchesText ↔ applies check_a943fb54a33d_23 e c :=
  matches_iff check_a943fb54a33d_23 e c
example : tests check_a943fb54a33d_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第二十七条（节选）　鼓励社会力量通过捐赠、设立海丝史迹保护社会基金等方式参与海丝史迹保护工作。
鼓励事项
-/
def check_a943fb54a33d_27 : Rule := ⟨.encourage, "", none, "社会力量通过捐赠、设立海丝史迹保护社会基金等方式参与海丝史迹保护工作"⟩
theorem rule_a943fb54a33d_27 (e : Evidence) (c : Claim) :
    review check_a943fb54a33d_27 e c = .matchesText ↔ applies check_a943fb54a33d_27 e c :=
  matches_iff check_a943fb54a33d_27 e c
example : tests check_a943fb54a33d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
