import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第七十二条（节选）　县级以上人民政府交通运输主管部门及其所属机构在依法实施公路检查监督时，有权向单位和个人了解与检查监督事项有关的情况，查阅、复制与检查监督事项有关的资料，并有权检查、制止各种侵占、损坏公路、公路用地、公路附属设施等违法行为。
相邻行为分别核对权利与权利
-/
def check_85b302223cfa_72 : Rule :=
  ⟨⟨"县级以上人民政府交通运输主管部门及其所属机构在依法实施公路检查监督时，", .right, "向单位和个人了解与检查监督事项有关的情况，查阅、复制与检查监督事项有关的资料"⟩, ⟨"并", .right, "检查、制止各种侵占、损坏公路、公路用地、公路附属设施等违法行为"⟩⟩
theorem rule_85b302223cfa_72 (a b : Evidence) :
    review check_85b302223cfa_72 a b =
      (interpret check_85b302223cfa_72.first.mode .yes, interpret check_85b302223cfa_72.second.mode .yes) ↔
      (a.applies check_85b302223cfa_72.first = .yes ∧ a.occurrence check_85b302223cfa_72.first = .yes) ∧
      (b.applies check_85b302223cfa_72.second = .yes ∧ b.occurrence check_85b302223cfa_72.second = .yes) :=
  review_iff check_85b302223cfa_72 a b
example : tests check_85b302223cfa_72 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十八条（节选）　任何组织或者个人不得违反有关规定，限制未成年人应当享有的照顾或者优惠。
相邻行为分别核对禁止与义务
-/
def check_48f5db816f89_38 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "违反有关规定"⟩, ⟨"限制未成年人", .duty, "享有的照顾或者优惠"⟩⟩
theorem rule_48f5db816f89_38 (a b : Evidence) :
    review check_48f5db816f89_38 a b =
      (interpret check_48f5db816f89_38.first.mode .yes, interpret check_48f5db816f89_38.second.mode .yes) ↔
      (a.applies check_48f5db816f89_38.first = .yes ∧ a.occurrence check_48f5db816f89_38.first = .yes) ∧
      (b.applies check_48f5db816f89_38.second = .yes ∧ b.occurrence check_48f5db816f89_38.second = .yes) :=
  review_iff check_48f5db816f89_38 a b
example : tests check_48f5db816f89_38 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三条（节选）　母婴保健服务必须坚持分级分类指导和方便群众的原则，各级医疗保健机构应当按照国家有关规定，为母亲和婴幼儿提供相应的医疗保健服务。
相邻行为分别核对义务与义务
-/
def check_27584b7c4922_3 : Rule :=
  ⟨⟨"母婴保健服务", .duty, "坚持分级分类指导和方便群众的原则"⟩, ⟨"各级医疗保健机构", .duty, "按照国家有关规定，为母亲和婴幼儿提供相应的医疗保健服务"⟩⟩
theorem rule_27584b7c4922_3 (a b : Evidence) :
    review check_27584b7c4922_3 a b =
      (interpret check_27584b7c4922_3.first.mode .yes, interpret check_27584b7c4922_3.second.mode .yes) ↔
      (a.applies check_27584b7c4922_3.first = .yes ∧ a.occurrence check_27584b7c4922_3.first = .yes) ∧
      (b.applies check_27584b7c4922_3.second = .yes ∧ b.occurrence check_27584b7c4922_3.second = .yes) :=
  review_iff check_27584b7c4922_3 a b
example : tests check_27584b7c4922_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门、专业机构应当对收集和接报的各类突发事件信息及时进行分析和判断，并按照有关规定及时向上一级机关报告，必要时可以越级报告。
相邻行为分别核对义务与可选行为
-/
def check_3d2631f4608e_28 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门、专业机构", .duty, "对收集和接报的各类突发事件信息及时进行分析和判断，并按照有关规定及时向上一级机关报告"⟩, ⟨"必要时", .option, "越级报告"⟩⟩
theorem rule_3d2631f4608e_28 (a b : Evidence) :
    review check_3d2631f4608e_28 a b =
      (interpret check_3d2631f4608e_28.first.mode .yes, interpret check_3d2631f4608e_28.second.mode .yes) ↔
      (a.applies check_3d2631f4608e_28.first = .yes ∧ a.occurrence check_3d2631f4608e_28.first = .yes) ∧
      (b.applies check_3d2631f4608e_28.second = .yes ∧ b.occurrence check_3d2631f4608e_28.second = .yes) :=
  review_iff check_3d2631f4608e_28 a b
example : tests check_3d2631f4608e_28 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十二条（节选）　广播电视设施受法律保护，任何单位和个人不得侵占、哄抢、私分、截留和破坏广播电视设施，不得干扰、影响广播电视信号的发射和传送。
相邻行为分别核对禁止与禁止
-/
def check_f2d1f22e0c42_12 : Rule :=
  ⟨⟨"广播电视设施受法律保护，任何单位和个人", .ban, "侵占、哄抢、私分、截留和破坏广播电视设施"⟩, ⟨"", .ban, "干扰、影响广播电视信号的发射和传送"⟩⟩
theorem rule_f2d1f22e0c42_12 (a b : Evidence) :
    review check_f2d1f22e0c42_12 a b =
      (interpret check_f2d1f22e0c42_12.first.mode .yes, interpret check_f2d1f22e0c42_12.second.mode .yes) ↔
      (a.applies check_f2d1f22e0c42_12.first = .yes ∧ a.occurrence check_f2d1f22e0c42_12.first = .yes) ∧
      (b.applies check_f2d1f22e0c42_12.second = .yes ∧ b.occurrence check_f2d1f22e0c42_12.second = .yes) :=
  review_iff check_f2d1f22e0c42_12 a b
example : tests check_f2d1f22e0c42_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十八条（节选）　暂不具备考古条件的，土地可以先收储入库，但是应当在土地出让、划拨前完成考古工作。
相邻行为分别核对可选行为与义务
-/
def check_a7cee6142817_18 : Rule :=
  ⟨⟨"暂不具备考古条件的，土地", .option, "先收储入库"⟩, ⟨"但是", .duty, "在土地出让、划拨前完成考古工作"⟩⟩
theorem rule_a7cee6142817_18 (a b : Evidence) :
    review check_a7cee6142817_18 a b =
      (interpret check_a7cee6142817_18.first.mode .yes, interpret check_a7cee6142817_18.second.mode .yes) ↔
      (a.applies check_a7cee6142817_18.first = .yes ∧ a.occurrence check_a7cee6142817_18.first = .yes) ∧
      (b.applies check_a7cee6142817_18.second = .yes ∧ b.occurrence check_a7cee6142817_18.second = .yes) :=
  review_iff check_a7cee6142817_18 a b
example : tests check_a7cee6142817_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第六条（节选）　对妨害电网建设、危害电网安全的行为，任何单位和个人都有权制止并向电力管理部门、公安机关报告，接到报告的机关应当依法及时作出处理。
相邻行为分别核对权利与义务
-/
def check_24a561237054_6 : Rule :=
  ⟨⟨"对妨害电网建设、危害电网安全的行为，任何单位和个人都", .right, "制止并向电力管理部门、公安机关报告"⟩, ⟨"接到报告的机关", .duty, "依法及时作出处理"⟩⟩
theorem rule_24a561237054_6 (a b : Evidence) :
    review check_24a561237054_6 a b =
      (interpret check_24a561237054_6.first.mode .yes, interpret check_24a561237054_6.second.mode .yes) ↔
      (a.applies check_24a561237054_6.first = .yes ∧ a.occurrence check_24a561237054_6.first = .yes) ∧
      (b.applies check_24a561237054_6.second = .yes ∧ b.occurrence check_24a561237054_6.second = .yes) :=
  review_iff check_24a561237054_6 a b
example : tests check_24a561237054_6 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第三十六条（节选）　中、小学校应当依法开设非物质文化遗产特色课程，可以聘请代表性传承人、民间艺人等担任兼职教师，建立工作室，组织学生开展非物质文化遗产教学实践活动。
相邻行为分别核对义务与可选行为
-/
def check_3ff8b573fae6_36 : Rule :=
  ⟨⟨"中、小学校", .duty, "依法开设非物质文化遗产特色课程"⟩, ⟨"", .option, "聘请代表性传承人、民间艺人等担任兼职教师，建立工作室，组织学生开展非物质文化遗产教学实践活动"⟩⟩
theorem rule_3ff8b573fae6_36 (a b : Evidence) :
    review check_3ff8b573fae6_36 a b =
      (interpret check_3ff8b573fae6_36.first.mode .yes, interpret check_3ff8b573fae6_36.second.mode .yes) ↔
      (a.applies check_3ff8b573fae6_36.first = .yes ∧ a.occurrence check_3ff8b573fae6_36.first = .yes) ∧
      (b.applies check_3ff8b573fae6_36.second = .yes ∧ b.occurrence check_3ff8b573fae6_36.second = .yes) :=
  review_iff check_3ff8b573fae6_36 a b
example : tests check_3ff8b573fae6_36 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十九条（节选）　县级以上人民政府应当根据本级人大常委会在审议审计工作报告、审计查出问题整改情况报告时提出的意见、建议和作出的相关决议，制定整改措施，对违法违纪问题，应当依法纠正或者作出处理，并在六个月内将落实决议和研究处理审议意见的情况报告本级人大常委会。
相邻行为分别核对义务与义务
-/
def check_82d8b8c1f167_59 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "根据本级人大常委会在审议审计工作报告、审计查出问题整改情况报告时提出的意见、建议和作出的相关决议，制定整改措施，对违法违纪问题"⟩, ⟨"", .duty, "依法纠正或者作出处理，并在六个月内将落实决议和研究处理审议意见的情况报告本级人大常委会"⟩⟩
theorem rule_82d8b8c1f167_59 (a b : Evidence) :
    review check_82d8b8c1f167_59 a b =
      (interpret check_82d8b8c1f167_59.first.mode .yes, interpret check_82d8b8c1f167_59.second.mode .yes) ↔
      (a.applies check_82d8b8c1f167_59.first = .yes ∧ a.occurrence check_82d8b8c1f167_59.first = .yes) ∧
      (b.applies check_82d8b8c1f167_59.second = .yes ∧ b.occurrence check_82d8b8c1f167_59.second = .yes) :=
  review_iff check_82d8b8c1f167_59 a b
example : tests check_82d8b8c1f167_59 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
