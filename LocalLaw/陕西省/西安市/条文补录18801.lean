import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第五十七条（节选）　违反有关社会治安、交通安全、质量技术监督、税务、价格、工商行政管理等法律法规的行为，由有关行政管理部门依法处理。
事项与原文指定办理方
-/
def check_64a2967834fa_57 : Rule :=
  ⟨"违反有关社会治安、交通安全、质量技术监督、税务、价格、工商行政管理等法律法规的行为，", "由有关行政管理部门依法处理", .assignment⟩
theorem rule_64a2967834fa_57 (e : Evidence) :
    applyRule check_64a2967834fa_57 e = result check_64a2967834fa_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64a2967834fa_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64a2967834fa_57.response = .yes :=
  triggered_iff check_64a2967834fa_57 e
example : tests check_64a2967834fa_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十三条（节选）　检查发现居民住宅区存在重大火灾隐患或者区域性火灾隐患，由消防救援部门经应急管理部门书面报告本级人民政府。
事项与原文指定办理方
-/
def check_077758eb21d3_13 : Rule :=
  ⟨"检查发现居民住宅区存在重大火灾隐患或者区域性火灾隐患，", "由消防救援部门经应急管理部门书面报告本级人民政府", .assignment⟩
theorem rule_077758eb21d3_13 (e : Evidence) :
    applyRule check_077758eb21d3_13 e = result check_077758eb21d3_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_077758eb21d3_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_077758eb21d3_13.response = .yes :=
  triggered_iff check_077758eb21d3_13 e
example : tests check_077758eb21d3_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第三十四条（节选）　对违反特种行业治安管理的行为，由公安机关依照本条例规定处理。
事项与原文指定办理方
-/
def check_89ac5b2ca3da_34 : Rule :=
  ⟨"对违反特种行业治安管理的行为，", "由公安机关依照本条例规定处理", .assignment⟩
theorem rule_89ac5b2ca3da_34 (e : Evidence) :
    applyRule check_89ac5b2ca3da_34 e = result check_89ac5b2ca3da_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89ac5b2ca3da_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89ac5b2ca3da_34.response = .yes :=
  triggered_iff check_89ac5b2ca3da_34 e
example : tests check_89ac5b2ca3da_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第六十九条（节选）　违反本条例第二十七条规定，擅自从事厨余垃圾、其他垃圾经营性收集、运输、处理以及有害垃圾经营性收集的单位，由城市管理部门责令停止违法行为，并处三万元罚款。
事项与原文指定办理方
-/
def check_bd90f033091b_69 : Rule :=
  ⟨"违反本条例第二十七条规定，擅自从事厨余垃圾、其他垃圾经营性收集、运输、处理以及有害垃圾经营性收集的单位，", "由城市管理部门责令停止违法行为，并处三万元罚款", .assignment⟩
theorem rule_bd90f033091b_69 (e : Evidence) :
    applyRule check_bd90f033091b_69 e = result check_bd90f033091b_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd90f033091b_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd90f033091b_69.response = .yes :=
  triggered_iff check_bd90f033091b_69 e
example : tests check_bd90f033091b_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十二条（节选）　开发区范围内的道路交通安全设施由所在开发区管理委员会负责建设和设置，验收合格后移交公安机关交通管理部门管理、维护。
事项与原文指定办理方
-/
def check_7a974c3dd5b4_22 : Rule :=
  ⟨"开发区范围内的道路交通安全设施", "由所在开发区管理委员会负责建设和设置，验收合格后移交公安机关交通管理部门管理、维护", .assignment⟩
theorem rule_7a974c3dd5b4_22 (e : Evidence) :
    applyRule check_7a974c3dd5b4_22 e = result check_7a974c3dd5b4_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a974c3dd5b4_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a974c3dd5b4_22.response = .yes :=
  triggered_iff check_7a974c3dd5b4_22 e
example : tests check_7a974c3dd5b4_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十七条（节选）　违反本条例第三十二条规定，由公安机关交通管理部门对公交车驾驶人处一百元罚款。
事项与原文指定办理方
-/
def check_7a974c3dd5b4_57 : Rule :=
  ⟨"违反本条例第三十二条规定，", "由公安机关交通管理部门对公交车驾驶人处一百元罚款", .assignment⟩
theorem rule_7a974c3dd5b4_57 (e : Evidence) :
    applyRule check_7a974c3dd5b4_57 e = result check_7a974c3dd5b4_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a974c3dd5b4_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a974c3dd5b4_57.response = .yes :=
  triggered_iff check_7a974c3dd5b4_57 e
example : tests check_7a974c3dd5b4_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
