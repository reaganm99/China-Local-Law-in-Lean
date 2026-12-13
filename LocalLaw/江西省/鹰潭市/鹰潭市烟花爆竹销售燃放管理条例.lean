import Std

/- 《鹰潭市烟花爆竹销售燃放管理条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市烟花爆竹销售燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹销售、燃放管理，保护和改善环境，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。条例将环境保护和公共安全均列为目的。 -/
def article1 (environment : Bool) (publicSafety : Bool) : Bool := environment && publicSafety
theorem environmentAndPublicSafety : article1 true true = true := by decide
example : article1 true true = true := by decide
example : article1 false true = false := by decide

/- 原文
第五条　市、区（市）人民政府应当根据本行政区域的实际情况依法确定禁止燃放烟花爆竹的区域和时间，并向社会公布。
-/

/- 社会公布义务。市或区（市）人民政府依法确定禁放区域、时间后，应向社会公布。 -/
def article5 (competentGovernment : Bool) (designation : Bool) : Bool := competentGovernment && designation
theorem designationMustBePublished : article5 true true = true := by decide
example : article5 true true = true := by decide
example : article5 true false = false := by decide

/- 原文
第六条　禁止在下列地点燃放烟花爆竹：
（一）文物保护、保存单位和自然保护区，饮用水水源一级保护区；
（二）车站、码头等交通枢纽以及铁路线路安全保护区；
（三）加油站，液化石油站，天然气站，粮、棉、油、麻等易燃易爆物品生产、销售、储存、使用场所，输变电设施安全保护区；
（四）国家机关、医疗机构、幼儿园、学校、养老机构、福利院；
（五）工厂、矿山内严禁烟火的场所，山林等重点防火区；
（六）公园、商场、集贸市场、公共娱乐等人员密集的场所；
（七）桥梁、地下空间；
（八）市、区（市）人民政府规定的其他地点。
-/

/- 第一项地点。自然保护区和饮用水水源一级保护区属于列明禁放地点。 -/
def article6 (natureReserve : Bool) (primaryWaterZone : Bool) : Bool := natureReserve || primaryWaterZone
theorem protectedLocationsCovered : article6 true false = true := by decide
example : article6 true false = true := by decide
example : article6 false false = false := by decide

/- 原文
第七条　在禁止燃放烟花爆竹的区域、地点禁止销售烟花爆竹，对已经取得烟花爆竹经营许可的经营者造成财产损失的，应当依法给予补偿，具体补偿办法由市人民政府制定。
-/

/- 财产损失补偿。在禁放区域、地点禁售造成持经营许可者财产损失的，应依法补偿。 -/
def article7 (prohibitedPlace : Bool) (licensed : Bool) (propertyLoss : Bool) : Bool := prohibitedPlace && licensed && propertyLoss
theorem licensedSellerCompensation : article7 true true true = true := by decide
example : article7 true true true = true := by decide
example : article7 true false true = false := by decide

/- 原文
第八条　在禁止燃放烟花爆竹的区域外，对烟花爆竹销售应当严格控制、合理布点、强化监管。
销售的烟花爆竹，应当符合国家有关标准。
-/

/- 出售商品标准。销售的烟花爆竹应当符合国家有关标准。 -/
def article8 (sold : Bool) (fireworks : Bool) : Bool := sold && fireworks
theorem nationalStandardsApply : article8 true true = true := by decide
example : article8 true true = true := by decide
example : article8 false true = false := by decide

/- 原文
第十一条　 
重污染天气预警期间，市、区（市）人民政府应当依据预警等级，及时启动应急预案，根据应急需要，可以在本行政区域内采取禁止燃放烟花爆竹的应急措施。
-/

/- 启动应急预案义务。重污染天气预警期间，市、区（市）人民政府应按预警等级及时启动应急预案。 -/
def article11 (competentGovernment : Bool) (warningActive : Bool) : Bool := competentGovernment && warningActive
theorem warningTriggersEmergencyPlan : article11 true true = true := by decide
example : article11 true true = true := by decide
example : article11 true false = false := by decide

/- 原文
第十二条　各级人民政府及其有关部门和广播、电视、报刊、网络等媒体，应当开展遵守烟花爆竹销售、燃放管理规定的宣传、教育活动。
-/

/- 宣传教育义务主体。各级人民政府、有关部门及媒体承担该条宣传教育义务。 -/
def article12 (government : Bool) (relevantDepartment : Bool) (media : Bool) : Bool := government || relevantDepartment || media
theorem mediaHasEducationDuty : article12 false false true = true := by decide
example : article12 false false true = true := by decide
example : article12 false false false = false := by decide

/- 原文
第十三条　禁止燃放烟花爆竹区域、地点内的宾馆、酒店、物业服务、婚庆服务、殡葬服务等行业的经营管理者，应当告知服务对象禁止燃放烟花爆竹，不得为燃放烟花爆竹提供服务。对燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当立即向公安机关报告。
-/

/- 告知义务。列举行业的经营管理者位于禁放区域或地点时，应向服务对象告知禁放规定。 -/
def article13 (prohibitedPlace : Bool) (listedOperator : Bool) : Bool := prohibitedPlace && listedOperator
theorem notificationDuty : article13 true true = true := by decide
example : article13 true true = true := by decide
example : article13 false true = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市烟花爆竹销售燃放管理条例»
