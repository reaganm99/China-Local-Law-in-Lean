import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第三条（节选）　重点管理区范围应当根据城市发展适时调整。
义务限定核对·依据或标准
-/
def check_e51e5c80cafb_3 : Rule :=
  ⟨"重点管理区范围应当", .basis, "根据城市发展适时调整"⟩
theorem rule_e51e5c80cafb_3 (e : Evidence) :
    (review check_e51e5c80cafb_3 e = .matched ↔
      e.scope check_e51e5c80cafb_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e51e5c80cafb_3.conduct = .yes ∧ e.qualification check_e51e5c80cafb_3.aspect check_e51e5c80cafb_3.conduct = .yes) ∧
    (review check_e51e5c80cafb_3 e = .wrongQualification ↔
      e.scope check_e51e5c80cafb_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e51e5c80cafb_3.conduct = .yes ∧ e.qualification check_e51e5c80cafb_3.aspect check_e51e5c80cafb_3.conduct = .no) :=
  outcomes check_e51e5c80cafb_3 e
example : tests check_e51e5c80cafb_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_738e59bdae18_35 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当", .occasion, "在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员"⟩
theorem rule_738e59bdae18_35 (e : Evidence) :
    (review check_738e59bdae18_35 e = .matched ↔
      e.scope check_738e59bdae18_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_738e59bdae18_35.conduct = .yes ∧ e.qualification check_738e59bdae18_35.aspect check_738e59bdae18_35.conduct = .yes) ∧
    (review check_738e59bdae18_35 e = .wrongQualification ↔
      e.scope check_738e59bdae18_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_738e59bdae18_35.conduct = .yes ∧ e.qualification check_738e59bdae18_35.aspect check_738e59bdae18_35.conduct = .no) :=
  outcomes check_738e59bdae18_35 e
example : tests check_738e59bdae18_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
