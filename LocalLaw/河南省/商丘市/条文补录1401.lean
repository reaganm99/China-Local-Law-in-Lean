import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第三条（节选）　商丘古城的保护、管理和利用，应当遵循科学规划、有效保护、合理利用、严格管理的原则。
并列原则核对
-/
def check_a385226236e7_3 : Rule := ⟨.principles, "商丘古城的保护、管理和利用，", "遵循", "科学规划", ["有效保护", "合理利用", "严格管理"]⟩
theorem rule_a385226236e7_3 (e : Evidence) :
    review check_a385226236e7_3 e = .unmet ↔ gap check_a385226236e7_3 e :=
  gap_iff check_a385226236e7_3 e
example : tests check_a385226236e7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第九条（节选）　规划建设中小学校、幼儿园的数量、规模应当符合国家相关规定。
规定要求核对
-/
def check_66a9bb86ca12_9 : Rule := ⟨.provisions, "规划建设中小学校、幼儿园的数量、规模", "符合", "国家相关规定", []⟩
theorem rule_66a9bb86ca12_9 (e : Evidence) :
    review check_66a9bb86ca12_9 e = .unmet ↔ gap check_66a9bb86ca12_9 e :=
  gap_iff check_66a9bb86ca12_9 e
example : tests check_66a9bb86ca12_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第七条（节选）　城区河道保护管理范围内的建设项目应当符合城区河道综合治理专项规划，
规划方案核对
-/
def check_dc52aa856450_7 : Rule := ⟨.planning, "城区河道保护管理范围内的建设项目", "符合", "城区河道综合治理专项规划", []⟩
theorem rule_dc52aa856450_7 (e : Evidence) :
    review check_dc52aa856450_7 e = .unmet ↔ gap check_dc52aa856450_7 e :=
  gap_iff check_dc52aa856450_7 e
example : tests check_dc52aa856450_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第八条（节选）　城区河道综合治理工程和在城区河道上修建桥梁、过河管道缆线等设施，应当符合城区河道综合治理专项规划和防洪排涝要求，
规定要求核对
-/
def check_dc52aa856450_8 : Rule := ⟨.provisions, "城区河道综合治理工程和在城区河道上修建桥梁、过河管道缆线等设施，", "符合", "城区河道综合治理专项规划和防洪排涝要求", []⟩
theorem rule_dc52aa856450_8 (e : Evidence) :
    review check_dc52aa856450_8 e = .unmet ↔ gap check_dc52aa856450_8 e :=
  gap_iff check_dc52aa856450_8 e
example : tests check_dc52aa856450_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化的原则，
并列原则核对
-/
def check_fb1d9cc573bc_3 : Rule := ⟨.principles, "优化营商环境", "遵循", "市场化", ["法治化", "国际化"]⟩
theorem rule_fb1d9cc573bc_3 (e : Evidence) :
    review check_fb1d9cc573bc_3 e = .unmet ↔ gap check_fb1d9cc573bc_3 e :=
  gap_iff check_fb1d9cc573bc_3 e
example : tests check_fb1d9cc573bc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门制定涉及市场主体权利义务的规范性文件，应当符合法律、法规规定，
规定要求核对
-/
def check_fb1d9cc573bc_21 : Rule := ⟨.provisions, "市、县（市、区）人民政府及其有关部门制定涉及市场主体权利义务的规范性文件，", "符合", "法律、法规规定", []⟩
theorem rule_fb1d9cc573bc_21 (e : Evidence) :
    review check_fb1d9cc573bc_21 e = .unmet ↔ gap check_fb1d9cc573bc_21 e :=
  gap_iff check_fb1d9cc573bc_21 e
example : tests check_fb1d9cc573bc_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第四条（节选）　城市供水应当遵循统一规划、科学管理、保障民生、确保安全、厉行节约的原则，
并列原则核对
-/
def check_ec39fe8976c3_4 : Rule := ⟨.principles, "城市供水", "遵循", "统一规划", ["科学管理", "保障民生", "确保安全", "厉行节约"]⟩
theorem rule_ec39fe8976c3_4 (e : Evidence) :
    review check_ec39fe8976c3_4 e = .unmet ↔ gap check_ec39fe8976c3_4 e :=
  gap_iff check_ec39fe8976c3_4 e
example : tests check_ec39fe8976c3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十条（节选）　机动车清洗场（点）应当符合市容和环境卫生标准、城市排水和交通安全等要求。
规定要求核对
-/
def check_a6c9aa1e22f1_20 : Rule := ⟨.provisions, "机动车清洗场（点）", "符合", "市容和环境卫生标准、城市排水和交通安全等要求", []⟩
theorem rule_a6c9aa1e22f1_20 (e : Evidence) :
    review check_a6c9aa1e22f1_20 e = .unmet ↔ gap check_a6c9aa1e22f1_20 e :=
  gap_iff check_a6c9aa1e22f1_20 e
example : tests check_a6c9aa1e22f1_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十二条（节选）　电动非机动车集中停放场所和充电设施应当符合有关安全技术规范要求。
规定要求核对
-/
def check_a8c97fc4fc55_22 : Rule := ⟨.provisions, "电动非机动车集中停放场所和充电设施", "符合", "有关安全技术规范要求", []⟩
theorem rule_a8c97fc4fc55_22 (e : Evidence) :
    review check_a8c97fc4fc55_22 e = .unmet ↔ gap check_a8c97fc4fc55_22 e :=
  gap_iff check_a8c97fc4fc55_22 e
example : tests check_a8c97fc4fc55_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十条（节选）　在公共场所进行健身、歌舞、宣传、庆典以及营销等活动，应当符合环境噪声管理有关规定，
规定要求核对
-/
def check_441ce5c388cc_10 : Rule := ⟨.provisions, "在公共场所进行健身、歌舞、宣传、庆典以及营销等活动，", "符合", "环境噪声管理有关规定", []⟩
theorem rule_441ce5c388cc_10 (e : Evidence) :
    review check_441ce5c388cc_10 e = .unmet ↔ gap check_441ce5c388cc_10 e :=
  gap_iff check_441ce5c388cc_10 e
example : tests check_441ce5c388cc_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十二条（节选）　在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭奠、参观，应当遵守相关制度和礼仪规范，
规定要求核对
-/
def check_441ce5c388cc_12 : Rule := ⟨.provisions, "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭奠、参观，", "遵守", "相关制度和礼仪规范", []⟩
theorem rule_441ce5c388cc_12 (e : Evidence) :
    review check_441ce5c388cc_12 e = .unmet ↔ gap check_441ce5c388cc_12 e :=
  gap_iff check_441ce5c388cc_12 e
example : tests check_441ce5c388cc_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十一条（节选）　淮海战役不可移动红色物质资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_797cf8e6ff6f_21 : Rule := ⟨.principles, "淮海战役不可移动红色物质资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_797cf8e6ff6f_21 (e : Evidence) :
    review check_797cf8e6ff6f_21 e = .unmet ↔ gap check_797cf8e6ff6f_21 e :=
  gap_iff check_797cf8e6ff6f_21 e
example : tests check_797cf8e6ff6f_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第四条（节选）　黄河故道湿地保护应当遵循保护优先、严格管理、统筹规划、系统治理、科学修复、合理利用、绿色发展的原则，
并列原则核对
-/
def check_7594c013bc0d_4 : Rule := ⟨.principles, "黄河故道湿地保护", "遵循", "保护优先", ["严格管理", "统筹规划", "系统治理", "科学修复", "合理利用", "绿色发展"]⟩
theorem rule_7594c013bc0d_4 (e : Evidence) :
    review check_7594c013bc0d_4 e = .unmet ↔ gap check_7594c013bc0d_4 e :=
  gap_iff check_7594c013bc0d_4 e
example : tests check_7594c013bc0d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第十七条（节选）　黄河故道湿地保护范围内的生产活动应当符合相关法律法规和黄河故道湿地保护专项规划，
规划方案核对
-/
def check_7594c013bc0d_17 : Rule := ⟨.planning, "黄河故道湿地保护范围内的生产活动", "符合", "相关法律法规和黄河故道湿地保护专项规划", []⟩
theorem rule_7594c013bc0d_17 (e : Evidence) :
    review check_7594c013bc0d_17 e = .unmet ↔ gap check_7594c013bc0d_17 e :=
  gap_iff check_7594c013bc0d_17 e
example : tests check_7594c013bc0d_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二十一条（节选）　利用黄河故道湿地从事科研、旅游等活动，应当符合黄河故道湿地保护专项规划，
规划方案核对
-/
def check_7594c013bc0d_21 : Rule := ⟨.planning, "利用黄河故道湿地从事科研、旅游等活动，", "符合", "黄河故道湿地保护专项规划", []⟩
theorem rule_7594c013bc0d_21 (e : Evidence) :
    review check_7594c013bc0d_21 e = .unmet ↔ gap check_7594c013bc0d_21 e :=
  gap_iff check_7594c013bc0d_21 e
example : tests check_7594c013bc0d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第十六条（节选）　合理利用黄河故道生态林应当符合黄河故道生态林保护专项规划，
规划方案核对
-/
def check_aba14773c211_16 : Rule := ⟨.planning, "合理利用黄河故道生态林", "符合", "黄河故道生态林保护专项规划", []⟩
theorem rule_aba14773c211_16 (e : Evidence) :
    review check_aba14773c211_16 e = .unmet ↔ gap check_aba14773c211_16 e :=
  gap_iff check_aba14773c211_16 e
example : tests check_aba14773c211_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
