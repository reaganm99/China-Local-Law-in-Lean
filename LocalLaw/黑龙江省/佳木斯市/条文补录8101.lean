import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_90be3d8a3bbb_13 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "其他设区的市", "建立", "区域协同立法工作机制"⟩
theorem rule_90be3d8a3bbb_13 (e : Evidence) :
    review check_90be3d8a3bbb_13 e = .matched ↔ confirmed check_90be3d8a3bbb_13 e :=
  matched_iff check_90be3d8a3bbb_13 e
example : tests check_90be3d8a3bbb_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十五条（节选）　常务委员会法制工作机构可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_90be3d8a3bbb_65 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_90be3d8a3bbb_65 (e : Evidence) :
    review check_90be3d8a3bbb_65 e = .matched ↔ confirmed check_90be3d8a3bbb_65 e :=
  matched_iff check_90be3d8a3bbb_65 e
example : tests check_90be3d8a3bbb_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十七条（节选）　市、县（市、区）精神文明建设指导委员会在开展群众性精神文明创建活动先进典型评选表彰中，应当将文明行为促进工作和文明行为表现情况纳入推选条件、评选标准。
将字限定与同案行为核对
-/
def check_13543cb89a2a_17 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会在开展群众性精神文明创建活动先进典型评选表彰中，", false, .object, "文明行为促进工作和文明行为表现情况", "纳入", "推选条件、评选标准"⟩
theorem rule_13543cb89a2a_17 (e : Evidence) :
    review check_13543cb89a2a_17 e = .matched ↔ confirmed check_13543cb89a2a_17 e :=
  matched_iff check_13543cb89a2a_17 e
example : tests check_13543cb89a2a_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第六十一条（节选）　建设单位应当在小区显著位置设置公示栏（板），
在字限定与同案行为核对
-/
def check_1e496df3e292_61 : Rule :=
  ⟨"建设单位", false, .setting, "小区显著位置", "设置", "公示栏（板）"⟩
theorem rule_1e496df3e292_61 (e : Evidence) :
    review check_1e496df3e292_61 e = .matched ↔ confirmed check_1e496df3e292_61 e :=
  matched_iff check_1e496df3e292_61 e
example : tests check_1e496df3e292_61 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
