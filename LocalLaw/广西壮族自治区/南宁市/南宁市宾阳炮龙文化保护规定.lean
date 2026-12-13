import Std

/- 《南宁市宾阳炮龙文化保护规定》
南宁市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市宾阳炮龙文化保护规定»

/- 原文
第十八条　宾阳炮龙文化展示展演活动中燃放烟花爆竹的，应当使用安全环保的烟花爆竹产品，遵守烟花爆竹管理、易制爆危险化学品管理等相关规定。
宾阳县人民政府应当制定安全环保系数高、适合宾阳炮龙文化展示展演活动燃放的烟花爆竹技术规范。制定烟花爆竹技术规范应当充分听取炮龙文化保护行业协会、非物质文化遗产代表性项目的代表性传承人、相关村（居）民代表、烟花爆竹企业等宾阳炮龙文化展示展演活动参与者的意见。鼓励、支持宾阳炮龙文化展示展演活动参与者采购、使用符合技术规范的烟花爆竹。
-/

/- 制定规范时的意见征求程序。制定规范应当充分听取展示展演活动参与者意见，输入记录是否已充分听取所列各类参与者及其他相关参与者意见 -/
def consultationMet (association heritageRepresentatives residentRepresentatives
    enterprises otherParticipants : Bool) : Bool :=
  association && heritageRepresentatives && residentRepresentatives &&
    enterprises && otherParticipants

theorem missingResidentInputFailsConsultation (association heritage enterprises others : Bool) :
    consultationMet association heritage false enterprises others = false := by
  cases association <;> cases heritage <;> rfl

example : consultationMet true true true true true = true := rfl
example : consultationMet true true true false true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市宾阳炮龙文化保护规定»
