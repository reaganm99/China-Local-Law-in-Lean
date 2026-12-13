import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十条（节选）　需要到有关机关单位表达意愿的，经人民警察现场负责人许可，可以进入一至五人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_833d1365f39a_20 : Rule :=
  ⟨"需要到有关机关单位表达意愿的，经人民警察现场负责人许可，", "本分句依上下文确定的适用主体", "", "进入一至五人", .choice⟩
theorem rule_833d1365f39a_20 (e : Evidence) :
    review check_833d1365f39a_20 e = outcome check_833d1365f39a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_833d1365f39a_20.context = .yes ∧ e.party check_833d1365f39a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_833d1365f39a_20.action = .yes ∧ qualification check_833d1365f39a_20 e = .yes :=
  review_iff check_833d1365f39a_20 e
example : tests check_833d1365f39a_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第三十七条（节选）　犬只领养人应当到公安机关办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d9d6755b5dc_37 : Rule :=
  ⟨"犬只领养人", "本分句依上下文确定的适用主体", "", "到公安机关办理养犬登记", .duty⟩
theorem rule_8d9d6755b5dc_37 (e : Evidence) :
    review check_8d9d6755b5dc_37 e = outcome check_8d9d6755b5dc_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9d6755b5dc_37.context = .yes ∧ e.party check_8d9d6755b5dc_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9d6755b5dc_37.action = .yes ∧ qualification check_8d9d6755b5dc_37 e = .yes :=
  review_iff check_8d9d6755b5dc_37 e
example : tests check_8d9d6755b5dc_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十八条（节选）　市、县（市、区）、乡（镇）人民政府和有关部门应当加强对农村自建房建设工程抗震设防的管理，提高抗震性能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76cfd516c917_28 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府和有关部门", "市、县（市、区）、乡（镇）人民政府和有关部门", "", "加强对农村自建房建设工程抗震设防的管理，提高抗震性能", .duty⟩
theorem rule_76cfd516c917_28 (e : Evidence) :
    review check_76cfd516c917_28 e = outcome check_76cfd516c917_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cfd516c917_28.context = .yes ∧ e.party check_76cfd516c917_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cfd516c917_28.action = .yes ∧ qualification check_76cfd516c917_28 e = .yes :=
  review_iff check_76cfd516c917_28 e
example : tests check_76cfd516c917_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十三条（节选）　监理方应当对施工安全进行监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76cfd516c917_33 : Rule :=
  ⟨"监理方", "本分句依上下文确定的适用主体", "", "对施工安全进行监督管理", .duty⟩
theorem rule_76cfd516c917_33 (e : Evidence) :
    review check_76cfd516c917_33 e = outcome check_76cfd516c917_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cfd516c917_33.context = .yes ∧ e.party check_76cfd516c917_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cfd516c917_33.action = .yes ∧ qualification check_76cfd516c917_33 e = .yes :=
  review_iff check_76cfd516c917_33 e
example : tests check_76cfd516c917_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十八条（节选）　市、县（市、区）人民政府农业农村主管部门应当加强官方兽医的培训、考核和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6db6170ec30e_38 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", "市、县（市、区）人民政府农业农村主管部门", "", "加强官方兽医的培训、考核和管理", .duty⟩
theorem rule_6db6170ec30e_38 (e : Evidence) :
    review check_6db6170ec30e_38 e = outcome check_6db6170ec30e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6db6170ec30e_38.context = .yes ∧ e.party check_6db6170ec30e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6db6170ec30e_38.action = .yes ∧ qualification check_6db6170ec30e_38 e = .yes :=
  review_iff check_6db6170ec30e_38 e
example : tests check_6db6170ec30e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十三条（节选）　市、县（市、区）人民政府编制国土空间规划、控制性详细规划，应当统筹推进养老、托幼、配餐、医疗、购物、文体、警务等生活设施改造，打造功能设施完备、资源配置有效、居民生活便捷的生活服务圈，满足居民生活需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8e921adfebe_13 : Rule :=
  ⟨"市、县（市、区）人民政府编制国土空间规划、控制性详细规划，", "本分句依上下文确定的适用主体", "", "统筹推进养老、托幼、配餐、医疗、购物、文体、警务等生活设施改造，打造功能设施完备、资源配置有效、居民生活便捷的生活服务圈，满足居民生活需求", .duty⟩
theorem rule_d8e921adfebe_13 (e : Evidence) :
    review check_d8e921adfebe_13 e = outcome check_d8e921adfebe_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e921adfebe_13.context = .yes ∧ e.party check_d8e921adfebe_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e921adfebe_13.action = .yes ∧ qualification check_d8e921adfebe_13 e = .yes :=
  review_iff check_d8e921adfebe_13 e
example : tests check_d8e921adfebe_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十二条（节选）　发生突发事件时，居（村）民委员会应当按照人民政府的决定、命令，进行宣传动员，组织居民开展防治、救助活动，协助维护社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8e921adfebe_32 : Rule :=
  ⟨"发生突发事件时", "居（村）民委员会", "", "按照人民政府的决定、命令，进行宣传动员，组织居民开展防治、救助活动，协助维护社会秩序", .duty⟩
theorem rule_d8e921adfebe_32 (e : Evidence) :
    review check_d8e921adfebe_32 e = outcome check_d8e921adfebe_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e921adfebe_32.context = .yes ∧ e.party check_d8e921adfebe_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e921adfebe_32.action = .yes ∧ qualification check_d8e921adfebe_32 e = .yes :=
  review_iff check_d8e921adfebe_32 e
example : tests check_d8e921adfebe_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十条（节选）　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具备相应资质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95e8e9156565_20 : Rule :=
  ⟨"地下管线工程的勘察、测绘、设计、施工和监理单位，", "本分句依上下文确定的适用主体", "", "具备相应资质", .duty⟩
theorem rule_95e8e9156565_20 (e : Evidence) :
    review check_95e8e9156565_20 e = outcome check_95e8e9156565_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_95e8e9156565_20.context = .yes ∧ e.party check_95e8e9156565_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95e8e9156565_20.action = .yes ∧ qualification check_95e8e9156565_20 e = .yes :=
  review_iff check_95e8e9156565_20 e
example : tests check_95e8e9156565_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四十七条（节选）　地下管网信息管理应当坚持标准统一、互联互通、资源整合，遵守信息安全和保密的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95e8e9156565_47 : Rule :=
  ⟨"地下管网信息管理", "地下管网信息管理", "", "坚持标准统一、互联互通、资源整合，遵守信息安全和保密的规定", .duty⟩
theorem rule_95e8e9156565_47 (e : Evidence) :
    review check_95e8e9156565_47 e = outcome check_95e8e9156565_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_95e8e9156565_47.context = .yes ∧ e.party check_95e8e9156565_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95e8e9156565_47.action = .yes ∧ qualification check_95e8e9156565_47 e = .yes :=
  review_iff check_95e8e9156565_47 e
example : tests check_95e8e9156565_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十五条（节选）　敷设地下管线需穿越、改建或者迁移城市排水设施的，建设单位应当事先征得市城市排水主管部门同意并承担重建、改造费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c417e9b154_15 : Rule :=
  ⟨"敷设地下管线需穿越、改建或者迁移城市排水设施的", "建设单位", "事先", "征得市城市排水主管部门同意并承担重建、改造费用", .duty⟩
theorem rule_67c417e9b154_15 (e : Evidence) :
    review check_67c417e9b154_15 e = outcome check_67c417e9b154_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c417e9b154_15.context = .yes ∧ e.party check_67c417e9b154_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c417e9b154_15.action = .yes ∧ qualification check_67c417e9b154_15 e = .yes :=
  review_iff check_67c417e9b154_15 e
example : tests check_67c417e9b154_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十七条（节选）　城市桥梁管理机构和管理单位应当在城市桥梁明显部位设置限载、限高等标志，并保持其完好、清晰。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51625aff058f_27 : Rule :=
  ⟨"城市桥梁管理机构和管理单位", "城市桥梁管理机构和管理单位", "", "在城市桥梁明显部位设置限载、限高等标志，并保持其完好、清晰", .duty⟩
theorem rule_51625aff058f_27 (e : Evidence) :
    review check_51625aff058f_27 e = outcome check_51625aff058f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_51625aff058f_27.context = .yes ∧ e.party check_51625aff058f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51625aff058f_27.action = .yes ∧ qualification check_51625aff058f_27 e = .yes :=
  review_iff check_51625aff058f_27 e
example : tests check_51625aff058f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第三十五条（节选）　城市桥梁遭遇自然灾害或者人为事故造成损坏时，城市桥梁行政主管部门、城市桥梁管理机构和管理单位以及市辖区人民政府应当采取措施，迅速组织抢修，防止损失扩大。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51625aff058f_35 : Rule :=
  ⟨"城市桥梁遭遇自然灾害或者人为事故造成损坏时", "城市桥梁行政主管部门、城市桥梁管理机构和管理单位以及市辖区人民政府", "", "采取措施，迅速组织抢修，防止损失扩大", .duty⟩
theorem rule_51625aff058f_35 (e : Evidence) :
    review check_51625aff058f_35 e = outcome check_51625aff058f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_51625aff058f_35.context = .yes ∧ e.party check_51625aff058f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51625aff058f_35.action = .yes ∧ qualification check_51625aff058f_35 e = .yes :=
  review_iff check_51625aff058f_35 e
example : tests check_51625aff058f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十四条（节选）　市人民政府城市绿化主管部门、规划和自然资源部门应当会同有关部门，依托水系、道路、公园绿地、防护林带等自然资源和线性廊道，将生态、文化、交通等要素有机结合，统筹规划和建设纵横贯通的绿道网络，为公众提供便捷舒适的慢行、健身、休闲空间。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2ddfae5d921_14 : Rule :=
  ⟨"市人民政府城市绿化主管部门、规划和自然资源部门", "市人民政府城市绿化主管部门、规划和自然资源部门", "", "会同有关部门，依托水系、道路、公园绿地、防护林带等自然资源和线性廊道，将生态、文化、交通等要素有机结合，统筹规划和建设纵横贯通的绿道网络，为公众提供便捷舒适的慢行、健身、休闲空间", .duty⟩
theorem rule_c2ddfae5d921_14 (e : Evidence) :
    review check_c2ddfae5d921_14 e = outcome check_c2ddfae5d921_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2ddfae5d921_14.context = .yes ∧ e.party check_c2ddfae5d921_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2ddfae5d921_14.action = .yes ∧ qualification check_c2ddfae5d921_14 e = .yes :=
  review_iff check_c2ddfae5d921_14 e
example : tests check_c2ddfae5d921_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门委托企业、专业机构建设运维信息系统或者采用社会网络平台提供对外服务，应当建立完善、严格的管理制度，确保数据的保密性、完整性、可用性以及业务连续性、可移植性，依法落实数据安全保护责任，防止数据资产流失，保障数据安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f42d9794473_10 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门委托企业、专业机构建设运维信息系统或者采用社会网络平台提供对外服务，", "本分句依上下文确定的适用主体", "", "建立完善、严格的管理制度，确保数据的保密性、完整性、可用性以及业务连续性、可移植性，依法落实数据安全保护责任，防止数据资产流失，保障数据安全", .duty⟩
theorem rule_6f42d9794473_10 (e : Evidence) :
    review check_6f42d9794473_10 e = outcome check_6f42d9794473_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f42d9794473_10.context = .yes ∧ e.party check_6f42d9794473_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f42d9794473_10.action = .yes ∧ qualification check_6f42d9794473_10 e = .yes :=
  review_iff check_6f42d9794473_10 e
example : tests check_6f42d9794473_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第六条（节选）　教育、人社、科技等部门，应当从师资、技术等方面帮助部队培训军地两用人才，支持部队的科技进步和技术协作活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7eeae4dcf4f9_6 : Rule :=
  ⟨"教育、人社、科技等部门，", "本分句依上下文确定的适用主体", "", "从师资、技术等方面帮助部队培训军地两用人才，支持部队的科技进步和技术协作活动", .duty⟩
theorem rule_7eeae4dcf4f9_6 (e : Evidence) :
    review check_7eeae4dcf4f9_6 e = outcome check_7eeae4dcf4f9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eeae4dcf4f9_6.context = .yes ∧ e.party check_7eeae4dcf4f9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eeae4dcf4f9_6.action = .yes ∧ qualification check_7eeae4dcf4f9_6 e = .yes :=
  review_iff check_7eeae4dcf4f9_6 e
example : tests check_7eeae4dcf4f9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第十八条（节选）　义务兵和军士入伍前依法取得的农村土地承包经营权，服现役期间应当保留。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7eeae4dcf4f9_18 : Rule :=
  ⟨"义务兵和军士入伍前依法取得的农村土地承包经营权，服现役期间", "本分句依上下文确定的适用主体", "", "保留", .duty⟩
theorem rule_7eeae4dcf4f9_18 (e : Evidence) :
    review check_7eeae4dcf4f9_18 e = outcome check_7eeae4dcf4f9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eeae4dcf4f9_18.context = .yes ∧ e.party check_7eeae4dcf4f9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eeae4dcf4f9_18.action = .yes ∧ qualification check_7eeae4dcf4f9_18 e = .yes :=
  review_iff check_7eeae4dcf4f9_18 e
example : tests check_7eeae4dcf4f9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第二十三条（节选）　对在部队荣立二等功以上奖励和长期在艰苦地区服役的转业军官，在安置中应当予以照顾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7eeae4dcf4f9_23 : Rule :=
  ⟨"对在部队荣立二等功以上奖励和长期在艰苦地区服役的转业军官，在安置中", "本分句依上下文确定的适用主体", "", "予以照顾", .duty⟩
theorem rule_7eeae4dcf4f9_23 (e : Evidence) :
    review check_7eeae4dcf4f9_23 e = outcome check_7eeae4dcf4f9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eeae4dcf4f9_23.context = .yes ∧ e.party check_7eeae4dcf4f9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eeae4dcf4f9_23.action = .yes ∧ qualification check_7eeae4dcf4f9_23 e = .yes :=
  review_iff check_7eeae4dcf4f9_23 e
example : tests check_7eeae4dcf4f9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第二十四条（节选）　各机关、团体、企事业单位都有安置退役军人的义务，应当完成市、县（市、区）人民政府下达的安置任务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7eeae4dcf4f9_24 : Rule :=
  ⟨"各机关、团体、企事业单位都有安置退役军人的义务，", "本分句依上下文确定的适用主体", "", "完成市、县（市、区）人民政府下达的安置任务", .duty⟩
theorem rule_7eeae4dcf4f9_24 (e : Evidence) :
    review check_7eeae4dcf4f9_24 e = outcome check_7eeae4dcf4f9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eeae4dcf4f9_24.context = .yes ∧ e.party check_7eeae4dcf4f9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eeae4dcf4f9_24.action = .yes ∧ qualification check_7eeae4dcf4f9_24 e = .yes :=
  review_iff check_7eeae4dcf4f9_24 e
example : tests check_7eeae4dcf4f9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十七条（节选）　公安机关应当设立犬只留检机构，收留流浪犬只、养犬人送交的犬只和依法留置或者没收的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d817394c7037_17 : Rule :=
  ⟨"公安机关", "公安机关", "", "设立犬只留检机构，收留流浪犬只、养犬人送交的犬只和依法留置或者没收的犬只", .duty⟩
theorem rule_d817394c7037_17 (e : Evidence) :
    review check_d817394c7037_17 e = outcome check_d817394c7037_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d817394c7037_17.context = .yes ∧ e.party check_d817394c7037_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d817394c7037_17.action = .yes ∧ qualification check_d817394c7037_17 e = .yes :=
  review_iff check_d817394c7037_17 e
example : tests check_d817394c7037_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十八条（节选）　市人民政府规划和自然资源、水务、农业农村等部门应当采取措施改善晋阳湖保护区内野生动植物生存环境，科学开展增殖放流，保护水生生物，营造人、水、野生动植物和谐共生的生态环境，提高晋阳湖保护区内生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7d3b02e592c_28 : Rule :=
  ⟨"市人民政府规划和自然资源、水务、农业农村等部门", "市人民政府规划和自然资源、水务、农业农村等部门", "", "采取措施改善晋阳湖保护区内野生动植物生存环境，科学开展增殖放流，保护水生生物，营造人、水、野生动植物和谐共生的生态环境，提高晋阳湖保护区内生物多样性", .duty⟩
theorem rule_d7d3b02e592c_28 (e : Evidence) :
    review check_d7d3b02e592c_28 e = outcome check_d7d3b02e592c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7d3b02e592c_28.context = .yes ∧ e.party check_d7d3b02e592c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7d3b02e592c_28.action = .yes ∧ qualification check_d7d3b02e592c_28 e = .yes :=
  review_iff check_d7d3b02e592c_28 e
example : tests check_d7d3b02e592c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十四条（节选）　任何单位和个人在扑救森林火灾中应当服从市、县（市、区）人民政府森林防火指挥机构的统一指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79e935a19015_24 : Rule :=
  ⟨"任何单位和个人在扑救森林火灾中", "本分句依上下文确定的适用主体", "", "服从市、县（市、区）人民政府森林防火指挥机构的统一指挥", .duty⟩
theorem rule_79e935a19015_24 (e : Evidence) :
    review check_79e935a19015_24 e = outcome check_79e935a19015_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_79e935a19015_24.context = .yes ∧ e.party check_79e935a19015_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79e935a19015_24.action = .yes ∧ qualification check_79e935a19015_24 e = .yes :=
  review_iff check_79e935a19015_24 e
example : tests check_79e935a19015_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十五条（节选）　扑救森林火灾应当以专业火灾扑救队伍为主，以社会力量为辅，科学扑救，积极消灭。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79e935a19015_25 : Rule :=
  ⟨"扑救森林火灾", "本分句依上下文确定的适用主体", "", "以专业火灾扑救队伍为主，以社会力量为辅，科学扑救，积极消灭", .duty⟩
theorem rule_79e935a19015_25 (e : Evidence) :
    review check_79e935a19015_25 e = outcome check_79e935a19015_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_79e935a19015_25.context = .yes ∧ e.party check_79e935a19015_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79e935a19015_25.action = .yes ∧ qualification check_79e935a19015_25 e = .yes :=
  review_iff check_79e935a19015_25 e
example : tests check_79e935a19015_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十七条（节选）　县（市、区）人民政府林业主管部门应当会同公安等有关部门及时对森林火灾发生原因、肇事者、受害森林面积和蓄积、人员伤亡、其他经济损失等情况进行调查和评估，向当地人民政府提出调查报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79e935a19015_27 : Rule :=
  ⟨"县（市、区）人民政府林业主管部门", "县（市、区）人民政府林业主管部门", "", "会同公安等有关部门及时对森林火灾发生原因、肇事者、受害森林面积和蓄积、人员伤亡、其他经济损失等情况进行调查和评估，向当地人民政府提出调查报告", .duty⟩
theorem rule_79e935a19015_27 (e : Evidence) :
    review check_79e935a19015_27 e = outcome check_79e935a19015_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_79e935a19015_27.context = .yes ∧ e.party check_79e935a19015_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79e935a19015_27.action = .yes ∧ qualification check_79e935a19015_27 e = .yes :=
  review_iff check_79e935a19015_27 e
example : tests check_79e935a19015_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十二条（节选）　市、县（市、区）人民政府民政、卫生健康等部门应当对一户多残、老残一体及学龄前残疾儿童、在校残疾学生和托养服务机构残疾人等，按照规定实行定期、分类救助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5adcd3d18e69_42 : Rule :=
  ⟨"市、县（市、区）人民政府民政、卫生健康等部门", "市、县（市、区）人民政府民政、卫生健康等部门", "", "对一户多残、老残一体及学龄前残疾儿童、在校残疾学生和托养服务机构残疾人等，按照规定实行定期、分类救助", .duty⟩
theorem rule_5adcd3d18e69_42 (e : Evidence) :
    review check_5adcd3d18e69_42 e = outcome check_5adcd3d18e69_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_5adcd3d18e69_42.context = .yes ∧ e.party check_5adcd3d18e69_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5adcd3d18e69_42.action = .yes ∧ qualification check_5adcd3d18e69_42 e = .yes :=
  review_iff check_5adcd3d18e69_42 e
example : tests check_5adcd3d18e69_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第二十四条（节选）　终止法律援助的，法律援助机构应当制作终止法律援助决定书并送达受援人，同时函告法律援助人员所属单位和有关机关、单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b021c09fea8_24 : Rule :=
  ⟨"终止法律援助的", "法律援助机构", "", "制作终止法律援助决定书并送达受援人，同时函告法律援助人员所属单位和有关机关、单位", .duty⟩
theorem rule_7b021c09fea8_24 (e : Evidence) :
    review check_7b021c09fea8_24 e = outcome check_7b021c09fea8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b021c09fea8_24.context = .yes ∧ e.party check_7b021c09fea8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b021c09fea8_24.action = .yes ∧ qualification check_7b021c09fea8_24 e = .yes :=
  review_iff check_7b021c09fea8_24 e
example : tests check_7b021c09fea8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十四条（节选）　公安、住建、司法行政、教育、民政、人力资源和社会保障、卫生健康、房产等部门采集的流动人口信息，应当汇入本市流动人口服务管理信息系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66864027d765_24 : Rule :=
  ⟨"公安、住建、司法行政、教育、民政、人力资源和社会保障、卫生健康、房产等部门采集的流动人口信息，", "本分句依上下文确定的适用主体", "", "汇入本市流动人口服务管理信息系统", .duty⟩
theorem rule_66864027d765_24 (e : Evidence) :
    review check_66864027d765_24 e = outcome check_66864027d765_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_66864027d765_24.context = .yes ∧ e.party check_66864027d765_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66864027d765_24.action = .yes ∧ qualification check_66864027d765_24 e = .yes :=
  review_iff check_66864027d765_24 e
example : tests check_66864027d765_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三十八条（节选）　有关单位应当予以协助、支持，提供便利条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d1e46b165a9_38 : Rule :=
  ⟨"有关单位", "有关单位", "", "予以协助、支持，提供便利条件", .duty⟩
theorem rule_0d1e46b165a9_38 (e : Evidence) :
    review check_0d1e46b165a9_38 e = outcome check_0d1e46b165a9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d1e46b165a9_38.context = .yes ∧ e.party check_0d1e46b165a9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d1e46b165a9_38.action = .yes ∧ qualification check_0d1e46b165a9_38 e = .yes :=
  review_iff check_0d1e46b165a9_38 e
example : tests check_0d1e46b165a9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十三条（节选）　老年福利机构的用电应当按最优惠价格收费，用水按居民生活使用价格标准收费；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a3ff8ccc4bd_33 : Rule :=
  ⟨"老年福利机构的用电", "本分句依上下文确定的适用主体", "", "按最优惠价格收费，用水按居民生活使用价格标准收费", .duty⟩
theorem rule_8a3ff8ccc4bd_33 (e : Evidence) :
    review check_8a3ff8ccc4bd_33 e = outcome check_8a3ff8ccc4bd_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a3ff8ccc4bd_33.context = .yes ∧ e.party check_8a3ff8ccc4bd_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a3ff8ccc4bd_33.action = .yes ∧ qualification check_8a3ff8ccc4bd_33 e = .yes :=
  review_iff check_8a3ff8ccc4bd_33 e
example : tests check_8a3ff8ccc4bd_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第六十一条（节选）　经市、县（市、区）人民政府批准，公安机关交通管理部门可以聘用警务辅助人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58a46af76686_61 : Rule :=
  ⟨"经市、县（市、区）人民政府批准", "公安机关交通管理部门", "", "聘用警务辅助人员", .choice⟩
theorem rule_58a46af76686_61 (e : Evidence) :
    review check_58a46af76686_61 e = outcome check_58a46af76686_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a46af76686_61.context = .yes ∧ e.party check_58a46af76686_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a46af76686_61.action = .yes ∧ qualification check_58a46af76686_61 e = .yes :=
  review_iff check_58a46af76686_61 e
example : tests check_58a46af76686_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
