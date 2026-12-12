import Std

/-
《北京市乡村振兴促进条例》 · 2024年5月31日通过，2024年7月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
-/

namespace LocalLaw.«北京市».«乡村振兴促进»

/- 原文
第五十一条　村规民约应当弘扬社会主义核心价值观，倡导孝老爱亲、尊重妇女、关爱儿童、扶弱济困、勤俭节约、和谐邻里、诚实守信、健康卫生等文明风尚。

村规民约不得与宪法、法律法规和国家政策相抵触，不得有侵犯村民人身权利、民主权利和合法财产权利的内容。
-/

-- 仅建模第二款的禁止性要求，第一款的倡导性内容不在此定义中。
@[reducible]
def meetsProhibitions (conflictsWithHigherNorms infringesPersonalRights
    infringesDemocraticRights infringesLawfulPropertyRights : Bool) : Prop :=
  conflictsWithHigherNorms = false ∧ infringesPersonalRights = false ∧
    infringesDemocraticRights = false ∧ infringesLawfulPropertyRights = false

theorem villageConventionProtectsDemocraticRights {conflict personal democratic property : Bool}
    (h : meetsProhibitions conflict personal democratic property) : democratic = false :=
  h.2.2.1

example : meetsProhibitions false false false false := by decide
example : ¬ meetsProhibitions false false true false := by decide
example : ¬ meetsProhibitions true false false false := by decide

end LocalLaw.«北京市».«乡村振兴促进»
