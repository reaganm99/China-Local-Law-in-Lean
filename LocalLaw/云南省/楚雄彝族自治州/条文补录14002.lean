import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第五条（节选）　州、县人民政府应当支持元谋猿人考古遗址公园（以下简称考古遗址公园）建设，完善提升周边环境以及配套服务设施，建设具有保护、收藏、科研、展示、教育、游憩等功能的公共文化空间。
同一义务下的连续要求记录
-/
def check_faceed255dce_5 : Rule :=
  ⟨"州、县人民政府", ["支持元谋猿人考古遗址公园（以下简称考古遗址公园）建设", "完善提升周边环境以及配套服务设施", "建设具有保护、收藏、科研、展示、教育、游憩等功能的公共文化空间"]⟩
theorem rule_faceed255dce_5 (e : Evidence) :
    complete check_faceed255dce_5 e = true ↔ e.sameCase = true ∧ e.context check_faceed255dce_5.subject = .yes ∧
      (∃ a ∈ check_faceed255dce_5.actions, documented check_faceed255dce_5 e a = true) ∧
      ∀ a ∈ check_faceed255dce_5.actions, e.applicable a = .no ∨ documented check_faceed255dce_5 e a = true :=
  complete_iff check_faceed255dce_5 e
set_option maxRecDepth 4096 in
example : tests check_faceed255dce_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十三条（节选）　户外广告、牌匾、灯箱、宣传栏等户外设施应当符合城市容貌标准和技术规范，并保持整洁美观、安全牢固、功能完好。
同一义务下的连续要求记录
-/
def check_64ed5c446ae3_33 : Rule :=
  ⟨"户外广告、牌匾、灯箱、宣传栏等户外设施", ["符合城市容貌标准和技术规范", "并保持整洁美观、安全牢固、功能完好"]⟩
theorem rule_64ed5c446ae3_33 (e : Evidence) :
    complete check_64ed5c446ae3_33 e = true ↔ e.sameCase = true ∧ e.context check_64ed5c446ae3_33.subject = .yes ∧
      (∃ a ∈ check_64ed5c446ae3_33.actions, documented check_64ed5c446ae3_33 e a = true) ∧
      ∀ a ∈ check_64ed5c446ae3_33.actions, e.applicable a = .no ∨ documented check_64ed5c446ae3_33 e a = true :=
  complete_iff check_64ed5c446ae3_33 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十八条（节选）　承揽违法建设施工的单位和个人应当立即停止施工，配合查处。
同一义务下的连续要求记录
-/
def check_64ed5c446ae3_48 : Rule :=
  ⟨"承揽违法建设施工的单位和个人", ["立即停止施工", "配合查处"]⟩
theorem rule_64ed5c446ae3_48 (e : Evidence) :
    complete check_64ed5c446ae3_48 e = true ↔ e.sameCase = true ∧ e.context check_64ed5c446ae3_48.subject = .yes ∧
      (∃ a ∈ check_64ed5c446ae3_48.actions, documented check_64ed5c446ae3_48 e a = true) ∧
      ∀ a ∈ check_64ed5c446ae3_48.actions, e.applicable a = .no ∨ documented check_64ed5c446ae3_48 e a = true :=
  complete_iff check_64ed5c446ae3_48 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_48 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第八条（节选）　国家机关工作人员、教育工作者、社会公众人物等应当发挥表率作用，带头践行文明行为。
同一义务下的连续要求记录
-/
def check_5982e5ac7c04_8 : Rule :=
  ⟨"国家机关工作人员、教育工作者、社会公众人物等", ["发挥表率作用", "带头践行文明行为"]⟩
theorem rule_5982e5ac7c04_8 (e : Evidence) :
    complete check_5982e5ac7c04_8 e = true ↔ e.sameCase = true ∧ e.context check_5982e5ac7c04_8.subject = .yes ∧
      (∃ a ∈ check_5982e5ac7c04_8.actions, documented check_5982e5ac7c04_8 e a = true) ∧
      ∀ a ∈ check_5982e5ac7c04_8.actions, e.applicable a = .no ∨ documented check_5982e5ac7c04_8 e a = true :=
  complete_iff check_5982e5ac7c04_8 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第三十条（节选）　公共场所的广告设施和公共交通工具的广告媒介应当设置一定比例的公益广告，加强文明行为宣传。
同一义务下的连续要求记录
-/
def check_5982e5ac7c04_30 : Rule :=
  ⟨"公共场所的广告设施和公共交通工具的广告媒介", ["设置一定比例的公益广告", "加强文明行为宣传"]⟩
theorem rule_5982e5ac7c04_30 (e : Evidence) :
    complete check_5982e5ac7c04_30 e = true ↔ e.sameCase = true ∧ e.context check_5982e5ac7c04_30.subject = .yes ∧
      (∃ a ∈ check_5982e5ac7c04_30.actions, documented check_5982e5ac7c04_30 e a = true) ∧
      ∀ a ∈ check_5982e5ac7c04_30.actions, e.applicable a = .no ∨ documented check_5982e5ac7c04_30 e a = true :=
  complete_iff check_5982e5ac7c04_30 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三条（节选）　河湖岸线保护管理应当遵循科学规划、保护优先、合理利用、绿色发展的原则，实行分级、分区保护管理。
同一义务下的连续要求记录
-/
def check_bb2e60a752e5_3 : Rule :=
  ⟨"河湖岸线保护管理", ["遵循科学规划、保护优先、合理利用、绿色发展的原则", "实行分级、分区保护管理"]⟩
theorem rule_bb2e60a752e5_3 (e : Evidence) :
    complete check_bb2e60a752e5_3 e = true ↔ e.sameCase = true ∧ e.context check_bb2e60a752e5_3.subject = .yes ∧
      (∃ a ∈ check_bb2e60a752e5_3.actions, documented check_bb2e60a752e5_3 e a = true) ∧
      ∀ a ∈ check_bb2e60a752e5_3.actions, e.applicable a = .no ∨ documented check_bb2e60a752e5_3 e a = true :=
  complete_iff check_bb2e60a752e5_3 e
set_option maxRecDepth 4096 in
example : tests check_bb2e60a752e5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
