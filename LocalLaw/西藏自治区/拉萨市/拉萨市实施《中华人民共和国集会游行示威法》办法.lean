import Std

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
拉萨市人民代表大会常务委员会 · 索引公布日 2019-11-30，施行日 2019-12-04
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市实施《中华人民共和国集会游行示威法》办法»

/- 原文
第二十条　集会、游行、示威在国家机关、军事机关、金融机关、邮电部门以及广播电台、电视台、新闻单位、看守所、外国驻拉萨领馆等单位所在地举行或者经过时，为了维持秩序，主管机关可以在附近设置临时警戒线，未经人民警察许可，不得逾越。
-/

/- 权限与许可条件。主管机关在集会游行示威于列举单位所在地举行或经过时，为维持秩序可设临时警戒线；逾越需人民警察许可。 -/
def temporaryOrderAuthority20 (competentAuthority coveredAssembly nearListedInstitution maintainOrder : Bool) : Bool := competentAuthority && coveredAssembly && nearListedInstitution && maintainOrder
theorem temporaryOrderAuthority20Positive : temporaryOrderAuthority20 true true true true = true := rfl
example : temporaryOrderAuthority20 true true true true = true := rfl
example : temporaryOrderAuthority20 true true false true = false := rfl
def prohibitedCrossing20 (temporaryLine crossing policePermission : Bool) : Bool :=
  temporaryLine && crossing && !policePermission
example : prohibitedCrossing20 true true false = true := rfl
example : prohibitedCrossing20 true true true = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市实施《中华人民共和国集会游行示威法》办法»
