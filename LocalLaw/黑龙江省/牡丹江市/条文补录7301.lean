import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第二条（节选）　本条例所称镜泊湖水域，是指南起牡丹江入镜泊湖湖口到西湖岫岸线，北至镜泊湖溢流坝、镜泊山庄、抱月湾及鹿苑岛岸线，西起尔站河口到道士山两侧岸线，东至水产养殖场、大姜窑沟、苇子沟林场、北湖头林场等自然山体、湖叉岸线合围而成的区域。
定义的属类与限定语核对
-/
def check_e1e2cd7aaa95_2 : Rule :=
  ⟨"镜泊湖水域", "南起牡丹江入镜泊湖湖口到西湖岫岸线，北至镜泊湖溢流坝、镜泊山庄、抱月湾及鹿苑岛岸线，西起尔站河口到道士山两侧岸线，东至水产养殖场、大姜窑沟、苇子沟林场、北湖头林场等自然山体、湖叉岸线合围而成", "区域", []⟩
theorem rule_e1e2cd7aaa95_2 (e : Evidence) :
    review check_e1e2cd7aaa95_2 e = .matched ↔ fits check_e1e2cd7aaa95_2 e :=
  matched_iff check_e1e2cd7aaa95_2 e
example : tests check_e1e2cd7aaa95_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
