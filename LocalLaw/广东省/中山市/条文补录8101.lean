import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六十九条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题询问予以答复，
对字限定与同案行为核对
-/
def check_b88b5d80b6ad_69 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题询问", "予以", "答复"⟩
theorem rule_b88b5d80b6ad_69 (e : Evidence) :
    review check_b88b5d80b6ad_69 e = .matched ↔ confirmed check_b88b5d80b6ad_69 e :=
  matched_iff check_b88b5d80b6ad_69 e
example : tests check_b88b5d80b6ad_69 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第九条（节选）　产生工业固体废物的单位和其他生产经营者，应当将工业固体废物减量和综合利用工作纳入生产经营管理计划，
将字限定与同案行为核对
-/
def check_1d254aee1dd1_9 : Rule :=
  ⟨"产生工业固体废物的单位和其他生产经营者，", false, .object, "工业固体废物减量和综合利用工作", "纳入", "生产经营管理计划"⟩
theorem rule_1d254aee1dd1_9 (e : Evidence) :
    review check_1d254aee1dd1_9 e = .matched ↔ confirmed check_1d254aee1dd1_9 e :=
  matched_iff check_1d254aee1dd1_9 e
example : tests check_1d254aee1dd1_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十六条（节选）　镇人民政府、街道办事处应当对本辖区内的公共排水设施运营维护情况进行监督和评价，
对字限定与同案行为核对
-/
def check_90f6773ccffc_36 : Rule :=
  ⟨"镇人民政府、街道办事处", false, .regarding, "本辖区内的公共排水设施运营维护情况", "进行", "监督和评价"⟩
theorem rule_90f6773ccffc_36 (e : Evidence) :
    review check_90f6773ccffc_36 e = .matched ↔ confirmed check_90f6773ccffc_36 e :=
  matched_iff check_90f6773ccffc_36 e
example : tests check_90f6773ccffc_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
