import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第八条（节选）　在全社会倡导下列文明行为：（一）热爱祖国，维护国家利益与荣誉；（二）崇尚科学，反对封建迷信，自觉抵制邪教；（三）积极参与全民阅读，培养良好的阅读习惯；（四）养成低碳、绿色生活方式，节约资源，使用有利于环境保护的产品；（五）文明用餐，珍惜粮食，适量点餐，合理消费；（六）文明就医，尊重医务人员，遵守医疗机构管理制度，通过合法途径处理医疗纠纷；（七）文明旅游，自觉遵守旅游管理规范，尊重当地民俗习惯、文化传统和宗教信仰，爱护文物古迹和旅游设施；（八）热情好客，礼貌待人，主动为外地客人提供帮助；（九）诚实守信，自觉履行法定和约定义务；（十）尊老爱幼，主动关爱空巢老人、留守儿童、失独家庭、残疾人；（十一）夫妻和睦，相亲相爱，向上向善，形成良好家庭文明新风尚。
连续编号分项核对·列举事项的分项归属
-/
def check_f27d0c44ca15_8 : Rule :=
  ⟨"在全社会倡导下列文明行为：", .candidate, ["热爱祖国，维护国家利益与荣誉", "崇尚科学，反对封建迷信，自觉抵制邪教", "积极参与全民阅读，培养良好的阅读习惯", "养成低碳、绿色生活方式，节约资源，使用有利于环境保护的产品", "文明用餐，珍惜粮食，适量点餐，合理消费", "文明就医，尊重医务人员，遵守医疗机构管理制度，通过合法途径处理医疗纠纷", "文明旅游，自觉遵守旅游管理规范，尊重当地民俗习惯、文化传统和宗教信仰，爱护文物古迹和旅游设施", "热情好客，礼貌待人，主动为外地客人提供帮助", "诚实守信，自觉履行法定和约定义务", "尊老爱幼，主动关爱空巢老人、留守儿童、失独家庭、残疾人", "夫妻和睦，相亲相爱，向上向善，形成良好家庭文明新风尚"]⟩
theorem rule_f27d0c44ca15_8 (e : Evidence) :
    confirmed check_f27d0c44ca15_8 e = true ↔ e.sameCase = true ∧ e.common check_f27d0c44ca15_8.head = .yes ∧
      (∃ s ∈ check_f27d0c44ca15_8.items, matched check_f27d0c44ca15_8 e s = true) ∧
      (requiresAll check_f27d0c44ca15_8.mode = true → ∀ s ∈ check_f27d0c44ca15_8.items, accounted check_f27d0c44ca15_8 e s = true) :=
  confirmed_iff check_f27d0c44ca15_8 e
set_option maxRecDepth 4096 in
example : tests check_f27d0c44ca15_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第九条（节选）　海洋牧场规划应当包括以下内容：（一）规划目标和依据；（二）海域范围和功能区划；（三）生态环境保护措施；（四）人工鱼礁建设的技术要求；（五）水生生物增殖放流物种名录；（六）法律、法规规定的其他内容。
连续编号分项核对·逐项要求的履行记录
-/
def check_a6b684cc7f61_9 : Rule :=
  ⟨"海洋牧场规划应当包括以下内容：", .duty, ["规划目标和依据", "海域范围和功能区划", "生态环境保护措施", "人工鱼礁建设的技术要求", "水生生物增殖放流物种名录", "法律、法规规定的其他内容"]⟩
theorem rule_a6b684cc7f61_9 (e : Evidence) :
    confirmed check_a6b684cc7f61_9 e = true ↔ e.sameCase = true ∧ e.common check_a6b684cc7f61_9.head = .yes ∧
      (∃ s ∈ check_a6b684cc7f61_9.items, matched check_a6b684cc7f61_9 e s = true) ∧
      (requiresAll check_a6b684cc7f61_9.mode = true → ∀ s ∈ check_a6b684cc7f61_9.items, accounted check_a6b684cc7f61_9 e s = true) :=
  confirmed_iff check_a6b684cc7f61_9 e
set_option maxRecDepth 4096 in
example : tests check_a6b684cc7f61_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第六条（节选）　公安机关按照国家和省有关规定依法履行下列消防职责：（一）查处职责范围内涉及消防安全的违法犯罪行为；（二）组织指导公安派出所依法开展日常消防监督检查和消防宣传教育活动；（三）协助维护火灾现场秩序，保护现场，参与火灾事故调查处理；（四）法律、法规、规章规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e341f0e8bb79_6 : Rule :=
  ⟨"公安机关按照国家和省有关规定依法履行下列消防职责：", .role, ["查处职责范围内涉及消防安全的违法犯罪行为", "组织指导公安派出所依法开展日常消防监督检查和消防宣传教育活动", "协助维护火灾现场秩序，保护现场，参与火灾事故调查处理", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_e341f0e8bb79_6 (e : Evidence) :
    confirmed check_e341f0e8bb79_6 e = true ↔ e.sameCase = true ∧ e.common check_e341f0e8bb79_6.head = .yes ∧
      (∃ s ∈ check_e341f0e8bb79_6.items, matched check_e341f0e8bb79_6 e s = true) ∧
      (requiresAll check_e341f0e8bb79_6.mode = true → ∀ s ∈ check_e341f0e8bb79_6.items, accounted check_e341f0e8bb79_6 e s = true) :=
  confirmed_iff check_e341f0e8bb79_6 e
set_option maxRecDepth 4096 in
example : tests check_e341f0e8bb79_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
