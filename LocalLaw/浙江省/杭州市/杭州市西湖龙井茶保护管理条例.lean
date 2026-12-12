import Std

/- 《杭州市西湖龙井茶保护管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市西湖龙井茶保护管理条例»

/- 原文
第十二条　农业农村主管部门负责西湖龙井茶手工炒制技艺的传承和保护，茶叶炒制中心的建设和推广。
对长期从事西湖龙井茶传统手工炒制，技艺精湛，在国内外享有较高声誉，并作出较大贡献的技艺人员，可以按照规定认定为“杭州工匠”。
-/

/- 传统手工炒制技艺人员认定。抽取长期从事、技艺精湛、享有较高声誉和作出较大贡献四项文本条件 -/
def meetsCraftCriteria (longPractice skilled reputed substantialContribution : Bool) : Bool :=
  longPractice && skilled && reputed && substantialContribution

theorem recognitionRequiresReputation (reputed : Bool) :
    meetsCraftCriteria true true reputed true = reputed := by
  cases reputed <;> decide

example : meetsCraftCriteria true true true true = true := by decide
example : meetsCraftCriteria true true false true = false := by decide
example : meetsCraftCriteria true true true false = false := by decide

/- 原文
第三十四条　任何单位或者个人不得伪造、擅自制造西湖龙井专用标识，或者销售伪造、擅自制造的西湖龙井专用标识，或者为伪造、擅自制造西湖龙井专用标识提供便利条件或者其他帮助。
-/

/- 西湖龙井专用标识的禁止行为。列举伪造、擅自制造、销售该等标识及为伪造或擅自制造提供帮助 -/
def prohibitedLabelAct (counterfeits makesWithoutAuthorization sellsIllicitLabels aidsIllicitMaking : Bool) :
    Bool :=
  counterfeits || makesWithoutAuthorization || sellsIllicitLabels || aidsIllicitMaking

theorem assistanceAloneIsProhibited : prohibitedLabelAct false false false true = true := by
  decide

example : prohibitedLabelAct false false true false = true := by decide
example : prohibitedLabelAct false false false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市西湖龙井茶保护管理条例»
