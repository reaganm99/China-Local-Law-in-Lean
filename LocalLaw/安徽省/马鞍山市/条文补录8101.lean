import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第三十一条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_314279e63fed_31 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_314279e63fed_31 (e : Evidence) :
    review check_314279e63fed_31 e = .matched ↔ confirmed check_314279e63fed_31 e :=
  matched_iff check_314279e63fed_31 e
example : tests check_314279e63fed_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十一条（节选）　老旧小区周边的公共停车设施和道路停车泊位，可以对居民实施优惠。
对字限定与同案行为核对
-/
def check_c77c1758e643_11 : Rule :=
  ⟨"老旧小区周边的公共停车设施和道路停车泊位，", true, .regarding, "居民", "实施", "优惠"⟩
theorem rule_c77c1758e643_11 (e : Evidence) :
    review check_c77c1758e643_11 e = .matched ↔ confirmed check_c77c1758e643_11 e :=
  matched_iff check_c77c1758e643_11 e
example : tests check_c77c1758e643_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十五条（节选）　市、县（区）人民政府和开发区（园区）管委会应当将市政公用海绵城市建设项目运行和维护管理费用纳入本级政府财政年度预算。
将字限定与同案行为核对
-/
def check_b3a2da714978_25 : Rule :=
  ⟨"市、县（区）人民政府和开发区（园区）管委会", false, .object, "市政公用海绵城市建设项目运行和维护管理费用", "纳入", "本级政府财政年度预算"⟩
theorem rule_b3a2da714978_25 (e : Evidence) :
    review check_b3a2da714978_25 e = .matched ↔ confirmed check_b3a2da714978_25 e :=
  matched_iff check_b3a2da714978_25 e
example : tests check_b3a2da714978_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第十四条（节选）　电梯施工单位应当在交付使用前采取措施保障电梯安全。
在字限定与同案行为核对
-/
def check_65c545c4f346_14 : Rule :=
  ⟨"电梯施工单位", false, .setting, "交付使用前", "采取", "措施保障电梯安全"⟩
theorem rule_65c545c4f346_14 (e : Evidence) :
    review check_65c545c4f346_14 e = .matched ↔ confirmed check_65c545c4f346_14 e :=
  matched_iff check_65c545c4f346_14 e
example : tests check_65c545c4f346_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
