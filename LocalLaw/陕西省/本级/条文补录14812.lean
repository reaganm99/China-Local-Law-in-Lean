import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十六条（节选）　区域性城镇体系规划、城乡一体化建设规划确需修改的，按照本条例规定的审批程序重新报批。
完整前件与适用依据分支
-/
def check_ec7ce2025d74_26 : Rule :=
  ⟨"区域性城镇体系规划、城乡一体化建设规划确需修改的", "按照本条例规定的审批程序重新报批", .referral⟩
theorem rule_ec7ce2025d74_26 (e : Evidence) :
    applyRule check_ec7ce2025d74_26 e = result check_ec7ce2025d74_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ec7ce2025d74_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ec7ce2025d74_26.response = .yes :=
  triggered_iff check_ec7ce2025d74_26 e
example : tests check_ec7ce2025d74_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二十一条（节选）　城市道路两侧的建筑物进行门面改建、装修的，应当符合城市容貌标准。
完整前件与应办分支
-/
def check_2e08932e9c88_21 : Rule :=
  ⟨"城市道路两侧的建筑物进行门面改建、装修的", "应当符合城市容貌标准", .duty⟩
theorem rule_2e08932e9c88_21 (e : Evidence) :
    applyRule check_2e08932e9c88_21 e = result check_2e08932e9c88_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e08932e9c88_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e08932e9c88_21.response = .yes :=
  triggered_iff check_2e08932e9c88_21 e
example : tests check_2e08932e9c88_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二十九条（节选）　建筑物、构筑物、广告设施以及城市道路、广场、绿地等设置夜景照明设施的，应当符合夜景照明规划。
完整前件与应办分支
-/
def check_2e08932e9c88_29 : Rule :=
  ⟨"建筑物、构筑物、广告设施以及城市道路、广场、绿地等设置夜景照明设施的", "应当符合夜景照明规划", .duty⟩
theorem rule_2e08932e9c88_29 (e : Evidence) :
    applyRule check_2e08932e9c88_29 e = result check_2e08932e9c88_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e08932e9c88_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e08932e9c88_29.response = .yes :=
  triggered_iff check_2e08932e9c88_29 e
example : tests check_2e08932e9c88_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十六条（节选）　具有限制民事行为能力的未成年人申请注册志愿者的，应当经其监护人同意。
完整前件与应办分支
-/
def check_9a8640773da2_16 : Rule :=
  ⟨"具有限制民事行为能力的未成年人申请注册志愿者的", "应当经其监护人同意", .duty⟩
theorem rule_9a8640773da2_16 (e : Evidence) :
    applyRule check_9a8640773da2_16 e = result check_9a8640773da2_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a8640773da2_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a8640773da2_16.response = .yes :=
  triggered_iff check_9a8640773da2_16 e
example : tests check_9a8640773da2_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八十八条（节选）　当事人对有关行政部门的行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_115f71d614de_88 : Rule :=
  ⟨"当事人对有关行政部门的行政行为不服的", "可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_115f71d614de_88 (e : Evidence) :
    applyRule check_115f71d614de_88 e = result check_115f71d614de_88.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_115f71d614de_88.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_115f71d614de_88.response = .yes :=
  triggered_iff check_115f71d614de_88 e
example : tests check_115f71d614de_88 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十二条（节选）　申请人就同一事项向两个以上有管辖权的法律援助机构提出法律援助申请的，由最先收到申请的法律援助机构受理。
完整前件与指定办理分支
-/
def check_2567c2f6331b_22 : Rule :=
  ⟨"申请人就同一事项向两个以上有管辖权的法律援助机构提出法律援助申请的", "由最先收到申请的法律援助机构受理", .assignment⟩
theorem rule_2567c2f6331b_22 (e : Evidence) :
    applyRule check_2567c2f6331b_22 e = result check_2567c2f6331b_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2567c2f6331b_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2567c2f6331b_22.response = .yes :=
  triggered_iff check_2567c2f6331b_22 e
example : tests check_2567c2f6331b_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十四条（节选）　申请人填写申请表确有困难的，由法律援助机构工作人员或者转交申请的机关、单位工作人员代为填写，申请人确认无误后签名或者按指印。
完整前件与指定办理分支
-/
def check_2567c2f6331b_24 : Rule :=
  ⟨"申请人填写申请表确有困难的", "由法律援助机构工作人员或者转交申请的机关、单位工作人员代为填写，申请人确认无误后签名或者按指印", .assignment⟩
theorem rule_2567c2f6331b_24 (e : Evidence) :
    applyRule check_2567c2f6331b_24 e = result check_2567c2f6331b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2567c2f6331b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2567c2f6331b_24.response = .yes :=
  triggered_iff check_2567c2f6331b_24 e
example : tests check_2567c2f6331b_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
