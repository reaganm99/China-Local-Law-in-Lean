import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第九条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_6ff3f224b483_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_6ff3f224b483_9 (x : Request) :
    basis check_6ff3f224b483_9 x = .allowed ↔ established check_6ff3f224b483_9 x :=
  basis_iff check_6ff3f224b483_9 x
example : tests check_6ff3f224b483_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第五十条（节选）　有关委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_6ff3f224b483_50 : Rule := ⟨.may, none, some "有关委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_6ff3f224b483_50 (x : Request) :
    basis check_6ff3f224b483_50 x = .allowed ↔ established check_6ff3f224b483_50 x :=
  basis_iff check_6ff3f224b483_50 x
example : tests check_6ff3f224b483_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第十七条（节选）　腾冲市人民政府可以适当给予资金补助和技术支持。
主体许可行为
-/
def check_28c0b26859f3_17 : Rule := ⟨.may, none, some "腾冲市人民政府", "适当给予资金补助和技术支持"⟩
theorem rule_28c0b26859f3_17 (x : Request) :
    basis check_28c0b26859f3_17 x = .allowed ↔ established check_28c0b26859f3_17 x :=
  basis_iff check_28c0b26859f3_17 x
example : tests check_28c0b26859f3_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第二十六条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处及其有关部门可以招募文明行为促进工作志愿者或者根据规定通过购买服务等方式向社会招募文明劝导员。
主体许可行为
-/
def check_124ce75c09d8_26 : Rule := ⟨.may, none, some "市、县（市、区）、乡（镇）人民政府和街道办事处及其有关部门", "招募文明行为促进工作志愿者或者根据规定通过购买服务等方式向社会招募文明劝导员"⟩
theorem rule_124ce75c09d8_26 (x : Request) :
    basis check_124ce75c09d8_26 x = .allowed ↔ established check_124ce75c09d8_26 x :=
  basis_iff check_124ce75c09d8_26 x
example : tests check_124ce75c09d8_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第二十八条（节选）　任何单位和个人有权劝阻、制止不文明行为；
主体权利行使
-/
def check_124ce75c09d8_28 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、制止不文明行为"⟩
theorem rule_124ce75c09d8_28 (x : Request) :
    basis check_124ce75c09d8_28 x = .entitled ↔ established check_124ce75c09d8_28 x :=
  basis_iff check_124ce75c09d8_28 x
example : tests check_124ce75c09d8_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第九条（节选）　龙陵县人民政府可以合理利用松山战役战场遗址开展爱国主义教育、学术研究、参观游览等活动。
主体许可行为
-/
def check_43f55ebdc6cc_9 : Rule := ⟨.may, none, some "龙陵县人民政府", "合理利用松山战役战场遗址开展爱国主义教育、学术研究、参观游览等活动"⟩
theorem rule_43f55ebdc6cc_9 (x : Request) :
    basis check_43f55ebdc6cc_9 x = .allowed ↔ established check_43f55ebdc6cc_9 x :=
  basis_iff check_43f55ebdc6cc_9 x
example : tests check_43f55ebdc6cc_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
