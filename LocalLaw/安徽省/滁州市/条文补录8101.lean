import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第三十一条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_9138bc4f11fe_31 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_9138bc4f11fe_31 (e : Evidence) :
    review check_9138bc4f11fe_31 e = .matched ↔ confirmed check_9138bc4f11fe_31 e :=
  matched_iff check_9138bc4f11fe_31 e
example : tests check_9138bc4f11fe_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其有关部门、企事业单位应当与人民法院建立健全信息共享机制，
与字限定与同案行为核对
-/
def check_3a4a2cfe2c46_45 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、企事业单位", false, .withParty, "人民法院", "建立", "健全信息共享机制"⟩
theorem rule_3a4a2cfe2c46_45 (e : Evidence) :
    review check_3a4a2cfe2c46_45 e = .matched ↔ confirmed check_3a4a2cfe2c46_45 e :=
  matched_iff check_3a4a2cfe2c46_45 e
example : tests check_3a4a2cfe2c46_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十二条（节选）　村（居）民委员会、业主委员会、行业协会等在依法组织制定的村规民约、居民公约、业主规约、行业协会章程中，应当对文明行为有关内容进行约定，
对字限定与同案行为核对
-/
def check_1b32cbeff3d9_22 : Rule :=
  ⟨"村（居）民委员会、业主委员会、行业协会等在依法组织制定的村规民约、居民公约、业主规约、行业协会章程中，", false, .regarding, "文明行为有关内容", "进行", "约定"⟩
theorem rule_1b32cbeff3d9_22 (e : Evidence) :
    review check_1b32cbeff3d9_22 e = .matched ↔ confirmed check_1b32cbeff3d9_22 e :=
  matched_iff check_1b32cbeff3d9_22 e
example : tests check_1b32cbeff3d9_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
