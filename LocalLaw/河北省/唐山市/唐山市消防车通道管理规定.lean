import Std

/- 《唐山市消防车通道管理规定》
唐山市人民代表大会常务委员会 · 索引公布日 2024-07-29，施行日 2024-11-09
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市消防车通道管理规定»

/- 原文
第四条　消防救援机构负责督促、指导建筑物的管理使用单位或者住宅区的物业服务人在其管理区域内划设消防车通道标志、标线和设置警示牌，并定期维护，保证鲜明醒目。
建立健全消防车通道违法行为举报投诉制度，公布举报投诉方式。依法查处消防车通道相关违法行为，需要查询停放于消防车通道上机动车所有人身份信息和联系方式的，公安机关交通管理部门应当及时提供。
对给予警告、罚款、行政拘留等行政处罚的单位和个人，依法将行政处罚中反映信用主体信用状况的信息记入企业信用档案和个人诚信记录，并报送至社会信用信息平台。
-/

/- 第四条第二款第一句。消防救援机构建立健全举报投诉制度，并公布举报投诉方式。 -/
def reportingDutyMet (systemEstablished publicationMade : Bool) : Bool :=
  systemEstablished && publicationMade

theorem reportingDutyRequiresSystemAndPublication (systemEstablished publicationMade : Bool)
    (met : reportingDutyMet systemEstablished publicationMade = true) :
    systemEstablished = true ∧ publicationMade = true := by
  exact Bool.and_eq_true_iff.mp met

example : reportingDutyMet true true = true := rfl
example : reportingDutyMet false true = false := rfl
example : reportingDutyMet true false = false := rfl

/- 原文
第九条　消防救援机构对下列占用、堵塞、封闭消防车通道，妨碍消防车通行的行为，依照《中华人民共和国消防法》的规定予以处罚：
（一）在消防车通道上停车或者堆放货物、杂物、垃圾等；
（二）在消防车通道上设置停车位、构筑物、固定隔离桩等障碍物；
（三）永久封闭消防车通道，或者采取封闭式管理的消防车通道出入口，在火灾扑救和应急救援时不能立即打开；
（四）在居民小区、城中村出入口消防车通道上设置路障；
（五）其他占用、堵塞、封闭消防车通道，妨碍消防车通行的行为。
-/

/- 第九条处罚转致。将行为是否属于本条列举情形及是否妨碍消防车通行作为认定前提；两项俱备时，由消防救援机构依照消防法处罚。 -/
def fireLawPenaltyReferral (listedConduct impedesPassage : Bool) : Bool :=
  listedConduct && impedesPassage

theorem listedConductRequiresImpediment (impedesPassage : Bool)
    (referred : fireLawPenaltyReferral true impedesPassage = true) :
    impedesPassage = true := by
  exact referred

example : fireLawPenaltyReferral true true = true := rfl
example : fireLawPenaltyReferral true false = false := rfl
example : fireLawPenaltyReferral false true = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市消防车通道管理规定»
