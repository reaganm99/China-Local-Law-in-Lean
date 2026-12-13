import Std

/- 《马鞍山市养犬管理条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-10-08
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市养犬管理条例»

/- 原文
第八条　任何单位和个人对于违法养犬行为有权进行制止和劝阻，并可以通过12345、110电话和数字城管投诉和举报。
-/

/- 单位和个人对违法养犬行为的投诉举报渠道。单位和个人可通过12345电话、110电话或数字城管投诉举报违法养犬行为。 -/
inductive DogKeepingReportChannel
  | hotline12345
  | hotline110
  | digitalUrbanManagement
  | other
  deriving DecidableEq

def listedDogKeepingReportChannel : DogKeepingReportChannel → Bool
  | .hotline12345 | .hotline110 | .digitalUrbanManagement => true
  | .other => false

def listedDogKeepingReportAllowed
    (unlawfulDogKeeping : Bool) (channel : DogKeepingReportChannel) : Bool :=
  unlawfulDogKeeping && listedDogKeepingReportChannel channel

theorem listedChannelAvailableForUnlawfulDogKeepingReport
    (unlawfulDogKeeping : Bool) (channel : DogKeepingReportChannel)
    (hConduct : unlawfulDogKeeping = true)
    (hChannel : channel = .hotline12345 ∨ channel = .hotline110 ∨
      channel = .digitalUrbanManagement) :
    listedDogKeepingReportAllowed unlawfulDogKeeping channel = true := by
  rcases hChannel with h | h | h <;>
    simp [listedDogKeepingReportAllowed, listedDogKeepingReportChannel, hConduct, h]

example : listedDogKeepingReportAllowed true .hotline12345 = true := by decide
example : listedDogKeepingReportAllowed true .other = false := by decide
example : listedDogKeepingReportAllowed false .digitalUrbanManagement = false := by decide

/- 原文
第二十四条　从事犬只养殖、销售、诊疗、美容等经营活动的，应当符合有关法律、法规规定的条件，依法办理工商登记、防疫、检疫等有关手续，不得影响公共秩序、市容环境卫生和他人正常生活，并如实记录犬只的品种、数量和流向，接受管理部门的监督检查。
禁止在重点管理区从事犬只经营性养殖活动。
-/

/- 第二款规定的重点管理区犬只经营性养殖活动。重点管理区禁止从事犬只经营性养殖活动。 -/
def dogBreedingProhibitedBySecondParagraph
    (inKeyManagementArea dogBreeding forBusiness : Bool) : Bool :=
  inKeyManagementArea && dogBreeding && forBusiness

theorem keyManagementAreaProhibitsCommercialDogBreeding
    (inKeyManagementArea dogBreeding forBusiness : Bool)
    (hArea : inKeyManagementArea = true) (hBreeding : dogBreeding = true)
    (hBusiness : forBusiness = true) :
    dogBreedingProhibitedBySecondParagraph inKeyManagementArea dogBreeding forBusiness = true := by
  simp [dogBreedingProhibitedBySecondParagraph, hArea, hBreeding, hBusiness]

example : dogBreedingProhibitedBySecondParagraph true true true = true := by decide
example : dogBreedingProhibitedBySecondParagraph false true true = false := by decide
example : dogBreedingProhibitedBySecondParagraph true true false = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市养犬管理条例»


/- 《马鞍山市养犬管理条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-10-08
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市养犬管理条例».Extra9

/- 原文
第九条　本市行政区域内，对犬只依法实行狂犬病免疫制度。犬只犬龄满三个月或者免疫间隔期满前，养犬人应当携带犬只到犬只免疫点进行狂犬病疫苗免疫接种，取得犬只狂犬病免疫证明。
-/

/- 本市行政区域内犬只的养犬人。犬龄满三个月或免疫间隔即将届满时，养犬人须取得犬只狂犬病免疫证明。仅建模证明义务。 -/
def «犬只免疫证明应取得» («在本市» : Bool) («犬龄月数» : Nat)
    («免疫间隔即将届满» : Bool) : Prop :=
  «在本市» = true ∧ (3 ≤ «犬龄月数» ∨ «免疫间隔即将届满» = true)

theorem certificate_due_at_three_months :
    «犬只免疫证明应取得» true 3 false := by
  unfold «犬只免疫证明应取得»
  decide

example : «犬只免疫证明应取得» true 2 true := by
  unfold «犬只免疫证明应取得»
  decide

example : ¬ «犬只免疫证明应取得» true 2 false := by
  unfold «犬只免疫证明应取得»
  decide

example : ¬ «犬只免疫证明应取得» false 3 true := by
  unfold «犬只免疫证明应取得»
  decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市养犬管理条例».Extra9
