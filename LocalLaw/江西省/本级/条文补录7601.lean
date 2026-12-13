import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十四条（节选）　被授予专利权的单位应当给予职务发明创造的发明人、设计人奖金或者报酬。
正向行为及其限定核对
-/
def check_a0df11f840b3_14 : Rule :=
  ⟨"被授予专利权的单位", .duty, none, "给予", "职务发明创造的发明人、设计人奖金或者报酬"⟩
theorem rule_a0df11f840b3_14 (e : Evidence) :
    review check_a0df11f840b3_14 e = .fulfilled ∨ review check_a0df11f840b3_14 e = .exercised ∨
      review check_a0df11f840b3_14 e = .prohibited ↔ occurred check_a0df11f840b3_14 e :=
  event_iff check_a0df11f840b3_14 e
example : tests check_a0df11f840b3_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第四条（节选）　义务教育必须贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_2df52d3c7884_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_2df52d3c7884_4 (e : Evidence) :
    review check_2df52d3c7884_4 e = .fulfilled ∨ review check_2df52d3c7884_4 e = .exercised ∨
      review check_2df52d3c7884_4 e = .prohibited ↔ occurred check_2df52d3c7884_4 e :=
  event_iff check_2df52d3c7884_4 e
example : tests check_2df52d3c7884_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第四十条（节选）　教育园区内的义务教育学校规模、占地面积、校舍面积、平均班额、图书资料、仪器设备等，应当达到国家和本省规定的标准。
正向行为及其限定核对
-/
def check_2df52d3c7884_40 : Rule :=
  ⟨"教育园区内的义务教育学校规模、占地面积、校舍面积、平均班额、图书资料、仪器设备等，", .duty, none, "达到", "国家和本省规定的标准"⟩
theorem rule_2df52d3c7884_40 (e : Evidence) :
    review check_2df52d3c7884_40 e = .fulfilled ∨ review check_2df52d3c7884_40 e = .exercised ∨
      review check_2df52d3c7884_40 e = .prohibited ↔ occurred check_2df52d3c7884_40 e :=
  event_iff check_2df52d3c7884_40 e
example : tests check_2df52d3c7884_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十二条（节选）　乡镇人民代表大会主席、副主席，不得担任国家行政机关的职务，
禁止行为与对象同案核对
-/
def check_7056a9596333_22 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席，", .ban, none, "担任", "国家行政机关的职务"⟩
theorem rule_7056a9596333_22 (e : Evidence) :
    review check_7056a9596333_22 e = .fulfilled ∨ review check_7056a9596333_22 e = .exercised ∨
      review check_7056a9596333_22 e = .prohibited ↔ occurred check_7056a9596333_22 e :=
  event_iff check_7056a9596333_22 e
example : tests check_7056a9596333_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十九条（节选）　生产或者销售的产品，其质量、标识、包装必须符合《产品质量法》规定的要求。
正向行为及其限定核对
-/
def check_4fa737f7272e_19 : Rule :=
  ⟨"生产或者销售的产品，其质量、标识、包装", .duty, none, "符合", "《产品质量法》规定的要求"⟩
theorem rule_4fa737f7272e_19 (e : Evidence) :
    review check_4fa737f7272e_19 e = .fulfilled ∨ review check_4fa737f7272e_19 e = .exercised ∨
      review check_4fa737f7272e_19 e = .prohibited ↔ occurred check_4fa737f7272e_19 e :=
  event_iff check_4fa737f7272e_19 e
example : tests check_4fa737f7272e_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第六十五条（节选）　选举和罢免案，应当采用无记名投票方式。
正向行为及其限定核对
-/
def check_c00bf9c04d49_65 : Rule :=
  ⟨"选举和罢免案，", .duty, none, "采用", "无记名投票方式"⟩
theorem rule_c00bf9c04d49_65 (e : Evidence) :
    review check_c00bf9c04d49_65 e = .fulfilled ∨ review check_c00bf9c04d49_65 e = .exercised ∨
      review check_c00bf9c04d49_65 e = .prohibited ↔ occurred check_c00bf9c04d49_65 e :=
  event_iff check_c00bf9c04d49_65 e
example : tests check_c00bf9c04d49_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第二十一条（节选）　工资集体合同草案应当提交职工大会或者职工代表大会讨论通过，
正向行为及其限定核对
-/
def check_835ef11d152a_21 : Rule :=
  ⟨"工资集体合同草案", .duty, none, "提交", "职工大会或者职工代表大会讨论通过"⟩
theorem rule_835ef11d152a_21 (e : Evidence) :
    review check_835ef11d152a_21 e = .fulfilled ∨ review check_835ef11d152a_21 e = .exercised ∨
      review check_835ef11d152a_21 e = .prohibited ↔ occurred check_835ef11d152a_21 e :=
  event_iff check_835ef11d152a_21 e
example : tests check_835ef11d152a_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第十三条（节选）　供电、供水、供气、电信等公用事业企业，不得擅自提高政府定价或者超出政府指导价规定的幅度制定价格，
禁止行为明示修饰语核对
-/
def check_9c6fca3bdf23_13 : Rule :=
  ⟨"供电、供水、供气、电信等公用事业企业，", .ban, (some "擅自"), "提高", "政府定价或者超出政府指导价规定的幅度制定价格"⟩
theorem rule_9c6fca3bdf23_13 (e : Evidence) :
    review check_9c6fca3bdf23_13 e = .fulfilled ∨ review check_9c6fca3bdf23_13 e = .exercised ∨
      review check_9c6fca3bdf23_13 e = .prohibited ↔ occurred check_9c6fca3bdf23_13 e :=
  event_iff check_9c6fca3bdf23_13 e
example : tests check_9c6fca3bdf23_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第十八条（节选）　行政机关的工作人员，不得接受被检查企业的馈赠，
禁止行为与对象同案核对
-/
def check_9c6fca3bdf23_18 : Rule :=
  ⟨"行政机关的工作人员，", .ban, none, "接受", "被检查企业的馈赠"⟩
theorem rule_9c6fca3bdf23_18 (e : Evidence) :
    review check_9c6fca3bdf23_18 e = .fulfilled ∨ review check_9c6fca3bdf23_18 e = .exercised ∨
      review check_9c6fca3bdf23_18 e = .prohibited ↔ occurred check_9c6fca3bdf23_18 e :=
  event_iff check_9c6fca3bdf23_18 e
example : tests check_9c6fca3bdf23_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第二十条（节选）　任何单位和个人对违法增加企业负担的行为，可以进行投诉、举报。
可选行为及其限定核对
-/
def check_9c6fca3bdf23_20 : Rule :=
  ⟨"任何单位和个人对违法增加企业负担的行为，", .option, none, "进行", "投诉、举报"⟩
theorem rule_9c6fca3bdf23_20 (e : Evidence) :
    review check_9c6fca3bdf23_20 e = .fulfilled ∨ review check_9c6fca3bdf23_20 e = .exercised ∨
      review check_9c6fca3bdf23_20 e = .prohibited ↔ occurred check_9c6fca3bdf23_20 e :=
  event_iff check_9c6fca3bdf23_20 e
example : tests check_9c6fca3bdf23_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第七条（节选）　预拌混凝土生产企业和水泥制品生产企业，应当使用散装水泥。
正向行为及其限定核对
-/
def check_e9342f51833b_7 : Rule :=
  ⟨"预拌混凝土生产企业和水泥制品生产企业，", .duty, none, "使用", "散装水泥"⟩
theorem rule_e9342f51833b_7 (e : Evidence) :
    review check_e9342f51833b_7 e = .fulfilled ∨ review check_e9342f51833b_7 e = .exercised ∨
      review check_e9342f51833b_7 e = .prohibited ↔ occurred check_e9342f51833b_7 e :=
  event_iff check_e9342f51833b_7 e
example : tests check_e9342f51833b_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第二十二条（节选）　光盘复制企业接受复制委托时，委托单位提供的每份光盘复制委托书只能一次性用于一种光盘的复制，不得用于成系列节目光盘的复制。
禁止行为与对象同案核对
-/
def check_246ea1019564_22 : Rule :=
  ⟨"光盘复制企业接受复制委托时，委托单位提供的每份光盘复制委托书只能一次性用于一种光盘的复制，", .ban, none, "用于", "成系列节目光盘的复制"⟩
theorem rule_246ea1019564_22 (e : Evidence) :
    review check_246ea1019564_22 e = .fulfilled ∨ review check_246ea1019564_22 e = .exercised ∨
      review check_246ea1019564_22 e = .prohibited ↔ occurred check_246ea1019564_22 e :=
  event_iff check_246ea1019564_22 e
example : tests check_246ea1019564_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十五条（节选）　负责重点督办的人民代表大会专门委员会或者常务委员会工作委员会应当加强统筹协调，
正向行为及其限定核对
-/
def check_69e05ddb7c53_35 : Rule :=
  ⟨"负责重点督办的人民代表大会专门委员会或者常务委员会工作委员会", .duty, none, "加强", "统筹协调"⟩
theorem rule_69e05ddb7c53_35 (e : Evidence) :
    review check_69e05ddb7c53_35 e = .fulfilled ∨ review check_69e05ddb7c53_35 e = .exercised ∨
      review check_69e05ddb7c53_35 e = .prohibited ↔ occurred check_69e05ddb7c53_35 e :=
  event_iff check_69e05ddb7c53_35 e
example : tests check_69e05ddb7c53_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第四条（节选）　反窃电工作应当实行综合治理，
正向行为及其限定核对
-/
def check_d0bce740ef96_4 : Rule :=
  ⟨"反窃电工作", .duty, none, "实行", "综合治理"⟩
theorem rule_d0bce740ef96_4 (e : Evidence) :
    review check_d0bce740ef96_4 e = .fulfilled ∨ review check_d0bce740ef96_4 e = .exercised ∨
      review check_d0bce740ef96_4 e = .prohibited ↔ occurred check_d0bce740ef96_4 e :=
  event_iff check_d0bce740ef96_4 e
example : tests check_d0bce740ef96_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十七条（节选）　代表候选人及其近亲属不得担任监票人、计票人。
禁止行为与对象同案核对
-/
def check_a29e12877af3_47 : Rule :=
  ⟨"代表候选人及其近亲属", .ban, none, "担任", "监票人、计票人"⟩
theorem rule_a29e12877af3_47 (e : Evidence) :
    review check_a29e12877af3_47 e = .fulfilled ∨ review check_a29e12877af3_47 e = .exercised ∨
      review check_a29e12877af3_47 e = .prohibited ↔ occurred check_a29e12877af3_47 e :=
  event_iff check_a29e12877af3_47 e
example : tests check_a29e12877af3_47 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第九条（节选）　市场开办者向经营者出租或者出售摊位、柜台、场地，可以采取招标或者拍卖、拍租方式。
可选行为及其限定核对
-/
def check_7380a93e5b7d_9 : Rule :=
  ⟨"市场开办者向经营者出租或者出售摊位、柜台、场地，", .option, none, "采取", "招标或者拍卖、拍租方式"⟩
theorem rule_7380a93e5b7d_9 (e : Evidence) :
    review check_7380a93e5b7d_9 e = .fulfilled ∨ review check_7380a93e5b7d_9 e = .exercised ∨
      review check_7380a93e5b7d_9 e = .prohibited ↔ occurred check_7380a93e5b7d_9 e :=
  event_iff check_7380a93e5b7d_9 e
example : tests check_7380a93e5b7d_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十四条（节选）　分期建设的建设工程，应当符合经审定的修建性详细规划或者建设工程设计方案总平面图，
正向行为及其限定核对
-/
def check_e1b3cf9d3cad_54 : Rule :=
  ⟨"分期建设的建设工程，", .duty, none, "符合", "经审定的修建性详细规划或者建设工程设计方案总平面图"⟩
theorem rule_e1b3cf9d3cad_54 (e : Evidence) :
    review check_e1b3cf9d3cad_54 e = .fulfilled ∨ review check_e1b3cf9d3cad_54 e = .exercised ∨
      review check_e1b3cf9d3cad_54 e = .prohibited ↔ occurred check_e1b3cf9d3cad_54 e :=
  event_iff check_e1b3cf9d3cad_54 e
example : tests check_e1b3cf9d3cad_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三条（节选）　开发、利用城市国有土地，进行土地使用权转让、出租、抵押或者用于其他经济活动，均必须依法取得土地使用权。
正向行为及其限定核对
-/
def check_0a05f7f7fd9a_3 : Rule :=
  ⟨"开发、利用城市国有土地，进行土地使用权转让、出租、抵押或者用于其他经济活动，均", .duty, (some "依法"), "取得", "土地使用权"⟩
theorem rule_0a05f7f7fd9a_3 (e : Evidence) :
    review check_0a05f7f7fd9a_3 e = .fulfilled ∨ review check_0a05f7f7fd9a_3 e = .exercised ∨
      review check_0a05f7f7fd9a_3 e = .prohibited ↔ occurred check_0a05f7f7fd9a_3 e :=
  event_iff check_0a05f7f7fd9a_3 e
example : tests check_0a05f7f7fd9a_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第十六条（节选）　房地产开发项目所需土地，必须依法取得国有土地使用权。
正向行为及其限定核对
-/
def check_8f8537c30b88_16 : Rule :=
  ⟨"房地产开发项目所需土地，", .duty, (some "依法"), "取得", "国有土地使用权"⟩
theorem rule_8f8537c30b88_16 (e : Evidence) :
    review check_8f8537c30b88_16 e = .fulfilled ∨ review check_8f8537c30b88_16 e = .exercised ∨
      review check_8f8537c30b88_16 e = .prohibited ↔ occurred check_8f8537c30b88_16 e :=
  event_iff check_8f8537c30b88_16 e
example : tests check_8f8537c30b88_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十八条（节选）　实施城市功能完善，应当优化城市空间结构和功能布局，
正向行为及其限定核对
-/
def check_17ff11528cde_28 : Rule :=
  ⟨"实施城市功能完善，", .duty, none, "优化", "城市空间结构和功能布局"⟩
theorem rule_17ff11528cde_28 (e : Evidence) :
    review check_17ff11528cde_28 e = .fulfilled ∨ review check_17ff11528cde_28 e = .exercised ∨
      review check_17ff11528cde_28 e = .prohibited ↔ occurred check_17ff11528cde_28 e :=
  event_iff check_17ff11528cde_28 e
example : tests check_17ff11528cde_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十九条（节选）　露天装卸物料应当采取密闭或者喷淋等抑尘措施；
正向行为及其限定核对
-/
def check_22c0a992b1de_29 : Rule :=
  ⟨"露天装卸物料", .duty, none, "采取", "密闭或者喷淋等抑尘措施"⟩
theorem rule_22c0a992b1de_29 (e : Evidence) :
    review check_22c0a992b1de_29 e = .fulfilled ∨ review check_22c0a992b1de_29 e = .exercised ∨
      review check_22c0a992b1de_29 e = .prohibited ↔ occurred check_22c0a992b1de_29 e :=
  event_iff check_22c0a992b1de_29 e
example : tests check_22c0a992b1de_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，
禁止行为与对象同案核对
-/
def check_6d7e5fd787dc_2 : Rule :=
  ⟨"任何组织或者个人", .ban, none, "强制", "公民信仰宗教或者不信仰宗教"⟩
theorem rule_6d7e5fd787dc_2 (e : Evidence) :
    review check_6d7e5fd787dc_2 e = .fulfilled ∨ review check_6d7e5fd787dc_2 e = .exercised ∨
      review check_6d7e5fd787dc_2 e = .prohibited ↔ occurred check_6d7e5fd787dc_2 e :=
  event_iff check_6d7e5fd787dc_2 e
example : tests check_6d7e5fd787dc_2 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十八条（节选）　宗教活动场所内不得进行违背社会公德、违背本宗教教义教规的迷信活动，
禁止行为与对象同案核对
-/
def check_6d7e5fd787dc_18 : Rule :=
  ⟨"宗教活动场所内", .ban, none, "进行", "违背社会公德、违背本宗教教义教规的迷信活动"⟩
theorem rule_6d7e5fd787dc_18 (e : Evidence) :
    review check_6d7e5fd787dc_18 e = .fulfilled ∨ review check_6d7e5fd787dc_18 e = .exercised ∨
      review check_6d7e5fd787dc_18 e = .prohibited ↔ occurred check_6d7e5fd787dc_18 e :=
  event_iff check_6d7e5fd787dc_18 e
example : tests check_6d7e5fd787dc_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十五条（节选）　开展安全生产、生态环境、产品质量等方面的检查应当加强综合统筹协调，
正向行为及其限定核对
-/
def check_287fae14f6aa_25 : Rule :=
  ⟨"开展安全生产、生态环境、产品质量等方面的检查", .duty, none, "加强", "综合统筹协调"⟩
theorem rule_287fae14f6aa_25 (e : Evidence) :
    review check_287fae14f6aa_25 e = .fulfilled ∨ review check_287fae14f6aa_25 e = .exercised ∨
      review check_287fae14f6aa_25 e = .prohibited ↔ occurred check_287fae14f6aa_25 e :=
  event_iff check_287fae14f6aa_25 e
example : tests check_287fae14f6aa_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十条（节选）　电影、电视的字幕及其他公示性的文字，应当使用规范汉字。
正向行为及其限定核对
-/
def check_5347b250296c_10 : Rule :=
  ⟨"电影、电视的字幕及其他公示性的文字，", .duty, none, "使用", "规范汉字"⟩
theorem rule_5347b250296c_10 (e : Evidence) :
    review check_5347b250296c_10 e = .fulfilled ∨ review check_5347b250296c_10 e = .exercised ∨
      review check_5347b250296c_10 e = .prohibited ↔ occurred check_5347b250296c_10 e :=
  event_iff check_5347b250296c_10 e
example : tests check_5347b250296c_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十五条（节选）　各类名称牌、指示牌、标志牌、招牌、标语、公务印章、电子屏幕等用字，应当使用规范汉字。
正向行为及其限定核对
-/
def check_5347b250296c_15 : Rule :=
  ⟨"各类名称牌、指示牌、标志牌、招牌、标语、公务印章、电子屏幕等用字，", .duty, none, "使用", "规范汉字"⟩
theorem rule_5347b250296c_15 (e : Evidence) :
    review check_5347b250296c_15 e = .fulfilled ∨ review check_5347b250296c_15 e = .exercised ∨
      review check_5347b250296c_15 e = .prohibited ↔ occurred check_5347b250296c_15 e :=
  event_iff check_5347b250296c_15 e
example : tests check_5347b250296c_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十四条（节选）　对在国家通用语言文字工作中做出显著成绩的组织和个人，各级人民政府或者有关主管部门应当予以表彰、奖励。
正向行为及其限定核对
-/
def check_5347b250296c_24 : Rule :=
  ⟨"对在国家通用语言文字工作中做出显著成绩的组织和个人，各级人民政府或者有关主管部门", .duty, none, "予以", "表彰、奖励"⟩
theorem rule_5347b250296c_24 (e : Evidence) :
    review check_5347b250296c_24 e = .fulfilled ∨ review check_5347b250296c_24 e = .exercised ∨
      review check_5347b250296c_24 e = .prohibited ↔ occurred check_5347b250296c_24 e :=
  event_iff check_5347b250296c_24 e
example : tests check_5347b250296c_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十条（节选）　耕地开垦应当符合自然规律和经济规律，
正向行为及其限定核对
-/
def check_a99591739121_20 : Rule :=
  ⟨"耕地开垦", .duty, none, "符合", "自然规律和经济规律"⟩
theorem rule_a99591739121_20 (e : Evidence) :
    review check_a99591739121_20 e = .fulfilled ∨ review check_a99591739121_20 e = .exercised ∨
      review check_a99591739121_20 e = .prohibited ↔ occurred check_a99591739121_20 e :=
  event_iff check_a99591739121_20 e
example : tests check_a99591739121_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十七条（节选）　在夫妻共同财产、家庭共有财产关系中，不得侵害妇女依法享有的权益。
禁止行为与对象同案核对
-/
def check_59500a935225_37 : Rule :=
  ⟨"在夫妻共同财产、家庭共有财产关系中，", .ban, none, "侵害", "妇女依法享有的权益"⟩
theorem rule_59500a935225_37 (e : Evidence) :
    review check_59500a935225_37 e = .fulfilled ∨ review check_59500a935225_37 e = .exercised ∨
      review check_59500a935225_37 e = .prohibited ↔ occurred check_59500a935225_37 e :=
  event_iff check_59500a935225_37 e
example : tests check_59500a935225_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十五条（节选）　离婚冷静期、离婚诉讼期间和婚姻关系依法解除后，任何人不得干扰女方以及共同生活的家庭成员的正常生活，
禁止行为与对象同案核对
-/
def check_59500a935225_45 : Rule :=
  ⟨"离婚冷静期、离婚诉讼期间和婚姻关系依法解除后，任何人", .ban, none, "干扰", "女方以及共同生活的家庭成员的正常生活"⟩
theorem rule_59500a935225_45 (e : Evidence) :
    review check_59500a935225_45 e = .fulfilled ∨ review check_59500a935225_45 e = .exercised ∨
      review check_59500a935225_45 e = .prohibited ↔ occurred check_59500a935225_45 e :=
  event_iff check_59500a935225_45 e
example : tests check_59500a935225_45 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十条（节选）　企业行政主要负责人及其近亲属不得作为本企业工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_3d0fd4af6e80_10 : Rule :=
  ⟨"企业行政主要负责人及其近亲属", .ban, none, "作为", "本企业工会委员会成员的人选"⟩
theorem rule_3d0fd4af6e80_10 (e : Evidence) :
    review check_3d0fd4af6e80_10 e = .fulfilled ∨ review check_3d0fd4af6e80_10 e = .exercised ∨
      review check_3d0fd4af6e80_10 e = .prohibited ↔ occurred check_3d0fd4af6e80_10 e :=
  event_iff check_3d0fd4af6e80_10 e
example : tests check_3d0fd4af6e80_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十九条（节选）　企业欠缴的工会经费，应当纳入企业破产清偿序列。
正向行为及其限定核对
-/
def check_3d0fd4af6e80_39 : Rule :=
  ⟨"企业欠缴的工会经费，", .duty, none, "纳入", "企业破产清偿序列"⟩
theorem rule_3d0fd4af6e80_39 (e : Evidence) :
    review check_3d0fd4af6e80_39 e = .fulfilled ∨ review check_3d0fd4af6e80_39 e = .exercised ∨
      review check_3d0fd4af6e80_39 e = .prohibited ↔ occurred check_3d0fd4af6e80_39 e :=
  event_iff check_3d0fd4af6e80_39 e
example : tests check_3d0fd4af6e80_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十二条（节选）　对退休的归侨职工应当给予生活补助，
正向行为及其限定核对
-/
def check_4fac66943432_12 : Rule :=
  ⟨"对退休的归侨职工", .duty, none, "给予", "生活补助"⟩
theorem rule_4fac66943432_12 (e : Evidence) :
    review check_4fac66943432_12 e = .fulfilled ∨ review check_4fac66943432_12 e = .exercised ∨
      review check_4fac66943432_12 e = .prohibited ↔ occurred check_4fac66943432_12 e :=
  event_iff check_4fac66943432_12 e
example : tests check_4fac66943432_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第二十四条（节选）　设立慈善信托、确定慈善信托受托人和监察人，应当采取信托合同、书面遗嘱或者法律、行政法规规定的其他书面形式。
正向行为及其限定核对
-/
def check_b7594f51f245_24 : Rule :=
  ⟨"设立慈善信托、确定慈善信托受托人和监察人，", .duty, none, "采取", "信托合同、书面遗嘱或者法律、行政法规规定的其他书面形式"⟩
theorem rule_b7594f51f245_24 (e : Evidence) :
    review check_b7594f51f245_24 e = .fulfilled ∨ review check_b7594f51f245_24 e = .exercised ∨
      review check_b7594f51f245_24 e = .prohibited ↔ occurred check_b7594f51f245_24 e :=
  event_iff check_b7594f51f245_24 e
example : tests check_b7594f51f245_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十四条（节选）　开展慈善服务，应当尊重受益人、志愿者的人格尊严，
正向行为及其限定核对
-/
def check_b7594f51f245_34 : Rule :=
  ⟨"开展慈善服务，", .duty, none, "尊重", "受益人、志愿者的人格尊严"⟩
theorem rule_b7594f51f245_34 (e : Evidence) :
    review check_b7594f51f245_34 e = .fulfilled ∨ review check_b7594f51f245_34 e = .exercised ∨
      review check_b7594f51f245_34 e = .prohibited ↔ occurred check_b7594f51f245_34 e :=
  event_iff check_b7594f51f245_34 e
example : tests check_b7594f51f245_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十六条（节选）　收养婴儿的福利机构和幼儿园、托育机构应当具备基本卫生条件，
正向行为及其限定核对
-/
def check_930992925cd6_16 : Rule :=
  ⟨"收养婴儿的福利机构和幼儿园、托育机构", .duty, none, "具备", "基本卫生条件"⟩
theorem rule_930992925cd6_16 (e : Evidence) :
    review check_930992925cd6_16 e = .fulfilled ∨ review check_930992925cd6_16 e = .exercised ∨
      review check_930992925cd6_16 e = .prohibited ↔ occurred check_930992925cd6_16 e :=
  event_iff check_930992925cd6_16 e
example : tests check_930992925cd6_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第十六条（节选）　气象主管机构所属的气象台站应当采用先进的气象科学技术，
正向行为及其限定核对
-/
def check_f9cd050fb1b9_16 : Rule :=
  ⟨"气象主管机构所属的气象台站", .duty, none, "采用", "先进的气象科学技术"⟩
theorem rule_f9cd050fb1b9_16 (e : Evidence) :
    review check_f9cd050fb1b9_16 e = .fulfilled ∨ review check_f9cd050fb1b9_16 e = .exercised ∨
      review check_f9cd050fb1b9_16 e = .prohibited ↔ occurred check_f9cd050fb1b9_16 e :=
  event_iff check_f9cd050fb1b9_16 e
example : tests check_f9cd050fb1b9_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十二条（节选）　编制水土保持规划，应当采取座谈会、论证会、听证会或者发布信息、印发调查问卷等多种形式征求专家和公众的意见。
正向行为及其限定核对
-/
def check_9635c3aa9001_12 : Rule :=
  ⟨"编制水土保持规划，", .duty, none, "采取", "座谈会、论证会、听证会或者发布信息、印发调查问卷等多种形式征求专家和公众的意见"⟩
theorem rule_9635c3aa9001_12 (e : Evidence) :
    review check_9635c3aa9001_12 e = .fulfilled ∨ review check_9635c3aa9001_12 e = .exercised ∨
      review check_9635c3aa9001_12 e = .prohibited ↔ occurred check_9635c3aa9001_12 e :=
  event_iff check_9635c3aa9001_12 e
example : tests check_9635c3aa9001_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十九条（节选）　使用水土保持经费进行小流域水土流失治理的，应当实行项目审批制度，
正向行为及其限定核对
-/
def check_9635c3aa9001_29 : Rule :=
  ⟨"使用水土保持经费进行小流域水土流失治理的，", .duty, none, "实行", "项目审批制度"⟩
theorem rule_9635c3aa9001_29 (e : Evidence) :
    review check_9635c3aa9001_29 e = .fulfilled ∨ review check_9635c3aa9001_29 e = .exercised ∨
      review check_9635c3aa9001_29 e = .prohibited ↔ occurred check_9635c3aa9001_29 e :=
  event_iff check_9635c3aa9001_29 e
example : tests check_9635c3aa9001_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三条（节选）　消费者合法权益的保护应当实行国家保护、经营者自律和社会监督相结合的原则。
正向行为及其限定核对
-/
def check_35382b1984c0_3 : Rule :=
  ⟨"消费者合法权益的保护", .duty, none, "实行", "国家保护、经营者自律和社会监督相结合的原则"⟩
theorem rule_35382b1984c0_3 (e : Evidence) :
    review check_35382b1984c0_3 e = .fulfilled ∨ review check_35382b1984c0_3 e = .exercised ∨
      review check_35382b1984c0_3 e = .prohibited ↔ occurred check_35382b1984c0_3 e :=
  event_iff check_35382b1984c0_3 e
example : tests check_35382b1984c0_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第四十条（节选）　演出业经营者应当保证演出的演员、节目、时间、场地等与广告宣传一致，
正向行为及其限定核对
-/
def check_35382b1984c0_40 : Rule :=
  ⟨"演出业经营者", .duty, none, "保证", "演出的演员、节目、时间、场地等与广告宣传一致"⟩
theorem rule_35382b1984c0_40 (e : Evidence) :
    review check_35382b1984c0_40 e = .fulfilled ∨ review check_35382b1984c0_40 e = .exercised ∨
      review check_35382b1984c0_40 e = .prohibited ↔ occurred check_35382b1984c0_40 e :=
  event_iff check_35382b1984c0_40 e
example : tests check_35382b1984c0_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十八条（节选）　煤矿企业工会应当依法维护职工的合法权益，
正向行为及其限定核对
-/
def check_837e4969f6ce_18 : Rule :=
  ⟨"煤矿企业工会", .duty, (some "依法"), "维护", "职工的合法权益"⟩
theorem rule_837e4969f6ce_18 (e : Evidence) :
    review check_837e4969f6ce_18 e = .fulfilled ∨ review check_837e4969f6ce_18 e = .exercised ∨
      review check_837e4969f6ce_18 e = .prohibited ↔ occurred check_837e4969f6ce_18 e :=
  event_iff check_837e4969f6ce_18 e
example : tests check_837e4969f6ce_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三条（节选）　矿山安全工作必须贯彻安全第一、预防为主的方针，
正向行为及其限定核对
-/
def check_ff68e9000a86_3 : Rule :=
  ⟨"矿山安全工作", .duty, none, "贯彻", "安全第一、预防为主的方针"⟩
theorem rule_ff68e9000a86_3 (e : Evidence) :
    review check_ff68e9000a86_3 e = .fulfilled ∨ review check_ff68e9000a86_3 e = .exercised ∨
      review check_ff68e9000a86_3 e = .prohibited ↔ occurred check_ff68e9000a86_3 e :=
  event_iff check_ff68e9000a86_3 e
example : tests check_ff68e9000a86_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十二条（节选）　红十字会应当参与输血献血的组织、宣传工作，
正向行为及其限定核对
-/
def check_161d08e058a3_12 : Rule :=
  ⟨"红十字会", .duty, none, "参与", "输血献血的组织、宣传工作"⟩
theorem rule_161d08e058a3_12 (e : Evidence) :
    review check_161d08e058a3_12 e = .fulfilled ∨ review check_161d08e058a3_12 e = .exercised ∨
      review check_161d08e058a3_12 e = .prohibited ↔ occurred check_161d08e058a3_12 e :=
  event_iff check_161d08e058a3_12 e
example : tests check_161d08e058a3_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十四条（节选）　红十字会对在红十字工作中做出显著成绩的单位、红十字会会员及工作人员，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_161d08e058a3_24 : Rule :=
  ⟨"红十字会对在红十字工作中做出显著成绩的单位、红十字会会员及工作人员，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_161d08e058a3_24 (e : Evidence) :
    review check_161d08e058a3_24 e = .fulfilled ∨ review check_161d08e058a3_24 e = .exercised ∨
      review check_161d08e058a3_24 e = .prohibited ↔ occurred check_161d08e058a3_24 e :=
  event_iff check_161d08e058a3_24 e
example : tests check_161d08e058a3_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十一条（节选）　赡养人应当保障老年人的衣、食、住、医、行等基本生活需求。
正向行为及其限定核对
-/
def check_a0a3e8b3a550_11 : Rule :=
  ⟨"赡养人", .duty, none, "保障", "老年人的衣、食、住、医、行等基本生活需求"⟩
theorem rule_a0a3e8b3a550_11 (e : Evidence) :
    review check_a0a3e8b3a550_11 e = .fulfilled ∨ review check_a0a3e8b3a550_11 e = .exercised ∨
      review check_a0a3e8b3a550_11 e = .prohibited ↔ occurred check_a0a3e8b3a550_11 e :=
  event_iff check_a0a3e8b3a550_11 e
example : tests check_a0a3e8b3a550_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十二条（节选）　专门为老年人建设的居住建筑或者居住社区，应当符合老年人居住建筑设计标准，
正向行为及其限定核对
-/
def check_a0a3e8b3a550_52 : Rule :=
  ⟨"专门为老年人建设的居住建筑或者居住社区，", .duty, none, "符合", "老年人居住建筑设计标准"⟩
theorem rule_a0a3e8b3a550_52 (e : Evidence) :
    review check_a0a3e8b3a550_52 e = .fulfilled ∨ review check_a0a3e8b3a550_52 e = .exercised ∨
      review check_a0a3e8b3a550_52 e = .prohibited ↔ occurred check_a0a3e8b3a550_52 e :=
  event_iff check_a0a3e8b3a550_52 e
example : tests check_a0a3e8b3a550_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十条（节选）　城市公共汽车行经高速公路或者行驶出城市规划区的，车辆技术等级、类型等级应当达到国家规定的有关标准，
正向行为及其限定核对
-/
def check_618dfc6ecd17_40 : Rule :=
  ⟨"城市公共汽车行经高速公路或者行驶出城市规划区的，车辆技术等级、类型等级", .duty, none, "达到", "国家规定的有关标准"⟩
theorem rule_618dfc6ecd17_40 (e : Evidence) :
    review check_618dfc6ecd17_40 e = .fulfilled ∨ review check_618dfc6ecd17_40 e = .exercised ∨
      review check_618dfc6ecd17_40 e = .prohibited ↔ occurred check_618dfc6ecd17_40 e :=
  event_iff check_618dfc6ecd17_40 e
example : tests check_618dfc6ecd17_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十六条（节选）　经营者必须服从水行政主管部门的统一管理和有关的人民政府防汛指挥机构的指挥调度，
正向行为及其限定核对
-/
def check_b5d1a5ca8b9e_36 : Rule :=
  ⟨"经营者", .duty, none, "服从", "水行政主管部门的统一管理和有关的人民政府防汛指挥机构的指挥调度"⟩
theorem rule_b5d1a5ca8b9e_36 (e : Evidence) :
    review check_b5d1a5ca8b9e_36 e = .fulfilled ∨ review check_b5d1a5ca8b9e_36 e = .exercised ∨
      review check_b5d1a5ca8b9e_36 e = .prohibited ↔ occurred check_b5d1a5ca8b9e_36 e :=
  event_iff check_b5d1a5ca8b9e_36 e
example : tests check_b5d1a5ca8b9e_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第二十九条（节选）　家畜定点屠宰企业对未及时出厂（点）的家畜产品，应当采取冷冻或者冷藏等必要措施予以储存。
正向行为及其限定核对
-/
def check_8049c53ef6ec_29 : Rule :=
  ⟨"家畜定点屠宰企业对未及时出厂（点）的家畜产品，", .duty, none, "采取", "冷冻或者冷藏等必要措施予以储存"⟩
theorem rule_8049c53ef6ec_29 (e : Evidence) :
    review check_8049c53ef6ec_29 e = .fulfilled ∨ review check_8049c53ef6ec_29 e = .exercised ∨
      review check_8049c53ef6ec_29 e = .prohibited ↔ occurred check_8049c53ef6ec_29 e :=
  event_iff check_8049c53ef6ec_29 e
example : tests check_8049c53ef6ec_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三十条（节选）　对在民族团结进步事业中做出突出成绩和贡献的单位、公民，各级人民政府应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_6cb481994a2c_30 : Rule :=
  ⟨"对在民族团结进步事业中做出突出成绩和贡献的单位、公民，各级人民政府", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_6cb481994a2c_30 (e : Evidence) :
    review check_6cb481994a2c_30 e = .fulfilled ∨ review check_6cb481994a2c_30 e = .exercised ∨
      review check_6cb481994a2c_30 e = .prohibited ↔ occurred check_6cb481994a2c_30 e :=
  event_iff check_6cb481994a2c_30 e
example : tests check_6cb481994a2c_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第二十二条（节选）　各级价格检查机构应当采取公布举报电话等方式方便群众举报。
正向行为及其限定核对
-/
def check_c771d5297f5d_22 : Rule :=
  ⟨"各级价格检查机构", .duty, none, "采取", "公布举报电话等方式方便群众举报"⟩
theorem rule_c771d5297f5d_22 (e : Evidence) :
    review check_c771d5297f5d_22 e = .fulfilled ∨ review check_c771d5297f5d_22 e = .exercised ∨
      review check_c771d5297f5d_22 e = .prohibited ↔ occurred check_c771d5297f5d_22 e :=
  event_iff check_c771d5297f5d_22 e
example : tests check_c771d5297f5d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十六条（节选）　开发区的设立、升级、名称变更、规划面积或者区位调整，应当具备国家和省规定的相应条件。
正向行为及其限定核对
-/
def check_6acfc96cd556_16 : Rule :=
  ⟨"开发区的设立、升级、名称变更、规划面积或者区位调整，", .duty, none, "具备", "国家和省规定的相应条件"⟩
theorem rule_6acfc96cd556_16 (e : Evidence) :
    review check_6acfc96cd556_16 e = .fulfilled ∨ review check_6acfc96cd556_16 e = .exercised ∨
      review check_6acfc96cd556_16 e = .prohibited ↔ occurred check_6acfc96cd556_16 e :=
  event_iff check_6acfc96cd556_16 e
example : tests check_6acfc96cd556_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第七条（节选）　户外广告使用的语言文字、汉语拼音、计量单位等应当符合国家规定，
正向行为及其限定核对
-/
def check_c1007b3c4dc5_7 : Rule :=
  ⟨"户外广告使用的语言文字、汉语拼音、计量单位等", .duty, none, "符合", "国家规定"⟩
theorem rule_c1007b3c4dc5_7 (e : Evidence) :
    review check_c1007b3c4dc5_7 e = .fulfilled ∨ review check_c1007b3c4dc5_7 e = .exercised ∨
      review check_c1007b3c4dc5_7 e = .prohibited ↔ occurred check_c1007b3c4dc5_7 e :=
  event_iff check_c1007b3c4dc5_7 e
example : tests check_c1007b3c4dc5_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第十六条（节选）　技术贸易机构可以进行有偿技术中介服务，
可选行为及其限定核对
-/
def check_36dcc2842532_16 : Rule :=
  ⟨"技术贸易机构", .option, none, "进行", "有偿技术中介服务"⟩
theorem rule_36dcc2842532_16 (e : Evidence) :
    review check_36dcc2842532_16 e = .fulfilled ∨ review check_36dcc2842532_16 e = .exercised ∨
      review check_36dcc2842532_16 e = .prohibited ↔ occurred check_36dcc2842532_16 e :=
  event_iff check_36dcc2842532_16 e
example : tests check_36dcc2842532_16 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三条（节选）　无线电管理工作应当贯彻科学管理、保护资源、保障安全、促进发展的方针。
正向行为及其限定核对
-/
def check_7afb6123e475_3 : Rule :=
  ⟨"无线电管理工作", .duty, none, "贯彻", "科学管理、保护资源、保障安全、促进发展的方针"⟩
theorem rule_7afb6123e475_3 (e : Evidence) :
    review check_7afb6123e475_3 e = .fulfilled ∨ review check_7afb6123e475_3 e = .exercised ∨
      review check_7afb6123e475_3 e = .prohibited ↔ occurred check_7afb6123e475_3 e :=
  event_iff check_7afb6123e475_3 e
example : tests check_7afb6123e475_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二十一条（节选）　110、119、120、122等紧急呼叫系统应当具备文字信息传送和语音呼叫功能，
正向行为及其限定核对
-/
def check_5a223fca4f85_21 : Rule :=
  ⟨"110、119、120、122等紧急呼叫系统", .duty, none, "具备", "文字信息传送和语音呼叫功能"⟩
theorem rule_5a223fca4f85_21 (e : Evidence) :
    review check_5a223fca4f85_21 e = .fulfilled ∨ review check_5a223fca4f85_21 e = .exercised ∨
      review check_5a223fca4f85_21 e = .prohibited ↔ occurred check_5a223fca4f85_21 e :=
  event_iff check_5a223fca4f85_21 e
example : tests check_5a223fca4f85_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第八条（节选）　共同生活的其他成年家庭成员应当协助未成年人的父母或者其他监护人抚养、教育和保护未成年人。
正向行为及其限定核对
-/
def check_83579ad42747_8 : Rule :=
  ⟨"共同生活的其他成年家庭成员", .duty, none, "协助", "未成年人的父母或者其他监护人抚养、教育和保护未成年人"⟩
theorem rule_83579ad42747_8 (e : Evidence) :
    review check_83579ad42747_8 e = .fulfilled ∨ review check_83579ad42747_8 e = .exercised ∨
      review check_83579ad42747_8 e = .prohibited ↔ occurred check_83579ad42747_8 e :=
  event_iff check_83579ad42747_8 e
example : tests check_83579ad42747_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十八条（节选）　林产品标识应当使用规范的简体中文。
正向行为及其限定核对
-/
def check_cf7acbb8e847_28 : Rule :=
  ⟨"林产品标识", .duty, none, "使用", "规范的简体中文"⟩
theorem rule_cf7acbb8e847_28 (e : Evidence) :
    review check_cf7acbb8e847_28 e = .fulfilled ∨ review check_cf7acbb8e847_28 e = .exercised ∨
      review check_cf7acbb8e847_28 e = .prohibited ↔ occurred check_cf7acbb8e847_28 e :=
  event_iff check_cf7acbb8e847_28 e
example : tests check_cf7acbb8e847_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十二条（节选）　抽取的样品应当委托具有相应资质的检验检测机构检验。
正向行为及其限定核对
-/
def check_cf7acbb8e847_32 : Rule :=
  ⟨"抽取的样品", .duty, none, "委托", "具有相应资质的检验检测机构检验"⟩
theorem rule_cf7acbb8e847_32 (e : Evidence) :
    review check_cf7acbb8e847_32 e = .fulfilled ∨ review check_cf7acbb8e847_32 e = .exercised ∨
      review check_cf7acbb8e847_32 e = .prohibited ↔ occurred check_cf7acbb8e847_32 e :=
  event_iff check_cf7acbb8e847_32 e
example : tests check_cf7acbb8e847_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十五条（节选）　制定团体标准应当保证各参与主体平等获取相关信息，
正向行为及其限定核对
-/
def check_21da0d8f9015_15 : Rule :=
  ⟨"制定团体标准", .duty, none, "保证", "各参与主体平等获取相关信息"⟩
theorem rule_21da0d8f9015_15 (e : Evidence) :
    review check_21da0d8f9015_15 e = .fulfilled ∨ review check_21da0d8f9015_15 e = .exercised ∨
      review check_21da0d8f9015_15 e = .prohibited ↔ occurred check_21da0d8f9015_15 e :=
  event_iff check_21da0d8f9015_15 e
example : tests check_21da0d8f9015_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十条（节选）　开发区、新区、风景名胜区管理委员会应当确定档案机构或者档案工作人员，
正向行为及其限定核对
-/
def check_df63097d177b_10 : Rule :=
  ⟨"开发区、新区、风景名胜区管理委员会", .duty, none, "确定", "档案机构或者档案工作人员"⟩
theorem rule_df63097d177b_10 (e : Evidence) :
    review check_df63097d177b_10 e = .fulfilled ∨ review check_df63097d177b_10 e = .exercised ∨
      review check_df63097d177b_10 e = .prohibited ↔ occurred check_df63097d177b_10 e :=
  event_iff check_df63097d177b_10 e
example : tests check_df63097d177b_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第三十二条（节选）　森林公园管理机构开发利用森林风景资源，应当做好森林公园的环境保护和管理工作。
正向行为及其限定核对
-/
def check_afc61c98027f_32 : Rule :=
  ⟨"森林公园管理机构开发利用森林风景资源，", .duty, none, "做好", "森林公园的环境保护和管理工作"⟩
theorem rule_afc61c98027f_32 (e : Evidence) :
    review check_afc61c98027f_32 e = .fulfilled ∨ review check_afc61c98027f_32 e = .exercised ∨
      review check_afc61c98027f_32 e = .prohibited ↔ occurred check_afc61c98027f_32 e :=
  event_iff check_afc61c98027f_32 e
example : tests check_afc61c98027f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第三十条（节选）　国有、集体森林资源的转让应当进行森林资源资产评估，
正向行为及其限定核对
-/
def check_9b197cccc512_30 : Rule :=
  ⟨"国有、集体森林资源的转让", .duty, none, "进行", "森林资源资产评估"⟩
theorem rule_9b197cccc512_30 (e : Evidence) :
    review check_9b197cccc512_30 e = .fulfilled ∨ review check_9b197cccc512_30 e = .exercised ∨
      review check_9b197cccc512_30 e = .prohibited ↔ occurred check_9b197cccc512_30 e :=
  event_iff check_9b197cccc512_30 e
example : tests check_9b197cccc512_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第四十条（节选）　省人民政府林业主管部门所属的航空护林机构应当做好航空护林规划的拟定和实施、航空灭火的组织和协调以及相关飞行的管理和保障工作。
正向行为及其限定核对
-/
def check_06fceebdb4c2_40 : Rule :=
  ⟨"省人民政府林业主管部门所属的航空护林机构", .duty, none, "做好", "航空护林规划的拟定和实施、航空灭火的组织和协调以及相关飞行的管理和保障工作"⟩
theorem rule_06fceebdb4c2_40 (e : Evidence) :
    review check_06fceebdb4c2_40 e = .fulfilled ∨ review check_06fceebdb4c2_40 e = .exercised ∨
      review check_06fceebdb4c2_40 e = .prohibited ↔ occurred check_06fceebdb4c2_40 e :=
  event_iff check_06fceebdb4c2_40 e
example : tests check_06fceebdb4c2_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十六条（节选）　对有经济困难或者其他原因确需法律援助或者司法救助的残疾人，当地法律援助机构应当依法提供法律援助，
正向行为及其限定核对
-/
def check_2d81521eaaf1_46 : Rule :=
  ⟨"对有经济困难或者其他原因确需法律援助或者司法救助的残疾人，当地法律援助机构", .duty, (some "依法"), "提供", "法律援助"⟩
theorem rule_2d81521eaaf1_46 (e : Evidence) :
    review check_2d81521eaaf1_46 e = .fulfilled ∨ review check_2d81521eaaf1_46 e = .exercised ∨
      review check_2d81521eaaf1_46 e = .prohibited ↔ occurred check_2d81521eaaf1_46 e :=
  event_iff check_2d81521eaaf1_46 e
example : tests check_2d81521eaaf1_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第十四条（节选）　气候资源保护和利用应当符合气候资源保护和利用规划，
正向行为及其限定核对
-/
def check_0e237a72c83b_14 : Rule :=
  ⟨"气候资源保护和利用", .duty, none, "符合", "气候资源保护和利用规划"⟩
theorem rule_0e237a72c83b_14 (e : Evidence) :
    review check_0e237a72c83b_14 e = .fulfilled ∨ review check_0e237a72c83b_14 e = .exercised ∨
      review check_0e237a72c83b_14 e = .prohibited ↔ occurred check_0e237a72c83b_14 e :=
  event_iff check_0e237a72c83b_14 e
example : tests check_0e237a72c83b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第四十二条（节选）　取水单位和个人提出的取水许可申请，应当符合本省行业用水定额。
正向行为及其限定核对
-/
def check_a0bbe7789089_42 : Rule :=
  ⟨"取水单位和个人提出的取水许可申请，", .duty, none, "符合", "本省行业用水定额"⟩
theorem rule_a0bbe7789089_42 (e : Evidence) :
    review check_a0bbe7789089_42 e = .fulfilled ∨ review check_a0bbe7789089_42 e = .exercised ∨
      review check_a0bbe7789089_42 e = .prohibited ↔ occurred check_a0bbe7789089_42 e :=
  event_iff check_a0bbe7789089_42 e
example : tests check_a0bbe7789089_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十三条（节选）　从事港口经营、水路运输经营活动，应当依法取得经营许可，
正向行为及其限定核对
-/
def check_44737141bb83_23 : Rule :=
  ⟨"从事港口经营、水路运输经营活动，", .duty, (some "依法"), "取得", "经营许可"⟩
theorem rule_44737141bb83_23 (e : Evidence) :
    review check_44737141bb83_23 e = .fulfilled ∨ review check_44737141bb83_23 e = .exercised ∨
      review check_44737141bb83_23 e = .prohibited ↔ occurred check_44737141bb83_23 e :=
  event_iff check_44737141bb83_23 e
example : tests check_44737141bb83_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第六条（节选）　自动监测设备生产者和销售者，应当保证其生产和销售的自动监测设备安全可靠，
正向行为及其限定核对
-/
def check_323badb83ed1_6 : Rule :=
  ⟨"自动监测设备生产者和销售者，", .duty, none, "保证", "其生产和销售的自动监测设备安全可靠"⟩
theorem rule_323badb83ed1_6 (e : Evidence) :
    review check_323badb83ed1_6 e = .fulfilled ∨ review check_323badb83ed1_6 e = .exercised ∨
      review check_323badb83ed1_6 e = .prohibited ↔ occurred check_323badb83ed1_6 e :=
  event_iff check_323badb83ed1_6 e
example : tests check_323badb83ed1_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十三条（节选）　排污单位和接受委托的运行维护机构应当共同保证自动监测设备正常运行。
正向行为及其限定核对
-/
def check_323badb83ed1_13 : Rule :=
  ⟨"排污单位和接受委托的运行维护机构", .duty, (some "共同"), "保证", "自动监测设备正常运行"⟩
theorem rule_323badb83ed1_13 (e : Evidence) :
    review check_323badb83ed1_13 e = .fulfilled ∨ review check_323badb83ed1_13 e = .exercised ∨
      review check_323badb83ed1_13 e = .prohibited ↔ occurred check_323badb83ed1_13 e :=
  event_iff check_323badb83ed1_13 e
example : tests check_323badb83ed1_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三条（节选）　开发利用河道的水、土等资源和整治河道、防治水害，应当服从流域综合规划和防洪的总体安排，
正向行为及其限定核对
-/
def check_228549236539_3 : Rule :=
  ⟨"开发利用河道的水、土等资源和整治河道、防治水害，", .duty, none, "服从", "流域综合规划和防洪的总体安排"⟩
theorem rule_228549236539_3 (e : Evidence) :
    review check_228549236539_3 e = .fulfilled ∨ review check_228549236539_3 e = .exercised ∨
      review check_228549236539_3 e = .prohibited ↔ occurred check_228549236539_3 e :=
  event_iff check_228549236539_3 e
example : tests check_228549236539_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十条（节选）　河道的整治与利用以及在河道管理范围内进行建设，应当服从河道的整治规划，
正向行为及其限定核对
-/
def check_228549236539_10 : Rule :=
  ⟨"河道的整治与利用以及在河道管理范围内进行建设，", .duty, none, "服从", "河道的整治规划"⟩
theorem rule_228549236539_10 (e : Evidence) :
    review check_228549236539_10 e = .fulfilled ∨ review check_228549236539_10 e = .exercised ∨
      review check_228549236539_10 e = .prohibited ↔ occurred check_228549236539_10 e :=
  event_iff check_228549236539_10 e
example : tests check_228549236539_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第二十六条（节选）　本条例第五条第二项、第三项、第四项所列人员无正当理由不参加统一组织的法律知识学习的，其所在单位或者上级主管机关应当给予批评、教育，
正向行为及其限定核对
-/
def check_cfff438c4e64_26 : Rule :=
  ⟨"本条例第五条第二项、第三项、第四项所列人员无正当理由不参加统一组织的法律知识学习的，其所在单位或者上级主管机关", .duty, none, "给予", "批评、教育"⟩
theorem rule_cfff438c4e64_26 (e : Evidence) :
    review check_cfff438c4e64_26 e = .fulfilled ∨ review check_cfff438c4e64_26 e = .exercised ∨
      review check_cfff438c4e64_26 e = .prohibited ↔ occurred check_cfff438c4e64_26 e :=
  event_iff check_cfff438c4e64_26 e
example : tests check_cfff438c4e64_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第五条（节选）　在本省行政区域内从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_7233263cad29_5 : Rule :=
  ⟨"在本省行政区域内从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_7233263cad29_5 (e : Evidence) :
    review check_7233263cad29_5 e = .fulfilled ∨ review check_7233263cad29_5 e = .exercised ∨
      review check_7233263cad29_5 e = .prohibited ↔ occurred check_7233263cad29_5 e :=
  event_iff check_7233263cad29_5 e
example : tests check_7233263cad29_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第六条（节选）　建立地理信息系统或者建立与地理信息有关的其他信息系统，应当采用符合国家标准的基础地理信息数据。
正向行为及其限定核对
-/
def check_7233263cad29_6 : Rule :=
  ⟨"建立地理信息系统或者建立与地理信息有关的其他信息系统，", .duty, none, "采用", "符合国家标准的基础地理信息数据"⟩
theorem rule_7233263cad29_6 (e : Evidence) :
    review check_7233263cad29_6 e = .fulfilled ∨ review check_7233263cad29_6 e = .exercised ∨
      review check_7233263cad29_6 e = .prohibited ↔ occurred check_7233263cad29_6 e :=
  event_iff check_7233263cad29_6 e
example : tests check_7233263cad29_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第三十一条（节选）　确需占用或者征收重要湿地的，应当符合土地利用总体规划，
正向行为及其限定核对
-/
def check_017f367cf7cb_31 : Rule :=
  ⟨"确需占用或者征收重要湿地的，", .duty, none, "符合", "土地利用总体规划"⟩
theorem rule_017f367cf7cb_31 (e : Evidence) :
    review check_017f367cf7cb_31 e = .fulfilled ∨ review check_017f367cf7cb_31 e = .exercised ∨
      review check_017f367cf7cb_31 e = .prohibited ↔ occurred check_017f367cf7cb_31 e :=
  event_iff check_017f367cf7cb_31 e
example : tests check_017f367cf7cb_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十七条（节选）　业主交存的专项维修资金属于业主所有，专项用于物业保修期满后物业共用部位和共用设施设备的维修、更新、改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_6f620ce6e5e2_67 : Rule :=
  ⟨"业主交存的专项维修资金属于业主所有，专项用于物业保修期满后物业共用部位和共用设施设备的维修、更新、改造，", .ban, none, "挪作", "他用"⟩
theorem rule_6f620ce6e5e2_67 (e : Evidence) :
    review check_6f620ce6e5e2_67 e = .fulfilled ∨ review check_6f620ce6e5e2_67 e = .exercised ∨
      review check_6f620ce6e5e2_67 e = .prohibited ↔ occurred check_6f620ce6e5e2_67 e :=
  event_iff check_6f620ce6e5e2_67 e
example : tests check_6f620ce6e5e2_67 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十五条（节选）　机关、企业事业单位等的办公场所应当使用有利于保护环境的产品、设备和设施，
正向行为及其限定核对
-/
def check_65e1f07e5d9b_25 : Rule :=
  ⟨"机关、企业事业单位等的办公场所", .duty, none, "使用", "有利于保护环境的产品、设备和设施"⟩
theorem rule_65e1f07e5d9b_25 (e : Evidence) :
    review check_65e1f07e5d9b_25 e = .fulfilled ∨ review check_65e1f07e5d9b_25 e = .exercised ∨
      review check_65e1f07e5d9b_25 e = .prohibited ↔ occurred check_65e1f07e5d9b_25 e :=
  event_iff check_65e1f07e5d9b_25 e
example : tests check_65e1f07e5d9b_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十五条（节选）　生活垃圾处理应当采取先进技术，
正向行为及其限定核对
-/
def check_65e1f07e5d9b_35 : Rule :=
  ⟨"生活垃圾处理", .duty, none, "采取", "先进技术"⟩
theorem rule_65e1f07e5d9b_35 (e : Evidence) :
    review check_65e1f07e5d9b_35 e = .fulfilled ∨ review check_65e1f07e5d9b_35 e = .exercised ∨
      review check_65e1f07e5d9b_35 e = .prohibited ↔ occurred check_65e1f07e5d9b_35 e :=
  event_iff check_65e1f07e5d9b_35 e
example : tests check_65e1f07e5d9b_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第四条（节选）　任何单位或者个人不得破坏电信设施或者妨碍依法进行的电信设施建设和维护活动，
禁止行为与对象同案核对
-/
def check_e12f1ac97a7b_4 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "破坏", "电信设施或者妨碍依法进行的电信设施建设和维护活动"⟩
theorem rule_e12f1ac97a7b_4 (e : Evidence) :
    review check_e12f1ac97a7b_4 e = .fulfilled ∨ review check_e12f1ac97a7b_4 e = .exercised ∨
      review check_e12f1ac97a7b_4 e = .prohibited ↔ occurred check_e12f1ac97a7b_4 e :=
  event_iff check_e12f1ac97a7b_4 e
example : tests check_e12f1ac97a7b_4 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第九条（节选）　下级矿产资源规划应当服从上级矿产资源规划，
正向行为及其限定核对
-/
def check_bf45389dc0e3_9 : Rule :=
  ⟨"下级矿产资源规划", .duty, none, "服从", "上级矿产资源规划"⟩
theorem rule_bf45389dc0e3_9 (e : Evidence) :
    review check_bf45389dc0e3_9 e = .fulfilled ∨ review check_bf45389dc0e3_9 e = .exercised ∨
      review check_bf45389dc0e3_9 e = .prohibited ↔ occurred check_bf45389dc0e3_9 e :=
  event_iff check_bf45389dc0e3_9 e
example : tests check_bf45389dc0e3_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十六条（节选）　车站、机场、码头、公园、游览中心、风景名胜区等公共场所管理单位，应当利用宣传栏、信息橱窗、电子显示屏等载体开展社会科学普及活动。
正向行为及其限定核对
-/
def check_3812f88f3c4d_16 : Rule :=
  ⟨"车站、机场、码头、公园、游览中心、风景名胜区等公共场所管理单位，", .duty, none, "利用", "宣传栏、信息橱窗、电子显示屏等载体开展社会科学普及活动"⟩
theorem rule_3812f88f3c4d_16 (e : Evidence) :
    review check_3812f88f3c4d_16 e = .fulfilled ∨ review check_3812f88f3c4d_16 e = .exercised ∨
      review check_3812f88f3c4d_16 e = .prohibited ↔ occurred check_3812f88f3c4d_16 e :=
  event_iff check_3812f88f3c4d_16 e
example : tests check_3812f88f3c4d_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第五十八条（节选）　各级人民政府及相关部门对社会力量或者社会资金通过捐赠、设立帮扶项目、创办服务机构、提供服务等方式参与禁毒工作，应当依法给予税收减免等优惠。
正向行为及其限定核对
-/
def check_e7b1b9dea823_58 : Rule :=
  ⟨"各级人民政府及相关部门对社会力量或者社会资金通过捐赠、设立帮扶项目、创办服务机构、提供服务等方式参与禁毒工作，", .duty, (some "依法"), "给予", "税收减免等优惠"⟩
theorem rule_e7b1b9dea823_58 (e : Evidence) :
    review check_e7b1b9dea823_58 e = .fulfilled ∨ review check_e7b1b9dea823_58 e = .exercised ∨
      review check_e7b1b9dea823_58 e = .prohibited ↔ occurred check_e7b1b9dea823_58 e :=
  event_iff check_e7b1b9dea823_58 e
example : tests check_e7b1b9dea823_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第七条（节选）　科学技术协会应当推动科普网络和组织建设，
正向行为及其限定核对
-/
def check_3e9b7ef3c1a1_7 : Rule :=
  ⟨"科学技术协会", .duty, none, "推动", "科普网络和组织建设"⟩
theorem rule_3e9b7ef3c1a1_7 (e : Evidence) :
    review check_3e9b7ef3c1a1_7 e = .fulfilled ∨ review check_3e9b7ef3c1a1_7 e = .exercised ∨
      review check_3e9b7ef3c1a1_7 e = .prohibited ↔ occurred check_3e9b7ef3c1a1_7 e :=
  event_iff check_3e9b7ef3c1a1_7 e
example : tests check_3e9b7ef3c1a1_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十八条（节选）　科研项目管理部门和承担单位应当优化科研经费管理，
正向行为及其限定核对
-/
def check_c0971a342a03_58 : Rule :=
  ⟨"科研项目管理部门和承担单位", .duty, none, "优化", "科研经费管理"⟩
theorem rule_c0971a342a03_58 (e : Evidence) :
    review check_c0971a342a03_58 e = .fulfilled ∨ review check_c0971a342a03_58 e = .exercised ∨
      review check_c0971a342a03_58 e = .prohibited ↔ occurred check_c0971a342a03_58 e :=
  event_iff check_c0971a342a03_58 e
example : tests check_c0971a342a03_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第二十条（节选）　考评员可以承担相应职业初级、中级和高级职业资格的考核鉴定工作。
可选行为及其限定核对
-/
def check_1ca409835cf5_20 : Rule :=
  ⟨"考评员", .option, none, "承担", "相应职业初级、中级和高级职业资格的考核鉴定工作"⟩
theorem rule_1ca409835cf5_20 (e : Evidence) :
    review check_1ca409835cf5_20 e = .fulfilled ∨ review check_1ca409835cf5_20 e = .exercised ∨
      review check_1ca409835cf5_20 e = .prohibited ↔ occurred check_1ca409835cf5_20 e :=
  event_iff check_1ca409835cf5_20 e
example : tests check_1ca409835cf5_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十五条（节选）　清产核资和资产评估，应当保证国有资产和集体资产的完整性，
正向行为及其限定核对
-/
def check_05dc7d1961b0_25 : Rule :=
  ⟨"清产核资和资产评估，", .duty, none, "保证", "国有资产和集体资产的完整性"⟩
theorem rule_05dc7d1961b0_25 (e : Evidence) :
    review check_05dc7d1961b0_25 e = .fulfilled ∨ review check_05dc7d1961b0_25 e = .exercised ∨
      review check_05dc7d1961b0_25 e = .prohibited ↔ occurred check_05dc7d1961b0_25 e :=
  event_iff check_05dc7d1961b0_25 e
example : tests check_05dc7d1961b0_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十二条（节选）　经营者在经营商品时，应当保证商品量计量（包括服务计量）的准确，
正向行为及其限定核对
-/
def check_43fb2cfbb66b_22 : Rule :=
  ⟨"经营者在经营商品时，", .duty, none, "保证", "商品量计量（包括服务计量）的准确"⟩
theorem rule_43fb2cfbb66b_22 (e : Evidence) :
    review check_43fb2cfbb66b_22 e = .fulfilled ∨ review check_43fb2cfbb66b_22 e = .exercised ∨
      review check_43fb2cfbb66b_22 e = .prohibited ↔ occurred check_43fb2cfbb66b_22 e :=
  event_iff check_43fb2cfbb66b_22 e
example : tests check_43fb2cfbb66b_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第九条（节选）　工业基本建设和技术改造项目应当优先选择资源综合利用率高、废物排放量少的技术、工艺和设备。
正向行为及其限定核对
-/
def check_2df9c29578e6_9 : Rule :=
  ⟨"工业基本建设和技术改造项目", .duty, (some "优先"), "选择", "资源综合利用率高、废物排放量少的技术、工艺和设备"⟩
theorem rule_2df9c29578e6_9 (e : Evidence) :
    review check_2df9c29578e6_9 e = .fulfilled ∨ review check_2df9c29578e6_9 e = .exercised ∨
      review check_2df9c29578e6_9 e = .prohibited ↔ occurred check_2df9c29578e6_9 e :=
  event_iff check_2df9c29578e6_9 e
example : tests check_2df9c29578e6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第六条（节选）　任何单位和个人都不得损毁邮政设施或者影响邮政设施的正常使用，
禁止行为与对象同案核对
-/
def check_16f0dc247c9c_6 : Rule :=
  ⟨"任何单位和个人都", .ban, none, "损毁", "邮政设施或者影响邮政设施的正常使用"⟩
theorem rule_16f0dc247c9c_6 (e : Evidence) :
    review check_16f0dc247c9c_6 e = .fulfilled ∨ review check_16f0dc247c9c_6 e = .exercised ∨
      review check_16f0dc247c9c_6 e = .prohibited ↔ occurred check_16f0dc247c9c_6 e :=
  event_iff check_16f0dc247c9c_6 e
example : tests check_16f0dc247c9c_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十三条（节选）　地震灾区的任何单位和个人，必须服从当地人民政府抗震救灾指挥机构的统一指挥和调度，
正向行为及其限定核对
-/
def check_ee0c0e3e8790_43 : Rule :=
  ⟨"地震灾区的任何单位和个人，", .duty, none, "服从", "当地人民政府抗震救灾指挥机构的统一指挥和调度"⟩
theorem rule_ee0c0e3e8790_43 (e : Evidence) :
    review check_ee0c0e3e8790_43 e = .fulfilled ∨ review check_ee0c0e3e8790_43 e = .exercised ∨
      review check_ee0c0e3e8790_43 e = .prohibited ↔ occurred check_ee0c0e3e8790_43 e :=
  event_iff check_ee0c0e3e8790_43 e
example : tests check_ee0c0e3e8790_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第十二条（节选）　开展非物质文化遗产的调查、考察、采访和实物征集时，应当征得调查对象的同意，
正向行为及其限定核对
-/
def check_116bace29055_12 : Rule :=
  ⟨"开展非物质文化遗产的调查、考察、采访和实物征集时，", .duty, none, "征得", "调查对象的同意"⟩
theorem rule_116bace29055_12 (e : Evidence) :
    review check_116bace29055_12 e = .fulfilled ∨ review check_116bace29055_12 e = .exercised ∨
      review check_116bace29055_12 e = .prohibited ↔ occurred check_116bace29055_12 e :=
  event_iff check_116bace29055_12 e
example : tests check_116bace29055_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第五十一条（节选）　非物质文化遗产保护机构可以依法接受组织或者个人捐赠资金、资料和实物，
可选行为及其限定核对
-/
def check_116bace29055_51 : Rule :=
  ⟨"非物质文化遗产保护机构", .option, (some "依法"), "接受", "组织或者个人捐赠资金、资料和实物"⟩
theorem rule_116bace29055_51 (e : Evidence) :
    review check_116bace29055_51 e = .fulfilled ∨ review check_116bace29055_51 e = .exercised ∨
      review check_116bace29055_51 e = .prohibited ↔ occurred check_116bace29055_51 e :=
  event_iff check_116bace29055_51 e
example : tests check_116bace29055_51 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二十六条（节选）　禁止隐瞒真实情况或者以提交虚假材料等不正当手段获取食品经营登记证。
禁止行为与对象同案核对
-/
def check_b335a1bc4d0c_26 : Rule :=
  ⟨"", .ban, none, "隐瞒", "真实情况或者以提交虚假材料等不正当手段获取食品经营登记证"⟩
theorem rule_b335a1bc4d0c_26 (e : Evidence) :
    review check_b335a1bc4d0c_26 e = .fulfilled ∨ review check_b335a1bc4d0c_26 e = .exercised ∨
      review check_b335a1bc4d0c_26 e = .prohibited ↔ occurred check_b335a1bc4d0c_26 e :=
  event_iff check_b335a1bc4d0c_26 e
example : tests check_b335a1bc4d0c_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第七条（节选）　龙虎山风景名胜区规划应当体现碧水丹山、天师道源、春秋崖墓等特色；
正向行为及其限定核对
-/
def check_f49e4e0b1b01_7 : Rule :=
  ⟨"龙虎山风景名胜区规划", .duty, none, "体现", "碧水丹山、天师道源、春秋崖墓等特色"⟩
theorem rule_f49e4e0b1b01_7 (e : Evidence) :
    review check_f49e4e0b1b01_7 e = .fulfilled ∨ review check_f49e4e0b1b01_7 e = .exercised ∨
      review check_f49e4e0b1b01_7 e = .prohibited ↔ occurred check_f49e4e0b1b01_7 e :=
  event_iff check_f49e4e0b1b01_7 e
example : tests check_f49e4e0b1b01_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十条（节选）　龙虎山和龟峰风景名胜区及其外围保护地带内建设项目的布局、高度、体量、造型和色彩等，应当保持风景名胜区特色，
正向行为及其限定核对
-/
def check_f49e4e0b1b01_20 : Rule :=
  ⟨"龙虎山和龟峰风景名胜区及其外围保护地带内建设项目的布局、高度、体量、造型和色彩等，", .duty, none, "保持", "风景名胜区特色"⟩
theorem rule_f49e4e0b1b01_20 (e : Evidence) :
    review check_f49e4e0b1b01_20 e = .fulfilled ∨ review check_f49e4e0b1b01_20 e = .exercised ∨
      review check_f49e4e0b1b01_20 e = .prohibited ↔ occurred check_f49e4e0b1b01_20 e :=
  event_iff check_f49e4e0b1b01_20 e
example : tests check_f49e4e0b1b01_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
