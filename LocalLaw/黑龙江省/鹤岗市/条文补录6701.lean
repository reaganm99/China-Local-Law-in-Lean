import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十七条（节选）　提案人组织起草法规草案，应当邀请有关专门委员会、常务委员会有关工作机构提前参与，
同一记录办理事项核对
-/
def check_b2cfa1cf6481_27 : Rule :=
  ⟨"提案人组织起草法规草案，应当", false, .actInvite, "有关专门委员会、常务委员会有关工作机构提前参与"⟩
theorem rule_b2cfa1cf6481_27 (e : Evidence) :
    review check_b2cfa1cf6481_27 e = .matched ↔ backed check_b2cfa1cf6481_27 e :=
  matched_iff check_b2cfa1cf6481_27 e
example : tests check_b2cfa1cf6481_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十条（节选）　对于地方性法规中的专门问题或者重要问题，起草人应当提出专题可行性报告。
同一记录办理事项核对
-/
def check_b2cfa1cf6481_30 : Rule :=
  ⟨"对于地方性法规中的专门问题或者重要问题，起草人应当", false, .actPropose, "专题可行性报告"⟩
theorem rule_b2cfa1cf6481_30 (e : Evidence) :
    review check_b2cfa1cf6481_30 e = .matched ↔ backed check_b2cfa1cf6481_30 e :=
  matched_iff check_b2cfa1cf6481_30 e
example : tests check_b2cfa1cf6481_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五十五条（节选）　法制委员会、有关专门委员会审议地方性法规案应当召开全体组成人员会议，
同一记录办理事项核对
-/
def check_b2cfa1cf6481_55 : Rule :=
  ⟨"法制委员会、有关专门委员会审议地方性法规案应当", false, .actConvene, "全体组成人员会议"⟩
theorem rule_b2cfa1cf6481_55 (e : Evidence) :
    review check_b2cfa1cf6481_55 e = .matched ↔ backed check_b2cfa1cf6481_55 e :=
  matched_iff check_b2cfa1cf6481_55 e
example : tests check_b2cfa1cf6481_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七十八条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_b2cfa1cf6481_78 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_b2cfa1cf6481_78 (e : Evidence) :
    review check_b2cfa1cf6481_78 e = .matched ↔ backed check_b2cfa1cf6481_78 e :=
  matched_iff check_b2cfa1cf6481_78 e
example : tests check_b2cfa1cf6481_78 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十三条（节选）　市、县城乡规划主管部门核发规划许可依据的建设项目批准文件被撤销、撤回或者土地使用权被收回的，相关部门应当告知城乡规划主管部门，
同一记录办理事项核对
-/
def check_f83da281729f_33 : Rule :=
  ⟨"市、县城乡规划主管部门核发规划许可依据的建设项目批准文件被撤销、撤回或者土地使用权被收回的，相关部门应当", false, .actInform, "城乡规划主管部门"⟩
theorem rule_f83da281729f_33 (e : Evidence) :
    review check_f83da281729f_33 e = .matched ↔ backed check_f83da281729f_33 e :=
  matched_iff check_f83da281729f_33 e
example : tests check_f83da281729f_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第十三条（节选）　饮用水水源二级保护区内加强对分散式畜禽养殖的管理，控制新增种类及养殖量，现有畜禽养殖产生的废物，应当采取相应措施处理后全部资源化利用。
同一记录办理事项核对
-/
def check_3fd96715f185_13 : Rule :=
  ⟨"饮用水水源二级保护区内加强对分散式畜禽养殖的管理，控制新增种类及养殖量，现有畜禽养殖产生的废物，应当", false, .actTake, "相应措施处理后全部资源化利用"⟩
theorem rule_3fd96715f185_13 (e : Evidence) :
    review check_3fd96715f185_13 e = .matched ↔ backed check_3fd96715f185_13 e :=
  matched_iff check_3fd96715f185_13 e
example : tests check_3fd96715f185_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
