import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三条（节选）　自贸试验区应当坚持创新、协调、绿色、开放、共享的新发展理念，以制度创新为核心，以市场主体需求为导向，深化产业结构调整，实施创新驱动发展战略，推动全方位高水平对外开放，建立与国际投资、贸易通行规则相衔接的基本制度和监管模式，培育市场化、法治化、国际化营商环境，建设开放型经济发展先行区、实体经济创新发展和产业转型升级示范区。
明确要求的主语或事项与履行记录
-/
def check_3add263d9e0c_3 : Rule :=
  ⟨"自贸试验区", .subject, "应当坚持创新、协调、绿色、开放、共享的新发展理念，以制度创新为核心，以市场主体需求为导向，深化产业结构调整，实施创新驱动发展战略，推动全方位高水平对外开放，建立与国际投资、贸易通行规则相衔接的基本制度和监管模式，培育市场化、法治化、国际化营商环境，建设开放型经济发展先行区、实体经济创新发展和产业转型升级示范区"⟩
theorem rule_3add263d9e0c_3 (e : Evidence) :
    review check_3add263d9e0c_3 e = .supports ↔ e.scope check_3add263d9e0c_3.lead = .yes ∧
      e.subject check_3add263d9e0c_3.lead = .yes ∧ frameMatches check_3add263d9e0c_3 e = .yes ∧ e.excepted = .no ∧
      found check_3add263d9e0c_3 e true = true ∧ found check_3add263d9e0c_3 e false = false :=
  support_iff check_3add263d9e0c_3 e
set_option maxRecDepth 4096 in
example : tests check_3add263d9e0c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十八条（节选）　自贸试验区应当配合金融管理部门完善金融风险监测和评估机制，建立与金融业务发展相适应的风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_3add263d9e0c_58 : Rule :=
  ⟨"自贸试验区", .subject, "应当配合金融管理部门完善金融风险监测和评估机制，建立与金融业务发展相适应的风险防范机制"⟩
theorem rule_3add263d9e0c_58 (e : Evidence) :
    review check_3add263d9e0c_58 e = .supports ↔ e.scope check_3add263d9e0c_58.lead = .yes ∧
      e.subject check_3add263d9e0c_58.lead = .yes ∧ frameMatches check_3add263d9e0c_58 e = .yes ∧ e.excepted = .no ∧
      found check_3add263d9e0c_58 e true = true ∧ found check_3add263d9e0c_58 e false = false :=
  support_iff check_3add263d9e0c_58 e
example : tests check_3add263d9e0c_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十四条（节选）　试验区应当按照突出重点、优势互补、合作双赢、高质量发展的要求，加强与台湾地区的产业合作，引进和培育新一代信息技术、智能制造、生物医药、高端装备、低空经济、具身智能等重点产业，加快发展新质生产力。
明确要求的主语或事项与履行记录
-/
def check_7fc69fc23cde_14 : Rule :=
  ⟨"试验区", .subject, "应当按照突出重点、优势互补、合作双赢、高质量发展的要求，加强与台湾地区的产业合作，引进和培育新一代信息技术、智能制造、生物医药、高端装备、低空经济、具身智能等重点产业，加快发展新质生产力"⟩
theorem rule_7fc69fc23cde_14 (e : Evidence) :
    review check_7fc69fc23cde_14 e = .supports ↔ e.scope check_7fc69fc23cde_14.lead = .yes ∧
      e.subject check_7fc69fc23cde_14.lead = .yes ∧ frameMatches check_7fc69fc23cde_14 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_14 e true = true ∧ found check_7fc69fc23cde_14 e false = false :=
  support_iff check_7fc69fc23cde_14 e
example : tests check_7fc69fc23cde_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十六条（节选）　试验区应当深化与台湾地区在医疗卫生、健康、护理、医疗保险、养老保险等领域的交流合作，完善多元化办医体制，支持台湾地区投资者在试验区内依照规定设立独资医疗机构，支持引进符合条件的台湾地区药品和医疗器械。
明确要求的主语或事项与履行记录
-/
def check_7fc69fc23cde_16 : Rule :=
  ⟨"试验区", .subject, "应当深化与台湾地区在医疗卫生、健康、护理、医疗保险、养老保险等领域的交流合作，完善多元化办医体制，支持台湾地区投资者在试验区内依照规定设立独资医疗机构，支持引进符合条件的台湾地区药品和医疗器械"⟩
theorem rule_7fc69fc23cde_16 (e : Evidence) :
    review check_7fc69fc23cde_16 e = .supports ↔ e.scope check_7fc69fc23cde_16.lead = .yes ∧
      e.subject check_7fc69fc23cde_16.lead = .yes ∧ frameMatches check_7fc69fc23cde_16 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_16 e true = true ∧ found check_7fc69fc23cde_16 e false = false :=
  support_iff check_7fc69fc23cde_16 e
example : tests check_7fc69fc23cde_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十二条（节选）　试验区应当支持企业拓展“一带一路”市场，完善涉外法律综合服务、跨境税收、碳足迹核算服务，发布重点行业海外投资指引，加强海外投资经营风险预警等服务。
明确要求的主语或事项与履行记录
-/
def check_7fc69fc23cde_22 : Rule :=
  ⟨"试验区", .subject, "应当支持企业拓展“一带一路”市场，完善涉外法律综合服务、跨境税收、碳足迹核算服务，发布重点行业海外投资指引，加强海外投资经营风险预警等服务"⟩
theorem rule_7fc69fc23cde_22 (e : Evidence) :
    review check_7fc69fc23cde_22 e = .supports ↔ e.scope check_7fc69fc23cde_22.lead = .yes ∧
      e.subject check_7fc69fc23cde_22.lead = .yes ∧ frameMatches check_7fc69fc23cde_22 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_22 e true = true ∧ found check_7fc69fc23cde_22 e false = false :=
  support_iff check_7fc69fc23cde_22 e
example : tests check_7fc69fc23cde_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十四条（节选）　试验区应当加快推进政务服务规范化、标准化和信息化建设，精简审批事项，优化审批流程，缩短审批时限，提高审批效率。
明确要求的主语或事项与履行记录
-/
def check_7fc69fc23cde_24 : Rule :=
  ⟨"试验区", .subject, "应当加快推进政务服务规范化、标准化和信息化建设，精简审批事项，优化审批流程，缩短审批时限，提高审批效率"⟩
theorem rule_7fc69fc23cde_24 (e : Evidence) :
    review check_7fc69fc23cde_24 e = .supports ↔ e.scope check_7fc69fc23cde_24.lead = .yes ∧
      e.subject check_7fc69fc23cde_24.lead = .yes ∧ frameMatches check_7fc69fc23cde_24 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_24 e true = true ∧ found check_7fc69fc23cde_24 e false = false :=
  support_iff check_7fc69fc23cde_24 e
example : tests check_7fc69fc23cde_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十九条（节选）　试验区应当建立境内外人才引进、使用、评价和激励机制，为在试验区工作的人才提供创新创业、配偶就业、子女教育、房屋购买或者租赁、医疗保障等方面的便利和帮助。
明确要求的主语或事项与履行记录
-/
def check_7fc69fc23cde_39 : Rule :=
  ⟨"试验区", .subject, "应当建立境内外人才引进、使用、评价和激励机制，为在试验区工作的人才提供创新创业、配偶就业、子女教育、房屋购买或者租赁、医疗保障等方面的便利和帮助"⟩
theorem rule_7fc69fc23cde_39 (e : Evidence) :
    review check_7fc69fc23cde_39 e = .supports ↔ e.scope check_7fc69fc23cde_39.lead = .yes ∧
      e.subject check_7fc69fc23cde_39.lead = .yes ∧ frameMatches check_7fc69fc23cde_39 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_39 e true = true ∧ found check_7fc69fc23cde_39 e false = false :=
  support_iff check_7fc69fc23cde_39 e
example : tests check_7fc69fc23cde_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四条（节选）　不动产登记应当在权属明晰的基础上将相关事项记载于不动产登记簿，不动产权属的确定按照有关法律、行政法规规定执行。
明确要求的主语或事项与履行记录
-/
def check_4b6702646b86_4 : Rule :=
  ⟨"不动产登记", .subject, "应当在权属明晰的基础上将相关事项记载于不动产登记簿，不动产权属的确定按照有关法律、行政法规规定执行"⟩
theorem rule_4b6702646b86_4 (e : Evidence) :
    review check_4b6702646b86_4 e = .supports ↔ e.scope check_4b6702646b86_4.lead = .yes ∧
      e.subject check_4b6702646b86_4.lead = .yes ∧ frameMatches check_4b6702646b86_4 e = .yes ∧ e.excepted = .no ∧
      found check_4b6702646b86_4 e true = true ∧ found check_4b6702646b86_4 e false = false :=
  support_iff check_4b6702646b86_4 e
example : tests check_4b6702646b86_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十条（节选）　不动产登记机构经审核符合登记条件的，应当将申请登记事项记载于不动产登记簿，并向权利人核发不动产权证书或者不动产登记证明，其中办理抵押权登记、地役权登记和预告登记、异议登记，核发不动产登记证明。
明确要求的前件与履行记录
-/
def check_4b6702646b86_30 : Rule :=
  ⟨"不动产登记机构经审核符合登记条件的，", .condition, "应当将申请登记事项记载于不动产登记簿，并向权利人核发不动产权证书或者不动产登记证明，其中办理抵押权登记、地役权登记和预告登记、异议登记，核发不动产登记证明"⟩
theorem rule_4b6702646b86_30 (e : Evidence) :
    review check_4b6702646b86_30 e = .supports ↔ e.scope check_4b6702646b86_30.lead = .yes ∧
      e.subject check_4b6702646b86_30.lead = .yes ∧ frameMatches check_4b6702646b86_30 e = .yes ∧ e.excepted = .no ∧
      found check_4b6702646b86_30 e true = true ∧ found check_4b6702646b86_30 e false = false :=
  support_iff check_4b6702646b86_30 e
example : tests check_4b6702646b86_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第二十三条（节选）　发生突发公共卫生事件时，省人民政府中医药主管部门应当组织中医药专家研究制定防治方案，选派中医药专业技术人员参与紧急医学救援，实行中西医联合救治。
明确要求的办理场合与履行记录
-/
def check_ce5961234a58_23 : Rule :=
  ⟨"发生突发公共卫生事件时，省人民政府中医药主管部门", .event, "应当组织中医药专家研究制定防治方案，选派中医药专业技术人员参与紧急医学救援，实行中西医联合救治"⟩
theorem rule_ce5961234a58_23 (e : Evidence) :
    review check_ce5961234a58_23 e = .supports ↔ e.scope check_ce5961234a58_23.lead = .yes ∧
      e.subject check_ce5961234a58_23.lead = .yes ∧ frameMatches check_ce5961234a58_23 e = .yes ∧ e.excepted = .no ∧
      found check_ce5961234a58_23 e true = true ∧ found check_ce5961234a58_23 e false = false :=
  support_iff check_ce5961234a58_23 e
example : tests check_ce5961234a58_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第四条（节选）　省产研院应当立足科技体制改革试验田定位，探索教育科技人才体制机制一体改革，聚焦科学研究到技术转化的关键环节，优化关键核心技术攻关组织模式，创新前沿科技成果产业化机制，助力推进传统产业升级、新兴产业壮大、未来产业培育，服务国家战略和本省产业发展需要。
明确要求的主语或事项与履行记录
-/
def check_ac22b8742974_4 : Rule :=
  ⟨"省产研院", .subject, "应当立足科技体制改革试验田定位，探索教育科技人才体制机制一体改革，聚焦科学研究到技术转化的关键环节，优化关键核心技术攻关组织模式，创新前沿科技成果产业化机制，助力推进传统产业升级、新兴产业壮大、未来产业培育，服务国家战略和本省产业发展需要"⟩
theorem rule_ac22b8742974_4 (e : Evidence) :
    review check_ac22b8742974_4 e = .supports ↔ e.scope check_ac22b8742974_4.lead = .yes ∧
      e.subject check_ac22b8742974_4.lead = .yes ∧ frameMatches check_ac22b8742974_4 e = .yes ∧ e.excepted = .no ∧
      found check_ac22b8742974_4 e true = true ∧ found check_ac22b8742974_4 e false = false :=
  support_iff check_ac22b8742974_4 e
set_option maxRecDepth 4096 in
example : tests check_ac22b8742974_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十一条（节选）　县（市、区）人民政府应当组织有关部门、乡镇人民政府对经检测评定达不到安全技术要求的农村公路桥梁和隧道，及时采取限载、限行、禁行等措施，设置警示、绕行标志，并组织维修和加固、改建或者拆除重建。
明确要求的主语或事项与履行记录
-/
def check_d1053381eeca_41 : Rule :=
  ⟨"县（市、区）人民政府", .subject, "应当组织有关部门、乡镇人民政府对经检测评定达不到安全技术要求的农村公路桥梁和隧道，及时采取限载、限行、禁行等措施，设置警示、绕行标志，并组织维修和加固、改建或者拆除重建"⟩
theorem rule_d1053381eeca_41 (e : Evidence) :
    review check_d1053381eeca_41 e = .supports ↔ e.scope check_d1053381eeca_41.lead = .yes ∧
      e.subject check_d1053381eeca_41.lead = .yes ∧ frameMatches check_d1053381eeca_41 e = .yes ∧ e.excepted = .no ∧
      found check_d1053381eeca_41 e true = true ∧ found check_d1053381eeca_41 e false = false :=
  support_iff check_d1053381eeca_41 e
example : tests check_d1053381eeca_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十五条（节选）　农村公路的技术条件、交通安全设施应当与农村客运发展要求相匹配。
明确要求的主语或事项与履行记录
-/
def check_d1053381eeca_45 : Rule :=
  ⟨"农村公路的技术条件、交通安全设施", .subject, "应当与农村客运发展要求相匹配"⟩
theorem rule_d1053381eeca_45 (e : Evidence) :
    review check_d1053381eeca_45 e = .supports ↔ e.scope check_d1053381eeca_45.lead = .yes ∧
      e.subject check_d1053381eeca_45.lead = .yes ∧ frameMatches check_d1053381eeca_45 e = .yes ∧ e.excepted = .no ∧
      found check_d1053381eeca_45 e true = true ∧ found check_d1053381eeca_45 e false = false :=
  support_iff check_d1053381eeca_45 e
example : tests check_d1053381eeca_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十四条（节选）　携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播，并即时清除犬只在道路和其他公共场地排放的粪便。
明确要求的前件与履行记录
-/
def check_1328765c49c7_14 : Rule :=
  ⟨"携带犬只出户的，", .condition, "应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播，并即时清除犬只在道路和其他公共场地排放的粪便"⟩
theorem rule_1328765c49c7_14 (e : Evidence) :
    review check_1328765c49c7_14 e = .supports ↔ e.scope check_1328765c49c7_14.lead = .yes ∧
      e.subject check_1328765c49c7_14.lead = .yes ∧ frameMatches check_1328765c49c7_14 e = .yes ∧ e.excepted = .no ∧
      found check_1328765c49c7_14 e true = true ∧ found check_1328765c49c7_14 e false = false :=
  support_iff check_1328765c49c7_14 e
example : tests check_1328765c49c7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第四十六条（节选）　定点零售药店应当为参保人员提供药品咨询、用药安全指导、基本医疗保险目录药品销售、医保费用结算等服务，真实记录药品进货、销售、储存情况。
明确要求的主语或事项与履行记录
-/
def check_270edf5e71bd_46 : Rule :=
  ⟨"定点零售药店", .subject, "应当为参保人员提供药品咨询、用药安全指导、基本医疗保险目录药品销售、医保费用结算等服务，真实记录药品进货、销售、储存情况"⟩
theorem rule_270edf5e71bd_46 (e : Evidence) :
    review check_270edf5e71bd_46 e = .supports ↔ e.scope check_270edf5e71bd_46.lead = .yes ∧
      e.subject check_270edf5e71bd_46.lead = .yes ∧ frameMatches check_270edf5e71bd_46 e = .yes ∧ e.excepted = .no ∧
      found check_270edf5e71bd_46 e true = true ∧ found check_270edf5e71bd_46 e false = false :=
  support_iff check_270edf5e71bd_46 e
example : tests check_270edf5e71bd_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第六条（节选）　制定和实施城乡规划，应当坚持以人为本，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，协调城乡空间布局，改善人居环境和生态环境，促进资源能源节约和综合利用，保护耕地等自然资源和历史文化遗产，并符合国防建设和防灾减灾的需要，实现城乡经济社会全面协调可持续发展。
明确要求的主语或事项与履行记录
-/
def check_29cc7912d1b1_6 : Rule :=
  ⟨"制定和实施城乡规划，", .subject, "应当坚持以人为本，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，协调城乡空间布局，改善人居环境和生态环境，促进资源能源节约和综合利用，保护耕地等自然资源和历史文化遗产，并符合国防建设和防灾减灾的需要，实现城乡经济社会全面协调可持续发展"⟩
theorem rule_29cc7912d1b1_6 (e : Evidence) :
    review check_29cc7912d1b1_6 e = .supports ↔ e.scope check_29cc7912d1b1_6.lead = .yes ∧
      e.subject check_29cc7912d1b1_6.lead = .yes ∧ frameMatches check_29cc7912d1b1_6 e = .yes ∧ e.excepted = .no ∧
      found check_29cc7912d1b1_6 e true = true ∧ found check_29cc7912d1b1_6 e false = false :=
  support_iff check_29cc7912d1b1_6 e
set_option maxRecDepth 4096 in
example : tests check_29cc7912d1b1_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第五十三条（节选）　设区的市、县（市、区）城市管理主管部门应当根据市容环卫应急预案，会同其他有关部门健全完善市容环卫应急处置机制，做好应急物资、设备储备，并定期组织应急演练。
明确要求的主语或事项与履行记录
-/
def check_1761c1f1f33c_53 : Rule :=
  ⟨"设区的市、县（市、区）城市管理主管部门", .subject, "应当根据市容环卫应急预案，会同其他有关部门健全完善市容环卫应急处置机制，做好应急物资、设备储备，并定期组织应急演练"⟩
theorem rule_1761c1f1f33c_53 (e : Evidence) :
    review check_1761c1f1f33c_53 e = .supports ↔ e.scope check_1761c1f1f33c_53.lead = .yes ∧
      e.subject check_1761c1f1f33c_53.lead = .yes ∧ frameMatches check_1761c1f1f33c_53 e = .yes ∧ e.excepted = .no ∧
      found check_1761c1f1f33c_53 e true = true ∧ found check_1761c1f1f33c_53 e false = false :=
  support_iff check_1761c1f1f33c_53 e
example : tests check_1761c1f1f33c_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第三十四条（节选）　医疗卫生共同体牵头医院应当建立和完善远程医疗服务网络，支持医疗卫生共同体内的基层医疗卫生机构开展预约诊疗、双向转诊、远程医疗和合理用药等服务，方便群众在基层就医。
明确要求的主语或事项与履行记录
-/
def check_cbe0ac9e59a3_34 : Rule :=
  ⟨"医疗卫生共同体牵头医院", .subject, "应当建立和完善远程医疗服务网络，支持医疗卫生共同体内的基层医疗卫生机构开展预约诊疗、双向转诊、远程医疗和合理用药等服务，方便群众在基层就医"⟩
theorem rule_cbe0ac9e59a3_34 (e : Evidence) :
    review check_cbe0ac9e59a3_34 e = .supports ↔ e.scope check_cbe0ac9e59a3_34.lead = .yes ∧
      e.subject check_cbe0ac9e59a3_34.lead = .yes ∧ frameMatches check_cbe0ac9e59a3_34 e = .yes ∧ e.excepted = .no ∧
      found check_cbe0ac9e59a3_34 e true = true ∧ found check_cbe0ac9e59a3_34 e false = false :=
  support_iff check_cbe0ac9e59a3_34 e
example : tests check_cbe0ac9e59a3_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十四条（节选）　对急危重症的，应当畅通绿色通道，及时救治。
明确要求的前件与履行记录
-/
def check_2e4bcff4c1f2_24 : Rule :=
  ⟨"对急危重症的，", .condition, "应当畅通绿色通道，及时救治"⟩
theorem rule_2e4bcff4c1f2_24 (e : Evidence) :
    review check_2e4bcff4c1f2_24 e = .supports ↔ e.scope check_2e4bcff4c1f2_24.lead = .yes ∧
      e.subject check_2e4bcff4c1f2_24.lead = .yes ∧ frameMatches check_2e4bcff4c1f2_24 e = .yes ∧ e.excepted = .no ∧
      found check_2e4bcff4c1f2_24 e true = true ∧ found check_2e4bcff4c1f2_24 e false = false :=
  support_iff check_2e4bcff4c1f2_24 e
example : tests check_2e4bcff4c1f2_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第二十条（节选）　给被侵害的经营者、用户、消费者造成损害的，应当依法承担损害赔偿责任；
明确要求的前件与履行记录
-/
def check_25d9b6c42f86_20 : Rule :=
  ⟨"给被侵害的经营者、用户、消费者造成损害的，", .condition, "应当依法承担损害赔偿责任"⟩
theorem rule_25d9b6c42f86_20 (e : Evidence) :
    review check_25d9b6c42f86_20 e = .supports ↔ e.scope check_25d9b6c42f86_20.lead = .yes ∧
      e.subject check_25d9b6c42f86_20.lead = .yes ∧ frameMatches check_25d9b6c42f86_20 e = .yes ∧ e.excepted = .no ∧
      found check_25d9b6c42f86_20 e true = true ∧ found check_25d9b6c42f86_20 e false = false :=
  support_iff check_25d9b6c42f86_20 e
example : tests check_25d9b6c42f86_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第三条（节选）　教育督导应当遵循教育规律，以提高教育教学质量为中心，实事求是、客观公正，依法督导、以督促建，坚持督政与督学并重、监督与指导并重，强化过程性评价和发展性评价，有效发挥引导、诊断、改进、激励功能。
明确要求的主语或事项与履行记录
-/
def check_762e8b9b192b_3 : Rule :=
  ⟨"教育督导", .subject, "应当遵循教育规律，以提高教育教学质量为中心，实事求是、客观公正，依法督导、以督促建，坚持督政与督学并重、监督与指导并重，强化过程性评价和发展性评价，有效发挥引导、诊断、改进、激励功能"⟩
theorem rule_762e8b9b192b_3 (e : Evidence) :
    review check_762e8b9b192b_3 e = .supports ↔ e.scope check_762e8b9b192b_3.lead = .yes ∧
      e.subject check_762e8b9b192b_3.lead = .yes ∧ frameMatches check_762e8b9b192b_3 e = .yes ∧ e.excepted = .no ∧
      found check_762e8b9b192b_3 e true = true ∧ found check_762e8b9b192b_3 e false = false :=
  support_iff check_762e8b9b192b_3 e
example : tests check_762e8b9b192b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十二条（节选）　省核应急委员会成员单位和设区的市、县（市、区）人民政府应当根据需要，按照积极兼容的原则，整合利用各类应急救援组织和设施、设备，组建核事故应急专业队伍，承担核事故应急任务。
明确要求的主语或事项与履行记录
-/
def check_933d4736365f_22 : Rule :=
  ⟨"省核应急委员会成员单位和设区的市、县（市、区）人民政府", .subject, "应当根据需要，按照积极兼容的原则，整合利用各类应急救援组织和设施、设备，组建核事故应急专业队伍，承担核事故应急任务"⟩
theorem rule_933d4736365f_22 (e : Evidence) :
    review check_933d4736365f_22 e = .supports ↔ e.scope check_933d4736365f_22.lead = .yes ∧
      e.subject check_933d4736365f_22.lead = .yes ∧ frameMatches check_933d4736365f_22 e = .yes ∧ e.excepted = .no ∧
      found check_933d4736365f_22 e true = true ∧ found check_933d4736365f_22 e false = false :=
  support_iff check_933d4736365f_22 e
example : tests check_933d4736365f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十九条（节选）　具有合法的固定经营场所，使用面积一百平方米以下，设置在地上一、二层，具有销售、服务性质的商店、饮食店、洗衣店、美容美发店等小型经营场所，应当明确专职或者兼职消防安全员，落实消防安全措施，配备灭火器，设置电气线路断路器，使用合格的电气设备、燃气设施，及时消除火灾隐患，发生火灾时组织引导人员疏散，扑救初起火灾。
明确要求的主语或事项与履行记录
-/
def check_01a9c73ee46d_49 : Rule :=
  ⟨"具有合法的固定经营场所，使用面积一百平方米以下，设置在地上一、二层，具有销售、服务性质的商店、饮食店、洗衣店、美容美发店等小型经营场所，", .subject, "应当明确专职或者兼职消防安全员，落实消防安全措施，配备灭火器，设置电气线路断路器，使用合格的电气设备、燃气设施，及时消除火灾隐患，发生火灾时组织引导人员疏散，扑救初起火灾"⟩
theorem rule_01a9c73ee46d_49 (e : Evidence) :
    review check_01a9c73ee46d_49 e = .supports ↔ e.scope check_01a9c73ee46d_49.lead = .yes ∧
      e.subject check_01a9c73ee46d_49.lead = .yes ∧ frameMatches check_01a9c73ee46d_49 e = .yes ∧ e.excepted = .no ∧
      found check_01a9c73ee46d_49 e true = true ∧ found check_01a9c73ee46d_49 e false = false :=
  support_iff check_01a9c73ee46d_49 e
example : tests check_01a9c73ee46d_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十四条（节选）　单位和个人研制易燃易爆的新材料、新产品或者有火灾危险性的新设备、新工艺的，在交付生产、使用或者技术转让时，应当注明火灾危险性、预防火灾和紧急处置措施。
明确要求的前件与履行记录
-/
def check_01a9c73ee46d_54 : Rule :=
  ⟨"单位和个人研制易燃易爆的新材料、新产品或者有火灾危险性的新设备、新工艺的，在交付生产、使用或者技术转让时，", .condition, "应当注明火灾危险性、预防火灾和紧急处置措施"⟩
theorem rule_01a9c73ee46d_54 (e : Evidence) :
    review check_01a9c73ee46d_54 e = .supports ↔ e.scope check_01a9c73ee46d_54.lead = .yes ∧
      e.subject check_01a9c73ee46d_54.lead = .yes ∧ frameMatches check_01a9c73ee46d_54 e = .yes ∧ e.excepted = .no ∧
      found check_01a9c73ee46d_54 e true = true ∧ found check_01a9c73ee46d_54 e false = false :=
  support_iff check_01a9c73ee46d_54 e
example : tests check_01a9c73ee46d_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第三十七条（节选）　特种设备安全监督管理部门接到特种设备事故报告，应当按照事故应急救援规定，在当地人民政府领导下参与事故应急救援，并提供专业技术和相关信息支持。
明确要求的主语或事项与履行记录
-/
def check_0f7841316b79_37 : Rule :=
  ⟨"特种设备安全监督管理部门接到特种设备事故报告，", .subject, "应当按照事故应急救援规定，在当地人民政府领导下参与事故应急救援，并提供专业技术和相关信息支持"⟩
theorem rule_0f7841316b79_37 (e : Evidence) :
    review check_0f7841316b79_37 e = .supports ↔ e.scope check_0f7841316b79_37.lead = .yes ∧
      e.subject check_0f7841316b79_37.lead = .yes ∧ frameMatches check_0f7841316b79_37 e = .yes ∧ e.excepted = .no ∧
      found check_0f7841316b79_37 e true = true ∧ found check_0f7841316b79_37 e false = false :=
  support_iff check_0f7841316b79_37 e
example : tests check_0f7841316b79_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第三十七条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分；
明确要求的前件与履行记录
-/
def check_1d40a7474914_37 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分"⟩
theorem rule_1d40a7474914_37 (e : Evidence) :
    review check_1d40a7474914_37 e = .supports ↔ e.scope check_1d40a7474914_37.lead = .yes ∧
      e.subject check_1d40a7474914_37.lead = .yes ∧ frameMatches check_1d40a7474914_37 e = .yes ∧ e.excepted = .no ∧
      found check_1d40a7474914_37 e true = true ∧ found check_1d40a7474914_37 e false = false :=
  support_iff check_1d40a7474914_37 e
example : tests check_1d40a7474914_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第二十八条（节选）　戒毒工作应当坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系。
明确要求的主语或事项与履行记录
-/
def check_e3534dd3b7ce_28 : Rule :=
  ⟨"戒毒工作", .subject, "应当坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系"⟩
theorem rule_e3534dd3b7ce_28 (e : Evidence) :
    review check_e3534dd3b7ce_28 e = .supports ↔ e.scope check_e3534dd3b7ce_28.lead = .yes ∧
      e.subject check_e3534dd3b7ce_28.lead = .yes ∧ frameMatches check_e3534dd3b7ce_28 e = .yes ∧ e.excepted = .no ∧
      found check_e3534dd3b7ce_28 e true = true ∧ found check_e3534dd3b7ce_28 e false = false :=
  support_iff check_e3534dd3b7ce_28 e
example : tests check_e3534dd3b7ce_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三十条（节选）　吸毒成瘾人员应当进行戒毒治疗。
明确要求的主语或事项与履行记录
-/
def check_e3534dd3b7ce_30 : Rule :=
  ⟨"吸毒成瘾人员", .subject, "应当进行戒毒治疗"⟩
theorem rule_e3534dd3b7ce_30 (e : Evidence) :
    review check_e3534dd3b7ce_30 e = .supports ↔ e.scope check_e3534dd3b7ce_30.lead = .yes ∧
      e.subject check_e3534dd3b7ce_30.lead = .yes ∧ frameMatches check_e3534dd3b7ce_30 e = .yes ∧ e.excepted = .no ∧
      found check_e3534dd3b7ce_30 e true = true ∧ found check_e3534dd3b7ce_30 e false = false :=
  support_iff check_e3534dd3b7ce_30 e
example : tests check_e3534dd3b7ce_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第四十五条（节选）　设区的市和登记在册吸毒人员数量较多的县（市），应当按照国家和省有关建设标准，提出强制隔离戒毒场所具体设置方案，报省人民政府批准。
明确要求的主语或事项与履行记录
-/
def check_e3534dd3b7ce_45 : Rule :=
  ⟨"设区的市和登记在册吸毒人员数量较多的县（市），", .subject, "应当按照国家和省有关建设标准，提出强制隔离戒毒场所具体设置方案，报省人民政府批准"⟩
theorem rule_e3534dd3b7ce_45 (e : Evidence) :
    review check_e3534dd3b7ce_45 e = .supports ↔ e.scope check_e3534dd3b7ce_45.lead = .yes ∧
      e.subject check_e3534dd3b7ce_45.lead = .yes ∧ frameMatches check_e3534dd3b7ce_45 e = .yes ∧ e.excepted = .no ∧
      found check_e3534dd3b7ce_45 e true = true ∧ found check_e3534dd3b7ce_45 e false = false :=
  support_iff check_e3534dd3b7ce_45 e
example : tests check_e3534dd3b7ce_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第二十三条（节选）　精神卫生医疗机构诊断和治疗精神障碍，应当维护患者合法权益、尊重患者人格尊严，保障患者获得良好的精神卫生服务。
明确要求的主语或事项与履行记录
-/
def check_ac36e71ba5c1_23 : Rule :=
  ⟨"精神卫生医疗机构诊断和治疗精神障碍，", .subject, "应当维护患者合法权益、尊重患者人格尊严，保障患者获得良好的精神卫生服务"⟩
theorem rule_ac36e71ba5c1_23 (e : Evidence) :
    review check_ac36e71ba5c1_23 e = .supports ↔ e.scope check_ac36e71ba5c1_23.lead = .yes ∧
      e.subject check_ac36e71ba5c1_23.lead = .yes ∧ frameMatches check_ac36e71ba5c1_23 e = .yes ∧ e.excepted = .no ∧
      found check_ac36e71ba5c1_23 e true = true ∧ found check_ac36e71ba5c1_23 e false = false :=
  support_iff check_ac36e71ba5c1_23 e
example : tests check_ac36e71ba5c1_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第二十六条（节选）　疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位、当地公安机关应当立即采取措施予以制止，并将其送往精神卫生医疗机构进行精神障碍诊断。
明确要求的前件与履行记录
-/
def check_ac36e71ba5c1_26 : Rule :=
  ⟨"疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位、当地公安机关", .condition, "应当立即采取措施予以制止，并将其送往精神卫生医疗机构进行精神障碍诊断"⟩
theorem rule_ac36e71ba5c1_26 (e : Evidence) :
    review check_ac36e71ba5c1_26 e = .supports ↔ e.scope check_ac36e71ba5c1_26.lead = .yes ∧
      e.subject check_ac36e71ba5c1_26.lead = .yes ∧ frameMatches check_ac36e71ba5c1_26 e = .yes ∧ e.excepted = .no ∧
      found check_ac36e71ba5c1_26 e true = true ∧ found check_ac36e71ba5c1_26 e false = false :=
  support_iff check_ac36e71ba5c1_26 e
example : tests check_ac36e71ba5c1_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十五条（节选）　县级以上地方红十字会应当建立红十字应急救援体系，制定应急预案，储备救灾物资，建立应急救援队伍；
明确要求的主语或事项与履行记录
-/
def check_b65dfe32da79_15 : Rule :=
  ⟨"县级以上地方红十字会", .subject, "应当建立红十字应急救援体系，制定应急预案，储备救灾物资，建立应急救援队伍"⟩
theorem rule_b65dfe32da79_15 (e : Evidence) :
    review check_b65dfe32da79_15 e = .supports ↔ e.scope check_b65dfe32da79_15.lead = .yes ∧
      e.subject check_b65dfe32da79_15.lead = .yes ∧ frameMatches check_b65dfe32da79_15 e = .yes ∧ e.excepted = .no ∧
      found check_b65dfe32da79_15 e true = true ∧ found check_b65dfe32da79_15 e false = false :=
  support_iff check_b65dfe32da79_15 e
example : tests check_b65dfe32da79_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十九条（节选）　县级以上地方红十字会应当培育、发展红十字志愿服务组织和志愿者，按专业、分领域建立志愿服务体系，组织、指导红十字志愿服务组织和志愿者开展应急救护、防灾避险、人道救助等富有红十字特色的志愿服务活动，为志愿者参与志愿服务活动提供必要条件。
明确要求的主语或事项与履行记录
-/
def check_b65dfe32da79_19 : Rule :=
  ⟨"县级以上地方红十字会", .subject, "应当培育、发展红十字志愿服务组织和志愿者，按专业、分领域建立志愿服务体系，组织、指导红十字志愿服务组织和志愿者开展应急救护、防灾避险、人道救助等富有红十字特色的志愿服务活动，为志愿者参与志愿服务活动提供必要条件"⟩
theorem rule_b65dfe32da79_19 (e : Evidence) :
    review check_b65dfe32da79_19 e = .supports ↔ e.scope check_b65dfe32da79_19.lead = .yes ∧
      e.subject check_b65dfe32da79_19.lead = .yes ∧ frameMatches check_b65dfe32da79_19 e = .yes ∧ e.excepted = .no ∧
      found check_b65dfe32da79_19 e true = true ∧ found check_b65dfe32da79_19 e false = false :=
  support_iff check_b65dfe32da79_19 e
example : tests check_b65dfe32da79_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十一条（节选）　告知后双方同意申请结婚登记的，应当到医疗保健机构接受医学指导。
明确要求的前件与履行记录
-/
def check_bad29c58b597_31 : Rule :=
  ⟨"告知后双方同意申请结婚登记的，", .condition, "应当到医疗保健机构接受医学指导"⟩
theorem rule_bad29c58b597_31 (e : Evidence) :
    review check_bad29c58b597_31 e = .supports ↔ e.scope check_bad29c58b597_31.lead = .yes ∧
      e.subject check_bad29c58b597_31.lead = .yes ∧ frameMatches check_bad29c58b597_31 e = .yes ∧ e.excepted = .no ∧
      found check_bad29c58b597_31 e true = true ∧ found check_bad29c58b597_31 e false = false :=
  support_iff check_bad29c58b597_31 e
example : tests check_bad29c58b597_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第三十八条（节选）　允许社会机动车通行的居住区道路、单位自建道路，应当在公安机关交通管理部门指导下，按照有关标准设置交通标志、交通标线等道路交通安全设施。
明确要求的主语或事项与履行记录
-/
def check_ea992f929534_38 : Rule :=
  ⟨"允许社会机动车通行的居住区道路、单位自建道路，", .subject, "应当在公安机关交通管理部门指导下，按照有关标准设置交通标志、交通标线等道路交通安全设施"⟩
theorem rule_ea992f929534_38 (e : Evidence) :
    review check_ea992f929534_38 e = .supports ↔ e.scope check_ea992f929534_38.lead = .yes ∧
      e.subject check_ea992f929534_38.lead = .yes ∧ frameMatches check_ea992f929534_38 e = .yes ∧ e.excepted = .no ∧
      found check_ea992f929534_38 e true = true ∧ found check_ea992f929534_38 e false = false :=
  support_iff check_ea992f929534_38 e
example : tests check_ea992f929534_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十二条（节选）　急救中心应当与医疗机构建立工作衔接机制，规范交接工作流程，实现救治信息互通和业务协同。
明确要求的主语或事项与履行记录
-/
def check_5104edbc44a2_12 : Rule :=
  ⟨"急救中心", .subject, "应当与医疗机构建立工作衔接机制，规范交接工作流程，实现救治信息互通和业务协同"⟩
theorem rule_5104edbc44a2_12 (e : Evidence) :
    review check_5104edbc44a2_12 e = .supports ↔ e.scope check_5104edbc44a2_12.lead = .yes ∧
      e.subject check_5104edbc44a2_12.lead = .yes ∧ frameMatches check_5104edbc44a2_12 e = .yes ∧ e.excepted = .no ∧
      found check_5104edbc44a2_12 e true = true ∧ found check_5104edbc44a2_12 e false = false :=
  support_iff check_5104edbc44a2_12 e
example : tests check_5104edbc44a2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十五条（节选）　院前医疗急救服务收入应当按照规定用于院前医疗急救事业。
明确要求的主语或事项与履行记录
-/
def check_5104edbc44a2_15 : Rule :=
  ⟨"院前医疗急救服务收入", .subject, "应当按照规定用于院前医疗急救事业"⟩
theorem rule_5104edbc44a2_15 (e : Evidence) :
    review check_5104edbc44a2_15 e = .supports ↔ e.scope check_5104edbc44a2_15.lead = .yes ∧
      e.subject check_5104edbc44a2_15.lead = .yes ∧ frameMatches check_5104edbc44a2_15 e = .yes ∧ e.excepted = .no ∧
      found check_5104edbc44a2_15 e true = true ∧ found check_5104edbc44a2_15 e false = false :=
  support_iff check_5104edbc44a2_15 e
example : tests check_5104edbc44a2_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十九条（节选）　高速公路经营管理单位、省消防救援机构应当按照各自职责加强高速公路消防救援队的建设和管理，提升高速公路灭火与应急救援能力。
明确要求的主语或事项与履行记录
-/
def check_c88e4faede7c_49 : Rule :=
  ⟨"高速公路经营管理单位、省消防救援机构", .subject, "应当按照各自职责加强高速公路消防救援队的建设和管理，提升高速公路灭火与应急救援能力"⟩
theorem rule_c88e4faede7c_49 (e : Evidence) :
    review check_c88e4faede7c_49 e = .supports ↔ e.scope check_c88e4faede7c_49.lead = .yes ∧
      e.subject check_c88e4faede7c_49.lead = .yes ∧ frameMatches check_c88e4faede7c_49 e = .yes ∧ e.excepted = .no ∧
      found check_c88e4faede7c_49 e true = true ∧ found check_c88e4faede7c_49 e false = false :=
  support_iff check_c88e4faede7c_49 e
example : tests check_c88e4faede7c_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第十一条（节选）　高速公路越江桥梁、特长隧道和交通事故易发路段，应当根据路网分布、交通流量以及灭火与应急救援需要，建立高速公路消防救援队（站）。
明确要求的主语或事项与履行记录
-/
def check_aef4f1b806b2_11 : Rule :=
  ⟨"高速公路越江桥梁、特长隧道和交通事故易发路段，", .subject, "应当根据路网分布、交通流量以及灭火与应急救援需要，建立高速公路消防救援队（站）"⟩
theorem rule_aef4f1b806b2_11 (e : Evidence) :
    review check_aef4f1b806b2_11 e = .supports ↔ e.scope check_aef4f1b806b2_11.lead = .yes ∧
      e.subject check_aef4f1b806b2_11.lead = .yes ∧ frameMatches check_aef4f1b806b2_11 e = .yes ∧ e.excepted = .no ∧
      found check_aef4f1b806b2_11 e true = true ∧ found check_aef4f1b806b2_11 e false = false :=
  support_iff check_aef4f1b806b2_11 e
example : tests check_aef4f1b806b2_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
