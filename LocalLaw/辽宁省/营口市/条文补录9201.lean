import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第七十五条（节选）　（四）护理型床位，是指养老机构内部具备满足照料失能老年人服务需求，能够保障其基本生活照料和护理服务功能的床位设施。
分项释义同一对象核对
-/
def check_55da72512b7b_75 : Rule :=
  ⟨"护理型床位", "养老机构内部具备满足照料失能老年人服务需求，能够保障其基本生活照料和护理服务功能", "床位设施", none⟩
theorem rule_55da72512b7b_75 (e : Evidence) :
    positive (review check_55da72512b7b_75 e) ↔ confirmed check_55da72512b7b_75 e :=
  positive_iff check_55da72512b7b_75 e
example : tests check_55da72512b7b_75 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第三条（节选）　本条例所称地热水资源，是指由地质作用形成，赋存于地壳内部温度25℃以上（含25℃）的地下水。
术语与末尾属类同一对象核对
-/
def check_0b88e91d8f22_3 : Rule :=
  ⟨"地热水资源", "由地质作用形成，赋存于地壳内部温度25℃以上（含25℃）", "地下水", none⟩
theorem rule_0b88e91d8f22_3 (e : Evidence) :
    positive (review check_0b88e91d8f22_3 e) ↔ confirmed check_0b88e91d8f22_3 e :=
  positive_iff check_0b88e91d8f22_3 e
example : tests check_0b88e91d8f22_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第三条（节选）　员工制家政服务机构，是指与家政服务人员依法签订劳动合同或者服务协议，与用户签订服务合同，统一安排家政服务人员为用户提供服务，直接支付或者代发家政服务人员劳动报酬，并对家政服务人员进行持续培训管理的家政服务机构。
术语与末尾属类同一对象核对
-/
def check_fe5edb0236a4_3 : Rule :=
  ⟨"员工制家政服务机构", "与家政服务人员依法签订劳动合同或者服务协议，与用户签订服务合同，统一安排家政服务人员为用户提供服务，直接支付或者代发家政服务人员劳动报酬，并对家政服务人员进行持续培训管理", "家政服务机构", none⟩
theorem rule_fe5edb0236a4_3 (e : Evidence) :
    positive (review check_fe5edb0236a4_3 e) ↔ confirmed check_fe5edb0236a4_3 e :=
  positive_iff check_fe5edb0236a4_3 e
example : tests check_fe5edb0236a4_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
