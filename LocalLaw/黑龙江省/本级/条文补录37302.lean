import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十二条（节选）　医疗临床用血，实行公民个人储血、家庭成员互助、单位互助和社会援助相结合的用血制度。
临床用血互助与援助类型
-/
-- 仅判定属于临床用血制度组成方式之一，不涉及具体医疗操作。未列明项不作扩大推断。
def clinicalSupport_0bad8bc0616e_32 (clinicalUse : Bool) (item : String) : Bool :=
  clinicalUse && (["公民个人储血", "家庭成员互助", "单位互助", "社会援助"] : List String).contains item
theorem rule_0bad8bc0616e_32 : clinicalSupport_0bad8bc0616e_32 true "公民个人储血" = true ∧ clinicalSupport_0bad8bc0616e_32 false "公民个人储血" = false := by decide
example : clinicalSupport_0bad8bc0616e_32 true "公民个人储血" = true := by decide
example : clinicalSupport_0bad8bc0616e_32 true "社会援助" = true := by decide
example : clinicalSupport_0bad8bc0616e_32 false "公民个人储血" = false := by decide
example : clinicalSupport_0bad8bc0616e_32 true "未列项目" = false := by decide

end LocalLaw.Supplement
