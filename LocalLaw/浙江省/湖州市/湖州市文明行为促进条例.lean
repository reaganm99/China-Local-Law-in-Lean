import Std

/- 《湖州市文明行为促进条例》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市文明行为促进条例»

/- 原文
第十五条　不得在城市、镇建成区的禁止水域内进行洗澡、游泳、洗涤、捕捞等活动。
城市、镇建成区禁止水域的范围和禁止的活动，由市、县（区）人民政府公告确定。
-/

/- 城市、镇建成区禁止水域的活动。建成区内经公告确定的禁止水域中，公告所禁止的活动不得进行。 -/
def waterActivityProhibited (builtUp designatedWater designatedActivity : Bool) : Bool :=
  builtUp && designatedWater && designatedActivity

theorem noWaterProhibitionOutsideAnnouncement (builtUp designatedWater designatedActivity : Bool)
    (missing : builtUp = false ∨ designatedWater = false ∨ designatedActivity = false) :
    waterActivityProhibited builtUp designatedWater designatedActivity = false := by
  rcases missing with h | h | h <;> simp [waterActivityProhibited, h]

example : waterActivityProhibited true true true = true := by decide
example : waterActivityProhibited true true false = false := by decide

/- 原文
第三十七条　违反本条例规定，应当受到罚款行政处罚的行为人，可以申请参加社会服务。行为人完成相应社会服务的，经相关主管部门认定，可以依法从轻、减轻或者不予处罚。
社会服务的具体办法，由市人民政府制定。
-/

/- 社会服务与罚款行政处罚。违反本条例且应受罚款行政处罚者可申请参加社会服务。完成相应服务并获主管部门认定后，可以依法从轻、减轻或者不予处罚。 -/
def mayApplyForService (violated fineApplicable : Bool) : Bool :=
  violated && fineApplicable

def serviceDispositionAvailable (violated fineApplicable completed recognized : Bool) : Bool :=
  mayApplyForService violated fineApplicable && completed && recognized

theorem serviceApplicationAloneInsufficient (violated fineApplicable recognized : Bool) :
    serviceDispositionAvailable violated fineApplicable false recognized = false := by
  simp [serviceDispositionAvailable]

example : serviceDispositionAvailable true true true true = true := by decide
example : serviceDispositionAvailable true true true false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市文明行为促进条例»
