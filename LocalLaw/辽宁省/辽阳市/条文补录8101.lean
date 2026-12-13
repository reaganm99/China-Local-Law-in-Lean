import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十四条（节选）　市人民代表大会常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_4aa6790e2e10_74 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_4aa6790e2e10_74 (e : Evidence) :
    review check_4aa6790e2e10_74 e = .matched ↔ confirmed check_4aa6790e2e10_74 e :=
  matched_iff check_4aa6790e2e10_74 e
example : tests check_4aa6790e2e10_74 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第三十三条（节选）　取得建设工程规划许可证的建设项目，建设单位（个人）应当在施工现场醒目位置设置建设工程规划许可公告牌。
在字限定与同案行为核对
-/
def check_bfe44ea86808_33 : Rule :=
  ⟨"取得建设工程规划许可证的建设项目，建设单位（个人）", false, .setting, "施工现场醒目位置", "设置", "建设工程规划许可公告牌"⟩
theorem rule_bfe44ea86808_33 (e : Evidence) :
    review check_bfe44ea86808_33 e = .matched ↔ confirmed check_bfe44ea86808_33 e :=
  matched_iff check_bfe44ea86808_33 e
example : tests check_bfe44ea86808_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十八条（节选）　县(市)区教育行政部门应当对幼儿园教师、卫生保健人员、保育员进行登记管理，
对字限定与同案行为核对
-/
def check_fc7537a5f477_18 : Rule :=
  ⟨"县(市)区教育行政部门", false, .regarding, "幼儿园教师、卫生保健人员、保育员", "进行", "登记管理"⟩
theorem rule_fc7537a5f477_18 (e : Evidence) :
    review check_fc7537a5f477_18 e = .matched ↔ confirmed check_fc7537a5f477_18 e :=
  matched_iff check_fc7537a5f477_18 e
example : tests check_fc7537a5f477_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
