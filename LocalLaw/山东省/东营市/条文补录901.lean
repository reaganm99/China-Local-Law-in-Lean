import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第七条（节选）　任何单位和个人有权对违反危险废物监督管理相关规定或者造成危险废物污染环境的行为进行举报。
主体权利行使
-/
def check_5c5dc70739f4_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反危险废物监督管理相关规定或者造成危险废物污染环境的行为进行举报"⟩
theorem rule_5c5dc70739f4_7 (x : Request) :
    basis check_5c5dc70739f4_7 x = .entitled ↔ established check_5c5dc70739f4_7 x :=
  basis_iff check_5c5dc70739f4_7 x
example : tests check_5c5dc70739f4_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十三条（节选）　镇人民政府可以根据管理需要开展城市设计。
主体许可行为
-/
def check_4a91a1a6dd0d_13 : Rule := ⟨.may, none, some "镇人民政府", "根据管理需要开展城市设计"⟩
theorem rule_4a91a1a6dd0d_13 (x : Request) :
    basis check_4a91a1a6dd0d_13 x = .allowed ↔ established check_4a91a1a6dd0d_13 x :=
  basis_iff check_4a91a1a6dd0d_13 x
example : tests check_4a91a1a6dd0d_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十三条（节选）　对贸易结算水表准确性提出异议的，用户或者城市供水专业经营单位有权委托有资质的计量检定机构检测。
条件权利行使
-/
def check_b2664fadfd5f_33 : Rule := ⟨.right, some "对贸易结算水表准确性提出异议的", some "用户或者城市供水专业经营单位", "委托有资质的计量检定机构检测"⟩
theorem rule_b2664fadfd5f_33 (x : Request) :
    basis check_b2664fadfd5f_33 x = .entitled ↔ established check_b2664fadfd5f_33 x :=
  basis_iff check_b2664fadfd5f_33 x
example : tests check_b2664fadfd5f_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十四条（节选）　意见建议被采纳的，可以给予表扬、奖励。
条件许可行为
-/
def check_e77ecc27275b_24 : Rule := ⟨.may, some "意见建议被采纳的", none, "给予表扬、奖励"⟩
theorem rule_e77ecc27275b_24 (x : Request) :
    basis check_e77ecc27275b_24 x = .allowed ↔ established check_e77ecc27275b_24 x :=
  basis_iff check_e77ecc27275b_24 x
example : tests check_e77ecc27275b_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第三十九条（节选）　公民有权劝阻、制止、举报不文明行为；
主体权利行使
-/
def check_e77ecc27275b_39 : Rule := ⟨.right, none, some "公民", "劝阻、制止、举报不文明行为"⟩
theorem rule_e77ecc27275b_39 (x : Request) :
    basis check_e77ecc27275b_39 x = .entitled ↔ established check_e77ecc27275b_39 x :=
  basis_iff check_e77ecc27275b_39 x
example : tests check_e77ecc27275b_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二十九条（节选）　学校、科研机构以及其他组织可以利用湿地资源开展湿地科学知识普及、现场教学和学术交流等活动。
主体许可行为
-/
def check_68bcc2768834_29 : Rule := ⟨.may, none, some "学校、科研机构以及其他组织", "利用湿地资源开展湿地科学知识普及、现场教学和学术交流等活动"⟩
theorem rule_68bcc2768834_29 (x : Request) :
    basis check_68bcc2768834_29 x = .allowed ↔ established check_68bcc2768834_29 x :=
  basis_iff check_68bcc2768834_29 x
example : tests check_68bcc2768834_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十五条（节选）　任何单位、个人有权制止和监督不文明卫生行为。
主体权利行使
-/
def check_43baf589ed49_35 : Rule := ⟨.right, none, some "任何单位、个人", "制止和监督不文明卫生行为"⟩
theorem rule_43baf589ed49_35 (x : Request) :
    basis check_43baf589ed49_35 x = .entitled ↔ established check_43baf589ed49_35 x :=
  basis_iff check_43baf589ed49_35 x
example : tests check_43baf589ed49_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第七条（节选）　任何单位和个人有权对违反生活垃圾分类管理的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_6c99f1471f73_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理的行为进行劝阻、投诉和举报"⟩
theorem rule_6c99f1471f73_7 (x : Request) :
    basis check_6c99f1471f73_7 x = .entitled ↔ established check_6c99f1471f73_7 x :=
  basis_iff check_6c99f1471f73_7 x
example : tests check_6c99f1471f73_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
