import Std

/- 《潍坊市文明行为促进条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市文明行为促进条例»

/- 原文
第三十四条　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、大数据技术应用，提供高效便捷服务。
改进智能服务，适当保留传统服务方式，对老年人提供人性化服务，提高适老服务水平。
-/

/- 第二款适老服务要求。本条所列服务单位应改进智能服务、适当保留传统服务方式，并向老年人提供人性化服务。 -/
def ageFriendlyServiceRequirements
    (improvesSmartService appropriatelyRetainsTraditionalService offersPersonalizedServiceToOlderPeople : Bool) : Bool :=
  improvesSmartService && appropriatelyRetainsTraditionalService && offersPersonalizedServiceToOlderPeople

theorem smart_services_alone_do_not_satisfy_accessibility :
    ageFriendlyServiceRequirements true false true = false := rfl

example : ageFriendlyServiceRequirements true true true = true := rfl
example : ageFriendlyServiceRequirements true true false = false := rfl

/- 原文
第三十八条　任何单位和个人有权对不文明行为进行劝阻、制止，并可以向12345政务服务便民热线或者有关行政执法部门投诉、举报。受理投诉、举报的主体对投诉、举报情况应当进行登记，及时调查处理，并将调查处理结果告知留有联系方式的投诉人、举报人。
投诉人、举报人的信息应当依法予以保密。
-/

/- 投诉举报受理程序。受理主体应登记并及时调查处理，向留有联系方式的投诉人、举报人告知结果，并依法保密。 -/
def complaintHandlingRequirements
    (contactProvided registered timelyHandling resultCommunicated informationProtected : Bool) : Bool :=
  registered && timelyHandling && (!contactProvided || resultCommunicated) && informationProtected

theorem no_contact_does_not_remove_other_duties :
    complaintHandlingRequirements false true true false true = true ∧
    complaintHandlingRequirements false false true false true = false ∧
    complaintHandlingRequirements false true false false true = false ∧
    complaintHandlingRequirements false true true false false = false := by decide

example : complaintHandlingRequirements true true true true true = true := rfl
example : complaintHandlingRequirements true true true false true = false := rfl

end LocalLaw.«山东省».«潍坊市».«潍坊市文明行为促进条例»
