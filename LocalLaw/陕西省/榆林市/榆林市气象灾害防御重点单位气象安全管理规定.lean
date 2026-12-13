import Std

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
榆林市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市气象灾害防御重点单位气象安全管理规定»

/- 原文
第七条　下列单位可以确定为重点单位：
（一）学校、医院、大型商场、体育场馆、火车站、客运车站、客运码头、民用机场、旅游景区等人员密集场所的单位或者运行管理单位；
（二）易燃易爆物品、危险化学品、放射性物品等危险物品的生产、经营、运输、储存、使用单位；
（三）重大基础设施、大型工程、公共工程等工程的建设单位；
（四）公路（含高速公路）、铁路、水路、城市公共交通、航空等运行、管理单位；
（五）电力、燃气、供水、通信、广电等对国计民生有重大影响的企业事业单位；
（六）全国和省级重点文物保护单位以及博物馆、档案馆，古树名木责任单位；
（七）大型生产、制造企业，矿山企业或者劳动密集型企业；
（八）其他受气象灾害影响可能造成较大人员伤亡、经济损失或者发生较严重安全事故的单位。
-/

/- 第七条第三、四、六项单位认定。工程建设单位、交通运行管理单位及所列文物保护等单位可确定为重点单位。 -/
def eligibleOnSelectedGrounds (construction transport heritage : Bool) : Bool :=
  construction || transport || heritage
theorem transport_operator_eligible (c h : Bool) :
    eligibleOnSelectedGrounds c true h = true := by
  simp [eligibleOnSelectedGrounds]
example : eligibleOnSelectedGrounds false true false = true := rfl
example : eligibleOnSelectedGrounds false false false = false := rfl

end LocalLaw.«陕西省».«榆林市».«榆林市气象灾害防御重点单位气象安全管理规定»
