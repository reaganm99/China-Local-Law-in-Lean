import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十九条（节选）　通过出让等方式取得的集体经营性建设用地使用权可以转让、互换、出资、赠与或者抵押，但法律、行政法规另有规定或者土地所有权人、土地使用权人签订的书面合同另有约定的除外。
选择分支的明文例外
-/
def check_a4b35057b5bb_59 : Rule :=
  ⟨"通过出让等方式取得的集体经营性建设用地使用权可以转让、互换、出资、赠与或者抵押，但法律、行政法规另有规定或者土地所有权人、土地使用权人签订的书面合同另有约定的除外。", "通过出让等方式取得的集体经营性建设用地使用权可以转让、互换、出资、赠与或者抵押", "法律、行政法规另有规定或者土地所有权人、土地使用权人签订的书面合同另有约定的", .option⟩
theorem rule_a4b35057b5bb_59 (e : Evidence) :
    (review check_a4b35057b5bb_59 e = .setAside ↔ e.generalCase check_a4b35057b5bb_59.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a4b35057b5bb_59.exception = .yes) ∧
    (e.generalCase check_a4b35057b5bb_59.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a4b35057b5bb_59.exception = .no → review check_a4b35057b5bb_59 e = active check_a4b35057b5bb_59 e) :=
  ⟨exception_iff check_a4b35057b5bb_59 e, ordinary check_a4b35057b5bb_59 e⟩
example : tests check_a4b35057b5bb_59 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十五条（节选）　地下建设项目的建设单位，应当将城乡规划主管部门审定的地下空间建设工程总平面示意图，悬挂在施工现场的显著位置，但涉及国家秘密的除外。
义务分支的明文例外
-/
def check_d03b7849f840_35 : Rule :=
  ⟨"地下建设项目的建设单位，应当将城乡规划主管部门审定的地下空间建设工程总平面示意图，悬挂在施工现场的显著位置，但涉及国家秘密的除外。", "地下建设项目的建设单位，应当将城乡规划主管部门审定的地下空间建设工程总平面示意图，悬挂在施工现场的显著位置", "涉及国家秘密的", .duty⟩
theorem rule_d03b7849f840_35 (e : Evidence) :
    (review check_d03b7849f840_35 e = .setAside ↔ e.generalCase check_d03b7849f840_35.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d03b7849f840_35.exception = .yes) ∧
    (e.generalCase check_d03b7849f840_35.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d03b7849f840_35.exception = .no → review check_d03b7849f840_35 e = active check_d03b7849f840_35 e) :=
  ⟨exception_iff check_d03b7849f840_35 e, ordinary check_d03b7849f840_35 e⟩
example : tests check_d03b7849f840_35 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
