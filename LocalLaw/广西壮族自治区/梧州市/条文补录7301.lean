import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第四十二条（节选）　本条例所称的养犬人，是指饲养犬只的单位和个人。
定义的列明主体择一核对
-/
def check_de6a1a24cc7b_42 : Rule :=
  ⟨"养犬人", "饲养犬只", "单位", ["个人"]⟩
theorem rule_de6a1a24cc7b_42 (e : Evidence) :
    review check_de6a1a24cc7b_42 e = .matched ↔ fits check_de6a1a24cc7b_42 e :=
  matched_iff check_de6a1a24cc7b_42 e
example : tests check_de6a1a24cc7b_42 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第三条（节选）　本条例所称农贸市场开办者，是指投资开办农贸市场或者从事农贸市场经营管理的自然人、法人和非法人组织。
定义的列明主体择一核对
-/
def check_9ea75464c5aa_3 : Rule :=
  ⟨"农贸市场开办者", "投资开办农贸市场或者从事农贸市场经营管理", "自然人", ["法人", "非法人组织"]⟩
theorem rule_9ea75464c5aa_3 (e : Evidence) :
    review check_9ea75464c5aa_3 e = .matched ↔ fits check_9ea75464c5aa_3 e :=
  matched_iff check_9ea75464c5aa_3 e
example : tests check_9ea75464c5aa_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第二条（节选）　本规定所称的电动车停放充电场所是指具备电动车停放或者充电使用功能的场所。
定义的属类与限定语核对
-/
def check_7bceff74030e_2 : Rule :=
  ⟨"电动车停放充电场所", "具备电动车停放或者充电使用功能", "场所", []⟩
theorem rule_7bceff74030e_2 (e : Evidence) :
    review check_7bceff74030e_2 e = .matched ↔ fits check_7bceff74030e_2 e :=
  matched_iff check_7bceff74030e_2 e
example : tests check_7bceff74030e_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
