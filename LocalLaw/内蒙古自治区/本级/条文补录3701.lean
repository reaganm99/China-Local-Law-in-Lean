import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十条（节选）　重点督促办理代表建议、批评和意见由两个以上承办单位共同办理的，牵头单位应当会同参加单位与提出建议、批评和意见的代表共同开展调查研究或者召开代表座谈会，听取代表对重点督促办理代表建议、批评和意见办理工作的意见。
条件履责分支核对
-/
def check_9fc243516b90_30 : Rule := ⟨"重点督促办理代表建议、批评和意见由两个以上承办单位共同办理的", .caseFact, "牵头单位", .duty, "会同参加单位与提出建议、批评和意见的代表共同开展调查研究或者召开代表座谈会，听取代表对重点督促办理代表建议、批评和意见办理工作的意见"⟩
theorem rule_9fc243516b90_30 (e : Evidence) :
    favorable (review check_9fc243516b90_30 e) ↔ supported check_9fc243516b90_30 e :=
  review_iff check_9fc243516b90_30 e
example : tests check_9fc243516b90_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十二条（节选）　代表视察时，可以向被视察单位提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_353ec9772371_12 : Rule := ⟨"代表视察时", .atEvent, "", .permission, "向被视察单位提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_353ec9772371_12 (e : Evidence) :
    favorable (review check_353ec9772371_12 e) ↔ supported check_353ec9772371_12 e :=
  review_iff check_353ec9772371_12 e
example : tests check_353ec9772371_12 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十五条（节选）　涉及需要先征求有关机关、组织意见，再进行审议的问题时，应当在大会闭会之日起一个月内，将代表议案交有关机关、组织研究。
当时履责分支核对
-/
def check_6e1a6b7767d7_25 : Rule := ⟨"涉及需要先征求有关机关、组织意见，再进行审议的问题时", .atEvent, "", .duty, "在大会闭会之日起一个月内，将代表议案交有关机关、组织研究"⟩
theorem rule_6e1a6b7767d7_25 (e : Evidence) :
    favorable (review check_6e1a6b7767d7_25 e) ↔ supported check_6e1a6b7767d7_25 e :=
  review_iff check_6e1a6b7767d7_25 e
example : tests check_6e1a6b7767d7_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十七条（节选）　自治区人民政府向自治区人民代表大会及其常务委员会提出地方性法规案，在提请审议前，应当对涉及地方性法规草案的不同意见协调一致。
事前履责分支核对
-/
def check_da16ed88b4cb_17 : Rule := ⟨"自治区人民政府向自治区人民代表大会及其常务委员会提出地方性法规案，在提请审议前", .before, "", .duty, "对涉及地方性法规草案的不同意见协调一致"⟩
theorem rule_da16ed88b4cb_17 (e : Evidence) :
    favorable (review check_da16ed88b4cb_17 e) ↔ supported check_da16ed88b4cb_17 e :=
  review_iff check_da16ed88b4cb_17 e
example : tests check_da16ed88b4cb_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_da16ed88b4cb_43 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_da16ed88b4cb_43 (e : Evidence) :
    favorable (review check_da16ed88b4cb_43 e) ↔ supported check_da16ed88b4cb_43 e :=
  review_iff check_da16ed88b4cb_43 e
example : tests check_da16ed88b4cb_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十六条（节选）　常务委员会任命、决定任命、批准任命的人员，调动、退休或者因其他原因不能继续担任职务时，应当办理免职手续；
当时履责分支核对
-/
def check_297a9f0ac344_36 : Rule := ⟨"常务委员会任命、决定任命、批准任命的人员，调动、退休或者因其他原因不能继续担任职务时", .atEvent, "", .duty, "办理免职手续"⟩
theorem rule_297a9f0ac344_36 (e : Evidence) :
    favorable (review check_297a9f0ac344_36 e) ↔ supported check_297a9f0ac344_36 e :=
  review_iff check_297a9f0ac344_36 e
example : tests check_297a9f0ac344_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第六条（节选）　常务委员会会议审议议案和有关报告时，自治区人民政府或者有关部门、自治区高级人民法院、自治区人民检察院应当派有关负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_84ac6b8d23b8_6 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "自治区人民政府或者有关部门、自治区高级人民法院、自治区人民检察院", .duty, "派有关负责人到会，听取意见，回答询问"⟩
theorem rule_84ac6b8d23b8_6 (e : Evidence) :
    favorable (review check_84ac6b8d23b8_6 e) ↔ supported check_84ac6b8d23b8_6 e :=
  review_iff check_84ac6b8d23b8_6 e
example : tests check_84ac6b8d23b8_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十七条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_f3c0ede61e6b_47 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_f3c0ede61e6b_47 (e : Evidence) :
    favorable (review check_f3c0ede61e6b_47 e) ↔ supported check_f3c0ede61e6b_47 e :=
  review_iff check_f3c0ede61e6b_47 e
example : tests check_f3c0ede61e6b_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十四条（节选）　双方首席协商代表委托本企业以外的专家、学者、律师、工资集体协商指导员作为本方协商代表时，应当按照本条例规定的程序产生。
当时履责分支核对
-/
def check_4a1dbb6d9782_14 : Rule := ⟨"双方首席协商代表委托本企业以外的专家、学者、律师、工资集体协商指导员作为本方协商代表时", .atEvent, "", .duty, "按照本条例规定的程序产生"⟩
theorem rule_4a1dbb6d9782_14 (e : Evidence) :
    favorable (review check_4a1dbb6d9782_14 e) ↔ supported check_4a1dbb6d9782_14 e :=
  review_iff check_4a1dbb6d9782_14 e
example : tests check_4a1dbb6d9782_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第十四条（节选）　采用作价投资方式实施转化的，应当与合作方签订协议，对科技成果的权属、作价、折股数量或者出资比例、无形资产投资退出等事项作出明确约定。
条件履责分支核对
-/
def check_f430d07044b0_14 : Rule := ⟨"采用作价投资方式实施转化的", .caseFact, "", .duty, "与合作方签订协议，对科技成果的权属、作价、折股数量或者出资比例、无形资产投资退出等事项作出明确约定"⟩
theorem rule_f430d07044b0_14 (e : Evidence) :
    favorable (review check_f430d07044b0_14 e) ↔ supported check_f430d07044b0_14 e :=
  review_iff check_f430d07044b0_14 e
example : tests check_f430d07044b0_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三十三条（节选）　用人单位一时难以支付拖欠的农民工工资或者拖欠农民工工资逃匿的，盟行政公署、设区的市及旗县级人民政府可以动用应急周转金先行垫付用人单位拖欠的农民工部分工资或者基本生活费，并依法向拖欠农民工工资的用人单位进行追偿。
条件授权分支核对
-/
def check_fc13c1e6f29c_33 : Rule := ⟨"用人单位一时难以支付拖欠的农民工工资或者拖欠农民工工资逃匿的", .caseFact, "盟行政公署、设区的市及旗县级人民政府", .permission, "动用应急周转金先行垫付用人单位拖欠的农民工部分工资或者基本生活费，并依法向拖欠农民工工资的用人单位进行追偿"⟩
theorem rule_fc13c1e6f29c_33 (e : Evidence) :
    favorable (review check_fc13c1e6f29c_33 e) ↔ supported check_fc13c1e6f29c_33 e :=
  review_iff check_fc13c1e6f29c_33 e
example : tests check_fc13c1e6f29c_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十五条（节选）　元上都遗址所在地的城市控制性详细规划、乡村规划，凡涉及元上都遗址保护范围和建设控制地带的，应当符合《元上都遗址保护总体规划》、《元上都遗址保护管理规划》。
条件履责分支核对
-/
def check_853764cc5acd_15 : Rule := ⟨"元上都遗址所在地的城市控制性详细规划、乡村规划，凡涉及元上都遗址保护范围和建设控制地带的", .caseFact, "", .duty, "符合《元上都遗址保护总体规划》、《元上都遗址保护管理规划》"⟩
theorem rule_853764cc5acd_15 (e : Evidence) :
    favorable (review check_853764cc5acd_15 e) ↔ supported check_853764cc5acd_15 e :=
  review_iff check_853764cc5acd_15 e
example : tests check_853764cc5acd_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二十四条（节选）　公路工程有多个勘察、设计单位的，应当由一个单位负责整个项目勘察、设计的总体协调及资料汇交，各分段勘察、设计单位对其承担的勘察、设计的质量负责。
条件履责分支核对
-/
def check_a1c634755d37_24 : Rule := ⟨"公路工程有多个勘察、设计单位的", .caseFact, "", .duty, "由一个单位负责整个项目勘察、设计的总体协调及资料汇交，各分段勘察、设计单位对其承担的勘察、设计的质量负责"⟩
theorem rule_a1c634755d37_24 (e : Evidence) :
    favorable (review check_a1c634755d37_24 e) ↔ supported check_a1c634755d37_24 e :=
  review_iff check_a1c634755d37_24 e
example : tests check_a1c634755d37_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十五条（节选）　执行职务时，应当佩戴标志，持证上岗。
当时履责分支核对
-/
def check_f030eb92fbd2_35 : Rule := ⟨"执行职务时", .atEvent, "", .duty, "佩戴标志，持证上岗"⟩
theorem rule_f030eb92fbd2_35 (e : Evidence) :
    favorable (review check_f030eb92fbd2_35 e) ↔ supported check_f030eb92fbd2_35 e :=
  review_iff check_f030eb92fbd2_35 e
example : tests check_f030eb92fbd2_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十六条（节选）　未领取牌证，需要临时行驶、使用的，应当申领临时牌证。
条件履责分支核对
-/
def check_f030eb92fbd2_36 : Rule := ⟨"未领取牌证，需要临时行驶、使用的", .caseFact, "", .duty, "申领临时牌证"⟩
theorem rule_f030eb92fbd2_36 (e : Evidence) :
    favorable (review check_f030eb92fbd2_36 e) ↔ supported check_f030eb92fbd2_36 e :=
  review_iff check_f030eb92fbd2_36 e
example : tests check_f030eb92fbd2_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第十五条（节选）　对于回收的废旧农用薄膜，具备再利用价值的，应当进行资源化利用；
条件履责分支核对
-/
def check_9d63519564a1_15 : Rule := ⟨"对于回收的废旧农用薄膜，具备再利用价值的", .caseFact, "", .duty, "进行资源化利用"⟩
theorem rule_9d63519564a1_15 (e : Evidence) :
    favorable (review check_9d63519564a1_15 e) ↔ supported check_9d63519564a1_15 e :=
  review_iff check_9d63519564a1_15 e
example : tests check_9d63519564a1_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第二十四条（节选）　办案机关、其他单位和个人需要对本条例第十条规定的业务进行司法鉴定的，应当委托国家司法鉴定机构和司法鉴定人名册中的司法鉴定机构和司法鉴定人进行鉴定。
条件履责分支核对
-/
def check_0db48b5bed72_24 : Rule := ⟨"办案机关、其他单位和个人需要对本条例第十条规定的业务进行司法鉴定的", .caseFact, "", .duty, "委托国家司法鉴定机构和司法鉴定人名册中的司法鉴定机构和司法鉴定人进行鉴定"⟩
theorem rule_0db48b5bed72_24 (e : Evidence) :
    favorable (review check_0db48b5bed72_24 e) ↔ supported check_0db48b5bed72_24 e :=
  review_iff check_0db48b5bed72_24 e
example : tests check_0db48b5bed72_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第十五条（节选）　执法检查组在检查后，应当同法律、法规实施主管机关交换意见，指出其执法工作中存在的问题。
事后履责分支核对
-/
def check_1c0ce60d7837_15 : Rule := ⟨"执法检查组在检查后", .after, "", .duty, "同法律、法规实施主管机关交换意见，指出其执法工作中存在的问题"⟩
theorem rule_1c0ce60d7837_15 (e : Evidence) :
    favorable (review check_1c0ce60d7837_15 e) ↔ supported check_1c0ce60d7837_15 e :=
  review_iff check_1c0ce60d7837_15 e
example : tests check_1c0ce60d7837_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十五条（节选）　执法检查中，常务委员会认为存在严重问题的，可以按照监督法规定的质询、特定问题调查等其他形式进行监督。
条件授权分支核对
-/
def check_1c0ce60d7837_25 : Rule := ⟨"执法检查中，常务委员会认为存在严重问题的", .caseFact, "", .permission, "按照监督法规定的质询、特定问题调查等其他形式进行监督"⟩
theorem rule_1c0ce60d7837_25 (e : Evidence) :
    favorable (review check_1c0ce60d7837_25 e) ↔ supported check_1c0ce60d7837_25 e :=
  review_iff check_1c0ce60d7837_25 e
example : tests check_1c0ce60d7837_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十一条（节选）　备案审查工作机构、相关机构对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_db7642a8880c_31 : Rule := ⟨"备案审查工作机构、相关机构对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_db7642a8880c_31 (e : Evidence) :
    favorable (review check_db7642a8880c_31 e) ↔ supported check_db7642a8880c_31 e :=
  review_iff check_db7642a8880c_31 e
example : tests check_db7642a8880c_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第三十一条（节选）　提供的基本情况不实的，选举委员会或者大会主席团应当向选民或者代表通报。
条件履责分支核对
-/
def check_7af522fa468a_31 : Rule := ⟨"提供的基本情况不实的", .caseFact, "选举委员会或者大会主席团", .duty, "向选民或者代表通报"⟩
theorem rule_7af522fa468a_31 (e : Evidence) :
    favorable (review check_7af522fa468a_31 e) ↔ supported check_7af522fa468a_31 e :=
  review_iff check_7af522fa468a_31 e
example : tests check_7af522fa468a_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十九条（节选）　从事动物经营活动或者家庭饲养动物的，应当采取有效措施，防止噪声污染。
条件履责分支核对
-/
def check_66d365ca3cf3_29 : Rule := ⟨"从事动物经营活动或者家庭饲养动物的", .caseFact, "", .duty, "采取有效措施，防止噪声污染"⟩
theorem rule_66d365ca3cf3_29 (e : Evidence) :
    favorable (review check_66d365ca3cf3_29 e) ↔ supported check_66d365ca3cf3_29 e :=
  review_iff check_66d365ca3cf3_29 e
example : tests check_66d365ca3cf3_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第十二条（节选）　因旧城区改建需要征收房屋的，房屋征收范围确定后，房屋征收部门应当组织征询被征收人的改建意愿；
事后履责分支核对
-/
def check_ffa789dfe62e_12 : Rule := ⟨"因旧城区改建需要征收房屋的，房屋征收范围确定后", .after, "房屋征收部门", .duty, "组织征询被征收人的改建意愿"⟩
theorem rule_ffa789dfe62e_12 (e : Evidence) :
    favorable (review check_ffa789dfe62e_12 e) ↔ supported check_ffa789dfe62e_12 e :=
  review_iff check_ffa789dfe62e_12 e
example : tests check_ffa789dfe62e_12 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十三条（节选）　被征收人选择房屋产权调换的，作出房屋征收决定的设区的市人民政府、旗县级人民政府有条件提供产权调换房屋的，应当提供用于产权调换的房屋，并与被征收人结清被征收房屋价值与用于产权调换房屋价值的差价。
条件履责分支核对
-/
def check_ffa789dfe62e_33 : Rule := ⟨"被征收人选择房屋产权调换的，作出房屋征收决定的设区的市人民政府、旗县级人民政府有条件提供产权调换房屋的", .caseFact, "", .duty, "提供用于产权调换的房屋，并与被征收人结清被征收房屋价值与用于产权调换房屋价值的差价"⟩
theorem rule_ffa789dfe62e_33 (e : Evidence) :
    favorable (review check_ffa789dfe62e_33 e) ↔ supported check_ffa789dfe62e_33 e :=
  review_iff check_ffa789dfe62e_33 e
example : tests check_ffa789dfe62e_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十四条（节选）　旗县级以上人民政府水行政主管部门和其他有关部门受理投诉、举报后，应当及时核实，依法查处，并将查处结果向投诉人、举报人反馈。
事后履责分支核对
-/
def check_68fb8c479f28_34 : Rule := ⟨"旗县级以上人民政府水行政主管部门和其他有关部门受理投诉、举报后", .after, "", .duty, "及时核实，依法查处，并将查处结果向投诉人、举报人反馈"⟩
theorem rule_68fb8c479f28_34 (e : Evidence) :
    favorable (review check_68fb8c479f28_34 e) ↔ supported check_68fb8c479f28_34 e :=
  review_iff check_68fb8c479f28_34 e
example : tests check_68fb8c479f28_34 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第五十三条（节选）　修改苏木乡、嘎查村庄规划的，应当依照本条例第二十一条规定的审批程序报批。
条件履责分支核对
-/
def check_cb61adabdd67_53 : Rule := ⟨"修改苏木乡、嘎查村庄规划的", .caseFact, "", .duty, "依照本条例第二十一条规定的审批程序报批"⟩
theorem rule_cb61adabdd67_53 (e : Evidence) :
    favorable (review check_cb61adabdd67_53 e) ↔ supported check_cb61adabdd67_53 e :=
  review_iff check_cb61adabdd67_53 e
example : tests check_cb61adabdd67_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三十八条（节选）　热用户发生变更的，应当与供热单位办理供用热合同变更手续，结清热费。
条件履责分支核对
-/
def check_bf8296c44935_38 : Rule := ⟨"热用户发生变更的", .caseFact, "", .duty, "与供热单位办理供用热合同变更手续，结清热费"⟩
theorem rule_bf8296c44935_38 (e : Evidence) :
    favorable (review check_bf8296c44935_38 e) ↔ supported check_bf8296c44935_38 e :=
  review_iff check_bf8296c44935_38 e
example : tests check_bf8296c44935_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第十四条（节选）　基层综合行政执法机构开展行政执法活动，需要有关机关协助的，有关机关应当予以协助。
条件履责分支核对
-/
def check_498c1b783817_14 : Rule := ⟨"基层综合行政执法机构开展行政执法活动，需要有关机关协助的", .caseFact, "有关机关", .duty, "予以协助"⟩
theorem rule_498c1b783817_14 (e : Evidence) :
    favorable (review check_498c1b783817_14 e) ↔ supported check_498c1b783817_14 e :=
  review_iff check_498c1b783817_14 e
example : tests check_498c1b783817_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第二十七条（节选）　宗教活动场所扩建、异地重建的，应当按照本条例第二十一条至第二十四条的规定办理。
条件履责分支核对
-/
def check_2e018201071f_27 : Rule := ⟨"宗教活动场所扩建、异地重建的", .caseFact, "", .duty, "按照本条例第二十一条至第二十四条的规定办理"⟩
theorem rule_2e018201071f_27 (e : Evidence) :
    favorable (review check_2e018201071f_27 e) ↔ supported check_2e018201071f_27 e :=
  review_iff check_2e018201071f_27 e
example : tests check_2e018201071f_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十三条（节选）　妇女因分户或者离婚，要求对家庭承包地进行分割承包的，应当与发包方重新签订承包合同，并办理土地承包经营权证变更。
条件履责分支核对
-/
def check_f4b089e6a679_53 : Rule := ⟨"妇女因分户或者离婚，要求对家庭承包地进行分割承包的", .caseFact, "", .duty, "与发包方重新签订承包合同，并办理土地承包经营权证变更"⟩
theorem rule_f4b089e6a679_53 (e : Evidence) :
    favorable (review check_f4b089e6a679_53 e) ↔ supported check_f4b089e6a679_53 e :=
  review_iff check_f4b089e6a679_53 e
example : tests check_f4b089e6a679_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十二条（节选）　归侨、侨眷申请保障性住房或申请城镇住房保障家庭租赁补贴，经审核符合当地住房保障条件的，有关单位应当给予保障。
条件履责分支核对
-/
def check_a6b2de6fe3bb_12 : Rule := ⟨"归侨、侨眷申请保障性住房或申请城镇住房保障家庭租赁补贴，经审核符合当地住房保障条件的", .caseFact, "有关单位", .duty, "给予保障"⟩
theorem rule_a6b2de6fe3bb_12 (e : Evidence) :
    favorable (review check_a6b2de6fe3bb_12 e) ↔ supported check_a6b2de6fe3bb_12 e :=
  review_iff check_a6b2de6fe3bb_12 e
example : tests check_a6b2de6fe3bb_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第九条（节选）　嘎查村民委员会讨论决定问题时，应当充分发扬民主，坚持少数服从多数的原则。
当时履责分支核对
-/
def check_701d4899eb57_9 : Rule := ⟨"嘎查村民委员会讨论决定问题时", .atEvent, "", .duty, "充分发扬民主，坚持少数服从多数的原则"⟩
theorem rule_701d4899eb57_9 (e : Evidence) :
    favorable (review check_701d4899eb57_9 e) ↔ supported check_701d4899eb57_9 e :=
  review_iff check_701d4899eb57_9 e
example : tests check_701d4899eb57_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十六条（节选）　嘎查村民委员会成员出缺，且距本届嘎查村民委员会任期届满尚有六个月以上的，应当在三个月内进行补选。
条件履责分支核对
-/
def check_701d4899eb57_46 : Rule := ⟨"嘎查村民委员会成员出缺，且距本届嘎查村民委员会任期届满尚有六个月以上的", .caseFact, "", .duty, "在三个月内进行补选"⟩
theorem rule_701d4899eb57_46 (e : Evidence) :
    favorable (review check_701d4899eb57_46 e) ↔ supported check_701d4899eb57_46 e :=
  review_iff check_701d4899eb57_46 e
example : tests check_701d4899eb57_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十九条（节选）　破坏森林资源造成生态环境损害的，旗县级以上人民政府自然资源主管部门、林业和草原主管部门可以依法向人民法院提起诉讼，对侵权人提出恢复原状或者损害赔偿要求。
条件授权分支核对
-/
def check_b5fc6387a56f_49 : Rule := ⟨"破坏森林资源造成生态环境损害的", .caseFact, "旗县级以上人民政府自然资源主管部门、林业和草原主管部门", .permission, "依法向人民法院提起诉讼，对侵权人提出恢复原状或者损害赔偿要求"⟩
theorem rule_b5fc6387a56f_49 (e : Evidence) :
    favorable (review check_b5fc6387a56f_49 e) ↔ supported check_b5fc6387a56f_49 e :=
  review_iff check_b5fc6387a56f_49 e
example : tests check_b5fc6387a56f_49 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十六条（节选）　水政监察人员在履行监督检查职责时，应当出示有关执法证件，依照法定程序执法。
当时履责分支核对
-/
def check_f3810f119ebd_36 : Rule := ⟨"水政监察人员在履行监督检查职责时", .atEvent, "", .duty, "出示有关执法证件，依照法定程序执法"⟩
theorem rule_f3810f119ebd_36 (e : Evidence) :
    favorable (review check_f3810f119ebd_36 e) ↔ supported check_f3810f119ebd_36 e :=
  review_iff check_f3810f119ebd_36 e
example : tests check_f3810f119ebd_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四十六条（节选）　经营者为促销目的无条件提供的赠品或者免费服务，因赠品或者服务缺陷造成消费者人身、财产损害的，应当依法承担民事责任。
条件履责分支核对
-/
def check_ea70e8b522a3_46 : Rule := ⟨"经营者为促销目的无条件提供的赠品或者免费服务，因赠品或者服务缺陷造成消费者人身、财产损害的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_ea70e8b522a3_46 (e : Evidence) :
    favorable (review check_ea70e8b522a3_46 e) ↔ supported check_ea70e8b522a3_46 e :=
  review_iff check_ea70e8b522a3_46 e
example : tests check_ea70e8b522a3_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五十一条（节选）　消费者要求解决消费者权益争议的，应当持有购货、服务凭证或者能够证明该商品或者服务提供者的证据，按照《中华人民共和国消费者权益保护法》规定的途径解决。
条件履责分支核对
-/
def check_ea70e8b522a3_51 : Rule := ⟨"消费者要求解决消费者权益争议的", .caseFact, "", .duty, "持有购货、服务凭证或者能够证明该商品或者服务提供者的证据，按照《中华人民共和国消费者权益保护法》规定的途径解决"⟩
theorem rule_ea70e8b522a3_51 (e : Evidence) :
    favorable (review check_ea70e8b522a3_51 e) ↔ supported check_ea70e8b522a3_51 e :=
  review_iff check_ea70e8b522a3_51 e
example : tests check_ea70e8b522a3_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第七条（节选）　行政复议人员在履行办案职责时，应当衣着整齐规范，佩戴行政复议专用标识。
当时履责分支核对
-/
def check_87f5d04844de_7 : Rule := ⟨"行政复议人员在履行办案职责时", .atEvent, "", .duty, "衣着整齐规范，佩戴行政复议专用标识"⟩
theorem rule_87f5d04844de_7 (e : Evidence) :
    favorable (review check_87f5d04844de_7 e) ↔ supported check_87f5d04844de_7 e :=
  review_iff check_87f5d04844de_7 e
example : tests check_87f5d04844de_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十九条（节选）　因道路管理、维护缺陷，导致车辆发生交通事故造成人身伤亡、财产损失的，道路管理者应当承担相应交通事故责任。
条件履责分支核对
-/
def check_01492ff1935c_49 : Rule := ⟨"因道路管理、维护缺陷，导致车辆发生交通事故造成人身伤亡、财产损失的", .caseFact, "道路管理者", .duty, "承担相应交通事故责任"⟩
theorem rule_01492ff1935c_49 (e : Evidence) :
    favorable (review check_01492ff1935c_49 e) ↔ supported check_01492ff1935c_49 e :=
  review_iff check_01492ff1935c_49 e
example : tests check_01492ff1935c_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第二十二条（节选）　未成年人的父母因工作、学习或者其他原因不能与未成年子女共同生活的，应当委托有监护能力的其他成年人代为监护，签订委托监护协议，并将委托监护情况、外出地点及联系方式告知就读学校、幼儿园和所在嘎查村民委员会、居民委员会。
条件履责分支核对
-/
def check_96cd3e3aa08c_22 : Rule := ⟨"未成年人的父母因工作、学习或者其他原因不能与未成年子女共同生活的", .caseFact, "", .duty, "委托有监护能力的其他成年人代为监护，签订委托监护协议，并将委托监护情况、外出地点及联系方式告知就读学校、幼儿园和所在嘎查村民委员会、居民委员会"⟩
theorem rule_96cd3e3aa08c_22 (e : Evidence) :
    favorable (review check_96cd3e3aa08c_22 e) ↔ supported check_96cd3e3aa08c_22 e :=
  review_iff check_96cd3e3aa08c_22 e
example : tests check_96cd3e3aa08c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第九条（节选）　旗县级以上人民政府在引进或者新建项目时，应当统筹考虑扩大就业，发挥投资和建设项目带动就业的作用。
当时履责分支核对
-/
def check_2f69495977ac_9 : Rule := ⟨"旗县级以上人民政府在引进或者新建项目时", .atEvent, "", .duty, "统筹考虑扩大就业，发挥投资和建设项目带动就业的作用"⟩
theorem rule_2f69495977ac_9 (e : Evidence) :
    favorable (review check_2f69495977ac_9 e) ↔ supported check_2f69495977ac_9 e :=
  review_iff check_2f69495977ac_9 e
example : tests check_2f69495977ac_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十四条（节选）　男兵征集由旗县级人民政府征兵办公室集中组织实施，征集任务数较少的，可以由盟行政公署、设区的市人民政府征兵办公室统一组织或者划片集中组织。
条件授权分支核对
-/
def check_d6f02c8458f9_14 : Rule := ⟨"男兵征集由旗县级人民政府征兵办公室集中组织实施，征集任务数较少的", .caseFact, "", .permission, "由盟行政公署、设区的市人民政府征兵办公室统一组织或者划片集中组织"⟩
theorem rule_d6f02c8458f9_14 (e : Evidence) :
    favorable (review check_d6f02c8458f9_14 e) ↔ supported check_d6f02c8458f9_14 e :=
  review_iff check_d6f02c8458f9_14 e
example : tests check_d6f02c8458f9_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十六条（节选）　不可移动文物跨越盟市、旗县行政区域的，毗邻的盟行政公署、设区的市人民政府或者旗县级人民政府应当落实属地管理责任，加强沟通协调和信息共享，共同做好文物保护工作。
条件履责分支核对
-/
def check_7a8372014cb8_26 : Rule := ⟨"不可移动文物跨越盟市、旗县行政区域的", .caseFact, "毗邻的盟行政公署、设区的市人民政府或者旗县级人民政府", .duty, "落实属地管理责任，加强沟通协调和信息共享，共同做好文物保护工作"⟩
theorem rule_7a8372014cb8_26 (e : Evidence) :
    favorable (review check_7a8372014cb8_26 e) ↔ supported check_7a8372014cb8_26 e :=
  review_iff check_7a8372014cb8_26 e
example : tests check_7a8372014cb8_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十三条（节选）　没有固定经营场所或者设施的旅游经营者，在向旅游者提供商品或者服务前，应当明示商品或者服务的内容和价格标准。
事前履责分支核对
-/
def check_0a3696357db0_33 : Rule := ⟨"没有固定经营场所或者设施的旅游经营者，在向旅游者提供商品或者服务前", .before, "", .duty, "明示商品或者服务的内容和价格标准"⟩
theorem rule_0a3696357db0_33 (e : Evidence) :
    favorable (review check_0a3696357db0_33 e) ↔ supported check_0a3696357db0_33 e :=
  review_iff check_0a3696357db0_33 e
example : tests check_0a3696357db0_33 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十条（节选）　常务委员会会议审议议案或者有关工作报告时，应当通知有关部门负责人到会听取意见，回答询问。
当时履责分支核对
-/
def check_875b7914b391_10 : Rule := ⟨"常务委员会会议审议议案或者有关工作报告时", .atEvent, "", .duty, "通知有关部门负责人到会听取意见，回答询问"⟩
theorem rule_875b7914b391_10 (e : Evidence) :
    favorable (review check_875b7914b391_10 e) ↔ supported check_875b7914b391_10 e :=
  review_iff check_875b7914b391_10 e
example : tests check_875b7914b391_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十条（节选）　自治区制定的地方标准、团体标准，经自愿申请和第三方机构评价，符合国内领先、国际先进要求的，可以在产品上使用内蒙古标准标识。
条件授权分支核对
-/
def check_b8d13eb8ca14_30 : Rule := ⟨"自治区制定的地方标准、团体标准，经自愿申请和第三方机构评价，符合国内领先、国际先进要求的", .caseFact, "", .permission, "在产品上使用内蒙古标准标识"⟩
theorem rule_b8d13eb8ca14_30 (e : Evidence) :
    favorable (review check_b8d13eb8ca14_30 e) ↔ supported check_b8d13eb8ca14_30 e :=
  review_iff check_b8d13eb8ca14_30 e
example : tests check_b8d13eb8ca14_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二十三条（节选）　旗县级以上人民政府确定的重点建设工程、重大科学技术研究、重要技术改造和设备更新等项目进行验收时，应当有同级档案主管部门和项目主管部门档案机构的工作人员参加，对项目档案进行验收。
当时履责分支核对
-/
def check_83290b3f8b79_23 : Rule := ⟨"旗县级以上人民政府确定的重点建设工程、重大科学技术研究、重要技术改造和设备更新等项目进行验收时", .atEvent, "", .duty, "有同级档案主管部门和项目主管部门档案机构的工作人员参加，对项目档案进行验收"⟩
theorem rule_83290b3f8b79_23 (e : Evidence) :
    favorable (review check_83290b3f8b79_23 e) ↔ supported check_83290b3f8b79_23 e :=
  review_iff check_83290b3f8b79_23 e
example : tests check_83290b3f8b79_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第二十三条（节选）　水土保持方案实施过程中，水土保持措施需要作出重大变更的，应当经原审批机关批准。
条件履责分支核对
-/
def check_5119914f213f_23 : Rule := ⟨"水土保持方案实施过程中，水土保持措施需要作出重大变更的", .caseFact, "", .duty, "经原审批机关批准"⟩
theorem rule_5119914f213f_23 (e : Evidence) :
    favorable (review check_5119914f213f_23 e) ↔ supported check_5119914f213f_23 e :=
  review_iff check_5119914f213f_23 e
example : tests check_5119914f213f_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第三十三条（节选）　因物业管理区域发生变更等原因导致业主大会解散的，在解散前，业主大会、业主委员会应当在苏木乡镇人民政府、街道办事处的指导监督下，做好业主共同财产清算和档案资料的移交工作。
事前履责分支核对
-/
def check_3a4804a65aff_33 : Rule := ⟨"因物业管理区域发生变更等原因导致业主大会解散的，在解散前", .before, "业主大会、业主委员会", .duty, "在苏木乡镇人民政府、街道办事处的指导监督下，做好业主共同财产清算和档案资料的移交工作"⟩
theorem rule_3a4804a65aff_33 (e : Evidence) :
    favorable (review check_3a4804a65aff_33 e) ↔ supported check_3a4804a65aff_33 e :=
  review_iff check_3a4804a65aff_33 e
example : tests check_3a4804a65aff_33 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十条（节选）　在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人的，应当参照国家或者自治区制定的前期物业服务合同示范文本签订前期物业服务合同。
条件履责分支核对
-/
def check_3a4804a65aff_40 : Rule := ⟨"在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人的", .caseFact, "", .duty, "参照国家或者自治区制定的前期物业服务合同示范文本签订前期物业服务合同"⟩
theorem rule_3a4804a65aff_40 (e : Evidence) :
    favorable (review check_3a4804a65aff_40 e) ↔ supported check_3a4804a65aff_40 e :=
  review_iff check_3a4804a65aff_40 e
example : tests check_3a4804a65aff_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三十条（节选）　因公路、铁路、城市道路、城市轨道交通、桥梁、隧道、农田水利工程等建设，确需搬迁电信设施的，应当事先征得电信设施产权人的同意。
条件履责分支核对
-/
def check_4ec95f7c3ceb_30 : Rule := ⟨"因公路、铁路、城市道路、城市轨道交通、桥梁、隧道、农田水利工程等建设，确需搬迁电信设施的", .caseFact, "", .duty, "事先征得电信设施产权人的同意"⟩
theorem rule_4ec95f7c3ceb_30 (e : Evidence) :
    favorable (review check_4ec95f7c3ceb_30 e) ↔ supported check_4ec95f7c3ceb_30 e :=
  review_iff check_4ec95f7c3ceb_30 e
example : tests check_4ec95f7c3ceb_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十九条（节选）　电动自行车所有人自愿重新登记的，应当依照本条例规定登记并取得新号牌。
条件履责分支核对
-/
def check_9139632c2e46_19 : Rule := ⟨"电动自行车所有人自愿重新登记的", .caseFact, "", .duty, "依照本条例规定登记并取得新号牌"⟩
theorem rule_9139632c2e46_19 (e : Evidence) :
    favorable (review check_9139632c2e46_19 e) ↔ supported check_9139632c2e46_19 e :=
  review_iff check_9139632c2e46_19 e
example : tests check_9139632c2e46_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第七条（节选）　中华人民共和国公民，承认中国红十字会章程并缴纳会费的，可以自愿参加红十字会，成为红十字会的个人会员。
条件授权分支核对
-/
def check_6d56e5c5938b_7 : Rule := ⟨"中华人民共和国公民，承认中国红十字会章程并缴纳会费的", .caseFact, "", .permission, "自愿参加红十字会，成为红十字会的个人会员"⟩
theorem rule_6d56e5c5938b_7 (e : Evidence) :
    favorable (review check_6d56e5c5938b_7 e) ↔ supported check_6d56e5c5938b_7 e :=
  review_iff check_6d56e5c5938b_7 e
example : tests check_6d56e5c5938b_7 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十二条（节选）　统计检查员执行任务时，应当出示《统计检查证》，《统计检查证》由自治区统计局核发。
当时履责分支核对
-/
def check_1ff5b670963e_12 : Rule := ⟨"统计检查员执行任务时", .atEvent, "", .duty, "出示《统计检查证》，《统计检查证》由自治区统计局核发"⟩
theorem rule_1ff5b670963e_12 (e : Evidence) :
    favorable (review check_1ff5b670963e_12 e) ↔ supported check_1ff5b670963e_12 e :=
  review_iff check_1ff5b670963e_12 e
example : tests check_1ff5b670963e_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第十四条（节选）　对较长时间未探望老年人的，养老机构应当督促其进行探望，或者通知其所在用人单位、嘎查村民委员会或者居民委员会督促其进行探望。
条件履责分支核对
-/
def check_bbafc62abd6b_14 : Rule := ⟨"对较长时间未探望老年人的", .caseFact, "养老机构", .duty, "督促其进行探望，或者通知其所在用人单位、嘎查村民委员会或者居民委员会督促其进行探望"⟩
theorem rule_bbafc62abd6b_14 (e : Evidence) :
    favorable (review check_bbafc62abd6b_14 e) ↔ supported check_bbafc62abd6b_14 e :=
  review_iff check_bbafc62abd6b_14 e
example : tests check_bbafc62abd6b_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十九条（节选）　工业、农业、畜牧业、林业、能源、交通运输、旅游、自然资源开发等规划，重大产业、项目布局以及各类开发区、新区规划，涉及水资源开发利用的，应当按照国家和自治区有关规定进行规划水资源论证，并在论证过程中开展节水评价。
条件履责分支核对
-/
def check_ca4ab8dafed7_19 : Rule := ⟨"工业、农业、畜牧业、林业、能源、交通运输、旅游、自然资源开发等规划，重大产业、项目布局以及各类开发区、新区规划，涉及水资源开发利用的", .caseFact, "", .duty, "按照国家和自治区有关规定进行规划水资源论证，并在论证过程中开展节水评价"⟩
theorem rule_ca4ab8dafed7_19 (e : Evidence) :
    favorable (review check_ca4ab8dafed7_19 e) ↔ supported check_ca4ab8dafed7_19 e :=
  review_iff check_ca4ab8dafed7_19 e
example : tests check_ca4ab8dafed7_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十八条（节选）　对地震观测环境保护范围内的建设工程项目，城乡规划主管部门在依法核发选址意见书或者建设用地规划许可证、乡村建设规划许可证时，应当征求同级地震工作主管部门或者机构的意见。
当时履责分支核对
-/
def check_92768b507d8b_18 : Rule := ⟨"对地震观测环境保护范围内的建设工程项目，城乡规划主管部门在依法核发选址意见书或者建设用地规划许可证、乡村建设规划许可证时", .atEvent, "", .duty, "征求同级地震工作主管部门或者机构的意见"⟩
theorem rule_92768b507d8b_18 (e : Evidence) :
    favorable (review check_92768b507d8b_18 e) ↔ supported check_92768b507d8b_18 e :=
  review_iff check_92768b507d8b_18 e
example : tests check_92768b507d8b_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第三十八条（节选）　地震灾害发生后，地震灾害发生地旗县级以上人民政府应当按照国家和自治区规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作。
事后履责分支核对
-/
def check_92768b507d8b_38 : Rule := ⟨"地震灾害发生后", .after, "地震灾害发生地旗县级以上人民政府", .duty, "按照国家和自治区规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作"⟩
theorem rule_92768b507d8b_38 (e : Evidence) :
    favorable (review check_92768b507d8b_38 e) ↔ supported check_92768b507d8b_38 e :=
  review_iff check_92768b507d8b_38 e
example : tests check_92768b507d8b_38 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第十二条（节选）　相同的非物质文化遗产代表性项目，其形式和内涵在两个以上地区均保持完整的，可以同时列入上一级代表性项目名录。
条件授权分支核对
-/
def check_6aff1fe5dfaf_12 : Rule := ⟨"相同的非物质文化遗产代表性项目，其形式和内涵在两个以上地区均保持完整的", .caseFact, "", .permission, "同时列入上一级代表性项目名录"⟩
theorem rule_6aff1fe5dfaf_12 (e : Evidence) :
    favorable (review check_6aff1fe5dfaf_12 e) ↔ supported check_6aff1fe5dfaf_12 e :=
  review_iff check_6aff1fe5dfaf_12 e
example : tests check_6aff1fe5dfaf_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十六条（节选）　非国有不可移动革命文物有损毁危险，保护管理责任人不具备保护修缮能力的，所在地旗县级以上人民政府应当给予资金和技术支持，或者通过购买、置换、租赁、代管等方式予以保护。
条件履责分支核对
-/
def check_2076cf565ee9_26 : Rule := ⟨"非国有不可移动革命文物有损毁危险，保护管理责任人不具备保护修缮能力的", .caseFact, "所在地旗县级以上人民政府", .duty, "给予资金和技术支持，或者通过购买、置换、租赁、代管等方式予以保护"⟩
theorem rule_2076cf565ee9_26 (e : Evidence) :
    favorable (review check_2076cf565ee9_26 e) ↔ supported check_2076cf565ee9_26 e :=
  review_iff check_2076cf565ee9_26 e
example : tests check_2076cf565ee9_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第十五条（节选）　旗县级以上人民政府财政部门在预算编制过程中，应当加强与本级人民代表大会财政经济委员会或者常务委员会预算工作机构的沟通，就预算编制的指导思想、基本原则、收支政策、重点支出安排等听取意见，及时通报预算编制工作进展情况。
期间履责分支核对
-/
def check_2d1d29bf5950_15 : Rule := ⟨"旗县级以上人民政府财政部门在预算编制过程中", .during, "", .duty, "加强与本级人民代表大会财政经济委员会或者常务委员会预算工作机构的沟通，就预算编制的指导思想、基本原则、收支政策、重点支出安排等听取意见，及时通报预算编制工作进展情况"⟩
theorem rule_2d1d29bf5950_15 (e : Evidence) :
    favorable (review check_2d1d29bf5950_15 e) ↔ supported check_2d1d29bf5950_15 e :=
  review_iff check_2d1d29bf5950_15 e
example : tests check_2d1d29bf5950_15 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十九条（节选）　旗县级以上人民政府在预算执行中，确定需要制定出台新的支出政策的，应当事先征求本级人民代表大会常务委员会的意见。
条件履责分支核对
-/
def check_2d1d29bf5950_29 : Rule := ⟨"旗县级以上人民政府在预算执行中，确定需要制定出台新的支出政策的", .caseFact, "", .duty, "事先征求本级人民代表大会常务委员会的意见"⟩
theorem rule_2d1d29bf5950_29 (e : Evidence) :
    favorable (review check_2d1d29bf5950_29 e) ↔ supported check_2d1d29bf5950_29 e :=
  review_iff check_2d1d29bf5950_29 e
example : tests check_2d1d29bf5950_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十条（节选）　旗县级以上人民政府在预算执行中，使用债券资金或者采取政府与社会资本合作方式安排的重大投资项目，在项目实施前，应当提请本级人民代表大会常务委员会审查批准。
事前履责分支核对
-/
def check_2d1d29bf5950_30 : Rule := ⟨"旗县级以上人民政府在预算执行中，使用债券资金或者采取政府与社会资本合作方式安排的重大投资项目，在项目实施前", .before, "", .duty, "提请本级人民代表大会常务委员会审查批准"⟩
theorem rule_2d1d29bf5950_30 (e : Evidence) :
    favorable (review check_2d1d29bf5950_30 e) ↔ supported check_2d1d29bf5950_30 e :=
  review_iff check_2d1d29bf5950_30 e
example : tests check_2d1d29bf5950_30 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十二条（节选）　供电企业违反本条例第十三条、第十四条规定中断供电或者未按时恢复供电，给电力用户造成损失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_e2c2f9f0e4c1_22 : Rule := ⟨"供电企业违反本条例第十三条、第十四条规定中断供电或者未按时恢复供电，给电力用户造成损失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_e2c2f9f0e4c1_22 (e : Evidence) :
    favorable (review check_e2c2f9f0e4c1_22 e) ↔ supported check_e2c2f9f0e4c1_22 e :=
  review_iff check_e2c2f9f0e4c1_22 e
example : tests check_e2c2f9f0e4c1_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第十三条（节选）　因划定或者调整饮用水水源保护区，对饮用水水源保护区内的公民、法人或者其他组织的合法权益造成损害的，有关盟行政公署、设区的市人民政府、旗县级人民政府应当依法予以补偿。
条件履责分支核对
-/
def check_c8d78feeb680_13 : Rule := ⟨"因划定或者调整饮用水水源保护区，对饮用水水源保护区内的公民、法人或者其他组织的合法权益造成损害的", .caseFact, "有关盟行政公署、设区的市人民政府、旗县级人民政府", .duty, "依法予以补偿"⟩
theorem rule_c8d78feeb680_13 (e : Evidence) :
    favorable (review check_c8d78feeb680_13 e) ↔ supported check_c8d78feeb680_13 e :=
  review_iff check_c8d78feeb680_13 e
example : tests check_c8d78feeb680_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
