import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第七条（节选）　编制或者修改城市道路、绿地、水系统、排水防涝等专项规划，应当与海绵城市专项规划相衔接。
与字限定与同案行为核对
-/
def check_a67b02c10b18_7 : Rule :=
  ⟨"编制或者修改城市道路、绿地、水系统、排水防涝等专项规划，", false, .withParty, "海绵城市专项规划", "相衔接", ""⟩
theorem rule_a67b02c10b18_7 (e : Evidence) :
    review check_a67b02c10b18_7 e = .matched ↔ confirmed check_a67b02c10b18_7 e :=
  matched_iff check_a67b02c10b18_7 e
example : tests check_a67b02c10b18_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第二十七条（节选）　兴安县人民政府文物行政主管部门应当对灵渠保护范围及建设控制地带内的古建筑文物进行保护，
对字限定与同案行为核对
-/
def check_7d08e748f54f_27 : Rule :=
  ⟨"兴安县人民政府文物行政主管部门", false, .regarding, "灵渠保护范围及建设控制地带内的古建筑文物", "进行", "保护"⟩
theorem rule_7d08e748f54f_27 (e : Evidence) :
    review check_7d08e748f54f_27 e = .matched ↔ confirmed check_7d08e748f54f_27 e :=
  matched_iff check_7d08e748f54f_27 e
example : tests check_7d08e748f54f_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十三条（节选）　市、兴安县人民政府应当将灵渠列入爱国主义教育、革命传统教育、民族团结教育基地，
将字限定与同案行为核对
-/
def check_7d08e748f54f_33 : Rule :=
  ⟨"市、兴安县人民政府", false, .object, "灵渠", "列入", "爱国主义教育、革命传统教育、民族团结教育基地"⟩
theorem rule_7d08e748f54f_33 (e : Evidence) :
    review check_7d08e748f54f_33 e = .matched ↔ confirmed check_7d08e748f54f_33 e :=
  matched_iff check_7d08e748f54f_33 e
example : tests check_7d08e748f54f_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第九条（节选）　单位、组织和个人可以通过捐赠、资助等方式参与石刻保护工作，
通过字限定与同案行为核对
-/
def check_3054a57c1cae_9 : Rule :=
  ⟨"单位、组织和个人", true, .channel, "捐赠、资助等方式", "参与", "石刻保护工作"⟩
theorem rule_3054a57c1cae_9 (e : Evidence) :
    review check_3054a57c1cae_9 e = .matched ↔ confirmed check_3054a57c1cae_9 e :=
  matched_iff check_3054a57c1cae_9 e
example : tests check_3054a57c1cae_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

end LocalLaw.Supplement
