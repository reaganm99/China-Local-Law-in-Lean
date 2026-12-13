import Std

/- 《内江市城市市容和环境卫生管理条例》
内江市人民代表大会常务委员会 · 索引公布日 2019-09-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
-/

namespace LocalLaw.«四川省».«内江市».«内江市城市市容和环境卫生管理条例»

/- 原文
第九条　临街建（构）筑物的防盗窗、防护网等设施和外立面的空调外机、遮阳（雨）棚等各类吊装物及其附属设施，应当规范设置，符合公共安全规定，保持美观、整洁、完好。
-/

/- 临街建（构）筑物相关设施的外观和维护。适用设施须兼具美观、整洁与完好三项状态。 -/
def article9AppearanceCompliant (attractive clean intact : Bool) : Bool :=
  attractive && clean && intact

theorem article9_requires_intact_condition (attractive clean : Bool) :
    article9AppearanceCompliant attractive clean false = false := by
  cases attractive <;> cases clean <;> rfl

example : article9AppearanceCompliant true true true = true := rfl
example : article9AppearanceCompliant true false true = false := rfl

end LocalLaw.«四川省».«内江市».«内江市城市市容和环境卫生管理条例»
