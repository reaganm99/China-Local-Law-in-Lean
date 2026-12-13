import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第三十五条（节选）　违反本办法，有下列行为之一的，由有关部门，予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_4a7065597de8_35 : Rule :=
  ⟨"违反本办法，有下列行为之一的", "由有关部门，予以处罚", .assignment⟩
theorem rule_4a7065597de8_35 (e : Evidence) :
    applyRule check_4a7065597de8_35 e = result check_4a7065597de8_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a7065597de8_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a7065597de8_35.response = .yes :=
  triggered_iff check_4a7065597de8_35 e
example : tests check_4a7065597de8_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十八条（节选）　游行、示威队伍在行进中遇有下列情形之一，不能按照许可的路线进行时，人民警察现场负责人有权决定改变游行、示威队伍的行进路线，并立即通知游行、示威的负责人。
按条内指引核对完整前件与行权分支
-/
def check_833d1365f39a_18 : Rule :=
  ⟨"游行、示威队伍在行进中遇有下列情形之一，不能按照许可的路线进行时", "人民警察现场负责人有权决定改变游行、示威队伍的行进路线，并立即通知游行、示威的负责人", .right⟩
theorem rule_833d1365f39a_18 (e : Evidence) :
    applyRule check_833d1365f39a_18 e = result check_833d1365f39a_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_833d1365f39a_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_833d1365f39a_18.response = .yes :=
  triggered_iff check_833d1365f39a_18 e
example : tests check_833d1365f39a_18 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十九条（节选）　违反本条例规定，在重点管理区域内饲养禁止饲养的烈性犬只、大型犬只的，由公安机关予以没收，并处二千元罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_8d9d6755b5dc_49 : Rule :=
  ⟨"违反本条例规定，在重点管理区域内饲养禁止饲养的烈性犬只、大型犬只的", "由公安机关予以没收，并处二千元罚款", .assignment⟩
theorem rule_8d9d6755b5dc_49 (e : Evidence) :
    applyRule check_8d9d6755b5dc_49 e = result check_8d9d6755b5dc_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9d6755b5dc_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9d6755b5dc_49.response = .yes :=
  triggered_iff check_8d9d6755b5dc_49 e
example : tests check_8d9d6755b5dc_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十条（节选）　违反前款第二项规定三次以上的，由公安机关处五百元罚款，并没收犬只。
按条内指引核对完整前件与指定办理分支
-/
def check_8d9d6755b5dc_50 : Rule :=
  ⟨"违反前款第二项规定三次以上的", "由公安机关处五百元罚款，并没收犬只", .assignment⟩
theorem rule_8d9d6755b5dc_50 (e : Evidence) :
    applyRule check_8d9d6755b5dc_50 e = result check_8d9d6755b5dc_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9d6755b5dc_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9d6755b5dc_50.response = .yes :=
  triggered_iff check_8d9d6755b5dc_50 e
example : tests check_8d9d6755b5dc_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第二十一条（节选）　商业网点行政执法人员，违法渎职，以权谋私，造成不良影响或者损失的，由其所在单位或者其主管部门予以批评教育和行政处分，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_8a78364c442b_21 : Rule :=
  ⟨"商业网点行政执法人员，违法渎职，以权谋私，造成不良影响或者损失的，由其所在单位或者其主管部门予以批评教育和行政处分，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_8a78364c442b_21 (e : Evidence) :
    applyRule check_8a78364c442b_21 e = result check_8a78364c442b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a78364c442b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a78364c442b_21.response = .yes :=
  triggered_iff check_8a78364c442b_21 e
example : tests check_8a78364c442b_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第十二条（节选）　下列城市桥梁不需进行移交的，其管理单位应当在城市桥梁竣工验收后六个月内向城市桥梁行政主管部门进行备案，并依照本条例规定进行管理。
按条内指引核对完整前件与应办分支
-/
def check_51625aff058f_12 : Rule :=
  ⟨"下列城市桥梁不需进行移交的", "其管理单位应当在城市桥梁竣工验收后六个月内向城市桥梁行政主管部门进行备案，并依照本条例规定进行管理", .duty⟩
theorem rule_51625aff058f_12 (e : Evidence) :
    applyRule check_51625aff058f_12 e = result check_51625aff058f_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_51625aff058f_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_51625aff058f_12.response = .yes :=
  triggered_iff check_51625aff058f_12 e
example : tests check_51625aff058f_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
