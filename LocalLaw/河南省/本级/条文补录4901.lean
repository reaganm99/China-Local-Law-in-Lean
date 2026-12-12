import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第五十三条（节选）　各级人民政府及有关部门应当规范招商引资政策，加强招商引资信息披露，不得违反规定通过财政奖补与税收优惠、提供土地优惠、过度配置资源、举债或者提供担保等方式进行招商引资。
先义务后禁止分句核对
-/
def check_691b26ad3739_53 : Rule :=
  ⟨⟨"各级人民政府及有关部门", .must, "规范招商引资政策，加强招商引资信息披露"⟩, ⟨"各级人民政府及有关部门", .mustNot, "违反规定通过财政奖补与税收优惠、提供土地优惠、过度配置资源、举债或者提供担保等方式进行招商引资"⟩⟩
theorem rule_691b26ad3739_53 (e : Evidence) :
    review check_691b26ad3739_53 e = (.satisfied, .satisfied) ↔
      (e.applies true check_691b26ad3739_53.first = .yes ∧ e.happened true check_691b26ad3739_53.first = desired .must) ∧
      (e.applies false check_691b26ad3739_53.second = .yes ∧ e.happened false check_691b26ad3739_53.second = desired .mustNot) :=
  both_iff check_691b26ad3739_53 e
example : tests check_691b26ad3739_53 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第三十五条（节选）　水路运输经营者应当遵守有关船舶污染防治法律、法规，按照国家有关规定和技术标准，保护船舶航行、停泊水域的环境，履行船舶污染防治义务，不得违反规定向水体排放、倾倒、抛撒污染物或者废弃物。
先义务后禁止分句核对
-/
def check_35f68b6191dd_35 : Rule :=
  ⟨⟨"水路运输经营者", .must, "遵守有关船舶污染防治法律、法规，按照国家有关规定和技术标准，保护船舶航行、停泊水域的环境，履行船舶污染防治义务"⟩, ⟨"水路运输经营者", .mustNot, "违反规定向水体排放、倾倒、抛撒污染物或者废弃物"⟩⟩
theorem rule_35f68b6191dd_35 (e : Evidence) :
    review check_35f68b6191dd_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_35f68b6191dd_35.first = .yes ∧ e.happened true check_35f68b6191dd_35.first = desired .must) ∧
      (e.applies false check_35f68b6191dd_35.second = .yes ∧ e.happened false check_35f68b6191dd_35.second = desired .mustNot) :=
  both_iff check_35f68b6191dd_35 e
example : tests check_35f68b6191dd_35 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十八条（节选）　企业事业单位和其他生产经营者应当严格执行国家有关消耗臭氧层物质的生产、销售、使用和进出口管理规定，建立科学有效的回收利用和安全处置制度，不得随意排放、抛洒或者丢弃。
先义务后禁止分句核对
-/
def check_770015c23e98_38 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "严格执行国家有关消耗臭氧层物质的生产、销售、使用和进出口管理规定，建立科学有效的回收利用和安全处置制度"⟩, ⟨"企业事业单位和其他生产经营者", .mustNot, "随意排放、抛洒或者丢弃"⟩⟩
theorem rule_770015c23e98_38 (e : Evidence) :
    review check_770015c23e98_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_770015c23e98_38.first = .yes ∧ e.happened true check_770015c23e98_38.first = desired .must) ∧
      (e.applies false check_770015c23e98_38.second = .yes ∧ e.happened false check_770015c23e98_38.second = desired .mustNot) :=
  both_iff check_770015c23e98_38 e
example : tests check_770015c23e98_38 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第四十七条（节选）　学生父母或者其他法定监护人应当创造良好、和睦的家庭环境，依法履行监护职责，保障学生在非学校教育教学活动期间的人身安全，并配合学校落实有关安全管理制度和安全保护措施。学生父母或者其他法定监护人应当正确履行家庭教育职责，配合学校实施素质教育。
两项义务分句核对
-/
def check_4f5560a58513_47 : Rule :=
  ⟨⟨"学生父母或者其他法定监护人", .must, "创造良好、和睦的家庭环境，依法履行监护职责，保障学生在非学校教育教学活动期间的人身安全，并配合学校落实有关安全管理制度和安全保护措施"⟩, ⟨"学生父母或者其他法定监护人", .must, "正确履行家庭教育职责，配合学校实施素质教育"⟩⟩
theorem rule_4f5560a58513_47 (e : Evidence) :
    review check_4f5560a58513_47 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4f5560a58513_47.first = .yes ∧ e.happened true check_4f5560a58513_47.first = desired .must) ∧
      (e.applies false check_4f5560a58513_47.second = .yes ∧ e.happened false check_4f5560a58513_47.second = desired .must) :=
  both_iff check_4f5560a58513_47 e
example : tests check_4f5560a58513_47 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十五条（节选）　设区的市、县（市、区）人民政府应当在征收土地公告发布之日起十五个工作日内足额支付土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等补偿费用。设区的市、县（市、区）人民政府应当在征收土地批复前将被征地农民的社会保障费用资金划拨到相应社会保险基金；
两项义务分句核对
-/
def check_c587b7d92cc5_45 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民政府", .must, "在征收土地公告发布之日起十五个工作日内足额支付土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等补偿费用"⟩, ⟨"设区的市、县（市、区）人民政府", .must, "在征收土地批复前将被征地农民的社会保障费用资金划拨到相应社会保险基金"⟩⟩
theorem rule_c587b7d92cc5_45 (e : Evidence) :
    review check_c587b7d92cc5_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c587b7d92cc5_45.first = .yes ∧ e.happened true check_c587b7d92cc5_45.first = desired .must) ∧
      (e.applies false check_c587b7d92cc5_45.second = .yes ∧ e.happened false check_c587b7d92cc5_45.second = desired .must) :=
  both_iff check_c587b7d92cc5_45 e
example : tests check_c587b7d92cc5_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第四十九条（节选）　黄河流域县级以上人民政府、水库及重要涵闸等水工程管理部门和单位应当执行黄河流域管理机构的水沙调控调度指令，为塑造良好的河道形态创造条件，提供必要支持。黄河流域县级以上人民政府及其有关部门应当按照水沙统一调度指令，加强黄河滩区、景区、涉河项目等涉水安全管理，清除行洪障碍，保证行洪通道畅通。
两项义务分句核对
-/
def check_4cc19201a494_49 : Rule :=
  ⟨⟨"黄河流域县级以上人民政府、水库及重要涵闸等水工程管理部门和单位", .must, "执行黄河流域管理机构的水沙调控调度指令，为塑造良好的河道形态创造条件，提供必要支持"⟩, ⟨"黄河流域县级以上人民政府及其有关部门", .must, "按照水沙统一调度指令，加强黄河滩区、景区、涉河项目等涉水安全管理，清除行洪障碍，保证行洪通道畅通"⟩⟩
theorem rule_4cc19201a494_49 (e : Evidence) :
    review check_4cc19201a494_49 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4cc19201a494_49.first = .yes ∧ e.happened true check_4cc19201a494_49.first = desired .must) ∧
      (e.applies false check_4cc19201a494_49.second = .yes ∧ e.happened false check_4cc19201a494_49.second = desired .must) :=
  both_iff check_4cc19201a494_49 e
example : tests check_4cc19201a494_49 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第十九条（节选）　公民、法人和其他组织应当根据气象灾害预警信号级别，采取相应的自救互救措施，配合人民政府、有关部门采取防范应对措施。大型群众性活动的承办者、场所管理者或者经营者应当制定重大活动气象灾害风险防范工作方案，根据气象灾害预警信号级别，采取相应的应对措施。
两项义务分句核对
-/
def check_f6cfb5b52b2d_19 : Rule :=
  ⟨⟨"公民、法人和其他组织", .must, "根据气象灾害预警信号级别，采取相应的自救互救措施，配合人民政府、有关部门采取防范应对措施"⟩, ⟨"大型群众性活动的承办者、场所管理者或者经营者", .must, "制定重大活动气象灾害风险防范工作方案，根据气象灾害预警信号级别，采取相应的应对措施"⟩⟩
theorem rule_f6cfb5b52b2d_19 (e : Evidence) :
    review check_f6cfb5b52b2d_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f6cfb5b52b2d_19.first = .yes ∧ e.happened true check_f6cfb5b52b2d_19.first = desired .must) ∧
      (e.applies false check_f6cfb5b52b2d_19.second = .yes ∧ e.happened false check_f6cfb5b52b2d_19.second = desired .must) :=
  both_iff check_f6cfb5b52b2d_19 e
example : tests check_f6cfb5b52b2d_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三十九条（节选）　养老机构应当与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务，按照协议约定为老年人提供住宿、生活照料、精神慰藉、临终关怀等服务，不得歧视、侮辱、诽谤、虐待、遗弃老年人。
先义务后禁止分句核对
-/
def check_74d5716a033c_39 : Rule :=
  ⟨⟨"养老机构", .must, "与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务，按照协议约定为老年人提供住宿、生活照料、精神慰藉、临终关怀等服务"⟩, ⟨"养老机构", .mustNot, "歧视、侮辱、诽谤、虐待、遗弃老年人"⟩⟩
theorem rule_74d5716a033c_39 (e : Evidence) :
    review check_74d5716a033c_39 e = (.satisfied, .satisfied) ↔
      (e.applies true check_74d5716a033c_39.first = .yes ∧ e.happened true check_74d5716a033c_39.first = desired .must) ∧
      (e.applies false check_74d5716a033c_39.second = .yes ∧ e.happened false check_74d5716a033c_39.second = desired .mustNot) :=
  both_iff check_74d5716a033c_39 e
example : tests check_74d5716a033c_39 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十八条（节选）　劳动保障行政部门应当制定和推行规范的劳动合同文本。用人单位应当参照规范的劳动合同文本制定本单位的劳动合同文本。
两项义务分句核对
-/
def check_22cf6d0080c0_18 : Rule :=
  ⟨⟨"劳动保障行政部门", .must, "制定和推行规范的劳动合同文本"⟩, ⟨"用人单位", .must, "参照规范的劳动合同文本制定本单位的劳动合同文本"⟩⟩
theorem rule_22cf6d0080c0_18 (e : Evidence) :
    review check_22cf6d0080c0_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_22cf6d0080c0_18.first = .yes ∧ e.happened true check_22cf6d0080c0_18.first = desired .must) ∧
      (e.applies false check_22cf6d0080c0_18.second = .yes ∧ e.happened false check_22cf6d0080c0_18.second = desired .must) :=
  both_iff check_22cf6d0080c0_18 e
example : tests check_22cf6d0080c0_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十条（节选）　县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构应当充分利用预算联网监督系统，加强对预算执行的监督，实时监控预算执行情况，对发现的问题经核实后按程序转交人民政府有关部门研究处理。人民政府有关部门应当将研究处理结果及时向人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构反馈。
两项义务分句核对
-/
def check_cf2a0aa1c7dd_30 : Rule :=
  ⟨⟨"县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构", .must, "充分利用预算联网监督系统，加强对预算执行的监督，实时监控预算执行情况，对发现的问题经核实后按程序转交人民政府有关部门研究处理"⟩, ⟨"人民政府有关部门", .must, "将研究处理结果及时向人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构反馈"⟩⟩
theorem rule_cf2a0aa1c7dd_30 (e : Evidence) :
    review check_cf2a0aa1c7dd_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cf2a0aa1c7dd_30.first = .yes ∧ e.happened true check_cf2a0aa1c7dd_30.first = desired .must) ∧
      (e.applies false check_cf2a0aa1c7dd_30.second = .yes ∧ e.happened false check_cf2a0aa1c7dd_30.second = desired .must) :=
  both_iff check_cf2a0aa1c7dd_30 e
example : tests check_cf2a0aa1c7dd_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文节选
第四条（节选）　餐饮服务提供者应当为本单位餐饮服务从业人员免费提供符合相关要求的口罩，保证从业人员规范佩戴。餐饮服务提供者应当履行管理责任，在经营场所显著位置张贴或者悬挂本规定，制定相应管理制度，并接受社会公众、行业协会以及新闻媒体对执行本规定的监督。
两项义务分句核对
-/
def check_ff0cf9089b30_4 : Rule :=
  ⟨⟨"餐饮服务提供者", .must, "为本单位餐饮服务从业人员免费提供符合相关要求的口罩，保证从业人员规范佩戴"⟩, ⟨"餐饮服务提供者", .must, "履行管理责任，在经营场所显著位置张贴或者悬挂本规定，制定相应管理制度，并接受社会公众、行业协会以及新闻媒体对执行本规定的监督"⟩⟩
theorem rule_ff0cf9089b30_4 (e : Evidence) :
    review check_ff0cf9089b30_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ff0cf9089b30_4.first = .yes ∧ e.happened true check_ff0cf9089b30_4.first = desired .must) ∧
      (e.applies false check_ff0cf9089b30_4.second = .yes ∧ e.happened false check_ff0cf9089b30_4.second = desired .must) :=
  both_iff check_ff0cf9089b30_4 e
example : tests check_ff0cf9089b30_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
