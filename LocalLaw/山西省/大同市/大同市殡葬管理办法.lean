import Std

/- 《大同市殡葬管理办法》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285ea7321ddd
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
-/

namespace LocalLaw.«山西省».«大同市».«大同市殡葬管理办法»

/- 原文
第七条　在实行火葬的区域内，卫生行政管理部门和医疗卫生机构，应加强对死亡人员的管理，如实填写《死亡医学证明书》，禁止尸体外运土葬。尸体运出医院时应持市殡葬管理机构统一印制的《运尸火化通知书》。
-/

/- 火葬区域内医院运出所需文书。在实行火葬的区域内，运出医院时应持市殡葬管理机构统一印制的《运尸火化通知书》。 -/
def requiresTransportNotice (cremationArea leavesHospital : Bool) : Bool :=
  cremationArea && leavesHospital

theorem noticeRequiresHospitalDeparture (cremationArea : Bool) :
    requiresTransportNotice cremationArea false = false := by
  cases cremationArea <;> rfl

example : requiresTransportNotice true true = true := rfl
example : requiresTransportNotice false true = false := rfl

/- 原文
第九条　禁止在下列地区建造坟墓：
（一）耕地、林地；
（二）城市公园、风景名胜区和文物保护区；
（三）水库及河流堤坝附近和水源保护区；
（四）铁路、公路主干线两侧200米以内。
前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移或者深埋，不留坟头。
-/

/- 禁建区域现有坟墓的处理例外。条文所列禁建区域内的现有坟墓须限期迁移或深埋；受国家保护且具有历史、艺术或科学价值的墓地予以保留。 -/
def mustMoveOrDeepBury (inRestrictedArea existing protectedByState
    historic artistic scientific : Bool) : Bool :=
  inRestrictedArea && existing &&
    !(protectedByState && (historic || artistic || scientific))

theorem historicValueRequiresProtection (protectedByState : Bool) :
    mustMoveOrDeepBury true true protectedByState true false false =
      !protectedByState := by
  cases protectedByState <;> rfl

example : mustMoveOrDeepBury true true true false false true = false := rfl
example : mustMoveOrDeepBury true true false false true false = true := rfl
example : mustMoveOrDeepBury false true false false false false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市殡葬管理办法»
