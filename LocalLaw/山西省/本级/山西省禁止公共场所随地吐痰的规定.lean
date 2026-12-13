import Std

/- 《山西省禁止公共场所随地吐痰的规定》
山西省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
-/

namespace LocalLaw.«山西省».«本级».«山西省禁止公共场所随地吐痰的规定»

/- 原文
第三条　本规定所称公共场所，是指本省行政区域内的景区（点）和城市规划区内人员相对集中的下列活动场所：
（一）图书馆、博物馆、文化馆、科技馆、美术馆、展览馆、青（少）年活动中心、体育场（馆）、影剧院等文体活动场所；
（二）各类医疗卫生、教育教学工作场所；
（三）机关、团体、企业事业单位和其他组织的办公、生产场所；
（四）书店、超市、商场、商店、农贸市场、酒店、饭馆、宾馆等经营场所；
（五）歌舞厅、咖啡厅、酒吧、网吧等休闲娱乐场所；
（六）道路、机场、车站、码头、停车场、高速公路服务区等；
（七）广场、公园和居民小区、零散住宅群、城中村的公共活动场所；
（八）公共交通工具、电梯轿厢等公共密闭空间；
（九）其他公共活动场所。
-/

/- 公共场所的范围。本省行政区域内的景区（点）属于公共场所；其余按本省城市规划区内人员相对集中且属于规定活动场所筛选 -/
def isPublicPlace
    (inProvince scenicSite inUrbanPlanningArea relativelyCrowded coveredVenue : Bool) : Bool :=
  inProvince && (scenicSite || (inUrbanPlanningArea && relativelyCrowded && coveredVenue))

theorem qualifying_urban_venue_is_public (scenicSite : Bool) :
    isPublicPlace true scenicSite true true true = true := by
  cases scenicSite <;> rfl

example : isPublicPlace true true false false false = true := rfl
example : isPublicPlace true false true false true = false := rfl
example : isPublicPlace false true true true true = false := rfl

/- 原文
第九条　机关、团体、企业事业单位和其他组织应当按照《山西省城乡环境综合治理条例》的规定，在本责任区内设置禁止公共场所随地吐痰明显标识，劝阻随地吐痰行为，及时清除痰渍，并建立健全本单位禁止公共场所随地吐痰的规章制度，对所属工作人员在本单位公共场所随地吐痰的行为进行处理。
-/

/- 单位对工作人员行为的内部处理。本条处理义务适用于所列单位的所属工作人员在本单位公共场所随地吐痰的行为 -/
def mustHandleStaffConduct
    (coveredOrganization ownStaff ownPublicPlace spittingOccurred : Bool) : Bool :=
  coveredOrganization && ownStaff && ownPublicPlace && spittingOccurred

theorem organization_must_handle_covered_staff_conduct
    (coveredOrganization : Bool) (covered : coveredOrganization = true) :
    mustHandleStaffConduct coveredOrganization true true true = true := by
  subst coveredOrganization
  rfl

example : mustHandleStaffConduct true true true true = true := rfl
example : mustHandleStaffConduct true false true true = false := rfl
example : mustHandleStaffConduct true true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省禁止公共场所随地吐痰的规定»
