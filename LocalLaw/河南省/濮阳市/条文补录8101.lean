import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第十四条（节选）　公共资源交易项目单位及其委托的中介机构应当在国家、省指定的媒介和市公共资源交易平台上发布交易公告、公示等交易信息，
在字限定与同案行为核对
-/
def check_93f837e9c1b0_14 : Rule :=
  ⟨"公共资源交易项目单位及其委托的中介机构", false, .setting, "国家、省指定的媒介和市公共资源交易平台上", "发布", "交易公告、公示等交易信息"⟩
theorem rule_93f837e9c1b0_14 (e : Evidence) :
    review check_93f837e9c1b0_14 e = .matched ↔ confirmed check_93f837e9c1b0_14 e :=
  matched_iff check_93f837e9c1b0_14 e
example : tests check_93f837e9c1b0_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第十三条（节选）　卫河流域市、县两级司法机关应当与毗邻的同级司法机关建立健全卫河保护工作的司法协作机制，
与字限定与同案行为核对
-/
def check_ade3587b5d82_13 : Rule :=
  ⟨"卫河流域市、县两级司法机关", false, .withParty, "毗邻的同级司法机关", "建立", "健全卫河保护工作的司法协作机制"⟩
theorem rule_ade3587b5d82_13 (e : Evidence) :
    review check_ade3587b5d82_13 e = .matched ↔ confirmed check_ade3587b5d82_13 e :=
  matched_iff check_ade3587b5d82_13 e
example : tests check_ade3587b5d82_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第十四条（节选）　市、卫河流域县人民代表大会常务委员会应当与焦作市、新乡市、鹤壁市、安阳市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_ade3587b5d82_14 : Rule :=
  ⟨"市、卫河流域县人民代表大会常务委员会", false, .withParty, "焦作市、新乡市、鹤壁市、安阳市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_ade3587b5d82_14 (e : Evidence) :
    review check_ade3587b5d82_14 e = .matched ↔ confirmed check_ade3587b5d82_14 e :=
  matched_iff check_ade3587b5d82_14 e
example : tests check_ade3587b5d82_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十九条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规具体问题的书面请示、询问进行研究，
对字限定与同案行为核对
-/
def check_8197d3d17f94_69 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规具体问题的书面请示、询问", "进行", "研究"⟩
theorem rule_8197d3d17f94_69 (e : Evidence) :
    review check_8197d3d17f94_69 e = .matched ↔ confirmed check_8197d3d17f94_69 e :=
  matched_iff check_8197d3d17f94_69 e
example : tests check_8197d3d17f94_69 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
