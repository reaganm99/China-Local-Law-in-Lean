import Std

/- 《淄博市水土保持条例》
淄博市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市水土保持条例»

/- 原文
第一条　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》《山东省水土保持条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 水土资源立法目的。预防治理水土流失、保护和合理利用水土资源均为立法目的。 -/
def soilConservationPurpose (prevention treatment protection prudentUse : Bool) : Bool := prevention && treatment && protection && prudentUse

theorem soilConservationPurpose_rule (prevention treatment protection prudentUse : Bool) :
    soilConservationPurpose prevention treatment protection prudentUse = (prevention && treatment && protection && prudentUse) := rfl

example : soilConservationPurpose true true true true = true := by decide
example : soilConservationPurpose true true false true = false := by decide

/- 原文
第二十一条　依法应当编制水土保持方案的生产建设项目，生产建设单位对生产建设活动中排弃的砂、石、土、矸石、尾矿、废渣等应当综合利用；不能综合利用，确需废弃的，应当堆放在水土保持方案确定的弃渣场或者专门存放地，并落实防治措施。
下列区域不得设置弃渣场或者专门存放地：
（一）饮用水水源保护区、泥石流易发区和崩塌、滑坡危险区；
（二）河道及水库、大型塘坝等水利工程项目管理范围；
（三）危及重要基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域；
（四）其他依法不能设置弃渣场或者专门存放地的区域。
-/

/- 弃渣存放条件。应编方案的项目，其不能综合利用且确需废弃的材料应堆放于方案确定场所并落实防治措施。 -/
def soilWasteStorage (planRequired cannotReuse necessary designated mitigation : Bool) : Bool := planRequired && cannotReuse && necessary && designated && mitigation

theorem soilWasteStorage_rule (planRequired cannotReuse necessary designated mitigation : Bool) :
    soilWasteStorage planRequired cannotReuse necessary designated mitigation = (planRequired && cannotReuse && necessary && designated && mitigation) := rfl

example : soilWasteStorage true true true true true = true := by decide
example : soilWasteStorage true true true false true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市水土保持条例»
