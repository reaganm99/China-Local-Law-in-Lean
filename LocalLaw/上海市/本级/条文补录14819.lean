import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第二十八条（节选）　广告经营者和广告发布者应当依法查验有关单位和个人提供的相关金融业务资质证明材料，不得发布与业务资质范围不一致的金融营销宣传内容。
同句分段核对义务与禁止
-/
def check_973b23b2ff80_28 : Rule :=
  ⟨⟨"广告经营者和广告发布者", .duty, "依法查验有关单位和个人提供的相关金融业务资质证明材料"⟩, ⟨"", .ban, "发布与业务资质范围不一致的金融营销宣传内容"⟩⟩
theorem rule_973b23b2ff80_28 (a b : Evidence) :
    review check_973b23b2ff80_28 a b =
      (interpret check_973b23b2ff80_28.first.mode .yes, interpret check_973b23b2ff80_28.second.mode .yes) ↔
      (a.applies check_973b23b2ff80_28.first = .yes ∧ a.occurrence check_973b23b2ff80_28.first = .yes) ∧
      (b.applies check_973b23b2ff80_28.second = .yes ∧ b.occurrence check_973b23b2ff80_28.second = .yes) :=
  review_iff check_973b23b2ff80_28 a b
example : tests check_973b23b2ff80_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十四条（节选）　受托生产企业应当按照法律法规、生产质量管理规范、强制性标准、产品技术要求和委托协议组织生产，不得再次委托生产。
同句分段核对义务与禁止
-/
def check_0b9a2e7e1cb4_24 : Rule :=
  ⟨⟨"受托生产企业", .duty, "按照法律法规、生产质量管理规范、强制性标准、产品技术要求和委托协议组织生产"⟩, ⟨"", .ban, "再次委托生产"⟩⟩
theorem rule_0b9a2e7e1cb4_24 (a b : Evidence) :
    review check_0b9a2e7e1cb4_24 a b =
      (interpret check_0b9a2e7e1cb4_24.first.mode .yes, interpret check_0b9a2e7e1cb4_24.second.mode .yes) ↔
      (a.applies check_0b9a2e7e1cb4_24.first = .yes ∧ a.occurrence check_0b9a2e7e1cb4_24.first = .yes) ∧
      (b.applies check_0b9a2e7e1cb4_24.second = .yes ∧ b.occurrence check_0b9a2e7e1cb4_24.second = .yes) :=
  review_iff check_0b9a2e7e1cb4_24 a b
example : tests check_0b9a2e7e1cb4_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
