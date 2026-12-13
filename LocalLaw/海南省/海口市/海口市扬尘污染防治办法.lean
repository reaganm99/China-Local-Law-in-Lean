import Std

/- 《海口市扬尘污染防治办法》
海口市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-04-02
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
-/

namespace LocalLaw.«海南省».«海口市».«海口市扬尘污染防治办法»

/- 原文
第十六条　桥梁工程主体施工除符合本办法第十二条至第十四条的规定外，还应当采用密闭容器垂直清运或者管道清运的方式清运桥上的建筑垃圾等物料。
-/

/- 桥梁主体施工的清运要求。以第十二至十四条符合情况和清运方式为审查输入。 -/
inductive BridgeWasteRemoval where
  | sealedVerticalContainer | pipe | other

def bridgeRemovalCompliant (article12 article13 article14 : Bool) (mode : BridgeWasteRemoval) : Bool :=
  article12 && article13 && article14 && (match mode with
    | .sealedVerticalContainer | .pipe => true
    | .other => false)

theorem compliant_pipe_removal : bridgeRemovalCompliant true true true .pipe = true := rfl

example : bridgeRemovalCompliant true true true .sealedVerticalContainer = true := rfl
example : bridgeRemovalCompliant true true false .pipe = false := rfl
example : bridgeRemovalCompliant true true true .other = false := rfl

end LocalLaw.«海南省».«海口市».«海口市扬尘污染防治办法»
