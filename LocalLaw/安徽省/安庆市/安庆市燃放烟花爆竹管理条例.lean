import Std

/- 《安庆市燃放烟花爆竹管理条例》
安庆市人民代表大会常务委员会 · 索引公布日 2020-10-29，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市燃放烟花爆竹管理条例»

/- 原文
第一条　为了保障公共安全和公民人身、财产安全，减少环境污染，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 公共和环境目的。保障公共安全和减少环境污染均属明示目的。 -/
def article1Rule (publicSafety pollutionReduction : Bool) : Bool := publicSafety && pollutionReduction
theorem article1Boundary : article1Rule true true = true := by decide
example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide

/- 原文
第三条　燃放烟花爆竹和焚烧香纸冥币的管理工作应当坚持教育与处罚相结合的原则。
-/

/- 教育与处罚原则。管理工作结合教育与处罚。 -/
def article3Rule (education penalties : Bool) : Bool := education && penalties
theorem article3Boundary : article3Rule true true = true := by decide
example : article3Rule true true = true := by decide
example : article3Rule true false = false := by decide

/- 原文
第七条　下列地点、场所禁止燃放烟花爆竹和焚烧香纸冥币：
（一）国家机关；
（二）车站、码头、飞机场等交通枢纽以及城市主干道、铁路线路安全保护区；
（三）军事设施保护区；
（四）加油（气）站、液化气供应站（点）、油库、仓库、输油（气）管道等禁火区或者其他生产、经营、储存易燃、易爆危险物品的场所安全保护区；
（五）输变电设施安全保护区；
（六）建成区内长江岸线（防洪堤及滩涂）；
（七）图书馆、文物保护等公共文化场所，医疗机构、幼儿园、学校、养老机构；
（八）山林、风景名胜区、公园、绿地；
（九）商场、集贸市场等人员密集场所；
（十）市、县（市）人民政府规定并公布的其他地点、场所。
市人民政府、管理单位应当在禁止燃放烟花爆竹和焚烧香纸冥币的地点、场所设置明显的警示标识。
-/

/- 末款标识。对禁止地点设置警示标识且标识明显。 -/
def article7Rule (signPresent clearlyVisible : Bool) : Bool := signPresent && clearlyVisible
theorem article7Boundary : article7Rule true true = true := by decide
example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide

/- 原文
第八条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹和焚烧香纸冥币。
市人民政府应当通过新闻媒体及时发布重污染天气预警信息，提示公民在此期间遵守禁止燃放烟花爆竹和焚烧香纸冥币的相关规定。
-/

/- 第二款发布义务。市政府应及时通过新闻媒体发布重污染天气预警。 -/
def article8Rule (timely viaNewsMedia : Bool) : Bool := timely && viaNewsMedia
theorem article8Boundary : article8Rule true true = true := by decide
example : article8Rule true true = true := by decide
example : article8Rule true false = false := by decide

/- 原文
第九条　燃放烟花爆竹应当遵守下列安全燃放要求：
（一）不得将点燃的烟花爆竹向行人、车辆、建筑物、构筑物、窨井投射、抛掷；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得在房屋公共走廊、楼道、屋顶、阳台、窗户燃放烟花爆竹；
（四）未经许可不得燃放专业燃放类烟花爆竹；
（五）不得采用其他危害公共安全和人身、财产安全的燃放方式。
-/

/- 第二项通行要求。保障行人和车辆安全通行。 -/
def article9Rule (pedestrianPassageSafe vehiclePassageSafe : Bool) : Bool := pedestrianPassageSafe && vehiclePassageSafe
theorem article9Boundary : article9Rule true true = true := by decide
example : article9Rule true true = true := by decide
example : article9Rule true false = false := by decide

/- 原文
第十条　禁止燃放烟花爆竹区域内，不得非法生产、运输、储存、销售烟花爆竹。
禁止燃放烟花爆竹区域外的烟花爆竹销售点，由应急管理部门会同公安部门合理确定。
-/

/- 第二款销售点确定。禁放区外销售点由应急管理部门会同公安部门确定。 -/
def article10Rule (emergencyDepartmentParticipates policeParticipate : Bool) : Bool := emergencyDepartmentParticipates && policeParticipate
theorem article10Boundary : article10Rule true true = true := by decide
example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide

/- 原文
第十一条　禁止在烟花爆竹经营许可证载明的储存（零售）场所以外储存烟花爆竹。
烟花爆竹零售经营者存放的烟花爆竹数量不得超过零售许可证载明的数量。
-/

/- 许可证约束。储存地点须为证载场所且零售存量不得超证载上限。 -/
def article11Rule (licensedSite : Bool) (stored limit : Nat) : Bool := licensedSite && decide (stored ≤ limit)
theorem article11Boundary : article11Rule true 8 8 = true := by decide
example : article11Rule true 8 8 = true := by decide
example : article11Rule true 9 8 = false := by decide

/- 原文
第十二条　提供庆典、婚庆、殡仪等服务的经营者及物业服务企业，应当提前向服务对象告知禁止燃放烟花爆竹和焚烧香纸冥币的规定，并对违反规定的行为进行劝阻，劝阻无效的，应当及时向主管部门举报。
国家工作人员应当模范遵守法律法规和本市有关禁止燃放烟花爆竹和焚烧香纸冥币管理的规定。
-/

/- 第一款举报义务。违反规定且劝阻无效应及时举报。 -/
def article12Rule (violation dissuasionFailed : Bool) : Bool := violation && dissuasionFailed
theorem article12Boundary : article12Rule true true = true := by decide
example : article12Rule true true = true := by decide
example : article12Rule true false = false := by decide

/- 原文
第十八条　行政管理部门及其工作人员违反本条例，有下列情形之一的，责令改正，依法对直接负责的主管人员和其他直接责任人员给予处分:
（一）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
（二）对违法经营、储存、燃放烟花爆竹和焚烧香纸冥币的行为不依法查处的；
（三）对举报人的举报不受理、不及时处理的；
（四）泄露举报人身份信息的；
（五）其他滥用职权、玩忽职守、徇私舞弊等情形。
-/

/- 第三项举报处理。未受理或未及时处理举报触发条文规定的责任情形。 -/
def article18Rule (refused delayed : Bool) : Bool := refused || delayed
theorem article18Boundary : article18Rule false true = true := by decide
example : article18Rule false true = true := by decide
example : article18Rule false false = false := by decide

/- 原文
第十九条　各县（市）禁止燃放烟花爆竹和焚烧香纸冥币的区域和时间，由各县（市）人民政府根据本行政区域内具体情况确定并公布。
-/

/- 县市禁放区域和时间。县市政府确定并公布禁放区域和时间。 -/
def article19Rule (determined published : Bool) : Bool := determined && published
theorem article19Boundary : article19Rule true true = true := by decide
example : article19Rule true true = true := by decide
example : article19Rule true false = false := by decide

/- 原文
第二十条　本条例所称香纸冥币，是指香、黄表纸、冥币等祭祀用品。
-/

/- 定义的明示列举。香、黄表纸和冥币均为明示列举的祭祀用品。 -/
def article20Rule (item : String) : Bool := decide (item = "香" ∨ item = "黄表纸" ∨ item = "冥币")
theorem article20Boundary : article20Rule "黄表纸" = true := by decide
example : article20Rule "黄表纸" = true := by decide
example : article20Rule "日历" = false := by decide

/- 原文
第二十二条　本条例自2018年1月1日起施行。
PAGE
— 1 —
-/

/- 施行日。以年月日编码比较条文所载起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article22Rule (day : Nat) : Bool := decide (20180101 ≤ day)
theorem article22Boundary : article22Rule 20180101 = true := by decide
example : article22Rule 20180101 = true := by decide
example : article22Rule 20171231 = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市燃放烟花爆竹管理条例»
