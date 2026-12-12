import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十五条（节选）　申请人可以通过服务窗口、网络平台等方式提出法律援助申请。
主体许可行为
-/
def check_32614bfcebe5_25 : Rule := ⟨.may, none, some "申请人", "通过服务窗口、网络平台等方式提出法律援助申请"⟩
theorem rule_32614bfcebe5_25 (x : Request) :
    basis check_32614bfcebe5_25 x = .allowed ↔ established check_32614bfcebe5_25 x :=
  basis_iff check_32614bfcebe5_25 x
example : tests check_32614bfcebe5_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五条（节选）　任何组织和个人有权对损害消费者合法权益的行为进行监督。
主体权利行使
-/
def check_5105daa0642a_5 : Rule := ⟨.right, none, some "任何组织和个人", "对损害消费者合法权益的行为进行监督"⟩
theorem rule_5105daa0642a_5 (x : Request) :
    basis check_5105daa0642a_5 x = .entitled ↔ established check_5105daa0642a_5 x :=
  basis_iff check_5105daa0642a_5 x
example : tests check_5105daa0642a_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十四条（节选）　征得消费者同意后，可以电子化形式出具。
条件许可行为
-/
def check_5105daa0642a_14 : Rule := ⟨.may, some "征得消费者同意后", none, "电子化形式出具"⟩
theorem rule_5105daa0642a_14 (x : Request) :
    basis check_5105daa0642a_14 x = .allowed ↔ established check_5105daa0642a_14 x :=
  basis_iff check_5105daa0642a_14 x
example : tests check_5105daa0642a_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四十三条（节选）　未按照规定向消费者说明、提示并进行风险测试的，消费者有权依法要求解除合同、退还价款并要求赔偿损失。
条件权利行使
-/
def check_5105daa0642a_43 : Rule := ⟨.right, some "未按照规定向消费者说明、提示并进行风险测试的", some "消费者", "依法要求解除合同、退还价款并要求赔偿损失"⟩
theorem rule_5105daa0642a_43 (x : Request) :
    basis check_5105daa0642a_43 x = .entitled ↔ established check_5105daa0642a_43 x :=
  basis_iff check_5105daa0642a_43 x
example : tests check_5105daa0642a_43 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五十三条（节选）　设区的市、县（市、区）消费者权益保护委员会和其他消费者组织可以向省消费者权益保护委员会提出提起公益诉讼的建议。
主体许可行为
-/
def check_5105daa0642a_53 : Rule := ⟨.may, none, some "设区的市、县（市、区）消费者权益保护委员会和其他消费者组织", "向省消费者权益保护委员会提出提起公益诉讼的建议"⟩
theorem rule_5105daa0642a_53 (x : Request) :
    basis check_5105daa0642a_53 x = .allowed ↔ established check_5105daa0642a_53 x :=
  basis_iff check_5105daa0642a_53 x
example : tests check_5105daa0642a_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十四条（节选）　承包集体所有或者国家所有由农村集体经济组织使用的水域、滩涂从事养殖生产的，可以按照国家有关规定申请办理养殖证发证登记。
条件许可行为
-/
def check_9467bd115ba2_14 : Rule := ⟨.may, some "承包集体所有或者国家所有由农村集体经济组织使用的水域、滩涂从事养殖生产的", none, "按照国家有关规定申请办理养殖证发证登记"⟩
theorem rule_9467bd115ba2_14 (x : Request) :
    basis check_9467bd115ba2_14 x = .allowed ↔ established check_9467bd115ba2_14 x :=
  basis_iff check_9467bd115ba2_14 x
example : tests check_9467bd115ba2_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起诉讼。
条件许可行为
-/
def check_9467bd115ba2_45 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_9467bd115ba2_45 (x : Request) :
    basis check_9467bd115ba2_45 x = .allowed ↔ established check_9467bd115ba2_45 x :=
  basis_iff check_9467bd115ba2_45 x
example : tests check_9467bd115ba2_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十四条（节选）　符合设立国家公园条件的，可以按照国家有关规定申请设立国家公园；
条件许可行为
-/
def check_76bd6ac33b75_24 : Rule := ⟨.may, some "符合设立国家公园条件的", none, "按照国家有关规定申请设立国家公园"⟩
theorem rule_76bd6ac33b75_24 (x : Request) :
    basis check_76bd6ac33b75_24 x = .allowed ↔ established check_76bd6ac33b75_24 x :=
  basis_iff check_76bd6ac33b75_24 x
example : tests check_76bd6ac33b75_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第三十八条（节选）　省林业主管部门可以邀请有关部门、专家参加验收。
主体许可行为
-/
def check_76bd6ac33b75_38 : Rule := ⟨.may, none, some "省林业主管部门", "邀请有关部门、专家参加验收"⟩
theorem rule_76bd6ac33b75_38 (x : Request) :
    basis check_76bd6ac33b75_38 x = .allowed ↔ established check_76bd6ac33b75_38 x :=
  basis_iff check_76bd6ac33b75_38 x
example : tests check_76bd6ac33b75_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五十四条（节选）　磋商未达成一致的，可以向人民法院提起生态环境损害赔偿诉讼。
条件许可行为
-/
def check_76bd6ac33b75_54 : Rule := ⟨.may, some "磋商未达成一致的", none, "向人民法院提起生态环境损害赔偿诉讼"⟩
theorem rule_76bd6ac33b75_54 (x : Request) :
    basis check_76bd6ac33b75_54 x = .allowed ↔ established check_76bd6ac33b75_54 x :=
  basis_iff check_76bd6ac33b75_54 x
example : tests check_76bd6ac33b75_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十条（节选）　业主可以委托他人参加业主大会会议。
主体许可行为
-/
def check_4ba1afce5484_20 : Rule := ⟨.may, none, some "业主", "委托他人参加业主大会会议"⟩
theorem rule_4ba1afce5484_20 (x : Request) :
    basis check_4ba1afce5484_20 x = .allowed ↔ established check_4ba1afce5484_20 x :=
  basis_iff check_4ba1afce5484_20 x
example : tests check_4ba1afce5484_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八十五条（节选）　合理期限届满仍不支付的，物业服务企业可以提起诉讼或者申请仲裁。
条件许可行为
-/
def check_4ba1afce5484_85 : Rule := ⟨.may, some "合理期限届满仍不支付的", some "物业服务企业", "提起诉讼或者申请仲裁"⟩
theorem rule_4ba1afce5484_85 (x : Request) :
    basis check_4ba1afce5484_85 x = .allowed ↔ established check_4ba1afce5484_85 x :=
  basis_iff check_4ba1afce5484_85 x
example : tests check_4ba1afce5484_85 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十八条（节选）　特种设备生产单位和特种设备检验、检测机构可以向省特种设备安全监督管理部门提出制定专项检验、检测规则的建议。
主体许可行为
-/
def check_0f7841316b79_18 : Rule := ⟨.may, none, some "特种设备生产单位和特种设备检验、检测机构", "向省特种设备安全监督管理部门提出制定专项检验、检测规则的建议"⟩
theorem rule_0f7841316b79_18 (x : Request) :
    basis check_0f7841316b79_18 x = .allowed ↔ established check_0f7841316b79_18 x :=
  basis_iff check_0f7841316b79_18 x
example : tests check_0f7841316b79_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十九条（节选）　特种设备生产、使用单位对特种设备检验机构的答复仍有异议的，可以在收到答复之日起十五个工作日内向所在地设区的市特种设备安全监督管理部门提出。
条件许可行为
-/
def check_0f7841316b79_19 : Rule := ⟨.may, some "特种设备生产、使用单位对特种设备检验机构的答复仍有异议的", none, "在收到答复之日起十五个工作日内向所在地设区的市特种设备安全监督管理部门提出"⟩
theorem rule_0f7841316b79_19 (x : Request) :
    basis check_0f7841316b79_19 x = .allowed ↔ established check_0f7841316b79_19 x :=
  basis_iff check_0f7841316b79_19 x
example : tests check_0f7841316b79_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十八条（节选）　任何单位和个人发现违反生活饮用水卫生管理有关规定的行为或者生活饮用水疑似受到污染的，可以向卫生健康（疾病预防控制）、城乡供水等有关部门投诉举报。
条件许可行为
-/
def check_9ee561c83228_28 : Rule := ⟨.may, some "任何单位和个人发现违反生活饮用水卫生管理有关规定的行为或者生活饮用水疑似受到污染的", none, "向卫生健康（疾病预防控制）、城乡供水等有关部门投诉举报"⟩
theorem rule_9ee561c83228_28 (x : Request) :
    basis check_9ee561c83228_28 x = .allowed ↔ established check_9ee561c83228_28 x :=
  basis_iff check_9ee561c83228_28 x
example : tests check_9ee561c83228_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第三十一条（节选）　电网发生事故时，电网调度机构有权按照政府批准的事故限电序位表进行事故限电。
条件权利行使
-/
def check_f19cabe5c762_31 : Rule := ⟨.right, some "电网发生事故时", some "电网调度机构", "按照政府批准的事故限电序位表进行事故限电"⟩
theorem rule_f19cabe5c762_31 (x : Request) :
    basis check_f19cabe5c762_31 x = .entitled ↔ established check_f19cabe5c762_31 x :=
  basis_iff check_f19cabe5c762_31 x
example : tests check_f19cabe5c762_31 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十七条（节选）　当事人可以通过人民调解、行政调解、司法调解、行业调解等方式化解知识产权纠纷。
主体许可行为
-/
def check_62f02681b3e1_37 : Rule := ⟨.may, none, some "当事人", "通过人民调解、行政调解、司法调解、行业调解等方式化解知识产权纠纷"⟩
theorem rule_62f02681b3e1_37 (x : Request) :
    basis check_62f02681b3e1_37 x = .allowed ↔ established check_62f02681b3e1_37 x :=
  basis_iff check_62f02681b3e1_37 x
example : tests check_62f02681b3e1_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第六十条（节选）　县级以上地方人民政府可以对所属部门以及下级人民政府贯彻落实知识产权重大决策、重要工作部署以及履行法定职责情况进行督查考核。
主体许可行为
-/
def check_62f02681b3e1_60 : Rule := ⟨.may, none, some "县级以上地方人民政府", "对所属部门以及下级人民政府贯彻落实知识产权重大决策、重要工作部署以及履行法定职责情况进行督查考核"⟩
theorem rule_62f02681b3e1_60 (x : Request) :
    basis check_62f02681b3e1_60 x = .allowed ↔ established check_62f02681b3e1_60 x :=
  basis_iff check_62f02681b3e1_60 x
example : tests check_62f02681b3e1_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第四十九条（节选）　社会保险监督委员会可以聘请会计师事务所定期对本统筹地区社会保险基金的收支、管理和投资运营情况进行年度审计和专项审计。
主体许可行为
-/
def check_c4ffbea6240c_49 : Rule := ⟨.may, none, some "社会保险监督委员会", "聘请会计师事务所定期对本统筹地区社会保险基金的收支、管理和投资运营情况进行年度审计和专项审计"⟩
theorem rule_c4ffbea6240c_49 (x : Request) :
    basis check_c4ffbea6240c_49 x = .allowed ↔ established check_c4ffbea6240c_49 x :=
  basis_iff check_c4ffbea6240c_49 x
example : tests check_c4ffbea6240c_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十三条（节选）　以个人名义参加社会保险或者续保的，可以采用一年申报一次缴费数额和定期缴费的方式缴纳社会保险费。
条件许可行为
-/
def check_5503d16dbad6_13 : Rule := ⟨.may, some "以个人名义参加社会保险或者续保的", none, "采用一年申报一次缴费数额和定期缴费的方式缴纳社会保险费"⟩
theorem rule_5503d16dbad6_13 (x : Request) :
    basis check_5503d16dbad6_13 x = .allowed ↔ established check_5503d16dbad6_13 x :=
  basis_iff check_5503d16dbad6_13 x
example : tests check_5503d16dbad6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第二十八条（节选）　国家没有认定标准的，省有关行业领域信用管理部门可以会同省社会信用综合管理部门制定认定标准。
条件许可行为
-/
def check_1e7b9c7ee0a1_28 : Rule := ⟨.may, some "国家没有认定标准的", some "省有关行业领域信用管理部门", "会同省社会信用综合管理部门制定认定标准"⟩
theorem rule_1e7b9c7ee0a1_28 (x : Request) :
    basis check_1e7b9c7ee0a1_28 x = .allowed ↔ established check_1e7b9c7ee0a1_28 x :=
  basis_iff check_1e7b9c7ee0a1_28 x
example : tests check_1e7b9c7ee0a1_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第七十一条（节选）　信用主体认为公共信用信息管理活动中的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1e7b9c7ee0a1_71 : Rule := ⟨.may, some "信用主体认为公共信用信息管理活动中的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1e7b9c7ee0a1_71 (x : Request) :
    basis check_1e7b9c7ee0a1_71 x = .allowed ↔ established check_1e7b9c7ee0a1_71 x :=
  basis_iff check_1e7b9c7ee0a1_71 x
example : tests check_1e7b9c7ee0a1_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第二十六条（节选）　地方各级人民政府可以通过政府购买服务、项目补贴或者其他方式鼓励和支持社会组织和个人开展社会科学普及与应用。
主体许可行为
-/
def check_7c737ddaa256_26 : Rule := ⟨.may, none, some "地方各级人民政府", "通过政府购买服务、项目补贴或者其他方式鼓励和支持社会组织和个人开展社会科学普及与应用"⟩
theorem rule_7c737ddaa256_26 (x : Request) :
    basis check_7c737ddaa256_26 x = .allowed ↔ established check_7c737ddaa256_26 x :=
  basis_iff check_7c737ddaa256_26 x
example : tests check_7c737ddaa256_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十二条（节选）　社区矫正机构可以组织解除矫正宣告。
主体许可行为
-/
def check_a6691669b07e_32 : Rule := ⟨.may, none, some "社区矫正机构", "组织解除矫正宣告"⟩
theorem rule_a6691669b07e_32 (x : Request) :
    basis check_a6691669b07e_32 x = .allowed ↔ established check_a6691669b07e_32 x :=
  basis_iff check_a6691669b07e_32 x
example : tests check_a6691669b07e_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三十三条（节选）　在户籍所在地以外的现居住地有固定住所的，可以在现居住地接受社区戒毒。
条件许可行为
-/
def check_e3534dd3b7ce_33 : Rule := ⟨.may, some "在户籍所在地以外的现居住地有固定住所的", none, "在现居住地接受社区戒毒"⟩
theorem rule_e3534dd3b7ce_33 (x : Request) :
    basis check_e3534dd3b7ce_33 x = .allowed ↔ established check_e3534dd3b7ce_33 x :=
  basis_iff check_e3534dd3b7ce_33 x
example : tests check_e3534dd3b7ce_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五十一条（节选）　县级以上地方人民政府可以采取购买服务等方式提供社区戒毒服务。
主体许可行为
-/
def check_e3534dd3b7ce_51 : Rule := ⟨.may, none, some "县级以上地方人民政府", "采取购买服务等方式提供社区戒毒服务"⟩
theorem rule_e3534dd3b7ce_51 (x : Request) :
    basis check_e3534dd3b7ce_51 x = .allowed ↔ established check_e3534dd3b7ce_51 x :=
  basis_iff check_e3534dd3b7ce_51 x
example : tests check_e3534dd3b7ce_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十四条（节选）　县级以上地方人民政府农业、林业主管部门可以委托经省级以上人民政府农业、林业主管部门考核合格的种子质量检验机构对种子质量进行检验。
主体许可行为
-/
def check_29db3561825c_34 : Rule := ⟨.may, none, some "县级以上地方人民政府农业、林业主管部门", "委托经省级以上人民政府农业、林业主管部门考核合格的种子质量检验机构对种子质量进行检验"⟩
theorem rule_29db3561825c_34 (x : Request) :
    basis check_29db3561825c_34 x = .allowed ↔ established check_29db3561825c_34 x :=
  basis_iff check_29db3561825c_34 x
example : tests check_29db3561825c_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十六条（节选）　无统计资料的，可以按所在乡（镇）当年同种作物单位面积平均产值减去实际产值计算；
条件许可行为
-/
def check_29db3561825c_36 : Rule := ⟨.may, some "无统计资料的", none, "按所在乡（镇）当年同种作物单位面积平均产值减去实际产值计算"⟩
theorem rule_29db3561825c_36 (x : Request) :
    basis check_29db3561825c_36 x = .allowed ↔ established check_29db3561825c_36 x :=
  basis_iff check_29db3561825c_36 x
example : tests check_29db3561825c_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十七条（节选）　种子使用者与种子生产经营者因为种子质量产生纠纷的，可以向当地农业、林业主管部门申请调解。
条件许可行为
-/
def check_29db3561825c_37 : Rule := ⟨.may, some "种子使用者与种子生产经营者因为种子质量产生纠纷的", none, "向当地农业、林业主管部门申请调解"⟩
theorem rule_29db3561825c_37 (x : Request) :
    basis check_29db3561825c_37 x = .allowed ↔ established check_29db3561825c_37 x :=
  basis_iff check_29db3561825c_37 x
example : tests check_29db3561825c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十七条（节选）　条件具备的，可以结合太阳能、风能、浅层地温能、生物质能等可再生能源进行综合利用。
条件许可行为
-/
def check_8714c60de370_47 : Rule := ⟨.may, some "条件具备的", none, "结合太阳能、风能、浅层地温能、生物质能等可再生能源进行综合利用"⟩
theorem rule_8714c60de370_47 (x : Request) :
    basis check_8714c60de370_47 x = .allowed ↔ established check_8714c60de370_47 x :=
  basis_iff check_8714c60de370_47 x
example : tests check_8714c60de370_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四条（节选）　学校与企业可以在资源统筹与共享、技术创新与服务、人才交流与培养、学生就业与创业、文化传承与发展等方面开展校企合作。
主体许可行为
-/
def check_0b90049f13c7_4 : Rule := ⟨.may, none, some "学校与企业", "在资源统筹与共享、技术创新与服务、人才交流与培养、学生就业与创业、文化传承与发展等方面开展校企合作"⟩
theorem rule_0b90049f13c7_4 (x : Request) :
    basis check_0b90049f13c7_4 x = .allowed ↔ established check_0b90049f13c7_4 x :=
  basis_iff check_0b90049f13c7_4 x
example : tests check_0b90049f13c7_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第九条（节选）　企业可以与学校共建共享生产性实习实训基地、学生创新创业中心基地、员工培养培训中心以及研发机构。
主体许可行为
-/
def check_0b90049f13c7_9 : Rule := ⟨.may, none, some "企业", "与学校共建共享生产性实习实训基地、学生创新创业中心基地、员工培养培训中心以及研发机构"⟩
theorem rule_0b90049f13c7_9 (x : Request) :
    basis check_0b90049f13c7_9 x = .allowed ↔ established check_0b90049f13c7_9 x :=
  basis_iff check_0b90049f13c7_9 x
example : tests check_0b90049f13c7_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第十条（节选）　企业、行业组织可以采取独资、合资、合作等方式依法参与举办学校。
主体许可行为
-/
def check_0b90049f13c7_10 : Rule := ⟨.may, none, some "企业、行业组织", "采取独资、合资、合作等方式依法参与举办学校"⟩
theorem rule_0b90049f13c7_10 (x : Request) :
    basis check_0b90049f13c7_10 x = .allowed ↔ established check_0b90049f13c7_10 x :=
  basis_iff check_0b90049f13c7_10 x
example : tests check_0b90049f13c7_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第十一条（节选）　有条件的学校和企业可以采取中外合作办学、国际通用职业资格教学等方式合作培养国际化技术技能人才。
主体许可行为
-/
def check_0b90049f13c7_11 : Rule := ⟨.may, none, some "有条件的学校和企业", "采取中外合作办学、国际通用职业资格教学等方式合作培养国际化技术技能人才"⟩
theorem rule_0b90049f13c7_11 (x : Request) :
    basis check_0b90049f13c7_11 x = .allowed ↔ established check_0b90049f13c7_11 x :=
  basis_iff check_0b90049f13c7_11 x
example : tests check_0b90049f13c7_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第十三条（节选）　行业组织可以根据需要推荐或者组织多家企业参与。
主体许可行为
-/
def check_0b90049f13c7_13 : Rule := ⟨.may, none, some "行业组织", "根据需要推荐或者组织多家企业参与"⟩
theorem rule_0b90049f13c7_13 (x : Request) :
    basis check_0b90049f13c7_13 x = .allowed ↔ established check_0b90049f13c7_13 x :=
  basis_iff check_0b90049f13c7_13 x
example : tests check_0b90049f13c7_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第十二条（节选）　行业协会可以依据章程和有关规定自行决定分支机构、代表机构的设立、变更和终止。
主体许可行为
-/
def check_13a0435d95ff_12 : Rule := ⟨.may, none, some "行业协会", "依据章程和有关规定自行决定分支机构、代表机构的设立、变更和终止"⟩
theorem rule_13a0435d95ff_12 (x : Request) :
    basis check_13a0435d95ff_12 x = .allowed ↔ established check_13a0435d95ff_12 x :=
  basis_iff check_13a0435d95ff_12 x
example : tests check_13a0435d95ff_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第十五条（节选）　行业协会可以根据需要设立常务理事会。
主体许可行为
-/
def check_13a0435d95ff_15 : Rule := ⟨.may, none, some "行业协会", "根据需要设立常务理事会"⟩
theorem rule_13a0435d95ff_15 (x : Request) :
    basis check_13a0435d95ff_15 x = .allowed ↔ established check_13a0435d95ff_15 x :=
  basis_iff check_13a0435d95ff_15 x
example : tests check_13a0435d95ff_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第十九条（节选）　行业协会会员对行业协会实施行业规则、行业自律措施或者其他决定有异议的，可以提请行业协会进行复核。
条件许可行为
-/
def check_13a0435d95ff_19 : Rule := ⟨.may, some "行业协会会员对行业协会实施行业规则、行业自律措施或者其他决定有异议的", none, "提请行业协会进行复核"⟩
theorem rule_13a0435d95ff_19 (x : Request) :
    basis check_13a0435d95ff_19 x = .allowed ↔ established check_13a0435d95ff_19 x :=
  basis_iff check_13a0435d95ff_19 x
example : tests check_13a0435d95ff_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十七条（节选）　行政管理涉及政府多个工作部门的，可以建立由主要部门牵头、其他相关部门参加的部门联席会议制度。
条件许可行为
-/
def check_9058c6e11002_27 : Rule := ⟨.may, some "行政管理涉及政府多个工作部门的", none, "建立由主要部门牵头、其他相关部门参加的部门联席会议制度"⟩
theorem rule_9058c6e11002_27 (x : Request) :
    basis check_9058c6e11002_27 x = .allowed ↔ established check_9058c6e11002_27 x :=
  basis_iff check_9058c6e11002_27 x
example : tests check_9058c6e11002_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十四条（节选）　行政调解机关为人民政府的，人民政府可以指定相关部门或者机构具体组织调解。
条件许可行为
-/
def check_9058c6e11002_134 : Rule := ⟨.may, some "行政调解机关为人民政府的", some "人民政府", "指定相关部门或者机构具体组织调解"⟩
theorem rule_9058c6e11002_134 (x : Request) :
    basis check_9058c6e11002_134 x = .allowed ↔ established check_9058c6e11002_134 x :=
  basis_iff check_9058c6e11002_134 x
example : tests check_9058c6e11002_134 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十七条（节选）　行政机关在征得当事人同意后，可以组织专业调解员或者邀请有关单位、专业人员或者其他相关人员参与调解。
条件许可行为
-/
def check_9058c6e11002_137 : Rule := ⟨.may, some "行政机关在征得当事人同意后", none, "组织专业调解员或者邀请有关单位、专业人员或者其他相关人员参与调解"⟩
theorem rule_9058c6e11002_137 (x : Request) :
    basis check_9058c6e11002_137 x = .allowed ↔ established check_9058c6e11002_137 x :=
  basis_iff check_9058c6e11002_137 x
example : tests check_9058c6e11002_137 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十四条（节选）　双方当事人对主要事实没有争议的，行政机关可以采取书面方式进行审理。
条件许可行为
-/
def check_9058c6e11002_144 : Rule := ⟨.may, some "双方当事人对主要事实没有争议的", some "行政机关", "采取书面方式进行审理"⟩
theorem rule_9058c6e11002_144 (x : Request) :
    basis check_9058c6e11002_144 x = .allowed ↔ established check_9058c6e11002_144 x :=
  basis_iff check_9058c6e11002_144 x
example : tests check_9058c6e11002_144 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十七条（节选）　公民、法人或者其他组织认为行政机关的行政行为侵犯其合法权益的，可以依法申请行政复议。
条件许可行为
-/
def check_9058c6e11002_147 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政机关的行政行为侵犯其合法权益的", none, "依法申请行政复议"⟩
theorem rule_9058c6e11002_147 (x : Request) :
    basis check_9058c6e11002_147 x = .allowed ↔ established check_9058c6e11002_147 x :=
  basis_iff check_9058c6e11002_147 x
example : tests check_9058c6e11002_147 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百五十五条（节选）　公民、法人或者其他组织有权对行政机关行使行政职权提出意见和建议。
主体权利行使
-/
def check_9058c6e11002_155 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "对行政机关行使行政职权提出意见和建议"⟩
theorem rule_9058c6e11002_155 (x : Request) :
    basis check_9058c6e11002_155 x = .entitled ↔ established check_9058c6e11002_155 x :=
  basis_iff check_9058c6e11002_155 x
example : tests check_9058c6e11002_155 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第二十四条（节选）　依法不予行政处罚的，财政部门可以对检查对象采取作出行政处理决定、责令限期整改、下达监管关注函、出具管理建议书、约谈等方式处理。
条件许可行为
-/
def check_4f7a9ca15ba2_24 : Rule := ⟨.may, some "依法不予行政处罚的", some "财政部门", "对检查对象采取作出行政处理决定、责令限期整改、下达监管关注函、出具管理建议书、约谈等方式处理"⟩
theorem rule_4f7a9ca15ba2_24 (x : Request) :
    basis check_4f7a9ca15ba2_24 x = .allowed ↔ established check_4f7a9ca15ba2_24 x :=
  basis_iff check_4f7a9ca15ba2_24 x
example : tests check_4f7a9ca15ba2_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cd12087beec2_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cd12087beec2_37 (x : Request) :
    basis check_cd12087beec2_37 x = .allowed ↔ established check_cd12087beec2_37 x :=
  basis_iff check_cd12087beec2_37 x
example : tests check_cd12087beec2_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六条（节选）　发现道路及其交通安全设施等存在安全隐患的，可以向道路主管部门、公安机关交通管理部门等相关部门报告。
条件许可行为
-/
def check_ea992f929534_6 : Rule := ⟨.may, some "发现道路及其交通安全设施等存在安全隐患的", none, "向道路主管部门、公安机关交通管理部门等相关部门报告"⟩
theorem rule_ea992f929534_6 (x : Request) :
    basis check_ea992f929534_6 x = .allowed ↔ established check_ea992f929534_6 x :=
  basis_iff check_ea992f929534_6 x
example : tests check_ea992f929534_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十二条（节选）　在交通状况发生变化时，公安机关交通管理部门可以撤除泊位。
条件许可行为
-/
def check_ea992f929534_42 : Rule := ⟨.may, some "在交通状况发生变化时", some "公安机关交通管理部门", "撤除泊位"⟩
theorem rule_ea992f929534_42 (x : Request) :
    basis check_ea992f929534_42 x = .allowed ↔ established check_ea992f929534_42 x :=
  basis_iff check_ea992f929534_42 x
example : tests check_ea992f929534_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十条（节选）　拒不拆除的，可以依法代为拆除。
条件许可行为
-/
def check_ea992f929534_80 : Rule := ⟨.may, some "拒不拆除的", none, "依法代为拆除"⟩
theorem rule_ea992f929534_80 (x : Request) :
    basis check_ea992f929534_80 x = .allowed ↔ established check_ea992f929534_80 x :=
  basis_iff check_ea992f929534_80 x
example : tests check_ea992f929534_80 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第二十一条（节选）　居民委员会、村民委员会可以组织有关人员对排污单位的排污情况进行监督。
主体许可行为
-/
def check_d9f6219c5c9a_21 : Rule := ⟨.may, none, some "居民委员会、村民委员会", "组织有关人员对排污单位的排污情况进行监督"⟩
theorem rule_d9f6219c5c9a_21 (x : Request) :
    basis check_d9f6219c5c9a_21 x = .allowed ↔ established check_d9f6219c5c9a_21 x :=
  basis_iff check_d9f6219c5c9a_21 x
example : tests check_d9f6219c5c9a_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第七条（节选）　任何单位和个人有权举报船舶污染长江水域环境的行为。
主体权利行使
-/
def check_f7c43b52ef60_7 : Rule := ⟨.right, none, some "任何单位和个人", "举报船舶污染长江水域环境的行为"⟩
theorem rule_f7c43b52ef60_7 (x : Request) :
    basis check_f7c43b52ef60_7 x = .entitled ↔ established check_f7c43b52ef60_7 x :=
  basis_iff check_f7c43b52ef60_7 x
example : tests check_f7c43b52ef60_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四十三条（节选）　逾期不补缴的，可以依法申请人民法院强制执行。
条件许可行为
-/
def check_3744af96fb70_43 : Rule := ⟨.may, some "逾期不补缴的", none, "依法申请人民法院强制执行"⟩
theorem rule_3744af96fb70_43 (x : Request) :
    basis check_3744af96fb70_43 x = .allowed ↔ established check_3744af96fb70_43 x :=
  basis_iff check_3744af96fb70_43 x
example : tests check_3744af96fb70_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第十四条（节选）　尚未建立工会的，可以向地方工会提出协商要求。
条件许可行为
-/
def check_7456336c1af2_14 : Rule := ⟨.may, some "尚未建立工会的", none, "向地方工会提出协商要求"⟩
theorem rule_7456336c1af2_14 (x : Request) :
    basis check_7456336c1af2_14 x = .allowed ↔ established check_7456336c1af2_14 x :=
  basis_iff check_7456336c1af2_14 x
example : tests check_7456336c1af2_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第二十条（节选）　协调劳动关系三方委员会可以要求用人单位与职工方启动应急程序协商。
主体许可行为
-/
def check_7456336c1af2_20 : Rule := ⟨.may, none, some "协调劳动关系三方委员会", "要求用人单位与职工方启动应急程序协商"⟩
theorem rule_7456336c1af2_20 (x : Request) :
    basis check_7456336c1af2_20 x = .allowed ↔ established check_7456336c1af2_20 x :=
  basis_iff check_7456336c1af2_20 x
example : tests check_7456336c1af2_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第三十八条（节选）　协商一致认可原集体合同的，可以继续履行；
条件许可行为
-/
def check_7456336c1af2_38 : Rule := ⟨.may, some "协商一致认可原集体合同的", none, "继续履行"⟩
theorem rule_7456336c1af2_38 (x : Request) :
    basis check_7456336c1af2_38 x = .allowed ↔ established check_7456336c1af2_38 x :=
  basis_iff check_7456336c1af2_38 x
example : tests check_7456336c1af2_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十三条（节选）　对仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_7456336c1af2_53 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_7456336c1af2_53 (x : Request) :
    basis check_7456336c1af2_53 x = .allowed ↔ established check_7456336c1af2_53 x :=
  basis_iff check_7456336c1af2_53 x
example : tests check_7456336c1af2_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第十六条（节选）　公民、法人和其他组织可以将其拥有的非物质文化遗产项目向所在地文化主管部门提出列入非物质文化遗产代表性项目名录的申请。
主体许可行为
-/
def check_3790a84de09f_16 : Rule := ⟨.may, none, some "公民、法人和其他组织", "将其拥有的非物质文化遗产项目向所在地文化主管部门提出列入非物质文化遗产代表性项目名录的申请"⟩
theorem rule_3790a84de09f_16 (x : Request) :
    basis check_3790a84de09f_16 x = .allowed ↔ established check_3790a84de09f_16 x :=
  basis_iff check_3790a84de09f_16 x
example : tests check_3790a84de09f_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第三十四条（节选）　任何单位和个人有权监督和举报非税收入管理中的违法行为。
主体权利行使
-/
def check_77baf3d05e85_34 : Rule := ⟨.right, none, some "任何单位和个人", "监督和举报非税收入管理中的违法行为"⟩
theorem rule_77baf3d05e85_34 (x : Request) :
    basis check_77baf3d05e85_34 x = .entitled ↔ established check_77baf3d05e85_34 x :=
  basis_iff check_77baf3d05e85_34 x
example : tests check_77baf3d05e85_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第二十八条（节选）　当事人可以共同就调解协议向有管辖权的人民法院申请司法确认。
主体许可行为
-/
def check_bfddedf5b047_28 : Rule := ⟨.may, none, some "当事人", "共同就调解协议向有管辖权的人民法院申请司法确认"⟩
theorem rule_bfddedf5b047_28 (x : Request) :
    basis check_bfddedf5b047_28 x = .allowed ↔ established check_bfddedf5b047_28 x :=
  basis_iff check_bfddedf5b047_28 x
example : tests check_bfddedf5b047_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十一条（节选）　公民、法人或者其他组织认为行政机关行政行为侵犯其合法权益的，可以依法向行政复议机关申请行政复议。
条件许可行为
-/
def check_bfddedf5b047_31 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政机关行政行为侵犯其合法权益的", none, "依法向行政复议机关申请行政复议"⟩
theorem rule_bfddedf5b047_31 (x : Request) :
    basis check_bfddedf5b047_31 x = .allowed ↔ established check_bfddedf5b047_31 x :=
  basis_iff check_bfddedf5b047_31 x
example : tests check_bfddedf5b047_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十八条（节选）　食品安全监督管理部门可以按照规定对食用农产品、餐饮食品、现制现售食品、散装食品等进行快速检测。
主体许可行为
-/
def check_62d68ff1a1b0_58 : Rule := ⟨.may, none, some "食品安全监督管理部门", "按照规定对食用农产品、餐饮食品、现制现售食品、散装食品等进行快速检测"⟩
theorem rule_62d68ff1a1b0_58 (x : Request) :
    basis check_62d68ff1a1b0_58 x = .allowed ↔ established check_62d68ff1a1b0_58 x :=
  basis_iff check_62d68ff1a1b0_58 x
example : tests check_62d68ff1a1b0_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第七条（节选）　任何组织和个人有权举报食品小作坊和食品摊贩生产经营活动中的违法行为。
主体权利行使
-/
def check_2a254412145f_7 : Rule := ⟨.right, none, some "任何组织和个人", "举报食品小作坊和食品摊贩生产经营活动中的违法行为"⟩
theorem rule_2a254412145f_7 (x : Request) :
    basis check_2a254412145f_7 x = .entitled ↔ established check_2a254412145f_7 x :=
  basis_iff check_2a254412145f_7 x
example : tests check_2a254412145f_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十六条（节选）　省高速公路管理机构可以在高速公路出入口、称重站、服务区对过往载货车辆进行超限运输检查。
主体许可行为
-/
def check_c88e4faede7c_26 : Rule := ⟨.may, none, some "省高速公路管理机构", "在高速公路出入口、称重站、服务区对过往载货车辆进行超限运输检查"⟩
theorem rule_c88e4faede7c_26 (x : Request) :
    basis check_c88e4faede7c_26 x = .allowed ↔ established check_c88e4faede7c_26 x :=
  basis_iff check_c88e4faede7c_26 x
example : tests check_c88e4faede7c_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二十二条（节选）　企业、高等院校、研究开发机构、风险投资机构可以在示范区内共建产业技术创新战略联盟、知识产权联盟等创新合作组织。
主体许可行为
-/
def check_b469cd6bb122_22 : Rule := ⟨.may, none, some "企业、高等院校、研究开发机构、风险投资机构", "在示范区内共建产业技术创新战略联盟、知识产权联盟等创新合作组织"⟩
theorem rule_b469cd6bb122_22 (x : Request) :
    basis check_b469cd6bb122_22 x = .allowed ↔ established check_b469cd6bb122_22 x :=
  basis_iff check_b469cd6bb122_22 x
example : tests check_b469cd6bb122_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二十三条（节选）　高等院校、研究开发机构可以自主处置科技成果。
主体许可行为
-/
def check_b469cd6bb122_23 : Rule := ⟨.may, none, some "高等院校、研究开发机构", "自主处置科技成果"⟩
theorem rule_b469cd6bb122_23 (x : Request) :
    basis check_b469cd6bb122_23 x = .allowed ↔ established check_b469cd6bb122_23 x :=
  basis_iff check_b469cd6bb122_23 x
example : tests check_b469cd6bb122_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十八条（节选）　示范区内的高等院校、研究开发机构可以自主公开招聘高层次人才和具有创新实践成果的科研人员。
主体许可行为
-/
def check_b469cd6bb122_38 : Rule := ⟨.may, none, some "示范区内的高等院校、研究开发机构", "自主公开招聘高层次人才和具有创新实践成果的科研人员"⟩
theorem rule_b469cd6bb122_38 (x : Request) :
    basis check_b469cd6bb122_38 x = .allowed ↔ established check_b469cd6bb122_38 x :=
  basis_iff check_b469cd6bb122_38 x
example : tests check_b469cd6bb122_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第六十二条（节选）　对因改革创新、先行先试出现失误错误的，可以按照国家和省有关规定从轻、减轻处理或者免除责任。
条件许可行为
-/
def check_b469cd6bb122_62 : Rule := ⟨.may, some "对因改革创新、先行先试出现失误错误的", none, "按照国家和省有关规定从轻、减轻处理或者免除责任"⟩
theorem rule_b469cd6bb122_62 (x : Request) :
    basis check_b469cd6bb122_62 x = .allowed ↔ established check_b469cd6bb122_62 x :=
  basis_iff check_b469cd6bb122_62 x
example : tests check_b469cd6bb122_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
