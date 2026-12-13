import Std

/- 《呼和浩特市大气污染防治条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大气污染防治条例»

/- 原文
第三十条　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体。
旗县区的城市建成区、城市新区、开发区和其他依法需要特殊保护的区域内禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
-/

/- 第一款恶臭排放防治措施。产生恶臭气体的经营者须科学选址并留出合理防护距离，且安装净化装置或采取其他防止排放的措施 -/
def odorControls (site distance purifier otherMeasure : Bool) : Bool :=
  site && distance && (purifier || otherMeasure)

theorem odorControlsAtSuitableSite (purifier otherMeasure : Bool) :
    odorControls true true purifier otherMeasure = (purifier || otherMeasure) := rfl

example : odorControls true true false true = true := by decide
example : odorControls true true false false = false := by decide
example : odorControls true false true false = false := by decide

/- 原文
第三十五条　市人民政府会同包头市、鄂尔多斯市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。
-/

/- 重污染天气时段的联合应对。在重污染天气时段，呼和浩特与包头、鄂尔多斯、乌兰察布应同步实施联合应对措施 -/
def jointResponseRequired (heavyPollution : Bool) : Bool := heavyPollution

def jointResponseMet (hohhot baotou ordos ulanqab synchronized : Bool) : Bool :=
  hohhot && baotou && ordos && ulanqab && synchronized

theorem jointResponseNeedsFourthCity (hohhot baotou ordos synchronized : Bool) :
    jointResponseMet hohhot baotou ordos false synchronized = false := by
  simp [jointResponseMet]

example : jointResponseRequired true = true ∧
    jointResponseMet true true true true true = true := by decide
example : jointResponseMet true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大气污染防治条例»
