import Std

/- 《辽宁省防沙治沙条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2009-05-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省防沙治沙条例»

/- 原文
第十四条　在综合治理区内禁止放牧、开垦、挖沙，禁止采伐天然林和砍挖灌木、野生药材及其他固沙植物，禁止对人工林进行除依法可以抚育更新性质之外的采伐。
-/

/- 仅核对综合治理区内天然林和人工林采伐分支，林种及法定抚育更新性质由外部确认。天然林禁止采伐，人工林禁止依法可以抚育更新性质以外的采伐。 -/
inductive Forest where
  | natural | planted

def cuttingBar (inZone : Bool) (kind : Forest) (lawfulTending : Bool) : Bool :=
  inZone && match kind with
    | .natural => true
    | .planted => !lawfulTending

theorem noExtensionToNatural (f : Bool) : cuttingBar true .natural f = true := rfl
example : cuttingBar true .planted true = false := rfl
example : cuttingBar true .planted false = true := rfl
example : cuttingBar false .natural false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省防沙治沙条例»
