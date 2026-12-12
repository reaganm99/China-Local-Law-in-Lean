import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_d1e809aaf680_9 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_d1e809aaf680_9 (x : Request) :
    basis check_d1e809aaf680_9 x = .allowed ↔ established check_d1e809aaf680_9 x :=
  basis_iff check_d1e809aaf680_9 x
example : tests check_d1e809aaf680_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十四条（节选）　市人民代表大会有权改变或者撤销常务委员会制定的不适当的地方性法规。
主体权利行使
-/
def check_d1e809aaf680_14 : Rule := ⟨.right, none, some "市人民代表大会", "改变或者撤销常务委员会制定的不适当的地方性法规"⟩
theorem rule_d1e809aaf680_14 (x : Request) :
    basis check_d1e809aaf680_14 x = .entitled ↔ established check_d1e809aaf680_14 x :=
  basis_iff check_d1e809aaf680_14 x
example : tests check_d1e809aaf680_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十七条（节选）　列席人员可以对法规案提出意见和建议。
主体许可行为
-/
def check_d1e809aaf680_47 : Rule := ⟨.may, none, some "列席人员", "对法规案提出意见和建议"⟩
theorem rule_d1e809aaf680_47 (x : Request) :
    basis check_d1e809aaf680_47 x = .allowed ↔ established check_d1e809aaf680_47 x :=
  basis_iff check_d1e809aaf680_47 x
example : tests check_d1e809aaf680_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十条（节选）　有关专门委员会在审议法规案时，可以邀请提案人、其他专门委员会和常务委员会法制工作机构的有关人员列席会议；
条件许可行为
-/
def check_d1e809aaf680_50 : Rule := ⟨.may, some "有关专门委员会在审议法规案时", none, "邀请提案人、其他专门委员会和常务委员会法制工作机构的有关人员列席会议"⟩
theorem rule_d1e809aaf680_50 (x : Request) :
    basis check_d1e809aaf680_50 x = .allowed ↔ established check_d1e809aaf680_50 x :=
  basis_iff check_d1e809aaf680_50 x
example : tests check_d1e809aaf680_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十三条（节选）　公民、法人及其他组织要求对地方性法规进行解释的，可以向常务委员会法制工作机构提出。
条件许可行为
-/
def check_d1e809aaf680_63 : Rule := ⟨.may, some "公民、法人及其他组织要求对地方性法规进行解释的", none, "向常务委员会法制工作机构提出"⟩
theorem rule_d1e809aaf680_63 (x : Request) :
    basis check_d1e809aaf680_63 x = .allowed ↔ established check_d1e809aaf680_63 x :=
  basis_iff check_d1e809aaf680_63 x
example : tests check_d1e809aaf680_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十六条（节选）　有关专门委员会、常务委员会工作机构可以组织对有关地方性法规及其有关规定进行立法后评估。
主体许可行为
-/
def check_d1e809aaf680_76 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织对有关地方性法规及其有关规定进行立法后评估"⟩
theorem rule_d1e809aaf680_76 (x : Request) :
    basis check_d1e809aaf680_76 x = .allowed ↔ established check_d1e809aaf680_76 x :=
  basis_iff check_d1e809aaf680_76 x
example : tests check_d1e809aaf680_76 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十二条（节选）　常务委员会举行全体会议时，可以邀请本市公民旁听。
条件许可行为
-/
def check_b1cd00625b3f_12 : Rule := ⟨.may, some "常务委员会举行全体会议时", none, "邀请本市公民旁听"⟩
theorem rule_b1cd00625b3f_12 (x : Request) :
    basis check_b1cd00625b3f_12 x = .allowed ↔ established check_b1cd00625b3f_12 x :=
  basis_iff check_b1cd00625b3f_12 x
example : tests check_b1cd00625b3f_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院可以根据需要向常务委员会提请报告专项工作。
主体许可行为
-/
def check_b1cd00625b3f_28 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院", "根据需要向常务委员会提请报告专项工作"⟩
theorem rule_b1cd00625b3f_28 (x : Request) :
    basis check_b1cd00625b3f_28 x = .allowed ↔ established check_b1cd00625b3f_28 x :=
  basis_iff check_b1cd00625b3f_28 x
example : tests check_b1cd00625b3f_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十条（节选）　责任人对责任区内违反市容和环境卫生管理规定的行为制止无效的，有权要求市容环境卫生主管部门和其他有关部门予以查处。
条件权利行使
-/
def check_0667f4dd3dec_10 : Rule := ⟨.right, some "责任人对责任区内违反市容和环境卫生管理规定的行为制止无效的", none, "要求市容环境卫生主管部门和其他有关部门予以查处"⟩
theorem rule_0667f4dd3dec_10 (x : Request) :
    basis check_0667f4dd3dec_10 x = .entitled ↔ established check_0667f4dd3dec_10 x :=
  basis_iff check_0667f4dd3dec_10 x
example : tests check_0667f4dd3dec_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
