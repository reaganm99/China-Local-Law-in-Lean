import Std

/- 《徐州市扬尘污染防治条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市扬尘污染防治条例»

/- 原文
第二十一条　易产生扬尘污染的工业企业、港口、码头、道路货物运输站（场）的物料堆场以及填埋场、消纳场、预拌混凝土站、预拌砂浆站、水稳拌和站、再生资源回收经营场所等，应当采取下列扬尘污染防治措施：
（一）划分物料堆放区域和道路的界线，及时清除遗撒的物料，保持物料堆放区域和道路整洁；
（二）贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石、建筑垃圾等易产生扬尘的物料应当密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染；
（三）装卸物料，可以密闭作业的应当密闭，避免作业起尘；不能密闭作业的，采取洒水、喷淋或者其他有效的防尘措施；
（四）对物料堆场、道路进行硬化处理；在出口处设置车辆冲洗设施，运输车辆冲洗干净后方可出场。
-/

/- 第二项不能密闭的易扬尘物料贮存。严密围挡不得低于堆放物高度，同时须有有效覆盖 -/
def unenclosedStorageCompliant (pileHeight barrierHeight : Nat)
    (tightBarrier effectiveCover : Bool) : Bool :=
  decide (pileHeight ≤ barrierHeight) && tightBarrier && effectiveCover

theorem unenclosedStorage_atEqualHeight (height : Nat) :
    unenclosedStorageCompliant height height true true = true := by
  simp [unenclosedStorageCompliant]

example : unenclosedStorageCompliant 5 5 true true = true := by decide
example : unenclosedStorageCompliant 5 4 true true = false := by decide
example : unenclosedStorageCompliant 5 6 true false = false := by decide

/- 原文
第二十四条　园林绿化施工和养护，应当采取下列扬尘污染防治措施：
（一）园林绿化作业土壤不得在道路路面直接堆放，施工和养护作业结束后二十四小时内清运种植土、弃土、垃圾等；不能及时清运的，采取覆盖、洒水抑尘等防尘措施；
（二）栽植行道树等绿植，种植土低于围挡边石或者道板，高出的泥土及时清除；所挖树穴在二十四小时内不能栽植的，对树穴和种植土采取覆盖等防尘措施；
（三）对城市道路绿化带、行道树下的裸露地面进行绿化或者透水铺装；
（四）对道路中心隔离带、分车带以及路边的裸露地面进行绿化，回填土边缘低于路缘石，高出的泥土及时清除。
-/

/- 第一项作业结束后清运种植土、弃土和垃圾。二十四小时内清运，不能及时清运时采取覆盖、洒水抑尘等措施 -/
def gardenCleanupCompliant (clearedWithin24Hours cannotClearWithin24Hours
    effectiveDustControl : Bool) : Bool :=
  clearedWithin24Hours || (cannotClearWithin24Hours && effectiveDustControl)

theorem gardenCleanup_noFallback :
    gardenCleanupCompliant false true false = false := by decide

example : gardenCleanupCompliant false true true = true := by decide
example : gardenCleanupCompliant true false false = true := by decide
example : gardenCleanupCompliant false false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市扬尘污染防治条例»
