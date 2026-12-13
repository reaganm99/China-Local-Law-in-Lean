import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第三条（节选）　非机动车停放区，是指依法设置的供非机动车停放的区域。
术语与末尾属类同一对象核对
-/
def check_7678dc79ca7b_3 : Rule :=
  ⟨"非机动车停放区", "依法设置的供非机动车停放", "区域", none⟩
theorem rule_7678dc79ca7b_3 (e : Evidence) :
    positive (review check_7678dc79ca7b_3 e) ↔ confirmed check_7678dc79ca7b_3 e :=
  positive_iff check_7678dc79ca7b_3 e
example : tests check_7678dc79ca7b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第三条（节选）　本条例所称工业固体废物，是指在工业生产过程中产生的一般工业固体废物。
术语与末尾属类同一对象核对
-/
def check_5a84f254ab96_3 : Rule :=
  ⟨"工业固体废物", "在工业生产过程中产生", "一般工业固体废物", none⟩
theorem rule_5a84f254ab96_3 (e : Evidence) :
    positive (review check_5a84f254ab96_3 e) ↔ confirmed check_5a84f254ab96_3 e :=
  positive_iff check_5a84f254ab96_3 e
example : tests check_5a84f254ab96_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第三条（节选）　本条例所称工业遗产，是指能够反映本市工业发展历程，具有较高历史价值、科技价值、社会价值和艺术价值，经批准公布的工业遗存。
术语与末尾属类同一对象核对
-/
def check_5d52a1278cf9_3 : Rule :=
  ⟨"工业遗产", "能够反映本市工业发展历程，具有较高历史价值、科技价值、社会价值和艺术价值，经批准公布", "工业遗存", none⟩
theorem rule_5d52a1278cf9_3 (e : Evidence) :
    positive (review check_5d52a1278cf9_3 e) ↔ confirmed check_5d52a1278cf9_3 e :=
  positive_iff check_5d52a1278cf9_3 e
example : tests check_5d52a1278cf9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
