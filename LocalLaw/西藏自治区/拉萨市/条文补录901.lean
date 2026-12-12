import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第十条（节选）　任何单位和个人有权劝阻和举报危害水系安全、破坏水系附属设施和生态环境的行为。
主体权利行使
-/
def check_235a1e614333_10 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻和举报危害水系安全、破坏水系附属设施和生态环境的行为"⟩
theorem rule_235a1e614333_10 (x : Request) :
    basis check_235a1e614333_10 x = .entitled ↔ established check_235a1e614333_10 x :=
  basis_iff check_235a1e614333_10 x
example : tests check_235a1e614333_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十八条（节选）　市人民代表大会常务委员会可以委托各县（区）人民代表大会常务委员会对市级人民代表大会代表进行培训。
主体许可行为
-/
def check_fc288d91b5cd_58 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "委托各县（区）人民代表大会常务委员会对市级人民代表大会代表进行培训"⟩
theorem rule_fc288d91b5cd_58 (x : Request) :
    basis check_fc288d91b5cd_58 x = .allowed ↔ established check_fc288d91b5cd_58 x :=
  basis_iff check_fc288d91b5cd_58 x
example : tests check_fc288d91b5cd_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三十条（节选）　在市人民代表大会闭会期间，市人大常委会可以决定撤销市人民政府个别副市长、市人大专委会个别副主任委员和部分委员的职务。
条件许可行为
-/
def check_bf5276af94bf_30 : Rule := ⟨.may, some "在市人民代表大会闭会期间", some "市人大常委会", "决定撤销市人民政府个别副市长、市人大专委会个别副主任委员和部分委员的职务"⟩
theorem rule_bf5276af94bf_30 (x : Request) :
    basis check_bf5276af94bf_30 x = .allowed ↔ established check_bf5276af94bf_30 x :=
  basis_iff check_bf5276af94bf_30 x
example : tests check_bf5276af94bf_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十九条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_53f650789672_19 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_53f650789672_19 (x : Request) :
    basis check_53f650789672_19 x = .allowed ↔ established check_53f650789672_19 x :=
  basis_iff check_53f650789672_19 x
example : tests check_53f650789672_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十八条（节选）　调查委员会可以聘请有关人员参加调查工作。
主体许可行为
-/
def check_ebd26707a46a_48 : Rule := ⟨.may, none, some "调查委员会", "聘请有关人员参加调查工作"⟩
theorem rule_ebd26707a46a_48 (x : Request) :
    basis check_ebd26707a46a_48 x = .allowed ↔ established check_ebd26707a46a_48 x :=
  basis_iff check_ebd26707a46a_48 x
example : tests check_ebd26707a46a_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十三条（节选）　单位和个人可以到犬只收容场所认养犬只。
主体许可行为
-/
def check_d62ee5de5ed7_33 : Rule := ⟨.may, none, some "单位和个人", "到犬只收容场所认养犬只"⟩
theorem rule_d62ee5de5ed7_33 (x : Request) :
    basis check_d62ee5de5ed7_33 x = .allowed ↔ established check_d62ee5de5ed7_33 x :=
  basis_iff check_d62ee5de5ed7_33 x
example : tests check_d62ee5de5ed7_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第十七条（节选）　县自然资源行政主管部门和镇人民政府可以组织编制重要地块的修建性详细规划；
主体许可行为
-/
def check_e7117aa80d4e_17 : Rule := ⟨.may, none, some "县自然资源行政主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_e7117aa80d4e_17 (x : Request) :
    basis check_e7117aa80d4e_17 x = .allowed ↔ established check_e7117aa80d4e_17 x :=
  basis_iff check_e7117aa80d4e_17 x
example : tests check_e7117aa80d4e_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十四条（节选）　集会、游行、示威的负责人在提出申请后接到主管机关通知前，可以撤回申请；
条件许可行为
-/
def check_4ea976024e74_14 : Rule := ⟨.may, some "集会、游行、示威的负责人在提出申请后接到主管机关通知前", none, "撤回申请"⟩
theorem rule_4ea976024e74_14 (x : Request) :
    basis check_4ea976024e74_14 x = .allowed ↔ established check_4ea976024e74_14 x :=
  basis_iff check_4ea976024e74_14 x
example : tests check_4ea976024e74_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第九条（节选）　任何单位和个人有权对建筑垃圾违法行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_d62f32ccbf35_9 : Rule := ⟨.right, none, some "任何单位和个人", "对建筑垃圾违法行为进行劝阻、投诉和举报"⟩
theorem rule_d62f32ccbf35_9 (x : Request) :
    basis check_d62f32ccbf35_9 x = .entitled ↔ established check_d62f32ccbf35_9 x :=
  basis_iff check_d62f32ccbf35_9 x
example : tests check_d62f32ccbf35_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十二条（节选）　因不可抗力等不能按期建设的，可以申请延期建设。
条件许可行为
-/
def check_b75d8a82e50c_22 : Rule := ⟨.may, some "因不可抗力等不能按期建设的", none, "申请延期建设"⟩
theorem rule_b75d8a82e50c_22 (x : Request) :
    basis check_b75d8a82e50c_22 x = .allowed ↔ established check_b75d8a82e50c_22 x :=
  basis_iff check_b75d8a82e50c_22 x
example : tests check_b75d8a82e50c_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十四条（节选）　超过三个月不缴纳水费和滞纳金的，水利工程管理单位有权限制供水直至停止供水。
条件权利行使
-/
def check_f6f1d07f3e52_34 : Rule := ⟨.right, some "超过三个月不缴纳水费和滞纳金的", some "水利工程管理单位", "限制供水直至停止供水"⟩
theorem rule_f6f1d07f3e52_34 (x : Request) :
    basis check_f6f1d07f3e52_34 x = .entitled ↔ established check_f6f1d07f3e52_34 x :=
  basis_iff check_f6f1d07f3e52_34 x
example : tests check_f6f1d07f3e52_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十八条（节选）　建设单位未及时书面申请的，业主可以向街道办事处、乡镇人民政府提出设立业主大会的书面要求。
条件许可行为
-/
def check_6ce3c5d2fad8_18 : Rule := ⟨.may, some "建设单位未及时书面申请的", some "业主", "向街道办事处、乡镇人民政府提出设立业主大会的书面要求"⟩
theorem rule_6ce3c5d2fad8_18 (x : Request) :
    basis check_6ce3c5d2fad8_18 x = .allowed ↔ established check_6ce3c5d2fad8_18 x :=
  basis_iff check_6ce3c5d2fad8_18 x
example : tests check_6ce3c5d2fad8_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十四条（节选）　在满足业主需要后，建设单位可以按月将车位、车库出租给物业服务区域外的单位和个人。
条件许可行为
-/
def check_6ce3c5d2fad8_64 : Rule := ⟨.may, some "在满足业主需要后", some "建设单位", "按月将车位、车库出租给物业服务区域外的单位和个人"⟩
theorem rule_6ce3c5d2fad8_64 (x : Request) :
    basis check_6ce3c5d2fad8_64 x = .allowed ↔ established check_6ce3c5d2fad8_64 x :=
  basis_iff check_6ce3c5d2fad8_64 x
example : tests check_6ce3c5d2fad8_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十八条（节选）　业主委员会或物业服务人可以采取招投标方式确定物业服务区域内电梯的维保单位。
主体许可行为
-/
def check_6ce3c5d2fad8_68 : Rule := ⟨.may, none, some "业主委员会或物业服务人", "采取招投标方式确定物业服务区域内电梯的维保单位"⟩
theorem rule_6ce3c5d2fad8_68 (x : Request) :
    basis check_6ce3c5d2fad8_68 x = .allowed ↔ established check_6ce3c5d2fad8_68 x :=
  basis_iff check_6ce3c5d2fad8_68 x
example : tests check_6ce3c5d2fad8_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第七条（节选）　投资、捐资、认建、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_e4e2300e5ea0_7 : Rule := ⟨.may, none, some "投资、捐资、认建、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_e4e2300e5ea0_7 (x : Request) :
    basis check_e4e2300e5ea0_7 x = .allowed ↔ established check_e4e2300e5ea0_7 x :=
  basis_iff check_e4e2300e5ea0_7 x
example : tests check_e4e2300e5ea0_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第三十九条（节选）　逾期不改的，可以并处所移植树木价值一倍的罚款。
条件许可行为
-/
def check_e4e2300e5ea0_39 : Rule := ⟨.may, some "逾期不改的", none, "并处所移植树木价值一倍的罚款"⟩
theorem rule_e4e2300e5ea0_39 (x : Request) :
    basis check_e4e2300e5ea0_39 x = .allowed ↔ established check_e4e2300e5ea0_39 x :=
  basis_iff check_e4e2300e5ea0_39 x
example : tests check_e4e2300e5ea0_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
