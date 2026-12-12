import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十六条（节选）　市和区人民政府应当根据本行政区域内经济社会发展需要，支持用人单位引进与产业发展和教育、科技、文化、卫生事业等相匹配的战略科学家、科技领军人才、创新创业团队、青年科技人才、卓越工程师、高技能人才、优秀企业家和职业经理人以及其他急需紧缺人才。
办理依据核对
-/
def check_78f151ec4977_26 : Rule := ⟨"市和区人民政府", none, .basedOn, "本行政区域内经济社会发展需要",
    "本行政区域内经济社会发展需要", [], some "支持用人单位引进与产业发展和教育、科技、文化、卫生事业等相匹配的战略科学家、科技领军人才、创新创业团队、青年科技人才、卓越工程师、高技能人才、优秀企业家和职业经理人以及其他急需紧缺人才"⟩
theorem rule_78f151ec4977_26 (e : Evidence) :
    review check_78f151ec4977_26 e = .unmet ↔ gap check_78f151ec4977_26 e :=
  gap_iff check_78f151ec4977_26 e
example : tests check_78f151ec4977_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二条（节选）　在本市行政区域内，从事供热规划、建设、经营、管理活动和用热活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_0ce0f903c0b2_2 : Rule := ⟨"在本市行政区域内，从事供热规划、建设、经营、管理活动和用热活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0ce0f903c0b2_2 (e : Evidence) :
    review check_0ce0f903c0b2_2 e = .unmet ↔ gap check_0ce0f903c0b2_2 e :=
  gap_iff check_0ce0f903c0b2_2 e
example : tests check_0ce0f903c0b2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十条（节选）　供热单位应当按照国家和本市有关规定提取供热设施折旧费。
依规办理核对
-/
def check_0ce0f903c0b2_30 : Rule := ⟨"供热单位", none, .applyRule, "国家和本市有关规定",
    "国家和本市有关规定", [], some "提取供热设施折旧费"⟩
theorem rule_0ce0f903c0b2_30 (e : Evidence) :
    review check_0ce0f903c0b2_30 e = .unmet ↔ gap check_0ce0f903c0b2_30 e :=
  gap_iff check_0ce0f903c0b2_30 e
example : tests check_0ce0f903c0b2_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二条（节选）　本市行政区域内的供电用电活动和相关管理活动，应当遵守本条例。
遵守执行核对
-/
def check_1932c9dd51bc_2 : Rule := ⟨"本市行政区域内的供电用电活动和相关管理活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1932c9dd51bc_2 (e : Evidence) :
    review check_1932c9dd51bc_2 e = .unmet ↔ gap check_1932c9dd51bc_2 e :=
  gap_iff check_1932c9dd51bc_2 e
example : tests check_1932c9dd51bc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二条（节选）　本市行政区域内大数据发展应用及相关活动应当遵守本条例。
遵守执行核对
-/
def check_2523c83fab3b_2 : Rule := ⟨"本市行政区域内大数据发展应用及相关活动", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2523c83fab3b_2 (e : Evidence) :
    review check_2523c83fab3b_2 e = .unmet ↔ gap check_2523c83fab3b_2 e :=
  gap_iff check_2523c83fab3b_2 e
example : tests check_2523c83fab3b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第二条（节选）　本市行政区域内的公共交通经营者、从业人员、乘客以及与公共交通活动相关的单位和个人，均应当遵守本条例。
遵守执行核对
-/
def check_3e00f0a7cfa9_2 : Rule := ⟨"本市行政区域内的公共交通经营者、从业人员、乘客以及与公共交通活动相关的单位和个人，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3e00f0a7cfa9_2 (e : Evidence) :
    review check_3e00f0a7cfa9_2 e = .unmet ↔ gap check_3e00f0a7cfa9_2 e :=
  gap_iff check_3e00f0a7cfa9_2 e
example : tests check_3e00f0a7cfa9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十四条（节选）　运营方应当按照合同约定向公众提供公共文化服务。
依规办理核对
-/
def check_41fc1e2ce7db_44 : Rule := ⟨"运营方", none, .applyRule, "合同约定",
    "合同约定", [], some "向公众提供公共文化服务"⟩
theorem rule_41fc1e2ce7db_44 (e : Evidence) :
    review check_41fc1e2ce7db_44 e = .unmet ↔ gap check_41fc1e2ce7db_44 e :=
  gap_iff check_41fc1e2ce7db_44 e
example : tests check_41fc1e2ce7db_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十七条（节选）　新建、改建或者扩建公共电信基础设施，应当按照国家有关规定实现共建共享。
依规办理核对
-/
def check_ee90328799ee_17 : Rule := ⟨"新建、改建或者扩建公共电信基础设施，", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "实现共建共享"⟩
theorem rule_ee90328799ee_17 (e : Evidence) :
    review check_ee90328799ee_17 e = .unmet ↔ gap check_ee90328799ee_17 e :=
  gap_iff check_ee90328799ee_17 e
example : tests check_ee90328799ee_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三条（节选）　本市公园事业的发展应当坚持政府主导、统一规划、合理布局、规范管理、群众参与、社会监督的原则。
原则适用核对
-/
def check_f36e820925ef_3 : Rule := ⟨"本市公园事业的发展", none, .principle, "政府主导、统一规划、合理布局、规范管理、群众参与、社会监督的原则",
    "政府主导、统一规划、合理布局、规范管理、群众参与、社会监督的原则", [], none⟩
theorem rule_f36e820925ef_3 (e : Evidence) :
    review check_f36e820925ef_3 e = .unmet ↔ gap check_f36e820925ef_3 e :=
  gap_iff check_f36e820925ef_3 e
example : tests check_f36e820925ef_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三条（节选）　公路的发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护并重的原则。
原则适用核对
-/
def check_14204e7dde11_3 : Rule := ⟨"公路的发展", none, .principle, "全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护并重的原则",
    "全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护并重的原则", [], none⟩
theorem rule_14204e7dde11_3 (e : Evidence) :
    review check_14204e7dde11_3 e = .unmet ↔ gap check_14204e7dde11_3 e :=
  gap_iff check_14204e7dde11_3 e
example : tests check_14204e7dde11_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十八条（节选）　在建或者已经投入运营的收费公路，应当按照统一标准，逐步配置相应的智能化管理系统。
依规办理核对
-/
def check_14204e7dde11_38 : Rule := ⟨"在建或者已经投入运营的收费公路，", none, .applyRule, "统一标准",
    "统一标准", [], some "逐步配置相应的智能化管理系统"⟩
theorem rule_14204e7dde11_38 (e : Evidence) :
    review check_14204e7dde11_38 e = .unmet ↔ gap check_14204e7dde11_38 e :=
  gap_iff check_14204e7dde11_38 e
example : tests check_14204e7dde11_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第二条（节选）　在本市行政区域内从事犬类饲养、买卖以及其他经营、服务活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_47538edad17c_2 : Rule := ⟨"在本市行政区域内从事犬类饲养、买卖以及其他经营、服务活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_47538edad17c_2 (e : Evidence) :
    review check_47538edad17c_2 e = .unmet ↔ gap check_47538edad17c_2 e :=
  gap_iff check_47538edad17c_2 e
example : tests check_47538edad17c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第三条（节选）　农民教育培训应当坚持政府主导、统筹规划、社会参与、注重实效的原则。
原则适用核对
-/
def check_4cf63227d35b_3 : Rule := ⟨"农民教育培训", none, .principle, "政府主导、统筹规划、社会参与、注重实效的原则",
    "政府主导、统筹规划、社会参与、注重实效的原则", [], none⟩
theorem rule_4cf63227d35b_3 (e : Evidence) :
    review check_4cf63227d35b_3 e = .unmet ↔ gap check_4cf63227d35b_3 e :=
  gap_iff check_4cf63227d35b_3 e
example : tests check_4cf63227d35b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第三条（节选）　立法听证应当遵循公开、公平和有序原则。
原则适用核对
-/
def check_e57897d929e7_3 : Rule := ⟨"立法听证", none, .principle, "公开、公平和有序原则",
    "公开、公平和有序原则", [], none⟩
theorem rule_e57897d929e7_3 (e : Evidence) :
    review check_e57897d929e7_3 e = .unmet ↔ gap check_e57897d929e7_3 e :=
  gap_iff check_e57897d929e7_3 e
example : tests check_e57897d929e7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_afcb3a1cbe7d_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_afcb3a1cbe7d_3 (e : Evidence) :
    review check_afcb3a1cbe7d_3 e = .unmet ↔ gap check_afcb3a1cbe7d_3 e :=
  gap_iff check_afcb3a1cbe7d_3 e
example : tests check_afcb3a1cbe7d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第十七条（节选）　司法鉴定机构设立分支机构，应当按照本条例第十条的规定申请登记并取得司法鉴定许可证。
依规办理核对
-/
def check_ee98dc9bc782_17 : Rule := ⟨"司法鉴定机构设立分支机构，", none, .applyRule, "本条例第十条的规定",
    "本条例第十条的规定", [], some "申请登记并取得司法鉴定许可证"⟩
theorem rule_ee98dc9bc782_17 (e : Evidence) :
    review check_ee98dc9bc782_17 e = .unmet ↔ gap check_ee98dc9bc782_17 e :=
  gap_iff check_ee98dc9bc782_17 e
example : tests check_ee98dc9bc782_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_3edf90c2581f_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_3edf90c2581f_3 (e : Evidence) :
    review check_3edf90c2581f_3 e = .unmet ↔ gap check_3edf90c2581f_3 e :=
  gap_iff check_3edf90c2581f_3 e
example : tests check_3edf90c2581f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二条（节选）　在本市制定和实施城乡规划，进行各类建设，必须遵守本条例。
遵守执行核对
-/
def check_c2f1437f4504_2 : Rule := ⟨"在本市制定和实施城乡规划，进行各类建设，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c2f1437f4504_2 (e : Evidence) :
    review check_c2f1437f4504_2 e = .unmet ↔ gap check_c2f1437f4504_2 e :=
  gap_iff check_c2f1437f4504_2 e
example : tests check_c2f1437f4504_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十条（节选）　各类开发建设活动，应当依据城乡规划合理安排建设用地。
依规办理核对
-/
def check_c2f1437f4504_40 : Rule := ⟨"各类开发建设活动，", none, .applyRule, "城乡规划",
    "城乡规划", [], some "合理安排建设用地"⟩
theorem rule_c2f1437f4504_40 (e : Evidence) :
    review check_c2f1437f4504_40 e = .unmet ↔ gap check_c2f1437f4504_40 e :=
  gap_iff check_c2f1437f4504_40 e
example : tests check_c2f1437f4504_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第十一条（节选）　城市供水用水使用的设备、管材和器具，应当符合国家标准、行业标准或者地方标准。
符合要求核对
-/
def check_bbd99c4fbf77_11 : Rule := ⟨"城市供水用水使用的设备、管材和器具，", none, .matchRule, "国家标准、行业标准或者地方标准",
    "国家标准、行业标准或者地方标准", [], none⟩
theorem rule_bbd99c4fbf77_11 (e : Evidence) :
    review check_bbd99c4fbf77_11 e = .unmet ↔ gap check_bbd99c4fbf77_11 e :=
  gap_iff check_bbd99c4fbf77_11 e
example : tests check_bbd99c4fbf77_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四条（节选）　从事城市道路规划建设、养护维修、路政管理以及使用城市道路的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_8bb03f697d33_4 : Rule := ⟨"从事城市道路规划建设、养护维修、路政管理以及使用城市道路的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8bb03f697d33_4 (e : Evidence) :
    review check_8bb03f697d33_4 e = .unmet ↔ gap check_8bb03f697d33_4 e :=
  gap_iff check_8bb03f697d33_4 e
example : tests check_8bb03f697d33_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文节选
第八条（节选）　生产、销售、使用的技防产品和设计、安装的技防系统，应当符合相应的技术标准。
符合要求核对
-/
def check_972744e0dccb_8 : Rule := ⟨"生产、销售、使用的技防产品和设计、安装的技防系统，", none, .matchRule, "相应的技术标准",
    "相应的技术标准", [], none⟩
theorem rule_972744e0dccb_8 (e : Evidence) :
    review check_972744e0dccb_8 e = .unmet ↔ gap check_972744e0dccb_8 e :=
  gap_iff check_972744e0dccb_8 e
example : tests check_972744e0dccb_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十五条（节选）　在保护和建设控制范围内的建设活动，应当遵守有关规定。
遵守执行核对
-/
def check_8b3b780d39d7_45 : Rule := ⟨"在保护和建设控制范围内的建设活动，", none, .observe, "有关规定",
    "有关规定", [], none⟩
theorem rule_8b3b780d39d7_45 (e : Evidence) :
    review check_8b3b780d39d7_45 e = .unmet ↔ gap check_8b3b780d39d7_45 e :=
  gap_iff check_8b3b780d39d7_45 e
example : tests check_8b3b780d39d7_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二条（节选）　本市行政区域内的一切组织和个人，应当遵守本办法。
遵守执行核对
-/
def check_c64f659481e4_2 : Rule := ⟨"本市行政区域内的一切组织和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_c64f659481e4_2 (e : Evidence) :
    review check_c64f659481e4_2 e = .unmet ↔ gap check_c64f659481e4_2 e :=
  gap_iff check_c64f659481e4_2 e
example : tests check_c64f659481e4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第二十五条（节选）　市和区县人民政府，应当按照国家规定完成战略物资储备任务。
依规办理核对
-/
def check_3a0d0d1d67c3_25 : Rule := ⟨"市和区县人民政府，", none, .applyRule, "国家规定",
    "国家规定", [], some "完成战略物资储备任务"⟩
theorem rule_3a0d0d1d67c3_25 (e : Evidence) :
    review check_3a0d0d1d67c3_25 e = .unmet ↔ gap check_3a0d0d1d67c3_25 e :=
  gap_iff check_3a0d0d1d67c3_25 e
example : tests check_3a0d0d1d67c3_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十四条（节选）　依法征收或者征用归侨、侨眷的房屋，应当按照国家和本市有关规定，给予安置、补偿。
依规办理核对
-/
def check_c74f1b2cd4e7_14 : Rule := ⟨"依法征收或者征用归侨、侨眷的房屋，", none, .applyRule, "国家和本市有关规定",
    "国家和本市有关规定", [], some "给予安置、补偿"⟩
theorem rule_c74f1b2cd4e7_14 (e : Evidence) :
    review check_c74f1b2cd4e7_14 e = .unmet ↔ gap check_c74f1b2cd4e7_14 e :=
  gap_iff check_c74f1b2cd4e7_14 e
example : tests check_c74f1b2cd4e7_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第二条（节选）　在本市行政区域内从事水土保持活动，应当遵守本办法。
遵守执行核对
-/
def check_7f837aac0764_2 : Rule := ⟨"在本市行政区域内从事水土保持活动，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_7f837aac0764_2 (e : Evidence) :
    review check_7f837aac0764_2 e = .unmet ↔ gap check_7f837aac0764_2 e :=
  gap_iff check_7f837aac0764_2 e
example : tests check_7f837aac0764_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二条（节选）　凡在本市行政区域内开发、利用、节约、保护、管理水资源，防治水害，应当遵守《中华人民共和国水法》和本办法。
遵守执行核对
-/
def check_47bcc89184c6_2 : Rule := ⟨"凡在本市行政区域内开发、利用、节约、保护、管理水资源，防治水害，", some "本市行政区域内", .observe, "《中华人民共和国水法》和本办法",
    "《中华人民共和国水法》和本办法", [], none⟩
theorem rule_47bcc89184c6_2 (e : Evidence) :
    review check_47bcc89184c6_2 e = .unmet ↔ gap check_47bcc89184c6_2 e :=
  gap_iff check_47bcc89184c6_2 e
example : tests check_47bcc89184c6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十一条（节选）　新建或者改造城镇公共设施、居民区和住宅，应当按照国家和本市有关规定，建设适合老年人生活和活动的配套设施。
依规办理核对
-/
def check_cfb3ec064d78_11 : Rule := ⟨"新建或者改造城镇公共设施、居民区和住宅，", none, .applyRule, "国家和本市有关规定",
    "国家和本市有关规定", [], some "建设适合老年人生活和活动的配套设施"⟩
theorem rule_cfb3ec064d78_11 (e : Evidence) :
    review check_cfb3ec064d78_11 e = .unmet ↔ gap check_cfb3ec064d78_11 e :=
  gap_iff check_cfb3ec064d78_11 e
example : tests check_cfb3ec064d78_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二条（节选）　凡在本市行政区域内的公共道路、露天公共场所和水上举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_630fae7820ff_2 : Rule := ⟨"凡在本市行政区域内的公共道路、露天公共场所和水上举行集会、游行、示威，", some "本市行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_630fae7820ff_2 (e : Evidence) :
    review check_630fae7820ff_2 e = .unmet ↔ gap check_630fae7820ff_2 e :=
  gap_iff check_630fae7820ff_2 e
example : tests check_630fae7820ff_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第四条（节选）　工会劳动法律监督应当遵循依法监督、依靠群众、客观公正、平等协商、密切合作的原则。
原则适用核对
-/
def check_6583d99f1c45_4 : Rule := ⟨"工会劳动法律监督", none, .principle, "依法监督、依靠群众、客观公正、平等协商、密切合作的原则",
    "依法监督、依靠群众、客观公正、平等协商、密切合作的原则", [], none⟩
theorem rule_6583d99f1c45_4 (e : Evidence) :
    review check_6583d99f1c45_4 e = .unmet ↔ gap check_6583d99f1c45_4 e :=
  gap_iff check_6583d99f1c45_4 e
example : tests check_6583d99f1c45_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第二条（节选）　在本市行政区域内从事建设工程的新建、扩建、改建等有关活动以及实施建设工程施工安全监督管理，应当遵守本条例。
遵守执行核对
-/
def check_a0e88c5e36be_2 : Rule := ⟨"在本市行政区域内从事建设工程的新建、扩建、改建等有关活动以及实施建设工程施工安全监督管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a0e88c5e36be_2 (e : Evidence) :
    review check_a0e88c5e36be_2 e = .unmet ↔ gap check_a0e88c5e36be_2 e :=
  gap_iff check_a0e88c5e36be_2 e
example : tests check_a0e88c5e36be_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二条（节选）　在本市行政区域内从事建设工程的新建、改建、扩建等有关活动，以及对建设工程质量实施监督管理，应当遵守本条例。
遵守执行核对
-/
def check_300eb0c46c61_2 : Rule := ⟨"在本市行政区域内从事建设工程的新建、改建、扩建等有关活动，以及对建设工程质量实施监督管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_300eb0c46c61_2 (e : Evidence) :
    review check_300eb0c46c61_2 e = .unmet ↔ gap check_300eb0c46c61_2 e :=
  gap_iff check_300eb0c46c61_2 e
example : tests check_300eb0c46c61_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第三条（节选）　房地产交易应当遵循合法、平等、自愿和诚实信用的原则。
原则适用核对
-/
def check_fd2c5a07b0f7_3 : Rule := ⟨"房地产交易", none, .principle, "合法、平等、自愿和诚实信用的原则",
    "合法、平等、自愿和诚实信用的原则", [], none⟩
theorem rule_fd2c5a07b0f7_3 (e : Evidence) :
    review check_fd2c5a07b0f7_3 e = .unmet ↔ gap check_fd2c5a07b0f7_3 e :=
  gap_iff check_fd2c5a07b0f7_3 e
example : tests check_fd2c5a07b0f7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第三条（节选）　使用房屋应当遵循合法使用、定期检查、及时修缮、确保安全的原则。
原则适用核对
-/
def check_e762b438bbcc_3 : Rule := ⟨"使用房屋", none, .principle, "合法使用、定期检查、及时修缮、确保安全的原则",
    "合法使用、定期检查、及时修缮、确保安全的原则", [], none⟩
theorem rule_e762b438bbcc_3 (e : Evidence) :
    review check_e762b438bbcc_3 e = .unmet ↔ gap check_e762b438bbcc_3 e :=
  gap_iff check_e762b438bbcc_3 e
example : tests check_e762b438bbcc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二条（节选）　在本市行政区域内从事招标投标活动和对招标投标活动进行监督管理，应当遵守《中华人民共和国招标投标法》和本条例。
遵守执行核对
-/
def check_ace1addfd1ec_2 : Rule := ⟨"在本市行政区域内从事招标投标活动和对招标投标活动进行监督管理，", some "本市行政区域内", .observe, "《中华人民共和国招标投标法》和本条例",
    "《中华人民共和国招标投标法》和本条例", [], none⟩
theorem rule_ace1addfd1ec_2 (e : Evidence) :
    review check_ace1addfd1ec_2 e = .unmet ↔ gap check_ace1addfd1ec_2 e :=
  gap_iff check_ace1addfd1ec_2 e
example : tests check_ace1addfd1ec_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第五条（节选）　市级政府投资应当遵循科学决策、统筹平衡、规范管理、注重绩效、公开透明的原则。
原则适用核对
-/
def check_b1a2fea0e82d_5 : Rule := ⟨"市级政府投资", none, .principle, "科学决策、统筹平衡、规范管理、注重绩效、公开透明的原则",
    "科学决策", ["统筹平衡", "规范管理", "注重绩效", "公开透明"], none⟩
theorem rule_b1a2fea0e82d_5 (e : Evidence) :
    review check_b1a2fea0e82d_5 e = .unmet ↔ gap check_b1a2fea0e82d_5 e :=
  gap_iff check_b1a2fea0e82d_5 e
example : tests check_b1a2fea0e82d_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第三条（节选）　本市无线电管理应当遵循科学管理、保护资源、保障安全、促进发展的原则。
原则适用核对
-/
def check_a9f4e770646b_3 : Rule := ⟨"本市无线电管理", none, .principle, "科学管理、保护资源、保障安全、促进发展的原则",
    "科学管理", ["保护资源", "保障安全", "促进发展"], none⟩
theorem rule_a9f4e770646b_3 (e : Evidence) :
    review check_a9f4e770646b_3 e = .unmet ↔ gap check_a9f4e770646b_3 e :=
  gap_iff check_a9f4e770646b_3 e
example : tests check_a9f4e770646b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第三条（节选）　在本市行政区域内从事植物保护以及相关技术和产品的研究、试验、示范与推广等活动，应当遵守本条例。
遵守执行核对
-/
def check_ecb1b01eda90_3 : Rule := ⟨"在本市行政区域内从事植物保护以及相关技术和产品的研究、试验、示范与推广等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ecb1b01eda90_3 (e : Evidence) :
    review check_ecb1b01eda90_3 e = .unmet ↔ gap check_ecb1b01eda90_3 e :=
  gap_iff check_ecb1b01eda90_3 e
example : tests check_ecb1b01eda90_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第四条（节选）　植物保护工作应当坚持预防为主、综合治理、保障农林产品质量安全、保护生态环境的原则。
原则适用核对
-/
def check_ecb1b01eda90_4 : Rule := ⟨"植物保护工作", none, .principle, "预防为主、综合治理、保障农林产品质量安全、保护生态环境的原则",
    "预防为主、综合治理、保障农林产品质量安全、保护生态环境的原则", [], none⟩
theorem rule_ecb1b01eda90_4 (e : Evidence) :
    review check_ecb1b01eda90_4 e = .unmet ↔ gap check_ecb1b01eda90_4 e :=
  gap_iff check_ecb1b01eda90_4 e
example : tests check_ecb1b01eda90_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第二条（节选）　在本市行政区域和毗邻海域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究以及气象信息传播等活动，应当遵守本条例。
遵守执行核对
-/
def check_791c271d9640_2 : Rule := ⟨"在本市行政区域和毗邻海域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究以及气象信息传播等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_791c271d9640_2 (e : Evidence) :
    review check_791c271d9640_2 e = .unmet ↔ gap check_791c271d9640_2 e :=
  gap_iff check_791c271d9640_2 e
example : tests check_791c271d9640_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三十七条（节选）　水污染防治设施应当符合经批准或者备案的环境影响评价文件的要求。
符合要求核对
-/
def check_1565e1b7abde_37 : Rule := ⟨"水污染防治设施", none, .matchRule, "经批准或者备案的环境影响评价文件的要求",
    "经批准或者备案的环境影响评价文件的要求", [], none⟩
theorem rule_1565e1b7abde_37 (e : Evidence) :
    review check_1565e1b7abde_37 e = .unmet ↔ gap check_1565e1b7abde_37 e :=
  gap_iff check_1565e1b7abde_37 e
example : tests check_1565e1b7abde_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二条（节选）　在本市行政区域内从事测绘活动，应当遵守本条例。
遵守执行核对
-/
def check_fdd73ddfb5d6_2 : Rule := ⟨"在本市行政区域内从事测绘活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fdd73ddfb5d6_2 (e : Evidence) :
    review check_fdd73ddfb5d6_2 e = .unmet ↔ gap check_fdd73ddfb5d6_2 e :=
  gap_iff check_fdd73ddfb5d6_2 e
example : tests check_fdd73ddfb5d6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二条（节选）　在本市行政区域毗邻海域持续使用特定海域三个月以上排他性使用海域活动和不足三个月临时排他性使用海域活动，以及海域使用的监督管理，应当遵守本条例。
遵守执行核对
-/
def check_8d1b01266d62_2 : Rule := ⟨"在本市行政区域毗邻海域持续使用特定海域三个月以上排他性使用海域活动和不足三个月临时排他性使用海域活动，以及海域使用的监督管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8d1b01266d62_2 (e : Evidence) :
    review check_8d1b01266d62_2 e = .unmet ↔ gap check_8d1b01266d62_2 e :=
  gap_iff check_8d1b01266d62_2 e
example : tests check_8d1b01266d62_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二条（节选）　经营者向消费者提供商品和服务，应当遵守国家有关法律、法规和本条例。
遵守执行核对
-/
def check_25aa9dd86caf_2 : Rule := ⟨"经营者向消费者提供商品和服务，", none, .observe, "国家有关法律、法规和本条例",
    "国家有关法律、法规和本条例", [], none⟩
theorem rule_25aa9dd86caf_2 (e : Evidence) :
    review check_25aa9dd86caf_2 e = .unmet ↔ gap check_25aa9dd86caf_2 e :=
  gap_iff check_25aa9dd86caf_2 e
example : tests check_25aa9dd86caf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二条（节选）　在本市行政区域和管理的毗邻海域内，从事渔业生产及与渔业活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_d30e0f7c973c_2 : Rule := ⟨"在本市行政区域和管理的毗邻海域内，从事渔业生产及与渔业活动有关的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d30e0f7c973c_2 (e : Evidence) :
    review check_d30e0f7c973c_2 e = .unmet ↔ gap check_d30e0f7c973c_2 e :=
  gap_iff check_d30e0f7c973c_2 e
example : tests check_d30e0f7c973c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二条（节选）　本市行政区域内的机关、团体、部队、学校、街道、乡镇、村庄、企业事业组织等单位和个人，应当按照本条例的规定做好爱国卫生工作。
依规办理核对
-/
def check_cdf1fbc5e57d_2 : Rule := ⟨"本市行政区域内的机关、团体、部队、学校、街道、乡镇、村庄、企业事业组织等单位和个人，", some "本市行政区域内", .applyRule, "本条例的规定",
    "本条例的规定", [], some "做好爱国卫生工作"⟩
theorem rule_cdf1fbc5e57d_2 (e : Evidence) :
    review check_cdf1fbc5e57d_2 e = .unmet ↔ gap check_cdf1fbc5e57d_2 e :=
  gap_iff check_cdf1fbc5e57d_2 e
example : tests check_cdf1fbc5e57d_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二条（节选）　在本市行政区域内的公民、法人和其他组织应当遵守本条例。
遵守执行核对
-/
def check_56e5d664e1ad_2 : Rule := ⟨"在本市行政区域内的公民、法人和其他组织", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_56e5d664e1ad_2 (e : Evidence) :
    review check_56e5d664e1ad_2 e = .unmet ↔ gap check_56e5d664e1ad_2 e :=
  gap_iff check_56e5d664e1ad_2 e
example : tests check_56e5d664e1ad_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二条（节选）　在本市行政区域内勘查、开采和管理矿产资源，必须遵守本条例。
遵守执行核对
-/
def check_f9fb3963a707_2 : Rule := ⟨"在本市行政区域内勘查、开采和管理矿产资源，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f9fb3963a707_2 (e : Evidence) :
    review check_f9fb3963a707_2 e = .unmet ↔ gap check_f9fb3963a707_2 e :=
  gap_iff check_f9fb3963a707_2 e
example : tests check_f9fb3963a707_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第八条（节选）　蓄滞洪区的土地利用、开发和各项建设必须符合防洪的要求。
符合要求核对
-/
def check_0445e0254d69_8 : Rule := ⟨"蓄滞洪区的土地利用、开发和各项建设", none, .matchRule, "防洪的要求",
    "防洪的要求", [], none⟩
theorem rule_0445e0254d69_8 (e : Evidence) :
    review check_0445e0254d69_8 e = .unmet ↔ gap check_0445e0254d69_8 e :=
  gap_iff check_0445e0254d69_8 e
example : tests check_0445e0254d69_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二条（节选）　在本市行政区域内从事计量活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_7a93d9ae69e7_2 : Rule := ⟨"在本市行政区域内从事计量活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7a93d9ae69e7_2 (e : Evidence) :
    review check_7a93d9ae69e7_2 e = .unmet ↔ gap check_7a93d9ae69e7_2 e :=
  gap_iff check_7a93d9ae69e7_2 e
example : tests check_7a93d9ae69e7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第二条（节选）　在本市行政区域内从事与轨道交通运营安全有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_c1d7edb43805_2 : Rule := ⟨"在本市行政区域内从事与轨道交通运营安全有关的活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c1d7edb43805_2 (e : Evidence) :
    review check_c1d7edb43805_2 e = .unmet ↔ gap check_c1d7edb43805_2 e :=
  gap_iff check_c1d7edb43805_2 e
example : tests check_c1d7edb43805_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三条（节选）　预算审查监督应当坚持党的领导、依法实施、公开透明、全面规范、注重实效的原则。
原则适用核对
-/
def check_83d7a4b95db2_3 : Rule := ⟨"预算审查监督", none, .principle, "党的领导、依法实施、公开透明、全面规范、注重实效的原则",
    "党的领导、依法实施、公开透明、全面规范、注重实效的原则", [], none⟩
theorem rule_83d7a4b95db2_3 (e : Evidence) :
    review check_83d7a4b95db2_3 e = .unmet ↔ gap check_83d7a4b95db2_3 e :=
  gap_iff check_83d7a4b95db2_3 e
example : tests check_83d7a4b95db2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第二条（节选）　本市行政区域内食用农产品的生产、贮存和运输、市场销售，农业投入品的使用，应当遵守本条例的有关规定。
遵守执行核对
-/
def check_19272fb95564_2 : Rule := ⟨"本市行政区域内食用农产品的生产、贮存和运输、市场销售，农业投入品的使用，", some "本市行政区域内", .observe, "本条例的有关规定",
    "本条例的有关规定", [], none⟩
theorem rule_19272fb95564_2 (e : Evidence) :
    review check_19272fb95564_2 e = .unmet ↔ gap check_19272fb95564_2 e :=
  gap_iff check_19272fb95564_2 e
example : tests check_19272fb95564_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
