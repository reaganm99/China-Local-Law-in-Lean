import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第十五条（节选）　劳动和社会保障监察采取日常检查、专项检查和年度审查等方式。
劳动与社会保障监察方式
-/
-- 限劳动和社会保障监察的列举方式。未列明项不作扩大推断。
def laborInspection_d625ad9909b8_15 (laborAndSocialSecurity : Bool) (item : String) : Bool :=
  laborAndSocialSecurity && (["日常检查", "专项检查", "年度审查"] : List String).contains item
theorem rule_d625ad9909b8_15 : laborInspection_d625ad9909b8_15 true "日常检查" = true ∧ laborInspection_d625ad9909b8_15 false "日常检查" = false := by decide
example : laborInspection_d625ad9909b8_15 true "日常检查" = true := by decide
example : laborInspection_d625ad9909b8_15 true "年度审查" = true := by decide
example : laborInspection_d625ad9909b8_15 false "日常检查" = false := by decide
example : laborInspection_d625ad9909b8_15 true "未列项目" = false := by decide

end LocalLaw.Supplement
