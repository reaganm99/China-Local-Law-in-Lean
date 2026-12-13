import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三十二条（节选）　因干扰他人正常生活，间隔不满一年累计处罚三次的，由公安机关协助城市管理行政执法部门没收犬只，注销养犬登记，三年内不予办理养犬登记；
分句明示条件·完整前件与排除分支
-/
def check_d1a1f976935f_32 : Rule :=
  ⟨"因干扰他人正常生活，间隔不满一年累计处罚三次的", "由公安机关协助城市管理行政执法部门没收犬只，注销养犬登记，三年内不予办理养犬登记", .exclusion⟩
theorem rule_d1a1f976935f_32 (e : Evidence) :
    applyRule check_d1a1f976935f_32 e = result check_d1a1f976935f_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d1a1f976935f_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d1a1f976935f_32.response = .yes :=
  triggered_iff check_d1a1f976935f_32 e
example : tests check_d1a1f976935f_32 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三十八条（节选）　阻碍养犬管理执法人员依法履行职务的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_d1a1f976935f_38 : Rule :=
  ⟨"阻碍养犬管理执法人员依法履行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚", .assignment⟩
theorem rule_d1a1f976935f_38 (e : Evidence) :
    applyRule check_d1a1f976935f_38 e = result check_d1a1f976935f_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d1a1f976935f_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d1a1f976935f_38.response = .yes :=
  triggered_iff check_d1a1f976935f_38 e
example : tests check_d1a1f976935f_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二十八条（节选）　新建房屋已实施供热但未交付使用的，由开发建设单位缴纳热费；
分句明示条件·完整前件与指定办理分支
-/
def check_46eb281add11_28 : Rule :=
  ⟨"新建房屋已实施供热但未交付使用的", "由开发建设单位缴纳热费", .assignment⟩
theorem rule_46eb281add11_28 (e : Evidence) :
    applyRule check_46eb281add11_28 e = result check_46eb281add11_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_46eb281add11_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_46eb281add11_28.response = .yes :=
  triggered_iff check_46eb281add11_28 e
example : tests check_46eb281add11_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第四十五条（节选）　热经营企业违反本条例第二十条规定情形之一的，市城市供热主管部门应当责令其改正；
分句明示条件·完整前件与应办分支
-/
def check_46eb281add11_45 : Rule :=
  ⟨"热经营企业违反本条例第二十条规定情形之一的", "市城市供热主管部门应当责令其改正", .duty⟩
theorem rule_46eb281add11_45 (e : Evidence) :
    applyRule check_46eb281add11_45 e = result check_46eb281add11_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_46eb281add11_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_46eb281add11_45.response = .yes :=
  triggered_iff check_46eb281add11_45 e
example : tests check_46eb281add11_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第四十九条（节选）　违反本条例第四十一条规定，热经营企业在定期考核中，存在供热质量不达标，用户投诉量大，对存在问题长期不予解决，严重影响公共利益情形的，由市、区城市供热主管部门责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_46eb281add11_49 : Rule :=
  ⟨"违反本条例第四十一条规定，热经营企业在定期考核中，存在供热质量不达标，用户投诉量大，对存在问题长期不予解决，严重影响公共利益情形的", "由市、区城市供热主管部门责令限期改正", .assignment⟩
theorem rule_46eb281add11_49 (e : Evidence) :
    applyRule check_46eb281add11_49 e = result check_46eb281add11_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_46eb281add11_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_46eb281add11_49.response = .yes :=
  triggered_iff check_46eb281add11_49 e
example : tests check_46eb281add11_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十六条（节选）　网络信息内容服务平台发现法律、行政法规禁止发布或者传输的信息的，应当立即停止传输该信息，依法采取消除等处置措施，防止信息扩散，保存有关记录，并向有关主管部门报告。
分句明示条件·完整前件与应办分支
-/
def check_c0d975ff62b2_16 : Rule :=
  ⟨"网络信息内容服务平台发现法律、行政法规禁止发布或者传输的信息的", "应当立即停止传输该信息，依法采取消除等处置措施，防止信息扩散，保存有关记录，并向有关主管部门报告", .duty⟩
theorem rule_c0d975ff62b2_16 (e : Evidence) :
    applyRule check_c0d975ff62b2_16 e = result check_c0d975ff62b2_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c0d975ff62b2_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c0d975ff62b2_16.response = .yes :=
  triggered_iff check_c0d975ff62b2_16 e
example : tests check_c0d975ff62b2_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
