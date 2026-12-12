import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十六条（节选）　鼓励运用人工智能、虚拟现实、数字扫描等现代科技手段展示三星村遗址价值内涵。
鼓励事项
-/
def check_2b711e4313dd_26 : Rule := ⟨.encourage, "", none, "运用人工智能、虚拟现实、数字扫描等现代科技手段展示三星村遗址价值内涵"⟩
theorem rule_2b711e4313dd_26 (e : Evidence) (c : Claim) :
    review check_2b711e4313dd_26 e c = .matchesText ↔ applies check_2b711e4313dd_26 e c :=
  matches_iff check_2b711e4313dd_26 e c
example : tests check_2b711e4313dd_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第六条（节选）　鼓励行业协会商会搭建各类产业对接交流平台。
鼓励事项
-/
def check_1b1079f1390b_6 : Rule := ⟨.encourage, "", none, "行业协会商会搭建各类产业对接交流平台"⟩
theorem rule_1b1079f1390b_6 (e : Evidence) (c : Claim) :
    review check_1b1079f1390b_6 e c = .matchesText ↔ applies check_1b1079f1390b_6 e c :=
  matches_iff check_1b1079f1390b_6 e c
example : tests check_1b1079f1390b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十九条（节选）　支持经营主体引进战略性、顶尖性、原创性人才；
支持事项
-/
def check_1b1079f1390b_19 : Rule := ⟨.support, "", none, "经营主体引进战略性、顶尖性、原创性人才"⟩
theorem rule_1b1079f1390b_19 (e : Evidence) (c : Claim) :
    review check_1b1079f1390b_19 e c = .matchesText ↔ applies check_1b1079f1390b_19 e c :=
  matches_iff check_1b1079f1390b_19 e c
example : tests check_1b1079f1390b_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十三条（节选）　支持龙头企业、专精特新企业发挥智能制造引领示范作用。
支持事项
-/
def check_d736eb92c986_23 : Rule := ⟨.support, "", none, "龙头企业、专精特新企业发挥智能制造引领示范作用"⟩
theorem rule_d736eb92c986_23 (e : Evidence) (c : Claim) :
    review check_d736eb92c986_23 e c = .matchesText ↔ applies check_d736eb92c986_23 e c :=
  matches_iff check_d736eb92c986_23 e c
example : tests check_d736eb92c986_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十九条（节选）　鼓励国有资本和社会资本参与智能制造产业投资。
鼓励事项
-/
def check_d736eb92c986_39 : Rule := ⟨.encourage, "", none, "国有资本和社会资本参与智能制造产业投资"⟩
theorem rule_d736eb92c986_39 (e : Evidence) (c : Claim) :
    review check_d736eb92c986_39 e c = .matchesText ↔ applies check_d736eb92c986_39 e c :=
  matches_iff check_d736eb92c986_39 e c
example : tests check_d736eb92c986_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第四十条（节选）　支持智能制造装备等制造业融资租赁债权资产证券化。
支持事项
-/
def check_d736eb92c986_40 : Rule := ⟨.support, "", none, "智能制造装备等制造业融资租赁债权资产证券化"⟩
theorem rule_d736eb92c986_40 (e : Evidence) (c : Claim) :
    review check_d736eb92c986_40 e c = .matchesText ↔ applies check_d736eb92c986_40 e c :=
  matches_iff check_d736eb92c986_40 e c
example : tests check_d736eb92c986_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第七条（节选）　鼓励和支持高等院校、职业学校、科研机构、社会组织和个人开展儿童友好城市建设研究。
鼓励与支持事项
-/
def check_d3c245e3de8e_7 : Rule := ⟨.both, "", none, "高等院校、职业学校、科研机构、社会组织和个人开展儿童友好城市建设研究"⟩
theorem rule_d3c245e3de8e_7 (e : Evidence) (c : Claim) :
    review check_d3c245e3de8e_7 e c = .matchesText ↔ applies check_d3c245e3de8e_7 e c :=
  matches_iff check_d3c245e3de8e_7 e c
example : tests check_d3c245e3de8e_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十二条（节选）　鼓励社会团体和企业制定儿童友好建设团体标准和企业标准。
鼓励事项
-/
def check_d3c245e3de8e_12 : Rule := ⟨.encourage, "", none, "社会团体和企业制定儿童友好建设团体标准和企业标准"⟩
theorem rule_d3c245e3de8e_12 (e : Evidence) (c : Claim) :
    review check_d3c245e3de8e_12 e c = .matchesText ↔ applies check_d3c245e3de8e_12 e c :=
  matches_iff check_d3c245e3de8e_12 e c
example : tests check_d3c245e3de8e_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十四条（节选）　鼓励社会各方共同参与儿童友好空间建设。
鼓励事项
-/
def check_d3c245e3de8e_14 : Rule := ⟨.encourage, "", none, "社会各方共同参与儿童友好空间建设"⟩
theorem rule_d3c245e3de8e_14 (e : Evidence) (c : Claim) :
    review check_d3c245e3de8e_14 e c = .matchesText ↔ applies check_d3c245e3de8e_14 e c :=
  matches_iff check_d3c245e3de8e_14 e c
example : tests check_d3c245e3de8e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第九条（节选）　鼓励和支持社会资本参与公共汽车客运及其服务设施的建设。
鼓励与支持事项
-/
def check_f610e5a9c0ba_9 : Rule := ⟨.both, "", none, "社会资本参与公共汽车客运及其服务设施的建设"⟩
theorem rule_f610e5a9c0ba_9 (e : Evidence) (c : Claim) :
    review check_f610e5a9c0ba_9 e c = .matchesText ↔ applies check_f610e5a9c0ba_9 e c :=
  matches_iff check_f610e5a9c0ba_9 e c
example : tests check_f610e5a9c0ba_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第三十三条（节选）　鼓励公共汽车车载视频播放即时新闻、公交动态、城市介绍、便民信息、爱心公益广告等内容。
鼓励事项
-/
def check_f610e5a9c0ba_33 : Rule := ⟨.encourage, "", none, "公共汽车车载视频播放即时新闻、公交动态、城市介绍、便民信息、爱心公益广告等内容"⟩
theorem rule_f610e5a9c0ba_33 (e : Evidence) (c : Claim) :
    review check_f610e5a9c0ba_33 e c = .matchesText ↔ applies check_f610e5a9c0ba_33 e c :=
  matches_iff check_f610e5a9c0ba_33 e c
example : tests check_f610e5a9c0ba_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第二十四条（节选）　鼓励业主委员会、物业服务企业对流浪犬只进行临时收管并及时向公安机关或者街道办事处、镇人民政府报告。
鼓励事项
-/
def check_c36c09a03563_24 : Rule := ⟨.encourage, "", none, "业主委员会、物业服务企业对流浪犬只进行临时收管并及时向公安机关或者街道办事处、镇人民政府报告"⟩
theorem rule_c36c09a03563_24 (e : Evidence) (c : Claim) :
    review check_c36c09a03563_24 e c = .matchesText ↔ applies check_c36c09a03563_24 e c :=
  matches_iff check_c36c09a03563_24 e c
example : tests check_c36c09a03563_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十五条（节选）　鼓励单位和个人采用出资、捐资、捐赠、设立基金、提供技术服务或者以建筑物、构筑物出租、入股等方式参与保护利用。
鼓励事项
-/
def check_b939f66f4944_55 : Rule := ⟨.encourage, "", none, "单位和个人采用出资、捐资、捐赠、设立基金、提供技术服务或者以建筑物、构筑物出租、入股等方式参与保护利用"⟩
theorem rule_b939f66f4944_55 (e : Evidence) (c : Claim) :
    review check_b939f66f4944_55 e c = .matchesText ↔ applies check_b939f66f4944_55 e c :=
  matches_iff check_b939f66f4944_55 e c
example : tests check_b939f66f4944_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第七条（节选）　鼓励社会力量采用投资、捐赠等方式参与天目湖保护工作。
鼓励事项
-/
def check_766cd8f4d8c7_7 : Rule := ⟨.encourage, "", none, "社会力量采用投资、捐赠等方式参与天目湖保护工作"⟩
theorem rule_766cd8f4d8c7_7 (e : Evidence) (c : Claim) :
    review check_766cd8f4d8c7_7 e c = .matchesText ↔ applies check_766cd8f4d8c7_7 e c :=
  matches_iff check_766cd8f4d8c7_7 e c
example : tests check_766cd8f4d8c7_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第二十六条（节选）　鼓励社会力量捐赠辅助器具或者提供租赁服务。
鼓励事项
-/
def check_6849e1409f67_26 : Rule := ⟨.encourage, "", none, "社会力量捐赠辅助器具或者提供租赁服务"⟩
theorem rule_6849e1409f67_26 (e : Evidence) (c : Claim) :
    review check_6849e1409f67_26 e c = .matchesText ↔ applies check_6849e1409f67_26 e c :=
  matches_iff check_6849e1409f67_26 e c
example : tests check_6849e1409f67_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第二十七条（节选）　鼓励各类教育机构在镇（街道）养老服务中心、村（社区）养老服务站等开设老年教育教学点。
鼓励事项
-/
def check_6849e1409f67_27 : Rule := ⟨.encourage, "", none, "各类教育机构在镇（街道）养老服务中心、村（社区）养老服务站等开设老年教育教学点"⟩
theorem rule_6849e1409f67_27 (e : Evidence) (c : Claim) :
    review check_6849e1409f67_27 e c = .matchesText ↔ applies check_6849e1409f67_27 e c :=
  matches_iff check_6849e1409f67_27 e c
example : tests check_6849e1409f67_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十七条（节选）　鼓励国家机关工作人员和企业事业单位职工、在校学生、低龄健康老年人参加居家养老志愿服务。
鼓励事项
-/
def check_6849e1409f67_47 : Rule := ⟨.encourage, "", none, "国家机关工作人员和企业事业单位职工、在校学生、低龄健康老年人参加居家养老志愿服务"⟩
theorem rule_6849e1409f67_47 (e : Evidence) (c : Claim) :
    review check_6849e1409f67_47 e c = .matchesText ↔ applies check_6849e1409f67_47 e c :=
  matches_iff check_6849e1409f67_47 e c
example : tests check_6849e1409f67_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第二十二条（节选）　鼓励和支持在居民住宅区内人员经常通行的防火分隔部位设置常开式防火门。
鼓励与支持事项
-/
def check_245a87d91a38_22 : Rule := ⟨.both, "", none, "在居民住宅区内人员经常通行的防火分隔部位设置常开式防火门"⟩
theorem rule_245a87d91a38_22 (e : Evidence) (c : Claim) :
    review check_245a87d91a38_22 e c = .matchesText ↔ applies check_245a87d91a38_22 e c :=
  matches_iff check_245a87d91a38_22 e c
example : tests check_245a87d91a38_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十七条（节选）　鼓励和支持业主、房屋使用人、消防安全统一管理人等投保火灾公众责任保险、家庭财产险或者消防综合保险等相关保险。
鼓励与支持事项
-/
def check_245a87d91a38_37 : Rule := ⟨.both, "", none, "业主、房屋使用人、消防安全统一管理人等投保火灾公众责任保险、家庭财产险或者消防综合保险等相关保险"⟩
theorem rule_245a87d91a38_37 (e : Evidence) (c : Claim) :
    review check_245a87d91a38_37 e c = .matchesText ↔ applies check_245a87d91a38_37 e c :=
  matches_iff check_245a87d91a38_37 e c
example : tests check_245a87d91a38_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第九条（节选）　鼓励公民对实施见义勇为的人员给予积极援助和保护。
鼓励事项
-/
def check_7972025b1b45_9 : Rule := ⟨.encourage, "", none, "公民对实施见义勇为的人员给予积极援助和保护"⟩
theorem rule_7972025b1b45_9 (e : Evidence) (c : Claim) :
    review check_7972025b1b45_9 e c = .matchesText ↔ applies check_7972025b1b45_9 e c :=
  matches_iff check_7972025b1b45_9 e c
example : tests check_7972025b1b45_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十条（节选）　鼓励开展扶贫救灾、敬老救孤、恤病助残等慈善公益活动。
鼓励事项
-/
def check_7972025b1b45_10 : Rule := ⟨.encourage, "", none, "开展扶贫救灾、敬老救孤、恤病助残等慈善公益活动"⟩
theorem rule_7972025b1b45_10 (e : Evidence) (c : Claim) :
    review check_7972025b1b45_10 e c = .matchesText ↔ applies check_7972025b1b45_10 e c :=
  matches_iff check_7972025b1b45_10 e c
example : tests check_7972025b1b45_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十二条（节选）　鼓励开展、参与志愿服务活动。
鼓励事项
-/
def check_7972025b1b45_12 : Rule := ⟨.encourage, "", none, "开展、参与志愿服务活动"⟩
theorem rule_7972025b1b45_12 (e : Evidence) (c : Claim) :
    review check_7972025b1b45_12 e c = .matchesText ↔ applies check_7972025b1b45_12 e c :=
  matches_iff check_7972025b1b45_12 e c
example : tests check_7972025b1b45_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十三条（节选）　鼓励专业社工、法律服务、心理咨询等社会专业力量开展维护未成年人、老年人、妇女、残疾人等特定群体合法权益的活动。
鼓励事项
-/
def check_7972025b1b45_13 : Rule := ⟨.encourage, "", none, "专业社工、法律服务、心理咨询等社会专业力量开展维护未成年人、老年人、妇女、残疾人等特定群体合法权益的活动"⟩
theorem rule_7972025b1b45_13 (e : Evidence) (c : Claim) :
    review check_7972025b1b45_13 e c = .matchesText ↔ applies check_7972025b1b45_13 e c :=
  matches_iff check_7972025b1b45_13 e c
example : tests check_7972025b1b45_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十二条（节选）　鼓励沿街单位厕所向社会公众免费开放。
鼓励事项
-/
def check_7972025b1b45_22 : Rule := ⟨.encourage, "", none, "沿街单位厕所向社会公众免费开放"⟩
theorem rule_7972025b1b45_22 (e : Evidence) (c : Claim) :
    review check_7972025b1b45_22 e c = .matchesText ↔ applies check_7972025b1b45_22 e c :=
  matches_iff check_7972025b1b45_22 e c
example : tests check_7972025b1b45_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十八条（节选）　鼓励用人单位对本单位职工文明行为进行表彰奖励。
鼓励事项
-/
def check_7972025b1b45_28 : Rule := ⟨.encourage, "", none, "用人单位对本单位职工文明行为进行表彰奖励"⟩
theorem rule_7972025b1b45_28 (e : Evidence) (c : Claim) :
    review check_7972025b1b45_28 e c = .matchesText ↔ applies check_7972025b1b45_28 e c :=
  matches_iff check_7972025b1b45_28 e c
example : tests check_7972025b1b45_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第七条（节选）　鼓励和支持企业、高等学校、科研机构、学术团体、产业联盟、基金会、新型智库等组织和个人参与新能源产业发展活动。
鼓励与支持事项
-/
def check_5e1a84009411_7 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构、学术团体、产业联盟、基金会、新型智库等组织和个人参与新能源产业发展活动"⟩
theorem rule_5e1a84009411_7 (e : Evidence) (c : Claim) :
    review check_5e1a84009411_7 e c = .matchesText ↔ applies check_5e1a84009411_7 e c :=
  matches_iff check_5e1a84009411_7 e c
example : tests check_5e1a84009411_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十条（节选）　本市支持中央直属企业、国内行业龙头企业、知名高校院所等与地方共建新能源领域新型研发机构；
支持事项
-/
def check_5e1a84009411_30 : Rule := ⟨.support, "本市", none, "中央直属企业、国内行业龙头企业、知名高校院所等与地方共建新能源领域新型研发机构"⟩
theorem rule_5e1a84009411_30 (e : Evidence) (c : Claim) :
    review check_5e1a84009411_30 e c = .matchesText ↔ applies check_5e1a84009411_30 e c :=
  matches_iff check_5e1a84009411_30 e c
example : tests check_5e1a84009411_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十五条（节选）　支持具备条件的农村自有建筑屋顶建设户用光伏；
支持事项
-/
def check_5e1a84009411_35 : Rule := ⟨.support, "", some "具备条件的", "农村自有建筑屋顶建设户用光伏"⟩
theorem rule_5e1a84009411_35 (e : Evidence) (c : Claim) :
    review check_5e1a84009411_35 e c = .matchesText ↔ applies check_5e1a84009411_35 e c :=
  matches_iff check_5e1a84009411_35 e c
example : tests check_5e1a84009411_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十八条（节选）　鼓励具备条件的停车场配置高于规定比例的充（换）电设施。
鼓励事项
-/
def check_5e1a84009411_38 : Rule := ⟨.encourage, "", some "具备条件的", "停车场配置高于规定比例的充（换）电设施"⟩
theorem rule_5e1a84009411_38 (e : Evidence) (c : Claim) :
    review check_5e1a84009411_38 e c = .matchesText ↔ applies check_5e1a84009411_38 e c :=
  matches_iff check_5e1a84009411_38 e c
example : tests check_5e1a84009411_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四条（节选）　鼓励村（居）民委员会通过组织制定村规民约、居民公约等方式引导村（居）民参与水生态环境保护。
鼓励事项
-/
def check_16696d088346_4 : Rule := ⟨.encourage, "", none, "村（居）民委员会通过组织制定村规民约、居民公约等方式引导村（居）民参与水生态环境保护"⟩
theorem rule_16696d088346_4 (e : Evidence) (c : Claim) :
    review check_16696d088346_4 e c = .matchesText ↔ applies check_16696d088346_4 e c :=
  matches_iff check_16696d088346_4 e c
example : tests check_16696d088346_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第六条（节选）　鼓励设立民间河湖长。
鼓励事项
-/
def check_16696d088346_6 : Rule := ⟨.encourage, "", none, "设立民间河湖长"⟩
theorem rule_16696d088346_6 (e : Evidence) (c : Claim) :
    review check_16696d088346_6 e c = .matchesText ↔ applies check_16696d088346_6 e c :=
  matches_iff check_16696d088346_6 e c
example : tests check_16696d088346_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第四十一条（节选）　鼓励设立民间河长。
鼓励事项
-/
def check_9009cfd5370c_41 : Rule := ⟨.encourage, "", none, "设立民间河长"⟩
theorem rule_9009cfd5370c_41 (e : Evidence) (c : Claim) :
    review check_9009cfd5370c_41 e c = .matchesText ↔ applies check_9009cfd5370c_41 e c :=
  matches_iff check_9009cfd5370c_41 e c
example : tests check_9009cfd5370c_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第二十七条（节选）　鼓励合理利用焦溪古镇文化遗产资源发展旅游业。
鼓励事项
-/
def check_26eddc1a7457_27 : Rule := ⟨.encourage, "", none, "合理利用焦溪古镇文化遗产资源发展旅游业"⟩
theorem rule_26eddc1a7457_27 (e : Evidence) (c : Claim) :
    review check_26eddc1a7457_27 e c = .matchesText ↔ applies check_26eddc1a7457_27 e c :=
  matches_iff check_26eddc1a7457_27 e c
example : tests check_26eddc1a7457_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第二十五条（节选）　鼓励既有住宅的在用电梯安装视频监控设施。
鼓励事项
-/
def check_31a59af7b458_25 : Rule := ⟨.encourage, "", none, "既有住宅的在用电梯安装视频监控设施"⟩
theorem rule_31a59af7b458_25 (e : Evidence) (c : Claim) :
    review check_31a59af7b458_25 e c = .matchesText ↔ applies check_31a59af7b458_25 e c :=
  matches_iff check_31a59af7b458_25 e c
example : tests check_31a59af7b458_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十二条（节选）　支持企业以及其他社会力量通过依法设立基金、捐赠等方式投入基础研究和前沿技术研究。
支持事项
-/
def check_b13862ed2e0b_12 : Rule := ⟨.support, "", none, "企业以及其他社会力量通过依法设立基金、捐赠等方式投入基础研究和前沿技术研究"⟩
theorem rule_b13862ed2e0b_12 (e : Evidence) (c : Claim) :
    review check_b13862ed2e0b_12 e c = .matchesText ↔ applies check_b13862ed2e0b_12 e c :=
  matches_iff check_b13862ed2e0b_12 e c
example : tests check_b13862ed2e0b_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十五条（节选）　支持金融机构和资本将企业创新积分作为提供增信授信、投融资决策的参考和依据。
支持事项
-/
def check_b13862ed2e0b_25 : Rule := ⟨.support, "", none, "金融机构和资本将企业创新积分作为提供增信授信、投融资决策的参考和依据"⟩
theorem rule_b13862ed2e0b_25 (e : Evidence) (c : Claim) :
    review check_b13862ed2e0b_25 e c = .matchesText ↔ applies check_b13862ed2e0b_25 e c :=
  matches_iff check_b13862ed2e0b_25 e c
example : tests check_b13862ed2e0b_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十九条（节选）　鼓励和支持企业、科研机构、产业园区等建立院士工作站（室）、博士后科研工作站等高层次科技人才聚集平台。
鼓励与支持事项
-/
def check_b13862ed2e0b_39 : Rule := ⟨.both, "", none, "企业、科研机构、产业园区等建立院士工作站（室）、博士后科研工作站等高层次科技人才聚集平台"⟩
theorem rule_b13862ed2e0b_39 (e : Evidence) (c : Claim) :
    review check_b13862ed2e0b_39 e c = .matchesText ↔ applies check_b13862ed2e0b_39 e c :=
  matches_iff check_b13862ed2e0b_39 e c
example : tests check_b13862ed2e0b_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十二条（节选）　本市鼓励商业银行设立科技支行、科技金融专营机构；
鼓励事项
-/
def check_b13862ed2e0b_52 : Rule := ⟨.encourage, "本市", none, "商业银行设立科技支行、科技金融专营机构"⟩
theorem rule_b13862ed2e0b_52 (e : Evidence) (c : Claim) :
    review check_b13862ed2e0b_52 e c = .matchesText ↔ applies check_b13862ed2e0b_52 e c :=
  matches_iff check_b13862ed2e0b_52 e c
example : tests check_b13862ed2e0b_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十四条（节选）　支持科技型企业通过发行债券、短期融资券、中期票据和知识产权证券化等方式进行融资。
支持事项
-/
def check_b13862ed2e0b_54 : Rule := ⟨.support, "", none, "科技型企业通过发行债券、短期融资券、中期票据和知识产权证券化等方式进行融资"⟩
theorem rule_b13862ed2e0b_54 (e : Evidence) (c : Claim) :
    review check_b13862ed2e0b_54 e c = .matchesText ↔ applies check_b13862ed2e0b_54 e c :=
  matches_iff check_b13862ed2e0b_54 e c
example : tests check_b13862ed2e0b_54 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六十四条（节选）　鼓励行业协会和知识产权服务机构加强海外知识产权维权援助工作。
鼓励事项
-/
def check_b13862ed2e0b_64 : Rule := ⟨.encourage, "", none, "行业协会和知识产权服务机构加强海外知识产权维权援助工作"⟩
theorem rule_b13862ed2e0b_64 (e : Evidence) (c : Claim) :
    review check_b13862ed2e0b_64 e c = .matchesText ↔ applies check_b13862ed2e0b_64 e c :=
  matches_iff check_b13862ed2e0b_64 e c
example : tests check_b13862ed2e0b_64 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十四条（节选）　鼓励非机动车所有人或者驾驶人购买非机动车第三者责任保险、人身意外伤害保险和电动自行车盗抢险等保险。
鼓励事项
-/
def check_924585373bff_24 : Rule := ⟨.encourage, "", none, "非机动车所有人或者驾驶人购买非机动车第三者责任保险、人身意外伤害保险和电动自行车盗抢险等保险"⟩
theorem rule_924585373bff_24 (e : Evidence) (c : Claim) :
    review check_924585373bff_24 e c = .matchesText ↔ applies check_924585373bff_24 e c :=
  matches_iff check_924585373bff_24 e c
example : tests check_924585373bff_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十五条（节选）　鼓励安装、使用转向可视、语音提示系统等安全辅助装置。
鼓励事项
-/
def check_924585373bff_25 : Rule := ⟨.encourage, "", none, "安装、使用转向可视、语音提示系统等安全辅助装置"⟩
theorem rule_924585373bff_25 (e : Evidence) (c : Claim) :
    review check_924585373bff_25 e c = .matchesText ↔ applies check_924585373bff_25 e c :=
  matches_iff check_924585373bff_25 e c
example : tests check_924585373bff_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第五条（节选）　鼓励村民委员会、居民委员会开展多种形式的锡剧保护、传承、传播等活动。
鼓励事项
-/
def check_ed37d0668b9d_5 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会开展多种形式的锡剧保护、传承、传播等活动"⟩
theorem rule_ed37d0668b9d_5 (e : Evidence) (c : Claim) :
    review check_ed37d0668b9d_5 e c = .matchesText ↔ applies check_ed37d0668b9d_5 e c :=
  matches_iff check_ed37d0668b9d_5 e c
example : tests check_ed37d0668b9d_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第七条（节选）　鼓励成立锡剧相关行业协会。
鼓励事项
-/
def check_ed37d0668b9d_7 : Rule := ⟨.encourage, "", none, "成立锡剧相关行业协会"⟩
theorem rule_ed37d0668b9d_7 (e : Evidence) (c : Claim) :
    review check_ed37d0668b9d_7 e c = .matchesText ↔ applies check_ed37d0668b9d_7 e c :=
  matches_iff check_ed37d0668b9d_7 e c
example : tests check_ed37d0668b9d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第八条（节选）　支持依法设立锡剧院团、锡剧戏迷组织、锡剧研究会等组织。
支持事项
-/
def check_ed37d0668b9d_8 : Rule := ⟨.support, "", none, "依法设立锡剧院团、锡剧戏迷组织、锡剧研究会等组织"⟩
theorem rule_ed37d0668b9d_8 (e : Evidence) (c : Claim) :
    review check_ed37d0668b9d_8 e c = .matchesText ↔ applies check_ed37d0668b9d_8 e c :=
  matches_iff check_ed37d0668b9d_8 e c
example : tests check_ed37d0668b9d_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第二十条（节选）　鼓励锡剧院团、学校、研究创作机构、代表性传承人等在剧本创作、唱腔音乐、表演程式、舞台美术、服装道具、演出展示等方面推动锡剧创新发展。
鼓励事项
-/
def check_ed37d0668b9d_20 : Rule := ⟨.encourage, "", none, "锡剧院团、学校、研究创作机构、代表性传承人等在剧本创作、唱腔音乐、表演程式、舞台美术、服装道具、演出展示等方面推动锡剧创新发展"⟩
theorem rule_ed37d0668b9d_20 (e : Evidence) (c : Claim) :
    review check_ed37d0668b9d_20 e c = .matchesText ↔ applies check_ed37d0668b9d_20 e c :=
  matches_iff check_ed37d0668b9d_20 e c
example : tests check_ed37d0668b9d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第二十六条（节选）　支持锡剧创作者、锡剧院团和相关机构对锡剧的剧本、音乐、表演视频等作品依法进行著作权登记。
支持事项
-/
def check_ed37d0668b9d_26 : Rule := ⟨.support, "", none, "锡剧创作者、锡剧院团和相关机构对锡剧的剧本、音乐、表演视频等作品依法进行著作权登记"⟩
theorem rule_ed37d0668b9d_26 (e : Evidence) (c : Claim) :
    review check_ed37d0668b9d_26 e c = .matchesText ↔ applies check_ed37d0668b9d_26 e c :=
  matches_iff check_ed37d0668b9d_26 e c
example : tests check_ed37d0668b9d_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
