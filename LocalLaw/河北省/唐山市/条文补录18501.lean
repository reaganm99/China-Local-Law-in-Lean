import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第三十四条（节选）　驾驶员发现乘客有前款第一项至第四项规定情形的，应当及时报告公安机关。
按条内指引核对完整前件与应办分支
-/
def check_339beb2e424b_34 : Rule :=
  ⟨"驾驶员发现乘客有前款第一项至第四项规定情形的", "应当及时报告公安机关", .duty⟩
theorem rule_339beb2e424b_34 (e : Evidence) :
    applyRule check_339beb2e424b_34 e = result check_339beb2e424b_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_339beb2e424b_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_339beb2e424b_34.response = .yes :=
  triggered_iff check_339beb2e424b_34 e
example : tests check_339beb2e424b_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第二十二条（节选）　当事人对依法作出的具体行政行为不服的，可依照《中华人民共和国行政诉讼法》和《中华人民共和国行政复议法》的规定，申请复议或者提起诉讼，逾期不申请复议、不起诉、又不履行处罚决定的，由作出具体行政行为的部门申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_c63d367dcba8_22 : Rule :=
  ⟨"当事人对依法作出的具体行政行为不服的，可依照《中华人民共和国行政诉讼法》和《中华人民共和国行政复议法》的规定，申请复议或者提起诉讼，逾期不申请复议、不起诉、又不履行处罚决定的", "由作出具体行政行为的部门申请人民法院强制执行", .assignment⟩
theorem rule_c63d367dcba8_22 (e : Evidence) :
    applyRule check_c63d367dcba8_22 e = result check_c63d367dcba8_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c63d367dcba8_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c63d367dcba8_22.response = .yes :=
  triggered_iff check_c63d367dcba8_22 e
example : tests check_c63d367dcba8_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十四条（节选）　有下列情形之一的，由市、县（市、区）人民政府、档案行政管理部门以及有关主管部门给予表彰和奖励。
按条内指引核对完整前件与指定办理分支
-/
def check_1ee9238dac74_24 : Rule :=
  ⟨"有下列情形之一的", "由市、县（市、区）人民政府、档案行政管理部门以及有关主管部门给予表彰和奖励", .assignment⟩
theorem rule_1ee9238dac74_24 (e : Evidence) :
    applyRule check_1ee9238dac74_24 e = result check_1ee9238dac74_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ee9238dac74_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ee9238dac74_24.response = .yes :=
  triggered_iff check_1ee9238dac74_24 e
example : tests check_1ee9238dac74_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第八十二条（节选）　违反本条例规定，不执行政府指导价、政府定价以及法定的价格干预措施、紧急措施的，超过规定标准收费、乱收费的，物业服务企业只收费不服务或者所收取费用与提供的服务质价不符的，由物业所在地县级市场监督管理部门按照《中华人民共和国价格法》、《价格违法行为行政处罚规定》、《河北省价格监督检查条例》等有关法律、法规的规定予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_25c00395baee_82 : Rule :=
  ⟨"违反本条例规定，不执行政府指导价、政府定价以及法定的价格干预措施、紧急措施的，超过规定标准收费、乱收费的，物业服务企业只收费不服务或者所收取费用与提供的服务质价不符的", "由物业所在地县级市场监督管理部门按照《中华人民共和国价格法》、《价格违法行为行政处罚规定》、《河北省价格监督检查条例》等有关法律、法规的规定予以处罚", .assignment⟩
theorem rule_25c00395baee_82 (e : Evidence) :
    applyRule check_25c00395baee_82 e = result check_25c00395baee_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25c00395baee_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25c00395baee_82.response = .yes :=
  triggered_iff check_25c00395baee_82 e
example : tests check_25c00395baee_82 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
