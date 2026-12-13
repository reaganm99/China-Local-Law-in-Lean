import Std

/- 《阿坝藏族羌族自治州文物保护条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2020-06-22，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文物保护条例»

/- 原文
第二十一条　对尚未公布为文物保护单位的具有地方特色和历史价值的传统村寨、民居及建筑构件等，县（市）文物行政部门应当会同住房城乡建设部门，组织专家进行认定，对具有保护价值的实行统一挂牌管理。
建设工程的施工涉及到挂牌管理的传统村寨、民居及建筑构件的，建设单位应当事先征求县（市）文物行政部门和住房城乡建设部门的意见，确定保护措施。
-/

/- 第二款施工前程序。施工涉及挂牌对象时，建设单位须事先征求两部门意见并确定保护措施。 -/
def listedSitePreparation (affectsListed consultedCulture consultedHousing measuresSet : Bool) : Bool :=
  !affectsListed || (consultedCulture && consultedHousing && measuresSet)

theorem listedSiteNeedsHousingConsultation (culture measures : Bool) :
    listedSitePreparation true culture false measures = false := by
  cases culture <;> cases measures <;> decide

example : listedSitePreparation true true true true = true := by decide
example : listedSitePreparation true true true false = false := by decide

/- 原文
第二十二条　自治州、县（市）人民政府文物行政部门应当分别建立本行政区域内的馆藏文物档案。
博物馆、图书馆、展览馆、宗教活动场所等文物收藏单位应当配合文物行政部门对所管理的文物以及其他具有保护价值的壁画、雕刻彩塑、唐卡、石碑、经书、史料、法器、古具等器物进行认定，建立文物档案，健全保护管理制度，并报自治州、县（市）文物行政部门备案。
宗教活动场所作为文物收藏单位的，其文物档案和管理制度还应当向自治州、县（市）宗教事务部门备案。
-/

/- 收藏单位备案与宗教活动场所追加备案。收藏单位须向州、县（市）文物行政部门备案。宗教活动场所作为收藏单位时，加报州、县（市）宗教事务部门。 -/
def collectionFilingComplete
    (religiousVenue prefectureCulture countyCulture prefectureAffairs countyAffairs : Bool) : Bool :=
  prefectureCulture && countyCulture &&
    (!religiousVenue || (prefectureAffairs && countyAffairs))

theorem religiousVenueNeedsCountyAffairsFiling (prefectureAffairs : Bool) :
    collectionFilingComplete true true true prefectureAffairs false = false := by
  cases prefectureAffairs <;> decide

example : collectionFilingComplete false true true false false = true := by decide
example : collectionFilingComplete true true true false true = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文物保护条例»


/- 《阿坝藏族羌族自治州文物保护条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2020-06-22，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文物保护条例».Extra1

/- 原文
第一条　为了加强阿坝藏族羌族自治州（以下简称自治州）行政区域内的文物保护工作,有序推进文物的合理利用，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省\<中华人民共和国文物保护法\>实施办法》《阿坝藏族羌族自治州自治条例》等有关法律法规，结合自治州实际，制定本条例。
-/

/- 立法目的与辖域。加强州内文物保护及有序利用、传承历史文化，依据条示法律法规并结合自治州实际 -/
def abaHeritageLegislativePurpose (withinPrefecture strengthensHeritageProtection promotesOrderlyUse transmitsHistoryAndCulture : Bool) : Bool :=
  withinPrefecture && strengthensHeritageProtection && promotesOrderlyUse && transmitsHistoryAndCulture

theorem abaHeritageLegislativePurposeBoundary :
    abaHeritageLegislativePurpose true true true true = true ∧ abaHeritageLegislativePurpose true true true false = false := by decide

example : abaHeritageLegislativePurpose true true true true = true := by decide
example : abaHeritageLegislativePurpose true true true false = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文物保护条例».Extra1
