import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第八条（节选）　商品销售场所对非超薄塑料购物袋应当依法明码标价。
义务限定核对·依据或标准
-/
def check_2d1ca9f2a705_8 : Rule :=
  ⟨"商品销售场所对非超薄塑料购物袋应当", .basis, "依法明码标价"⟩
theorem rule_2d1ca9f2a705_8 (e : Evidence) :
    (review check_2d1ca9f2a705_8 e = .matched ↔
      e.scope check_2d1ca9f2a705_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_2d1ca9f2a705_8.conduct = .yes ∧ e.qualification check_2d1ca9f2a705_8.aspect check_2d1ca9f2a705_8.conduct = .yes) ∧
    (review check_2d1ca9f2a705_8 e = .wrongQualification ↔
      e.scope check_2d1ca9f2a705_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_2d1ca9f2a705_8.conduct = .yes ∧ e.qualification check_2d1ca9f2a705_8.aspect check_2d1ca9f2a705_8.conduct = .no) :=
  outcomes check_2d1ca9f2a705_8 e
example : tests check_2d1ca9f2a705_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第二十四条（节选）　有条件的机关、企业事业单位专用停车场应当向社会免费开放。
义务限定核对·接收方
-/
def check_a19eb95e29a2_24 : Rule :=
  ⟨"有条件的机关、企业事业单位专用停车场应当", .recipient, "向社会免费开放"⟩
theorem rule_a19eb95e29a2_24 (e : Evidence) :
    (review check_a19eb95e29a2_24 e = .matched ↔
      e.scope check_a19eb95e29a2_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_a19eb95e29a2_24.conduct = .yes ∧ e.qualification check_a19eb95e29a2_24.aspect check_a19eb95e29a2_24.conduct = .yes) ∧
    (review check_a19eb95e29a2_24 e = .wrongQualification ↔
      e.scope check_a19eb95e29a2_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_a19eb95e29a2_24.conduct = .yes ∧ e.qualification check_a19eb95e29a2_24.aspect check_a19eb95e29a2_24.conduct = .no) :=
  outcomes check_a19eb95e29a2_24 e
example : tests check_a19eb95e29a2_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第三十条（节选）　业主大会作出的决定事项应当以书面形式在物业服务区域内显著位置公告。
义务限定核对·行为方式
-/
def check_6ce3c5d2fad8_30 : Rule :=
  ⟨"业主大会作出的决定事项应当", .means, "以书面形式在物业服务区域内显著位置公告"⟩
theorem rule_6ce3c5d2fad8_30 (e : Evidence) :
    (review check_6ce3c5d2fad8_30 e = .matched ↔
      e.scope check_6ce3c5d2fad8_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ce3c5d2fad8_30.conduct = .yes ∧ e.qualification check_6ce3c5d2fad8_30.aspect check_6ce3c5d2fad8_30.conduct = .yes) ∧
    (review check_6ce3c5d2fad8_30 e = .wrongQualification ↔
      e.scope check_6ce3c5d2fad8_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ce3c5d2fad8_30.conduct = .yes ∧ e.qualification check_6ce3c5d2fad8_30.aspect check_6ce3c5d2fad8_30.conduct = .no) :=
  outcomes check_6ce3c5d2fad8_30 e
example : tests check_6ce3c5d2fad8_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
