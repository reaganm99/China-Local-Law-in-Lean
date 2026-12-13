import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三十三条（节选）　违反本条例第十五条第二款、第三款规定，向湖中乱扔生活垃圾和在岛屿内丢弃生活垃圾的，或者将固体废物丢弃、倾倒湖中和就地掩埋、焚烧的，按照有关法律、法规处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_fd93cda3a578_33 : Rule :=
  ⟨"违反本条例第十五条第二款、第三款规定，向湖中乱扔生活垃圾和在岛屿内丢弃生活垃圾的，或者将固体废物丢弃、倾倒湖中和就地掩埋、焚烧的", "按照有关法律、法规处罚", .referral⟩
theorem rule_fd93cda3a578_33 (e : Evidence) :
    applyRule check_fd93cda3a578_33 e = result check_fd93cda3a578_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd93cda3a578_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd93cda3a578_33.response = .yes :=
  triggered_iff check_fd93cda3a578_33 e
example : tests check_fd93cda3a578_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四十八条（节选）　违反本条例规定，未经批准或者未按照批准的要求，对历史建筑进行修缮、装饰装修，迁移、拆除历史建筑的，或者损坏历史建筑的，由市、区（市）县房产主管部门按照国务院《历史文化名城名镇名村保护条例》的相关规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_25e98c4a04dc_48 : Rule :=
  ⟨"违反本条例规定，未经批准或者未按照批准的要求，对历史建筑进行修缮、装饰装修，迁移、拆除历史建筑的，或者损坏历史建筑的", "由市、区（市）县房产主管部门按照国务院《历史文化名城名镇名村保护条例》的相关规定予以处罚", .assignment⟩
theorem rule_25e98c4a04dc_48 (e : Evidence) :
    applyRule check_25e98c4a04dc_48 e = result check_25e98c4a04dc_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25e98c4a04dc_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25e98c4a04dc_48.response = .yes :=
  triggered_iff check_25e98c4a04dc_48 e
example : tests check_25e98c4a04dc_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第七十条（节选）　被扣押的车辆属于拼装车或者达到报废标准车辆的，且车辆所有人拒绝自行报废的，交通运输主管部门应当移送公安机关依法处理。
条件或办理时点对应的完整前件与应办分支
-/
def check_113683b3c590_70 : Rule :=
  ⟨"被扣押的车辆属于拼装车或者达到报废标准车辆的，且车辆所有人拒绝自行报废的", "交通运输主管部门应当移送公安机关依法处理", .duty⟩
theorem rule_113683b3c590_70 (e : Evidence) :
    applyRule check_113683b3c590_70 e = result check_113683b3c590_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_113683b3c590_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_113683b3c590_70.response = .yes :=
  triggered_iff check_113683b3c590_70 e
example : tests check_113683b3c590_70 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四十六条（节选）　纳入城市管理综合执法范围的，由市或者区(市)县城市管理综合执法部门实施。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d299359a93b4_46 : Rule :=
  ⟨"纳入城市管理综合执法范围的", "由市或者区(市)县城市管理综合执法部门实施", .assignment⟩
theorem rule_d299359a93b4_46 (e : Evidence) :
    applyRule check_d299359a93b4_46 e = result check_d299359a93b4_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d299359a93b4_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d299359a93b4_46.response = .yes :=
  triggered_iff check_d299359a93b4_46 e
example : tests check_d299359a93b4_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三十九条（节选）　机动车驾驶人和行人不按规定避让执行急救任务的救护车的，由公安机关交通管理部门依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_584a32c36a02_39 : Rule :=
  ⟨"机动车驾驶人和行人不按规定避让执行急救任务的救护车的", "由公安机关交通管理部门依法处理", .assignment⟩
theorem rule_584a32c36a02_39 (e : Evidence) :
    applyRule check_584a32c36a02_39 e = result check_584a32c36a02_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_584a32c36a02_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_584a32c36a02_39.response = .yes :=
  triggered_iff check_584a32c36a02_39 e
example : tests check_584a32c36a02_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
