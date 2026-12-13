import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十三条（节选）　历史文化名城重点保护区和传统风貌协调区的详细规划，由省城市规划行政主管部门征得省文物行政主管部门同意后审批。
明列经办方与办理记录
-/
def check_053fc9e6f8cb_13 : Rule :=
  ⟨"历史文化名城重点保护区和传统风貌协调区的详细规划，", "省城市规划行政主管部门征得省文物行政主管部门", .listed, "同意后审批"⟩
theorem rule_053fc9e6f8cb_13 (e : Evidence) :
    recorded check_053fc9e6f8cb_13 e = true ↔ e.inScope check_053fc9e6f8cb_13.context = true ∧
      e.sameMatter = true ∧ required check_053fc9e6f8cb_13 e :=
  recorded_iff check_053fc9e6f8cb_13 e
example : tests check_053fc9e6f8cb_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十条（节选）　对文物保护事业做出突出贡献的单位和个人，由县级以上人民政府或者文物行政部门给予表彰或者奖励。
备选经办方的同案记录
-/
def check_25ba3f7da0ea_10 : Rule :=
  ⟨"对文物保护事业做出突出贡献的单位和个人，", "县级以上人民政府", .either "文物行政部门", "给予表彰或者奖励"⟩
theorem rule_25ba3f7da0ea_10 (e : Evidence) :
    recorded check_25ba3f7da0ea_10 e = true ↔ e.inScope check_25ba3f7da0ea_10.context = true ∧
      e.sameMatter = true ∧ required check_25ba3f7da0ea_10 e :=
  recorded_iff check_25ba3f7da0ea_10 e
example : tests check_25ba3f7da0ea_10 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第九条（节选）　专职督学由县级以上人民政府按照干部人事管理权限和程序任命，包括总督学、副总督学和其他专职督学。
明列经办方与办理记录
-/
def check_7fe741706a5f_9 : Rule :=
  ⟨"专职督学", "县级以上人民政府", .listed, "按照干部人事管理权限和程序任命，包括总督学、副总督学和其他专职督学"⟩
theorem rule_7fe741706a5f_9 (e : Evidence) :
    recorded check_7fe741706a5f_9 e = true ↔ e.inScope check_7fe741706a5f_9.context = true ∧
      e.sameMatter = true ∧ required check_7fe741706a5f_9 e :=
  recorded_iff check_7fe741706a5f_9 e
example : tests check_7fe741706a5f_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十三条（节选）　因购买、使用商品或者接受服务的其他问题的申诉，由法律、法规规定的部门受理。
明列经办方与办理记录
-/
def check_c45a9b0f604d_43 : Rule :=
  ⟨"因购买、使用商品或者接受服务的其他问题的申诉，", "法律、法规规定的部门", .listed, "受理"⟩
theorem rule_c45a9b0f604d_43 (e : Evidence) :
    recorded check_c45a9b0f604d_43 e = true ↔ e.inScope check_c45a9b0f604d_43.context = true ∧
      e.sameMatter = true ∧ required check_c45a9b0f604d_43 e :=
  recorded_iff check_c45a9b0f604d_43 e
example : tests check_c45a9b0f604d_43 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第七条（节选）　对在高标准粮田规划、建设、管理和保护工作中取得显著成绩的单位和个人，由县级以上人民政府给予表彰。
明列经办方与办理记录
-/
def check_5a858afb2679_7 : Rule :=
  ⟨"对在高标准粮田规划、建设、管理和保护工作中取得显著成绩的单位和个人，", "县级以上人民政府", .listed, "给予表彰"⟩
theorem rule_5a858afb2679_7 (e : Evidence) :
    recorded check_5a858afb2679_7 e = true ↔ e.inScope check_5a858afb2679_7.context = true ∧
      e.sameMatter = true ∧ required check_5a858afb2679_7 e :=
  recorded_iff check_5a858afb2679_7 e
example : tests check_5a858afb2679_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
