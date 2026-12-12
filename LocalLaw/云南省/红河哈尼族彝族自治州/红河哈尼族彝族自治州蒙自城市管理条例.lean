import Std

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
红河哈尼族彝族自治州人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
-/

namespace LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州蒙自城市管理条例»

/- 原文
第十五条　市人民政府应当按照城市规划建设市政公用设施，定期维护，确保设施完好、安全，并设置规范的标志标牌。
市政公用配套设施应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
公共图书馆、博物馆、纪念馆、公园、公厕等市政公用设施应当免费向公众开放。
市政公用设施经验收合格后应当移交相关职能部门维护管理。
-/

/- 市政公用配套设施。核对配套设施与主体工程同步设计、施工、验收及交付使用。 -/
def coordinatedFacilities (design build accept deliver : Bool) : Bool :=
  design && build && accept && deliver

theorem coordinationRequiresJointDelivery (design build accept deliver : Bool)
    (h : coordinatedFacilities design build accept deliver = true) : deliver = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : coordinatedFacilities true true true true = true := rfl
example : coordinatedFacilities true true false true = false := rfl

/- 原文
第二十四条　大型户外广告设置须经市人民政府有关部门批准。利用公共资源设置户外广告的，应当规划一定比例公益广告空间设施。
设置户外广告和招牌的公共空间使用权应当依法取得。
-/

/- 户外广告设置手续。核对大型户外广告审批、利用公共资源时规划公益广告空间，以及公共空间使用权依法取得三项要求。 -/
def outdoorAdvertisementChecks (large usesPublicResources usesPublicSpace
    approved publicServiceSpacePlanned useRightObtained : Bool) : Bool :=
  (!large || approved) &&
  (!usesPublicResources || publicServiceSpacePlanned) &&
  (!usesPublicSpace || useRightObtained)

theorem largeAdvertisementNeedsApproval :
    outdoorAdvertisementChecks true true true false true true = false := rfl

example : outdoorAdvertisementChecks true true true true true true = true := rfl
example : outdoorAdvertisementChecks false true true false false true = false := rfl

end LocalLaw.«云南省».«红河哈尼族彝族自治州».«红河哈尼族彝族自治州蒙自城市管理条例»
