import Std

/- 《承德市非物质文化遗产保护与利用条例》
承德市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
-/

namespace LocalLaw.«河北省».«承德市».«承德市非物质文化遗产保护与利用条例»

/- 原文
第二条　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的相关规定。
-/

/- 第二条相关实物与场所的文物保护规则。属于非物质文化遗产组成部分的相关实物或场所，凡属文物，适用文物保护法律法规的相关规定 -/
def article2ApplyRelicLaw (physicalObject place heritageComponent culturalRelic : Bool) : Prop :=
  (physicalObject = true ∨ place = true) ∧ heritageComponent = true ∧ culturalRelic = true

theorem article2RelicLawIff (object place component relic : Bool) :
    article2ApplyRelicLaw object place component relic ↔
      (object = true ∨ place = true) ∧ component = true ∧ relic = true :=
  Iff.rfl

example : article2ApplyRelicLaw false true true true := by
  unfold article2ApplyRelicLaw
  decide

example : ¬ article2ApplyRelicLaw true false true false := by
  unfold article2ApplyRelicLaw
  decide

/- 原文
第十一条　市、县级人民政府旅游和文化主管部门依法认定非物质文化遗产代表性项目的代表性传承人，支持非物质文化遗产代表性项目的代表性传承人开展传承、传播活动，保护代表性传承人的权利，督促履行代表性传承人义务。
-/

/- 第十一条代表性传承人的传承和传播活动支持。市级或县级人民政府旅游和文化主管部门支持非物质文化遗产代表性项目的代表性传承人开展传承、传播活动 -/
def article11MustSupport (municipalAuthority countyAuthority representativeProject
    representativeBearer transmission dissemination : Bool) : Prop :=
  (municipalAuthority = true ∨ countyAuthority = true) ∧
    representativeProject = true ∧ representativeBearer = true ∧
    (transmission = true ∨ dissemination = true)

theorem article11SupportIff (municipal county project bearer transmission dissemination : Bool) :
    article11MustSupport municipal county project bearer transmission dissemination ↔
      (municipal = true ∨ county = true) ∧ project = true ∧ bearer = true ∧
      (transmission = true ∨ dissemination = true) :=
  Iff.rfl

example : article11MustSupport false true true true false true := by
  unfold article11MustSupport
  decide

example : ¬ article11MustSupport true false true false true false := by
  unfold article11MustSupport
  decide

end LocalLaw.«河北省».«承德市».«承德市非物质文化遗产保护与利用条例»
