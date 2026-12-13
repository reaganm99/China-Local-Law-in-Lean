import Std

/- 《贺州市城市绿化条例》
贺州市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市城市绿化条例»

/- 原文
第五条　市城市绿化行政主管部门主管全市的城市绿化工作，履行以下职责：
（一）会同有关部门编制并组织实施本市城市绿化规划，负责拟订或者制定城市绿化建设和管理的各项制度；
（二）负责指导城市绿化科学技术的研究、应用和推广，拟订或者制定城市绿化养护技术规范和标准，定期发布树木品种种植指引；
（三）对绿地类别、分布、权属、管理养护责任人等情况进行定期普查，建立完善相关档案；
（四）建立城市绿化植物病虫害疫情监测、预报网络，编制灾害事件应急预案，健全城市绿化植物病虫害预警预防控制体系；
（五）法律、法规规定的其他职责。
城区城市绿化行政主管部门在市城市绿化行政主管部门的指导下，负责本辖区职责范围内的城市绿化工作。
发展改革、自然资源、财政、住房城乡建设、林业、生态环境、农业农村、水利、交通运输、公安、应急管理等部门，按照各自职责，共同做好城市绿化的相关工作。
-/

/- 城区主管部门的属地职责。城区城市绿化主管部门在市主管部门指导下负责本辖区职责范围内的工作。 -/
def districtGreeningDuty (withinDistrict withinPortfolio : Bool) : Bool :=
  withinDistrict && withinPortfolio

theorem outsidesDistrictRemainsOutsideDuty (p : Bool) :
    districtGreeningDuty false p = false := by cases p <;> decide

example : districtGreeningDuty true true = true := by decide
example : districtGreeningDuty true false = false := by decide

/- 原文
第十三条　具备绿化条件的室外公共停车场、停车位，应当配植庇荫乔木、绿化隔离带、铺设植草地坪，建成生态停车场、停车位。
-/

/- 具备绿化条件的室外公共停车场和停车位。具备绿化条件的室外公共停车场和停车位须配植庇荫乔木、绿化隔离带并铺设植草地坪。 -/
def meetsParkingGreening (outdoorPublic feasible trees buffer grass : Bool) : Bool :=
  !(outdoorPublic && feasible) || (trees && buffer && grass)

theorem grassPavingRequired : meetsParkingGreening true true true true false = false := by decide

example : meetsParkingGreening true true true true true = true := by decide
example : meetsParkingGreening true false false false false = true := by decide

/- 原文
第十九条　城市绿地的管理养护责任人按照属地管理原则确定：
（一）政府投资建设的绿地，在工程质保期内由建设单位负责管理养护。工程质保期满后，经验收合格移交城市绿化行政主管部门指定或者委托的单位管理养护；
（二）单位土地使用权范围内的绿地，由该单位负责管理养护；
（三）居住区绿地，由业主或者业主委托的物业服务企业负责管理养护；
（四）建设工程范围内保留的绿地，在建设期间由建设单位负责管理养护；
（五）城市规划区内集体所有的绿地，由该集体负责管理养护。
前款规定以外的城市绿地，由城市绿化行政主管部门指定或者委托管理养护责任人。
-/

/- 政府投资建设绿地的养护移交。政府投资绿地在质保期内由建设单位养护。质保期满且验收合格后办理移交。 -/
def readyForGreenSpaceHandover (governmentFunded expired accepted : Bool) : Bool :=
  governmentFunded && expired && accepted

theorem warrantyExpiryRequired :
    readyForGreenSpaceHandover true false true = false := by decide

example : readyForGreenSpaceHandover true true true = true := by decide
example : readyForGreenSpaceHandover true true false = false := by decide

/- 原文
第二十条　绿地管理养护责任人应当按照城市绿化管理养护技术规范和养护标准进行管理和养护，并接受城市绿化行政主管部门的监督和技术指导，履行以下管理养护责任：
（一）合理充分利用绿化空间，提高绿化品质和绿化覆盖率；
（二）适时补植更新死亡缺株的绿化植物；
（三）及时防治病虫害；
（四）及时修复损坏的绿化设施；
（五）按照兼顾安全和树木正常生长的原则，定期对树木进行修剪。
-/

/- 养护技术规范、标准及主管部门监督指导。养护应遵守技术规范和养护标准，并接受主管部门监督及技术指导。 -/
def meetsMaintenanceOversight (specifications standards supervision guidance : Bool) : Bool :=
  specifications && standards && supervision && guidance

theorem supervisionRequired : meetsMaintenanceOversight true true false true = false := by decide

example : meetsMaintenanceOversight true true true true = true := by decide
example : meetsMaintenanceOversight true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市城市绿化条例»
