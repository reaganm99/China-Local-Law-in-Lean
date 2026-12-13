import Std

/- 《岳阳市危险货物道路运输站场管理规定》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市危险货物道路运输站场管理规定»

/- 原文
第一条　为了规范岳阳市行政区域内危险货物道路运输站（场）的建设、经营及其监督管理活动，保障人民群众生命财产安全，根据《中华人民共和国安全生产法》《中华人民共和国道路运输条例》《危险化学品安全管理条例》等有关法律法规，结合本市实际，制定本规定。
本规定所称危险货物，是指列入《危险货物道路运输规则》（JT/T617），具有爆炸、易燃、毒害、感染、腐蚀、放射性等危险特性的物质或者物品。
本规定所称危险货物道路运输站（场）（以下简称“危货站（场）”）属于交通基础设施，是指依法设立并以场地设施为依托，具有符合规定的设施设备、人员和制度，为危险货物运输车辆提供停放、维修、洗消等服务的经营场所。
-/

/- 立法适用目的。规范本市危货站场建设、经营及监督管理 -/
inductive StationActivity where
  | construction | operation | oversight

def withinRegulatoryPurpose (inCity : Bool) (activity : StationActivity) : Bool :=
  match activity with
  | .construction | .operation | .oversight => inCity

theorem purposeCityRequired (activity : StationActivity) :
    withinRegulatoryPurpose false activity = false := by
  cases activity <;> rfl

example : withinRegulatoryPurpose true .oversight = true := rfl
example : withinRegulatoryPurpose false .construction = false := rfl

/- 原文
第五条　危货站（场）经营管理者应当对站（场）实行封闭管理，履行安全生产主体责任，制定和落实安全生产规章制度、操作规程，并遵守以下规定：
（一）配备与危货站（场）经营规模相适应的安全管理人员；
（二）对出入危货站（场）车辆进行资质和安全检查并予以登记，引导车辆行驶和停放安全有序；
（三）在车辆停放区、车辆维修区、车辆洗消（置换）区等区域作业应当符合相关环境保护与安全生产等国家法律、法规规定和强制性标准。不得从事车辆装载介质的倒罐、排放、泄压等作业行为，紧急情况下的应急处置除外；
（四）编制符合国家和行业相关标准的安全生产、环境保护、消防救援、反恐怖袭击等预案，报送相关主管部门备案，并定期组织应急演练；
（五）法律法规规定的其他情形。
-/

/- 车辆登记。经营管理者须登记进出站场车辆 -/
def vehicleRecordRequired (entering leaving : Bool) : Bool :=
  entering || leaving

theorem departingVehiclesRecorded (entering : Bool) :
    vehicleRecordRequired entering true = true := by
  cases entering <;> rfl

example : vehicleRecordRequired false true = true := rfl
example : vehicleRecordRequired false false = false := rfl

/- 原文
第七条　危货站（场）经营者违反本规定，有下列行为之一的，由交通运输、应急管理等相关主管部门依法给予行政处罚；构成犯罪的，依照刑法有关规定追究刑事责任：
（一）未经竣工验收合格或者验收不合格，擅自将危货站（场）投入使用的；
（二）未落实安全生产规章制度、操作规程的；
（三）未配备相应的安全管理人员的；
（四）允许资质不合格或者安全检查不合格的危险货物运输车辆进出危货站（场）的；
（五）未及时制止和纠正违反操作规程、冒险作业的；
（六）未编制应急预案或者未定期组织应急演练的；
（七）其他违反法律法规规定，未履行安全生产管理职责的。
-/

/- 未经验收合格擅自投用的行政处罚。未获合格竣工验收而擅自投用触发本项行政处罚 -/
def firstPenaltyGround (unauthorizedUse accepted : Bool) : Bool :=
  unauthorizedUse && !accepted

theorem acceptedStationOutsideFirstGround (unauthorizedUse : Bool) :
    firstPenaltyGround unauthorizedUse true = false := by
  cases unauthorizedUse <;> rfl

example : firstPenaltyGround true false = true := rfl
example : firstPenaltyGround false false = false := rfl

/- 原文
第十条　本规定自2023年5月1日起施行。
-/

/- 施行日。原文施行起点为2023年5月1日，日期以年月日八位数编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedEffectiveDate (date : Nat) : Bool :=
  decide (20230501 ≤ date)

theorem effectiveStartIncluded : reachedEffectiveDate 20230501 = true := by decide

example : reachedEffectiveDate 20230502 = true := by decide
example : reachedEffectiveDate 20230430 = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市危险货物道路运输站场管理规定»
