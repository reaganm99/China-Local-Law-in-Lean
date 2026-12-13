import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十一条（节选）　流动餐车经营者应当在食品加工制作场所公示流动餐车备案登记卡，
在字限定与同案行为核对
-/
def check_0cfe4cb3aca7_11 : Rule :=
  ⟨"流动餐车经营者", false, .setting, "食品加工制作场所", "公示", "流动餐车备案登记卡"⟩
theorem rule_0cfe4cb3aca7_11 (e : Evidence) :
    review check_0cfe4cb3aca7_11 e = .matched ↔ confirmed check_0cfe4cb3aca7_11 e :=
  matched_iff check_0cfe4cb3aca7_11 e
example : tests check_0cfe4cb3aca7_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六十二条（节选）　市人民代表大会常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_eda75d09a9c1_62 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_eda75d09a9c1_62 (e : Evidence) :
    review check_eda75d09a9c1_62 e = .matched ↔ confirmed check_eda75d09a9c1_62 e :=
  matched_iff check_eda75d09a9c1_62 e
example : tests check_eda75d09a9c1_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第八条（节选）　市、县（市、区）人民政府应当与周边市、县人民政府建立大气污染防治会商协作机制，
与字限定与同案行为核对
-/
def check_9baf11b4df71_8 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .withParty, "周边市、县人民政府", "建立", "大气污染防治会商协作机制"⟩
theorem rule_9baf11b4df71_8 (e : Evidence) :
    review check_9baf11b4df71_8 e = .matched ↔ confirmed check_9baf11b4df71_8 e :=
  matched_iff check_9baf11b4df71_8 e
example : tests check_9baf11b4df71_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十一条（节选）　对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，文化主管部门应当为代表性传承人提供必要的展示展演场所，
为字限定与同案行为核对
-/
def check_1a8d9de1585a_31 : Rule :=
  ⟨"对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，文化主管部门", false, .forParty, "代表性传承人", "提供", "必要的展示展演场所"⟩
theorem rule_1a8d9de1585a_31 (e : Evidence) :
    review check_1a8d9de1585a_31 e = .matched ↔ confirmed check_1a8d9de1585a_31 e :=
  matched_iff check_1a8d9de1585a_31 e
example : tests check_1a8d9de1585a_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
