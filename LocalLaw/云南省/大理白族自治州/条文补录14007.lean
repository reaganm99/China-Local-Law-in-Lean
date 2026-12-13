import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十条（节选）　已经建成公共排污管网的，应当将污水接入排污管网。
完整前件与应办分支
-/
def check_aa0fa60bb8b3_20 : Rule :=
  ⟨"已经建成公共排污管网的", "应当将污水接入排污管网", .duty⟩
theorem rule_aa0fa60bb8b3_20 (e : Evidence) :
    applyRule check_aa0fa60bb8b3_20 e = result check_aa0fa60bb8b3_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa0fa60bb8b3_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa0fa60bb8b3_20.response = .yes :=
  triggered_iff check_aa0fa60bb8b3_20 e
example : tests check_aa0fa60bb8b3_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第八条（节选）　自建房用作民宿经营的，开业前应当依法依规取得房屋安全鉴定合格证明。
完整前件与应办分支
-/
def check_49f3d306932f_8 : Rule :=
  ⟨"自建房用作民宿经营的", "开业前应当依法依规取得房屋安全鉴定合格证明", .duty⟩
theorem rule_49f3d306932f_8 (e : Evidence) :
    applyRule check_49f3d306932f_8 e = result check_49f3d306932f_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49f3d306932f_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49f3d306932f_8.response = .yes :=
  triggered_iff check_49f3d306932f_8 e
example : tests check_49f3d306932f_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十二条（节选）　民宿兼营食品销售和餐饮服务的，应当按照食品安全相关标准规范经营，保证食品安全。
完整前件与应办分支
-/
def check_49f3d306932f_12 : Rule :=
  ⟨"民宿兼营食品销售和餐饮服务的", "应当按照食品安全相关标准规范经营，保证食品安全", .duty⟩
theorem rule_49f3d306932f_12 (e : Evidence) :
    applyRule check_49f3d306932f_12 e = result check_49f3d306932f_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49f3d306932f_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49f3d306932f_12.response = .yes :=
  triggered_iff check_49f3d306932f_12 e
example : tests check_49f3d306932f_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》等法律法规的有关规定。
完整前件与适用依据分支
-/
def check_c2540e3171f2_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用《中华人民共和国文物保护法》等法律法规的有关规定", .referral⟩
theorem rule_c2540e3171f2_3 (e : Evidence) :
    applyRule check_c2540e3171f2_3 e = result check_c2540e3171f2_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2540e3171f2_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2540e3171f2_3.response = .yes :=
  triggered_iff check_c2540e3171f2_3 e
example : tests check_c2540e3171f2_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十一条（节选）　属于国家级、省级的，由自治州、县（市）人民政府文化行政主管部门逐级上报，提出重新认定该项目代表性传承人的建议。
完整前件与指定办理分支
-/
def check_c2540e3171f2_21 : Rule :=
  ⟨"属于国家级、省级的", "由自治州、县（市）人民政府文化行政主管部门逐级上报，提出重新认定该项目代表性传承人的建议", .assignment⟩
theorem rule_c2540e3171f2_21 (e : Evidence) :
    applyRule check_c2540e3171f2_21 e = result check_c2540e3171f2_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2540e3171f2_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2540e3171f2_21.response = .yes :=
  triggered_iff check_c2540e3171f2_21 e
example : tests check_c2540e3171f2_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十四条（节选）　捐赠人指定资金用途范围的，应当尊重捐赠人的意愿。
完整前件与应办分支
-/
def check_c2540e3171f2_34 : Rule :=
  ⟨"捐赠人指定资金用途范围的", "应当尊重捐赠人的意愿", .duty⟩
theorem rule_c2540e3171f2_34 (e : Evidence) :
    applyRule check_c2540e3171f2_34 e = result check_c2540e3171f2_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2540e3171f2_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2540e3171f2_34.response = .yes :=
  triggered_iff check_c2540e3171f2_34 e
example : tests check_c2540e3171f2_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国非物质文化遗产法》等相关法律法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c2540e3171f2_40 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国非物质文化遗产法》等相关法律法规已有规定的", "从其规定", .referral⟩
theorem rule_c2540e3171f2_40 (e : Evidence) :
    applyRule check_c2540e3171f2_40 e = result check_c2540e3171f2_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2540e3171f2_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2540e3171f2_40.response = .yes :=
  triggered_iff check_c2540e3171f2_40 e
example : tests check_c2540e3171f2_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
