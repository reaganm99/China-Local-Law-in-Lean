import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十四条（节选）　自治州、合作市人民政府应当加强面山区域森林防火基础设施建设，划定防火区域，规定森林防火期。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ff6ed31e8b0_14 : Rule :=
  ⟨"自治州、合作市人民政府", "自治州、合作市人民政府", "", "加强面山区域森林防火基础设施建设，划定防火区域，规定森林防火期", .duty⟩
theorem rule_7ff6ed31e8b0_14 (e : Evidence) :
    review check_7ff6ed31e8b0_14 e = outcome check_7ff6ed31e8b0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ff6ed31e8b0_14.context = .yes ∧ e.party check_7ff6ed31e8b0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ff6ed31e8b0_14.action = .yes ∧ qualification check_7ff6ed31e8b0_14 e = .yes :=
  review_iff check_7ff6ed31e8b0_14 e
example : tests check_7ff6ed31e8b0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十七条（节选）　合作市人民政府林业和草原主管部门、公安部门应当加强面山绿化区域内的林木资源和野生动植物资源的保护，依法查处侵占林地、破坏林木和绿化基础设施等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ff6ed31e8b0_17 : Rule :=
  ⟨"合作市人民政府林业和草原主管部门、公安部门", "合作市人民政府林业和草原主管部门、公安部门", "", "加强面山绿化区域内的林木资源和野生动植物资源的保护，依法查处侵占林地、破坏林木和绿化基础设施等违法行为", .duty⟩
theorem rule_7ff6ed31e8b0_17 (e : Evidence) :
    review check_7ff6ed31e8b0_17 e = outcome check_7ff6ed31e8b0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ff6ed31e8b0_17.context = .yes ∧ e.party check_7ff6ed31e8b0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ff6ed31e8b0_17.action = .yes ∧ qualification check_7ff6ed31e8b0_17 e = .yes :=
  review_iff check_7ff6ed31e8b0_17 e
example : tests check_7ff6ed31e8b0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十三条（节选）　在供热期内，除不可抗力和热用户原因以外，供热单位应当保证居民热用户室内温度全天不低于二十摄氏度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b75c0677101_13 : Rule :=
  ⟨"在供热期内，除不可抗力和热用户原因以外", "供热单位", "", "保证居民热用户室内温度全天不低于二十摄氏度", .duty⟩
theorem rule_8b75c0677101_13 (e : Evidence) :
    review check_8b75c0677101_13 e = outcome check_8b75c0677101_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_13.context = .yes ∧ e.party check_8b75c0677101_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_13.action = .yes ∧ qualification check_8b75c0677101_13 e = .yes :=
  review_iff check_8b75c0677101_13 e
example : tests check_8b75c0677101_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十六条（节选）　供热单位应当建立热用户室温检测、抽测和回访制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b75c0677101_16 : Rule :=
  ⟨"供热单位", "供热单位", "", "建立热用户室温检测、抽测和回访制度", .duty⟩
theorem rule_8b75c0677101_16 (e : Evidence) :
    review check_8b75c0677101_16 e = outcome check_8b75c0677101_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_16.context = .yes ∧ e.party check_8b75c0677101_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_16.action = .yes ∧ qualification check_8b75c0677101_16 e = .yes :=
  review_iff check_8b75c0677101_16 e
example : tests check_8b75c0677101_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十五条（节选）　自治州人民政府有关部门应当加强对洮河流域生物多样性保护工作的组织协调，加强珍稀、濒危野生动植物、水生生物的保护和管理，构建完备的生物多样性保护体系，形成人与自然和谐共生的良好局面。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276f5d20afaa_25 : Rule :=
  ⟨"自治州人民政府有关部门", "自治州人民政府有关部门", "", "加强对洮河流域生物多样性保护工作的组织协调，加强珍稀、濒危野生动植物、水生生物的保护和管理，构建完备的生物多样性保护体系，形成人与自然和谐共生的良好局面", .duty⟩
theorem rule_276f5d20afaa_25 (e : Evidence) :
    review check_276f5d20afaa_25 e = outcome check_276f5d20afaa_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_25.context = .yes ∧ e.party check_276f5d20afaa_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_25.action = .yes ∧ qualification check_276f5d20afaa_25 e = .yes :=
  review_iff check_276f5d20afaa_25 e
example : tests check_276f5d20afaa_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十九条（节选）　洮河流域县（市）人民政府应当加强对畜禽养殖污染防治工作的组织领导，促进畜禽养殖业持续健康发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276f5d20afaa_39 : Rule :=
  ⟨"洮河流域县（市）人民政府", "洮河流域县（市）人民政府", "", "加强对畜禽养殖污染防治工作的组织领导，促进畜禽养殖业持续健康发展", .duty⟩
theorem rule_276f5d20afaa_39 (e : Evidence) :
    review check_276f5d20afaa_39 e = outcome check_276f5d20afaa_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_39.context = .yes ∧ e.party check_276f5d20afaa_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_39.action = .yes ∧ qualification check_276f5d20afaa_39 e = .yes :=
  review_iff check_276f5d20afaa_39 e
example : tests check_276f5d20afaa_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十条（节选）　自治州、洮河流域县（市）人民政府及农业农村等有关部门和机构应当指导农业生产经营者科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276f5d20afaa_40 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府及农业农村等有关部门和机构", "自治州、洮河流域县（市）人民政府及农业农村等有关部门和机构", "", "指导农业生产经营者科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染", .duty⟩
theorem rule_276f5d20afaa_40 (e : Evidence) :
    review check_276f5d20afaa_40 e = outcome check_276f5d20afaa_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_40.context = .yes ∧ e.party check_276f5d20afaa_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_40.action = .yes ∧ qualification check_276f5d20afaa_40 e = .yes :=
  review_iff check_276f5d20afaa_40 e
example : tests check_276f5d20afaa_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十三条（节选）　洮河流域县（市）人民政府应当组织开展生态环境风险隐患调查评估，制定洮河流域生态环境污染事故应急预案，完善风险防范和应急响应的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276f5d20afaa_43 : Rule :=
  ⟨"洮河流域县（市）人民政府", "洮河流域县（市）人民政府", "", "组织开展生态环境风险隐患调查评估，制定洮河流域生态环境污染事故应急预案，完善风险防范和应急响应的措施", .duty⟩
theorem rule_276f5d20afaa_43 (e : Evidence) :
    review check_276f5d20afaa_43 e = outcome check_276f5d20afaa_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_43.context = .yes ∧ e.party check_276f5d20afaa_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_43.action = .yes ∧ qualification check_276f5d20afaa_43 e = .yes :=
  review_iff check_276f5d20afaa_43 e
example : tests check_276f5d20afaa_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十四条（节选）　向水体排放含热废水，应当采取措施，保证水体的水温符合水环境质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276f5d20afaa_44 : Rule :=
  ⟨"向水体排放含热废水，", "本分句依上下文确定的适用主体", "", "采取措施，保证水体的水温符合水环境质量标准", .duty⟩
theorem rule_276f5d20afaa_44 (e : Evidence) :
    review check_276f5d20afaa_44 e = outcome check_276f5d20afaa_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_44.context = .yes ∧ e.party check_276f5d20afaa_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_44.action = .yes ∧ qualification check_276f5d20afaa_44 e = .yes :=
  review_iff check_276f5d20afaa_44 e
example : tests check_276f5d20afaa_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十八条（节选）　自治州、洮河流域县（市）人民政府应当根据本行政区域生态资源、产业基础、特色优势，统筹推进减污降碳协同增效，推行节水、节能、节地、资源综合利用等措施，发展壮大文化旅游、农畜产品、药材、清洁低碳能源、数据信息、绿色矿产、山野珍品、青稞等产业，推动产业延链补链、集群集聚发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_276f5d20afaa_48 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", "自治州、洮河流域县（市）人民政府", "", "根据本行政区域生态资源、产业基础、特色优势，统筹推进减污降碳协同增效，推行节水、节能、节地、资源综合利用等措施，发展壮大文化旅游、农畜产品、药材、清洁低碳能源、数据信息、绿色矿产、山野珍品、青稞等产业，推动产业延链补链、集群集聚发展", .duty⟩
theorem rule_276f5d20afaa_48 (e : Evidence) :
    review check_276f5d20afaa_48 e = outcome check_276f5d20afaa_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_48.context = .yes ∧ e.party check_276f5d20afaa_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_48.action = .yes ∧ qualification check_276f5d20afaa_48 e = .yes :=
  review_iff check_276f5d20afaa_48 e
example : tests check_276f5d20afaa_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第八条（节选）　自治州人民政府应当与黄河干流沿线的兰州市、白银市、临夏回族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_730c99375a64_8 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "与黄河干流沿线的兰州市、白银市、临夏回族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作", .duty⟩
theorem rule_730c99375a64_8 (e : Evidence) :
    review check_730c99375a64_8 e = outcome check_730c99375a64_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_8.context = .yes ∧ e.party check_730c99375a64_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_8.action = .yes ∧ qualification check_730c99375a64_8 e = .yes :=
  review_iff check_730c99375a64_8 e
example : tests check_730c99375a64_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十二条（节选）　自治州、县（市）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，应当组织有关部门依法采取抢救性保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_730c99375a64_22 : Rule :=
  ⟨"自治州、县（市）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，", "本分句依上下文确定的适用主体", "", "组织有关部门依法采取抢救性保护措施", .duty⟩
theorem rule_730c99375a64_22 (e : Evidence) :
    review check_730c99375a64_22 e = outcome check_730c99375a64_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_22.context = .yes ∧ e.party check_730c99375a64_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_22.action = .yes ∧ qualification check_730c99375a64_22 e = .yes :=
  review_iff check_730c99375a64_22 e
example : tests check_730c99375a64_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
