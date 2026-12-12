import Std

/- 《衢州市烟花爆竹经营燃放管理规定》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市烟花爆竹经营燃放管理规定»

/- 原文
第四条　本市行政区域内城市建成区禁止经营、燃放烟花爆竹，城市建成区的具体范围由市、县（市）人民政府确定并向社会公布。
县（市、区）人民政府可以根据本行政区域的实际情况，确定城市建成区外的其他禁止经营、燃放烟花爆竹的区域并向社会公布。
-/

/- 建成区及另划区域的行政公示。建成区范围由市或县（市）政府确定并公布，县（市、区）政府另划区域也须公布 -/
inductive AreaPublicationCase where
  | builtUpBoundary
  | designatedOutsideBoundary
  | outsideWithoutDesignation

def mustPublishArea : AreaPublicationCase → Bool
  | .builtUpBoundary | .designatedOutsideBoundary => true
  | .outsideWithoutDesignation => false

theorem determinedAreaMustBePublished :
    mustPublishArea .builtUpBoundary = true ∧
    mustPublishArea .designatedOutsideBoundary = true := ⟨rfl, rfl⟩

example : mustPublishArea .designatedOutsideBoundary = true := rfl
example : mustPublishArea .outsideWithoutDesignation = false := rfl

/- 原文
第十二条　在本规定第四条规定区域内，具有餐饮住宿综合功能的宾馆、酒店，应当在醒目位置明示禁止燃放烟花爆竹。
从事餐饮住宿、婚庆典礼、殡葬服务的单位和个人，在本规定第四条、第五条规定区域、地点开展经营活动的，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹的有关服务。
-/

/- 第一款宾馆酒店公示义务。位于第四条区域内且具餐饮住宿综合功能的宾馆酒店应在醒目位置明示 -/
def mustPostHotelNotice (inArticleFourArea hasDiningAndLodging : Bool) : Bool :=
  inArticleFourArea && hasDiningAndLodging

theorem hotelPostingRequiresBothConditions (inArea combined : Bool) :
    mustPostHotelNotice inArea combined = true ↔ inArea = true ∧ combined = true := by
  cases inArea <;> cases combined <;> decide

example : mustPostHotelNotice true true = true := rfl
example : mustPostHotelNotice true false = false := rfl
example : mustPostHotelNotice false true = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市烟花爆竹经营燃放管理规定»
