import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第二十八条（节选）　违反本条例第二十条第一项、第二项规定，未使用束犬绳（链）牵领、携带犬只进入禁入场所的，由城市管理行政执法部门予以警告，处一百元以上二百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_039b165116c3_28 : Rule :=
  ⟨"违反本条例第二十条第一项、第二项规定，未使用束犬绳（链）牵领、携带犬只进入禁入场所的", "由城市管理行政执法部门予以警告，处一百元以上二百元以下罚款", .impose⟩
theorem rule_039b165116c3_28 (e : Evidence) :
    inspectCase check_039b165116c3_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_039b165116c3_28.situation = .yes ∧ e.responseScope check_039b165116c3_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_039b165116c3_28.branch e = .yes ∧
    e.record check_039b165116c3_28.branch check_039b165116c3_28.response = .yes :=
  documented_iff check_039b165116c3_28 e
example : tests check_039b165116c3_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第十六条（节选）　违反本规定应当给予行政处罚的，依据《吉林省物业管理条例》等有关法律法规的规定执行。
明示条件分句·处理依据转引核对
-/
def check_b7b2a3de0bfb_16 : Rule :=
  ⟨"违反本规定应当给予行政处罚的", "依据《吉林省物业管理条例》等有关法律法规的规定执行", .refer⟩
theorem rule_b7b2a3de0bfb_16 (e : Evidence) :
    inspectCase check_b7b2a3de0bfb_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7b2a3de0bfb_16.situation = .yes ∧ e.responseScope check_b7b2a3de0bfb_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7b2a3de0bfb_16.branch e = .yes ∧
    e.record check_b7b2a3de0bfb_16.branch check_b7b2a3de0bfb_16.response = .yes :=
  documented_iff check_b7b2a3de0bfb_16 e
example : tests check_b7b2a3de0bfb_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第二十二条（节选）　违反本条例第八条规定，擅自施划城市道路停车泊位的，由公安机关交通管理部门责令改正，处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c5f4d9d4e108_22 : Rule :=
  ⟨"违反本条例第八条规定，擅自施划城市道路停车泊位的", "由公安机关交通管理部门责令改正，处二百元罚款", .impose⟩
theorem rule_c5f4d9d4e108_22 (e : Evidence) :
    inspectCase check_c5f4d9d4e108_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5f4d9d4e108_22.situation = .yes ∧ e.responseScope check_c5f4d9d4e108_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5f4d9d4e108_22.branch e = .yes ∧
    e.record check_c5f4d9d4e108_22.branch check_c5f4d9d4e108_22.response = .yes :=
  documented_iff check_c5f4d9d4e108_22 e
example : tests check_c5f4d9d4e108_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第二十七条（节选）　违反本条例第十八条第一项、第二项规定，占用或者占有城市道路停车泊位的，由公安机关交通管理部门责令改正，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c5f4d9d4e108_27 : Rule :=
  ⟨"违反本条例第十八条第一项、第二项规定，占用或者占有城市道路停车泊位的", "由公安机关交通管理部门责令改正，处二百元罚款", .impose⟩
theorem rule_c5f4d9d4e108_27 (e : Evidence) :
    inspectCase check_c5f4d9d4e108_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5f4d9d4e108_27.situation = .yes ∧ e.responseScope check_c5f4d9d4e108_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5f4d9d4e108_27.branch e = .yes ∧
    e.record check_c5f4d9d4e108_27.branch check_c5f4d9d4e108_27.response = .yes :=
  documented_iff check_c5f4d9d4e108_27 e
example : tests check_c5f4d9d4e108_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第二十八条（节选）　违反本条例第十九条规定，在消防车通道上停车的，由消防救援机构依照《中华人民共和国消防法》有关规定处罚；
明示条件分句·处罚条件及认定核对
-/
def check_c5f4d9d4e108_28 : Rule :=
  ⟨"违反本条例第十九条规定，在消防车通道上停车的", "由消防救援机构依照《中华人民共和国消防法》有关规定处罚", .impose⟩
theorem rule_c5f4d9d4e108_28 (e : Evidence) :
    inspectCase check_c5f4d9d4e108_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5f4d9d4e108_28.situation = .yes ∧ e.responseScope check_c5f4d9d4e108_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5f4d9d4e108_28.branch e = .yes ∧
    e.record check_c5f4d9d4e108_28.branch check_c5f4d9d4e108_28.response = .yes :=
  documented_iff check_c5f4d9d4e108_28 e
example : tests check_c5f4d9d4e108_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
