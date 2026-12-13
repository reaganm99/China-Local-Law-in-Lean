import Std

/- 《晋中市电梯安全条例》
晋中市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市电梯安全条例»

/- 原文
第十六条　电梯使用单位为电梯安全使用的责任主体，按照下列规定确定：
（一）新安装未移交所有权人的，项目建设单位为使用单位；
（二）委托物业服务企业或者其他管理人管理的，受托人为使用单位；
（三）单一产权且自行管理的，所有权人为使用单位；
（四）共有产权共有人未委托的，共有人或者实际管理人为使用单位；
（五）出租房屋内安装的电梯或者出租电梯的，出租人为使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定。
根据前款规定无法确定使用单位的，由电梯所在地乡（镇）人民政府、街道办事处协调确定使用单位。
-/

/- 第五项、第二款。出租情形须考虑法律规定和当事人约定，无法按第一款确定时由属地协调 -/
def lessorIsDefaultUseEntity (leased separateLaw separateAgreement : Bool) : Bool :=
  leased && !separateLaw && !separateAgreement

def localCoordinationRequired (determinedUnderFirstParagraph : Bool) : Bool :=
  !determinedUnderFirstParagraph

theorem leaseDefaultBlockedByAgreement (leased separateLaw : Bool) :
    lessorIsDefaultUseEntity leased separateLaw true = false := by
  simp [lessorIsDefaultUseEntity]

example : lessorIsDefaultUseEntity true false false = true := by decide
example : lessorIsDefaultUseEntity true true false = false := by decide
example : localCoordinationRequired false = true := by decide
example : localCoordinationRequired true = false := by decide

/- 原文
第三十二条　市、县（市、区）人民政府市场监督管理部门依法履行职责时，发现电梯存在事故隐患或者违反法律、法规和安全技术规范的，应当以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。
-/

/- 书面监察指令的触发条件。市场监管部门依法履职发现事故隐患或规范违法时应发书面指令 -/
def writtenOrderRequired (marketRegulatorOnDuty discoveredHazard discoveredViolation : Bool) :
    Bool :=
  marketRegulatorOnDuty && (discoveredHazard || discoveredViolation)

theorem violationTriggersWrittenOrder (discoveredHazard : Bool) :
    writtenOrderRequired true discoveredHazard true = true := by
  simp [writtenOrderRequired]

example : writtenOrderRequired true true false = true := by decide
example : writtenOrderRequired true false false = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市电梯安全条例»
