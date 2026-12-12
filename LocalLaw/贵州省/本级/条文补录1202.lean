import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第十九条（节选）　机关、企业事业单位、住宅小区管理单位收发人员对无法转交或者误收的邮件，应当及时通知邮政企业，
及时办理
-/
def check_9f258ebe6e1e_19 : Rule := ⟨.time, "机关、企业事业单位、住宅小区管理单位收发人员对无法转交或者误收的邮件，", "及时", "通知邮政企业"⟩
theorem rule_9f258ebe6e1e_19 (e : Evidence) :
    review check_9f258ebe6e1e_19 e = .complete ↔ fulfilled check_9f258ebe6e1e_19 e :=
  complete_iff check_9f258ebe6e1e_19 e
example : tests check_9f258ebe6e1e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十一条（节选）　电子商务平台经营者发现或者接到举报后得知平台存在非法野生动物交易行为的，应当立即采取删除、屏蔽、断开链接、终止交易和服务等必要措施，
立即办理
-/
def check_e5c89c2fbe26_31 : Rule := ⟨.time, "电子商务平台经营者发现或者接到举报后得知平台存在非法野生动物交易行为的，", "立即", "采取删除、屏蔽、断开链接、终止交易和服务等必要措施"⟩
theorem rule_e5c89c2fbe26_31 (e : Evidence) :
    review check_e5c89c2fbe26_31 e = .complete ↔ fulfilled check_e5c89c2fbe26_31 e :=
  complete_iff check_e5c89c2fbe26_31 e
example : tests check_e5c89c2fbe26_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第十条（节选）　对在长征国家文化公园相关工作中作出突出贡献的组织和个人，县级以上人民政府应当按照国家和省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_19b0f537fac5_10 : Rule := ⟨.basis, "对在长征国家文化公园相关工作中作出突出贡献的组织和个人，县级以上人民政府", "按照国家和省有关规定", "给予表彰、奖励"⟩
theorem rule_19b0f537fac5_10 (e : Evidence) :
    review check_19b0f537fac5_10 e = .complete ↔ fulfilled check_19b0f537fac5_10 e :=
  complete_iff check_19b0f537fac5_10 e
example : tests check_19b0f537fac5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十七条（节选）　地震灾害发生后，地震灾区的县级以上人民政府，应当及时将地震震情和灾情等信息向上一级人民政府和省人民政府防震减灾工作主管部门报告，
及时办理
-/
def check_b1002372d816_27 : Rule := ⟨.time, "地震灾害发生后，地震灾区的县级以上人民政府，", "及时", "将地震震情和灾情等信息向上一级人民政府和省人民政府防震减灾工作主管部门报告"⟩
theorem rule_b1002372d816_27 (e : Evidence) :
    review check_b1002372d816_27 e = .complete ↔ fulfilled check_b1002372d816_27 e :=
  complete_iff check_b1002372d816_27 e
example : tests check_b1002372d816_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十八条（节选）　地震灾害发生后，省人民政府应当及时组织对地震灾害损失进行调查评估，
及时办理
-/
def check_b1002372d816_28 : Rule := ⟨.time, "地震灾害发生后，省人民政府", "及时", "组织对地震灾害损失进行调查评估"⟩
theorem rule_b1002372d816_28 (e : Evidence) :
    review check_b1002372d816_28 e = .complete ↔ fulfilled check_b1002372d816_28 e :=
  complete_iff check_b1002372d816_28 e
example : tests check_b1002372d816_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第十二条（节选）　对濒临消失的非物质文化遗产项目，县级人民政府文化主管部门应当及时予以记录和收集有关实物，
及时办理
-/
def check_7fb59c48724e_12 : Rule := ⟨.time, "对濒临消失的非物质文化遗产项目，县级人民政府文化主管部门", "及时", "予以记录和收集有关实物"⟩
theorem rule_7fb59c48724e_12 (e : Evidence) :
    review check_7fb59c48724e_12 e = .complete ↔ fulfilled check_7fb59c48724e_12 e :=
  complete_iff check_7fb59c48724e_12 e
example : tests check_7fb59c48724e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十一条（节选）　涉及国家秘密或者商业秘密的非物质文化遗产代表性项目，应当按照有关法律、法规的规定进行传播、利用。
依指定依据办理
-/
def check_7fb59c48724e_41 : Rule := ⟨.basis, "涉及国家秘密或者商业秘密的非物质文化遗产代表性项目，", "按照有关法律、法规的规定", "进行传播、利用"⟩
theorem rule_7fb59c48724e_41 (e : Evidence) :
    review check_7fb59c48724e_41 e = .complete ↔ fulfilled check_7fb59c48724e_41 e :=
  complete_iff check_7fb59c48724e_41 e
example : tests check_7fb59c48724e_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第五条（节选）　接到预警信息的省、市州、县（市、区）、乡（镇、街道）、村（居）以及网格员等各级监测报告主体应当及时进行核实、报告，
及时办理
-/
def check_6cdc7d1cd61b_5 : Rule := ⟨.time, "接到预警信息的省、市州、县（市、区）、乡（镇、街道）、村（居）以及网格员等各级监测报告主体", "及时", "进行核实、报告"⟩
theorem rule_6cdc7d1cd61b_5 (e : Evidence) :
    review check_6cdc7d1cd61b_5 e = .complete ↔ fulfilled check_6cdc7d1cd61b_5 e :=
  complete_iff check_6cdc7d1cd61b_5 e
example : tests check_6cdc7d1cd61b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十条（节选）　食品生产加工小作坊应当每年将生产的食品送有资质的食品检验机构检验；
逐年办理
-/
def check_fe71c29d6ed8_40 : Rule := ⟨.period, "食品生产加工小作坊", "每年", "将生产的食品送有资质的食品检验机构检验"⟩
theorem rule_fe71c29d6ed8_40 (e : Evidence) :
    review check_fe71c29d6ed8_40 e = .complete ↔ fulfilled check_fe71c29d6ed8_40 e :=
  complete_iff check_fe71c29d6ed8_40 e
example : tests check_fe71c29d6ed8_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第七十二条（节选）　县级以上人民政府有关部门在日常监督管理中，发现不符合食品安全标准和要求、可能对人体健康造成较大危害的食品，应当及时报告上级部门和同级食品安全委员会。
及时办理
-/
def check_fe71c29d6ed8_72 : Rule := ⟨.time, "县级以上人民政府有关部门在日常监督管理中，发现不符合食品安全标准和要求、可能对人体健康造成较大危害的食品，", "及时", "报告上级部门和同级食品安全委员会"⟩
theorem rule_fe71c29d6ed8_72 (e : Evidence) :
    review check_fe71c29d6ed8_72 e = .complete ↔ fulfilled check_fe71c29d6ed8_72 e :=
  complete_iff check_fe71c29d6ed8_72 e
example : tests check_fe71c29d6ed8_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十条（节选）　本省零售的加碘食盐应当按照国家有关规定实行小包装，
依指定依据办理
-/
def check_573fc46674df_10 : Rule := ⟨.basis, "本省零售的加碘食盐", "按照国家有关规定", "实行小包装"⟩
theorem rule_573fc46674df_10 (e : Evidence) :
    review check_573fc46674df_10 e = .complete ↔ fulfilled check_573fc46674df_10 e :=
  complete_iff check_573fc46674df_10 e
example : tests check_573fc46674df_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第九条（节选）　发现高速公路坍塌、坑槽、隆起等损毁或者有影响交通安全的障碍物的，应当立即设置警示标志，
立即办理
-/
def check_286b61528f3a_9 : Rule := ⟨.time, "发现高速公路坍塌、坑槽、隆起等损毁或者有影响交通安全的障碍物的，", "立即", "设置警示标志"⟩
theorem rule_286b61528f3a_9 (e : Evidence) :
    review check_286b61528f3a_9 e = .complete ↔ fulfilled check_286b61528f3a_9 e :=
  complete_iff check_286b61528f3a_9 e
example : tests check_286b61528f3a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十条（节选）　高速公路经营者应当定期对高速公路及其桥梁、隧道进行检测和评定，
周期办理
-/
def check_286b61528f3a_10 : Rule := ⟨.period, "高速公路经营者", "定期", "对高速公路及其桥梁、隧道进行检测和评定"⟩
theorem rule_286b61528f3a_10 (e : Evidence) :
    review check_286b61528f3a_10 e = .complete ↔ fulfilled check_286b61528f3a_10 e :=
  complete_iff check_286b61528f3a_10 e
example : tests check_286b61528f3a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十八条（节选）　已建高速公路收费道口数量不符合车辆安全、快速通行需要的，高速公路经营者应当及时采取措施增设收费道口，
及时办理
-/
def check_286b61528f3a_18 : Rule := ⟨.time, "已建高速公路收费道口数量不符合车辆安全、快速通行需要的，高速公路经营者", "及时", "采取措施增设收费道口"⟩
theorem rule_286b61528f3a_18 (e : Evidence) :
    review check_286b61528f3a_18 e = .complete ↔ fulfilled check_286b61528f3a_18 e :=
  complete_iff check_286b61528f3a_18 e
example : tests check_286b61528f3a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
