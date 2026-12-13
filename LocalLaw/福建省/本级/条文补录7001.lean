import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十七条（节选）　需要两个以上单位会同办理的，交办时应当确定主办单位和协办单位。
条件与规范方向核对
-/
def check_99fcf72dac5d_17 : Rule :=
  ⟨"需要两个以上单位会同办理", .condition, "交办时", .duty, "确定主办单位和协办单位"⟩
theorem rule_99fcf72dac5d_17 (e : Evidence) :
    (review check_99fcf72dac5d_17 e = .missing ∨ review check_99fcf72dac5d_17 e = .prohibited) ↔
    conflict check_99fcf72dac5d_17 e := conflict_iff check_99fcf72dac5d_17 e
example : tests check_99fcf72dac5d_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第十九条（节选）　主席团常务主席召集会议讨论重大的专门性问题时，有关机关和部门负责人应当列席会议，汇报情况，回答询问。
事项发生阶段核对
-/
def check_5c39907991c8_19 : Rule :=
  ⟨"主席团常务主席召集会议讨论重大的专门性问题", .during, "有关机关和部门负责人", .duty, "列席会议，汇报情况，回答询问"⟩
theorem rule_5c39907991c8_19 (e : Evidence) :
    (review check_5c39907991c8_19 e = .missing ∨ review check_5c39907991c8_19 e = .prohibited) ↔
    conflict check_5c39907991c8_19 e := conflict_iff check_5c39907991c8_19 e
example : tests check_5c39907991c8_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十四条（节选）　各代表团对议案和报告进行审议时，有关机关和部门负责人应当到会，听取意见，回答代表提出的询问。
事项发生阶段核对
-/
def check_5c39907991c8_54 : Rule :=
  ⟨"各代表团对议案和报告进行审议", .during, "有关机关和部门负责人", .duty, "到会，听取意见，回答代表提出的询问"⟩
theorem rule_5c39907991c8_54 (e : Evidence) :
    (review check_5c39907991c8_54 e = .missing ∨ review check_5c39907991c8_54 e = .prohibited) ↔
    conflict check_5c39907991c8_54 e := conflict_iff check_5c39907991c8_54 e
example : tests check_5c39907991c8_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十四条（节选）　华侨捐赠人民币的，受赠人应当按照用途在所在地银行开立专户；
条件与规范方向核对
-/
def check_6549541c9c36_14 : Rule :=
  ⟨"华侨捐赠人民币", .condition, "受赠人", .duty, "按照用途在所在地银行开立专户"⟩
theorem rule_6549541c9c36_14 (e : Evidence) :
    (review check_6549541c9c36_14 e = .missing ∨ review check_6549541c9c36_14 e = .prohibited) ↔
    conflict check_6549541c9c36_14 e := conflict_iff check_6549541c9c36_14 e
example : tests check_6549541c9c36_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十四条（节选）　因特殊情况不能避开的，应当实施原址保护。
条件与规范方向核对
-/
def check_87beb5c038b7_44 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "实施原址保护"⟩
theorem rule_87beb5c038b7_44 (e : Evidence) :
    (review check_87beb5c038b7_44 e = .missing ∨ review check_87beb5c038b7_44 e = .prohibited) ↔
    conflict check_87beb5c038b7_44 e := conflict_iff check_87beb5c038b7_44 e
example : tests check_87beb5c038b7_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第九条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_9dceb38df6b9_9 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_9dceb38df6b9_9 (e : Evidence) :
    (review check_9dceb38df6b9_9 e = .missing ∨ review check_9dceb38df6b9_9 e = .prohibited) ↔
    conflict check_9dceb38df6b9_9 e := conflict_iff check_9dceb38df6b9_9 e
example : tests check_9dceb38df6b9_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十一条（节选）　已满二十年，原农民集体未书面提出归还要求的，其土地应当确定为现使用者集体所有。
条件与规范方向核对
-/
def check_e799d3fb3980_11 : Rule :=
  ⟨"已满二十年，原农民集体未书面提出归还要求", .condition, "其土地", .duty, "确定为现使用者集体所有"⟩
theorem rule_e799d3fb3980_11 (e : Evidence) :
    (review check_e799d3fb3980_11 e = .missing ∨ review check_e799d3fb3980_11 e = .prohibited) ↔
    conflict check_e799d3fb3980_11 e := conflict_iff check_e799d3fb3980_11 e
example : tests check_e799d3fb3980_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十九条（节选）　农用地土壤环境质量发生明显变化时，其类别划分应当适时更新。
事项发生阶段核对
-/
def check_6460a94dc013_29 : Rule :=
  ⟨"农用地土壤环境质量发生明显变化", .during, "其类别划分", .duty, "适时更新"⟩
theorem rule_6460a94dc013_29 (e : Evidence) :
    (review check_6460a94dc013_29 e = .missing ∨ review check_6460a94dc013_29 e = .prohibited) ↔
    conflict check_6460a94dc013_29 e := conflict_iff check_6460a94dc013_29 e
example : tests check_6460a94dc013_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第四十七条（节选）　地方金融监管部门对地方金融组织处二十万元以上罚款，当事人要求听证的，应当组织听证。
条件与规范方向核对
-/
def check_1559be5bd051_47 : Rule :=
  ⟨"地方金融监管部门对地方金融组织处二十万元以上罚款，当事人要求听证", .condition, "", .duty, "组织听证"⟩
theorem rule_1559be5bd051_47 (e : Evidence) :
    (review check_1559be5bd051_47 e = .missing ∨ review check_1559be5bd051_47 e = .prohibited) ↔
    conflict check_1559be5bd051_47 e := conflict_iff check_1559be5bd051_47 e
example : tests check_1559be5bd051_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十九条（节选）　造成损失的，由城建监察大队负责赔偿，赔偿损失后，应当责令有故意或者重大过失的城建监察人员承担部分或全部赔偿费用。
事项发生阶段核对
-/
def check_f3cf5c86687a_19 : Rule :=
  ⟨"造成损失的，由城建监察大队负责赔偿，赔偿损失", .after, "", .duty, "责令有故意或者重大过失的城建监察人员承担部分或全部赔偿费用"⟩
theorem rule_f3cf5c86687a_19 (e : Evidence) :
    (review check_f3cf5c86687a_19 e = .missing ∨ review check_f3cf5c86687a_19 e = .prohibited) ↔
    conflict check_f3cf5c86687a_19 e := conflict_iff check_f3cf5c86687a_19 e
example : tests check_f3cf5c86687a_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十五条（节选）　债务人在法定期限内不提出异议又不履行支付令的，债权人可以向人民法院申请执行。
条件与规范方向核对
-/
def check_9f21feb486e4_45 : Rule :=
  ⟨"债务人在法定期限内不提出异议又不履行支付令", .condition, "债权人", .option, "向人民法院申请执行"⟩
theorem rule_9f21feb486e4_45 (e : Evidence) :
    (review check_9f21feb486e4_45 e = .missing ∨ review check_9f21feb486e4_45 e = .prohibited) ↔
    conflict check_9f21feb486e4_45 e := conflict_iff check_9f21feb486e4_45 e
example : tests check_9f21feb486e4_45 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第六条（节选）　台湾同胞投资者委托他人作为其投资代理人时，代理人应当持有经公证机关证明的授权委托书。
事项发生阶段核对
-/
def check_c72ec35c080a_6 : Rule :=
  ⟨"台湾同胞投资者委托他人作为其投资代理人", .during, "代理人", .duty, "持有经公证机关证明的授权委托书"⟩
theorem rule_c72ec35c080a_6 (e : Evidence) :
    (review check_c72ec35c080a_6 e = .missing ∨ review check_c72ec35c080a_6 e = .prohibited) ↔
    conflict check_c72ec35c080a_6 e := conflict_iff check_c72ec35c080a_6 e
example : tests check_c72ec35c080a_6 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十七条（节选）　违反本办法第四十一条、第四十二条、第四十三条、第四十四条规定，造成渔业资源损失的，应当依法给予赔偿。
条件与规范方向核对
-/
def check_8324ad2d5752_57 : Rule :=
  ⟨"违反本办法第四十一条、第四十二条、第四十三条、第四十四条规定，造成渔业资源损失", .condition, "", .duty, "依法给予赔偿"⟩
theorem rule_8324ad2d5752_57 (e : Evidence) :
    (review check_8324ad2d5752_57 e = .missing ∨ review check_8324ad2d5752_57 e = .prohibited) ↔
    conflict check_8324ad2d5752_57 e := conflict_iff check_8324ad2d5752_57 e
example : tests check_8324ad2d5752_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第二十九条（节选）　因故意或者重大过失，造成用人单位直接经济损失的，应当依法承担相应的法律责任。
条件与规范方向核对
-/
def check_65c6174df4a3_29 : Rule :=
  ⟨"因故意或者重大过失，造成用人单位直接经济损失", .condition, "", .duty, "依法承担相应的法律责任"⟩
theorem rule_65c6174df4a3_29 (e : Evidence) :
    (review check_65c6174df4a3_29 e = .missing ∨ review check_65c6174df4a3_29 e = .prohibited) ↔
    conflict check_65c6174df4a3_29 e := conflict_iff check_65c6174df4a3_29 e
example : tests check_65c6174df4a3_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十四条（节选）　自建房申请加层或者实施涉及建筑主体和承重结构变动的装修的，建房人应当依法办理规划许可或者施工许可手续，委托有资质的单位进行设计和施工，竣工验收后方可交付使用。
条件与规范方向核对
-/
def check_acc8978a5a84_54 : Rule :=
  ⟨"自建房申请加层或者实施涉及建筑主体和承重结构变动的装修", .condition, "建房人", .duty, "依法办理规划许可或者施工许可手续，委托有资质的单位进行设计和施工，竣工验收后方可交付使用"⟩
theorem rule_acc8978a5a84_54 (e : Evidence) :
    (review check_acc8978a5a84_54 e = .missing ∨ review check_acc8978a5a84_54 e = .prohibited) ↔
    conflict check_acc8978a5a84_54 e := conflict_iff check_acc8978a5a84_54 e
example : tests check_acc8978a5a84_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十六条（节选）　自建房用于人员密集型经营活动的，应当取得与经营业态要求和房屋现状相符的整栋建筑的房屋安全鉴定合格证明，经营场所符合消防技术标准。
条件与规范方向核对
-/
def check_acc8978a5a84_56 : Rule :=
  ⟨"自建房用于人员密集型经营活动", .condition, "", .duty, "取得与经营业态要求和房屋现状相符的整栋建筑的房屋安全鉴定合格证明，经营场所符合消防技术标准"⟩
theorem rule_acc8978a5a84_56 (e : Evidence) :
    (review check_acc8978a5a84_56 e = .missing ∨ review check_acc8978a5a84_56 e = .prohibited) ↔
    conflict check_acc8978a5a84_56 e := conflict_iff check_acc8978a5a84_56 e
example : tests check_acc8978a5a84_56 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第七十三条（节选）　本条例第三十三条、第三十四条、第三十五条、第三十六条、第五十二条规定的经营者，难以判明消费者是否是未成年人的，应当要求其出示身份证件。
条件与规范方向核对
-/
def check_db4030f7699c_73 : Rule :=
  ⟨"本条例第三十三条、第三十四条、第三十五条、第三十六条、第五十二条规定的经营者，难以判明消费者是否是未成年人", .condition, "", .duty, "要求其出示身份证件"⟩
theorem rule_db4030f7699c_73 (e : Evidence) :
    (review check_db4030f7699c_73 e = .missing ∨ review check_db4030f7699c_73 e = .prohibited) ↔
    conflict check_db4030f7699c_73 e := conflict_iff check_db4030f7699c_73 e
example : tests check_db4030f7699c_73 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第四条（节选）　两个以上自然村联合设立村民委员会的，其成员分布应当照顾村落状况，合理分配名额。
条件与规范方向核对
-/
def check_ef70b5ebcc81_4 : Rule :=
  ⟨"两个以上自然村联合设立村民委员会", .condition, "其成员分布", .duty, "照顾村落状况，合理分配名额"⟩
theorem rule_ef70b5ebcc81_4 (e : Evidence) :
    (review check_ef70b5ebcc81_4 e = .missing ∨ review check_ef70b5ebcc81_4 e = .prohibited) ↔
    conflict check_ef70b5ebcc81_4 e := conflict_iff check_ef70b5ebcc81_4 e
example : tests check_ef70b5ebcc81_4 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第七条（节选）　会计年度结束后，村集体应当在次年的二月底前将财务计划执行情况向村民会议或者村民代表会议报告。
事项发生阶段核对
-/
def check_a4e5b9f52cc8_7 : Rule :=
  ⟨"会计年度结束", .after, "村集体", .duty, "在次年的二月底前将财务计划执行情况向村民会议或者村民代表会议报告"⟩
theorem rule_a4e5b9f52cc8_7 (e : Evidence) :
    (review check_a4e5b9f52cc8_7 e = .missing ∨ review check_a4e5b9f52cc8_7 e = .prohibited) ↔
    conflict check_a4e5b9f52cc8_7 e := conflict_iff check_a4e5b9f52cc8_7 e
example : tests check_a4e5b9f52cc8_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第七条（节选）　向国家捐赠有保存价值档案的，当地人民政府或者接受捐赠的档案馆应当予以表彰或者奖励。
条件与规范方向核对
-/
def check_e1e500a7f7be_7 : Rule :=
  ⟨"向国家捐赠有保存价值档案", .condition, "当地人民政府或者接受捐赠的档案馆", .duty, "予以表彰或者奖励"⟩
theorem rule_e1e500a7f7be_7 (e : Evidence) :
    (review check_e1e500a7f7be_7 e = .missing ∨ review check_e1e500a7f7be_7 e = .prohibited) ↔
    conflict check_e1e500a7f7be_7 e := conflict_iff check_e1e500a7f7be_7 e
example : tests check_e1e500a7f7be_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十五条（节选）　河道管理范围内的沙洲，尚未开发的，不得开发；
条件与规范方向核对
-/
def check_798fa7fb70fa_25 : Rule :=
  ⟨"河道管理范围内的沙洲，尚未开发", .condition, "", .ban, "开发"⟩
theorem rule_798fa7fb70fa_25 (e : Evidence) :
    (review check_798fa7fb70fa_25 e = .missing ∨ review check_798fa7fb70fa_25 e = .prohibited) ↔
    conflict check_798fa7fb70fa_25 e := conflict_iff check_798fa7fb70fa_25 e
example : tests check_798fa7fb70fa_25 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第二十八条（节选）　个人或者单个家庭自用电梯改作公共使用，安装过程未经特种设备检验机构监督检验的，应当补充进行监督检验，合格后方可办理使用登记并投入使用。
条件与规范方向核对
-/
def check_28cf3d04b0e9_28 : Rule :=
  ⟨"个人或者单个家庭自用电梯改作公共使用，安装过程未经特种设备检验机构监督检验", .condition, "", .duty, "补充进行监督检验，合格后方可办理使用登记并投入使用"⟩
theorem rule_28cf3d04b0e9_28 (e : Evidence) :
    (review check_28cf3d04b0e9_28 e = .missing ∨ review check_28cf3d04b0e9_28 e = .prohibited) ↔
    conflict check_28cf3d04b0e9_28 e := conflict_iff check_28cf3d04b0e9_28 e
example : tests check_28cf3d04b0e9_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十七条（节选）　有独立生活能力的成年子女或者其他亲属违背老年人意愿，要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_852b3b54a213_17 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属违背老年人意愿，要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_852b3b54a213_17 (e : Evidence) :
    (review check_852b3b54a213_17 e = .missing ∨ review check_852b3b54a213_17 e = .prohibited) ↔
    conflict check_852b3b54a213_17 e := conflict_iff check_852b3b54a213_17 e
example : tests check_852b3b54a213_17 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十条（节选）　新建拦河闸坝、水电站的，应当采取措施避免破坏内河航道，影响航道的功能，确保河流的畅通。
条件与规范方向核对
-/
def check_8279be21f511_20 : Rule :=
  ⟨"新建拦河闸坝、水电站", .condition, "", .duty, "采取措施避免破坏内河航道，影响航道的功能，确保河流的畅通"⟩
theorem rule_8279be21f511_20 (e : Evidence) :
    (review check_8279be21f511_20 e = .missing ∨ review check_8279be21f511_20 e = .prohibited) ↔
    conflict check_8279be21f511_20 e := conflict_iff check_8279be21f511_20 e
example : tests check_8279be21f511_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十一条（节选）　入场食用农产品销售者无法提供食用农产品的产地证明或者购货凭证、合格证明文件的，食用农产品集中交易市场开办者应当进行抽样检验或者采用快速检测方法筛查。
条件与规范方向核对
-/
def check_13c31f72871c_41 : Rule :=
  ⟨"入场食用农产品销售者无法提供食用农产品的产地证明或者购货凭证、合格证明文件", .condition, "食用农产品集中交易市场开办者", .duty, "进行抽样检验或者采用快速检测方法筛查"⟩
theorem rule_13c31f72871c_41 (e : Evidence) :
    (review check_13c31f72871c_41 e = .missing ∨ review check_13c31f72871c_41 e = .prohibited) ↔
    conflict check_13c31f72871c_41 e := conflict_iff check_13c31f72871c_41 e
example : tests check_13c31f72871c_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
