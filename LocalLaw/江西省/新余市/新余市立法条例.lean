import Std

/- 《新余市立法条例》
新余市人民代表大会 · 索引公布日 2017-03-28，施行日 2017-03-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
-/

namespace LocalLaw.«江西省».«新余市».«新余市立法条例»

/- 原文
第十六条　提请市人民代表大会或者常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本和说明，并提供必要的参阅资料。修改地方性法规的，还应当提交修改前后的对照文本。
地方性法规草案的说明，应当阐明制定或者修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见协调处理等方面的情况。
2.  　市人民代表大会立法程序
-/

/- 第一款。提请市人民代表大会或其常务委员会审议的法规案须提交草案、说明和必要参阅资料；修改案还须提交修改前后对照文本 -/
def legislativeMaterialsComplete
    (amendment draft explanation references comparison : Bool) : Bool :=
  draft && explanation && references && (!amendment || comparison)

theorem missingComparisonFailsForAmendment (draft explanation references : Bool) :
    legislativeMaterialsComplete true draft explanation references false = false := by
  simp [legislativeMaterialsComplete]

example : legislativeMaterialsComplete true true true true true = true := rfl
example : legislativeMaterialsComplete true true true true false = false := rfl
example : legislativeMaterialsComplete false true true true false = true := rfl

/- 原文
第四十九条　地方性法规公布后，应当及时在新余市人民代表大会常务委员会公报、新余人大网以及《新余日报》上刊载。
在新余市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
3.  法规解释
-/

/- 第一款。法规公布后应及时在常委会公报、新余人大网和《新余日报》刊载 -/
def publicationChannelsCompliant
    (promulgated timelyGazette timelyWebsite timelyNewspaper : Bool) : Bool :=
  !promulgated || (timelyGazette && timelyWebsite && timelyNewspaper)

theorem missingTimelyNewspaperPublicationFails (gazette website : Bool) :
    publicationChannelsCompliant true gazette website false = false := by
  simp [publicationChannelsCompliant]

example : publicationChannelsCompliant true true true true = true := rfl
example : publicationChannelsCompliant true true true false = false := rfl

end LocalLaw.«江西省».«新余市».«新余市立法条例»
