import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，倡导绿色环保，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_eb4b1286092b_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，倡导绿色环保，推动社会文明进步", "行为", []⟩
theorem rule_eb4b1286092b_3 (e : Evidence) :
    review check_eb4b1286092b_3 e = .matched ↔ fits check_eb4b1286092b_3 e :=
  matched_iff check_eb4b1286092b_3 e
example : tests check_eb4b1286092b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三条（节选）　本条例所称农高区，是指国务院批复划定的，本市行政区域内纳入国家农业高新技术产业示范区范畴管理并享受相关政策的区域。
定义的属类与限定语核对
-/
def check_35dabc10bc83_3 : Rule :=
  ⟨"农高区", "国务院批复划定的，本市行政区域内纳入国家农业高新技术产业示范区范畴管理并享受相关政策", "区域", []⟩
theorem rule_35dabc10bc83_3 (e : Evidence) :
    review check_35dabc10bc83_3 e = .matched ↔ fits check_35dabc10bc83_3 e :=
  matched_iff check_35dabc10bc83_3 e
example : tests check_35dabc10bc83_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
