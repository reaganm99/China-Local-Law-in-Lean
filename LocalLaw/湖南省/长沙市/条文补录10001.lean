import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十六条（节选）　听证会书记员应当就听证会的全过程制作听证记录。
义务限定核对·所涉对象
-/
def check_159bd244cdb1_26 : Rule :=
  ⟨"听证会书记员应当", .target, "就听证会的全过程制作听证记录"⟩
theorem rule_159bd244cdb1_26 (e : Evidence) :
    (review check_159bd244cdb1_26 e = .matched ↔
      e.scope check_159bd244cdb1_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_159bd244cdb1_26.conduct = .yes ∧ e.qualification check_159bd244cdb1_26.aspect check_159bd244cdb1_26.conduct = .yes) ∧
    (review check_159bd244cdb1_26 e = .wrongQualification ↔
      e.scope check_159bd244cdb1_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_159bd244cdb1_26.conduct = .yes ∧ e.qualification check_159bd244cdb1_26.aspect check_159bd244cdb1_26.conduct = .no) :=
  outcomes check_159bd244cdb1_26 e
example : tests check_159bd244cdb1_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第二十四条（节选）　管理中心应当在每年规定的时间为职工办理住房公积金存款结息，结息后利息转入本金。
义务限定核对·时间地点或场合
-/
def check_1d3b17c1168b_24 : Rule :=
  ⟨"管理中心应当", .occasion, "在每年规定的时间为职工办理住房公积金存款结息，结息后利息转入本金"⟩
theorem rule_1d3b17c1168b_24 (e : Evidence) :
    (review check_1d3b17c1168b_24 e = .matched ↔
      e.scope check_1d3b17c1168b_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_1d3b17c1168b_24.conduct = .yes ∧ e.qualification check_1d3b17c1168b_24.aspect check_1d3b17c1168b_24.conduct = .yes) ∧
    (review check_1d3b17c1168b_24 e = .wrongQualification ↔
      e.scope check_1d3b17c1168b_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_1d3b17c1168b_24.conduct = .yes ∧ e.qualification check_1d3b17c1168b_24.aspect check_1d3b17c1168b_24.conduct = .no) :=
  outcomes check_1d3b17c1168b_24 e
example : tests check_1d3b17c1168b_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
