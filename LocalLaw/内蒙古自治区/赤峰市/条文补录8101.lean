import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十六条（节选）　市、旗县区人民政府及其有关部门，应当对新技术、新产业、新业态、新模式等实行包容审慎监管，
对字限定与同案行为核对
-/
def check_f5e52353b555_36 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门，", false, .regarding, "新技术、新产业、新业态、新模式等", "实行", "包容审慎监管"⟩
theorem rule_f5e52353b555_36 (e : Evidence) :
    review check_f5e52353b555_36 e = .matched ↔ confirmed check_f5e52353b555_36 e :=
  matched_iff check_f5e52353b555_36 e
example : tests check_f5e52353b555_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第三十一条（节选）　因供热企业负责管理的供热设施、供热系统运行管理等原因导致室温不达标的，由供热企业负责，供热企业应当在七十二小时内采取措施保证室温达标。
在字限定与同案行为核对
-/
def check_8cfeb20a30c7_31 : Rule :=
  ⟨"因供热企业负责管理的供热设施、供热系统运行管理等原因导致室温不达标的，由供热企业负责，供热企业", false, .setting, "七十二小时内", "采取", "措施保证室温达标"⟩
theorem rule_8cfeb20a30c7_31 (e : Evidence) :
    review check_8cfeb20a30c7_31 e = .matched ↔ confirmed check_8cfeb20a30c7_31 e :=
  matched_iff check_8cfeb20a30c7_31 e
example : tests check_8cfeb20a30c7_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第四条（节选）　市、旗县区人民政府应当将文明行为促进工作作为精神文明建设和基层社会治理的重要内容，
将字限定与同案行为核对
-/
def check_ca1911cce052_4 : Rule :=
  ⟨"市、旗县区人民政府", false, .object, "文明行为促进工作", "作为", "精神文明建设和基层社会治理的重要内容"⟩
theorem rule_ca1911cce052_4 (e : Evidence) :
    review check_ca1911cce052_4 e = .matched ↔ confirmed check_ca1911cce052_4 e :=
  matched_iff check_ca1911cce052_4 e
example : tests check_ca1911cce052_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十八条（节选）　市、旗县区人民政府文物主管部门应当对辽代都城州城帝陵遗址保护情况进行定期和不定期的巡查。
对字限定与同案行为核对
-/
def check_f4b4f5e90d3d_18 : Rule :=
  ⟨"市、旗县区人民政府文物主管部门", false, .regarding, "辽代都城州城帝陵遗址保护情况", "进行", "定期和不定期的巡查"⟩
theorem rule_f4b4f5e90d3d_18 (e : Evidence) :
    review check_f4b4f5e90d3d_18 e = .matched ↔ confirmed check_f4b4f5e90d3d_18 e :=
  matched_iff check_f4b4f5e90d3d_18 e
example : tests check_f4b4f5e90d3d_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
