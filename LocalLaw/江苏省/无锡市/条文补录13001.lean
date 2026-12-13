import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第二十一条（节选）　旅游经营者提供空中游览服务的，应当按照批准的区域、线路、高度提供服务，相关设施设备应当符合法律、法规和国家强制性标准规定。
同句分段核对义务与义务
-/
def check_59f5b49100cd_21 : Rule :=
  ⟨⟨"旅游经营者提供空中游览服务的，", .duty, "按照批准的区域、线路、高度提供服务"⟩, ⟨"相关设施设备", .duty, "符合法律、法规和国家强制性标准规定"⟩⟩
theorem rule_59f5b49100cd_21 (a b : Evidence) :
    review check_59f5b49100cd_21 a b =
      (interpret check_59f5b49100cd_21.first.mode .yes, interpret check_59f5b49100cd_21.second.mode .yes) ↔
      (a.applies check_59f5b49100cd_21.first = .yes ∧ a.occurrence check_59f5b49100cd_21.first = .yes) ∧
      (b.applies check_59f5b49100cd_21.second = .yes ∧ b.occurrence check_59f5b49100cd_21.second = .yes) :=
  review_iff check_59f5b49100cd_21 a b
example : tests check_59f5b49100cd_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
