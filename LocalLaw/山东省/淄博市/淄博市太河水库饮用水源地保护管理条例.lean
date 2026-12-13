import Std

/- 《淄博市太河水库饮用水源地保护管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2026-07-28，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市太河水库饮用水源地保护管理条例»

/- 原文
第二条　本条例适用于太河水库饮用水源地（以下简称水源地）的保护管理。
水源地保护范围，包括太河水库饮用水水源地一级保护区、二级保护区、准保护区。
-/

/- 水源地保护区域。条例覆盖太河水库饮用水水源地的一级、二级及准保护区。 -/
inductive TaiheZone where
  | primary | secondary | quasi | outside

def taiheZoneCovered (isTaihe : Bool) (zone : TaiheZone) : Bool :=
  isTaihe && match zone with
  | .primary | .secondary | .quasi => true
  | .outside => false

theorem taiheQuasiZoneCovered : taiheZoneCovered true .quasi = true := by decide

example : taiheZoneCovered true .primary = true := by decide
example : taiheZoneCovered true .outside = false := by decide

/- 原文
第三条　水源地的水质按照国家《地表水环境质量标准》Ⅱ类水实施保护。
-/

/- 水源地水质保护标准。水源地实施地表水环境质量Ⅱ类水标准。 -/
def taiheQualityClass (classNumber : Nat) : Bool :=
  classNumber == 2

theorem taiheQualityClassIsTwo (classNumber : Nat)
    (h : taiheQualityClass classNumber = true) : classNumber = 2 := by
  simpa [taiheQualityClass] using h

example : taiheQualityClass 2 = true := by decide
example : taiheQualityClass 3 = false := by decide

/- 原文
第十条　太河水库百年一遇防洪水位线（高程236.71米）水平向外延伸一百米以内的水域和陆域，饮用水引水渠两侧水平向外延伸十米以内的区域，为一级保护区。
除一级保护区以外，北起水库大坝，南至源泉镇淄河桥，西起辛大铁路，东至洪峨公路东太河村北段及东太河村以南、西皮峪村以北，淄河东岸向外延伸五百米的区域，为二级保护区。区域内含源泉东村、源泉西村、源泉北村、西皮峪村、郑家村、城子村、南镇后村、北镇后村、西石门村、东石门村、淄河村、前怀村、马陵村、孙家庄村、西南牟村、东南牟村、北牟村、南阳村、太河村、东崖村、东太河村、后庄村、东峪村。
除一级、二级保护区以外，太河水库大坝以上淄河流域为准保护区。区域内含博山区石马镇、博山镇、池上镇全境，以及博山区源泉镇、淄川区太河镇、西河镇位于淄河与孝妇河分水岭以东区域。
-/

/- 一级保护区水平向外延伸范围。以厘米表示距离，库区基线外一百米和引水渠两侧十米均含界。 -/
def taihePrimaryBuffers (fromFloodLine fromIntakeCanal : Nat) : Bool :=
  decide (fromFloodLine ≤ 10000 ∨ fromIntakeCanal ≤ 1000)

theorem taihePrimaryIncludesEndpoints :
    taihePrimaryBuffers 10000 1001 = true ∧ taihePrimaryBuffers 10001 1000 = true := by decide

example : taihePrimaryBuffers 9999 1001 = true := by decide
example : taihePrimaryBuffers 10001 1001 = false := by decide

/- 原文
第十六条　在二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置油库、炸药库和化学物品仓库；
（三）向河道倾倒、填埋工业废渣、废液以及建筑、生产、生活垃圾或者堆放秸秆；
（四）未采取防溢、防渗、防漏、防挥发和防火防爆措施运输油类以及其他有毒有害物质；
（五）未按规定采取措施从事网箱养殖、旅游；
（六）建设畜禽养殖场；
（七）其他违反法律、法规规定可能对水体造成危害的行为。
在二级保护区内禁止的行为，在一级保护区内同时禁止。
-/

/- 一级与二级保护区的排污建设项目。一级和二级保护区都禁止新建、改建或扩建排放污染物的建设项目。 -/
def taihePollutingWorksBan (primary secondary regulatedPollutingWorks : Bool) : Bool :=
  (primary || secondary) && regulatedPollutingWorks

theorem taihePollutingWorksBanCondition : taihePollutingWorksBan true false true = true := by
  decide

example : taihePollutingWorksBan false true true = true := by decide
example : taihePollutingWorksBan false false true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市太河水库饮用水源地保护管理条例»
