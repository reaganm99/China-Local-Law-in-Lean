import Std

/- 《广州市城市管理综合执法条例》
广州市人民代表大会常务委员会 · 索引公布日 2015-12-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
-/

namespace LocalLaw.«广东省».«广州市».«广州市城市管理综合执法条例»

/- 原文
第四十一条　相关行政机关发现同级城市管理综合执法机关有违法或者不履行法定职责等行为，应当向其提出书面建议，或者提请同级人民政府予以纠正。
城市管理综合执法机关发现同级相关行政机关有不配合执法或者不履行法定职责等行为，应当向其提出书面建议，或者提请同级人民政府予以纠正。
-/

/- 全文。同级相关机关或城管执法机关发现对方违法失责或不配合，须书面建议或提请同级政府纠正。 -/
def peerEnforcementCorrections41 (sameAdministrativeLevel relatedAgency urbanEnforcerViolation urbanEnforcer relatedAgencyNoncooperation writtenRecommendation referredToGovernment : Bool) : Bool := sameAdministrativeLevel && ((relatedAgency && urbanEnforcerViolation) || (urbanEnforcer && relatedAgencyNoncooperation)) && (writtenRecommendation || referredToGovernment)
theorem peerEnforcementCorrections41Positive : peerEnforcementCorrections41 true true true false false true false = true := rfl
example : peerEnforcementCorrections41 true true true false false true false = true := rfl
example : peerEnforcementCorrections41 false true false false false true false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市城市管理综合执法条例»
