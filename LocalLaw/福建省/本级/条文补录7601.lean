import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十二条（节选）　自贸试验区应当加强环境保护工作，
正向行为及其限定核对
-/
def check_8238a70eabf2_52 : Rule :=
  ⟨"自贸试验区", .duty, none, "加强", "环境保护工作"⟩
theorem rule_8238a70eabf2_52 (e : Evidence) :
    review check_8238a70eabf2_52 e = .fulfilled ∨ review check_8238a70eabf2_52 e = .exercised ∨
      review check_8238a70eabf2_52 e = .prohibited ↔ occurred check_8238a70eabf2_52 e :=
  event_iff check_8238a70eabf2_52 e
example : tests check_8238a70eabf2_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十四条（节选）　居家养老服务用房不得设置在地下室、半地下室，
禁止行为与对象同案核对
-/
def check_d74f3835b931_14 : Rule :=
  ⟨"居家养老服务用房", .ban, none, "设置", "在地下室、半地下室"⟩
theorem rule_d74f3835b931_14 (e : Evidence) :
    review check_d74f3835b931_14 e = .fulfilled ∨ review check_d74f3835b931_14 e = .exercised ∨
      review check_d74f3835b931_14 e = .prohibited ↔ occurred check_d74f3835b931_14 e :=
  event_iff check_d74f3835b931_14 e
example : tests check_d74f3835b931_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十五条（节选）　市、县（市、区）民政主管部门应当加强对居家养老服务机构的监督管理，
正向行为及其限定核对
-/
def check_d74f3835b931_35 : Rule :=
  ⟨"市、县（市、区）民政主管部门", .duty, none, "加强", "对居家养老服务机构的监督管理"⟩
theorem rule_d74f3835b931_35 (e : Evidence) :
    review check_d74f3835b931_35 e = .fulfilled ∨ review check_d74f3835b931_35 e = .exercised ∨
      review check_d74f3835b931_35 e = .prohibited ↔ occurred check_d74f3835b931_35 e :=
  event_iff check_d74f3835b931_35 e
example : tests check_d74f3835b931_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第六条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院以及其他有关机关和组织应当尊重代表的权利，
正向行为及其限定核对
-/
def check_99fcf72dac5d_6 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院以及其他有关机关和组织", .duty, none, "尊重", "代表的权利"⟩
theorem rule_99fcf72dac5d_6 (e : Evidence) :
    review check_99fcf72dac5d_6 e = .fulfilled ∨ review check_99fcf72dac5d_6 e = .exercised ∨
      review check_99fcf72dac5d_6 e = .prohibited ↔ occurred check_99fcf72dac5d_6 e :=
  event_iff check_99fcf72dac5d_6 e
example : tests check_99fcf72dac5d_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四条（节选）　地方立法应当严格遵循立法法规定的各项基本原则，
正向行为及其限定核对
-/
def check_a8dc95d80edd_4 : Rule :=
  ⟨"地方立法", .duty, (some "严格"), "遵循", "立法法规定的各项基本原则"⟩
theorem rule_a8dc95d80edd_4 (e : Evidence) :
    review check_a8dc95d80edd_4 e = .fulfilled ∨ review check_a8dc95d80edd_4 e = .exercised ∨
      review check_a8dc95d80edd_4 e = .prohibited ↔ occurred check_a8dc95d80edd_4 e :=
  event_iff check_a8dc95d80edd_4 e
example : tests check_a8dc95d80edd_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十八条（节选）　发言应当征得会议主持人同意。
正向行为及其限定核对
-/
def check_4a0f2003a56d_48 : Rule :=
  ⟨"发言", .duty, none, "征得", "会议主持人同意"⟩
theorem rule_4a0f2003a56d_48 (e : Evidence) :
    review check_4a0f2003a56d_48 e = .fulfilled ∨ review check_4a0f2003a56d_48 e = .exercised ∨
      review check_4a0f2003a56d_48 e = .prohibited ↔ occurred check_4a0f2003a56d_48 e :=
  event_iff check_4a0f2003a56d_48 e
example : tests check_4a0f2003a56d_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第六条（节选）　经营者以优惠、折扣、让利等名义降价销售商品，应公开真实标明商品原价和现价，不得进行价格欺诈。
禁止行为与对象同案核对
-/
def check_888be99381b8_6 : Rule :=
  ⟨"经营者以优惠、折扣、让利等名义降价销售商品，应公开真实标明商品原价和现价，", .ban, none, "进行", "价格欺诈"⟩
theorem rule_888be99381b8_6 (e : Evidence) :
    review check_888be99381b8_6 e = .fulfilled ∨ review check_888be99381b8_6 e = .exercised ∨
      review check_888be99381b8_6 e = .prohibited ↔ occurred check_888be99381b8_6 e :=
  event_iff check_888be99381b8_6 e
example : tests check_888be99381b8_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二十八条（节选）　行政机关和司法机关应当维护正常的市场秩序，
正向行为及其限定核对
-/
def check_88be323fca16_28 : Rule :=
  ⟨"行政机关和司法机关", .duty, none, "维护", "正常的市场秩序"⟩
theorem rule_88be323fca16_28 (e : Evidence) :
    review check_88be323fca16_28 e = .fulfilled ∨ review check_88be323fca16_28 e = .exercised ∨
      review check_88be323fca16_28 e = .prohibited ↔ occurred check_88be323fca16_28 e :=
  event_iff check_88be323fca16_28 e
example : tests check_88be323fca16_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第十四条（节选）　集体协商会议应当做好会议记录，
正向行为及其限定核对
-/
def check_4f4d54f4ee91_14 : Rule :=
  ⟨"集体协商会议", .duty, none, "做好", "会议记录"⟩
theorem rule_4f4d54f4ee91_14 (e : Evidence) :
    review check_4f4d54f4ee91_14 e = .fulfilled ∨ review check_4f4d54f4ee91_14 e = .exercised ∨
      review check_4f4d54f4ee91_14 e = .prohibited ↔ occurred check_4f4d54f4ee91_14 e :=
  event_iff check_4f4d54f4ee91_14 e
example : tests check_4f4d54f4ee91_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第六条（节选）　传统风貌建筑的保护利用，应当保障原住居民合法权益。
正向行为及其限定核对
-/
def check_541ff0189d65_6 : Rule :=
  ⟨"传统风貌建筑的保护利用，", .duty, none, "保障", "原住居民合法权益"⟩
theorem rule_541ff0189d65_6 (e : Evidence) :
    review check_541ff0189d65_6 e = .fulfilled ∨ review check_541ff0189d65_6 e = .exercised ∨
      review check_541ff0189d65_6 e = .prohibited ↔ occurred check_541ff0189d65_6 e :=
  event_iff check_541ff0189d65_6 e
example : tests check_541ff0189d65_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第十二条（节选）　对共通标准中实施效果良好的地方标准、团体标准和企业标准，省人民政府标准化主管部门和有关部门应当推动转化为行业标准、国家标准或者国际标准。
正向行为及其限定核对
-/
def check_2447ad7fab9c_12 : Rule :=
  ⟨"对共通标准中实施效果良好的地方标准、团体标准和企业标准，省人民政府标准化主管部门和有关部门", .duty, none, "推动", "转化为行业标准、国家标准或者国际标准"⟩
theorem rule_2447ad7fab9c_12 (e : Evidence) :
    review check_2447ad7fab9c_12 e = .fulfilled ∨ review check_2447ad7fab9c_12 e = .exercised ∨
      review check_2447ad7fab9c_12 e = .prohibited ↔ occurred check_2447ad7fab9c_12 e :=
  event_iff check_2447ad7fab9c_12 e
example : tests check_2447ad7fab9c_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第八条（节选）　地方各级人民政府应当保证各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护，
正向行为及其限定核对
-/
def check_189e56389d61_8 : Rule :=
  ⟨"地方各级人民政府", .duty, none, "保证", "各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护"⟩
theorem rule_189e56389d61_8 (e : Evidence) :
    review check_189e56389d61_8 e = .fulfilled ∨ review check_189e56389d61_8 e = .exercised ∨
      review check_189e56389d61_8 e = .prohibited ↔ occurred check_189e56389d61_8 e :=
  event_iff check_189e56389d61_8 e
example : tests check_189e56389d61_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第十九条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织，不得滥用行政权力或者国家特殊政策，
禁止行为与对象同案核对
-/
def check_189e56389d61_19 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织，", .ban, none, "滥用", "行政权力或者国家特殊政策"⟩
theorem rule_189e56389d61_19 (e : Evidence) :
    review check_189e56389d61_19 e = .fulfilled ∨ review check_189e56389d61_19 e = .exercised ∨
      review check_189e56389d61_19 e = .prohibited ↔ occurred check_189e56389d61_19 e :=
  event_iff check_189e56389d61_19 e
example : tests check_189e56389d61_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十二条（节选）　经营者不得采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售，
禁止行为与对象同案核对
-/
def check_189e56389d61_22 : Rule :=
  ⟨"经营者", .ban, none, "采用", "谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售"⟩
theorem rule_189e56389d61_22 (e : Evidence) :
    review check_189e56389d61_22 e = .fulfilled ∨ review check_189e56389d61_22 e = .exercised ∨
      review check_189e56389d61_22 e = .prohibited ↔ occurred check_189e56389d61_22 e :=
  event_iff check_189e56389d61_22 e
example : tests check_189e56389d61_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十一条（节选）　研究开发机构、高等院校等事业单位应当加强科技成果转化人才培养和专业化队伍建设，
正向行为及其限定核对
-/
def check_36b1793e431f_11 : Rule :=
  ⟨"研究开发机构、高等院校等事业单位", .duty, none, "加强", "科技成果转化人才培养和专业化队伍建设"⟩
theorem rule_36b1793e431f_11 (e : Evidence) :
    review check_36b1793e431f_11 e = .fulfilled ∨ review check_36b1793e431f_11 e = .exercised ∨
      review check_36b1793e431f_11 e = .prohibited ↔ occurred check_36b1793e431f_11 e :=
  event_iff check_36b1793e431f_11 e
example : tests check_36b1793e431f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第九条（节选）　在招投标中，招标文件不得含有排斥首台（套）技术装备投标人的内容，
禁止行为与对象同案核对
-/
def check_adacbab48a8b_9 : Rule :=
  ⟨"在招投标中，招标文件", .ban, none, "含有", "排斥首台（套）技术装备投标人的内容"⟩
theorem rule_adacbab48a8b_9 (e : Evidence) :
    review check_adacbab48a8b_9 e = .fulfilled ∨ review check_adacbab48a8b_9 e = .exercised ∨
      review check_adacbab48a8b_9 e = .prohibited ↔ occurred check_adacbab48a8b_9 e :=
  event_iff check_adacbab48a8b_9 e
example : tests check_adacbab48a8b_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十五条（节选）　原户籍在农村的华侨，申请回国定居并在原籍地落户，可以依法申请农村土地承包经营权和宅基地使用权。
可选行为及其限定核对
-/
def check_adcfa1acd905_25 : Rule :=
  ⟨"原户籍在农村的华侨，申请回国定居并在原籍地落户，", .option, (some "依法"), "申请", "农村土地承包经营权和宅基地使用权"⟩
theorem rule_adcfa1acd905_25 (e : Evidence) :
    review check_adcfa1acd905_25 e = .fulfilled ∨ review check_adcfa1acd905_25 e = .exercised ∨
      review check_adcfa1acd905_25 e = .prohibited ↔ occurred check_adcfa1acd905_25 e :=
  event_iff check_adcfa1acd905_25 e
example : tests check_adcfa1acd905_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十九条（节选）　仍不申报的，可以进行评审认定，
可选行为及其限定核对
-/
def check_87beb5c038b7_49 : Rule :=
  ⟨"仍不申报的，", .option, none, "进行", "评审认定"⟩
theorem rule_87beb5c038b7_49 (e : Evidence) :
    review check_87beb5c038b7_49 e = .fulfilled ∨ review check_87beb5c038b7_49 e = .exercised ∨
      review check_87beb5c038b7_49 e = .prohibited ↔ occurred check_87beb5c038b7_49 e :=
  event_iff check_87beb5c038b7_49 e
example : tests check_87beb5c038b7_49 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五条（节选）　县、乡两级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_27c48bbf3fdd_5 : Rule :=
  ⟨"县、乡两级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_27c48bbf3fdd_5 (e : Evidence) :
    review check_27c48bbf3fdd_5 e = .fulfilled ∨ review check_27c48bbf3fdd_5 e = .exercised ∨
      review check_27c48bbf3fdd_5 e = .prohibited ↔ occurred check_27c48bbf3fdd_5 e :=
  event_iff check_27c48bbf3fdd_5 e
example : tests check_27c48bbf3fdd_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第五条（节选）　规范性文件备案审查工作应当贯彻全过程人民民主理念，
正向行为及其限定核对
-/
def check_74d45ed4ac3e_5 : Rule :=
  ⟨"规范性文件备案审查工作", .duty, none, "贯彻", "全过程人民民主理念"⟩
theorem rule_74d45ed4ac3e_5 (e : Evidence) :
    review check_74d45ed4ac3e_5 e = .fulfilled ∨ review check_74d45ed4ac3e_5 e = .exercised ∨
      review check_74d45ed4ac3e_5 e = .prohibited ↔ occurred check_74d45ed4ac3e_5 e :=
  event_iff check_74d45ed4ac3e_5 e
example : tests check_74d45ed4ac3e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十二条（节选）　1987年1月1日《中华人民共和国土地管理法》实施以前使用的土地，未经登记部门确权、发证的，应当提交土地权属来源证明文件，
正向行为及其限定核对
-/
def check_2e6325da2d62_22 : Rule :=
  ⟨"1987年1月1日《中华人民共和国土地管理法》实施以前使用的土地，未经登记部门确权、发证的，", .duty, none, "提交", "土地权属来源证明文件"⟩
theorem rule_2e6325da2d62_22 (e : Evidence) :
    review check_2e6325da2d62_22 e = .fulfilled ∨ review check_2e6325da2d62_22 e = .exercised ∨
      review check_2e6325da2d62_22 e = .prohibited ↔ occurred check_2e6325da2d62_22 e :=
  event_iff check_2e6325da2d62_22 e
example : tests check_2e6325da2d62_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五条（节选）　下级国土空间规划应当服从上级国土空间规划。
正向行为及其限定核对
-/
def check_a6764ba02342_5 : Rule :=
  ⟨"下级国土空间规划", .duty, none, "服从", "上级国土空间规划"⟩
theorem rule_a6764ba02342_5 (e : Evidence) :
    review check_a6764ba02342_5 e = .fulfilled ∨ review check_a6764ba02342_5 e = .exercised ∨
      review check_a6764ba02342_5 e = .prohibited ↔ occurred check_a6764ba02342_5 e :=
  event_iff check_a6764ba02342_5 e
example : tests check_a6764ba02342_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十五条（节选）　输油管、储油罐、加油站的设计、建设和使用应当符合防腐蚀、防渗漏、防挥发等要求，
正向行为及其限定核对
-/
def check_6460a94dc013_25 : Rule :=
  ⟨"输油管、储油罐、加油站的设计、建设和使用", .duty, none, "符合", "防腐蚀、防渗漏、防挥发等要求"⟩
theorem rule_6460a94dc013_25 (e : Evidence) :
    review check_6460a94dc013_25 e = .fulfilled ∨ review check_6460a94dc013_25 e = .exercised ∨
      review check_6460a94dc013_25 e = .prohibited ↔ occurred check_6460a94dc013_25 e :=
  event_iff check_6460a94dc013_25 e
example : tests check_6460a94dc013_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十条（节选）　对优先保护类耕地面积减少或者土壤环境质量下降的区域，省人民政府农业农村、自然资源主管部门应当进行预警提醒，
正向行为及其限定核对
-/
def check_6460a94dc013_30 : Rule :=
  ⟨"对优先保护类耕地面积减少或者土壤环境质量下降的区域，省人民政府农业农村、自然资源主管部门", .duty, none, "进行", "预警提醒"⟩
theorem rule_6460a94dc013_30 (e : Evidence) :
    review check_6460a94dc013_30 e = .fulfilled ∨ review check_6460a94dc013_30 e = .exercised ∨
      review check_6460a94dc013_30 e = .prohibited ↔ occurred check_6460a94dc013_30 e :=
  event_iff check_6460a94dc013_30 e
example : tests check_6460a94dc013_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第十条（节选）　任何单位和个人都应当保护城乡供水水源与供水设施，
正向行为及其限定核对
-/
def check_0188c5294eeb_10 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "保护", "城乡供水水源与供水设施"⟩
theorem rule_0188c5294eeb_10 (e : Evidence) :
    review check_0188c5294eeb_10 e = .fulfilled ∨ review check_0188c5294eeb_10 e = .exercised ∨
      review check_0188c5294eeb_10 e = .prohibited ↔ occurred check_0188c5294eeb_10 e :=
  event_iff check_0188c5294eeb_10 e
example : tests check_0188c5294eeb_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十二条（节选）　用户不得采取故意损坏水表、私自开启水表封印等形式窃水。
禁止行为与对象同案核对
-/
def check_0188c5294eeb_42 : Rule :=
  ⟨"用户", .ban, none, "采取", "故意损坏水表、私自开启水表封印等形式窃水"⟩
theorem rule_0188c5294eeb_42 (e : Evidence) :
    review check_0188c5294eeb_42 e = .fulfilled ∨ review check_0188c5294eeb_42 e = .exercised ∨
      review check_0188c5294eeb_42 e = .prohibited ↔ occurred check_0188c5294eeb_42 e :=
  event_iff check_0188c5294eeb_42 e
example : tests check_0188c5294eeb_42 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十条（节选）　有条件的集贸市场、超市、食堂、餐饮单位以及城乡居住区应当安装符合标准的厨余垃圾处置设施设备，
正向行为及其限定核对
-/
def check_d29a035b8004_20 : Rule :=
  ⟨"有条件的集贸市场、超市、食堂、餐饮单位以及城乡居住区", .duty, none, "安装", "符合标准的厨余垃圾处置设施设备"⟩
theorem rule_d29a035b8004_20 (e : Evidence) :
    review check_d29a035b8004_20 e = .fulfilled ∨ review check_d29a035b8004_20 e = .exercised ∨
      review check_d29a035b8004_20 e = .prohibited ↔ occurred check_d29a035b8004_20 e :=
  event_iff check_d29a035b8004_20 e
example : tests check_d29a035b8004_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十三条（节选）　国家机关、事业单位、社会团体、公共场所管理单位以及国有企业应当实行绿色办公，
正向行为及其限定核对
-/
def check_d29a035b8004_23 : Rule :=
  ⟨"国家机关、事业单位、社会团体、公共场所管理单位以及国有企业", .duty, none, "实行", "绿色办公"⟩
theorem rule_d29a035b8004_23 (e : Evidence) :
    review check_d29a035b8004_23 e = .fulfilled ∨ review check_d29a035b8004_23 e = .exercised ∨
      review check_d29a035b8004_23 e = .prohibited ↔ occurred check_d29a035b8004_23 e :=
  event_iff check_d29a035b8004_23 e
example : tests check_d29a035b8004_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十二条（节选）　建设项目附属的园林绿化建设费用，必须列入建设项目投资总概算。
正向行为及其限定核对
-/
def check_437065f75dd8_12 : Rule :=
  ⟨"建设项目附属的园林绿化建设费用，", .duty, none, "列入", "建设项目投资总概算"⟩
theorem rule_437065f75dd8_12 (e : Evidence) :
    review check_437065f75dd8_12 e = .fulfilled ∨ review check_437065f75dd8_12 e = .exercised ∨
      review check_437065f75dd8_12 e = .prohibited ↔ occurred check_437065f75dd8_12 e :=
  event_iff check_437065f75dd8_12 e
example : tests check_437065f75dd8_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十四条（节选）　基本养老保险个人账户的储存额，只能用于支付职工和城镇个体劳动者退休后的个人账户养老金，不得挪作他用。
禁止行为与对象同案核对
-/
def check_ba140424a521_24 : Rule :=
  ⟨"基本养老保险个人账户的储存额，只能用于支付职工和城镇个体劳动者退休后的个人账户养老金，", .ban, none, "挪作", "他用"⟩
theorem rule_ba140424a521_24 (e : Evidence) :
    review check_ba140424a521_24 e = .fulfilled ∨ review check_ba140424a521_24 e = .exercised ∨
      review check_ba140424a521_24 e = .prohibited ↔ occurred check_ba140424a521_24 e :=
  event_iff check_ba140424a521_24 e
example : tests check_ba140424a521_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十三条（节选）　新建燃煤发电机组（含热电联产）应当采用烟气超低排放等技术，
正向行为及其限定核对
-/
def check_451fcd34a361_33 : Rule :=
  ⟨"新建燃煤发电机组（含热电联产）", .duty, none, "采用", "烟气超低排放等技术"⟩
theorem rule_451fcd34a361_33 (e : Evidence) :
    review check_451fcd34a361_33 e = .fulfilled ∨ review check_451fcd34a361_33 e = .exercised ∨
      review check_451fcd34a361_33 e = .prohibited ↔ occurred check_451fcd34a361_33 e :=
  event_iff check_451fcd34a361_33 e
example : tests check_451fcd34a361_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十条（节选）　锅炉、窑炉应当符合国家和本省有关规定，
正向行为及其限定核对
-/
def check_451fcd34a361_40 : Rule :=
  ⟨"锅炉、窑炉", .duty, none, "符合", "国家和本省有关规定"⟩
theorem rule_451fcd34a361_40 (e : Evidence) :
    review check_451fcd34a361_40 e = .fulfilled ∨ review check_451fcd34a361_40 e = .exercised ∨
      review check_451fcd34a361_40 e = .prohibited ↔ occurred check_451fcd34a361_40 e :=
  event_iff check_451fcd34a361_40 e
example : tests check_451fcd34a361_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时宗教活动地点不得设置功德箱、奉献箱、乜贴箱，
禁止行为与对象同案核对
-/
def check_ac423f2b220e_50 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时宗教活动地点", .ban, none, "设置", "功德箱、奉献箱、乜贴箱"⟩
theorem rule_ac423f2b220e_50 (e : Evidence) :
    review check_ac423f2b220e_50 e = .fulfilled ∨ review check_ac423f2b220e_50 e = .exercised ∨
      review check_ac423f2b220e_50 e = .prohibited ↔ occurred check_ac423f2b220e_50 e :=
  event_iff check_ac423f2b220e_50 e
example : tests check_ac423f2b220e_50 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十五条（节选）　经批准筹备设立、尚未登记的宗教活动场所，被撤销筹备设立许可的，应当进行财产清算，
正向行为及其限定核对
-/
def check_ac423f2b220e_55 : Rule :=
  ⟨"经批准筹备设立、尚未登记的宗教活动场所，被撤销筹备设立许可的，", .duty, none, "进行", "财产清算"⟩
theorem rule_ac423f2b220e_55 (e : Evidence) :
    review check_ac423f2b220e_55 e = .fulfilled ∨ review check_ac423f2b220e_55 e = .exercised ∨
      review check_ac423f2b220e_55 e = .prohibited ↔ occurred check_ac423f2b220e_55 e :=
  event_iff check_ac423f2b220e_55 e
example : tests check_ac423f2b220e_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二条（节选）　会计工作应当贯彻落实党和国家路线方针政策、决策部署，
正向行为及其限定核对
-/
def check_f07590512103_2 : Rule :=
  ⟨"会计工作", .duty, none, "贯彻", "落实党和国家路线方针政策、决策部署"⟩
theorem rule_f07590512103_2 (e : Evidence) :
    review check_f07590512103_2 e = .fulfilled ∨ review check_f07590512103_2 e = .exercised ∨
      review check_f07590512103_2 e = .prohibited ↔ occurred check_f07590512103_2 e :=
  event_iff check_f07590512103_2 e
example : tests check_f07590512103_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第七条（节选）　各单位进行会计核算应当符合国家统一的会计制度，
正向行为及其限定核对
-/
def check_f07590512103_7 : Rule :=
  ⟨"各单位进行会计核算", .duty, none, "符合", "国家统一的会计制度"⟩
theorem rule_f07590512103_7 (e : Evidence) :
    review check_f07590512103_7 e = .fulfilled ∨ review check_f07590512103_7 e = .exercised ∨
      review check_f07590512103_7 e = .prohibited ↔ occurred check_f07590512103_7 e :=
  event_iff check_f07590512103_7 e
example : tests check_f07590512103_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十一条（节选）　代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位必须给予时间保障，
正向行为及其限定核对
-/
def check_79188b42c64e_31 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_79188b42c64e_31 (e : Evidence) :
    review check_79188b42c64e_31 e = .fulfilled ∨ review check_79188b42c64e_31 e = .exercised ∨
      review check_79188b42c64e_31 e = .prohibited ↔ occurred check_79188b42c64e_31 e :=
  event_iff check_79188b42c64e_31 e
example : tests check_79188b42c64e_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十二条（节选）　各级财政部门对农业技术推广机构的基本建设和必要的仪器设备购置，应当给予资金上的支持。
正向行为及其限定核对
-/
def check_80597f834cfb_12 : Rule :=
  ⟨"各级财政部门对农业技术推广机构的基本建设和必要的仪器设备购置，", .duty, none, "给予", "资金上的支持"⟩
theorem rule_80597f834cfb_12 (e : Evidence) :
    review check_80597f834cfb_12 e = .fulfilled ∨ review check_80597f834cfb_12 e = .exercised ∨
      review check_80597f834cfb_12 e = .prohibited ↔ occurred check_80597f834cfb_12 e :=
  event_iff check_80597f834cfb_12 e
example : tests check_80597f834cfb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十七条（节选）　从事非公益性或者非学历教育培训服务的经营者，应当具备法律、法规规定的办学资格和办学条件；
正向行为及其限定核对
-/
def check_daa5c4dc28a9_37 : Rule :=
  ⟨"从事非公益性或者非学历教育培训服务的经营者，", .duty, none, "具备", "法律、法规规定的办学资格和办学条件"⟩
theorem rule_daa5c4dc28a9_37 (e : Evidence) :
    review check_daa5c4dc28a9_37 e = .fulfilled ∨ review check_daa5c4dc28a9_37 e = .exercised ∨
      review check_daa5c4dc28a9_37 e = .prohibited ↔ occurred check_daa5c4dc28a9_37 e :=
  event_iff check_daa5c4dc28a9_37 e
example : tests check_daa5c4dc28a9_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第五条（节选）　家庭教育工作应当保护未成年人及其家庭隐私。
正向行为及其限定核对
-/
def check_a6192947366f_5 : Rule :=
  ⟨"家庭教育工作", .duty, none, "保护", "未成年人及其家庭隐私"⟩
theorem rule_a6192947366f_5 (e : Evidence) :
    review check_a6192947366f_5 e = .fulfilled ∨ review check_a6192947366f_5 e = .exercised ∨
      review check_a6192947366f_5 e = .prohibited ↔ occurred check_a6192947366f_5 e :=
  event_iff check_a6192947366f_5 e
example : tests check_a6192947366f_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十二条（节选）　婚姻登记机构对办理结婚登记的申请人，应当进行婚姻家庭辅导、婚育健康及育儿知识宣传。
正向行为及其限定核对
-/
def check_a6192947366f_32 : Rule :=
  ⟨"婚姻登记机构对办理结婚登记的申请人，", .duty, none, "进行", "婚姻家庭辅导、婚育健康及育儿知识宣传"⟩
theorem rule_a6192947366f_32 (e : Evidence) :
    review check_a6192947366f_32 e = .fulfilled ∨ review check_a6192947366f_32 e = .exercised ∨
      review check_a6192947366f_32 e = .prohibited ↔ occurred check_a6192947366f_32 e :=
  event_iff check_a6192947366f_32 e
example : tests check_a6192947366f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十九条（节选）　为民族团结进步事业做出显著成绩和贡献的集体、个人，各级人民政府或者有关部门应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_1c6b2fd5b196_29 : Rule :=
  ⟨"为民族团结进步事业做出显著成绩和贡献的集体、个人，各级人民政府或者有关部门", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_1c6b2fd5b196_29 (e : Evidence) :
    review check_1c6b2fd5b196_29 e = .fulfilled ∨ review check_1c6b2fd5b196_29 e = .exercised ∨
      review check_1c6b2fd5b196_29 e = .prohibited ↔ occurred check_1c6b2fd5b196_29 e :=
  event_iff check_1c6b2fd5b196_29 e
example : tests check_1c6b2fd5b196_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第十二条（节选）　实行监理的建设工程，建设单位应当委托具备相应资质等级的工程监理单位进行监理。
正向行为及其限定核对
-/
def check_e9cdd2da3691_12 : Rule :=
  ⟨"实行监理的建设工程，建设单位", .duty, none, "委托", "具备相应资质等级的工程监理单位进行监理"⟩
theorem rule_e9cdd2da3691_12 (e : Evidence) :
    review check_e9cdd2da3691_12 e = .fulfilled ∨ review check_e9cdd2da3691_12 e = .exercised ∨
      review check_e9cdd2da3691_12 e = .prohibited ↔ occurred check_e9cdd2da3691_12 e :=
  event_iff check_e9cdd2da3691_12 e
example : tests check_e9cdd2da3691_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第十六条（节选）　勘察、设计单位应当参与建设单位组织的工程地基基础、主体结构及其主要隐蔽工程的验收。
正向行为及其限定核对
-/
def check_e9cdd2da3691_16 : Rule :=
  ⟨"勘察、设计单位", .duty, none, "参与", "建设单位组织的工程地基基础、主体结构及其主要隐蔽工程的验收"⟩
theorem rule_e9cdd2da3691_16 (e : Evidence) :
    review check_e9cdd2da3691_16 e = .fulfilled ∨ review check_e9cdd2da3691_16 e = .exercised ∨
      review check_e9cdd2da3691_16 e = .prohibited ↔ occurred check_e9cdd2da3691_16 e :=
  event_iff check_e9cdd2da3691_16 e
example : tests check_e9cdd2da3691_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十三条（节选）　台湾同胞捐赠款、物的使用，受赠单位应当尊重捐赠人的意愿，
正向行为及其限定核对
-/
def check_7cdcbcab7822_13 : Rule :=
  ⟨"台湾同胞捐赠款、物的使用，受赠单位", .duty, none, "尊重", "捐赠人的意愿"⟩
theorem rule_7cdcbcab7822_13 (e : Evidence) :
    review check_7cdcbcab7822_13 e = .fulfilled ∨ review check_7cdcbcab7822_13 e = .exercised ∨
      review check_7cdcbcab7822_13 e = .prohibited ↔ occurred check_7cdcbcab7822_13 e :=
  event_iff check_7cdcbcab7822_13 e
example : tests check_7cdcbcab7822_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十四条（节选）　台湾同胞捐赠兴建的工程项目，必须符合城乡建设规划和社会发展计划，
正向行为及其限定核对
-/
def check_7cdcbcab7822_14 : Rule :=
  ⟨"台湾同胞捐赠兴建的工程项目，", .duty, none, "符合", "城乡建设规划和社会发展计划"⟩
theorem rule_7cdcbcab7822_14 (e : Evidence) :
    review check_7cdcbcab7822_14 e = .fulfilled ∨ review check_7cdcbcab7822_14 e = .exercised ∨
      review check_7cdcbcab7822_14 e = .prohibited ↔ occurred check_7cdcbcab7822_14 e :=
  event_iff check_7cdcbcab7822_14 e
example : tests check_7cdcbcab7822_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十条（节选）　督学应当具备规定的政治素质、政策水平、道德品质、学历、教育教学经验、业务能力和身体条件。
正向行为及其限定核对
-/
def check_96bc2f7f8a28_10 : Rule :=
  ⟨"督学", .duty, none, "具备", "规定的政治素质、政策水平、道德品质、学历、教育教学经验、业务能力和身体条件"⟩
theorem rule_96bc2f7f8a28_10 (e : Evidence) :
    review check_96bc2f7f8a28_10 e = .fulfilled ∨ review check_96bc2f7f8a28_10 e = .exercised ∨
      review check_96bc2f7f8a28_10 e = .prohibited ↔ occurred check_96bc2f7f8a28_10 e :=
  event_iff check_96bc2f7f8a28_10 e
example : tests check_96bc2f7f8a28_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第四十一条（节选）　旅行社租用客运车辆、船舶，应当选择具有旅游客运资质的交通企业并签订合同。
正向行为及其限定核对
-/
def check_50df47bf24e8_41 : Rule :=
  ⟨"旅行社租用客运车辆、船舶，", .duty, none, "选择", "具有旅游客运资质的交通企业并签订合同"⟩
theorem rule_50df47bf24e8_41 (e : Evidence) :
    review check_50df47bf24e8_41 e = .fulfilled ∨ review check_50df47bf24e8_41 e = .exercised ∨
      review check_50df47bf24e8_41 e = .prohibited ↔ occurred check_50df47bf24e8_41 e :=
  event_iff check_50df47bf24e8_41 e
example : tests check_50df47bf24e8_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十四条（节选）　人民法院应当加强涉及未成年人权益案件的审判工作，
正向行为及其限定核对
-/
def check_db4030f7699c_64 : Rule :=
  ⟨"人民法院", .duty, none, "加强", "涉及未成年人权益案件的审判工作"⟩
theorem rule_db4030f7699c_64 (e : Evidence) :
    review check_db4030f7699c_64 e = .fulfilled ∨ review check_db4030f7699c_64 e = .exercised ∨
      review check_db4030f7699c_64 e = .prohibited ↔ occurred check_db4030f7699c_64 e :=
  event_iff check_db4030f7699c_64 e
example : tests check_db4030f7699c_64 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十二条（节选）　机关效能建设工作机构收到对机关及其工作人员在实施行政管理和提供政务服务过程中未依法履行职责的投诉，应当督促其履职尽责。
正向行为及其限定核对
-/
def check_711703063382_32 : Rule :=
  ⟨"机关效能建设工作机构收到对机关及其工作人员在实施行政管理和提供政务服务过程中未依法履行职责的投诉，", .duty, none, "督促", "其履职尽责"⟩
theorem rule_711703063382_32 (e : Evidence) :
    review check_711703063382_32 e = .fulfilled ∨ review check_711703063382_32 e = .exercised ∨
      review check_711703063382_32 e = .prohibited ↔ occurred check_711703063382_32 e :=
  event_iff check_711703063382_32 e
example : tests check_711703063382_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第八条（节选）　从事测绘地理信息活动，应当使用国家规定的测绘基准和测绘系统。
正向行为及其限定核对
-/
def check_5ca802163610_8 : Rule :=
  ⟨"从事测绘地理信息活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_5ca802163610_8 (e : Evidence) :
    review check_5ca802163610_8 e = .fulfilled ∨ review check_5ca802163610_8 e = .exercised ∨
      review check_5ca802163610_8 e = .prohibited ↔ occurred check_5ca802163610_8 e :=
  event_iff check_5ca802163610_8 e
example : tests check_5ca802163610_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十二条（节选）　政府设立的专业海上搜救队伍应当服从海上搜救中心的组织、协调、指挥，
正向行为及其限定核对
-/
def check_f310a655a25c_12 : Rule :=
  ⟨"政府设立的专业海上搜救队伍", .duty, none, "服从", "海上搜救中心的组织、协调、指挥"⟩
theorem rule_f310a655a25c_12 (e : Evidence) :
    review check_f310a655a25c_12 e = .fulfilled ∨ review check_f310a655a25c_12 e = .exercised ∨
      review check_f310a655a25c_12 e = .prohibited ↔ occurred check_f310a655a25c_12 e :=
  event_iff check_f310a655a25c_12 e
example : tests check_f310a655a25c_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三条（节选）　海域使用应当符合海洋功能区划，
正向行为及其限定核对
-/
def check_5d90097a694d_3 : Rule :=
  ⟨"海域使用", .duty, none, "符合", "海洋功能区划"⟩
theorem rule_5d90097a694d_3 (e : Evidence) :
    review check_5d90097a694d_3 e = .fulfilled ∨ review check_5d90097a694d_3 e = .exercised ∨
      review check_5d90097a694d_3 e = .prohibited ↔ occurred check_5d90097a694d_3 e :=
  event_iff check_5d90097a694d_3 e
example : tests check_5d90097a694d_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第十四条（节选）　渔港经营者的合法权益受法律保护，任何单位和个人不得违法干预渔港经营者的经营自主权，
禁止行为明示修饰语核对
-/
def check_e15f6fdb746a_14 : Rule :=
  ⟨"渔港经营者的合法权益受法律保护，任何单位和个人", .ban, (some "违法"), "干预", "渔港经营者的经营自主权"⟩
theorem rule_e15f6fdb746a_14 (e : Evidence) :
    review check_e15f6fdb746a_14 e = .fulfilled ∨ review check_e15f6fdb746a_14 e = .exercised ∨
      review check_e15f6fdb746a_14 e = .prohibited ↔ occurred check_e15f6fdb746a_14 e :=
  event_iff check_e15f6fdb746a_14 e
example : tests check_e15f6fdb746a_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第六十六条（节选）　国家机关、企业事业单位、社会团体应当自觉接受舆论监督，
正向行为及其限定核对
-/
def check_a6d04900bfbf_66 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体", .duty, (some "自觉"), "接受", "舆论监督"⟩
theorem rule_a6d04900bfbf_66 (e : Evidence) :
    review check_a6d04900bfbf_66 e = .fulfilled ∨ review check_a6d04900bfbf_66 e = .exercised ∨
      review check_a6d04900bfbf_66 e = .prohibited ↔ occurred check_a6d04900bfbf_66 e :=
  event_iff check_a6d04900bfbf_66 e
example : tests check_a6d04900bfbf_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十八条（节选）　新架设的电信网、电力网、广播电视网等线路应当符合国家规定的安全距离。
正向行为及其限定核对
-/
def check_fdf5f53d1ffe_28 : Rule :=
  ⟨"新架设的电信网、电力网、广播电视网等线路", .duty, none, "符合", "国家规定的安全距离"⟩
theorem rule_fdf5f53d1ffe_28 (e : Evidence) :
    review check_fdf5f53d1ffe_28 e = .fulfilled ∨ review check_fdf5f53d1ffe_28 e = .exercised ∨
      review check_fdf5f53d1ffe_28 e = .prohibited ↔ occurred check_fdf5f53d1ffe_28 e :=
  event_iff check_fdf5f53d1ffe_28 e
example : tests check_fdf5f53d1ffe_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十五条（节选）　通过网络交易种子的，经营者应当依法取得种子生产经营许可证或者依法备案，
正向行为及其限定核对
-/
def check_8bdf4ba8a836_25 : Rule :=
  ⟨"通过网络交易种子的，经营者", .duty, (some "依法"), "取得", "种子生产经营许可证或者依法备案"⟩
theorem rule_8bdf4ba8a836_25 (e : Evidence) :
    review check_8bdf4ba8a836_25 e = .fulfilled ∨ review check_8bdf4ba8a836_25 e = .exercised ∨
      review check_8bdf4ba8a836_25 e = .prohibited ↔ occurred check_8bdf4ba8a836_25 e :=
  event_iff check_8bdf4ba8a836_25 e
example : tests check_8bdf4ba8a836_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第二条（节选）　常务委员会组成人员必须维护国家和人民的根本利益和共同意志，
正向行为及其限定核对
-/
def check_8230a356aaac_2 : Rule :=
  ⟨"常务委员会组成人员", .duty, none, "维护", "国家和人民的根本利益和共同意志"⟩
theorem rule_8230a356aaac_2 (e : Evidence) :
    review check_8230a356aaac_2 e = .fulfilled ∨ review check_8230a356aaac_2 e = .exercised ∨
      review check_8230a356aaac_2 e = .prohibited ↔ occurred check_8230a356aaac_2 e :=
  event_iff check_8230a356aaac_2 e
example : tests check_8230a356aaac_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十一条（节选）　修建本条例第二十条所列设施的建设单位应当依法办理有关审批手续，
正向行为及其限定核对
-/
def check_8279be21f511_21 : Rule :=
  ⟨"修建本条例第二十条所列设施的建设单位", .duty, (some "依法"), "办理", "有关审批手续"⟩
theorem rule_8279be21f511_21 (e : Evidence) :
    review check_8279be21f511_21 e = .fulfilled ∨ review check_8279be21f511_21 e = .exercised ∨
      review check_8279be21f511_21 e = .prohibited ↔ occurred check_8279be21f511_21 e :=
  event_iff check_8279be21f511_21 e
example : tests check_8279be21f511_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第五十九条（节选）　负责法制审核的部门、机构应当提出同意或者存在问题的书面审核意见。
正向行为及其限定核对
-/
def check_10af3cef6da8_59 : Rule :=
  ⟨"负责法制审核的部门、机构", .duty, none, "提出", "同意或者存在问题的书面审核意见"⟩
theorem rule_10af3cef6da8_59 (e : Evidence) :
    review check_10af3cef6da8_59 e = .fulfilled ∨ review check_10af3cef6da8_59 e = .exercised ∨
      review check_10af3cef6da8_59 e = .prohibited ↔ occurred check_10af3cef6da8_59 e :=
  event_iff check_10af3cef6da8_59 e
example : tests check_10af3cef6da8_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三十八条（节选）　设区的市、县（市、区）人民政府应当承担本行政区域内防洪排涝工程的规划、建设和维护所需资金。
正向行为及其限定核对
-/
def check_f0948cd3f72e_38 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .duty, none, "承担", "本行政区域内防洪排涝工程的规划、建设和维护所需资金"⟩
theorem rule_f0948cd3f72e_38 (e : Evidence) :
    review check_f0948cd3f72e_38 e = .fulfilled ∨ review check_f0948cd3f72e_38 e = .exercised ∨
      review check_f0948cd3f72e_38 e = .prohibited ↔ occurred check_f0948cd3f72e_38 e :=
  event_iff check_f0948cd3f72e_38 e
example : tests check_f0948cd3f72e_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三十四条（节选）　省级文化生态保护区所在地县级人民政府应当选择非物质文化遗产比较密集、传统文化生态保持较为完整的街道、社区或者乡镇、村落，
正向行为及其限定核对
-/
def check_a7b32e078eb1_34 : Rule :=
  ⟨"省级文化生态保护区所在地县级人民政府", .duty, none, "选择", "非物质文化遗产比较密集、传统文化生态保持较为完整的街道、社区或者乡镇、村落"⟩
theorem rule_a7b32e078eb1_34 (e : Evidence) :
    review check_a7b32e078eb1_34 e = .fulfilled ∨ review check_a7b32e078eb1_34 e = .exercised ∨
      review check_a7b32e078eb1_34 e = .prohibited ↔ occurred check_a7b32e078eb1_34 e :=
  event_iff check_a7b32e078eb1_34 e
example : tests check_a7b32e078eb1_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十六条（节选）　国家级和省级风景名胜区规划的编制，应当选择具有甲级城市规划或者甲级风景园林设计资质的单位承担。
正向行为及其限定核对
-/
def check_73e408255b19_16 : Rule :=
  ⟨"国家级和省级风景名胜区规划的编制，", .duty, none, "选择", "具有甲级城市规划或者甲级风景园林设计资质的单位承担"⟩
theorem rule_73e408255b19_16 (e : Evidence) :
    review check_73e408255b19_16 e = .fulfilled ∨ review check_73e408255b19_16 e = .exercised ∨
      review check_73e408255b19_16 e = .prohibited ↔ occurred check_73e408255b19_16 e :=
  event_iff check_73e408255b19_16 e
example : tests check_73e408255b19_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
