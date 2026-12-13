import Std

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第七条　村民委员会根据需要可以设治安调解、公共卫生、社会福利等委员会。
村民委员会下属委员会的成员由村民委员会决定，村民委员会成员兼任下属委员会主任。
人口少于五百人的村的村民委员会可以不设下属委员会，由村民委员会成员分工负责有关工作。
-/

/- 村民委员会下属委员会设置。人口少于五百人的村，村民委员会可以不设下属委员会，由成员分工负责相关工作。 -/
def qualifiesForSmallVillageException (population : Nat) : Bool :=
  population < 500

theorem fiveHundredDoesNotQualify : qualifiesForSmallVillageException 500 = false := by
  decide

example : qualifiesForSmallVillageException 499 = true := by decide
example : qualifiesForSmallVillageException 501 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国村民委员会组织法》办法»
