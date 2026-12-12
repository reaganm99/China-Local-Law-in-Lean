import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第三十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_ceb1fe453721_35 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_ceb1fe453721_35 (x : Request) :
    basis check_ceb1fe453721_35 x = .allowed ↔ established check_ceb1fe453721_35 x :=
  basis_iff check_ceb1fe453721_35 x
example : tests check_ceb1fe453721_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十五条（节选）　有关的专门委员会、法制工作委员会可以组织对地方性法规进行立法后评估。
主体许可行为
-/
def check_ceb1fe453721_75 : Rule := ⟨.may, none, some "有关的专门委员会、法制工作委员会", "组织对地方性法规进行立法后评估"⟩
theorem rule_ceb1fe453721_75 (x : Request) :
    basis check_ceb1fe453721_75 x = .allowed ↔ established check_ceb1fe453721_75 x :=
  basis_iff check_ceb1fe453721_75 x
example : tests check_ceb1fe453721_75 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_62d3c5eccecc_30 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_62d3c5eccecc_30 (x : Request) :
    basis check_62d3c5eccecc_30 x = .allowed ↔ established check_62d3c5eccecc_30 x :=
  basis_iff check_62d3c5eccecc_30 x
example : tests check_62d3c5eccecc_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_62d3c5eccecc_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_62d3c5eccecc_58 (x : Request) :
    basis check_62d3c5eccecc_58 x = .allowed ↔ established check_62d3c5eccecc_58 x :=
  basis_iff check_62d3c5eccecc_58 x
example : tests check_62d3c5eccecc_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十条（节选）　农村集体经济组织可以依法以集体经营性建设用地使用权入股、联营等方式与其他单位和个人共同建设养老服务设施。
主体许可行为
-/
def check_76b65bc62918_10 : Rule := ⟨.may, none, some "农村集体经济组织", "依法以集体经营性建设用地使用权入股、联营等方式与其他单位和个人共同建设养老服务设施"⟩
theorem rule_76b65bc62918_10 (x : Request) :
    basis check_76b65bc62918_10 x = .allowed ↔ established check_76b65bc62918_10 x :=
  basis_iff check_76b65bc62918_10 x
example : tests check_76b65bc62918_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第九条（节选）　任何单位和个人有权就涉及其利害关系的建设活动是否符合城乡规划向城乡规划主管部门进行查询。
主体权利行使
-/
def check_afed4ad3c930_9 : Rule := ⟨.right, none, some "任何单位和个人", "就涉及其利害关系的建设活动是否符合城乡规划向城乡规划主管部门进行查询"⟩
theorem rule_afed4ad3c930_9 (x : Request) :
    basis check_afed4ad3c930_9 x = .entitled ↔ established check_afed4ad3c930_9 x :=
  basis_iff check_afed4ad3c930_9 x
example : tests check_afed4ad3c930_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十九条（节选）　行政执法人员查处违法不文明行为时，有权要求行为人提供姓名、联系方式等基本信息。
条件权利行使
-/
def check_2de90f02b8fc_29 : Rule := ⟨.right, some "行政执法人员查处违法不文明行为时", none, "要求行为人提供姓名、联系方式等基本信息"⟩
theorem rule_2de90f02b8fc_29 (x : Request) :
    basis check_2de90f02b8fc_29 x = .entitled ↔ established check_2de90f02b8fc_29 x :=
  basis_iff check_2de90f02b8fc_29 x
example : tests check_2de90f02b8fc_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十五条（节选）　认为可能发生严重气象灾害或者特别严重气象灾害时，可以向当地驻军和可能受到危害的毗邻地区的人民政府通报。
条件许可行为
-/
def check_a57559c58517_15 : Rule := ⟨.may, some "认为可能发生严重气象灾害或者特别严重气象灾害时", none, "向当地驻军和可能受到危害的毗邻地区的人民政府通报"⟩
theorem rule_a57559c58517_15 (x : Request) :
    basis check_a57559c58517_15 x = .allowed ↔ established check_a57559c58517_15 x :=
  basis_iff check_a57559c58517_15 x
example : tests check_a57559c58517_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
