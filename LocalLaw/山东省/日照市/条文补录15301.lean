import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第七条（节选）　热线应当与110报警服务台等紧急服务热线高效对接联动，健全完善双向互转、应急联动、会商交流等工作机制，推动平台数据共享互通；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cec47f9997d_7 : Rule :=
  ⟨"热线", "本分句依上下文确定的适用主体", "", "与110报警服务台等紧急服务热线高效对接联动，健全完善双向互转、应急联动、会商交流等工作机制，推动平台数据共享互通", .duty⟩
theorem rule_7cec47f9997d_7 (e : Evidence) :
    review check_7cec47f9997d_7 e = outcome check_7cec47f9997d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cec47f9997d_7.context = .yes ∧ e.party check_7cec47f9997d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cec47f9997d_7.action = .yes ∧ qualification check_7cec47f9997d_7 e = .yes :=
  review_iff check_7cec47f9997d_7 e
example : tests check_7cec47f9997d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十五条（节选）　监理单位应当对扬尘污染防治设施和措施进行监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0246cfbb068a_35 : Rule :=
  ⟨"监理单位", "监理单位", "", "对扬尘污染防治设施和措施进行监督", .duty⟩
theorem rule_0246cfbb068a_35 (e : Evidence) :
    review check_0246cfbb068a_35 e = outcome check_0246cfbb068a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0246cfbb068a_35.context = .yes ∧ e.party check_0246cfbb068a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0246cfbb068a_35.action = .yes ∧ qualification check_0246cfbb068a_35 e = .yes :=
  review_iff check_0246cfbb068a_35 e
example : tests check_0246cfbb068a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十九条（节选）　城市道路范围内，在不影响行人、车辆通行的情况下，公安机关交通管理部门可以根据交通状况施划道路停车泊位，并设置交通标志，规定停车时间。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59751a7ced43_19 : Rule :=
  ⟨"城市道路范围内，在不影响行人、车辆通行的情况下", "公安机关交通管理部门", "", "根据交通状况施划道路停车泊位，并设置交通标志，规定停车时间", .choice⟩
theorem rule_59751a7ced43_19 (e : Evidence) :
    review check_59751a7ced43_19 e = outcome check_59751a7ced43_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_19.context = .yes ∧ e.party check_59751a7ced43_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_19.action = .yes ∧ qualification check_59751a7ced43_19 e = .yes :=
  review_iff check_59751a7ced43_19 e
example : tests check_59751a7ced43_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十条（节选）　停车泊位标志、标线的设置应当接受公安机关交通管理部门的指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59751a7ced43_20 : Rule :=
  ⟨"停车泊位标志、标线的设置", "停车泊位标志、标线的设置", "", "接受公安机关交通管理部门的指导", .duty⟩
theorem rule_59751a7ced43_20 (e : Evidence) :
    review check_59751a7ced43_20 e = outcome check_59751a7ced43_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_20.context = .yes ∧ e.party check_59751a7ced43_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_20.action = .yes ∧ qualification check_59751a7ced43_20 e = .yes :=
  review_iff check_59751a7ced43_20 e
example : tests check_59751a7ced43_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十一条（节选）　机动车进入停车场遇有停车位已满无法停放时，停车场经营者或者管理者应当开放内部循环，引导车辆进出，并协助公安机关交通管理部门做好出入口道路停车秩序管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59751a7ced43_41 : Rule :=
  ⟨"机动车进入停车场遇有停车位已满无法停放时，停车场经营者或者管理者", "本分句依上下文确定的适用主体", "", "开放内部循环，引导车辆进出，并协助公安机关交通管理部门做好出入口道路停车秩序管理", .duty⟩
theorem rule_59751a7ced43_41 (e : Evidence) :
    review check_59751a7ced43_41 e = outcome check_59751a7ced43_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_41.context = .yes ∧ e.party check_59751a7ced43_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_41.action = .yes ∧ qualification check_59751a7ced43_41 e = .yes :=
  review_iff check_59751a7ced43_41 e
example : tests check_59751a7ced43_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十一条（节选）　编制海岸带保护与利用规划，应当保持滨海湿地、沙滩、自然岩礁、入海河口、沿海防护林及其他滨海独立生境单元的完整性，严格保护自然岸线，整治修复受损岸线，合理布局涉海产业，拓展公众亲海空间，达到生态效益、社会效益和经济效益的统一。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12cac828da32_11 : Rule :=
  ⟨"编制海岸带保护与利用规划，", "本分句依上下文确定的适用主体", "", "保持滨海湿地、沙滩、自然岩礁、入海河口、沿海防护林及其他滨海独立生境单元的完整性，严格保护自然岸线，整治修复受损岸线，合理布局涉海产业，拓展公众亲海空间，达到生态效益、社会效益和经济效益的统一", .duty⟩
theorem rule_12cac828da32_11 (e : Evidence) :
    review check_12cac828da32_11 e = outcome check_12cac828da32_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_12cac828da32_11.context = .yes ∧ e.party check_12cac828da32_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12cac828da32_11.action = .yes ∧ qualification check_12cac828da32_11 e = .yes :=
  review_iff check_12cac828da32_11 e
example : tests check_12cac828da32_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十五条（节选）　通行和亲近海洋活动，不得在经依法确权的近岸养殖区内从事游泳、捡拾海产品等影响他人合法养殖、经营的行为；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12cac828da32_25 : Rule :=
  ⟨"通行和亲近海洋活动，", "本分句依上下文确定的适用主体", "", "在经依法确权的近岸养殖区内从事游泳、捡拾海产品等影响他人合法养殖、经营的行为", .ban⟩
theorem rule_12cac828da32_25 (e : Evidence) :
    review check_12cac828da32_25 e = outcome check_12cac828da32_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_12cac828da32_25.context = .yes ∧ e.party check_12cac828da32_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12cac828da32_25.action = .yes ∧ qualification check_12cac828da32_25 e = .yes :=
  review_iff check_12cac828da32_25 e
example : tests check_12cac828da32_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十七条（节选）　沿海防护林营造、补植应当以防风固沙林和防护性景观林为主，选用适宜沿海造林的树种，保护原生植被，形成多树种多树龄混交、乔灌草立体配置、绿化美化彩化香化相结合、生态效益良好的防护林体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12cac828da32_27 : Rule :=
  ⟨"沿海防护林营造、补植", "本分句依上下文确定的适用主体", "", "以防风固沙林和防护性景观林为主，选用适宜沿海造林的树种，保护原生植被，形成多树种多树龄混交、乔灌草立体配置、绿化美化彩化香化相结合、生态效益良好的防护林体系", .duty⟩
theorem rule_12cac828da32_27 (e : Evidence) :
    review check_12cac828da32_27 e = outcome check_12cac828da32_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_12cac828da32_27.context = .yes ∧ e.party check_12cac828da32_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12cac828da32_27.action = .yes ∧ qualification check_12cac828da32_27 e = .yes :=
  review_iff check_12cac828da32_27 e
example : tests check_12cac828da32_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十二条（节选）　市、区人民政府应当加强海岸带环境保护工作的统筹协调，按照海岸带生态环境承载力和主要污染物排海总量控制指标，逐步削减入海污染负荷，控制陆源污染排放量，严格限制海岸带内污染排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12cac828da32_32 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "加强海岸带环境保护工作的统筹协调，按照海岸带生态环境承载力和主要污染物排海总量控制指标，逐步削减入海污染负荷，控制陆源污染排放量，严格限制海岸带内污染排放", .duty⟩
theorem rule_12cac828da32_32 (e : Evidence) :
    review check_12cac828da32_32 e = outcome check_12cac828da32_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_12cac828da32_32.context = .yes ∧ e.party check_12cac828da32_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12cac828da32_32.action = .yes ∧ qualification check_12cac828da32_32 e = .yes :=
  review_iff check_12cac828da32_32 e
example : tests check_12cac828da32_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十六条（节选）　沿海农田、林地等施用化肥、农药、植物生长调节剂等，应当严格执行国家安全规定和标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12cac828da32_36 : Rule :=
  ⟨"沿海农田、林地等施用化肥、农药、植物生长调节剂等，", "本分句依上下文确定的适用主体", "", "严格执行国家安全规定和标准", .duty⟩
theorem rule_12cac828da32_36 (e : Evidence) :
    review check_12cac828da32_36 e = outcome check_12cac828da32_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_12cac828da32_36.context = .yes ∧ e.party check_12cac828da32_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12cac828da32_36.action = .yes ∧ qualification check_12cac828da32_36 e = .yes :=
  review_iff check_12cac828da32_36 e
example : tests check_12cac828da32_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十一条（节选）　建设海洋牧场，应当根据功能定位，合理设计人工鱼礁及海藻（草）场建设、底播增殖、水生生物资源增殖放流、休闲渔业开发等配置模式，科学确定建设规模和内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8be92b1744b7_11 : Rule :=
  ⟨"建设海洋牧场，", "本分句依上下文确定的适用主体", "", "根据功能定位，合理设计人工鱼礁及海藻（草）场建设、底播增殖、水生生物资源增殖放流、休闲渔业开发等配置模式，科学确定建设规模和内容", .duty⟩
theorem rule_8be92b1744b7_11 (e : Evidence) :
    review check_8be92b1744b7_11 e = outcome check_8be92b1744b7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8be92b1744b7_11.context = .yes ∧ e.party check_8be92b1744b7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8be92b1744b7_11.action = .yes ∧ qualification check_8be92b1744b7_11 e = .yes :=
  review_iff check_8be92b1744b7_11 e
example : tests check_8be92b1744b7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十六条（节选）　渔港、码头、船舶修造厂等用海单位应当防止污染物、废弃物进入海域，并清除本单位用海范围内的生活垃圾和废弃物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fb9812f3fb9_26 : Rule :=
  ⟨"渔港、码头、船舶修造厂等用海单位", "渔港、码头、船舶修造厂等用海单位", "", "防止污染物、废弃物进入海域，并清除本单位用海范围内的生活垃圾和废弃物", .duty⟩
theorem rule_1fb9812f3fb9_26 (e : Evidence) :
    review check_1fb9812f3fb9_26 e = outcome check_1fb9812f3fb9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fb9812f3fb9_26.context = .yes ∧ e.party check_1fb9812f3fb9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fb9812f3fb9_26.action = .yes ∧ qualification check_1fb9812f3fb9_26 e = .yes :=
  review_iff check_1fb9812f3fb9_26 e
example : tests check_1fb9812f3fb9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
