import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十八条（节选）　常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_f9df89fcc933_68 : Rule := ⟨.right, none, some "常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_f9df89fcc933_68 (x : Request) :
    basis check_f9df89fcc933_68 x = .entitled ↔ established check_f9df89fcc933_68 x :=
  basis_iff check_f9df89fcc933_68 x
example : tests check_f9df89fcc933_68 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第七十条（节选）　有关的专门委员会和常务委员会工作机构可以组织对地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f9df89fcc933_70 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会工作机构", "组织对地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_f9df89fcc933_70 (x : Request) :
    basis check_f9df89fcc933_70 x = .allowed ↔ established check_f9df89fcc933_70 x :=
  basis_iff check_f9df89fcc933_70 x
example : tests check_f9df89fcc933_70 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十八条（节选）　市人民代表大会常务委员会可以责成市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构对决议、决定的执行情况或者审议意见的处理情况进行跟踪检查并报告检查结果。
主体许可行为
-/
def check_b0c5f2f61d67_18 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "责成市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构对决议、决定的执行情况或者审议意见的处理情况进行跟踪检查并报告检查结果"⟩
theorem rule_b0c5f2f61d67_18 (x : Request) :
    basis check_b0c5f2f61d67_18 x = .allowed ↔ established check_b0c5f2f61d67_18 x :=
  basis_iff check_b0c5f2f61d67_18 x
example : tests check_b0c5f2f61d67_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第二十条（节选）　情节严重的，市人民代表大会常务委员会可以撤销其职务,或者提请市人民代表大会予以罢免。
条件许可行为
-/
def check_b0c5f2f61d67_20 : Rule := ⟨.may, some "情节严重的", some "市人民代表大会常务委员会", "撤销其职务,或者提请市人民代表大会予以罢免"⟩
theorem rule_b0c5f2f61d67_20 (x : Request) :
    basis check_b0c5f2f61d67_20 x = .allowed ↔ established check_b0c5f2f61d67_20 x :=
  basis_iff check_b0c5f2f61d67_20 x
example : tests check_b0c5f2f61d67_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十九条（节选）　国有建设用地的用地单位可以凭国有土地划拨决定书、国有建设用地使用权出让合同有关土地证明文件或者政府投资项目的用地预审意见及相关材料申请办理建设工程规划许可证。
主体许可行为
-/
def check_0935029951d5_19 : Rule := ⟨.may, none, some "国有建设用地的用地单位", "凭国有土地划拨决定书、国有建设用地使用权出让合同有关土地证明文件或者政府投资项目的用地预审意见及相关材料申请办理建设工程规划许可证"⟩
theorem rule_0935029951d5_19 (x : Request) :
    basis check_0935029951d5_19 x = .allowed ↔ established check_0935029951d5_19 x :=
  basis_iff check_0935029951d5_19 x
example : tests check_0935029951d5_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第九条（节选）　职工有权要求所在单位按照规定为其设立住房公积金账户和按时足额缴存住房公积金；
主体权利行使
-/
def check_ed219cc9e0fa_9 : Rule := ⟨.right, none, some "职工", "要求所在单位按照规定为其设立住房公积金账户和按时足额缴存住房公积金"⟩
theorem rule_ed219cc9e0fa_9 (x : Request) :
    basis check_ed219cc9e0fa_9 x = .entitled ↔ established check_ed219cc9e0fa_9 x :=
  basis_iff check_ed219cc9e0fa_9 x
example : tests check_ed219cc9e0fa_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十六条（节选）　市、县（市）区人民政府可以采用多种方式利用存量建设用地、闲置厂房等改造建设中小企业创业基地。
主体许可行为
-/
def check_0463d0d9bf6c_16 : Rule := ⟨.may, none, some "市、县（市）区人民政府", "采用多种方式利用存量建设用地、闲置厂房等改造建设中小企业创业基地"⟩
theorem rule_0463d0d9bf6c_16 (x : Request) :
    basis check_0463d0d9bf6c_16 x = .allowed ↔ established check_0463d0d9bf6c_16 x :=
  basis_iff check_0463d0d9bf6c_16 x
example : tests check_0463d0d9bf6c_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第八条（节选）　在调解行业性、区域性劳动争议时，可以邀请上级工会的人员介入调解。
条件许可行为
-/
def check_64ea01b7d744_8 : Rule := ⟨.may, some "在调解行业性、区域性劳动争议时", none, "邀请上级工会的人员介入调解"⟩
theorem rule_64ea01b7d744_8 (x : Request) :
    basis check_64ea01b7d744_8 x = .allowed ↔ established check_64ea01b7d744_8 x :=
  basis_iff check_64ea01b7d744_8 x
example : tests check_64ea01b7d744_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十二条（节选）　捐资、认养古树名木的单位和个人可以在古树名木保护牌中享有一定期限的署名权。
主体许可行为
-/
def check_9f8125b16bc6_12 : Rule := ⟨.may, none, some "捐资、认养古树名木的单位和个人", "在古树名木保护牌中享有一定期限的署名权"⟩
theorem rule_9f8125b16bc6_12 (x : Request) :
    basis check_9f8125b16bc6_12 x = .allowed ↔ established check_9f8125b16bc6_12 x :=
  basis_iff check_9f8125b16bc6_12 x
example : tests check_9f8125b16bc6_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十九条（节选）　城市居民可以有偿转让公有住房使用权。
主体许可行为
-/
def check_0b7d940cc60a_29 : Rule := ⟨.may, none, some "城市居民", "有偿转让公有住房使用权"⟩
theorem rule_0b7d940cc60a_29 (x : Request) :
    basis check_0b7d940cc60a_29 x = .allowed ↔ established check_0b7d940cc60a_29 x :=
  basis_iff check_0b7d940cc60a_29 x
example : tests check_0b7d940cc60a_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第二十五条（节选）　任何单位和个人有权对城市道路挖掘与修复及施工质量问题进行监督。
主体权利行使
-/
def check_b94fc1686d07_25 : Rule := ⟨.right, none, some "任何单位和个人", "对城市道路挖掘与修复及施工质量问题进行监督"⟩
theorem rule_b94fc1686d07_25 (x : Request) :
    basis check_b94fc1686d07_25 x = .entitled ↔ established check_b94fc1686d07_25 x :=
  basis_iff check_b94fc1686d07_25 x
example : tests check_b94fc1686d07_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第七条（节选）　捐资、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_b6151985deb4_7 : Rule := ⟨.may, none, some "捐资、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_b6151985deb4_7 (x : Request) :
    basis check_b6151985deb4_7 x = .allowed ↔ established check_b6151985deb4_7 x :=
  basis_iff check_b6151985deb4_7 x
example : tests check_b6151985deb4_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十七条（节选）　市、县（市）区人民政府生态环境主管部门可以在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测；
主体许可行为
-/
def check_61235a447140_27 : Rule := ⟨.may, none, some "市、县（市）区人民政府生态环境主管部门", "在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测"⟩
theorem rule_61235a447140_27 (x : Request) :
    basis check_61235a447140_27 x = .allowed ↔ established check_61235a447140_27 x :=
  basis_iff check_61235a447140_27 x
example : tests check_61235a447140_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第三十条（节选）　逾期不支付的，物业服务企业可以依法申请仲裁或者提起诉讼。
条件许可行为
-/
def check_88c5a80c8c16_30 : Rule := ⟨.may, some "逾期不支付的", some "物业服务企业", "依法申请仲裁或者提起诉讼"⟩
theorem rule_88c5a80c8c16_30 (x : Request) :
    basis check_88c5a80c8c16_30 x = .allowed ↔ established check_88c5a80c8c16_30 x :=
  basis_iff check_88c5a80c8c16_30 x
example : tests check_88c5a80c8c16_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十条（节选）　治理恢复责任人为矿山所在地县级人民政府的，可以给予适当的补助。
条件许可行为
-/
def check_cab53316512f_20 : Rule := ⟨.may, some "治理恢复责任人为矿山所在地县级人民政府的", none, "给予适当的补助"⟩
theorem rule_cab53316512f_20 (x : Request) :
    basis check_cab53316512f_20 x = .allowed ↔ established check_cab53316512f_20 x :=
  basis_iff check_cab53316512f_20 x
example : tests check_cab53316512f_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十五条（节选）　高新区的企业和其他市场主体认为自己的合法权益受到行政机关及其工作人员侵害的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6d29969ce931_25 : Rule := ⟨.may, some "高新区的企业和其他市场主体认为自己的合法权益受到行政机关及其工作人员侵害的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6d29969ce931_25 (x : Request) :
    basis check_6d29969ce931_25 x = .allowed ↔ established check_6d29969ce931_25 x :=
  basis_iff check_6d29969ce931_25 x
example : tests check_6d29969ce931_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
