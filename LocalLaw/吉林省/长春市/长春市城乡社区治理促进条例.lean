import Std

/- 《长春市城乡社区治理促进条例》
长春市人民代表大会常务委员会 · 索引公布日 2022-12-16，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
-/

namespace LocalLaw.«吉林省».«长春市».«长春市城乡社区治理促进条例»

/- 原文
第九条　充分发挥新闻媒体和网络新媒体作用，广泛宣传社区治理创新做法和突出成效，营造全社会关心、支持和参与社区治理的氛围。
-/

/- 全文。发挥新闻媒体和网络新媒体作用，宣传治理做法及突出成效。 -/
def communityPublicity9 (newsMedia newMedia innovationResults outcomes : Bool) : Bool := newsMedia && newMedia && innovationResults && outcomes
theorem communityPublicity9Positive : communityPublicity9 true true true true = true := rfl
example : communityPublicity9 true true true true = true := rfl
example : communityPublicity9 true true true false = false := rfl

/- 原文
第三十三条　城市社区实行网格长、楼栋长、单元长"三长"联动机制。
一般以住宅小区、若干楼院为单元划分网格，并在每个网格设置网格长。
网格内每个楼栋、单元确定一名楼栋长、单元长。
-/

/- 全文。城市社区三长联动，各网格设网格长，每栋及每单元分别确定一名负责人。 -/
def urbanGridCoordination33 (urbanCommunity gridLeader eachBuildingOneLeader eachUnitOneLeader : Bool) : Bool := urbanCommunity && gridLeader && eachBuildingOneLeader && eachUnitOneLeader
theorem urbanGridCoordination33Positive : urbanGridCoordination33 true true true true = true := rfl
example : urbanGridCoordination33 true true true true = true := rfl
example : urbanGridCoordination33 true true true false = false := rfl

/- 原文
第三十八条　农村社区实行"网格长+村民代表"制度，原则上一个村民小组划分为一个网格。
农村社区网格长一般由村党组织成员、村民委员会成员或者村民小组长担任，联系若干村民代表，每名村民代表联系若干户村民。
-/

/- 全文。农村社区原则按村民小组划分，网格长通常由所列主体担任并联系代表，代表联系村民户。 -/
def ruralGridDefault38 (ruralCommunity oneGridOneVillagerGroup partyMember committeeMember groupLeader connectsRepresentatives representativesConnectHouseholds : Bool) : Bool := ruralCommunity && oneGridOneVillagerGroup && (partyMember || committeeMember || groupLeader) && connectsRepresentatives && representativesConnectHouseholds
theorem ruralGridDefault38Positive : ruralGridDefault38 true true false true false true true = true := rfl
example : ruralGridDefault38 true true false true false true true = true := rfl
example : ruralGridDefault38 true true false false false true true = false := rfl

/- 原文
第三十九条　本章关于城市社区网格长和楼栋长、单元长职责、工作机制、激励措施的规定，适用于农村社区网格长和村民代表。
-/

/- 全文。城市社区网格长等职责、机制和激励规定适用于农村网格长与村民代表。 -/
def crossApplyUrbanGridRules39 (ruralGridLeader villagerRepresentative duties mechanism incentives : Bool) : Bool := (ruralGridLeader || villagerRepresentative) && (duties || mechanism || incentives)
theorem crossApplyUrbanGridRules39Positive : crossApplyUrbanGridRules39 false true false true false = true := rfl
example : crossApplyUrbanGridRules39 false true false true false = true := rfl
example : crossApplyUrbanGridRules39 false true false false false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市城乡社区治理促进条例»
