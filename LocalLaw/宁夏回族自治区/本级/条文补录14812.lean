import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十三条（节选）　伪造、冒用他人厂名、厂址或者其他侵权行为的产品，产品质量监督管理部门可以将样品送交被侵权者进行鉴定和举证，
将字限定与同案行为核对
-/
def check_1b117e7da3da_13 : Rule :=
  ⟨"伪造、冒用他人厂名、厂址或者其他侵权行为的产品，产品质量监督管理部门", true, .object, "样品", "送交", "被侵权者进行鉴定和举证"⟩
theorem rule_1b117e7da3da_13 (e : Evidence) :
    review check_1b117e7da3da_13 e = .matched ↔ confirmed check_1b117e7da3da_13 e :=
  matched_iff check_1b117e7da3da_13 e
example : tests check_1b117e7da3da_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十三条（节选）　签订劳动合同的用人单位和使用劳动者的单位不一致的，用人单位可以与实际使用劳动者的单位签订协议，
与字限定与同案行为核对
-/
def check_99e644f36e45_23 : Rule :=
  ⟨"签订劳动合同的用人单位和使用劳动者的单位不一致的，用人单位", true, .withParty, "实际使用劳动者的单位", "签订", "协议"⟩
theorem rule_99e644f36e45_23 (e : Evidence) :
    review check_99e644f36e45_23 e = .matched ↔ confirmed check_99e644f36e45_23 e :=
  matched_iff check_99e644f36e45_23 e
example : tests check_99e644f36e45_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十一条（节选）　法律援助中心、律师事务所的执业律师，应当为符合法律援助条件的未成年人提供法律援助，
为字限定与同案行为核对
-/
def check_73080d1649fa_31 : Rule :=
  ⟨"法律援助中心、律师事务所的执业律师，", false, .forParty, "符合法律援助条件的未成年人", "提供", "法律援助"⟩
theorem rule_73080d1649fa_31 (e : Evidence) :
    review check_73080d1649fa_31 e = .matched ↔ confirmed check_73080d1649fa_31 e :=
  matched_iff check_73080d1649fa_31 e
example : tests check_73080d1649fa_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
