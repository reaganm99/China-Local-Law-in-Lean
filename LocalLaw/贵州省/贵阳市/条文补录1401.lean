import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十条（节选）　旅游开发建设项目应当符合建设生态文明城市的要求和旅游发展规划，
规划方案核对
-/
def check_fbcf66140d21_10 : Rule := ⟨.planning, "旅游开发建设项目", "符合", "建设生态文明城市的要求和旅游发展规划", []⟩
theorem rule_fbcf66140d21_10 (e : Evidence) :
    review check_fbcf66140d21_10 e = .unmet ↔ gap check_fbcf66140d21_10 e :=
  gap_iff check_fbcf66140d21_10 e
example : tests check_fbcf66140d21_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第三条（节选）　健康医疗大数据应用发展应当遵循政府主导、便民惠民、改革创新、规范有序、开放融合、共建共享、保障安全的原则。
并列原则核对
-/
def check_704c7a13bc7c_3 : Rule := ⟨.principles, "健康医疗大数据应用发展", "遵循", "政府主导", ["便民惠民", "改革创新", "规范有序", "开放融合", "共建共享", "保障安全"]⟩
theorem rule_704c7a13bc7c_3 (e : Evidence) :
    review check_704c7a13bc7c_3 e = .unmet ↔ gap check_704c7a13bc7c_3 e :=
  gap_iff check_704c7a13bc7c_3 e
example : tests check_704c7a13bc7c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十六条（节选）　公园管理单位设置经营性项目，应当符合公园建设详细规划的要求，
规划方案核对
-/
def check_6ed1ba1ef240_16 : Rule := ⟨.planning, "公园管理单位设置经营性项目，", "符合", "公园建设详细规划的要求", []⟩
theorem rule_6ed1ba1ef240_16 (e : Evidence) :
    review check_6ed1ba1ef240_16 e = .unmet ↔ gap check_6ed1ba1ef240_16 e :=
  gap_iff check_6ed1ba1ef240_16 e
example : tests check_6ed1ba1ef240_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第三条（节选）　农村村民住宅建设应当坚持规划先行、先批后建、一户一宅、相对集中的原则，
并列原则核对
-/
def check_bb6772669a0f_3 : Rule := ⟨.principles, "农村村民住宅建设", "坚持", "规划先行", ["先批后建", "一户一宅", "相对集中"]⟩
theorem rule_bb6772669a0f_3 (e : Evidence) :
    review check_bb6772669a0f_3 e = .unmet ↔ gap check_bb6772669a0f_3 e :=
  gap_iff check_bb6772669a0f_3 e
example : tests check_bb6772669a0f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第九条（节选）　农村村民住宅建设选址，应当符合县、乡镇国土空间总体规划和村庄规划，
规划方案核对
-/
def check_bb6772669a0f_9 : Rule := ⟨.planning, "农村村民住宅建设选址，", "符合", "县、乡镇国土空间总体规划和村庄规划", []⟩
theorem rule_bb6772669a0f_9 (e : Evidence) :
    review check_bb6772669a0f_9 e = .unmet ↔ gap check_bb6772669a0f_9 e :=
  gap_iff check_bb6772669a0f_9 e
example : tests check_bb6772669a0f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十条（节选）　地下空间的开发和利用应当遵循统筹安排、综合开发、合理利用的原则，
并列原则核对
-/
def check_134f0ac6503e_20 : Rule := ⟨.principles, "地下空间的开发和利用", "遵循", "统筹安排", ["综合开发", "合理利用"]⟩
theorem rule_134f0ac6503e_20 (e : Evidence) :
    review check_134f0ac6503e_20 e = .unmet ↔ gap check_134f0ac6503e_20 e :=
  gap_iff check_134f0ac6503e_20 e
example : tests check_134f0ac6503e_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十六条（节选）　在乡、村寨规划区内村民进行住宅建设，应当符合乡、村寨规划，
规划方案核对
-/
def check_134f0ac6503e_26 : Rule := ⟨.planning, "在乡、村寨规划区内村民进行住宅建设，", "符合", "乡、村寨规划", []⟩
theorem rule_134f0ac6503e_26 (e : Evidence) :
    review check_134f0ac6503e_26 e = .unmet ↔ gap check_134f0ac6503e_26 e :=
  gap_iff check_134f0ac6503e_26 e
example : tests check_134f0ac6503e_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第二十八条（节选）　绿化、铺装以及养护作业应当符合绿化建设和养护技术规范，
标准规范核对
-/
def check_660c78b131a2_28 : Rule := ⟨.technical, "绿化、铺装以及养护作业", "符合", "绿化建设和养护技术规范", []⟩
theorem rule_660c78b131a2_28 (e : Evidence) :
    review check_660c78b131a2_28 e = .unmet ↔ gap check_660c78b131a2_28 e :=
  gap_iff check_660c78b131a2_28 e
example : tests check_660c78b131a2_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第二十九条（节选）　机动车和非道路移动机械的生产、销售企业，在本市生产和销售新生产的机动车和非道路移动机械的，应当符合本市执行的国家排放标准。
标准规范核对
-/
def check_660c78b131a2_29 : Rule := ⟨.technical, "机动车和非道路移动机械的生产、销售企业，在本市生产和销售新生产的机动车和非道路移动机械的，", "符合", "本市执行的国家排放标准", []⟩
theorem rule_660c78b131a2_29 (e : Evidence) :
    review check_660c78b131a2_29 e = .unmet ↔ gap check_660c78b131a2_29 e :=
  gap_iff check_660c78b131a2_29 e
example : tests check_660c78b131a2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第五条（节选）　市政设施的规划、设计和施工，应当符合国家和本省、市规定的技术规范和标准。
标准规范核对
-/
def check_4af20b95db40_5 : Rule := ⟨.technical, "市政设施的规划、设计和施工，", "符合", "国家和本省、市规定的技术规范和标准", []⟩
theorem rule_4af20b95db40_5 (e : Evidence) :
    review check_4af20b95db40_5 e = .unmet ↔ gap check_4af20b95db40_5 e :=
  gap_iff check_4af20b95db40_5 e
example : tests check_4af20b95db40_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第十四条（节选）　办公区、生活区的选址应当符合安全性要求。
规定要求核对
-/
def check_922c6e07c633_14 : Rule := ⟨.provisions, "办公区、生活区的选址", "符合", "安全性要求", []⟩
theorem rule_922c6e07c633_14 (e : Evidence) :
    review check_922c6e07c633_14 e = .unmet ↔ gap check_922c6e07c633_14 e :=
  gap_iff check_922c6e07c633_14 e
example : tests check_922c6e07c633_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第九条（节选）　抗震防灾专项规划应当符合国家城市抗震防灾规划标准，
标准规范核对
-/
def check_d8e6ea65a6e3_9 : Rule := ⟨.technical, "抗震防灾专项规划", "符合", "国家城市抗震防灾规划标准", []⟩
theorem rule_d8e6ea65a6e3_9 (e : Evidence) :
    review check_d8e6ea65a6e3_9 e = .unmet ↔ gap check_d8e6ea65a6e3_9 e :=
  gap_iff check_d8e6ea65a6e3_9 e
example : tests check_d8e6ea65a6e3_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十三条（节选）　建设工程的选址，应当符合抗震防灾专项规划。
规划方案核对
-/
def check_d8e6ea65a6e3_13 : Rule := ⟨.planning, "建设工程的选址，", "符合", "抗震防灾专项规划", []⟩
theorem rule_d8e6ea65a6e3_13 (e : Evidence) :
    review check_d8e6ea65a6e3_13 e = .unmet ↔ gap check_d8e6ea65a6e3_13 e :=
  gap_iff check_d8e6ea65a6e3_13 e
example : tests check_d8e6ea65a6e3_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第三条（节选）　数字经济发展应当遵循创新引领、融合发展、应用牵引、数据赋能、安全有序、系统推进、开放合作、包容审慎的原则。
并列原则核对
-/
def check_db32acbd181b_3 : Rule := ⟨.principles, "数字经济发展", "遵循", "创新引领", ["融合发展", "应用牵引", "数据赋能", "安全有序", "系统推进", "开放合作", "包容审慎"]⟩
theorem rule_db32acbd181b_3 (e : Evidence) :
    review check_db32acbd181b_3 e = .unmet ↔ gap check_db32acbd181b_3 e :=
  gap_iff check_db32acbd181b_3 e
example : tests check_db32acbd181b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十七条（节选）　对残疾人家庭的房屋征收补偿安置，应当遵循就地、就近和方便生活的原则；
并列原则核对
-/
def check_064d3b7bbd89_17 : Rule := ⟨.principles, "对残疾人家庭的房屋征收补偿安置，", "遵循", "就地", ["就近和方便生活"]⟩
theorem rule_064d3b7bbd89_17 (e : Evidence) :
    review check_064d3b7bbd89_17 e = .unmet ↔ gap check_064d3b7bbd89_17 e :=
  gap_iff check_064d3b7bbd89_17 e
example : tests check_064d3b7bbd89_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第十七条（节选）　农村道路的规划、建设应当符合消防技术标准，
标准规范核对
-/
def check_cf892b4be120_17 : Rule := ⟨.technical, "农村道路的规划、建设", "符合", "消防技术标准", []⟩
theorem rule_cf892b4be120_17 (e : Evidence) :
    review check_cf892b4be120_17 e = .unmet ↔ gap check_cf892b4be120_17 e :=
  gap_iff check_cf892b4be120_17 e
example : tests check_cf892b4be120_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第三条（节选）　湿地公园的规划、建设、保护和管理，应当遵循保护优先、科学恢复、合理利用、持续发展的原则，
并列原则核对
-/
def check_c73f9a51d1e1_3 : Rule := ⟨.principles, "湿地公园的规划、建设、保护和管理，", "遵循", "保护优先", ["科学恢复", "合理利用", "持续发展"]⟩
theorem rule_c73f9a51d1e1_3 (e : Evidence) :
    review check_c73f9a51d1e1_3 e = .unmet ↔ gap check_c73f9a51d1e1_3 e :=
  gap_iff check_c73f9a51d1e1_3 e
example : tests check_c73f9a51d1e1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第七条（节选）　湿地公园规划编制，应当符合土地利用总体规划、城市总体规划和生态文明城市建设规划，
规划方案核对
-/
def check_c73f9a51d1e1_7 : Rule := ⟨.planning, "湿地公园规划编制，", "符合", "土地利用总体规划、城市总体规划和生态文明城市建设规划", []⟩
theorem rule_c73f9a51d1e1_7 (e : Evidence) :
    review check_c73f9a51d1e1_7 e = .unmet ↔ gap check_c73f9a51d1e1_7 e :=
  gap_iff check_c73f9a51d1e1_7 e
example : tests check_c73f9a51d1e1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第三条（节选）　燃气管理应当遵循统一规划、安全第一、保障供应、规范服务的原则。
并列原则核对
-/
def check_2daf069caf0e_3 : Rule := ⟨.principles, "燃气管理", "遵循", "统一规划", ["安全第一", "保障供应", "规范服务"]⟩
theorem rule_2daf069caf0e_3 (e : Evidence) :
    review check_2daf069caf0e_3 e = .unmet ↔ gap check_2daf069caf0e_3 e :=
  gap_iff check_2daf069caf0e_3 e
example : tests check_2daf069caf0e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第七条（节选）　燃气设施的建设，应当符合燃气发展规划。
规划方案核对
-/
def check_2daf069caf0e_7 : Rule := ⟨.planning, "燃气设施的建设，", "符合", "燃气发展规划", []⟩
theorem rule_2daf069caf0e_7 (e : Evidence) :
    review check_2daf069caf0e_7 e = .unmet ↔ gap check_2daf069caf0e_7 e :=
  gap_iff check_2daf069caf0e_7 e
example : tests check_2daf069caf0e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第三条（节选）　青岩古镇保护应当遵循规划统筹、严格保护、合理利用、科学管理的原则，
并列原则核对
-/
def check_d95d3177fdf7_3 : Rule := ⟨.principles, "青岩古镇保护", "遵循", "规划统筹", ["严格保护", "合理利用", "科学管理"]⟩
theorem rule_d95d3177fdf7_3 (e : Evidence) :
    review check_d95d3177fdf7_3 e = .unmet ↔ gap check_d95d3177fdf7_3 e :=
  gap_iff check_d95d3177fdf7_3 e
example : tests check_d95d3177fdf7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二十条（节选）　青岩古镇保护范围内设置经营场所、开展经营活动，应当符合保护规划的要求。
规划方案核对
-/
def check_d95d3177fdf7_20 : Rule := ⟨.planning, "青岩古镇保护范围内设置经营场所、开展经营活动，", "符合", "保护规划的要求", []⟩
theorem rule_d95d3177fdf7_20 (e : Evidence) :
    review check_d95d3177fdf7_20 e = .unmet ↔ gap check_d95d3177fdf7_20 e :=
  gap_iff check_d95d3177fdf7_20 e
example : tests check_d95d3177fdf7_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第三十一条（节选）　油烟净化设施的安装、使用、维护和油烟排放应当符合相关法律法规的规定。
规定要求核对
-/
def check_d95d3177fdf7_31 : Rule := ⟨.provisions, "油烟净化设施的安装、使用、维护和油烟排放", "符合", "相关法律法规的规定", []⟩
theorem rule_d95d3177fdf7_31 (e : Evidence) :
    review check_d95d3177fdf7_31 e = .unmet ↔ gap check_d95d3177fdf7_31 e :=
  gap_iff check_d95d3177fdf7_31 e
example : tests check_d95d3177fdf7_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十四条（节选）　综保区内企业的生产经营活动应当符合综保区各类规划和产业发展的要求，
规定要求核对
-/
def check_61a23c41406f_14 : Rule := ⟨.provisions, "综保区内企业的生产经营活动", "符合", "综保区各类规划和产业发展的要求", []⟩
theorem rule_61a23c41406f_14 (e : Evidence) :
    review check_61a23c41406f_14 e = .unmet ↔ gap check_61a23c41406f_14 e :=
  gap_iff check_61a23c41406f_14 e
example : tests check_61a23c41406f_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
