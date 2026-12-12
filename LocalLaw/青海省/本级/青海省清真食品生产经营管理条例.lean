import Std

/- 《青海省清真食品生产经营管理条例》
青海省人民代表大会常务委员会 · 索引公布日 2020-07-22，施行日 2020-07-22
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
-/

namespace LocalLaw.«青海省».«本级».«青海省清真食品生产经营管理条例»

/- 原文
第七条　生产经营清真食品的企业和个体工商户，应当经当地县级人民政府民族事务行政主管部门确认，办理清真标志。\
未办理清真标志的企业和个体工商户，不得专门生产经营清真食品。\
清真标志由省民族事务行政主管部门统一制作，任何单位和个人不得伪造、租借和出让。\
生产经营清真食品的企业和个体工商户不再生产经营清真食品或者歇业的，必须将清真标志交回原发证部门。\
民族事务行政主管部门办理清真标志不得收取任何费用。\
-/

/- 清真标志管理。将当地县级民族事务行政主管部门确认和已办理清真标志作为专门生产经营的标志手续，并记录停止生产经营或歇业时的交回义务。 -/
def satisfiesSignFormalities (confirmedByLocalCounty signObtained : Bool) : Bool :=
  confirmedByLocalCounty && signObtained

def mustReturnSign (signObtained ceasedHalalOperations closedBusiness : Bool) : Bool :=
  signObtained && (ceasedHalalOperations || closedBusiness)

theorem confirmation_without_sign_is_insufficient (confirmed : Bool) :
    satisfiesSignFormalities confirmed false = false := by
  cases confirmed <;> rfl

example : satisfiesSignFormalities true true = true := rfl
example : satisfiesSignFormalities true false = false := rfl
example : mustReturnSign true false true = true := rfl
example : mustReturnSign true false false = false := rfl

/- 原文
第八条　商场、集贸市场中专营清真食品的，应当将清真食品与有清真饮食习惯的少数民族禁忌的食品分别存放、划区经营。\
-/

/- 商场和集贸市场专营清真食品。商场或集贸市场内，专营清真食品的经营者应将清真食品与禁忌食品分别存放并划区经营。 -/
def meetsMarketSeparationRule
    (inMallOrMarket specializesInHalal separateStorage separateOperatingAreas : Bool) : Bool :=
  !(inMallOrMarket && specializesInHalal) || (separateStorage && separateOperatingAreas)

theorem separate_storage_alone_is_insufficient :
    meetsMarketSeparationRule true true true false = false := rfl

example : meetsMarketSeparationRule true true true true = true := rfl
example : meetsMarketSeparationRule true true false true = false := rfl
example : meetsMarketSeparationRule true false false false = true := rfl

end LocalLaw.«青海省».«本级».«青海省清真食品生产经营管理条例»
