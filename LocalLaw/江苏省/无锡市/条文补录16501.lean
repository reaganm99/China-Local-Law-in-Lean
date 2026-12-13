import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十六条（节选）　犬只诊疗或者保健服务机构，应当将死亡犬或者犬只摘除的组织、器官及诊疗、整容的废弃物依法进行无害化处理，不得随意丢弃。
并列分句核对义务与禁止
-/
def check_5109e43796b2_26 : Rule :=
  ⟨⟨"犬只诊疗或者保健服务机构，", .duty, "将死亡犬或者犬只摘除的组织、器官及诊疗、整容的废弃物依法进行无害化处理"⟩, ⟨"", .ban, "随意丢弃"⟩⟩
theorem rule_5109e43796b2_26 (a b : Evidence) :
    review check_5109e43796b2_26 a b =
      (interpret check_5109e43796b2_26.first.mode .yes, interpret check_5109e43796b2_26.second.mode .yes) ↔
      (a.applies check_5109e43796b2_26.first = .yes ∧ a.occurrence check_5109e43796b2_26.first = .yes) ∧
      (b.applies check_5109e43796b2_26.second = .yes ∧ b.occurrence check_5109e43796b2_26.second = .yes) :=
  review_iff check_5109e43796b2_26 a b
example : tests check_5109e43796b2_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十一条（节选）　对建筑机械设备、设施进行检验检测、安装验收的单位应当按照检验检测、安装验收项目逐项验收，不得缺项，并对提供的报告负责。
并列分句核对义务与禁止
-/
def check_ba9e1a2068c9_21 : Rule :=
  ⟨⟨"对建筑机械设备、设施进行检验检测、安装验收的单位", .duty, "按照检验检测、安装验收项目逐项验收"⟩, ⟨"", .ban, "缺项，并对提供的报告负责"⟩⟩
theorem rule_ba9e1a2068c9_21 (a b : Evidence) :
    review check_ba9e1a2068c9_21 a b =
      (interpret check_ba9e1a2068c9_21.first.mode .yes, interpret check_ba9e1a2068c9_21.second.mode .yes) ↔
      (a.applies check_ba9e1a2068c9_21.first = .yes ∧ a.occurrence check_ba9e1a2068c9_21.first = .yes) ∧
      (b.applies check_ba9e1a2068c9_21.second = .yes ∧ b.occurrence check_ba9e1a2068c9_21.second = .yes) :=
  review_iff check_ba9e1a2068c9_21 a b
example : tests check_ba9e1a2068c9_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十二条（节选）　教育、医疗、婚姻、就业、公证、征收以及社会保障等涉及个人权益的档案，有关国家机构、社会团体、企业事业单位和其他组织应当妥善保管，确保档案的完整、安全和有效利用，档案行政管理部门应当会同有关主管部门进行监督检查和指导。
并列分句核对义务与义务
-/
def check_494774c1e335_22 : Rule :=
  ⟨⟨"教育、医疗、婚姻、就业、公证、征收以及社会保障等涉及个人权益的档案，有关国家机构、社会团体、企业事业单位和其他组织", .duty, "妥善保管，确保档案的完整、安全和有效利用"⟩, ⟨"档案行政管理部门", .duty, "会同有关主管部门进行监督检查和指导"⟩⟩
theorem rule_494774c1e335_22 (a b : Evidence) :
    review check_494774c1e335_22 a b =
      (interpret check_494774c1e335_22.first.mode .yes, interpret check_494774c1e335_22.second.mode .yes) ↔
      (a.applies check_494774c1e335_22.first = .yes ∧ a.occurrence check_494774c1e335_22.first = .yes) ∧
      (b.applies check_494774c1e335_22.second = .yes ∧ b.occurrence check_494774c1e335_22.second = .yes) :=
  review_iff check_494774c1e335_22 a b
example : tests check_494774c1e335_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十九条（节选）　社会医疗机构不得使用与其执业无关的药品，不得经营、推销食品及保健品。
并列分句核对禁止与禁止
-/
def check_ae5cdf40cfd9_19 : Rule :=
  ⟨⟨"社会医疗机构", .ban, "使用与其执业无关的药品"⟩, ⟨"", .ban, "经营、推销食品及保健品"⟩⟩
theorem rule_ae5cdf40cfd9_19 (a b : Evidence) :
    review check_ae5cdf40cfd9_19 a b =
      (interpret check_ae5cdf40cfd9_19.first.mode .yes, interpret check_ae5cdf40cfd9_19.second.mode .yes) ↔
      (a.applies check_ae5cdf40cfd9_19.first = .yes ∧ a.occurrence check_ae5cdf40cfd9_19.first = .yes) ∧
      (b.applies check_ae5cdf40cfd9_19.second = .yes ∧ b.occurrence check_ae5cdf40cfd9_19.second = .yes) :=
  review_iff check_ae5cdf40cfd9_19 a b
example : tests check_ae5cdf40cfd9_19 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
