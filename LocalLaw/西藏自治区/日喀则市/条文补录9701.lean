import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第十三条（节选）　责任人应当自觉接受城市管理部门的监督检查。
应为事项正反记录核对
-/
def check_fc4cb7b49f83_13 : Rule :=
  ⟨"责任人", .duty, "自觉接受城市管理部门的监督检查"⟩
theorem rule_fc4cb7b49f83_13 (e : Evidence) :
    (review check_fc4cb7b49f83_13 e = present check_fc4cb7b49f83_13.mode ↔ eligible check_fc4cb7b49f83_13 e ∧
      e.confirms check_fc4cb7b49f83_13.conduct = .yes ∧ e.refutes check_fc4cb7b49f83_13.conduct = .no) ∧
    (review check_fc4cb7b49f83_13 e = absent check_fc4cb7b49f83_13.mode ↔ eligible check_fc4cb7b49f83_13 e ∧
      e.confirms check_fc4cb7b49f83_13.conduct = .no ∧ e.refutes check_fc4cb7b49f83_13.conduct = .yes) ∧
    (review check_fc4cb7b49f83_13 e = .conflict ↔ eligible check_fc4cb7b49f83_13 e ∧
      e.confirms check_fc4cb7b49f83_13.conduct = .yes ∧ e.refutes check_fc4cb7b49f83_13.conduct = .yes) :=
  outcomes check_fc4cb7b49f83_13 e
example : tests check_fc4cb7b49f83_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十三条（节选）　常务委员会办事机构应当督促市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院在规定期限内提供有关会议材料。
应为事项正反记录核对
-/
def check_f515d6b96ae2_13 : Rule :=
  ⟨"常务委员会办事机构", .duty, "督促市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院在规定期限内提供有关会议材料"⟩
theorem rule_f515d6b96ae2_13 (e : Evidence) :
    (review check_f515d6b96ae2_13 e = present check_f515d6b96ae2_13.mode ↔ eligible check_f515d6b96ae2_13 e ∧
      e.confirms check_f515d6b96ae2_13.conduct = .yes ∧ e.refutes check_f515d6b96ae2_13.conduct = .no) ∧
    (review check_f515d6b96ae2_13 e = absent check_f515d6b96ae2_13.mode ↔ eligible check_f515d6b96ae2_13 e ∧
      e.confirms check_f515d6b96ae2_13.conduct = .no ∧ e.refutes check_f515d6b96ae2_13.conduct = .yes) ∧
    (review check_f515d6b96ae2_13 e = .conflict ↔ eligible check_f515d6b96ae2_13 e ∧
      e.confirms check_f515d6b96ae2_13.conduct = .yes ∧ e.refutes check_f515d6b96ae2_13.conduct = .yes) :=
  outcomes check_f515d6b96ae2_13 e
example : tests check_f515d6b96ae2_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十三条（节选）　大会秘书处和有关的代表团应当为少数民族代表准备必要的翻译。
应为事项正反记录核对
-/
def check_64f67de40245_23 : Rule :=
  ⟨"大会秘书处和有关的代表团", .duty, "为少数民族代表准备必要的翻译"⟩
theorem rule_64f67de40245_23 (e : Evidence) :
    (review check_64f67de40245_23 e = present check_64f67de40245_23.mode ↔ eligible check_64f67de40245_23 e ∧
      e.confirms check_64f67de40245_23.conduct = .yes ∧ e.refutes check_64f67de40245_23.conduct = .no) ∧
    (review check_64f67de40245_23 e = absent check_64f67de40245_23.mode ↔ eligible check_64f67de40245_23 e ∧
      e.confirms check_64f67de40245_23.conduct = .no ∧ e.refutes check_64f67de40245_23.conduct = .yes) ∧
    (review check_64f67de40245_23 e = .conflict ↔ eligible check_64f67de40245_23 e ∧
      e.confirms check_64f67de40245_23.conduct = .yes ∧ e.refutes check_64f67de40245_23.conduct = .yes) :=
  outcomes check_64f67de40245_23 e
example : tests check_64f67de40245_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十八条（节选）　各代表团审议议案和有关报告的时候，有关国家机关应当派负责人员到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_64f67de40245_48 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关国家机关", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_64f67de40245_48 (e : Evidence) :
    (review check_64f67de40245_48 e = present check_64f67de40245_48.mode ↔ eligible check_64f67de40245_48 e ∧
      e.confirms check_64f67de40245_48.conduct = .yes ∧ e.refutes check_64f67de40245_48.conduct = .no) ∧
    (review check_64f67de40245_48 e = absent check_64f67de40245_48.mode ↔ eligible check_64f67de40245_48 e ∧
      e.confirms check_64f67de40245_48.conduct = .no ∧ e.refutes check_64f67de40245_48.conduct = .yes) ∧
    (review check_64f67de40245_48 e = .conflict ↔ eligible check_64f67de40245_48 e ∧
      e.confirms check_64f67de40245_48.conduct = .yes ∧ e.refutes check_64f67de40245_48.conduct = .yes) :=
  outcomes check_64f67de40245_48 e
example : tests check_64f67de40245_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十四条（节选）　修改后的城市总体规划、镇总体规划、乡规划、村庄规划、控制性详细规划、修建性详细规划、专项规划应当按照本条例第十三条、第十四条、第十五条、第十六条规定的审批程序报批。
应为事项正反记录核对
-/
def check_0ad143170747_44 : Rule :=
  ⟨"修改后的城市总体规划、镇总体规划、乡规划、村庄规划、控制性详细规划、修建性详细规划、专项规划", .duty, "按照本条例第十三条、第十四条、第十五条、第十六条规定的审批程序报批"⟩
theorem rule_0ad143170747_44 (e : Evidence) :
    (review check_0ad143170747_44 e = present check_0ad143170747_44.mode ↔ eligible check_0ad143170747_44 e ∧
      e.confirms check_0ad143170747_44.conduct = .yes ∧ e.refutes check_0ad143170747_44.conduct = .no) ∧
    (review check_0ad143170747_44 e = absent check_0ad143170747_44.mode ↔ eligible check_0ad143170747_44 e ∧
      e.confirms check_0ad143170747_44.conduct = .no ∧ e.refutes check_0ad143170747_44.conduct = .yes) ∧
    (review check_0ad143170747_44 e = .conflict ↔ eligible check_0ad143170747_44 e ∧
      e.confirms check_0ad143170747_44.conduct = .yes ∧ e.refutes check_0ad143170747_44.conduct = .yes) :=
  outcomes check_0ad143170747_44 e
example : tests check_0ad143170747_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十九条（节选）　城乡规划主管部门工作人员应当为被监督检查的单位和人员保守技术秘密和商业秘密。
应为事项正反记录核对
-/
def check_0ad143170747_49 : Rule :=
  ⟨"城乡规划主管部门工作人员", .duty, "为被监督检查的单位和人员保守技术秘密和商业秘密"⟩
theorem rule_0ad143170747_49 (e : Evidence) :
    (review check_0ad143170747_49 e = present check_0ad143170747_49.mode ↔ eligible check_0ad143170747_49 e ∧
      e.confirms check_0ad143170747_49.conduct = .yes ∧ e.refutes check_0ad143170747_49.conduct = .no) ∧
    (review check_0ad143170747_49 e = absent check_0ad143170747_49.mode ↔ eligible check_0ad143170747_49 e ∧
      e.confirms check_0ad143170747_49.conduct = .no ∧ e.refutes check_0ad143170747_49.conduct = .yes) ∧
    (review check_0ad143170747_49 e = .conflict ↔ eligible check_0ad143170747_49 e ∧
      e.confirms check_0ad143170747_49.conduct = .yes ∧ e.refutes check_0ad143170747_49.conduct = .yes) :=
  outcomes check_0ad143170747_49 e
example : tests check_0ad143170747_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第十四条（节选）　新建、改建、扩建住宅区、商业区、工业园区以及其他公共场所，开发建设单位应当按照规划要求和设置标准配套建设密闭式垃圾收集设施和其他环境卫生设施，所需资金纳入建设工程概算。
应为事项正反记录核对
-/
def check_1dd3474418d0_14 : Rule :=
  ⟨"新建、改建、扩建住宅区、商业区、工业园区以及其他公共场所，开发建设单位", .duty, "按照规划要求和设置标准配套建设密闭式垃圾收集设施和其他环境卫生设施，所需资金纳入建设工程概算"⟩
theorem rule_1dd3474418d0_14 (e : Evidence) :
    (review check_1dd3474418d0_14 e = present check_1dd3474418d0_14.mode ↔ eligible check_1dd3474418d0_14 e ∧
      e.confirms check_1dd3474418d0_14.conduct = .yes ∧ e.refutes check_1dd3474418d0_14.conduct = .no) ∧
    (review check_1dd3474418d0_14 e = absent check_1dd3474418d0_14.mode ↔ eligible check_1dd3474418d0_14 e ∧
      e.confirms check_1dd3474418d0_14.conduct = .no ∧ e.refutes check_1dd3474418d0_14.conduct = .yes) ∧
    (review check_1dd3474418d0_14 e = .conflict ↔ eligible check_1dd3474418d0_14 e ∧
      e.confirms check_1dd3474418d0_14.conduct = .yes ∧ e.refutes check_1dd3474418d0_14.conduct = .yes) :=
  outcomes check_1dd3474418d0_14 e
example : tests check_1dd3474418d0_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第五条（节选）　物业管理活动应当坚持党建引领，建立社区党组织领导下的居民委员会、业主委员会、物业服务人等共同参与的协调运行机制，形成社区治理合力。
应为事项正反记录核对
-/
def check_b6f896f333dd_5 : Rule :=
  ⟨"物业管理活动", .duty, "坚持党建引领，建立社区党组织领导下的居民委员会、业主委员会、物业服务人等共同参与的协调运行机制，形成社区治理合力"⟩
theorem rule_b6f896f333dd_5 (e : Evidence) :
    (review check_b6f896f333dd_5 e = present check_b6f896f333dd_5.mode ↔ eligible check_b6f896f333dd_5 e ∧
      e.confirms check_b6f896f333dd_5.conduct = .yes ∧ e.refutes check_b6f896f333dd_5.conduct = .no) ∧
    (review check_b6f896f333dd_5 e = absent check_b6f896f333dd_5.mode ↔ eligible check_b6f896f333dd_5 e ∧
      e.confirms check_b6f896f333dd_5.conduct = .no ∧ e.refutes check_b6f896f333dd_5.conduct = .yes) ∧
    (review check_b6f896f333dd_5 e = .conflict ↔ eligible check_b6f896f333dd_5 e ∧
      e.confirms check_b6f896f333dd_5.conduct = .yes ∧ e.refutes check_b6f896f333dd_5.conduct = .yes) :=
  outcomes check_b6f896f333dd_5 e
example : tests check_b6f896f333dd_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十九条（节选）　物业服务区域内，供水、供电、供气、供热、通讯、有线电视等单位应当向最终用户收取有关费用。
应为事项正反记录核对
-/
def check_b6f896f333dd_29 : Rule :=
  ⟨"物业服务区域内，供水、供电、供气、供热、通讯、有线电视等单位", .duty, "向最终用户收取有关费用"⟩
theorem rule_b6f896f333dd_29 (e : Evidence) :
    (review check_b6f896f333dd_29 e = present check_b6f896f333dd_29.mode ↔ eligible check_b6f896f333dd_29 e ∧
      e.confirms check_b6f896f333dd_29.conduct = .yes ∧ e.refutes check_b6f896f333dd_29.conduct = .no) ∧
    (review check_b6f896f333dd_29 e = absent check_b6f896f333dd_29.mode ↔ eligible check_b6f896f333dd_29 e ∧
      e.confirms check_b6f896f333dd_29.conduct = .no ∧ e.refutes check_b6f896f333dd_29.conduct = .yes) ∧
    (review check_b6f896f333dd_29 e = .conflict ↔ eligible check_b6f896f333dd_29 e ∧
      e.confirms check_b6f896f333dd_29.conduct = .yes ∧ e.refutes check_b6f896f333dd_29.conduct = .yes) :=
  outcomes check_b6f896f333dd_29 e
example : tests check_b6f896f333dd_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
