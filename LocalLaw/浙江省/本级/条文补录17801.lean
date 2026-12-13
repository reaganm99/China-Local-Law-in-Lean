import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第四十九条（节选）　本条例规定的行政处罚、行政强制措施由省、设区的市专利行政部门实施，也可以由本条例第二十二条第二款规定的县（市、区）专利行政部门实施。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22d3c53fcb99_49 : Rule :=
  ⟨"本条例规定的行政处罚、行政强制措施由省、设区的市专利行政部门实施，也", "本分句依上下文确定的适用主体", "", "由本条例第二十二条第二款规定的县（市、区）专利行政部门实施", .choice⟩
theorem rule_22d3c53fcb99_49 (e : Evidence) :
    review check_22d3c53fcb99_49 e = outcome check_22d3c53fcb99_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_22d3c53fcb99_49.context = .yes ∧ e.party check_22d3c53fcb99_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22d3c53fcb99_49.action = .yes ∧ qualification check_22d3c53fcb99_49 e = .yes :=
  review_iff check_22d3c53fcb99_49 e
example : tests check_22d3c53fcb99_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十四条（节选）　学校对违反学校管理制度的学生，应当予以批评教育，帮助学生改正错误，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_741d521c1464_14 : Rule :=
  ⟨"学校对违反学校管理制度的学生，", "本分句依上下文确定的适用主体", "", "予以批评教育，帮助学生改正错误", .duty⟩
theorem rule_741d521c1464_14 (e : Evidence) :
    review check_741d521c1464_14 e = outcome check_741d521c1464_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_741d521c1464_14.context = .yes ∧ e.party check_741d521c1464_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_741d521c1464_14.action = .yes ∧ qualification check_741d521c1464_14 e = .yes :=
  review_iff check_741d521c1464_14 e
example : tests check_741d521c1464_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十二条（节选）　代表在省人民代表大会各种会议上有权充分发表意见，按照自己的意愿进行表决。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c378060d1ceb_62 : Rule :=
  ⟨"代表在省人民代表大会各种会议上", "本分句依上下文确定的适用主体", "", "充分发表意见，按照自己的意愿进行表决", .right⟩
theorem rule_c378060d1ceb_62 (e : Evidence) :
    review check_c378060d1ceb_62 e = outcome check_c378060d1ceb_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_c378060d1ceb_62.context = .yes ∧ e.party check_c378060d1ceb_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c378060d1ceb_62.action = .yes ∧ qualification check_c378060d1ceb_62 e = .yes :=
  review_iff check_c378060d1ceb_62 e
example : tests check_c378060d1ceb_62 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十九条（节选）　选举时，代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c378060d1ceb_69 : Rule :=
  ⟨"选举时，代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_c378060d1ceb_69 (e : Evidence) :
    review check_c378060d1ceb_69 e = outcome check_c378060d1ceb_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_c378060d1ceb_69.context = .yes ∧ e.party check_c378060d1ceb_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c378060d1ceb_69.action = .yes ∧ qualification check_c378060d1ceb_69 e = .yes :=
  review_iff check_c378060d1ceb_69 e
example : tests check_c378060d1ceb_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二十一条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ec180083ac7_21 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_9ec180083ac7_21 (e : Evidence) :
    review check_9ec180083ac7_21 e = outcome check_9ec180083ac7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ec180083ac7_21.context = .yes ∧ e.party check_9ec180083ac7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ec180083ac7_21.action = .yes ∧ qualification check_9ec180083ac7_21 e = .yes :=
  review_iff check_9ec180083ac7_21 e
example : tests check_9ec180083ac7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第七条（节选）　不宜采取家庭承包的荒山、荒沟、荒丘、荒滩等农村土地承包，可以采取招标、拍卖、公开协商等方式，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_368ae3638870_7 : Rule :=
  ⟨"不宜采取家庭承包的荒山、荒沟、荒丘、荒滩等农村土地承包，", "本分句依上下文确定的适用主体", "", "采取招标、拍卖、公开协商等方式", .choice⟩
theorem rule_368ae3638870_7 (e : Evidence) :
    review check_368ae3638870_7 e = outcome check_368ae3638870_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_368ae3638870_7.context = .yes ∧ e.party check_368ae3638870_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_368ae3638870_7.action = .yes ∧ qualification check_368ae3638870_7 e = .yes :=
  review_iff check_368ae3638870_7 e
example : tests check_368ae3638870_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第三条（节选）　老年人享有从国家和社会获得物质帮助的权利，有权参与社会发展并享受社会发展成果。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a606f180ae58_3 : Rule :=
  ⟨"老年人享有从国家和社会获得物质帮助的权利，", "本分句依上下文确定的适用主体", "", "参与社会发展并享受社会发展成果", .right⟩
theorem rule_a606f180ae58_3 (e : Evidence) :
    review check_a606f180ae58_3 e = outcome check_a606f180ae58_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a606f180ae58_3.context = .yes ∧ e.party check_a606f180ae58_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a606f180ae58_3.action = .yes ∧ qualification check_a606f180ae58_3 e = .yes :=
  review_iff check_a606f180ae58_3 e
example : tests check_a606f180ae58_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十二条（节选）　按照前款规定申请办理临时进关审批手续的，应当提交设备进关申请表、提货单，并有可用的无线电频率。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_733d5bc98035_12 : Rule :=
  ⟨"按照前款规定申请办理临时进关审批手续的，", "本分句依上下文确定的适用主体", "", "提交设备进关申请表、提货单，并有可用的无线电频率", .duty⟩
theorem rule_733d5bc98035_12 (e : Evidence) :
    review check_733d5bc98035_12 e = outcome check_733d5bc98035_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_733d5bc98035_12.context = .yes ∧ e.party check_733d5bc98035_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_733d5bc98035_12.action = .yes ∧ qualification check_733d5bc98035_12 e = .yes :=
  review_iff check_733d5bc98035_12 e
example : tests check_733d5bc98035_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十三条（节选）　禁止在储罐和槽车罐体的取样阀上充装燃气、用槽车向气瓶充装燃气或者气瓶间相互充装燃气。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f8c3d578aea2_33 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在储罐和槽车罐体的取样阀上充装燃气、用槽车向气瓶充装燃气或者气瓶间相互充装燃气", .ban⟩
theorem rule_f8c3d578aea2_33 (e : Evidence) :
    review check_f8c3d578aea2_33 e = outcome check_f8c3d578aea2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8c3d578aea2_33.context = .yes ∧ e.party check_f8c3d578aea2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8c3d578aea2_33.action = .yes ∧ qualification check_f8c3d578aea2_33 e = .yes :=
  review_iff check_f8c3d578aea2_33 e
example : tests check_f8c3d578aea2_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十七条（节选）　自愿戒毒人员、社区戒毒人员、社区康复人员可以到戒毒康复场所进行戒毒康复，并遵守戒毒康复场所的有关规定。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_45cded9256a2_37 : Rule :=
  ⟨"本条适用范围与共同条件", "自愿戒毒人员、社区戒毒人员、社区康复人员", "", "到戒毒康复场所进行戒毒康复，并遵守戒毒康复场所的有关规定", .choice⟩
theorem rule_45cded9256a2_37 (e : Evidence) :
    review check_45cded9256a2_37 e = outcome check_45cded9256a2_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_37.context = .yes ∧ e.party check_45cded9256a2_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_37.action = .yes ∧ qualification check_45cded9256a2_37 e = .yes :=
  review_iff check_45cded9256a2_37 e
example : tests check_45cded9256a2_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第二条（节选）　本省行政区域内的所有单位和个人，均有遵守统计法律、法规的义务，并有权检举、控告统计违法行为。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c35b945643f9_2 : Rule :=
  ⟨"本省行政区域内的所有单位和个人，均有遵守统计法律、法规的义务，并", "本分句依上下文确定的适用主体", "", "检举、控告统计违法行为", .right⟩
theorem rule_c35b945643f9_2 (e : Evidence) :
    review check_c35b945643f9_2 e = outcome check_c35b945643f9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c35b945643f9_2.context = .yes ∧ e.party check_c35b945643f9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c35b945643f9_2.action = .yes ∧ qualification check_c35b945643f9_2 e = .yes :=
  review_iff check_c35b945643f9_2 e
example : tests check_c35b945643f9_2 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
