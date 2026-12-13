import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第十四条（节选）　外地企业和其他组织常驻本市的分支机构或者代表机构及其在职职工，应当缴存住房公积金，但在他处已缴存的除外。
义务事项明示除外核对
-/
def check_1d3b17c1168b_14 : Rule :=
  ⟨"外地企业和其他组织常驻本市的分支机构或者代表机构及其在职职工，", .duty, "缴存住房公积金", "在他处已缴存的"⟩
theorem rule_1d3b17c1168b_14 (e : Evidence) :
    (review check_1d3b17c1168b_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1d3b17c1168b_14.exception = .yes) ∧
    (review check_1d3b17c1168b_14 e = ordinary check_1d3b17c1168b_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1d3b17c1168b_14.exception = .no ∧ e.happened check_1d3b17c1168b_14.action = .yes) :=
  ⟨exception_iff check_1d3b17c1168b_14 e, main_iff check_1d3b17c1168b_14 e⟩
example : tests check_1d3b17c1168b_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十四条（节选）　按国家行政建制设立的市区内，禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽。因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_010ccf4d1ae8_34 : Rule :=
  ⟨"按国家行政建制设立的市区内，", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_010ccf4d1ae8_34 (e : Evidence) :
    (review check_010ccf4d1ae8_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_010ccf4d1ae8_34.exception = .yes) ∧
    (review check_010ccf4d1ae8_34 e = ordinary check_010ccf4d1ae8_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_010ccf4d1ae8_34.exception = .no ∧ e.happened check_010ccf4d1ae8_34.action = .yes) :=
  ⟨exception_iff check_010ccf4d1ae8_34 e, main_iff check_010ccf4d1ae8_34 e⟩
example : tests check_010ccf4d1ae8_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十条（节选）　慈善公募募捐人使用所募财产开展慈善救助活动时，不得将与本组织及其工作人员有直接利益关系的单位或者个人作为受益人，但在当地民政部门登记确需救助的除外。
禁止事项明示除外核对
-/
def check_34afc8529bbb_10 : Rule :=
  ⟨"慈善公募募捐人使用所募财产开展慈善救助活动时，", .ban, "将与本组织及其工作人员有直接利益关系的单位或者个人作为受益人", "在当地民政部门登记确需救助的"⟩
theorem rule_34afc8529bbb_10 (e : Evidence) :
    (review check_34afc8529bbb_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_34afc8529bbb_10.exception = .yes) ∧
    (review check_34afc8529bbb_10 e = ordinary check_34afc8529bbb_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_34afc8529bbb_10.exception = .no ∧ e.happened check_34afc8529bbb_10.action = .yes) :=
  ⟨exception_iff check_34afc8529bbb_10 e, main_iff check_34afc8529bbb_10 e⟩
example : tests check_34afc8529bbb_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十六条（节选）　公墓、骨灰堂的经营管理单位应当凭死亡证明或者火化证明提供使用墓（格）位，但按照国家和省有关规定向特殊人群提供墓（格）位的除外。
义务事项明示除外核对
-/
def check_7017398b2769_16 : Rule :=
  ⟨"公墓、骨灰堂的经营管理单位", .duty, "凭死亡证明或者火化证明提供使用墓（格）位", "按照国家和省有关规定向特殊人群提供墓（格）位的"⟩
theorem rule_7017398b2769_16 (e : Evidence) :
    (review check_7017398b2769_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7017398b2769_16.exception = .yes) ∧
    (review check_7017398b2769_16 e = ordinary check_7017398b2769_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7017398b2769_16.exception = .no ∧ e.happened check_7017398b2769_16.action = .yes) :=
  ⟨exception_iff check_7017398b2769_16 e, main_iff check_7017398b2769_16 e⟩
example : tests check_7017398b2769_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
