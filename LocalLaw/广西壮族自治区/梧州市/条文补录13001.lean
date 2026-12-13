import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第十六条（节选）　本条例施行前已经建成的农贸市场不符合农贸市场建设标准的，农贸市场开办者应当按照农贸市场建设标准进行改造或者重建，市、县（市、区）人民政府应当给予奖励或者资金扶持。
同句分段核对义务与义务
-/
def check_9ea75464c5aa_16 : Rule :=
  ⟨⟨"本条例施行前已经建成的农贸市场不符合农贸市场建设标准的，农贸市场开办者", .duty, "按照农贸市场建设标准进行改造或者重建"⟩, ⟨"市、县（市、区）人民政府", .duty, "给予奖励或者资金扶持"⟩⟩
theorem rule_9ea75464c5aa_16 (a b : Evidence) :
    review check_9ea75464c5aa_16 a b =
      (interpret check_9ea75464c5aa_16.first.mode .yes, interpret check_9ea75464c5aa_16.second.mode .yes) ↔
      (a.applies check_9ea75464c5aa_16.first = .yes ∧ a.occurrence check_9ea75464c5aa_16.first = .yes) ∧
      (b.applies check_9ea75464c5aa_16.second = .yes ∧ b.occurrence check_9ea75464c5aa_16.second = .yes) :=
  review_iff check_9ea75464c5aa_16 a b
example : tests check_9ea75464c5aa_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十四条（节选）　车辆应当在划定停车位置的区域有序停放，未划定停车位置的不得停放。
同句分段核对义务与禁止
-/
def check_51a243f639ad_24 : Rule :=
  ⟨⟨"车辆", .duty, "在划定停车位置的区域有序停放"⟩, ⟨"未划定停车位置的", .ban, "停放"⟩⟩
theorem rule_51a243f639ad_24 (a b : Evidence) :
    review check_51a243f639ad_24 a b =
      (interpret check_51a243f639ad_24.first.mode .yes, interpret check_51a243f639ad_24.second.mode .yes) ↔
      (a.applies check_51a243f639ad_24.first = .yes ∧ a.occurrence check_51a243f639ad_24.first = .yes) ∧
      (b.applies check_51a243f639ad_24.second = .yes ∧ b.occurrence check_51a243f639ad_24.second = .yes) :=
  review_iff check_51a243f639ad_24 a b
example : tests check_51a243f639ad_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
