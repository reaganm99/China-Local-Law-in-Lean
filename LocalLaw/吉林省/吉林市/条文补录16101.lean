import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二十七条（节选）　超出受委托房地产价格评估机构资质范围的机器、设备、设施等对象需要评估的，委托具备相应资质的评估机构评估。
分句明示条件·完整前件与指定办理分支
-/
def check_8504fb5c92d5_27 : Rule :=
  ⟨"超出受委托房地产价格评估机构资质范围的机器、设备、设施等对象需要评估的", "委托具备相应资质的评估机构评估", .assignment⟩
theorem rule_8504fb5c92d5_27 (e : Evidence) :
    applyRule check_8504fb5c92d5_27 e = result check_8504fb5c92d5_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8504fb5c92d5_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8504fb5c92d5_27.response = .yes :=
  triggered_iff check_8504fb5c92d5_27 e
example : tests check_8504fb5c92d5_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十四条（节选）　需要其他相关部门批准的，按照有关法律、法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_0ecadfda04d0_34 : Rule :=
  ⟨"需要其他相关部门批准的", "按照有关法律、法规的规定执行", .referral⟩
theorem rule_0ecadfda04d0_34 (e : Evidence) :
    applyRule check_0ecadfda04d0_34 e = result check_0ecadfda04d0_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ecadfda04d0_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ecadfda04d0_34.response = .yes :=
  triggered_iff check_0ecadfda04d0_34 e
example : tests check_0ecadfda04d0_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第六十条（节选）　涉及其他行政管理部门的，按照相应管理权限和规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_ef06595ad1cd_60 : Rule :=
  ⟨"涉及其他行政管理部门的", "按照相应管理权限和规定予以处罚", .referral⟩
theorem rule_ef06595ad1cd_60 (e : Evidence) :
    applyRule check_ef06595ad1cd_60 e = result check_ef06595ad1cd_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef06595ad1cd_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef06595ad1cd_60.response = .yes :=
  triggered_iff check_ef06595ad1cd_60 e
example : tests check_ef06595ad1cd_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十六条（节选）　发布虚假招生简章或者广告的，由工商行政管理部门按照有关规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_a3f4c0a03ef0_36 : Rule :=
  ⟨"发布虚假招生简章或者广告的", "由工商行政管理部门按照有关规定予以处罚", .assignment⟩
theorem rule_a3f4c0a03ef0_36 (e : Evidence) :
    applyRule check_a3f4c0a03ef0_36 e = result check_a3f4c0a03ef0_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3f4c0a03ef0_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3f4c0a03ef0_36.response = .yes :=
  triggered_iff check_a3f4c0a03ef0_36 e
example : tests check_a3f4c0a03ef0_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十三条（节选）　逾期不清除的，由防汛指挥部组织强行清除，并由设障者负责全部清障费用。
分句明示条件·完整前件与指定办理分支
-/
def check_1730cf77969b_33 : Rule :=
  ⟨"逾期不清除的", "由防汛指挥部组织强行清除，并由设障者负责全部清障费用", .assignment⟩
theorem rule_1730cf77969b_33 (e : Evidence) :
    applyRule check_1730cf77969b_33 e = result check_1730cf77969b_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1730cf77969b_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1730cf77969b_33.response = .yes :=
  triggered_iff check_1730cf77969b_33 e
example : tests check_1730cf77969b_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
