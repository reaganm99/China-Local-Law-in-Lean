import Std

/- 《杭州市客运出租汽车管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2018-04-16，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市客运出租汽车管理条例»

/- 原文
第十二条　尚未取得巡游出租车经营许可证的车辆经营权持有人，在与持有巡游出租车经营许可证的出租汽车服务管理公司签订管理协议后，可以从事巡游出租车经营，并按照约定接受其教育、服务和管理。
鼓励前款规定的巡游出租车车辆经营权持有人在具备巡游出租车经营许可条件时及时申请经营许可。
-/

/- 第一款巡游出租车经营。无经营许可证的车辆经营权持有人，与持证出租汽车服务管理公司签订管理协议后，可依该款经营 -/
def mayOperateUnderAgreement
    (holdsVehicleRight holdsOwnPermit companyHoldsPermit signedAgreement : Bool) : Bool :=
  holdsVehicleRight && !holdsOwnPermit && companyHoldsPermit && signedAgreement

theorem licensedCompanyRequired (right permit signed : Bool) :
    mayOperateUnderAgreement right permit false signed = false := by
  cases right <;> cases permit <;> rfl

example : mayOperateUnderAgreement true false true true = true := rfl
example : mayOperateUnderAgreement true false true false = false := rfl

/- 原文
第十八条　在本市行政区域内从事客运出租汽车服务的驾驶员，应当依照本条例取得客运出租汽车驾驶员从业资格证。
-/

/- 驾驶员从业资格证。在杭州市行政区域内从事客运出租汽车服务的驾驶员须取得从业资格证 -/
def meetsDriverCertificateRequirement (inCity providesTaxiService certified : Bool) : Bool :=
  !(inCity && providesTaxiService) || certified

theorem localTaxiServiceRequiresCertificate (certified : Bool) :
    meetsDriverCertificateRequirement true true certified = certified := rfl

example : meetsDriverCertificateRequirement true true true = true := rfl
example : meetsDriverCertificateRequirement true true false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市客运出租汽车管理条例»
