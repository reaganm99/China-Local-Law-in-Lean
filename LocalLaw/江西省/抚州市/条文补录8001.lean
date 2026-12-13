import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第十九条（节选）　违反本规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_7de882cb0b8e_19 : Rule :=
  ⟨"违反本规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7de882cb0b8e_19 (e : Evidence) :
    review check_7de882cb0b8e_19 e = branch check_7de882cb0b8e_19 ↔ matched check_7de882cb0b8e_19 e :=
  branch_iff check_7de882cb0b8e_19 e
example : tests check_7de882cb0b8e_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_ed088fda0b03_35 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_ed088fda0b03_35 (e : Evidence) :
    review check_ed088fda0b03_35 e = branch check_ed088fda0b03_35 ↔ matched check_ed088fda0b03_35 e :=
  branch_iff check_ed088fda0b03_35 e
example : tests check_ed088fda0b03_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_d8dcdb765c55_41 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d8dcdb765c55_41 (e : Evidence) :
    review check_d8dcdb765c55_41 e = branch check_d8dcdb765c55_41 ↔ matched check_d8dcdb765c55_41 e :=
  branch_iff check_d8dcdb765c55_41 e
example : tests check_d8dcdb765c55_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十九条（节选）　违反本规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_8a5e562fd23f_19 : Rule :=
  ⟨"违反本规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_8a5e562fd23f_19 (e : Evidence) :
    review check_8a5e562fd23f_19 e = branch check_8a5e562fd23f_19 ↔ matched check_8a5e562fd23f_19 e :=
  branch_iff check_8a5e562fd23f_19 e
example : tests check_8a5e562fd23f_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
