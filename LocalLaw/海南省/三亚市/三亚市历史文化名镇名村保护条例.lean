import Std

/- 《三亚市历史文化名镇名村保护条例》
三亚市人民代表大会常务委员会 · 索引公布日 2021-05-06，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市历史文化名镇名村保护条例»

/- 原文
第三条　历史文化名镇、名村的保护应当遵循科学规划、严格保护、合理利用的原则，保持其传统格局、历史风貌和空间尺度，维护[历史文化遗产](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=73991280&ss_c=ssc.citiao.link)的真实性、完整性和延续性。
-/

/- 保护原则。保护应遵循科学规划、严格保护、合理利用 -/
def protectionPrinciplesMet (scientificPlanning strictProtection reasonableUse : Bool) : Bool :=
  scientificPlanning && strictProtection && reasonableUse

theorem protectionPrinciplesMet_of_conditions (p s u : Bool) (hp : p = true) (hs : s = true) (hu : u = true) :
    protectionPrinciplesMet p s u = true := by
  simp [protectionPrinciplesMet, hp, hs, hu]

example : protectionPrinciplesMet true true true = true := by decide
example : protectionPrinciplesMet true false true = false := by decide

/- 原文
第二十四条　鼓励、支持崖州区人民政府、历史建筑所在地的村（居）民委员会或者参与历史文化名镇、名村保护性开发利用的投资者，通过租赁、收购、置换等方式依法流转历史建筑的所有权或者使用权。
-/

/- 列举主体依法流转历史建筑权利。鼓励列举主体依法流转历史建筑的所有权或使用权 -/
def encouragedHistoricTransfer (eligibleParty lawful ownership useRight : Bool) : Bool :=
  eligibleParty && lawful && (ownership || useRight)

theorem encouragedHistoricTransfer_of_conditions (p l : Bool) (hp : p = true) (hl : l = true) :
    encouragedHistoricTransfer p l false true = true := by
  simp [encouragedHistoricTransfer, hp, hl]

example : encouragedHistoricTransfer true true false true = true := by decide
example : encouragedHistoricTransfer true false false true = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市历史文化名镇名村保护条例»
