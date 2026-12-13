import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十二条（节选）　流动人口信息采集项目包括：姓名、性别、民族、出生日期、公民身份号码、政治面貌、本人相片、常住户口所在地住址、居住地住址、联系方式等信息。
流动人口信息采集项目
-/
-- 仅判定字段类型是否被列举，无具体个人数据，也不判定采集授权。未列明项不作扩大推断。
def fieldName_d4995dd07292_12 (coveredPopulation : Bool) (item : String) : Bool :=
  coveredPopulation && (["姓名", "性别", "民族", "出生日期", "公民身份号码", "政治面貌", "本人相片", "常住户口所在地住址", "居住地住址", "联系方式"] : List String).contains item
theorem rule_d4995dd07292_12 : fieldName_d4995dd07292_12 true "姓名" = true ∧ fieldName_d4995dd07292_12 false "姓名" = false := by decide
example : fieldName_d4995dd07292_12 true "姓名" = true := by decide
example : fieldName_d4995dd07292_12 true "联系方式" = true := by decide
example : fieldName_d4995dd07292_12 false "姓名" = false := by decide
example : fieldName_d4995dd07292_12 true "未列项目" = false := by decide

end LocalLaw.Supplement
