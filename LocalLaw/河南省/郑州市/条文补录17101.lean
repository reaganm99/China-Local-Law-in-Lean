import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十八条（节选）　依照本条例规定应当给予行政处罚，县（市）、上街区城乡规划主管部门不给予行政处罚的，市城乡规划主管部门有权责令其作出行政处罚决定或者建议县（市）、上街区人民政府责令其给予行政处罚。
明列前提下的处罚条件及认定核对
-/
def check_61601bbe5521_68 : Rule :=
  ⟨"依照本条例规定应当给予行政处罚，县（市）、上街区城乡规划主管部门不给予行政处罚的", "市城乡规划主管部门有权责令其作出行政处罚决定或者建议县（市）、上街区人民政府责令其给予行政处罚", .impose⟩
theorem rule_61601bbe5521_68 (e : Evidence) :
    inspectCase check_61601bbe5521_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61601bbe5521_68.situation = .yes ∧ e.responseScope check_61601bbe5521_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61601bbe5521_68.branch e = .yes ∧
    e.record check_61601bbe5521_68.branch check_61601bbe5521_68.response = .yes :=
  documented_iff check_61601bbe5521_68 e
example : tests check_61601bbe5521_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二十条（节选）　价格主管部门对涉案物品价格鉴证工作实施监督检查，发现涉案物品价格鉴证结论有错误的，应责令涉案物品价格鉴证机构及时改正。
明列前提下的责令事项及前提核对
-/
def check_0db41c3d6b38_20 : Rule :=
  ⟨"价格主管部门对涉案物品价格鉴证工作实施监督检查，发现涉案物品价格鉴证结论有错误的", "应责令涉案物品价格鉴证机构及时改正", .rectify⟩
theorem rule_0db41c3d6b38_20 (e : Evidence) :
    inspectCase check_0db41c3d6b38_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0db41c3d6b38_20.situation = .yes ∧ e.responseScope check_0db41c3d6b38_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0db41c3d6b38_20.branch e = .yes ∧
    e.record check_0db41c3d6b38_20.branch check_0db41c3d6b38_20.response = .yes :=
  documented_iff check_0db41c3d6b38_20 e
example : tests check_0db41c3d6b38_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
