import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十九条（节选）　违反本条例第十七条、第二十一条规定，未办理养犬登记、延续手续的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_d62ee5de5ed7_39 : Rule :=
  ⟨"违反本条例第十七条、第二十一条规定，未办理养犬登记、延续手续的", "由公安机关责令限期改正", .rectify⟩
theorem rule_d62ee5de5ed7_39 (e : Evidence) :
    inspectCase check_d62ee5de5ed7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d62ee5de5ed7_39.situation = .yes ∧ e.responseScope check_d62ee5de5ed7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d62ee5de5ed7_39.branch e = .yes ∧
    e.record check_d62ee5de5ed7_39.branch check_d62ee5de5ed7_39.response = .yes :=
  documented_iff check_d62ee5de5ed7_39 e
example : tests check_d62ee5de5ed7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第四十条（节选）　违反本条例第二十三条规定，携带禁养犬只进入重点管理区的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_d62ee5de5ed7_40 : Rule :=
  ⟨"违反本条例第二十三条规定，携带禁养犬只进入重点管理区的", "由公安机关责令改正", .rectify⟩
theorem rule_d62ee5de5ed7_40 (e : Evidence) :
    inspectCase check_d62ee5de5ed7_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d62ee5de5ed7_40.situation = .yes ∧ e.responseScope check_d62ee5de5ed7_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d62ee5de5ed7_40.branch e = .yes ∧
    e.record check_d62ee5de5ed7_40.branch check_d62ee5de5ed7_40.response = .yes :=
  documented_iff check_d62ee5de5ed7_40 e
example : tests check_d62ee5de5ed7_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第二十条（节选）　商品销售场所经营者、开办单位或者出租单位因违反本条例相关规定受到处罚的，商务主管部门和市场监督管理部门可将处罚情况向社会公告。
明示条件分句·处罚条件及认定核对
-/
def check_2d1ca9f2a705_20 : Rule :=
  ⟨"商品销售场所经营者、开办单位或者出租单位因违反本条例相关规定受到处罚的", "商务主管部门和市场监督管理部门可将处罚情况向社会公告", .impose⟩
theorem rule_2d1ca9f2a705_20 (e : Evidence) :
    inspectCase check_2d1ca9f2a705_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d1ca9f2a705_20.situation = .yes ∧ e.responseScope check_2d1ca9f2a705_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d1ca9f2a705_20.branch e = .yes ∧
    e.record check_2d1ca9f2a705_20.branch check_2d1ca9f2a705_20.response = .yes :=
  documented_iff check_2d1ca9f2a705_20 e
example : tests check_2d1ca9f2a705_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
