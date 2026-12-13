import Std

/- 《唐山市地名管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2026-05-29，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市地名管理条例»

/- 原文
第十条　地名的命名、更名按照下列规定办理：
（一）行政区划的命名、更名，按照国家有关规定批准。
（二）村民委员会、居民委员会所在地和自然村的命名、更名，由所在地乡镇人民政府、街道办事处提出申请，报县级人民政府批准。
（三）城市公园、自然保护地的命名、更名，按照国家有关规定批准。
（四）不属于《地名管理条例》第十二条第一项规定情形的山、河、海湾、岛礁、滩涂、洼地等自然地理实体的命名、更名，由所在地乡镇人民政府、街道办事处提出申请，报县级人民政府批准；跨县（市、区）行政区域的，由所在地县级人民政府联合提出申请，报市人民政府批准。
（五）县（市、区）行政区域内的道、路、街、巷、桥梁等的命名、更名，由所在地乡镇人民政府、街道办事处提出申请，报县级人民政府批准；位于路南区、路北区的城镇道、路、街、巷、桥梁等的命名、更名，由所在区人民政府提出申请，报市人民政府批准；跨县（市、区）行政区域的，由所在地县级人民政府联合提出申请，报市人民政府批准。
（六）穿越城镇建成区的国道、省道等公路，可以根据管理工作需要单独命名、更名。
（七）具有重要地理方位意义的住宅区、楼宇的命名、更名，由县级人民政府确定的行政主管部门征求民政部门意见后批准；位于路南区、路北区的，由市行政审批部门征求市民政部门意见后批准。
（八）具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名、更名，应当根据情况征求所在地相关县级以上人民政府的意见，由有关主管部门批准。
-/

/- 第四项自然地理实体命名和更名。在第四项适用范围内，跨县由所在地县级政府联合申请并报市政府批准，县内由所在地乡镇政府或街道办事处申请并报县级政府批准 -/
inductive FeatureNamingApplicant where
  | localTownOrSubdistrict
  | countiesJointly
  deriving DecidableEq

inductive FeatureNamingApprover where
  | countyGovernment
  | cityGovernment
  deriving DecidableEq

def validFeatureNamingRoute (crossCounty : Bool) (applicant : FeatureNamingApplicant)
    (approver : FeatureNamingApprover) : Prop :=
  if crossCounty then
    applicant = .countiesJointly ∧ approver = .cityGovernment
  else
    applicant = .localTownOrSubdistrict ∧ approver = .countyGovernment

theorem crossCountyUsesCityApproval (applicant : FeatureNamingApplicant)
    (approver : FeatureNamingApprover)
    (h : validFeatureNamingRoute true applicant approver) :
    applicant = .countiesJointly ∧ approver = .cityGovernment := by
  simpa [validFeatureNamingRoute] using h

example : validFeatureNamingRoute true .countiesJointly .cityGovernment := by
  unfold validFeatureNamingRoute
  decide
example : ¬ validFeatureNamingRoute true .localTownOrSubdistrict .countyGovernment := by
  unfold validFeatureNamingRoute
  decide

/- 原文
第十四条　下列活动与事项涉及地名时，必须使用标准地名：
（一）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；
（二）辞书等工具类以及教材教辅等学习类公开出版物；
（三）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；
（四）向社会公开的地图；
（五）地名标志、交通标志、广告牌匾等标识；
（六）机关、团体、公共企业事业单位的各种文件；
（七）法律、法规规定应当使用标准地名的其他情形。
-/

/- 涉及地名的地图及法律法规另有规定的情形。向社会公开的地图涉及地名时须用标准地名，法律法规另有使用要求时也适用 -/
def mapRequiresStandardNames (mentionsPlace publiclyAccessible otherwiseRequired : Bool) : Bool :=
  mentionsPlace && (publiclyAccessible || otherwiseRequired)

theorem publicMapRequiresStandardNames :
    mapRequiresStandardNames true true false = true := by decide

example : mapRequiresStandardNames true false true = true := by decide
example : mapRequiresStandardNames true false false = false := by decide
example : mapRequiresStandardNames false true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市地名管理条例»
