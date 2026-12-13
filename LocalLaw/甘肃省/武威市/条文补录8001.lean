import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第二条（节选）　法律、法规对城市社会生活噪声污染防治已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_f9203c805ef7_2 : Rule :=
  ⟨"", "法律、法规对城市社会生活噪声污染防治已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f9203c805ef7_2 (e : Evidence) :
    review check_f9203c805ef7_2 e = branch check_f9203c805ef7_2 ↔ matched check_f9203c805ef7_2 e :=
  branch_iff check_f9203c805ef7_2 e
example : tests check_f9203c805ef7_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_4ab6886f219c_45 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_4ab6886f219c_45 (e : Evidence) :
    review check_4ab6886f219c_45 e = branch check_4ab6886f219c_45 ↔ matched check_4ab6886f219c_45 e :=
  branch_iff check_4ab6886f219c_45 e
example : tests check_4ab6886f219c_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第三十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_1b3c8297760d_31 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_1b3c8297760d_31 (e : Evidence) :
    review check_1b3c8297760d_31 e = branch check_1b3c8297760d_31 ↔ matched check_1b3c8297760d_31 e :=
  branch_iff check_1b3c8297760d_31 e
example : tests check_1b3c8297760d_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_cffd34ff9a46_22 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_cffd34ff9a46_22 (e : Evidence) :
    review check_cffd34ff9a46_22 e = branch check_cffd34ff9a46_22 ↔ matched check_cffd34ff9a46_22 e :=
  branch_iff check_cffd34ff9a46_22 e
example : tests check_cffd34ff9a46_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_c4522fdc9e03_25 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_c4522fdc9e03_25 (e : Evidence) :
    review check_c4522fdc9e03_25 e = branch check_c4522fdc9e03_25 ↔ matched check_c4522fdc9e03_25 e :=
  branch_iff check_c4522fdc9e03_25 e
example : tests check_c4522fdc9e03_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十一条（节选）　禁止在沙化土地上砍挖灌木、药材及其他固沙植物，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_39c0eee88c4c_11 : Rule :=
  ⟨"禁止在沙化土地上砍挖灌木、药材及其他固沙植物，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_39c0eee88c4c_11 (e : Evidence) :
    review check_39c0eee88c4c_11 e = branch check_39c0eee88c4c_11 ↔ matched check_39c0eee88c4c_11 e :=
  branch_iff check_39c0eee88c4c_11 e
example : tests check_39c0eee88c4c_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
