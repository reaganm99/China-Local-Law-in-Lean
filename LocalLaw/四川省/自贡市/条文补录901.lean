import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第七条（节选）　任何单位和个人有权对破坏、损毁井盐历史文化资源的行为进行劝阻、举报。
主体权利行使
-/
def check_15d61d2c412f_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损毁井盐历史文化资源的行为进行劝阻、举报"⟩
theorem rule_15d61d2c412f_7 (x : Request) :
    basis check_15d61d2c412f_7 x = .entitled ↔ established check_15d61d2c412f_7 x :=
  basis_iff check_15d61d2c412f_7 x
example : tests check_15d61d2c412f_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十一条（节选）　国家机关、社会组织、企业事业单位以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_ae10cae5e257_11 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_ae10cae5e257_11 (x : Request) :
    basis check_ae10cae5e257_11 x = .allowed ↔ established check_ae10cae5e257_11 x :=
  basis_iff check_ae10cae5e257_11 x
example : tests check_ae10cae5e257_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十五条（节选）　常务委员会可以聘请相关领域专家、专业人员等为立法工作提供咨询、支持。
主体许可行为
-/
def check_ae10cae5e257_65 : Rule := ⟨.may, none, some "常务委员会", "聘请相关领域专家、专业人员等为立法工作提供咨询、支持"⟩
theorem rule_ae10cae5e257_65 (x : Request) :
    basis check_ae10cae5e257_65 x = .allowed ↔ established check_ae10cae5e257_65 x :=
  basis_iff check_ae10cae5e257_65 x
example : tests check_ae10cae5e257_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十三条（节选）　市、县（区）人民政府可以依法采用固定期限出让、长期租赁、弹性年期供应等方式供应工业用地。
主体许可行为
-/
def check_998a481e4706_13 : Rule := ⟨.may, none, some "市、县（区）人民政府", "依法采用固定期限出让、长期租赁、弹性年期供应等方式供应工业用地"⟩
theorem rule_998a481e4706_13 (x : Request) :
    basis check_998a481e4706_13 x = .allowed ↔ established check_998a481e4706_13 x :=
  basis_iff check_998a481e4706_13 x
example : tests check_998a481e4706_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十九条（节选）　任何单位和个人有权对不文明行为进行劝阻、制止和向有关行政主管部门举报、投诉；
主体权利行使
-/
def check_268e43b731d9_29 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为进行劝阻、制止和向有关行政主管部门举报、投诉"⟩
theorem rule_268e43b731d9_29 (x : Request) :
    basis check_268e43b731d9_29 x = .entitled ↔ established check_268e43b731d9_29 x :=
  basis_iff check_268e43b731d9_29 x
example : tests check_268e43b731d9_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三十三条（节选）　有关部门可以采取适当方式在适当范围和时限内将不文明行为和处置情况依法予以公开；
主体许可行为
-/
def check_268e43b731d9_33 : Rule := ⟨.may, none, some "有关部门", "采取适当方式在适当范围和时限内将不文明行为和处置情况依法予以公开"⟩
theorem rule_268e43b731d9_33 (x : Request) :
    basis check_268e43b731d9_33 x = .allowed ↔ established check_268e43b731d9_33 x :=
  basis_iff check_268e43b731d9_33 x
example : tests check_268e43b731d9_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十二条（节选）　业主未按照约定支付物业费的，物业服务人可以通过书面催交等方式催告其在合理期限内支付。
条件许可行为
-/
def check_7e556fc8ed1b_32 : Rule := ⟨.may, some "业主未按照约定支付物业费的", some "物业服务人", "通过书面催交等方式催告其在合理期限内支付"⟩
theorem rule_7e556fc8ed1b_32 (x : Request) :
    basis check_7e556fc8ed1b_32 x = .allowed ↔ established check_7e556fc8ed1b_32 x :=
  basis_iff check_7e556fc8ed1b_32 x
example : tests check_7e556fc8ed1b_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
