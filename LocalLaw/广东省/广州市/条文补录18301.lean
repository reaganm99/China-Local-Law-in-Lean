import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第九条（节选）　火葬地区的医疗单位应建立在本单位死亡人员遗体登记制度，采取措施防止遗体被偷运。
单字义务词与主语或事项与履行记录
-/
def check_32b2fa54186e_9 : Rule :=
  ⟨"火葬地区的医疗单位", .subject, "应建立在本单位死亡人员遗体登记制度，采取措施防止遗体被偷运"⟩
theorem rule_32b2fa54186e_9 (e : Evidence) :
    review check_32b2fa54186e_9 e = .supports ↔ e.scope check_32b2fa54186e_9.lead = .yes ∧
      e.subject check_32b2fa54186e_9.lead = .yes ∧ frameMatches check_32b2fa54186e_9 e = .yes ∧ e.excepted = .no ∧
      found check_32b2fa54186e_9 e true = true ∧ found check_32b2fa54186e_9 e false = false :=
  support_iff check_32b2fa54186e_9 e
example : tests check_32b2fa54186e_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第二十三条（节选）　公安机关或者应急管理部门核查属实后，对举报人应给予奖励。
单字义务词与办理场合与履行记录
-/
def check_f869bbc21598_23 : Rule :=
  ⟨"公安机关或者应急管理部门核查属实后，对举报人", .event, "应给予奖励"⟩
theorem rule_f869bbc21598_23 (e : Evidence) :
    review check_f869bbc21598_23 e = .supports ↔ e.scope check_f869bbc21598_23.lead = .yes ∧
      e.subject check_f869bbc21598_23.lead = .yes ∧ frameMatches check_f869bbc21598_23 e = .yes ∧ e.excepted = .no ∧
      found check_f869bbc21598_23 e true = true ∧ found check_f869bbc21598_23 e false = false :=
  support_iff check_f869bbc21598_23 e
example : tests check_f869bbc21598_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第二十九条（节选）　参保人员缴纳的社会医疗保险费，在个人所得税应纳税所得额中扣除。
单字义务词与主语或事项与履行记录
-/
def check_c44b958f285e_29 : Rule :=
  ⟨"参保人员缴纳的社会医疗保险费，在个人所得税", .subject, "应纳税所得额中扣除"⟩
theorem rule_c44b958f285e_29 (e : Evidence) :
    review check_c44b958f285e_29 e = .supports ↔ e.scope check_c44b958f285e_29.lead = .yes ∧
      e.subject check_c44b958f285e_29.lead = .yes ∧ frameMatches check_c44b958f285e_29 e = .yes ∧ e.excepted = .no ∧
      found check_c44b958f285e_29 e true = true ∧ found check_c44b958f285e_29 e false = false :=
  support_iff check_c44b958f285e_29 e
example : tests check_c44b958f285e_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十五条（节选）　印制通信使用的信封和明信片，制作邮包的封装盒和信报箱等邮政通信用品，应符合国家或者行业标准。
单字义务词与主语或事项与履行记录
-/
def check_34af9452b85c_15 : Rule :=
  ⟨"印制通信使用的信封和明信片，制作邮包的封装盒和信报箱等邮政通信用品，", .subject, "应符合国家或者行业标准"⟩
theorem rule_34af9452b85c_15 (e : Evidence) :
    review check_34af9452b85c_15 e = .supports ↔ e.scope check_34af9452b85c_15.lead = .yes ∧
      e.subject check_34af9452b85c_15.lead = .yes ∧ frameMatches check_34af9452b85c_15 e = .yes ∧ e.excepted = .no ∧
      found check_34af9452b85c_15 e true = true ∧ found check_34af9452b85c_15 e false = false :=
  support_iff check_34af9452b85c_15 e
example : tests check_34af9452b85c_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第二十六条（节选）　带有邮政专用标志的车船和邮政企业工作人员执行任务，进出港口或者通过检查站、隧道、渡口、桥梁，应优先通行。
单字义务词与主语或事项与履行记录
-/
def check_34af9452b85c_26 : Rule :=
  ⟨"带有邮政专用标志的车船和邮政企业工作人员执行任务，进出港口或者通过检查站、隧道、渡口、桥梁，", .subject, "应优先通行"⟩
theorem rule_34af9452b85c_26 (e : Evidence) :
    review check_34af9452b85c_26 e = .supports ↔ e.scope check_34af9452b85c_26.lead = .yes ∧
      e.subject check_34af9452b85c_26.lead = .yes ∧ frameMatches check_34af9452b85c_26 e = .yes ∧ e.excepted = .no ∧
      found check_34af9452b85c_26 e true = true ∧ found check_34af9452b85c_26 e false = false :=
  support_iff check_34af9452b85c_26 e
example : tests check_34af9452b85c_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第十五条（节选）　公安机关对举报人应给予奖励。
单字义务词与主语或事项与履行记录
-/
def check_3476dca8e565_15 : Rule :=
  ⟨"公安机关对举报人", .subject, "应给予奖励"⟩
theorem rule_3476dca8e565_15 (e : Evidence) :
    review check_3476dca8e565_15 e = .supports ↔ e.scope check_3476dca8e565_15.lead = .yes ∧
      e.subject check_3476dca8e565_15.lead = .yes ∧ frameMatches check_3476dca8e565_15 e = .yes ∧ e.excepted = .no ∧
      found check_3476dca8e565_15 e true = true ∧ found check_3476dca8e565_15 e false = false :=
  support_iff check_3476dca8e565_15 e
example : tests check_3476dca8e565_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
