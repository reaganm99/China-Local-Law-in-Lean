import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十五条（节选）　违反本条例规定，新建、改建、扩建居民住宅区未按照有关标准配建体育场地设施的，侵占、挪用配建的体育场地设施或者擅自改变其用途的，依照城乡规划、物业管理等法律法规的规定予以处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ee8c890a4a03_45 : Rule :=
  ⟨"违反本条例规定，新建、改建、扩建居民住宅区未按照有关标准配建体育场地设施的，侵占、挪用配建的体育场地设施或者擅自改变其用途的", "依照城乡规划、物业管理等法律法规的规定予以处理", .referral⟩
theorem rule_ee8c890a4a03_45 (e : Evidence) :
    applyRule check_ee8c890a4a03_45 e = result check_ee8c890a4a03_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee8c890a4a03_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee8c890a4a03_45.response = .yes :=
  triggered_iff check_ee8c890a4a03_45 e
example : tests check_ee8c890a4a03_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十一条（节选）　本章未作规定的，适用本条例的其他规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_73108cbece54_41 : Rule :=
  ⟨"本章未作规定的", "适用本条例的其他规定", .referral⟩
theorem rule_73108cbece54_41 (e : Evidence) :
    applyRule check_73108cbece54_41 e = result check_73108cbece54_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73108cbece54_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73108cbece54_41.response = .yes :=
  triggered_iff check_73108cbece54_41 e
example : tests check_73108cbece54_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十九条（节选）　妇女在权益受到侵害时，有权要求有关部门依法处理，或者依法向仲裁机构申请仲裁，或者向人民法院起诉。
条件或办理时点对应的完整前件与行权分支
-/
def check_aecad8dee743_39 : Rule :=
  ⟨"妇女在权益受到侵害时", "有权要求有关部门依法处理，或者依法向仲裁机构申请仲裁，或者向人民法院起诉", .right⟩
theorem rule_aecad8dee743_39 (e : Evidence) :
    applyRule check_aecad8dee743_39 e = result check_aecad8dee743_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aecad8dee743_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aecad8dee743_39.response = .yes :=
  triggered_iff check_aecad8dee743_39 e
example : tests check_aecad8dee743_39 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第二条（节选）　国家对行政事业单位占有、使用的国有资产的处理另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_d24206c59446_2 : Rule :=
  ⟨"国家对行政事业单位占有、使用的国有资产的处理另有规定的", "从其规定", .referral⟩
theorem rule_d24206c59446_2 (e : Evidence) :
    applyRule check_d24206c59446_2 e = result check_d24206c59446_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d24206c59446_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d24206c59446_2.response = .yes :=
  triggered_iff check_d24206c59446_2 e
example : tests check_d24206c59446_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十三条（节选）　用户与燃气经营者另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_802428894222_33 : Rule :=
  ⟨"用户与燃气经营者另有约定的", "从其约定", .referral⟩
theorem rule_802428894222_33 (e : Evidence) :
    applyRule check_802428894222_33 e = result check_802428894222_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_802428894222_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_802428894222_33.response = .yes :=
  triggered_iff check_802428894222_33 e
example : tests check_802428894222_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第六十八条（节选）　入胶州湾河流作为生活饮用水源的，按照生活饮用水源环境保护的规定，其保护标准严于本条例规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_d42550b1628a_68 : Rule :=
  ⟨"入胶州湾河流作为生活饮用水源的，按照生活饮用水源环境保护的规定，其保护标准严于本条例规定的", "从其规定", .referral⟩
theorem rule_d42550b1628a_68 (e : Evidence) :
    applyRule check_d42550b1628a_68 e = result check_d42550b1628a_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d42550b1628a_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d42550b1628a_68.response = .yes :=
  triggered_iff check_d42550b1628a_68 e
example : tests check_d42550b1628a_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第十条（节选）　受伤致残后，尚有一定劳动能力，无工作单位的，由民政部门会同人事、劳动部门根据当地条件安置工作。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e96743a807c9_10 : Rule :=
  ⟨"受伤致残后，尚有一定劳动能力，无工作单位的", "由民政部门会同人事、劳动部门根据当地条件安置工作", .assignment⟩
theorem rule_e96743a807c9_10 (e : Evidence) :
    applyRule check_e96743a807c9_10 e = result check_e96743a807c9_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e96743a807c9_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e96743a807c9_10.response = .yes :=
  triggered_iff check_e96743a807c9_10 e
example : tests check_e96743a807c9_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
