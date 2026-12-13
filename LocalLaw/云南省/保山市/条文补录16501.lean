import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第十六条（节选）　餐饮业经营者和机关、学校、医院等企业事业单位食堂产生的餐厨垃圾应当单独收集，并按照规定交由专业服务单位进行处置，不得直接排入城市排水管网或者混入其他生活垃圾。
并列分句核对义务与禁止
-/
def check_d7c4982696b7_16 : Rule :=
  ⟨⟨"餐饮业经营者和机关、学校、医院等企业事业单位食堂产生的餐厨垃圾", .duty, "单独收集，并按照规定交由专业服务单位进行处置"⟩, ⟨"", .ban, "直接排入城市排水管网或者混入其他生活垃圾"⟩⟩
theorem rule_d7c4982696b7_16 (a b : Evidence) :
    review check_d7c4982696b7_16 a b =
      (interpret check_d7c4982696b7_16.first.mode .yes, interpret check_d7c4982696b7_16.second.mode .yes) ↔
      (a.applies check_d7c4982696b7_16.first = .yes ∧ a.occurrence check_d7c4982696b7_16.first = .yes) ∧
      (b.applies check_d7c4982696b7_16.second = .yes ∧ b.occurrence check_d7c4982696b7_16.second = .yes) :=
  review_iff check_d7c4982696b7_16 a b
example : tests check_d7c4982696b7_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
