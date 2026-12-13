import Std

/- 《衡水市地下水管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市地下水管理条例»

/- 原文
第十九条　工业生产应当推广应用国家鼓励的工业节水技术、工艺和设备，依法淘汰相关落后产能，优化调整工业产业布局。
除酿酒、食品、制药等对水质有特殊要求的企业外，工业生产应当优先使用符合要求的再生水。
-/

/- 再生水优先使用义务。工业生产且企业对水质无特殊要求时，对符合要求的再生水适用优先使用义务 -/
def reclaimedWaterPriority (industrial specialQuality meetsRequirements : Bool) : Bool :=
  industrial && !specialQuality && meetsRequirements

theorem specialWaterQualityExcludesPriority (industrial meetsRequirements : Bool) :
    reclaimedWaterPriority industrial true meetsRequirements = false := by
  cases industrial <;> rfl

example : reclaimedWaterPriority true false true = true := by decide
example : reclaimedWaterPriority true false false = false := by decide

/- 原文
第四十二条　违反本条例第十七条规定，地下水取水工程未安装计量设施、计量设施不合格或者运行不正常的，依照《地下水管理条例》第五十六条的规定予以处罚。
-/

/- 取水工程计量违规的处罚依据。取水工程违反第十七条的三类计量情形之一时，适用所引第五十六条 -/
def meterSanctionReferral (groundwaterProject violatesArt17 installed qualified normal : Bool) :
    Bool :=
  groundwaterProject && violatesArt17 && (!installed || !qualified || !normal)

theorem abnormalMeterTriggersSanctionReferral :
    meterSanctionReferral true true true true false = true := by decide

example : meterSanctionReferral true true false false false = true := by decide
example : meterSanctionReferral true false true true false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市地下水管理条例»
