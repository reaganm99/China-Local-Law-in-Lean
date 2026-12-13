import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第二十一条（节选）　排水户应当在与城市公共排水设施连接处设置排水专用检测井。
义务限定核对·时间地点或场合
-/
def check_8af34adee6d2_21 : Rule :=
  ⟨"排水户应当", .occasion, "在与城市公共排水设施连接处设置排水专用检测井"⟩
theorem rule_8af34adee6d2_21 (e : Evidence) :
    (review check_8af34adee6d2_21 e = .matched ↔
      e.scope check_8af34adee6d2_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_8af34adee6d2_21.conduct = .yes ∧ e.qualification check_8af34adee6d2_21.aspect check_8af34adee6d2_21.conduct = .yes) ∧
    (review check_8af34adee6d2_21 e = .wrongQualification ↔
      e.scope check_8af34adee6d2_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_8af34adee6d2_21.conduct = .yes ∧ e.qualification check_8af34adee6d2_21.aspect check_8af34adee6d2_21.conduct = .no) :=
  outcomes check_8af34adee6d2_21 e
example : tests check_8af34adee6d2_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三十五条（节选）　轨道交通票价实行政府定价，票价应当符合本市经济社会发展水平。
义务限定核对·依据或标准
-/
def check_a4c2352d23d0_35 : Rule :=
  ⟨"轨道交通票价实行政府定价，票价应当", .basis, "符合本市经济社会发展水平"⟩
theorem rule_a4c2352d23d0_35 (e : Evidence) :
    (review check_a4c2352d23d0_35 e = .matched ↔
      e.scope check_a4c2352d23d0_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4c2352d23d0_35.conduct = .yes ∧ e.qualification check_a4c2352d23d0_35.aspect check_a4c2352d23d0_35.conduct = .yes) ∧
    (review check_a4c2352d23d0_35 e = .wrongQualification ↔
      e.scope check_a4c2352d23d0_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4c2352d23d0_35.conduct = .yes ∧ e.qualification check_a4c2352d23d0_35.aspect check_a4c2352d23d0_35.conduct = .no) :=
  outcomes check_a4c2352d23d0_35 e
example : tests check_a4c2352d23d0_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
