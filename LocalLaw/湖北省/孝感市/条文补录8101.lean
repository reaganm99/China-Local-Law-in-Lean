import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十四条（节选）　确需延期的，应当在期满前三十日内提出申请，
在字限定与同案行为核对
-/
def check_1e8de67a4b4a_34 : Rule :=
  ⟨"确需延期的，", false, .setting, "期满前三十日内", "提出", "申请"⟩
theorem rule_1e8de67a4b4a_34 (e : Evidence) :
    review check_1e8de67a4b4a_34 e = .matched ↔ confirmed check_1e8de67a4b4a_34 e :=
  matched_iff check_1e8de67a4b4a_34 e
example : tests check_1e8de67a4b4a_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十八条（节选）　确需延期的，应当在期满前三十日内提出申请，
在字限定与同案行为核对
-/
def check_1e8de67a4b4a_48 : Rule :=
  ⟨"确需延期的，", false, .setting, "期满前三十日内", "提出", "申请"⟩
theorem rule_1e8de67a4b4a_48 (e : Evidence) :
    review check_1e8de67a4b4a_48 e = .matched ↔ confirmed check_1e8de67a4b4a_48 e :=
  matched_iff check_1e8de67a4b4a_48 e
example : tests check_1e8de67a4b4a_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第四十四条（节选）　市人民政府及其有关部门制定关于府澴河流域保护的政府规章和规范性文件，应当与武汉市、随州市人民政府及其有关部门进行沟通协商。
与字限定与同案行为核对
-/
def check_8876d6ab3c17_44 : Rule :=
  ⟨"市人民政府及其有关部门制定关于府澴河流域保护的政府规章和规范性文件，", false, .withParty, "武汉市、随州市人民政府及其有关部门", "进行", "沟通协商"⟩
theorem rule_8876d6ab3c17_44 (e : Evidence) :
    review check_8876d6ab3c17_44 e = .matched ↔ confirmed check_8876d6ab3c17_44 e :=
  matched_iff check_8876d6ab3c17_44 e
example : tests check_8876d6ab3c17_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第四十五条（节选）　市、县（市、区）人民代表大会常务委员会应当与武汉市、随州市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_8876d6ab3c17_45 : Rule :=
  ⟨"市、县（市、区）人民代表大会常务委员会", false, .withParty, "武汉市、随州市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_8876d6ab3c17_45 (e : Evidence) :
    review check_8876d6ab3c17_45 e = .matched ↔ confirmed check_8876d6ab3c17_45 e :=
  matched_iff check_8876d6ab3c17_45 e
example : tests check_8876d6ab3c17_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
