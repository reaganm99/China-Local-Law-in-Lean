import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第八条（节选）　在用机动车、非道路移动机械所有人或者使用人应当对机动车、非道路移动机械进行维修保养，保持排气污染控制装置处于正常工作状态，不得拆除、闲置、擅自更改排气污染控制装置和车载排放诊断系统。
相邻行为分别核对义务与禁止
-/
def check_3e0acf13b01c_8 : Rule :=
  ⟨⟨"在用机动车、非道路移动机械所有人或者使用人", .duty, "对机动车、非道路移动机械进行维修保养，保持排气污染控制装置处于正常工作状态"⟩, ⟨"", .ban, "拆除、闲置、擅自更改排气污染控制装置和车载排放诊断系统"⟩⟩
theorem rule_3e0acf13b01c_8 (a b : Evidence) :
    review check_3e0acf13b01c_8 a b =
      (interpret check_3e0acf13b01c_8.first.mode .yes, interpret check_3e0acf13b01c_8.second.mode .yes) ↔
      (a.applies check_3e0acf13b01c_8.first = .yes ∧ a.occurrence check_3e0acf13b01c_8.first = .yes) ∧
      (b.applies check_3e0acf13b01c_8.second = .yes ∧ b.occurrence check_3e0acf13b01c_8.second = .yes) :=
  review_iff check_3e0acf13b01c_8 a b
example : tests check_3e0acf13b01c_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第十条（节选）　小广告涉赌、涉黄、涉毒或者涉嫌金融诈骗、非法集资、非法行医等违法内容的，查处机关应当将有关线索通报公安、金融、卫生健康、市场监督管理等主管部门，有关主管部门应当依照有关法律、法规规定进行查处。
相邻行为分别核对义务与义务
-/
def check_cdbf14db2846_10 : Rule :=
  ⟨⟨"小广告涉赌、涉黄、涉毒或者涉嫌金融诈骗、非法集资、非法行医等违法内容的，查处机关", .duty, "将有关线索通报公安、金融、卫生健康、市场监督管理等主管部门"⟩, ⟨"有关主管部门", .duty, "依照有关法律、法规规定进行查处"⟩⟩
theorem rule_cdbf14db2846_10 (a b : Evidence) :
    review check_cdbf14db2846_10 a b =
      (interpret check_cdbf14db2846_10.first.mode .yes, interpret check_cdbf14db2846_10.second.mode .yes) ↔
      (a.applies check_cdbf14db2846_10.first = .yes ∧ a.occurrence check_cdbf14db2846_10.first = .yes) ∧
      (b.applies check_cdbf14db2846_10.second = .yes ∧ b.occurrence check_cdbf14db2846_10.second = .yes) :=
  review_iff check_cdbf14db2846_10 a b
example : tests check_cdbf14db2846_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第十九条（节选）　茉莉花种植者应当科学合理使用农药、肥料等农业投入品，不得使用剧毒、高毒、高残留农药。
相邻行为分别核对义务与禁止
-/
def check_849bde8cc364_19 : Rule :=
  ⟨⟨"茉莉花种植者", .duty, "科学合理使用农药、肥料等农业投入品"⟩, ⟨"", .ban, "使用剧毒、高毒、高残留农药"⟩⟩
theorem rule_849bde8cc364_19 (a b : Evidence) :
    review check_849bde8cc364_19 a b =
      (interpret check_849bde8cc364_19.first.mode .yes, interpret check_849bde8cc364_19.second.mode .yes) ↔
      (a.applies check_849bde8cc364_19.first = .yes ∧ a.occurrence check_849bde8cc364_19.first = .yes) ∧
      (b.applies check_849bde8cc364_19.second = .yes ∧ b.occurrence check_849bde8cc364_19.second = .yes) :=
  review_iff check_849bde8cc364_19 a b
example : tests check_849bde8cc364_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
