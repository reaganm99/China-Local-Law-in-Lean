import Std

/- 《晋城市太行古堡群保护条例》
晋城市人民代表大会常务委员会 · 索引公布日 2018-12-05，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市太行古堡群保护条例»

/- 原文
第十二条　鼓励古堡所有权人以古堡入股，企业或者个人采用出资、租用等方式，参与古堡的开发利用，并依法享有收益权。
-/

/- 出资参与和收益权。只建模古堡所有权人以古堡入股及企业或个人以出资、租用参与开发利用的列举方式，并保留依法享有收益权的条件。 -/
inductive DevelopmentMeans where
  | castleShare | capital | lease | other

def listedDevelopment (ownerOfCastle enterprise individual participates : Bool)
    (means : DevelopmentMeans) : Bool :=
  participates && (match means with
    | .castleShare => ownerOfCastle
    | .capital | .lease => enterprise || individual
    | .other => false)

def listedReturn (ownerOfCastle enterprise individual participates lawful : Bool)
    (means : DevelopmentMeans) : Bool :=
  listedDevelopment ownerOfCastle enterprise individual participates means && lawful

theorem investmentOrLeaseReturns (owner enterprise individual : Bool) (means : DevelopmentMeans)
    (party : (enterprise || individual) = true)
    (route : means = .capital ∨ means = .lease) :
    listedReturn owner enterprise individual true true means = true := by
  rcases route with rfl | rfl <;> simp [listedReturn, listedDevelopment, party]

example : listedReturn true false false true true .castleShare = true := rfl
example : listedReturn false true false true false .lease = false := rfl

/- 原文
第十三条　鼓励在古堡开展下列经营项目和活动：
（一）文化宣传展览；
（二）传统手工作坊、民间工艺及旅游产品制作；
（三）民俗客栈、饭店；
（四）传统娱乐业及民间艺术表演活动；
（五）民间工艺品依法收藏、交易、展示活动；
（六）其他符合法律法规的活动。
-/

/- 在古堡开展的活动。区分本条列举的一般活动、须依法开展的民间工艺品活动以及其他符合法律法规的活动。 -/
inductive CastleActivity where
  | exhibition | traditionalMaking | innOrRestaurant | traditionalPerformance
  | folkCraftCollectionTradeDisplay | other

def encouragedCastleActivity (inCastle lawful : Bool) (activity : CastleActivity) : Bool :=
  inCastle && (match activity with
    | .folkCraftCollectionTradeDisplay | .other => lawful
    | _ => true)

theorem conditionedActivityRequiresLawfulness (inCastle lawful : Bool) (activity : CastleActivity)
    (kind : activity = .folkCraftCollectionTradeDisplay ∨ activity = .other)
    (encouraged : encouragedCastleActivity inCastle lawful activity = true) : lawful = true := by
  rcases kind with rfl | rfl <;>
    cases inCastle <;> cases lawful <;> simp_all [encouragedCastleActivity]

example : encouragedCastleActivity true true .other = true := rfl
example : encouragedCastleActivity true false .folkCraftCollectionTradeDisplay = false := rfl
example : encouragedCastleActivity false true .exhibition = false := rfl

end LocalLaw.«山西省».«晋城市».«晋城市太行古堡群保护条例»
