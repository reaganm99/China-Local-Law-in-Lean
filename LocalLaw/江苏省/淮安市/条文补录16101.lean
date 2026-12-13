import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第九十二条（节选）　其他管理人接受委托，在住宅物业管理区域为业主提供物业服务的，适用本条例有关物业服务企业的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_103ab5ba880e_92 : Rule :=
  ⟨"其他管理人接受委托，在住宅物业管理区域为业主提供物业服务的", "适用本条例有关物业服务企业的规定", .referral⟩
theorem rule_103ab5ba880e_92 (e : Evidence) :
    applyRule check_103ab5ba880e_92 e = result check_103ab5ba880e_92.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_103ab5ba880e_92.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_103ab5ba880e_92.response = .yes :=
  triggered_iff check_103ab5ba880e_92 e
example : tests check_103ab5ba880e_92 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第四十一条（节选）　本条例规定的行政处罚属于城市管理相对集中行政处罚权范围的，由城市管理行政主管部门依照本条例的规定执行。
分句明示条件·完整前件与指定办理分支
-/
def check_886a0c835495_41 : Rule :=
  ⟨"本条例规定的行政处罚属于城市管理相对集中行政处罚权范围的", "由城市管理行政主管部门依照本条例的规定执行", .assignment⟩
theorem rule_886a0c835495_41 (e : Evidence) :
    applyRule check_886a0c835495_41 e = result check_886a0c835495_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_886a0c835495_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_886a0c835495_41.response = .yes :=
  triggered_iff check_886a0c835495_41 e
example : tests check_886a0c835495_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第五十三条（节选）　本市在有关领域和区域实行相对集中行政许可权、相对集中行政处罚权、实施综合执法，以及街道办事处、镇人民政府承接市容管理有关职权的，按照国家和省有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_3abed9de5f4e_53 : Rule :=
  ⟨"本市在有关领域和区域实行相对集中行政许可权、相对集中行政处罚权、实施综合执法，以及街道办事处、镇人民政府承接市容管理有关职权的", "按照国家和省有关规定执行", .referral⟩
theorem rule_3abed9de5f4e_53 (e : Evidence) :
    applyRule check_3abed9de5f4e_53 e = result check_3abed9de5f4e_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3abed9de5f4e_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3abed9de5f4e_53.response = .yes :=
  triggered_iff check_3abed9de5f4e_53 e
example : tests check_3abed9de5f4e_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四十三条（节选）　已经获得文明荣誉称号的单位和个人，有弄虚作假或者违法犯罪等行为，不再符合相关荣誉称号标准的，由有关部门按照规定程序取消其荣誉称号。
分句明示条件·完整前件与指定办理分支
-/
def check_da58e444018b_43 : Rule :=
  ⟨"已经获得文明荣誉称号的单位和个人，有弄虚作假或者违法犯罪等行为，不再符合相关荣誉称号标准的", "由有关部门按照规定程序取消其荣誉称号", .assignment⟩
theorem rule_da58e444018b_43 (e : Evidence) :
    applyRule check_da58e444018b_43 e = result check_da58e444018b_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da58e444018b_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da58e444018b_43.response = .yes :=
  triggered_iff check_da58e444018b_43 e
example : tests check_da58e444018b_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四十五条（节选）　违反本条例规定，在公共场所内大声喧哗、粗言秽语、争吵争斗的，公共场所管理单位应当劝阻、制止；
分句明示条件·完整前件与应办分支
-/
def check_da58e444018b_45 : Rule :=
  ⟨"违反本条例规定，在公共场所内大声喧哗、粗言秽语、争吵争斗的", "公共场所管理单位应当劝阻、制止", .duty⟩
theorem rule_da58e444018b_45 (e : Evidence) :
    applyRule check_da58e444018b_45 e = result check_da58e444018b_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da58e444018b_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da58e444018b_45.response = .yes :=
  triggered_iff check_da58e444018b_45 e
example : tests check_da58e444018b_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二十八条（节选）　本条例规定的行政处罚属于城市管理相对集中行政处罚权范围的，由城市管理部门依照本条例的规定执行。
分句明示条件·完整前件与指定办理分支
-/
def check_9fdb08eda5ed_28 : Rule :=
  ⟨"本条例规定的行政处罚属于城市管理相对集中行政处罚权范围的", "由城市管理部门依照本条例的规定执行", .assignment⟩
theorem rule_9fdb08eda5ed_28 (e : Evidence) :
    applyRule check_9fdb08eda5ed_28 e = result check_9fdb08eda5ed_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fdb08eda5ed_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fdb08eda5ed_28.response = .yes :=
  triggered_iff check_9fdb08eda5ed_28 e
example : tests check_9fdb08eda5ed_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
