import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第十三条（节选）　道路停车泊位的施划应当保证人行道、绿道的宽度，不得影响车辆、行人正常通行。
同句分段核对义务与禁止
-/
def check_ccf69c6c2aaf_13 : Rule :=
  ⟨⟨"道路停车泊位的施划", .duty, "保证人行道、绿道的宽度"⟩, ⟨"", .ban, "影响车辆、行人正常通行"⟩⟩
theorem rule_ccf69c6c2aaf_13 (a b : Evidence) :
    review check_ccf69c6c2aaf_13 a b =
      (interpret check_ccf69c6c2aaf_13.first.mode .yes, interpret check_ccf69c6c2aaf_13.second.mode .yes) ↔
      (a.applies check_ccf69c6c2aaf_13.first = .yes ∧ a.occurrence check_ccf69c6c2aaf_13.first = .yes) ∧
      (b.applies check_ccf69c6c2aaf_13.second = .yes ∧ b.occurrence check_ccf69c6c2aaf_13.second = .yes) :=
  review_iff check_ccf69c6c2aaf_13 a b
example : tests check_ccf69c6c2aaf_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
