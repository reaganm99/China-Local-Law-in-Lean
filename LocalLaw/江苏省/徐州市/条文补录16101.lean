import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十六条（节选）　县（市）人民政府或者镇人民政府委托不具有相应资质的单位编制城乡规划的，依法由其上级人民政府责令改正，通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_759c76a728db_46 : Rule :=
  ⟨"县（市）人民政府或者镇人民政府委托不具有相应资质的单位编制城乡规划的", "依法由其上级人民政府责令改正，通报批评", .assignment⟩
theorem rule_759c76a728db_46 (e : Evidence) :
    applyRule check_759c76a728db_46 e = result check_759c76a728db_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_759c76a728db_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_759c76a728db_46.response = .yes :=
  triggered_iff check_759c76a728db_46 e
example : tests check_759c76a728db_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第五十五条（节选）　本条例规定的行政处罚事项属于城市管理相对集中行政处罚权范围的，按照国家和省有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_759c76a728db_55 : Rule :=
  ⟨"本条例规定的行政处罚事项属于城市管理相对集中行政处罚权范围的", "按照国家和省有关规定执行", .referral⟩
theorem rule_759c76a728db_55 (e : Evidence) :
    applyRule check_759c76a728db_55 e = result check_759c76a728db_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_759c76a728db_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_759c76a728db_55.response = .yes :=
  triggered_iff check_759c76a728db_55 e
example : tests check_759c76a728db_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第十二条（节选）　因应对突发事件，需要紧急占用重点绿地的，依照相关法律、法规执行。
分句明示条件·完整前件与适用依据分支
-/
def check_5cc5a206a9e2_12 : Rule :=
  ⟨"因应对突发事件，需要紧急占用重点绿地的", "依照相关法律、法规执行", .referral⟩
theorem rule_5cc5a206a9e2_12 (e : Evidence) :
    applyRule check_5cc5a206a9e2_12 e = result check_5cc5a206a9e2_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5cc5a206a9e2_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5cc5a206a9e2_12.response = .yes :=
  triggered_iff check_5cc5a206a9e2_12 e
example : tests check_5cc5a206a9e2_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第十六条（节选）　本条例对重点绿地的养护、管理等未作规定的，适用《徐州市城市绿化管理条例》的有关规定。
分句明示条件·完整前件与适用依据分支
-/
def check_5cc5a206a9e2_16 : Rule :=
  ⟨"本条例对重点绿地的养护、管理等未作规定的", "适用《徐州市城市绿化管理条例》的有关规定", .referral⟩
theorem rule_5cc5a206a9e2_16 (e : Evidence) :
    applyRule check_5cc5a206a9e2_16 e = result check_5cc5a206a9e2_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5cc5a206a9e2_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5cc5a206a9e2_16.response = .yes :=
  triggered_iff check_5cc5a206a9e2_16 e
example : tests check_5cc5a206a9e2_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第十七条（节选）　本条例规定的行政处罚属于城市管理相对集中行政处罚权范围的，由城管部门依照本条例的规定实施。
分句明示条件·完整前件与指定办理分支
-/
def check_5cc5a206a9e2_17 : Rule :=
  ⟨"本条例规定的行政处罚属于城市管理相对集中行政处罚权范围的", "由城管部门依照本条例的规定实施", .assignment⟩
theorem rule_5cc5a206a9e2_17 (e : Evidence) :
    applyRule check_5cc5a206a9e2_17 e = result check_5cc5a206a9e2_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5cc5a206a9e2_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5cc5a206a9e2_17.response = .yes :=
  triggered_iff check_5cc5a206a9e2_17 e
example : tests check_5cc5a206a9e2_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、轨道交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全、建设工程安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_5de143724a26_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、轨道交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全、建设工程安全等另有规定的", "适用其规定", .referral⟩
theorem rule_5de143724a26_2 (e : Evidence) :
    applyRule check_5de143724a26_2 e = result check_5de143724a26_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5de143724a26_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5de143724a26_2.response = .yes :=
  triggered_iff check_5de143724a26_2 e
example : tests check_5de143724a26_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第四十七条（节选）　实行相对集中行政处罚权的，按照国家和省有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_8f2932b79cb1_47 : Rule :=
  ⟨"实行相对集中行政处罚权的", "按照国家和省有关规定执行", .referral⟩
theorem rule_8f2932b79cb1_47 (e : Evidence) :
    applyRule check_8f2932b79cb1_47 e = result check_8f2932b79cb1_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f2932b79cb1_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f2932b79cb1_47.response = .yes :=
  triggered_iff check_8f2932b79cb1_47 e
example : tests check_8f2932b79cb1_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十八条（节选）　拆除工程完毕后不能在七日内开工建设的，应当对裸露地面进行覆盖、绿化或者铺装。
分句明示条件·完整前件与应办分支
-/
def check_daf7360b461e_18 : Rule :=
  ⟨"拆除工程完毕后不能在七日内开工建设的", "应当对裸露地面进行覆盖、绿化或者铺装", .duty⟩
theorem rule_daf7360b461e_18 (e : Evidence) :
    applyRule check_daf7360b461e_18 e = result check_daf7360b461e_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_daf7360b461e_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_daf7360b461e_18.response = .yes :=
  triggered_iff check_daf7360b461e_18 e
example : tests check_daf7360b461e_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十八条（节选）　法律法规对扬尘污染防治措施有其他规定的，还应当执行其规定。
分句明示条件·完整前件与应办分支
-/
def check_daf7360b461e_28 : Rule :=
  ⟨"法律法规对扬尘污染防治措施有其他规定的", "还应当执行其规定", .duty⟩
theorem rule_daf7360b461e_28 (e : Evidence) :
    applyRule check_daf7360b461e_28 e = result check_daf7360b461e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_daf7360b461e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_daf7360b461e_28.response = .yes :=
  triggered_iff check_daf7360b461e_28 e
example : tests check_daf7360b461e_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第三十一条（节选）　采供血机构未向社会公布信息的，由卫生健康行政部门责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_5990905d99be_31 : Rule :=
  ⟨"采供血机构未向社会公布信息的", "由卫生健康行政部门责令限期改正", .assignment⟩
theorem rule_5990905d99be_31 (e : Evidence) :
    applyRule check_5990905d99be_31 e = result check_5990905d99be_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5990905d99be_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5990905d99be_31.response = .yes :=
  triggered_iff check_5990905d99be_31 e
example : tests check_5990905d99be_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十五条（节选）　本市实施彭城英才计划，强化人才服务保障，支持引进青年领军人才和急需紧缺人才，符合条件的，按照规定享受科研启动经费、安家补贴、项目扶持等政策。
分句明示条件·完整前件与适用依据分支
-/
def check_2dc5c7b23265_25 : Rule :=
  ⟨"本市实施彭城英才计划，强化人才服务保障，支持引进青年领军人才和急需紧缺人才，符合条件的", "按照规定享受科研启动经费、安家补贴、项目扶持等政策", .referral⟩
theorem rule_2dc5c7b23265_25 (e : Evidence) :
    applyRule check_2dc5c7b23265_25 e = result check_2dc5c7b23265_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2dc5c7b23265_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2dc5c7b23265_25.response = .yes :=
  triggered_iff check_2dc5c7b23265_25 e
example : tests check_2dc5c7b23265_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
