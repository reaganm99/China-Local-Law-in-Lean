import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第二十三条（节选）　以举牌、游走、流动等形式发布户外广告的，不得影响公共安全、社会秩序和市容市貌，不得干扰他人正常生产和生活。
同句分段核对禁止与禁止
-/
def check_fc82d0858a7d_23 : Rule :=
  ⟨⟨"以举牌、游走、流动等形式发布户外广告的，", .ban, "影响公共安全、社会秩序和市容市貌"⟩, ⟨"", .ban, "干扰他人正常生产和生活"⟩⟩
theorem rule_fc82d0858a7d_23 (a b : Evidence) :
    review check_fc82d0858a7d_23 a b =
      (interpret check_fc82d0858a7d_23.first.mode .yes, interpret check_fc82d0858a7d_23.second.mode .yes) ↔
      (a.applies check_fc82d0858a7d_23.first = .yes ∧ a.occurrence check_fc82d0858a7d_23.first = .yes) ∧
      (b.applies check_fc82d0858a7d_23.second = .yes ∧ b.occurrence check_fc82d0858a7d_23.second = .yes) :=
  review_iff check_fc82d0858a7d_23 a b
example : tests check_fc82d0858a7d_23 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
