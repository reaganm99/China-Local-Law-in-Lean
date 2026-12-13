import Std

/- 《娄底市资江保护条例》
娄底市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市资江保护条例»

/- 原文
第十六条　市、资江流域县（市）人民政府农业农村、生态环境等有关主管部门应当指导农业生产者科学合理施用化肥和农药，推广有机肥使用，推进农作物秸秆资源化利用、农用薄膜与农业投入品包装回收处置，净化农田排水及地表径流，防止农业面源污染。
-/

/- 农业主管部门相关工作，农用薄膜和包装回收处置。推进农用薄膜和农业投入品包装两类废弃物的回收处置。 -/
def article16RecoveryCoverage (film packaging : Bool) : Bool := film && packaging

theorem article16_film_alone_is_insufficient :
    article16RecoveryCoverage true false = false := by decide

example : article16RecoveryCoverage true true = true := by decide
example : article16RecoveryCoverage false true = false := by decide

end LocalLaw.«湖南省».«娄底市».«娄底市资江保护条例»
