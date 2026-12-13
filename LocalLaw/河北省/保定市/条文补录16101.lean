import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第四十三条（节选）　违反本条例规定，开发建设单位未按时移交配套建设的中小学校、幼儿园及相关资料的，由教育行政部门做出限期移交决定；
分句明示条件·完整前件与指定办理分支
-/
def check_8fee1b776d0f_43 : Rule :=
  ⟨"违反本条例规定，开发建设单位未按时移交配套建设的中小学校、幼儿园及相关资料的", "由教育行政部门做出限期移交决定", .assignment⟩
theorem rule_8fee1b776d0f_43 (e : Evidence) :
    applyRule check_8fee1b776d0f_43 e = result check_8fee1b776d0f_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fee1b776d0f_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fee1b776d0f_43.response = .yes :=
  triggered_iff check_8fee1b776d0f_43 e
example : tests check_8fee1b776d0f_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第五十八条（节选）　乡镇人民政府、街道办事处承接市容环卫管理有关行政处罚权的，按照国家和省有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_85481e54e05b_58 : Rule :=
  ⟨"乡镇人民政府、街道办事处承接市容环卫管理有关行政处罚权的", "按照国家和省有关规定执行", .referral⟩
theorem rule_85481e54e05b_58 (e : Evidence) :
    applyRule check_85481e54e05b_58 e = result check_85481e54e05b_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85481e54e05b_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85481e54e05b_58.response = .yes :=
  triggered_iff check_85481e54e05b_58 e
example : tests check_85481e54e05b_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第四十七条（节选）　本条例未设定法律责任的，依照《中华人民共和国生态环境法典》及有关法律、法规的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_a1c784951de7_47 : Rule :=
  ⟨"本条例未设定法律责任的", "依照《中华人民共和国生态环境法典》及有关法律、法规的规定予以处罚", .referral⟩
theorem rule_a1c784951de7_47 (e : Evidence) :
    applyRule check_a1c784951de7_47 e = result check_a1c784951de7_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1c784951de7_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1c784951de7_47.response = .yes :=
  triggered_iff check_a1c784951de7_47 e
example : tests check_a1c784951de7_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第三十八条（节选）　经营快递业务的企业发现寄件人交寄禁止寄递物品的，应当拒绝收寄；
分句明示条件·完整前件与应办分支
-/
def check_21a3c99fbc5d_38 : Rule :=
  ⟨"经营快递业务的企业发现寄件人交寄禁止寄递物品的", "应当拒绝收寄", .duty⟩
theorem rule_21a3c99fbc5d_38 (e : Evidence) :
    applyRule check_21a3c99fbc5d_38 e = result check_21a3c99fbc5d_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21a3c99fbc5d_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21a3c99fbc5d_38.response = .yes :=
  triggered_iff check_21a3c99fbc5d_38 e
example : tests check_21a3c99fbc5d_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
