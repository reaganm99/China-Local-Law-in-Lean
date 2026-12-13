import Std

/- 《昌都市芒康盐井古盐田保护条例》
昌都市人民代表大会常务委员会 · 索引公布日 2023-04-08，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市芒康盐井古盐田保护条例»

/- 原文
第七条　芒康盐井古盐田保护区域分为保护范围和建设控制地带。
芒康盐井古盐田保护范围包括盐井盐田和盐民旧居，占地面积42.74公顷，建控高度12米。盐井盐田包括纳西村盐田（溪同卡盐田）、上盐井村盐田（色曲龙—雅卡盐田）背靠山体内脊线以外5米，加达盐田背靠山体约海拔2305米等高线，以及纳西村盐田（溪同卡盐田）、上盐井村盐田（色曲龙—雅卡盐田）、加达盐田及澜沧江水域，面积41.3公顷；盐民旧居包括现盐民旧居及水磨集中区域，占地面积1.44公顷。
芒康盐井古盐田建设控制地带为北至加达盐田保护范围南界，东至澜沧江西岸（枯水季节），南至加达村所在台地南缘，西至现加达村所在台地东缘，占地面积8.17公顷，建控高度12米。
-/

/- 保护范围及建设控制地带的建控高度。两类区域均设十二米建控高度。 -/
inductive SaltHeritageZone where
  | protectedArea | constructionControl

def saltHeritageHeightLimit : SaltHeritageZone → Nat
  | .protectedArea | .constructionControl => 12

theorem zonesShareHeightLimit :
    saltHeritageHeightLimit .protectedArea = saltHeritageHeightLimit .constructionControl := by decide

example : saltHeritageHeightLimit .protectedArea ≤ 12 := by decide
example : ¬ 13 ≤ saltHeritageHeightLimit .constructionControl := by decide

/- 原文
第九条　在芒康盐井古盐田保护范围内，禁止从事下列活动：
（一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（二）采沙、采石、开荒、伐木等；
（三）损毁芒康盐井古盐田供水、供电、消防、监控等设施； 
（四）存放易燃、易爆、易腐蚀等危及芒康盐井古盐田安全的物品；
（五）倾倒、焚烧垃圾，排放废水、废气、废渣和其他污染物；
（六）违规设置广告牌；
（七）其他可能影响芒康盐井古盐田安全及其环境的。
-/

/- 保护范围内的采沙、违规广告牌等禁止事项。在保护范围内采沙、采石、开荒、伐木或违规设置广告牌，触发本条禁止。 -/
inductive SelectedSaltHeritageConduct where
  | sandRemoval | stoneExtraction | landClearing | logging | unlawfulBillboard | other

def selectedConductProhibited (protectedArea : Bool) (conduct : SelectedSaltHeritageConduct) : Bool :=
  protectedArea && (match conduct with
  | .sandRemoval | .stoneExtraction | .landClearing | .logging | .unlawfulBillboard => true
  | .other => false)

theorem sandRemovalInProtectedAreaProhibited :
    selectedConductProhibited true .sandRemoval = true := by decide

example : selectedConductProhibited true .unlawfulBillboard = true := by decide
example : selectedConductProhibited false .sandRemoval = false := by decide

/- 原文
第十四条　芒康盐井古盐田保护范围内的消防通道、机动车道和参观路线应当保持畅通，任何单位和个人不得堵塞和侵占。
-/

/- 保护范围内机动车道及参观路线的通行。在保护范围内堵塞或者侵占机动车道或参观路线，触发本条禁止。 -/
inductive PublicSaltHeritageRoute where
  | motorVehicle | visitor | other

def prohibitedRouteInterference (protectedArea : Bool) (route : PublicSaltHeritageRoute)
    (blocked occupied : Bool) : Bool :=
  protectedArea && (blocked || occupied) && (match route with
  | .motorVehicle | .visitor => true
  | .other => false)

theorem visitorRouteObstructionProhibited :
    prohibitedRouteInterference true .visitor true false = true := by decide

example : prohibitedRouteInterference true .motorVehicle false true = true := by decide
example : prohibitedRouteInterference true .visitor false false = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市芒康盐井古盐田保护条例»
