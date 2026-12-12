import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第三十三条（节选）　车辆停放应当整齐有序，不得影响道路通行和市容环境秩序。
同案履行及禁止核对
-/
def check_b1f0c753829c_33 : Rule :=
  ⟨"车辆停放应当", "整齐有序", "不得", "影响道路通行和市容环境秩序", .mustNot⟩
theorem rule_b1f0c753829c_33 (e : Evidence) :
    review check_b1f0c753829c_33 e = .met ↔ complete check_b1f0c753829c_33 e :=
  met_iff check_b1f0c753829c_33 e
example : tests check_b1f0c753829c_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四条（节选）　促进城市国际化，应当遵守法律、法规，遵循国际通行规则。
并列行动分别核对
-/
def check_7ab13944d29f_4 : Rule :=
  ⟨"促进城市国际化，应当", "遵守法律、法规", "", "遵循国际通行规则", .must⟩
theorem rule_7ab13944d29f_4 (e : Evidence) :
    review check_7ab13944d29f_4 e = .met ↔ complete check_7ab13944d29f_4 e :=
  met_iff check_7ab13944d29f_4 e
example : tests check_7ab13944d29f_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十五条（节选）　城市国际化促进工作应当纳入国民经济和社会发展规划以及年度计划，并且与精致城市建设规划等各类规划相衔接、相协调。
同案两步履行核对
-/
def check_7ab13944d29f_45 : Rule :=
  ⟨"城市国际化促进工作应当", "纳入国民经济和社会发展规划以及年度计划", "并且", "与精致城市建设规划等各类规划相衔接、相协调", .must⟩
theorem rule_7ab13944d29f_45 (e : Evidence) :
    review check_7ab13944d29f_45 e = .met ↔ complete check_7ab13944d29f_45 e :=
  met_iff check_7ab13944d29f_45 e
example : tests check_7ab13944d29f_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十四条（节选）　城市风貌保护项目的修复、修缮，应当保持原有风貌特色，不得改变其原有格局、体量、风格、形态以及相应的地形地貌等。
同案履行及禁止核对
-/
def check_aa6d0d64f364_44 : Rule :=
  ⟨"城市风貌保护项目的修复、修缮，应当", "保持原有风貌特色", "不得", "改变其原有格局、体量、风格、形态以及相应的地形地貌等", .mustNot⟩
theorem rule_aa6d0d64f364_44 (e : Evidence) :
    review check_aa6d0d64f364_44 e = .met ↔ complete check_aa6d0d64f364_44 e :=
  met_iff check_aa6d0d64f364_44 e
example : tests check_aa6d0d64f364_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十五条（节选）　穿越航道的船舶，应当确保安全，不得有妨碍正在航道内航行船舶通行的行为。
同案履行及禁止核对
-/
def check_8fc48d1f0467_25 : Rule :=
  ⟨"穿越航道的船舶，应当", "确保安全", "不得", "有妨碍正在航道内航行船舶通行的行为", .mustNot⟩
theorem rule_8fc48d1f0467_25 (e : Evidence) :
    review check_8fc48d1f0467_25 e = .met ↔ complete check_8fc48d1f0467_25 e :=
  met_iff check_8fc48d1f0467_25 e
example : tests check_8fc48d1f0467_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
