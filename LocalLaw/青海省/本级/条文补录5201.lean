import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十六条（节选）　常务委员会依照法律规定任免地方国家机关工作人员。
单类引用要求核对
-/
def check_07c7abefa00e_16 : Rule :=
  ⟨"常务委员会", "依照法律规定", .laws, none, "任免地方国家机关工作人员"⟩
theorem rule_07c7abefa00e_16 (e : Evidence) :
    review check_07c7abefa00e_16 e = .conforms ↔ aligned check_07c7abefa00e_16 e :=
  aligned_iff check_07c7abefa00e_16 e
example : tests check_07c7abefa00e_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第二十五条（节选）　科技成果转化活动过程中产生的转让所得，以及与转让项目相关的技术咨询、技术服务等收入，按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_ea0b539ec18d_25 : Rule :=
  ⟨"科技成果转化活动过程中产生的转让所得，以及与转让项目相关的技术咨询、技术服务等收入，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_ea0b539ec18d_25 (e : Evidence) :
    review check_ea0b539ec18d_25 e = .conforms ↔ aligned check_ea0b539ec18d_25 e :=
  aligned_iff check_ea0b539ec18d_25 e
example : tests check_ea0b539ec18d_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第八条（节选）　对有显著成绩或者突出贡献的辅警，按照国家和本省有关规定给予表彰奖励。
两类引用要求核对
-/
def check_8259e09b21f0_8 : Rule :=
  ⟨"对有显著成绩或者突出贡献的辅警，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰奖励"⟩
theorem rule_8259e09b21f0_8 (e : Evidence) :
    review check_8259e09b21f0_8 e = .conforms ↔ aligned check_8259e09b21f0_8 e :=
  aligned_iff check_8259e09b21f0_8 e
example : tests check_8259e09b21f0_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三十一条（节选）　法律、法规对农业机械管理、生产、销售、科研、推广、使用等活动中的违法行为已作规定的，依照有关法律、法规的规定处理或者处罚。
两类引用要求核对
-/
def check_1da674b2f354_31 : Rule :=
  ⟨"法律、法规对农业机械管理、生产、销售、科研、推广、使用等活动中的违法行为已作规定的，", "依照有关法律、法规的规定", .laws, (some .regulations), "处理或者处罚"⟩
theorem rule_1da674b2f354_31 (e : Evidence) :
    review check_1da674b2f354_31 e = .conforms ↔ aligned check_1da674b2f354_31 e :=
  aligned_iff check_1da674b2f354_31 e
example : tests check_1da674b2f354_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二十八条（节选）　劳动安全卫生的监督检查，由应急管理、卫生健康部门依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_8f6298c8bfef_28 : Rule :=
  ⟨"劳动安全卫生的监督检查，由应急管理、卫生健康部门", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_8f6298c8bfef_28 (e : Evidence) :
    review check_8f6298c8bfef_28 e = .conforms ↔ aligned check_8f6298c8bfef_28 e :=
  aligned_iff check_8f6298c8bfef_28 e
example : tests check_8f6298c8bfef_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第二十一条（节选）　被征收房屋的价值，应当由经依法备案的房地产价格评估机构按照国家有关规定评估确定。
单类引用要求核对
-/
def check_4379b9a28128_21 : Rule :=
  ⟨"被征收房屋的价值，应当由经依法备案的房地产价格评估机构", "按照国家有关规定", .national, none, "评估确定"⟩
theorem rule_4379b9a28128_21 (e : Evidence) :
    review check_4379b9a28128_21 e = .conforms ↔ aligned check_4379b9a28128_21 e :=
  aligned_iff check_4379b9a28128_21 e
example : tests check_4379b9a28128_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十八条（节选）　经批准收回国有农用地的，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_97e01ac587f5_38 : Rule :=
  ⟨"经批准收回国有农用地的，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_97e01ac587f5_38 (e : Evidence) :
    review check_97e01ac587f5_38 e = .conforms ↔ aligned check_97e01ac587f5_38 e :=
  aligned_iff check_97e01ac587f5_38 e
example : tests check_97e01ac587f5_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十一条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地范围外，利用生态保护红线范围外的沙地、裸土地、石砾地等国有未利用地建设清洁能源、盐湖产业、矿山等不改变土地类型、不改变地表形态、不硬化地面、不建设永久性建（构）筑物的项目，按照国家和省有关规定办理相关手续。
两类引用要求核对
-/
def check_97e01ac587f5_41 : Rule :=
  ⟨"在国土空间规划确定的城市和村庄、集镇建设用地范围外，利用生态保护红线范围外的沙地、裸土地、石砾地等国有未利用地建设清洁能源、盐湖产业、矿山等不改变土地类型、不改变地表形态、不硬化地面、不建设永久性建（构）筑物的项目，", "按照国家和省有关规定", .national, (some .provincial), "办理相关手续"⟩
theorem rule_97e01ac587f5_41 (e : Evidence) :
    review check_97e01ac587f5_41 e = .conforms ↔ aligned check_97e01ac587f5_41 e :=
  aligned_iff check_97e01ac587f5_41 e
example : tests check_97e01ac587f5_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十七条（节选）　集体经营性建设用地的出租、使用权的出让等具体程序和要求，按照国家有关规定执行。
单类引用要求核对
-/
def check_97e01ac587f5_47 : Rule :=
  ⟨"集体经营性建设用地的出租、使用权的出让等具体程序和要求，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_97e01ac587f5_47 (e : Evidence) :
    review check_97e01ac587f5_47 e = .conforms ↔ aligned check_97e01ac587f5_47 e :=
  aligned_iff check_97e01ac587f5_47 e
example : tests check_97e01ac587f5_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十三条（节选）　机动车排放检验机构应当依法通过计量认证，使用经依法检定合格的机动车排放检验设备，按照国家规定对机动车进行排放检验，并应当与省、市（州）人民政府生态环境主管部门联网，实现检验数据的实时共享。
单类引用要求核对
-/
def check_938f4dc14bcd_43 : Rule :=
  ⟨"机动车排放检验机构应当依法通过计量认证，使用经依法检定合格的机动车排放检验设备，", "按照国家规定", .national, none, "对机动车进行排放检验，并应当与省、市（州）人民政府生态环境主管部门联网，实现检验数据的实时共享"⟩
theorem rule_938f4dc14bcd_43 (e : Evidence) :
    review check_938f4dc14bcd_43 e = .conforms ↔ aligned check_938f4dc14bcd_43 e :=
  aligned_iff check_938f4dc14bcd_43 e
example : tests check_938f4dc14bcd_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第九条（节选）　县级以上人民政府有关部门依照有关法律法规的规定，在各自的职责范围内对有关行业、领域的安全生产工作实施监督管理。
两类引用要求核对
-/
def check_4a0c77326696_9 : Rule :=
  ⟨"县级以上人民政府有关部门", "依照有关法律法规的规定", .laws, (some .regulations), "在各自的职责范围内对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_4a0c77326696_9 (e : Evidence) :
    review check_4a0c77326696_9 e = .conforms ↔ aligned check_4a0c77326696_9 e :=
  aligned_iff check_4a0c77326696_9 e
example : tests check_4a0c77326696_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十一条（节选）　超出个人自用、合理数量的宗教类出版物及印刷品进境，或者以其他方式进口宗教类出版物及印刷品，应当按照国家有关规定办理。
单类引用要求核对
-/
def check_f3c20823b84a_51 : Rule :=
  ⟨"超出个人自用、合理数量的宗教类出版物及印刷品进境，或者以其他方式进口宗教类出版物及印刷品，应当", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_f3c20823b84a_51 (e : Evidence) :
    review check_f3c20823b84a_51 e = .conforms ↔ aligned check_f3c20823b84a_51 e :=
  aligned_iff check_f3c20823b84a_51 e
example : tests check_f3c20823b84a_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十九条（节选）　宗教团体、宗教院校、宗教活动场所可以按照国家有关规定接受境内外组织和个人的捐赠，用于与其宗旨相符的活动。
单类引用要求核对
-/
def check_f3c20823b84a_59 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所可以", "按照国家有关规定", .national, none, "接受境内外组织和个人的捐赠，用于与其宗旨相符的活动"⟩
theorem rule_f3c20823b84a_59 (e : Evidence) :
    review check_f3c20823b84a_59 e = .conforms ↔ aligned check_f3c20823b84a_59 e :=
  aligned_iff check_f3c20823b84a_59 e
example : tests check_f3c20823b84a_59 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十九条（节选）　代表资格的终止、代表辞职和罢免代表的程序，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_934efe060df5_59 : Rule :=
  ⟨"代表资格的终止、代表辞职和罢免代表的程序，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_934efe060df5_59 (e : Evidence) :
    review check_934efe060df5_59 e = .conforms ↔ aligned check_934efe060df5_59 e :=
  aligned_iff check_934efe060df5_59 e
example : tests check_934efe060df5_59 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第四十三条（节选）　建设永久性测量标志，需要依法使用土地或者在建筑物上建设永久性测量标志的，按照国家有关规定办理。
单类引用要求核对
-/
def check_21a7bf31c675_43 : Rule :=
  ⟨"建设永久性测量标志，需要依法使用土地或者在建筑物上建设永久性测量标志的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_21a7bf31c675_43 (e : Evidence) :
    review check_21a7bf31c675_43 e = .conforms ↔ aligned check_21a7bf31c675_43 e :=
  aligned_iff check_21a7bf31c675_43 e
example : tests check_21a7bf31c675_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第四十四条（节选）　测量标志有偿使用费的收取和管理按照国家有关规定执行。
单类引用要求核对
-/
def check_21a7bf31c675_44 : Rule :=
  ⟨"测量标志有偿使用费的收取和管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_21a7bf31c675_44 (e : Evidence) :
    review check_21a7bf31c675_44 e = .conforms ↔ aligned check_21a7bf31c675_44 e :=
  aligned_iff check_21a7bf31c675_44 e
example : tests check_21a7bf31c675_44 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十八条（节选）　各级工会组织依据有关法律、法规规定对矿山企业的安全生产和劳动保护工作进行监督，提出解决的建议，参与重大矿山事故的调查和处理。
两类引用要求核对
-/
def check_92ee84967417_28 : Rule :=
  ⟨"各级工会组织", "依据有关法律、法规规定", .laws, (some .regulations), "对矿山企业的安全生产和劳动保护工作进行监督，提出解决的建议，参与重大矿山事故的调查和处理"⟩
theorem rule_92ee84967417_28 (e : Evidence) :
    review check_92ee84967417_28 e = .conforms ↔ aligned check_92ee84967417_28 e :=
  aligned_iff check_92ee84967417_28 e
example : tests check_92ee84967417_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十四条（节选）　对矿山事故中的伤亡人员，由矿山企业或者其他采矿权人按照国家规定给予抚恤或者补偿。
单类引用要求核对
-/
def check_92ee84967417_34 : Rule :=
  ⟨"对矿山事故中的伤亡人员，由矿山企业或者其他采矿权人", "按照国家规定", .national, none, "给予抚恤或者补偿"⟩
theorem rule_92ee84967417_34 (e : Evidence) :
    review check_92ee84967417_34 e = .conforms ↔ aligned check_92ee84967417_34 e :=
  aligned_iff check_92ee84967417_34 e
example : tests check_92ee84967417_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第七条（节选）　河长湖长的设立和调整，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_64ca5f05315d_7 : Rule :=
  ⟨"河长湖长的设立和调整，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_64ca5f05315d_7 (e : Evidence) :
    review check_64ca5f05315d_7 e = .conforms ↔ aligned check_64ca5f05315d_7 e :=
  aligned_iff check_64ca5f05315d_7 e
example : tests check_64ca5f05315d_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十一条（节选）　招标发包的范围、方式、规模和标准，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_37664d9b87a1_11 : Rule :=
  ⟨"招标发包的范围、方式、规模和标准，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_37664d9b87a1_11 (e : Evidence) :
    review check_37664d9b87a1_11 e = .conforms ↔ aligned check_37664d9b87a1_11 e :=
  aligned_iff check_37664d9b87a1_11 e
example : tests check_37664d9b87a1_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十二条（节选）　在运输机场内从事零售、餐饮、航空地面服务等经营性业务，机场管理机构可以按照国家规定有偿转让经营权。
单类引用要求核对
-/
def check_a87929740bc3_32 : Rule :=
  ⟨"在运输机场内从事零售、餐饮、航空地面服务等经营性业务，机场管理机构可以", "按照国家规定", .national, none, "有偿转让经营权"⟩
theorem rule_a87929740bc3_32 (e : Evidence) :
    review check_a87929740bc3_32 e = .conforms ↔ aligned check_a87929740bc3_32 e :=
  aligned_iff check_a87929740bc3_32 e
example : tests check_a87929740bc3_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第二十三条（节选）　符合设立国家公园条件的湿地，按照国家有关规定申请设立国家公园；
单类引用要求核对
-/
def check_5b2da4494e73_23 : Rule :=
  ⟨"符合设立国家公园条件的湿地，", "按照国家有关规定", .national, none, "申请设立国家公园"⟩
theorem rule_5b2da4494e73_23 (e : Evidence) :
    review check_5b2da4494e73_23 e = .conforms ↔ aligned check_5b2da4494e73_23 e :=
  aligned_iff check_5b2da4494e73_23 e
example : tests check_5b2da4494e73_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第四十七条（节选）　依照法律规定实行排污许可管理的企业事业单位和其他生产经营者，应当按照排污许可证的要求排放污染物。
单类引用要求核对
-/
def check_d11045ed66cf_47 : Rule :=
  ⟨"", "依照法律规定", .laws, none, "实行排污许可管理的企业事业单位和其他生产经营者，应当按照排污许可证的要求排放污染物"⟩
theorem rule_d11045ed66cf_47 (e : Evidence) :
    review check_d11045ed66cf_47 e = .conforms ↔ aligned check_d11045ed66cf_47 e :=
  aligned_iff check_d11045ed66cf_47 e
example : tests check_d11045ed66cf_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十八条（节选）　各级科协可以依照国家和本省有关规定兴办科技实体，开展有偿服务，并按规定享受税收方面的优惠。
两类引用要求核对
-/
def check_9bed4676d564_18 : Rule :=
  ⟨"各级科协可以", "依照国家和本省有关规定", .national, (some .provincial), "兴办科技实体，开展有偿服务，并按规定享受税收方面的优惠"⟩
theorem rule_9bed4676d564_18 (e : Evidence) :
    review check_9bed4676d564_18 e = .conforms ↔ aligned check_9bed4676d564_18 e :=
  aligned_iff check_9bed4676d564_18 e
example : tests check_9bed4676d564_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二十二条（节选）　科协的经费收支按照国家规定实行独立核算，并接受政府有关部门的审计、监督。
单类引用要求核对
-/
def check_9bed4676d564_22 : Rule :=
  ⟨"科协的经费收支", "按照国家规定", .national, none, "实行独立核算，并接受政府有关部门的审计、监督"⟩
theorem rule_9bed4676d564_22 (e : Evidence) :
    review check_9bed4676d564_22 e = .conforms ↔ aligned check_9bed4676d564_22 e :=
  aligned_iff check_9bed4676d564_22 e
example : tests check_9bed4676d564_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第三十六条（节选）　社会力量设立的科学技术研究开发机构有权按照国家和省有关规定，平等竞争和参与实施利用财政性资金设立的科学技术项目。
两类引用要求核对
-/
def check_522700cae99f_36 : Rule :=
  ⟨"社会力量设立的科学技术研究开发机构有权", "按照国家和省有关规定", .national, (some .provincial), "平等竞争和参与实施利用财政性资金设立的科学技术项目"⟩
theorem rule_522700cae99f_36 (e : Evidence) :
    review check_522700cae99f_36 e = .conforms ↔ aligned check_522700cae99f_36 e :=
  aligned_iff check_522700cae99f_36 e
example : tests check_522700cae99f_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第七条（节选）　各级人民政府和有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展有突出贡献的老年人，按照国家有关规定给予表彰或者奖励。
单类引用要求核对
-/
def check_c62b7ada4f1a_7 : Rule :=
  ⟨"各级人民政府和有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展有突出贡献的老年人，", "按照国家有关规定", .national, none, "给予表彰或者奖励"⟩
theorem rule_c62b7ada4f1a_7 (e : Evidence) :
    review check_c62b7ada4f1a_7 e = .conforms ↔ aligned check_c62b7ada4f1a_7 e :=
  aligned_iff check_c62b7ada4f1a_7 e
example : tests check_c62b7ada4f1a_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第二十一条（节选）　对符合计划生育家庭特别扶助条件和农村计划生育家庭奖励扶助条件的老年人，按照国家和本省有关规定发放扶助金。
两类引用要求核对
-/
def check_c62b7ada4f1a_21 : Rule :=
  ⟨"对符合计划生育家庭特别扶助条件和农村计划生育家庭奖励扶助条件的老年人，", "按照国家和本省有关规定", .national, (some .provincial), "发放扶助金"⟩
theorem rule_c62b7ada4f1a_21 (e : Evidence) :
    review check_c62b7ada4f1a_21 e = .conforms ↔ aligned check_c62b7ada4f1a_21 e :=
  aligned_iff check_c62b7ada4f1a_21 e
example : tests check_c62b7ada4f1a_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
