import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第十二条（节选）　城市管理行政主管部门应当将养犬管理服务信息系统实行联网共用，公安机关、农业农村部门、卫生行政主管部门、市场监督行政主管部门等单位应当接入该系统。
并列分句核对义务与义务
-/
def check_997e8192ec38_12 : Rule :=
  ⟨⟨"城市管理行政主管部门", .duty, "将养犬管理服务信息系统实行联网共用"⟩, ⟨"公安机关、农业农村部门、卫生行政主管部门、市场监督行政主管部门等单位", .duty, "接入该系统"⟩⟩
theorem rule_997e8192ec38_12 (a b : Evidence) :
    review check_997e8192ec38_12 a b =
      (interpret check_997e8192ec38_12.first.mode .yes, interpret check_997e8192ec38_12.second.mode .yes) ↔
      (a.applies check_997e8192ec38_12.first = .yes ∧ a.occurrence check_997e8192ec38_12.first = .yes) ∧
      (b.applies check_997e8192ec38_12.second = .yes ∧ b.occurrence check_997e8192ec38_12.second = .yes) :=
  review_iff check_997e8192ec38_12 a b
example : tests check_997e8192ec38_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
