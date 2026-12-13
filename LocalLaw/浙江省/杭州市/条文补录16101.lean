import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第四十三条（节选）　农村公路上的车辆驾驶人、行人、乘车人违反道路交通安全法律、法规的，由公安机关交通管理部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_70255d153d62_43 : Rule :=
  ⟨"农村公路上的车辆驾驶人、行人、乘车人违反道路交通安全法律、法规的", "由公安机关交通管理部门依法处理", .assignment⟩
theorem rule_70255d153d62_43 (e : Evidence) :
    applyRule check_70255d153d62_43 e = result check_70255d153d62_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70255d153d62_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70255d153d62_43.response = .yes :=
  triggered_iff check_70255d153d62_43 e
example : tests check_70255d153d62_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十五条（节选）　因实施城市规划或土地开发整理需要调整宅基地及工业用地的，应在经批准的规划农村居住点及工业园区内集中安排。
分句明示条件·完整前件与应办分支
-/
def check_05bb26118c4f_15 : Rule :=
  ⟨"因实施城市规划或土地开发整理需要调整宅基地及工业用地的", "应在经批准的规划农村居住点及工业园区内集中安排", .duty⟩
theorem rule_05bb26118c4f_15 (e : Evidence) :
    applyRule check_05bb26118c4f_15 e = result check_05bb26118c4f_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_05bb26118c4f_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_05bb26118c4f_15.response = .yes :=
  triggered_iff check_05bb26118c4f_15 e
example : tests check_05bb26118c4f_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十一条（节选）　改变土地权属的，应向市、县（市）土地行政主管部门申请办理土地变更登记。
分句明示条件·完整前件与应办分支
-/
def check_05bb26118c4f_31 : Rule :=
  ⟨"改变土地权属的", "应向市、县（市）土地行政主管部门申请办理土地变更登记", .duty⟩
theorem rule_05bb26118c4f_31 (e : Evidence) :
    applyRule check_05bb26118c4f_31 e = result check_05bb26118c4f_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_05bb26118c4f_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_05bb26118c4f_31.response = .yes :=
  triggered_iff check_05bb26118c4f_31 e
example : tests check_05bb26118c4f_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三十一条（节选）　发现用户用水设施中水质受污染的，应及时向城市供水行政主管部门和卫生部门、城市公共供水企业报告。
分句明示条件·完整前件与应办分支
-/
def check_0d59ff57251f_31 : Rule :=
  ⟨"发现用户用水设施中水质受污染的", "应及时向城市供水行政主管部门和卫生部门、城市公共供水企业报告", .duty⟩
theorem rule_0d59ff57251f_31 (e : Evidence) :
    applyRule check_0d59ff57251f_31 e = result check_0d59ff57251f_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d59ff57251f_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d59ff57251f_31.response = .yes :=
  triggered_iff check_0d59ff57251f_31 e
example : tests check_0d59ff57251f_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、水上交通安全、铁路交通安全、建设工程安全、特种设备安全、职业卫生健康等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_818fff0eb814_2 : Rule :=
  ⟨"有关法律、法规对消防安全、道路交通安全、水上交通安全、铁路交通安全、建设工程安全、特种设备安全、职业卫生健康等另有规定的", "适用其规定", .referral⟩
theorem rule_818fff0eb814_2 (e : Evidence) :
    applyRule check_818fff0eb814_2 e = result check_818fff0eb814_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_818fff0eb814_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_818fff0eb814_2.response = .yes :=
  triggered_iff check_818fff0eb814_2 e
example : tests check_818fff0eb814_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第二十八条（节选）　乘客要求前往偏远、冷僻地区或者夜间要求驶出城区的，驾驶员可以要求乘客随同到就近的公安机关办理验证登记手续；
分句明示条件·完整前件与可选分支
-/
def check_4aceeae286f2_28 : Rule :=
  ⟨"乘客要求前往偏远、冷僻地区或者夜间要求驶出城区的", "驾驶员可以要求乘客随同到就近的公安机关办理验证登记手续", .option⟩
theorem rule_4aceeae286f2_28 (e : Evidence) :
    applyRule check_4aceeae286f2_28 e = result check_4aceeae286f2_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4aceeae286f2_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4aceeae286f2_28.response = .yes :=
  triggered_iff check_4aceeae286f2_28 e
example : tests check_4aceeae286f2_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第二十九条（节选）　可能影响通航安全的，还应当征得交通运输主管部门的同意。
分句明示条件·完整前件与应办分支
-/
def check_8afb9d0ad596_29 : Rule :=
  ⟨"可能影响通航安全的", "还应当征得交通运输主管部门的同意", .duty⟩
theorem rule_8afb9d0ad596_29 (e : Evidence) :
    applyRule check_8afb9d0ad596_29 e = result check_8afb9d0ad596_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8afb9d0ad596_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8afb9d0ad596_29.response = .yes :=
  triggered_iff check_8afb9d0ad596_29 e
example : tests check_8afb9d0ad596_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十五条（节选）　建设项目性质和房源许可的，也可以实行产权调换，建筑面积与原建筑面积相等的部分，按照重置价格结合成新，结算差价；
分句明示条件·完整前件与可选分支
-/
def check_ba0a3112b7a6_25 : Rule :=
  ⟨"建设项目性质和房源许可的", "也可以实行产权调换，建筑面积与原建筑面积相等的部分，按照重置价格结合成新，结算差价", .option⟩
theorem rule_ba0a3112b7a6_25 (e : Evidence) :
    applyRule check_ba0a3112b7a6_25 e = result check_ba0a3112b7a6_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba0a3112b7a6_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba0a3112b7a6_25.response = .yes :=
  triggered_iff check_ba0a3112b7a6_25 e
example : tests check_ba0a3112b7a6_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第十一条（节选）　没有划分物业管理区域的建成居住区需要实施物业管理的，由所在地的区、县（市）房产主管部门会同街道办事处、乡镇人民政府征求业主、相关的居民委员会意见后，结合城市管理和物业管理实际需要确定物业管理区域，并向全体业主公告。
分句明示条件·完整前件与指定办理分支
-/
def check_2b7f3803d975_11 : Rule :=
  ⟨"没有划分物业管理区域的建成居住区需要实施物业管理的", "由所在地的区、县（市）房产主管部门会同街道办事处、乡镇人民政府征求业主、相关的居民委员会意见后，结合城市管理和物业管理实际需要确定物业管理区域，并向全体业主公告", .assignment⟩
theorem rule_2b7f3803d975_11 (e : Evidence) :
    applyRule check_2b7f3803d975_11 e = result check_2b7f3803d975_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b7f3803d975_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b7f3803d975_11.response = .yes :=
  triggered_iff check_2b7f3803d975_11 e
example : tests check_2b7f3803d975_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十二条（节选）　生活垃圾收集容器集置场所、接驳转运场所位于城市道路两侧的，公安机关交通管理部门应当根据生活垃圾收集、运输的需要，划定禁止其他车辆停放的范围；
分句明示条件·完整前件与应办分支
-/
def check_29d522835563_42 : Rule :=
  ⟨"生活垃圾收集容器集置场所、接驳转运场所位于城市道路两侧的", "公安机关交通管理部门应当根据生活垃圾收集、运输的需要，划定禁止其他车辆停放的范围", .duty⟩
theorem rule_29d522835563_42 (e : Evidence) :
    applyRule check_29d522835563_42 e = result check_29d522835563_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29d522835563_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29d522835563_42.response = .yes :=
  triggered_iff check_29d522835563_42 e
example : tests check_29d522835563_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三十五条（节选）　严重精神障碍患者出院时，经具有主治医师以上职称的精神科执业医师病情评估，认为需要接受定期门诊治疗和社区随访的，严重精神障碍患者的监护人应当协助其接受定期门诊和社区随访。
分句明示条件·完整前件与应办分支
-/
def check_75bf4d77c42c_35 : Rule :=
  ⟨"严重精神障碍患者出院时，经具有主治医师以上职称的精神科执业医师病情评估，认为需要接受定期门诊治疗和社区随访的", "严重精神障碍患者的监护人应当协助其接受定期门诊和社区随访", .duty⟩
theorem rule_75bf4d77c42c_35 (e : Evidence) :
    applyRule check_75bf4d77c42c_35 e = result check_75bf4d77c42c_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75bf4d77c42c_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75bf4d77c42c_35.response = .yes :=
  triggered_iff check_75bf4d77c42c_35 e
example : tests check_75bf4d77c42c_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十五条（节选）　未经批准行驶的，可予以拖离。
分句明示条件·完整前件与可选分支
-/
def check_e397102dc86f_15 : Rule :=
  ⟨"未经批准行驶的", "可予以拖离", .option⟩
theorem rule_e397102dc86f_15 (e : Evidence) :
    applyRule check_e397102dc86f_15 e = result check_e397102dc86f_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e397102dc86f_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e397102dc86f_15.response = .yes :=
  triggered_iff check_e397102dc86f_15 e
example : tests check_e397102dc86f_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十九条（节选）　西湖龙井茶基地征收并供地后，闲置满一年不满两年的，由市人民政府按出让或划拨土地价款的百分之二十向用地单位征收土地闲置费；
分句明示条件·完整前件与指定办理分支
-/
def check_175d35d3724c_19 : Rule :=
  ⟨"西湖龙井茶基地征收并供地后，闲置满一年不满两年的", "由市人民政府按出让或划拨土地价款的百分之二十向用地单位征收土地闲置费", .assignment⟩
theorem rule_175d35d3724c_19 (e : Evidence) :
    applyRule check_175d35d3724c_19 e = result check_175d35d3724c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_175d35d3724c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_175d35d3724c_19.response = .yes :=
  triggered_iff check_175d35d3724c_19 e
example : tests check_175d35d3724c_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十五条（节选）　依法实行相对集中行政处罚权制度的，按照相对集中行政处罚权的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_77762c64847f_55 : Rule :=
  ⟨"依法实行相对集中行政处罚权制度的", "按照相对集中行政处罚权的规定执行", .referral⟩
theorem rule_77762c64847f_55 (e : Evidence) :
    applyRule check_77762c64847f_55 e = result check_77762c64847f_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77762c64847f_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77762c64847f_55.response = .yes :=
  triggered_iff check_77762c64847f_55 e
example : tests check_77762c64847f_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第三十六条（节选）　扰乱天目山保护区管理秩序、妨碍管理人员依法执行公务涉嫌违反有关治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_8ae7a8bb0dd5_36 : Rule :=
  ⟨"扰乱天目山保护区管理秩序、妨碍管理人员依法执行公务涉嫌违反有关治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_8ae7a8bb0dd5_36 (e : Evidence) :
    applyRule check_8ae7a8bb0dd5_36 e = result check_8ae7a8bb0dd5_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ae7a8bb0dd5_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ae7a8bb0dd5_36.response = .yes :=
  triggered_iff check_8ae7a8bb0dd5_36 e
example : tests check_8ae7a8bb0dd5_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
