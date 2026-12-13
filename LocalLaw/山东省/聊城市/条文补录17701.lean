import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十三条（节选）　任何组织和个人发现存在安全隐患的户外广告设施或者招牌，有权向城市管理（综合行政执法）部门反映、举报，也可以拨打12345市民热线反映、举报。
相邻行为分别核对权利与可选行为
-/
def check_6686af0e959d_33 : Rule :=
  ⟨⟨"任何组织和个人发现存在安全隐患的户外广告设施或者招牌，", .right, "向城市管理（综合行政执法）部门反映、举报"⟩, ⟨"也", .option, "拨打12345市民热线反映、举报"⟩⟩
theorem rule_6686af0e959d_33 (a b : Evidence) :
    review check_6686af0e959d_33 a b =
      (interpret check_6686af0e959d_33.first.mode .yes, interpret check_6686af0e959d_33.second.mode .yes) ↔
      (a.applies check_6686af0e959d_33.first = .yes ∧ a.occurrence check_6686af0e959d_33.first = .yes) ∧
      (b.applies check_6686af0e959d_33.second = .yes ∧ b.occurrence check_6686af0e959d_33.second = .yes) :=
  review_iff check_6686af0e959d_33 a b
example : tests check_6686af0e959d_33 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
