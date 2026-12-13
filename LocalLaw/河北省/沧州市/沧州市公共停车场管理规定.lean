import Std

/- 《沧州市公共停车场管理规定》
沧州市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-10-15
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市公共停车场管理规定»

/- 原文
第十四条　公安机关交通主管部门可以根据道路交通状况依法在幼儿园、学校、医院、公园、住宅小区、公共交通枢纽、公共服务机构等人员聚集区域的道路两侧，设置临停快走区域，用于机动车临时停靠上下乘客。
老旧住宅小区、商业街区，旅游景区等停车供需矛盾突出区域，其周边道路具备节假日、夜间等时段性停车条件的，公安机关交通主管部门可以会同城市管理主管部门设置时段性道路停车泊位，并在现场公示停放范围、停放时段等内容。
-/

/- 时段性道路停车泊位的设置条件。区域停车供需矛盾突出且周边道路具备时段性停车条件时，交通主管部门可会同城市管理主管部门设置，并在现场公示 -/
def timeSpecificParkingCompliant
    (parkingShortage roadSupportsTimeSpecificParking jointAction postedArea postedHours : Bool) :
    Bool :=
  parkingShortage && roadSupportsTimeSpecificParking && jointAction && postedArea && postedHours

theorem missingTimeSpecificRoadConditions (parkingShortage jointAction postedArea postedHours : Bool) :
    timeSpecificParkingCompliant parkingShortage false jointAction postedArea postedHours =
      false := by
  cases parkingShortage <;> rfl

example : timeSpecificParkingCompliant true true true true true = true := by decide
example : timeSpecificParkingCompliant true true true true false = false := by decide

/- 原文
第十七条　开办经营性公共停车场，应当依法办理营业执照、税务登记等相关手续。
未按照前款规定办理相关手续的单位和个人，不得开展公共停车场经营性活动。市场监督主管部门依法查处无照经营违法行为。
-/

/- 经营性公共停车场开办手续。按条文检查营业执照、税务登记和其他相关手续 -/
def commercialParkingFormalitiesComplete
    (businessLicense taxRegistration otherRequiredFormalities : Bool) : Bool :=
  businessLicense && taxRegistration && otherRequiredFormalities

theorem missingBusinessLicenseFails (taxRegistration otherRequiredFormalities : Bool) :
    commercialParkingFormalitiesComplete false taxRegistration otherRequiredFormalities =
      false := by
  rfl

example : commercialParkingFormalitiesComplete true true true = true := by decide
example : commercialParkingFormalitiesComplete true false true = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市公共停车场管理规定»
