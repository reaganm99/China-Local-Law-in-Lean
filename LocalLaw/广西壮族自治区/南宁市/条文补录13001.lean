import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三十条（节选）　活动举办单位应当服从公园管理机构的管理，使用的设备、设施应当符合国家相关安全技术标准和技术规范要求，确保活动参与人员和游客的安全。
同句分段核对义务与义务
-/
def check_53f630ee850d_30 : Rule :=
  ⟨⟨"活动举办单位", .duty, "服从公园管理机构的管理"⟩, ⟨"使用的设备、设施", .duty, "符合国家相关安全技术标准和技术规范要求，确保活动参与人员和游客的安全"⟩⟩
theorem rule_53f630ee850d_30 (a b : Evidence) :
    review check_53f630ee850d_30 a b =
      (interpret check_53f630ee850d_30.first.mode .yes, interpret check_53f630ee850d_30.second.mode .yes) ↔
      (a.applies check_53f630ee850d_30.first = .yes ∧ a.occurrence check_53f630ee850d_30.first = .yes) ∧
      (b.applies check_53f630ee850d_30.second = .yes ∧ b.occurrence check_53f630ee850d_30.second = .yes) :=
  review_iff check_53f630ee850d_30 a b
example : tests check_53f630ee850d_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十九条（节选）　新建、改建、扩建的公共建筑、商业街区等，应当配建、增建电动自行车集中停放场所，有条件的应当提供充电等配套设施。
同句分段核对义务与义务
-/
def check_35a80e532b79_29 : Rule :=
  ⟨⟨"新建、改建、扩建的公共建筑、商业街区等，", .duty, "配建、增建电动自行车集中停放场所"⟩, ⟨"有条件的", .duty, "提供充电等配套设施"⟩⟩
theorem rule_35a80e532b79_29 (a b : Evidence) :
    review check_35a80e532b79_29 a b =
      (interpret check_35a80e532b79_29.first.mode .yes, interpret check_35a80e532b79_29.second.mode .yes) ↔
      (a.applies check_35a80e532b79_29.first = .yes ∧ a.occurrence check_35a80e532b79_29.first = .yes) ∧
      (b.applies check_35a80e532b79_29.second = .yes ∧ b.occurrence check_35a80e532b79_29.second = .yes) :=
  review_iff check_35a80e532b79_29 a b
example : tests check_35a80e532b79_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
