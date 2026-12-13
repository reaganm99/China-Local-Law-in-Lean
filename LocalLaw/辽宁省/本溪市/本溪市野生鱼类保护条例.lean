import Std

/- 《本溪市野生鱼类保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-04-01
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市野生鱼类保护条例»

/- 原文
第一条　为保护野生鱼类资源，维护生态平衡和生物多样性，根据《中华人民共和国渔业法》《辽宁省渔业管理条例》等法律法规，结合我市实际，制定本条例。
-/

/- 立法目的。列举鱼类资源、生态平衡和生物多样性三项目的 -/
inductive FishPolicyGoal where
  | fishResources | ecologicalBalance | biodiversity | transportation

def fishPolicyGoal : FishPolicyGoal → Bool
  | .fishResources | .ecologicalBalance | .biodiversity => true
  | .transportation => false
theorem ecological_balance_is_stated_goal : fishPolicyGoal .ecologicalBalance = true := rfl
example : fishPolicyGoal .biodiversity = true := by decide
example : fishPolicyGoal .transportation = false := by decide

/- 原文
第七条　任何组织和个人都有权向有关部门举报或控告违反本条例行为，有关部门应当及时依法处理。
-/

/- 违法行为的举报或控告。任何组织和个人均可通过这两种渠道向有关部门反映违反本条例的行为 -/
inductive Reporter where
  | organization | individual

inductive ReportChannel where
  | report | accusation | unrelated

def authorizedChannel (_ : Reporter) (channel : ReportChannel) (aboutViolation : Bool) : Bool :=
  match channel with
  | .report | .accusation => if aboutViolation then true else false
  | .unrelated => false
theorem individual_may_file_accusation : authorizedChannel .individual .accusation true = true := rfl
example : authorizedChannel .organization .report true = true := by decide
example : authorizedChannel .individual .accusation false = false := by decide

/- 原文
第十条　进行水下爆破、勘探、施工作业，对渔业资源有严重影响的，作业单位应当事先同县级以上人民政府渔业行政主管部门协商，采取措施，防止或者减少对野生鱼类的损害；造成野生鱼类资源损失的，由县级以上人民政府责令赔偿。
-/

/- 县级以上政府责令赔偿。对本条所涉作业导致的野生鱼类资源损失设置责令赔偿条件 -/
def compensationOrder (coveredOperation wildFishResourceLoss : Bool) : Bool :=
  coveredOperation && wildFishResourceLoss
theorem covered_loss_triggers_compensation_order : compensationOrder true true = true := rfl
example : compensationOrder true true = true := by decide
example : compensationOrder true false = false := by decide

/- 原文
第十三条　禁止下列危害野生鱼类的行为:
（一）使用炸鱼、毒鱼、电鱼等破坏性方法以及他禁用的捕捞方法进行捕捞；
（二）使用禁用的渔具；
（三）使用小于最小网目尺寸的网具进行捕捞；
（四）捕捞的渔获物中幼鱼超过规定的比例；
（五）在禁渔区或禁渔期内销售非法捕捞的渔获物；
（六）制造、销售禁用的渔具；
（七）在天然水域内投放杂交物种、转基因物种、外来物种及其他不符合生态要求的水生生物物种；
（八）其他危害野生鱼类的行为。
-/

/- 禁渔区或禁渔期销售非法渔获物。建模第五项所列销售禁令 -/
def saleProhibited (illegalCatch closedArea closedSeason : Bool) : Bool :=
  illegalCatch && (closedArea || closedSeason)
theorem closed_season_suffices_for_sale_prohibition : saleProhibited true false true = true := rfl
example : saleProhibited true true false = true := by decide
example : saleProhibited false true true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市野生鱼类保护条例»
