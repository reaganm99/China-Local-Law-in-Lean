import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第二十二条（节选）　市、县（市、区）人民政府及文物收藏单位应当对馆藏珍贵文物和汉代画像砖（石）、石刻构件等具有地域特色的文物进行重点保护。
对字限定与同案行为核对
-/
def check_c1b4f83ac9bc_22 : Rule :=
  ⟨"市、县（市、区）人民政府及文物收藏单位", false, .regarding, "馆藏珍贵文物和汉代画像砖（石）、石刻构件等具有地域特色的文物", "进行", "重点保护"⟩
theorem rule_c1b4f83ac9bc_22 (e : Evidence) :
    review check_c1b4f83ac9bc_22 e = .matched ↔ confirmed check_c1b4f83ac9bc_22 e :=
  matched_iff check_c1b4f83ac9bc_22 e
example : tests check_c1b4f83ac9bc_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第八条（节选）　市、县（市）、区林业主管部门应当对月季濒危品种、珍稀品种、特色植株、野生植株等建立档案，
对字限定与同案行为核对
-/
def check_16e515d3cf45_8 : Rule :=
  ⟨"市、县（市）、区林业主管部门", false, .regarding, "月季濒危品种、珍稀品种、特色植株、野生植株等", "建立", "档案"⟩
theorem rule_16e515d3cf45_8 (e : Evidence) :
    review check_16e515d3cf45_8 e = .matched ↔ confirmed check_16e515d3cf45_8 e :=
  matched_iff check_16e515d3cf45_8 e
example : tests check_16e515d3cf45_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
