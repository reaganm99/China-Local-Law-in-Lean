import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第九条（节选）　负有安全生产监督管理职责的部门可以依法通过适当方式采集相关信息数据，生产经营单位应当予以配合。
并列分句核对可选行为与义务
-/
def check_5502998de470_9 : Rule :=
  ⟨⟨"负有安全生产监督管理职责的部门", .option, "依法通过适当方式采集相关信息数据"⟩, ⟨"生产经营单位", .duty, "予以配合"⟩⟩
theorem rule_5502998de470_9 (a b : Evidence) :
    review check_5502998de470_9 a b =
      (interpret check_5502998de470_9.first.mode .yes, interpret check_5502998de470_9.second.mode .yes) ↔
      (a.applies check_5502998de470_9.first = .yes ∧ a.occurrence check_5502998de470_9.first = .yes) ∧
      (b.applies check_5502998de470_9.second = .yes ∧ b.occurrence check_5502998de470_9.second = .yes) :=
  review_iff check_5502998de470_9 a b
example : tests check_5502998de470_9 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
