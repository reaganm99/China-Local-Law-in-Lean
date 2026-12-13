import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三十六条（节选）　对于构成重点建议、批评和意见的单件或多件建议、批评和意见，承办单位除按照本章规定予以办理外，对于每件建议、批评和意见应当按照第三章规定分别办理答复并征求代表意见。
义务限定核对·依据或标准
-/
def check_abd9cb42a643_36 : Rule :=
  ⟨"对于构成重点建议、批评和意见的单件或多件建议、批评和意见，承办单位除按照本章规定予以办理外，对于每件建议、批评和意见应当", .basis, "按照第三章规定分别办理答复并征求代表意见"⟩
theorem rule_abd9cb42a643_36 (e : Evidence) :
    (review check_abd9cb42a643_36 e = .matched ↔
      e.scope check_abd9cb42a643_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_abd9cb42a643_36.conduct = .yes ∧ e.qualification check_abd9cb42a643_36.aspect check_abd9cb42a643_36.conduct = .yes) ∧
    (review check_abd9cb42a643_36 e = .wrongQualification ↔
      e.scope check_abd9cb42a643_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_abd9cb42a643_36.conduct = .yes ∧ e.qualification check_abd9cb42a643_36.aspect check_abd9cb42a643_36.conduct = .no) :=
  outcomes check_abd9cb42a643_36 e
example : tests check_abd9cb42a643_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十八条（节选）　专门委员会、工作委员会或者联合举行听证会的，听证报告应当作为专门委员会、工作委员会就听证事项提出意见和建议的重要依据。
义务限定核对·用途限定
-/
def check_4c4d338f2d56_38 : Rule :=
  ⟨"专门委员会、工作委员会或者联合举行听证会的，听证报告应当", .purpose, "作为专门委员会、工作委员会就听证事项提出意见和建议的重要依据"⟩
theorem rule_4c4d338f2d56_38 (e : Evidence) :
    (review check_4c4d338f2d56_38 e = .matched ↔
      e.scope check_4c4d338f2d56_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_4c4d338f2d56_38.conduct = .yes ∧ e.qualification check_4c4d338f2d56_38.aspect check_4c4d338f2d56_38.conduct = .yes) ∧
    (review check_4c4d338f2d56_38 e = .wrongQualification ↔
      e.scope check_4c4d338f2d56_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_4c4d338f2d56_38.conduct = .yes ∧ e.qualification check_4c4d338f2d56_38.aspect check_4c4d338f2d56_38.conduct = .no) :=
  outcomes check_4c4d338f2d56_38 e
example : tests check_4c4d338f2d56_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十一条（节选）　对同一委托事项，必须由两名以上价格鉴证人进行价格鉴证。
义务限定核对·实施方
-/
def check_ea2de79a9e9e_21 : Rule :=
  ⟨"对同一委托事项，必须", .executor, "由两名以上价格鉴证人进行价格鉴证"⟩
theorem rule_ea2de79a9e9e_21 (e : Evidence) :
    (review check_ea2de79a9e9e_21 e = .matched ↔
      e.scope check_ea2de79a9e9e_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea2de79a9e9e_21.conduct = .yes ∧ e.qualification check_ea2de79a9e9e_21.aspect check_ea2de79a9e9e_21.conduct = .yes) ∧
    (review check_ea2de79a9e9e_21 e = .wrongQualification ↔
      e.scope check_ea2de79a9e9e_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea2de79a9e9e_21.conduct = .yes ∧ e.qualification check_ea2de79a9e9e_21.aspect check_ea2de79a9e9e_21.conduct = .no) :=
  outcomes check_ea2de79a9e9e_21 e
example : tests check_ea2de79a9e9e_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
