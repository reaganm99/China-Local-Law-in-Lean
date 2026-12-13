import Std

/- 《吐鲁番市城乡环境卫生管理条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2021-12-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市城乡环境卫生管理条例»

/- 原文
第十六条　工业垃圾、医疗卫生垃圾及其他易燃、易爆、放射性等有毒、有害废弃物，应当按照国家规定处置。
-/

/- 工业垃圾处置依据。工业垃圾应按国家规定处置。 -/
def industrialWasteDisposalCompliant (industrialWaste followsNationalRules : Bool) : Bool :=
  !industrialWaste || followsNationalRules

theorem industrialWasteRequiresNationalCompliance :
    industrialWasteDisposalCompliant true false = false := by decide

example : industrialWasteDisposalCompliant true true = true := by decide
example : industrialWasteDisposalCompliant true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市城乡环境卫生管理条例»
