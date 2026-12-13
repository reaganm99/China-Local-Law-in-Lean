import Std

/- 《阜阳市文明行为促进条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2021-01-04，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市文明行为促进条例»

/- 原文
第二十条　在公共环境卫生方面，重点治理下列不文明行为：
（一）在公共场所随地吐痰、便溺，乱扔果皮、烟头、纸屑等废弃物；
（二）随意倾倒、抛撒、堆放垃圾；
（三）在道路、居民区或者其他公共区域焚烧、抛撒丧葬祭奠物品；
（四）在公共建筑物、公共设施设备上乱涂乱画、乱贴乱挂小广告；
（五）违反规定露天焚烧秸秆、落叶、垃圾等。
-/

/- 第五项。违反规定且露天焚烧所列废弃物的，属于重点治理范围。 -/
def focusBurning (violatesRules openAir listedWaste : Bool) : Bool :=
  violatesRules && openAir && listedWaste

theorem noFocusBurningWhenCompliantOrNotOpenAir
    (violatesRules openAir listedWaste : Bool)
    (h : violatesRules = false ∨ openAir = false) :
    focusBurning violatesRules openAir listedWaste = false := by
  rcases h with h | h
  · simp [focusBurning, h]
  · simp [focusBurning, h]

example : focusBurning true true true = true := by decide
example : focusBurning true false true = false := by decide

/- 原文
第二十八条　市、县(市、区）精神文明建设工作机构和有关部门应当建立健全道德模范、时代楷模、最美人物、身边好人、优秀志愿者等先进人物的举荐、评选、表彰奖励、帮扶礼遇等机制，广泛宣传先进人物的先进事迹和突出贡献。
-/

/- 机制建设与宣传。适用机构应建立健全举荐等机制，并广泛宣传先进事迹和突出贡献。 -/
def meetsRoleModelDuties
    (covered nomination selection recognition support publicity : Bool) : Bool :=
  !covered || (nomination && selection && recognition && support && publicity)

theorem mechanismsAloneInsufficient (nomination selection recognition support : Bool) :
    meetsRoleModelDuties true nomination selection recognition support false = false := by
  simp [meetsRoleModelDuties]

example : meetsRoleModelDuties true true true true true true = true := by decide
example : meetsRoleModelDuties true true true true true false = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市文明行为促进条例»
