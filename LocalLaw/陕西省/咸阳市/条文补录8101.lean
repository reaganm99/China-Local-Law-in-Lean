import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第七条（节选）　市、库区周边县（市）生态环境行政主管部门应当对本行政区域内饮用水水源保护实施统一监督管理，
对字限定与同案行为核对
-/
def check_02bd70752234_7 : Rule :=
  ⟨"市、库区周边县（市）生态环境行政主管部门", false, .regarding, "本行政区域内饮用水水源保护", "实施", "统一监督管理"⟩
theorem rule_02bd70752234_7 (e : Evidence) :
    review check_02bd70752234_7 e = .matched ↔ confirmed check_02bd70752234_7 e :=
  matched_iff check_02bd70752234_7 e
example : tests check_02bd70752234_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当与同级法院建立常态化协调机制，
与字限定与同案行为核对
-/
def check_5ba6611f49a4_24 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .withParty, "同级法院", "建立", "常态化协调机制"⟩
theorem rule_5ba6611f49a4_24 (e : Evidence) :
    review check_5ba6611f49a4_24 e = .matched ↔ confirmed check_5ba6611f49a4_24 e :=
  matched_iff check_5ba6611f49a4_24 e
example : tests check_5ba6611f49a4_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十六条（节选）　市人民代表大会常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_6cb0dcf265d9_66 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_6cb0dcf265d9_66 (e : Evidence) :
    review check_6cb0dcf265d9_66 e = .matched ↔ confirmed check_6cb0dcf265d9_66 e :=
  matched_iff check_6cb0dcf265d9_66 e
example : tests check_6cb0dcf265d9_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十二条（节选）　本市开展文明单位、文明校园、文明社区、文明村镇、文明家庭等精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，应当将生活垃圾分类实施情况纳入评选标准。
将字限定与同案行为核对
-/
def check_ae5fe15a34b6_12 : Rule :=
  ⟨"本市开展文明单位、文明校园、文明社区、文明村镇、文明家庭等精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，", false, .object, "生活垃圾分类实施情况", "纳入", "评选标准"⟩
theorem rule_ae5fe15a34b6_12 (e : Evidence) :
    review check_ae5fe15a34b6_12 e = .matched ↔ confirmed check_ae5fe15a34b6_12 e :=
  matched_iff check_ae5fe15a34b6_12 e
example : tests check_ae5fe15a34b6_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
