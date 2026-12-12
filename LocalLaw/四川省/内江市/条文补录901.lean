import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十条（节选）　国家机关、社会组织、企业事业单位以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_0ce8f41ab7e1_10 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_0ce8f41ab7e1_10 (x : Request) :
    basis check_0ce8f41ab7e1_10 x = .allowed ↔ established check_0ce8f41ab7e1_10 x :=
  basis_iff check_0ce8f41ab7e1_10 x
example : tests check_0ce8f41ab7e1_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_0ce8f41ab7e1_69 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_0ce8f41ab7e1_69 (x : Request) :
    basis check_0ce8f41ab7e1_69 x = .allowed ↔ established check_0ce8f41ab7e1_69 x :=
  basis_iff check_0ce8f41ab7e1_69 x
example : tests check_0ce8f41ab7e1_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第五条（节选）　任何单位和个人发现有损害市容和环境卫生行为的，有权向负有市容和环境卫生工作监督管理职责的部门举报、投诉。
条件权利行使
-/
def check_3a2a65458642_5 : Rule := ⟨.right, some "任何单位和个人发现有损害市容和环境卫生行为的", none, "向负有市容和环境卫生工作监督管理职责的部门举报、投诉"⟩
theorem rule_3a2a65458642_5 (x : Request) :
    basis check_3a2a65458642_5 x = .entitled ↔ established check_3a2a65458642_5 x :=
  basis_iff check_3a2a65458642_5 x
example : tests check_3a2a65458642_5 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十四条（节选）　无法联系机动车所有人或者机动车所有人拒绝驶离的，可以依法将该机动车拖移至公安交通管理部门指定的地点停放。
条件许可行为
-/
def check_3a2a65458642_14 : Rule := ⟨.may, some "无法联系机动车所有人或者机动车所有人拒绝驶离的", none, "依法将该机动车拖移至公安交通管理部门指定的地点停放"⟩
theorem rule_3a2a65458642_14 (x : Request) :
    basis check_3a2a65458642_14 x = .allowed ↔ established check_3a2a65458642_14 x :=
  basis_iff check_3a2a65458642_14 x
example : tests check_3a2a65458642_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第六条（节选）　任何单位和个人可以对损害石窟石刻的行为进行举报。
主体许可行为
-/
def check_6023f0a55c06_6 : Rule := ⟨.may, none, some "任何单位和个人", "对损害石窟石刻的行为进行举报"⟩
theorem rule_6023f0a55c06_6 (x : Request) :
    basis check_6023f0a55c06_6 x = .allowed ↔ established check_6023f0a55c06_6 x :=
  basis_iff check_6023f0a55c06_6 x
example : tests check_6023f0a55c06_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二十二条（节选）　当事人拒不停止建设的，市、县（市、区）人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
条件许可行为
-/
def check_ba3efecb2ba9_22 : Rule := ⟨.may, some "当事人拒不停止建设的", some "市、县（市、区）人民政府", "责成有关部门采取查封施工现场、强制拆除等措施"⟩
theorem rule_ba3efecb2ba9_22 (x : Request) :
    basis check_ba3efecb2ba9_22 x = .allowed ↔ established check_ba3efecb2ba9_22 x :=
  basis_iff check_ba3efecb2ba9_22 x
example : tests check_ba3efecb2ba9_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二十八条（节选）　公民、法人和其他组织认为行政机关的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起诉讼；
条件许可行为
-/
def check_ba3efecb2ba9_28 : Rule := ⟨.may, some "公民、法人和其他组织认为行政机关的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_ba3efecb2ba9_28 (x : Request) :
    basis check_ba3efecb2ba9_28 x = .allowed ↔ established check_ba3efecb2ba9_28 x :=
  basis_iff check_ba3efecb2ba9_28 x
example : tests check_ba3efecb2ba9_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
