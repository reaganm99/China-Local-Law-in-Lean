import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十四条（节选）　主席团常务主席可以在必要时召开各代表团团长会议，
在字限定与同案行为核对
-/
def check_0bcc604ae9f4_34 : Rule :=
  ⟨"主席团常务主席", true, .setting, "必要时", "召开", "各代表团团长会议"⟩
theorem rule_0bcc604ae9f4_34 (e : Evidence) :
    review check_0bcc604ae9f4_34 e = .matched ↔ confirmed check_0bcc604ae9f4_34 e :=
  matched_iff check_0bcc604ae9f4_34 e
example : tests check_0bcc604ae9f4_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第八十二条（节选）　法制工作委员会可以对有关具体问题的地方性法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_0bcc604ae9f4_82 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关具体问题的地方性法规询问", "进行", "研究予以答复"⟩
theorem rule_0bcc604ae9f4_82 (e : Evidence) :
    review check_0bcc604ae9f4_82 e = .matched ↔ confirmed check_0bcc604ae9f4_82 e :=
  matched_iff check_0bcc604ae9f4_82 e
example : tests check_0bcc604ae9f4_82 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十四条（节选）　自然资源部门应当将本市非物质文化遗产经典性元素和标志性符号纳入城乡规划和城市设计，
将字限定与同案行为核对
-/
def check_343f08b9059a_14 : Rule :=
  ⟨"自然资源部门", false, .object, "本市非物质文化遗产经典性元素和标志性符号", "纳入", "城乡规划和城市设计"⟩
theorem rule_343f08b9059a_14 (e : Evidence) :
    review check_343f08b9059a_14 e = .matched ↔ confirmed check_343f08b9059a_14 e :=
  matched_iff check_343f08b9059a_14 e
example : tests check_343f08b9059a_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
