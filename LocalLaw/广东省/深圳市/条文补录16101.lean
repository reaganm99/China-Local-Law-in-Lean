import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第十二条（节选）　对代表提出需要保密，或者代表所提建议、批评和意见有可能使代表或者他人受到打击报复的，交办单位和承办单位应当予以保密。
分句明示条件·完整前件与应办分支
-/
def check_abd9cb42a643_12 : Rule :=
  ⟨"对代表提出需要保密，或者代表所提建议、批评和意见有可能使代表或者他人受到打击报复的", "交办单位和承办单位应当予以保密", .duty⟩
theorem rule_abd9cb42a643_12 (e : Evidence) :
    applyRule check_abd9cb42a643_12 e = result check_abd9cb42a643_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abd9cb42a643_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abd9cb42a643_12.response = .yes :=
  triggered_iff check_abd9cb42a643_12 e
example : tests check_abd9cb42a643_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十一条（节选）　不符合条件的申请人、共同申请人以隐瞒或者虚报人口、户籍、年龄、婚姻、收入、财产和住房等状况的方式弄虚作假，或者采取贿赂等不正当手段，申请公共租赁住房或者租房补贴的，由主管部门驳回其申请，处三万元罚款，并自驳回其申请之日起十年内不予受理其住房保障申请。
分句明示条件·完整前件与排除分支
-/
def check_7257f4aa1490_51 : Rule :=
  ⟨"不符合条件的申请人、共同申请人以隐瞒或者虚报人口、户籍、年龄、婚姻、收入、财产和住房等状况的方式弄虚作假，或者采取贿赂等不正当手段，申请公共租赁住房或者租房补贴的", "由主管部门驳回其申请，处三万元罚款，并自驳回其申请之日起十年内不予受理其住房保障申请", .exclusion⟩
theorem rule_7257f4aa1490_51 (e : Evidence) :
    applyRule check_7257f4aa1490_51 e = result check_7257f4aa1490_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7257f4aa1490_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7257f4aa1490_51.response = .yes :=
  triggered_iff check_7257f4aa1490_51 e
example : tests check_7257f4aa1490_51 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十二条（节选）　不符合条件的申请人、共同申请人以隐瞒或者虚报人口、户籍、年龄、婚姻、收入、财产和住房等状况的方式弄虚作假，或者采取贿赂等不正当手段，申请购买保障性住房或者购房补贴的，由主管部门驳回其申请，处十万元罚款，并终身不再受理其购买保障性住房或者购房补贴申请；
分句明示条件·完整前件与排除分支
-/
def check_7257f4aa1490_52 : Rule :=
  ⟨"不符合条件的申请人、共同申请人以隐瞒或者虚报人口、户籍、年龄、婚姻、收入、财产和住房等状况的方式弄虚作假，或者采取贿赂等不正当手段，申请购买保障性住房或者购房补贴的", "由主管部门驳回其申请，处十万元罚款，并终身不再受理其购买保障性住房或者购房补贴申请", .exclusion⟩
theorem rule_7257f4aa1490_52 (e : Evidence) :
    applyRule check_7257f4aa1490_52 e = result check_7257f4aa1490_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7257f4aa1490_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7257f4aa1490_52.response = .yes :=
  triggered_iff check_7257f4aa1490_52 e
example : tests check_7257f4aa1490_52 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
分句明示条件·完整前件与可选分支
-/
def check_34e6d804f432_47 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_34e6d804f432_47 (e : Evidence) :
    applyRule check_34e6d804f432_47 e = result check_34e6d804f432_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34e6d804f432_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34e6d804f432_47.response = .yes :=
  triggered_iff check_34e6d804f432_47 e
example : tests check_34e6d804f432_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十四条（节选）　被举报、投诉的用人单位在人力资源主管部门监督检查工资支付时，拒绝提供本单位工资支付相关资料或者隐瞒事实、出具虚假资料或者隐匿、毁灭相关资料的，由人力资源主管部门视情节轻重，依法予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_6ddc9235b69d_54 : Rule :=
  ⟨"被举报、投诉的用人单位在人力资源主管部门监督检查工资支付时，拒绝提供本单位工资支付相关资料或者隐瞒事实、出具虚假资料或者隐匿、毁灭相关资料的", "由人力资源主管部门视情节轻重，依法予以处罚", .assignment⟩
theorem rule_6ddc9235b69d_54 (e : Evidence) :
    applyRule check_6ddc9235b69d_54 e = result check_6ddc9235b69d_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ddc9235b69d_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ddc9235b69d_54.response = .yes :=
  triggered_iff check_6ddc9235b69d_54 e
example : tests check_6ddc9235b69d_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第五十九条（节选）　政府、国有独资企业和国有控股企业委派的企业负责人，在任期内发生较大以上安全事故，经调查确认承担领导责任的，由其任免单位给予降职或者撤职处分。
分句明示条件·完整前件与指定办理分支
-/
def check_622b7411ad0a_59 : Rule :=
  ⟨"政府、国有独资企业和国有控股企业委派的企业负责人，在任期内发生较大以上安全事故，经调查确认承担领导责任的", "由其任免单位给予降职或者撤职处分", .assignment⟩
theorem rule_622b7411ad0a_59 (e : Evidence) :
    applyRule check_622b7411ad0a_59 e = result check_622b7411ad0a_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_622b7411ad0a_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_622b7411ad0a_59.response = .yes :=
  triggered_iff check_622b7411ad0a_59 e
example : tests check_622b7411ad0a_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第六十三条（节选）　本条例规定罚款处罚的，市行政处罚实施机关应当制定具体处罚办法，与本条例同时施行。
分句明示条件·完整前件与应办分支
-/
def check_622b7411ad0a_63 : Rule :=
  ⟨"本条例规定罚款处罚的", "市行政处罚实施机关应当制定具体处罚办法，与本条例同时施行", .duty⟩
theorem rule_622b7411ad0a_63 (e : Evidence) :
    applyRule check_622b7411ad0a_63 e = result check_622b7411ad0a_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_622b7411ad0a_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_622b7411ad0a_63.response = .yes :=
  triggered_iff check_622b7411ad0a_63 e
example : tests check_622b7411ad0a_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第五条（节选）　工程勘察、设计、施工、监理、检测单位违反安全生产、工程质量管理规定，存在事故隐患，经住房建设部门责令限期整改，逾期拒不整改或者整改不合格的，由市住房建设部门暂扣其资质证书，直至整改合格。
分句明示条件·完整前件与指定办理分支
-/
def check_74ddd4c36ca9_5 : Rule :=
  ⟨"工程勘察、设计、施工、监理、检测单位违反安全生产、工程质量管理规定，存在事故隐患，经住房建设部门责令限期整改，逾期拒不整改或者整改不合格的", "由市住房建设部门暂扣其资质证书，直至整改合格", .assignment⟩
theorem rule_74ddd4c36ca9_5 (e : Evidence) :
    applyRule check_74ddd4c36ca9_5 e = result check_74ddd4c36ca9_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74ddd4c36ca9_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74ddd4c36ca9_5.response = .yes :=
  triggered_iff check_74ddd4c36ca9_5 e
example : tests check_74ddd4c36ca9_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十九条（节选）　本条例规定罚款处罚的，市主管部门应当制定具体处罚办法，与本条例同时施行。
分句明示条件·完整前件与应办分支
-/
def check_520bbccb31f3_39 : Rule :=
  ⟨"本条例规定罚款处罚的", "市主管部门应当制定具体处罚办法，与本条例同时施行", .duty⟩
theorem rule_520bbccb31f3_39 (e : Evidence) :
    applyRule check_520bbccb31f3_39 e = result check_520bbccb31f3_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_520bbccb31f3_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_520bbccb31f3_39.response = .yes :=
  triggered_iff check_520bbccb31f3_39 e
example : tests check_520bbccb31f3_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十五条（节选）　房屋所有人或者使用人拒不申请房屋安全鉴定的，由住房建设部门强制鉴定，鉴定费用由房屋所有人或者使用人承担。
分句明示条件·完整前件与指定办理分支
-/
def check_0fff5969e256_65 : Rule :=
  ⟨"房屋所有人或者使用人拒不申请房屋安全鉴定的", "由住房建设部门强制鉴定，鉴定费用由房屋所有人或者使用人承担", .assignment⟩
theorem rule_0fff5969e256_65 (e : Evidence) :
    applyRule check_0fff5969e256_65 e = result check_0fff5969e256_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fff5969e256_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fff5969e256_65.response = .yes :=
  triggered_iff check_0fff5969e256_65 e
example : tests check_0fff5969e256_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
