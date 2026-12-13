import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十二条（节选）　市、东海县人民政府应当支持水晶产品储备基础设施建设，利用大宗商品物流、快递物流等平台资源，打造水晶产品仓储和物流体系，建设区域性水晶产品流通基地。
适用语境与履行义务
-/
def check_8bf48785989b_42 : Rule :=
  ⟨"市、东海县人民政府", "市、东海县人民政府", "", "支持水晶产品储备基础设施建设，利用大宗商品物流、快递物流等平台资源，打造水晶产品仓储和物流体系，建设区域性水晶产品流通基地", .duty⟩
theorem rule_8bf48785989b_42 (e : Evidence) :
    review check_8bf48785989b_42 e = outcome check_8bf48785989b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bf48785989b_42.context = .yes ∧ e.party check_8bf48785989b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bf48785989b_42.action = .yes ∧ qualification check_8bf48785989b_42 e = .yes :=
  review_iff check_8bf48785989b_42 e
example : tests check_8bf48785989b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，保障在法治轨道上全面推进中国式现代化连云港新实践。
适用语境与履行义务
-/
def check_f3d48d5c2350_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，保障在法治轨道上全面推进中国式现代化连云港新实践", .duty⟩
theorem rule_f3d48d5c2350_3 (e : Evidence) :
    review check_f3d48d5c2350_3 e = outcome check_f3d48d5c2350_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3d48d5c2350_3.context = .yes ∧ e.party check_f3d48d5c2350_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3d48d5c2350_3.action = .yes ∧ qualification check_f3d48d5c2350_3 e = .yes :=
  review_iff check_f3d48d5c2350_3 e
example : tests check_f3d48d5c2350_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三条（节选）　本市旅游发展应当坚持创新、协调、绿色、开放、共享的理念，发挥海洋、山体、湿地等自然资源和生态环境优势，突出西游文化、山海文化、水晶文化、淮盐文化等地域文化特色，建设“一带一路”国际旅游门户和山海相拥的知名旅游城市。
适用语境与履行义务
-/
def check_1f5b34e1be37_3 : Rule :=
  ⟨"本市旅游发展", "本市旅游发展", "", "坚持创新、协调、绿色、开放、共享的理念，发挥海洋、山体、湿地等自然资源和生态环境优势，突出西游文化、山海文化、水晶文化、淮盐文化等地域文化特色，建设“一带一路”国际旅游门户和山海相拥的知名旅游城市", .duty⟩
theorem rule_1f5b34e1be37_3 (e : Evidence) :
    review check_1f5b34e1be37_3 e = outcome check_1f5b34e1be37_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f5b34e1be37_3.context = .yes ∧ e.party check_1f5b34e1be37_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f5b34e1be37_3.action = .yes ∧ qualification check_1f5b34e1be37_3 e = .yes :=
  review_iff check_1f5b34e1be37_3 e
example : tests check_1f5b34e1be37_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第四十条（节选）　根据不同的建设目的和功能定位，海洋牧场可以分为公益性海洋牧场和经营性海洋牧场。
适用语境与选择办理
-/
def check_a6b684cc7f61_40 : Rule :=
  ⟨"根据不同的建设目的和功能定位", "海洋牧场", "", "分为公益性海洋牧场和经营性海洋牧场", .choice⟩
theorem rule_a6b684cc7f61_40 (e : Evidence) :
    review check_a6b684cc7f61_40 e = outcome check_a6b684cc7f61_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6b684cc7f61_40.context = .yes ∧ e.party check_a6b684cc7f61_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6b684cc7f61_40.action = .yes ∧ qualification check_a6b684cc7f61_40 e = .yes :=
  review_iff check_a6b684cc7f61_40 e
example : tests check_a6b684cc7f61_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第六条（节选）　市、县（区）人民政府应当成立滨海湿地保护委员会，负责协调、决定滨海湿地保护工作中的重大问题和重要事项。
适用语境与履行义务
-/
def check_d34e704fd617_6 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "成立滨海湿地保护委员会，负责协调、决定滨海湿地保护工作中的重大问题和重要事项", .duty⟩
theorem rule_d34e704fd617_6 (e : Evidence) :
    review check_d34e704fd617_6 e = outcome check_d34e704fd617_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d34e704fd617_6.context = .yes ∧ e.party check_d34e704fd617_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d34e704fd617_6.action = .yes ∧ qualification check_d34e704fd617_6 e = .yes :=
  review_iff check_d34e704fd617_6 e
example : tests check_d34e704fd617_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十二条（节选）　市、县（区）人民政府根据需要组织志愿献血者预备队，建立流动血库，公民可以自愿报名参加。
限定方式与选择办理
-/
def check_2a7c3c549887_12 : Rule :=
  ⟨"市、县（区）人民政府根据需要组织志愿献血者预备队，建立流动血库", "公民", "自愿", "报名参加", .choice⟩
theorem rule_2a7c3c549887_12 (e : Evidence) :
    review check_2a7c3c549887_12 e = outcome check_2a7c3c549887_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a7c3c549887_12.context = .yes ∧ e.party check_2a7c3c549887_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a7c3c549887_12.action = .yes ∧ qualification check_2a7c3c549887_12 e = .yes :=
  review_iff check_2a7c3c549887_12 e
example : tests check_2a7c3c549887_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十八条（节选）　血站应当按照注册登记的地址、项目、内容、范围，开展采供血业务。
适用语境与履行义务
-/
def check_2a7c3c549887_18 : Rule :=
  ⟨"血站", "血站", "", "按照注册登记的地址、项目、内容、范围，开展采供血业务", .duty⟩
theorem rule_2a7c3c549887_18 (e : Evidence) :
    review check_2a7c3c549887_18 e = outcome check_2a7c3c549887_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a7c3c549887_18.context = .yes ∧ e.party check_2a7c3c549887_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a7c3c549887_18.action = .yes ∧ qualification check_2a7c3c549887_18 e = .yes :=
  review_iff check_2a7c3c549887_18 e
example : tests check_2a7c3c549887_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第二十四条（节选）　血站应当将献血者相关信息录入献血工作信息平台，作为献血者及其亲属用血时核销相关费用的依据。
适用语境与履行义务
-/
def check_2a7c3c549887_24 : Rule :=
  ⟨"血站", "血站", "", "将献血者相关信息录入献血工作信息平台，作为献血者及其亲属用血时核销相关费用的依据", .duty⟩
theorem rule_2a7c3c549887_24 (e : Evidence) :
    review check_2a7c3c549887_24 e = outcome check_2a7c3c549887_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a7c3c549887_24.context = .yes ∧ e.party check_2a7c3c549887_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a7c3c549887_24.action = .yes ∧ qualification check_2a7c3c549887_24 e = .yes :=
  review_iff check_2a7c3c549887_24 e
example : tests check_2a7c3c549887_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十二条（节选）　机关、团体、企业事业单位等应当发挥生活垃圾源头减量示范作用，优先采购可循环利用和资源化利用的办公用品，实行绿色办公，减少使用一次性办公用品。
适用语境与履行义务
-/
def check_27144837d422_32 : Rule :=
  ⟨"机关、团体、企业事业单位等", "机关、团体、企业事业单位等", "", "发挥生活垃圾源头减量示范作用，优先采购可循环利用和资源化利用的办公用品，实行绿色办公，减少使用一次性办公用品", .duty⟩
theorem rule_27144837d422_32 (e : Evidence) :
    review check_27144837d422_32 e = outcome check_27144837d422_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_27144837d422_32.context = .yes ∧ e.party check_27144837d422_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27144837d422_32.action = .yes ∧ qualification check_27144837d422_32 e = .yes :=
  review_iff check_27144837d422_32 e
example : tests check_27144837d422_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十五条（节选）　餐饮服务提供者应当在餐饮服务场所设置节俭消费标识，提示消费者合理消费，适量点餐。
适用语境与履行义务
-/
def check_27144837d422_35 : Rule :=
  ⟨"餐饮服务提供者", "餐饮服务提供者", "", "在餐饮服务场所设置节俭消费标识，提示消费者合理消费，适量点餐", .duty⟩
theorem rule_27144837d422_35 (e : Evidence) :
    review check_27144837d422_35 e = outcome check_27144837d422_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_27144837d422_35.context = .yes ∧ e.party check_27144837d422_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27144837d422_35.action = .yes ∧ qualification check_27144837d422_35 e = .yes :=
  review_iff check_27144837d422_35 e
example : tests check_27144837d422_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
