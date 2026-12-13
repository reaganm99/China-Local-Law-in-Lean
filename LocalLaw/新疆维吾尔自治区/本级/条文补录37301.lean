import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十条（节选）　地方标准的制定程序包括：申请、立项、起草、征求意见、技术审查、审核、编号、批准发布、备案。
地方标准制定流程中的环节
-/
-- 仅核对环节是否属于本条列明的地方标准制定程序。未列明项不作扩大推断。
def standardStep_6faa9a96f8e2_10 (localStandard : Bool) (item : String) : Bool :=
  localStandard && (["申请", "立项", "起草", "征求意见", "技术审查", "审核", "编号", "批准发布", "备案"] : List String).contains item
theorem rule_6faa9a96f8e2_10 : standardStep_6faa9a96f8e2_10 true "申请" = true ∧ standardStep_6faa9a96f8e2_10 false "申请" = false := by decide
example : standardStep_6faa9a96f8e2_10 true "申请" = true := by decide
example : standardStep_6faa9a96f8e2_10 true "备案" = true := by decide
example : standardStep_6faa9a96f8e2_10 false "申请" = false := by decide
example : standardStep_6faa9a96f8e2_10 true "未列项目" = false := by decide

end LocalLaw.Supplement
