import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_16ad97ea7912_45 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_16ad97ea7912_45 (e : Evidence) :
    review check_16ad97ea7912_45 e = branch check_16ad97ea7912_45 ↔ matched check_16ad97ea7912_45 e :=
  branch_iff check_16ad97ea7912_45 e
example : tests check_16ad97ea7912_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第二十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_67362e82c276_23 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_67362e82c276_23 (e : Evidence) :
    review check_67362e82c276_23 e = branch check_67362e82c276_23 ↔ matched check_67362e82c276_23 e :=
  branch_iff check_67362e82c276_23 e
example : tests check_67362e82c276_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第七十四条（节选）　违反本条例的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_7aabbf2f887c_74 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_7aabbf2f887c_74 (e : Evidence) :
    review check_7aabbf2f887c_74 e = branch check_7aabbf2f887c_74 ↔ matched check_7aabbf2f887c_74 e :=
  branch_iff check_7aabbf2f887c_74 e
example : tests check_7aabbf2f887c_74 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_8abb29f24d27_45 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_8abb29f24d27_45 (e : Evidence) :
    review check_8abb29f24d27_45 e = branch check_8abb29f24d27_45 ↔ matched check_8abb29f24d27_45 e :=
  branch_iff check_8abb29f24d27_45 e
example : tests check_8abb29f24d27_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
