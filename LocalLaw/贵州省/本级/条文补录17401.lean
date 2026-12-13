import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第二十四条（节选）　违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
条件或办理时点对应的完整前件与排除分支
-/
def check_023d3308a771_24 : Rule :=
  ⟨"违法行为轻微并及时纠正，没有造成危害后果的", "不予行政处罚", .exclusion⟩
theorem rule_023d3308a771_24 (e : Evidence) :
    applyRule check_023d3308a771_24 e = result check_023d3308a771_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_023d3308a771_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_023d3308a771_24.response = .yes :=
  triggered_iff check_023d3308a771_24 e
example : tests check_023d3308a771_24 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十三条（节选）　国家尚未规定的，由省人民政府规定。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5f40d56fd4fe_13 : Rule :=
  ⟨"国家尚未规定的", "由省人民政府规定", .assignment⟩
theorem rule_5f40d56fd4fe_13 (e : Evidence) :
    applyRule check_5f40d56fd4fe_13 e = result check_5f40d56fd4fe_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f40d56fd4fe_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f40d56fd4fe_13.response = .yes :=
  triggered_iff check_5f40d56fd4fe_13 e
example : tests check_5f40d56fd4fe_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第四十四条（节选）　发现职业病危害事故隐患和违反职业病防治法律、法规行为的，应当督促生产经营单位改正。
条件或办理时点对应的完整前件与应办分支
-/
def check_440172a91365_44 : Rule :=
  ⟨"发现职业病危害事故隐患和违反职业病防治法律、法规行为的", "应当督促生产经营单位改正", .duty⟩
theorem rule_440172a91365_44 (e : Evidence) :
    applyRule check_440172a91365_44 e = result check_440172a91365_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_440172a91365_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_440172a91365_44.response = .yes :=
  triggered_iff check_440172a91365_44 e
example : tests check_440172a91365_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第六十条（节选）　违反外国人入境出境管理或者治安管理规定的，由公安机关依法予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5ca8e990f689_60 : Rule :=
  ⟨"违反外国人入境出境管理或者治安管理规定的", "由公安机关依法予以处罚", .assignment⟩
theorem rule_5ca8e990f689_60 (e : Evidence) :
    applyRule check_5ca8e990f689_60 e = result check_5ca8e990f689_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ca8e990f689_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ca8e990f689_60.response = .yes :=
  triggered_iff check_5ca8e990f689_60 e
example : tests check_5ca8e990f689_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第十七条（节选）　游行在行进中遇有不可预料的情况，不能按照许可的路线进行时，人民警察现场负责人有权改变游行队伍的行进路线。
条件或办理时点对应的完整前件与行权分支
-/
def check_e270f298d61e_17 : Rule :=
  ⟨"游行在行进中遇有不可预料的情况，不能按照许可的路线进行时", "人民警察现场负责人有权改变游行队伍的行进路线", .right⟩
theorem rule_e270f298d61e_17 (e : Evidence) :
    applyRule check_e270f298d61e_17 e = result check_e270f298d61e_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e270f298d61e_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e270f298d61e_17.response = .yes :=
  triggered_iff check_e270f298d61e_17 e
example : tests check_e270f298d61e_17 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十六条（节选）　大中专院校、技工学校、职业高中等学校学生实习期间，由实习单位和学校缴纳工伤保险费；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7494040a8b7c_26 : Rule :=
  ⟨"大中专院校、技工学校、职业高中等学校学生实习期间", "由实习单位和学校缴纳工伤保险费", .assignment⟩
theorem rule_7494040a8b7c_26 (e : Evidence) :
    applyRule check_7494040a8b7c_26 e = result check_7494040a8b7c_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7494040a8b7c_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7494040a8b7c_26.response = .yes :=
  triggered_iff check_7494040a8b7c_26 e
example : tests check_7494040a8b7c_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十七条（节选）　对违法犯罪的未成年人依法处罚后，在复学、升学、就业等方面不得歧视。
条件或办理时点对应的完整前件与禁止分支
-/
def check_89d8fa268aac_67 : Rule :=
  ⟨"对违法犯罪的未成年人依法处罚后", "在复学、升学、就业等方面不得歧视", .ban⟩
theorem rule_89d8fa268aac_67 (e : Evidence) :
    applyRule check_89d8fa268aac_67 e = result check_89d8fa268aac_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89d8fa268aac_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89d8fa268aac_67.response = .yes :=
  triggered_iff check_89d8fa268aac_67 e
example : tests check_89d8fa268aac_67 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第二十六条（节选）　社区康复人员康复期满的，由社区戒毒、社区康复工作小组作出评估报告，城市街道办事处、乡镇人民政府提出意见，社区康复执行地公安机关开具解除社区康复通知书，并通知提出意见的城市街道办事处或者乡镇人民政府及原决定公安机关。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e776f1680922_26 : Rule :=
  ⟨"社区康复人员康复期满的", "由社区戒毒、社区康复工作小组作出评估报告，城市街道办事处、乡镇人民政府提出意见，社区康复执行地公安机关开具解除社区康复通知书，并通知提出意见的城市街道办事处或者乡镇人民政府及原决定公安机关", .assignment⟩
theorem rule_e776f1680922_26 (e : Evidence) :
    applyRule check_e776f1680922_26 e = result check_e776f1680922_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e776f1680922_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e776f1680922_26.response = .yes :=
  triggered_iff check_e776f1680922_26 e
example : tests check_e776f1680922_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十三条（节选）　无固定收入，生活困难的，由见义勇为发生地县级人民政府按照每月不低于当地上年度城镇单位在岗职工月平均工资的标准给予生活补助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fd11b7e61055_23 : Rule :=
  ⟨"无固定收入，生活困难的", "由见义勇为发生地县级人民政府按照每月不低于当地上年度城镇单位在岗职工月平均工资的标准给予生活补助", .assignment⟩
theorem rule_fd11b7e61055_23 (e : Evidence) :
    applyRule check_fd11b7e61055_23 e = result check_fd11b7e61055_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd11b7e61055_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd11b7e61055_23.response = .yes :=
  triggered_iff check_fd11b7e61055_23 e
example : tests check_fd11b7e61055_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五十二条（节选）　造成渔业资源损失的，由有关县级以上人民政府责令赔偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_346715be7abf_52 : Rule :=
  ⟨"造成渔业资源损失的", "由有关县级以上人民政府责令赔偿", .assignment⟩
theorem rule_346715be7abf_52 (e : Evidence) :
    applyRule check_346715be7abf_52 e = result check_346715be7abf_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_346715be7abf_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_346715be7abf_52.response = .yes :=
  triggered_iff check_346715be7abf_52 e
example : tests check_346715be7abf_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
