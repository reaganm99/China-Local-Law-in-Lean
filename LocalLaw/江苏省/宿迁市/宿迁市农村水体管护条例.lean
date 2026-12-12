import Std

/- 《宿迁市农村水体管护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市农村水体管护条例»

/- 原文
第三条　本条例所称农村水体，是指中心城区以外的行政村、自然村以及乡镇人民政府、街道办事处所在地居民委员会范围内，自然形成或者人工修建的水体，包括小水沟、小水塘、小渠、小河流等，已经纳入县级以上水行政主管部门河道管理名录的河道除外。
本条例所称农村水体管护，是指对农村水体进行的日常巡查、保洁清淤、设施维护、污染防治、生态修复以及水质监测等维护管理活动。
-/

/- 第一款农村水体定义。中心城区以外规定居民点范围内自然形成或人工修建的水体计入范围，已纳入县级以上水行政主管部门河道管理名录的河道除外 -/
inductive WaterOrigin where
  | natural | artificial
  deriving DecidableEq

def ruralWaterBody (outsideCentralArea inListedSettlement listedChannel : Bool)
    (origin : WaterOrigin) : Bool :=
  outsideCentralArea && inListedSettlement && !listedChannel &&
    match origin with
    | .natural => true
    | .artificial => true

theorem listedChannelsExcluded (outsideCentralArea inListedSettlement : Bool)
    (origin : WaterOrigin) :
    ruralWaterBody outsideCentralArea inListedSettlement true origin = false := by
  cases outsideCentralArea <;> cases inListedSettlement <;> rfl

example : ruralWaterBody true true false .artificial = true := rfl
example : ruralWaterBody true true true .natural = false := rfl
example : ruralWaterBody false true false .natural = false := rfl

/- 原文
第四条　下列农村水体应当纳入管护范围：
（一）饮用水源及其关联水体；
（二）生产型水体，包括具有农田灌溉、排涝功能的沟渠，用于农业蓄水、抗旱的塘坝，以及人工开挖的种植、养殖塘口等；
（三）生态型水体，包括本土水生生物栖息的自然小河流等；
（四）景观型水体，包括美化村容村貌、兼具调蓄功能的村庄景观塘等；
（五）其他依法应当管护的农村水体。
-/

/- 管护范围。属于农村水体且至少符合一项列明类别或其他法定管护条件的水体应纳入管护 -/
def mustIncludeInManagement (rural drinking related production ecology landscape
    otherwiseRequired : Bool) : Bool :=
  rural && (drinking || related || production || ecology || landscape || otherwiseRequired)

theorem landscapeAloneSuffices (drinking related production ecology otherwiseRequired : Bool) :
    mustIncludeInManagement true drinking related production ecology true otherwiseRequired =
      true := by
  simp [mustIncludeInManagement]

example : mustIncludeInManagement true false false false false true false = true := rfl
example : mustIncludeInManagement false false false false false true false = false := rfl
example : mustIncludeInManagement true false false false false false false = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市农村水体管护条例»
