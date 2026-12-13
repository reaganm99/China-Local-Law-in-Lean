import Std

/- 《十堰市农业面源污染防治条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市农业面源污染防治条例»

/- 原文
第十八条　水产养殖者应当严格按照国家和湖北省有关规定，科学合理投饵、使用药物，依法规范使用抗生素等药品，禁止在渔用饲料中添加激素类药品和国家规定的其他禁用药品。
鼓励和支持陆基设施渔业等标准化水产养殖技术和绿色健康养殖模式，强化农业生态环境保护。
-/

/- 第二款。鼓励和支持标准化水产养殖技术和绿色健康养殖模式。 -/
def qualifiesForEncouragement (standardTechnology greenModel : Bool) : Bool :=
  standardTechnology || greenModel

theorem greenModelQualifies (standardTechnology : Bool) :
    qualifiesForEncouragement standardTechnology true = true := by
  simp [qualifiesForEncouragement]

example : qualifiesForEncouragement false true = true := by decide
example : qualifiesForEncouragement false false = false := by decide

/- 原文
第三十七条　本条例中下列用语的含义是：
（一）农业面源污染，是指由于肥料、农药、农膜等农业投入品不合理使用，以及畜禽水产养殖废弃物、农作物秸秆等处理不及时或者不当，对水体、土壤和空气及农产品造成的污染。
农业面源污染的主要来源包括肥料、农药及包装废弃物、农膜、食用菌废弃物、畜禽养殖废弃物、水产养殖尾水、农村生活污水与生活垃圾等。
（二）农业投入品，是指农药、兽药、化肥、饲料、饲料添加剂、农用薄膜和农业生产经营活动中使用的其他物质。
（三）畜禽养殖场，是指养殖规模年存栏生猪五百头以上的，或者折算为同等养殖量的其他畜禽的集中饲养场所。
畜禽养殖专业户，是指养殖规模年存栏生猪五十头以上不足五百头的，或者折算为同等养殖量的其他畜禽的单位或者个人。
畜禽养殖散户，是指养殖规模年存栏生猪十头以上不足五十头的，或者折算为同等养殖量的其他畜禽的单位或者个人。
其他畜禽养殖量折算标准按照国家和湖北省有关规定执行。
-/

/- 第三项养殖规模。年存栏生猪或等量折算存栏数量适用散户和专业户规模分界。 -/
def householdScale (heads : Nat) : Bool :=
  decide (10 ≤ heads ∧ heads < 50)

def professionalScale (heads : Nat) : Bool :=
  decide (50 ≤ heads ∧ heads < 500)

theorem fiftySeparatesScales :
    householdScale 50 = false ∧ professionalScale 50 = true := by decide

example : householdScale 49 = true := by decide
example : professionalScale 500 = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市农业面源污染防治条例»


/- 《十堰市农业面源污染防治条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市农业面源污染防治条例».Extra16

/- 原文
第十六条　对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照有关法律法规和农业农村部的规定，进行无害化处理，不得随意处置。
-/

/- 病害畜禽养殖废弃物不得随意处置。对已判定属于条文所列病害畜禽养殖废弃物的对象，禁止随意处置 -/
def forbiddenWasteDisposal (coveredWaste arbitraryDisposal : Bool) : Bool :=
  coveredWaste && arbitraryDisposal

theorem coveredWasteArbitraryDisposalForbidden :
    forbiddenWasteDisposal true true = true := by decide

example : forbiddenWasteDisposal true true = true := by decide
example : forbiddenWasteDisposal true false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市农业面源污染防治条例».Extra16
