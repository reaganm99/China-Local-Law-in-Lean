import Std

/- 《德阳市城市管理条例》
德阳市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市城市管理条例»

/- 原文
第三条　城市管理遵循以人为本、依法治理、源头治理、权责一致、协调创新、公众参与的原则。
-/

/- 城市管理原则。城市管理应同时遵循以人为本、依法治理、源头治理、权责一致、协调创新和公众参与原则。 -/
def rule3 (peopleCentered lawful sourceGovernance authorityResponsibility coordinationInnovation publicParticipation : Bool) : Bool :=
  peopleCentered && lawful && sourceGovernance && authorityResponsibility && coordinationInnovation && publicParticipation

theorem publicParticipationRequired : rule3 true true true true true true = true ∧ rule3 true true true true true false = false := by decide

example : rule3 true true true true true true = true := by decide
example : rule3 true true true true true false = false := by decide

/- 原文
第十三条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、吐口香糖，随地大小便，乱扔果皮、纸屑、烟蒂、饮料罐、塑料袋等垃圾；
（二）从车辆、建筑物内向外抛掷垃圾和废弃物；
（三）将废旧家具、家电等废弃物弃置公共区域；
（四）在城市、县城建成区内饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽，但因教学、科研以及其他特殊需要饲养的除外；
（五）法律法规规定的其他影响公共环境卫生的行为。
-/

/- 公共环境卫生第一至三项。随地吐痰、吐口香糖、随地便溺、乱扔垃圾，向车辆或建筑物外抛掷垃圾或废弃物，以及在公共区域弃置废旧家具家电等，分别构成条文列举的禁止行为。 -/
def rule13 (spitOrGum publicExcretion litter throwWasteOut abandonWasteInPublic : Bool) : Bool :=
  spitOrGum || publicExcretion || litter || throwWasteOut || abandonWasteInPublic

theorem publicAbandonmentSuffices : rule13 false false false false true = true ∧ rule13 false false false false false = false := by decide

example : rule13 false false false false true = true := by decide
example : rule13 false false false false false = false := by decide

/- 原文
第十五条　饲养犬只应当按照有关规定办理准养证明和防疫证明，不得干扰他人正常生活。
禁止携带犬只等宠物乘坐公共交通工具或者进入办公区、学校、医院、影剧院、图书馆、博物馆、商场等公共场所，但盲人、肢体重残人士携带导盲犬、扶助犬的除外。
携带犬只等宠物出户应当及时清除宠物排泄物，不得影响公共环境卫生。
-/

/- 第二、三款宠物出行。宠物进入公共交通工具或所列公共场所时，仅条文明确的导盲犬、扶助犬组合属于例外。携带宠物出户须及时清除排泄物且不得影响公共环境卫生。 -/
def rule15 (restrictedAccess qualifyingAssistancePair wentOut timelyCleanup affectsSanitation : Bool) : Bool :=
  (!restrictedAccess || qualifyingAssistancePair) && (!wentOut || (timelyCleanup && !affectsSanitation))

theorem assistanceExceptionDoesNotRemoveCleanup : rule15 true true true true false = true ∧ rule15 true true true false false = false := by decide

example : rule15 true true true true false = true := by decide
example : rule15 true true true false false = false := by decide

/- 原文
第二十一条　任何单位和个人不得在市、县（市、区）人民政府禁止的区域和时段内燃放烟花爆竹、露天烧烤食品。
禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
建筑施工单位应当采取设置围挡、覆盖、洒水抑尘、冲洗地面等措施，防止扬尘污染。
运载垃圾、泥土、砂石、水泥、混凝土、灰浆、煤炭等散装、流体物料的机动车辆，应当采取外层覆盖或者密闭措施，防止泄漏遗撒。
宾馆、饭店、餐馆、食堂等排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保油烟达标排放，不得将油烟排入下水管网。
-/

/- 第三至五款扬尘、运输和餐饮油烟。本模型合并检查被问及的三类主体。施工须采取防尘措施，运输散装或流体物料须覆盖或密闭，排放油烟的餐饮须净化且达标，禁止排入下水管网。 -/
def rule21 (dustControl vehicleCovered vehicleSealed facilityOperating otherPurification emissionCompliant sewerDischarge : Bool) : Bool :=
  dustControl && (vehicleCovered || vehicleSealed) && (facilityOperating || otherPurification) && emissionCompliant && !sewerDischarge

theorem alternativePurificationMayQualify : rule21 true false true false true true false = true ∧ rule21 true false true false true true true = false := by decide

example : rule21 true false true false true true false = true := by decide
example : rule21 true false true false true true true = false := by decide

/- 原文
第四十条　违反本条例第十五条第三款，第十七条第二款，第十九条第二款、第三款，第二十条第一项，第二十一条第一款、第二款、第三款、第四款规定的，由城市管理主管部门依照《中华人民共和国生态环境法典》和相关法律法规的规定处理。
违反本条例第二十条第四项，第二十三条规定的，由公安机关依照《中华人民共和国治安管理处罚法》《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《四川省〈中华人民共和国道路交通安全法〉实施办法》等法律法规的规定处理。
违反本条例第十五条第一款、第二款，第十八条第一款规定的，由公安、农业、城市管理、城乡规划、国土资源、水务、交通运输等负有查处职责的机关依照《中华人民共和国治安管理处罚法》《中华人民共和国动物防疫法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《四川省城乡规划条例》《四川省预防控制狂犬病条例》等法律法规的规定处理。
-/

/- 第一款部分事项的移送归口。违反第十五条第三款、第十七条第二款、第十九条第二或第三款、第二十条第一项、第二十一条第三或第四款的，由城市管理主管部门处理。本模型限于上述条款。 -/
def rule40 (petWaste article17p2 article19p2 article19p3 article20i1 constructionDust bulkTransport : Bool) : Bool :=
  petWaste || article17p2 || article19p2 || article19p3 || article20i1 || constructionDust || bulkTransport

theorem listedTransportViolationGoesToCityManagement : rule40 false false false false false false true = true ∧ rule40 false false false false false false false = false := by decide

example : rule40 false false false false false false true = true := by decide
example : rule40 false false false false false false false = false := by decide

/- 原文
第四十二条　本条例自2018年7月1日起施行。
-/

/- 施行日。原文规定自2018年7月1日起施行。日期参数为已验证的公历日期，判定仅涉及原文施行起点。 -/
def article42Commenced (year month day : Nat) : Bool :=
  2018 < year || (year = 2018 && (7 < month || (month = 7 && 1 ≤ day)))

theorem commencementBoundary :
    article42Commenced 2018 7 1 = true ∧ article42Commenced 2018 6 30 = false := by decide

example : article42Commenced 2018 7 1 = true := by decide
example : article42Commenced 2018 6 30 = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市城市管理条例»
