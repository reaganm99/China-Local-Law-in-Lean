import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第二十条（节选）　鼓励职业院校（含高等和中等学校、技工院校）发挥联系海外广泛的优势，开设中西式烹调技能培训和英语、西班牙语等多语种特色课程，对外输出品牌、人才和技术服务。
政策表述与事项
-/
def check_a0ddec8975c2_20 : Rule := ⟨"", [.encourage], .none, "职业院校（含高等和中等学校、技工院校）发挥联系海外广泛的优势，开设中西式烹调技能培训和英语、西班牙语等多语种特色课程，对外输出品牌、人才和技术服务"⟩
theorem rule_a0ddec8975c2_20 (e : Evidence) (cs : List Claim) :
    review check_a0ddec8975c2_20 e cs = .matchesText ↔ applies check_a0ddec8975c2_20 e cs :=
  matches_iff check_a0ddec8975c2_20 e cs
example : tests check_a0ddec8975c2_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十三条（节选）　鼓励华侨华人参与并推进本市体育赛事、体育教育以及体育医疗等事业发展，共同发展蔡李佛拳、咏春拳、舞龙、醒狮、龙舟、排球等本地传统特色体育项目。
政策表述与事项
-/
def check_145441482432_13 : Rule := ⟨"", [.encourage], .none, "华侨华人参与并推进本市体育赛事、体育教育以及体育医疗等事业发展，共同发展蔡李佛拳、咏春拳、舞龙、醒狮、龙舟、排球等本地传统特色体育项目"⟩
theorem rule_145441482432_13 (e : Evidence) (cs : List Claim) :
    review check_145441482432_13 e cs = .matchesText ↔ applies check_145441482432_13 e cs :=
  matches_iff check_145441482432_13 e cs
example : tests check_145441482432_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十七条（节选）　鼓励华侨华人依法在本市投资文化产业，推动文化产业与华侨华人文化资源融合发展。
政策表述与事项
-/
def check_145441482432_17 : Rule := ⟨"", [.encourage], .none, "华侨华人依法在本市投资文化产业，推动文化产业与华侨华人文化资源融合发展"⟩
theorem rule_145441482432_17 (e : Evidence) (cs : List Claim) :
    review check_145441482432_17 e cs = .matchesText ↔ applies check_145441482432_17 e cs :=
  matches_iff check_145441482432_17 e cs
example : tests check_145441482432_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十五条（节选）　鼓励高等院校、科研机构、社会组织和个人等开展历史文化街区和历史建筑科学研究，挖掘文化底蕴，提升文化品质。
政策表述与事项
-/
def check_0e2108622560_35 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、社会组织和个人等开展历史文化街区和历史建筑科学研究，挖掘文化底蕴，提升文化品质"⟩
theorem rule_0e2108622560_35 (e : Evidence) (cs : List Claim) :
    review check_0e2108622560_35 e cs = .matchesText ↔ applies check_0e2108622560_35 e cs :=
  matches_iff check_0e2108622560_35 e cs
example : tests check_0e2108622560_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十六条（节选）　鼓励单位和个人利用历史文化街区和历史建筑设立博物馆、图书馆、历史纪念馆、艺术馆、民俗文化演艺馆等公益性文化场馆或者举办相关公益性展览活动，组织出版相关读物，展示和传播历史文化街区和历史建筑文化内涵。
政策表述与事项
-/
def check_0e2108622560_36 : Rule := ⟨"", [.encourage], .none, "单位和个人利用历史文化街区和历史建筑设立博物馆、图书馆、历史纪念馆、艺术馆、民俗文化演艺馆等公益性文化场馆或者举办相关公益性展览活动，组织出版相关读物，展示和传播历史文化街区和历史建筑文化内涵"⟩
theorem rule_0e2108622560_36 (e : Evidence) (cs : List Claim) :
    review check_0e2108622560_36 e cs = .matchesText ↔ applies check_0e2108622560_36 e cs :=
  matches_iff check_0e2108622560_36 e cs
example : tests check_0e2108622560_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第六条（节选）　倡导构建邻里之间相互协助、亲友之间彼此扶持以及老年人之间互助互济的养老模式。
政策表述与事项
-/
def check_84d14424f208_6 : Rule := ⟨"", [.advocate], .none, "构建邻里之间相互协助、亲友之间彼此扶持以及老年人之间互助互济的养老模式"⟩
theorem rule_84d14424f208_6 (e : Evidence) (cs : List Claim) :
    review check_84d14424f208_6 e cs = .matchesText ↔ applies check_84d14424f208_6 e cs :=
  matches_iff check_84d14424f208_6 e cs
example : tests check_84d14424f208_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十九条（节选）　鼓励长者饭堂面向城乡社区延伸服务，实现可持续发展。
政策表述与事项
-/
def check_84d14424f208_19 : Rule := ⟨"", [.encourage], .none, "长者饭堂面向城乡社区延伸服务，实现可持续发展"⟩
theorem rule_84d14424f208_19 (e : Evidence) (cs : List Claim) :
    review check_84d14424f208_19 e cs = .matchesText ↔ applies check_84d14424f208_19 e cs :=
  matches_iff check_84d14424f208_19 e cs
example : tests check_84d14424f208_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十三条（节选）　鼓励家政、物业、物流、商贸、餐饮等企业发挥自身贴近居民生活的优势，为老年人提供形式多样的便捷养老服务。
政策表述与事项
-/
def check_84d14424f208_23 : Rule := ⟨"", [.encourage], .none, "家政、物业、物流、商贸、餐饮等企业发挥自身贴近居民生活的优势，为老年人提供形式多样的便捷养老服务"⟩
theorem rule_84d14424f208_23 (e : Evidence) (cs : List Claim) :
    review check_84d14424f208_23 e cs = .matchesText ↔ applies check_84d14424f208_23 e cs :=
  matches_iff check_84d14424f208_23 e cs
example : tests check_84d14424f208_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十四条（节选）　鼓励养老机构将专业服务延伸到社区和家庭，提供社会寄养、日间照料、上门照护等居家社区养老服务。
政策表述与事项
-/
def check_84d14424f208_24 : Rule := ⟨"", [.encourage], .none, "养老机构将专业服务延伸到社区和家庭，提供社会寄养、日间照料、上门照护等居家社区养老服务"⟩
theorem rule_84d14424f208_24 (e : Evidence) (cs : List Claim) :
    review check_84d14424f208_24 e cs = .matchesText ↔ applies check_84d14424f208_24 e cs :=
  matches_iff check_84d14424f208_24 e cs
example : tests check_84d14424f208_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第三十五条（节选）　鼓励本市养老服务组织探索粤港澳大湾区养老服务合作，加强适应大湾区整体发展的养老产业规划和项目协同，促进区域内养老产业对接和功能互补以及市场要素自由流动。
政策表述与事项
-/
def check_84d14424f208_35 : Rule := ⟨"", [.encourage], .none, "本市养老服务组织探索粤港澳大湾区养老服务合作，加强适应大湾区整体发展的养老产业规划和项目协同，促进区域内养老产业对接和功能互补以及市场要素自由流动"⟩
theorem rule_84d14424f208_35 (e : Evidence) (cs : List Claim) :
    review check_84d14424f208_35 e cs = .matchesText ↔ applies check_84d14424f208_35 e cs :=
  matches_iff check_84d14424f208_35 e cs
example : tests check_84d14424f208_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第三十六条（节选）　鼓励本市高等学校、职业院校、培训机构开设养老服务相关专业或者培训项目，培养养老服务专业人员。
政策表述与事项
-/
def check_84d14424f208_36 : Rule := ⟨"", [.encourage], .none, "本市高等学校、职业院校、培训机构开设养老服务相关专业或者培训项目，培养养老服务专业人员"⟩
theorem rule_84d14424f208_36 (e : Evidence) (cs : List Claim) :
    review check_84d14424f208_36 e cs = .matchesText ↔ applies check_84d14424f208_36 e cs :=
  matches_iff check_84d14424f208_36 e cs
example : tests check_84d14424f208_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十八条（节选）　鼓励和支持文明单位创新活动方式，履行社会责任，发挥文明行为示范带动作用。
政策表述与事项
-/
def check_a3288ac936e8_38 : Rule := ⟨"", [.encourage, .support], .none, "文明单位创新活动方式，履行社会责任，发挥文明行为示范带动作用"⟩
theorem rule_a3288ac936e8_38 (e : Evidence) (cs : List Claim) :
    review check_a3288ac936e8_38 e cs = .matchesText ↔ applies check_a3288ac936e8_38 e cs :=
  matches_iff check_a3288ac936e8_38 e cs
example : tests check_a3288ac936e8_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十二条（节选）　鼓励和支持新会柑种植和新会陈皮生产企业进行标准化、规模化种植和生产，制定企业标准。
政策表述与事项
-/
def check_ff05701a1763_12 : Rule := ⟨"", [.encourage, .support], .none, "新会柑种植和新会陈皮生产企业进行标准化、规模化种植和生产，制定企业标准"⟩
theorem rule_ff05701a1763_12 (e : Evidence) (cs : List Claim) :
    review check_ff05701a1763_12 e cs = .matchesText ↔ applies check_ff05701a1763_12 e cs :=
  matches_iff check_ff05701a1763_12 e cs
example : tests check_ff05701a1763_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十四条（节选）　鼓励金融机构创新金融产品，改善金融服务，加大对新会陈皮产业发展的信贷投放。
政策表述与事项
-/
def check_ff05701a1763_24 : Rule := ⟨"", [.encourage], .none, "金融机构创新金融产品，改善金融服务，加大对新会陈皮产业发展的信贷投放"⟩
theorem rule_ff05701a1763_24 (e : Evidence) (cs : List Claim) :
    review check_ff05701a1763_24 e cs = .matchesText ↔ applies check_ff05701a1763_24 e cs :=
  matches_iff check_ff05701a1763_24 e cs
example : tests check_ff05701a1763_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十一条（节选）　鼓励公民、法人和其他组织通过网络媒体信息、电子显示装置等方式，及时、完整传播本地气象台站发布的气象灾害预警信息。
政策表述与事项
-/
def check_253c90111840_31 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过网络媒体信息、电子显示装置等方式，及时、完整传播本地气象台站发布的气象灾害预警信息"⟩
theorem rule_253c90111840_31 (e : Evidence) (cs : List Claim) :
    review check_253c90111840_31 e cs = .matchesText ↔ applies check_253c90111840_31 e cs :=
  matches_iff check_253c90111840_31 e cs
example : tests check_253c90111840_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
