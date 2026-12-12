import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第六条（节选）　因客观条件限制无法建设的，可以依法利用小区周边闲置空地建设充电设施。
条件许可行为
-/
def check_66d0d0cc69d0_6 : Rule := ⟨.may, some "因客观条件限制无法建设的", none, "依法利用小区周边闲置空地建设充电设施"⟩
theorem rule_66d0d0cc69d0_6 (x : Request) :
    basis check_66d0d0cc69d0_6 x = .allowed ↔ established check_66d0d0cc69d0_6 x :=
  basis_iff check_66d0d0cc69d0_6 x
example : tests check_66d0d0cc69d0_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第九条（节选）　采用互联网方式表决的，可以通过市物业管理主管部门建立的物业公共服务平台进行投票。
条件许可行为
-/
def check_e2d6534afc19_9 : Rule := ⟨.may, some "采用互联网方式表决的", none, "通过市物业管理主管部门建立的物业公共服务平台进行投票"⟩
theorem rule_e2d6534afc19_9 (x : Request) :
    basis check_e2d6534afc19_9 x = .allowed ↔ established check_e2d6534afc19_9 x :=
  basis_iff check_e2d6534afc19_9 x
example : tests check_e2d6534afc19_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三十四条（节选）　政府可以给予物资和资金支持。
主体许可行为
-/
def check_e2d6534afc19_34 : Rule := ⟨.may, none, some "政府", "给予物资和资金支持"⟩
theorem rule_e2d6534afc19_34 (x : Request) :
    basis check_e2d6534afc19_34 x = .allowed ↔ established check_e2d6534afc19_34 x :=
  basis_iff check_e2d6534afc19_34 x
example : tests check_e2d6534afc19_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_3416fc61315e_35 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_3416fc61315e_35 (x : Request) :
    basis check_3416fc61315e_35 x = .allowed ↔ established check_3416fc61315e_35 x :=
  basis_iff check_3416fc61315e_35 x
example : tests check_3416fc61315e_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十二条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_3416fc61315e_72 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_3416fc61315e_72 (x : Request) :
    basis check_3416fc61315e_72 x = .allowed ↔ established check_3416fc61315e_72 x :=
  basis_iff check_3416fc61315e_72 x
example : tests check_3416fc61315e_72 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四十四条（节选）　经查证属实的，有关部门可以按照规定给予奖励。
条件许可行为
-/
def check_0512061ac914_44 : Rule := ⟨.may, some "经查证属实的", some "有关部门", "按照规定给予奖励"⟩
theorem rule_0512061ac914_44 (x : Request) :
    basis check_0512061ac914_44 x = .allowed ↔ established check_0512061ac914_44 x :=
  basis_iff check_0512061ac914_44 x
example : tests check_0512061ac914_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第五条（节选）　县（市、区）人民政府可以参照设立相应机构。
主体许可行为
-/
def check_b96a6069c042_5 : Rule := ⟨.may, none, some "县（市、区）人民政府", "参照设立相应机构"⟩
theorem rule_b96a6069c042_5 (x : Request) :
    basis check_b96a6069c042_5 x = .allowed ↔ established check_b96a6069c042_5 x :=
  basis_iff check_b96a6069c042_5 x
example : tests check_b96a6069c042_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第六条（节选）　任何单位和个人有权对破坏海绵城市设施和违反海绵城市建设管理规定的行为进行劝阻、制止、投诉或者举报。
主体权利行使
-/
def check_1085ac98ba93_6 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏海绵城市设施和违反海绵城市建设管理规定的行为进行劝阻、制止、投诉或者举报"⟩
theorem rule_1085ac98ba93_6 (x : Request) :
    basis check_1085ac98ba93_6 x = .entitled ↔ established check_1085ac98ba93_6 x :=
  basis_iff check_1085ac98ba93_6 x
example : tests check_1085ac98ba93_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第二十六条（节选）　住宅区物业服务企业可以安排物业服务工作人员担任生活垃圾分类指导员。
主体许可行为
-/
def check_de53272b50a8_26 : Rule := ⟨.may, none, some "住宅区物业服务企业", "安排物业服务工作人员担任生活垃圾分类指导员"⟩
theorem rule_de53272b50a8_26 (x : Request) :
    basis check_de53272b50a8_26 x = .allowed ↔ established check_de53272b50a8_26 x :=
  basis_iff check_de53272b50a8_26 x
example : tests check_de53272b50a8_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十二条（节选）　有条件的医疗卫生机构可以举办养老机构。
主体许可行为
-/
def check_cf29c02bb1a5_22 : Rule := ⟨.may, none, some "有条件的医疗卫生机构", "举办养老机构"⟩
theorem rule_cf29c02bb1a5_22 (x : Request) :
    basis check_cf29c02bb1a5_22 x = .allowed ↔ established check_cf29c02bb1a5_22 x :=
  basis_iff check_cf29c02bb1a5_22 x
example : tests check_cf29c02bb1a5_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十八条（节选）　人力资源和社会保障部门可以在人力资源市场中建立有专长的老年人信息档案。
主体许可行为
-/
def check_cf29c02bb1a5_38 : Rule := ⟨.may, none, some "人力资源和社会保障部门", "在人力资源市场中建立有专长的老年人信息档案"⟩
theorem rule_cf29c02bb1a5_38 (x : Request) :
    basis check_cf29c02bb1a5_38 x = .allowed ↔ established check_cf29c02bb1a5_38 x :=
  basis_iff check_cf29c02bb1a5_38 x
example : tests check_cf29c02bb1a5_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第七条（节选）　市、区人民政府可以将做出突出贡献的单位和个人按照有关规定纳入本地区综合性评比表彰项目范围。
主体许可行为
-/
def check_d20a6d265fb1_7 : Rule := ⟨.may, none, some "市、区人民政府", "将做出突出贡献的单位和个人按照有关规定纳入本地区综合性评比表彰项目范围"⟩
theorem rule_d20a6d265fb1_7 (x : Request) :
    basis check_d20a6d265fb1_7 x = .allowed ↔ established check_d20a6d265fb1_7 x :=
  basis_iff check_d20a6d265fb1_7 x
example : tests check_d20a6d265fb1_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十条（节选）　职业学校、职业培训机构可以通过与行业组织、企业、事业单位等共同举办职业教育机构、组建职业教育集团、开展订单培养、企校双师联合培养等多种形式进行合作。
主体许可行为
-/
def check_e68fea1272ce_10 : Rule := ⟨.may, none, some "职业学校、职业培训机构", "通过与行业组织、企业、事业单位等共同举办职业教育机构、组建职业教育集团、开展订单培养、企校双师联合培养等多种形式进行合作"⟩
theorem rule_e68fea1272ce_10 (x : Request) :
    basis check_e68fea1272ce_10 x = .allowed ↔ established check_e68fea1272ce_10 x :=
  basis_iff check_e68fea1272ce_10 x
example : tests check_e68fea1272ce_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第十二条（节选）　职业学校可以按照国家和省有关规定招聘世界技能大赛、国家级职业技能大赛获奖选手及其专家团队成员担任专职或者兼职教师。
主体许可行为
-/
def check_e68fea1272ce_12 : Rule := ⟨.may, none, some "职业学校", "按照国家和省有关规定招聘世界技能大赛、国家级职业技能大赛获奖选手及其专家团队成员担任专职或者兼职教师"⟩
theorem rule_e68fea1272ce_12 (x : Request) :
    basis check_e68fea1272ce_12 x = .allowed ↔ established check_e68fea1272ce_12 x :=
  basis_iff check_e68fea1272ce_12 x
example : tests check_e68fea1272ce_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第二十条（节选）　人力资源和社会保障主管部门可以在人力资源市场中建立有专长的退休高技能人才信息档案。
主体许可行为
-/
def check_e68fea1272ce_20 : Rule := ⟨.may, none, some "人力资源和社会保障主管部门", "在人力资源市场中建立有专长的退休高技能人才信息档案"⟩
theorem rule_e68fea1272ce_20 (x : Request) :
    basis check_e68fea1272ce_20 x = .allowed ↔ established check_e68fea1272ce_20 x :=
  basis_iff check_e68fea1272ce_20 x
example : tests check_e68fea1272ce_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
