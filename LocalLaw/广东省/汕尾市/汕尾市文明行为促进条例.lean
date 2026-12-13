import Std

/- 《汕尾市文明行为促进条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市文明行为促进条例»

/- 原文
第三十八条　本条例所称“汕尾善文化”，是指对汕尾红色文化、传统人文历史和地域文化特征的综合和凝练，包括：为了国家富强与民族复兴的“大善”，为了社会进步与事业发展的“中善”，见义勇为、助人为乐的“小善”和遍布身边、触手可及的“微善”。
-/

/- 汕尾善文化的列举分类。将条文列举的善行目的、行为或特征归入大善、中善、小善、微善。 -/
inductive GoodDeedDescription where
  | nationalProsperityAndRevival | socialProgressAndDevelopment
  | righteousCourage | helpingOthers | withinEverydayReach

inductive GoodDeedCategory where
  | great | intermediate | small | micro
  deriving DecidableEq

def goodDeedCategory (description : GoodDeedDescription) : GoodDeedCategory :=
  match description with
  | .nationalProsperityAndRevival => .great
  | .socialProgressAndDevelopment => .intermediate
  | .righteousCourage | .helpingOthers => .small
  | .withinEverydayReach => .micro

theorem courageAndSocialProgressHaveSpecifiedCategories :
    goodDeedCategory .righteousCourage = .small ∧
    goodDeedCategory .socialProgressAndDevelopment = .intermediate := by decide

example : goodDeedCategory .withinEverydayReach = .micro := by decide
example : goodDeedCategory .helpingOthers ≠ .great := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市文明行为促进条例»
