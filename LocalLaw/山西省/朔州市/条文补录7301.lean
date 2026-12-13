import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十六条（节选）　本条例所称物业管理，是指业主通过选聘物业服务人，按照物业服务合同约定，对物业进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
定义的属类与限定语核对
-/
def check_038f39fadb8d_66 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务人，按照物业服务合同约定，对物业进行维修、养护、管理，维护相关区域内的环境卫生和秩序", "活动", []⟩
theorem rule_038f39fadb8d_66 (e : Evidence) :
    review check_038f39fadb8d_66 e = .matched ↔ fits check_038f39fadb8d_66 e :=
  matched_iff check_038f39fadb8d_66 e
example : tests check_038f39fadb8d_66 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二条（节选）　本条例所称文明行为，是指遵守法律、法规规定，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动新时代社会文明进步的行为。
定义的属类与限定语核对
-/
def check_6584c37034c1_2 : Rule :=
  ⟨"文明行为", "遵守法律、法规规定，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动新时代社会文明进步", "行为", []⟩
theorem rule_6584c37034c1_2 (e : Evidence) :
    review check_6584c37034c1_2 e = .matched ↔ fits check_6584c37034c1_2 e :=
  matched_iff check_6584c37034c1_2 e
example : tests check_6584c37034c1_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第三条（节选）　本条例所称湿地公园，是指经批准设立，以保护本市湿地生态系统、合理利用湿地资源为目的，按照规定予以保护和管理的特定区域。
定义的属类与限定语核对
-/
def check_e0fcf0415bfe_3 : Rule :=
  ⟨"湿地公园", "经批准设立，以保护本市湿地生态系统、合理利用湿地资源为目的，按照规定予以保护和管理", "特定区域", []⟩
theorem rule_e0fcf0415bfe_3 (e : Evidence) :
    review check_e0fcf0415bfe_3 e = .matched ↔ fits check_e0fcf0415bfe_3 e :=
  matched_iff check_e0fcf0415bfe_3 e
example : tests check_e0fcf0415bfe_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
