import Std

/- 《鸡西市城市公园管理条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2019-10-23，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市城市公园管理条例»

/- 原文
第十三条　任何单位和个人不得擅自占用、挖掘公园绿地，不得擅自砍伐、移植和非正常修剪公园树木。因城市建设确需临时占用、挖掘公园绿地或者砍伐、移植和非正常修剪公园树木的，须经城市园林绿化行政主管部门同意，并按照相关规定办理手续。\
-/

/- 城市建设确需实施条列公园绿地或树木作业。主管部门同意与办理相关手续均为条件 -/
def parkWorksProcedureSatisfied (consent paperwork : Bool) : Bool :=
  consent && paperwork

theorem parkWorksFailWithoutConsent (paperwork : Bool) :
    parkWorksProcedureSatisfied false paperwork = false := by
  rfl

example : parkWorksProcedureSatisfied true true = true := rfl
example : parkWorksProcedureSatisfied true false = false := rfl

/- 原文
第二十三条　在公园开展广场舞、乐器演奏、播放歌曲、唱歌等文化娱乐活动，应当在公园管理单位规定的区域和时段进行，所产生的社会生活噪声不得违反相关规定。
广场舞等健身活动倡导使用无声播放设备。
-/

/- 公园文化娱乐活动。活动须在规定区域与时段进行，噪声须符合相关规定 -/
def parkEntertainmentCompliant (inDesignatedArea inDesignatedHours noiseCompliant : Bool) : Bool :=
  inDesignatedArea && inDesignatedHours && noiseCompliant

theorem parkEntertainmentFailsOutsideHours (inDesignatedArea noiseCompliant : Bool) :
    parkEntertainmentCompliant inDesignatedArea false noiseCompliant = false := by
  cases inDesignatedArea <;> rfl

example : parkEntertainmentCompliant true true true = true := rfl
example : parkEntertainmentCompliant true true false = false := rfl

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市城市公园管理条例»
