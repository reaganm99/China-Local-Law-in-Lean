import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十一条（节选）　市人民代表大会补选常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长以及出缺的全国人民代表大会代表时，候选人人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_7de648ef3620_51 : Rule :=
  ⟨⟨"市人民代表大会补选常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长以及出缺的全国人民代表大会代表时，候选人人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_7de648ef3620_51 (a b : Evidence) :
    review check_7de648ef3620_51 a b =
      (interpret check_7de648ef3620_51.first.mode .yes, interpret check_7de648ef3620_51.second.mode .yes) ↔
      (a.applies check_7de648ef3620_51.first = .yes ∧ a.occurrence check_7de648ef3620_51.first = .yes) ∧
      (b.applies check_7de648ef3620_51.second = .yes ∧ b.occurrence check_7de648ef3620_51.second = .yes) :=
  review_iff check_7de648ef3620_51 a b
example : tests check_7de648ef3620_51 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第十三条（节选）　经济合作社理事会成员、监事会成员任职前应当进行公示，理事会成员、监事会成员不得互相兼任。
同句分段核对义务与禁止
-/
def check_9bb66f7a66d1_13 : Rule :=
  ⟨⟨"经济合作社理事会成员、监事会成员任职前", .duty, "进行公示"⟩, ⟨"理事会成员、监事会成员", .ban, "互相兼任"⟩⟩
theorem rule_9bb66f7a66d1_13 (a b : Evidence) :
    review check_9bb66f7a66d1_13 a b =
      (interpret check_9bb66f7a66d1_13.first.mode .yes, interpret check_9bb66f7a66d1_13.second.mode .yes) ↔
      (a.applies check_9bb66f7a66d1_13.first = .yes ∧ a.occurrence check_9bb66f7a66d1_13.first = .yes) ∧
      (b.applies check_9bb66f7a66d1_13.second = .yes ∧ b.occurrence check_9bb66f7a66d1_13.second = .yes) :=
  review_iff check_9bb66f7a66d1_13 a b
example : tests check_9bb66f7a66d1_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第四十四条（节选）　个人、法人或者非法人组织认为鉴定机构、鉴定人在执业活动中有违法违规情形的，可以向司法行政部门或者行业主管部门投诉，司法行政部门或者行业主管部门应当依法受理，并按照规定的时限和要求进行调查处理并答复投诉人。
同句分段核对可选行为与义务
-/
def check_48d2c42b3aa9_44 : Rule :=
  ⟨⟨"个人、法人或者非法人组织认为鉴定机构、鉴定人在执业活动中有违法违规情形的，", .option, "向司法行政部门或者行业主管部门投诉"⟩, ⟨"司法行政部门或者行业主管部门", .duty, "依法受理，并按照规定的时限和要求进行调查处理并答复投诉人"⟩⟩
theorem rule_48d2c42b3aa9_44 (a b : Evidence) :
    review check_48d2c42b3aa9_44 a b =
      (interpret check_48d2c42b3aa9_44.first.mode .yes, interpret check_48d2c42b3aa9_44.second.mode .yes) ↔
      (a.applies check_48d2c42b3aa9_44.first = .yes ∧ a.occurrence check_48d2c42b3aa9_44.first = .yes) ∧
      (b.applies check_48d2c42b3aa9_44.second = .yes ∧ b.occurrence check_48d2c42b3aa9_44.second = .yes) :=
  review_iff check_48d2c42b3aa9_44 a b
example : tests check_48d2c42b3aa9_44 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十一条（节选）　归侨、侨眷在获得前往国家（地区）入境签证前，所在工作单位或者学校不得因申请出境而对其免职、辞退、解除劳动关系、停发工资或者责令退学，并且不得收取保证金、抵押金。
同句分段核对禁止与禁止
-/
def check_ddbce27c6e02_31 : Rule :=
  ⟨⟨"归侨、侨眷在获得前往国家（地区）入境签证前，所在工作单位或者学校", .ban, "因申请出境而对其免职、辞退、解除劳动关系、停发工资或者责令退学"⟩, ⟨"并且", .ban, "收取保证金、抵押金"⟩⟩
theorem rule_ddbce27c6e02_31 (a b : Evidence) :
    review check_ddbce27c6e02_31 a b =
      (interpret check_ddbce27c6e02_31.first.mode .yes, interpret check_ddbce27c6e02_31.second.mode .yes) ↔
      (a.applies check_ddbce27c6e02_31.first = .yes ∧ a.occurrence check_ddbce27c6e02_31.first = .yes) ∧
      (b.applies check_ddbce27c6e02_31.second = .yes ∧ b.occurrence check_ddbce27c6e02_31.second = .yes) :=
  review_iff check_ddbce27c6e02_31 a b
example : tests check_ddbce27c6e02_31 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十四条（节选）　向社会提供利用重要、珍贵的档案，应当以复制件或者其他形式代替原件；提供利用其他档案，有条件的应当以复制件或者其他形式代替原件。
同句分段核对义务与义务
-/
def check_d5645e67f5b6_34 : Rule :=
  ⟨⟨"向社会提供利用重要、珍贵的档案，", .duty, "以复制件或者其他形式代替原件"⟩, ⟨"提供利用其他档案，有条件的", .duty, "以复制件或者其他形式代替原件"⟩⟩
theorem rule_d5645e67f5b6_34 (a b : Evidence) :
    review check_d5645e67f5b6_34 a b =
      (interpret check_d5645e67f5b6_34.first.mode .yes, interpret check_d5645e67f5b6_34.second.mode .yes) ↔
      (a.applies check_d5645e67f5b6_34.first = .yes ∧ a.occurrence check_d5645e67f5b6_34.first = .yes) ∧
      (b.applies check_d5645e67f5b6_34.second = .yes ∧ b.occurrence check_d5645e67f5b6_34.second = .yes) :=
  review_iff check_d5645e67f5b6_34 a b
example : tests check_d5645e67f5b6_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十二条（节选）　金融机构在授信、贷款条件、信贷管理、风控管理、服务收费等方面应当平等对待民营经济组织，对本机构工作人员为各类经济组织办理贷款的尽职免责情形应当保持一致。
同句分段核对义务与义务
-/
def check_c452535b2b0c_22 : Rule :=
  ⟨⟨"金融机构在授信、贷款条件、信贷管理、风控管理、服务收费等方面", .duty, "平等对待民营经济组织"⟩, ⟨"对本机构工作人员为各类经济组织办理贷款的尽职免责情形", .duty, "保持一致"⟩⟩
theorem rule_c452535b2b0c_22 (a b : Evidence) :
    review check_c452535b2b0c_22 a b =
      (interpret check_c452535b2b0c_22.first.mode .yes, interpret check_c452535b2b0c_22.second.mode .yes) ↔
      (a.applies check_c452535b2b0c_22.first = .yes ∧ a.occurrence check_c452535b2b0c_22.first = .yes) ∧
      (b.applies check_c452535b2b0c_22.second = .yes ∧ b.occurrence check_c452535b2b0c_22.second = .yes) :=
  review_iff check_c452535b2b0c_22 a b
example : tests check_c452535b2b0c_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第五条（节选）　大于、等于五千分之一比例尺的地形图测绘，应当按照上海统一的平面坐标系统进行分幅和编号；小于五千分之一比例尺的地形图测绘，应当纳入国家基本比例尺的地形图系列。
同句分段核对义务与义务
-/
def check_8babb139263a_5 : Rule :=
  ⟨⟨"大于、等于五千分之一比例尺的地形图测绘，", .duty, "按照上海统一的平面坐标系统进行分幅和编号"⟩, ⟨"小于五千分之一比例尺的地形图测绘，", .duty, "纳入国家基本比例尺的地形图系列"⟩⟩
theorem rule_8babb139263a_5 (a b : Evidence) :
    review check_8babb139263a_5 a b =
      (interpret check_8babb139263a_5.first.mode .yes, interpret check_8babb139263a_5.second.mode .yes) ↔
      (a.applies check_8babb139263a_5.first = .yes ∧ a.occurrence check_8babb139263a_5.first = .yes) ∧
      (b.applies check_8babb139263a_5.second = .yes ∧ b.occurrence check_8babb139263a_5.second = .yes) :=
  review_iff check_8babb139263a_5 a b
example : tests check_8babb139263a_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十一条（节选）　消费者在购买、使用商品或者接受服务时，有权询问和了解该商品或者服务的真实情况及交易条件，有权要求经营者提供必要的信息资料。
同句分段核对权利与权利
-/
def check_f4f5dee5a30b_11 : Rule :=
  ⟨⟨"消费者在购买、使用商品或者接受服务时，", .right, "询问和了解该商品或者服务的真实情况及交易条件"⟩, ⟨"", .right, "要求经营者提供必要的信息资料"⟩⟩
theorem rule_f4f5dee5a30b_11 (a b : Evidence) :
    review check_f4f5dee5a30b_11 a b =
      (interpret check_f4f5dee5a30b_11.first.mode .yes, interpret check_f4f5dee5a30b_11.second.mode .yes) ↔
      (a.applies check_f4f5dee5a30b_11.first = .yes ∧ a.occurrence check_f4f5dee5a30b_11.first = .yes) ∧
      (b.applies check_f4f5dee5a30b_11.second = .yes ∧ b.occurrence check_f4f5dee5a30b_11.second = .yes) :=
  review_iff check_f4f5dee5a30b_11 a b
example : tests check_f4f5dee5a30b_11 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十三条（节选）　消费者在购买商品或者接受服务时，有权获得质量保障、价格合理、计量准确等公平交易条件，有权拒绝经营者的强制交易行为。
同句分段核对权利与权利
-/
def check_f4f5dee5a30b_13 : Rule :=
  ⟨⟨"消费者在购买商品或者接受服务时，", .right, "获得质量保障、价格合理、计量准确等公平交易条件"⟩, ⟨"", .right, "拒绝经营者的强制交易行为"⟩⟩
theorem rule_f4f5dee5a30b_13 (a b : Evidence) :
    review check_f4f5dee5a30b_13 a b =
      (interpret check_f4f5dee5a30b_13.first.mode .yes, interpret check_f4f5dee5a30b_13.second.mode .yes) ↔
      (a.applies check_f4f5dee5a30b_13.first = .yes ∧ a.occurrence check_f4f5dee5a30b_13.first = .yes) ∧
      (b.applies check_f4f5dee5a30b_13.second = .yes ∧ b.occurrence check_f4f5dee5a30b_13.second = .yes) :=
  review_iff check_f4f5dee5a30b_13 a b
example : tests check_f4f5dee5a30b_13 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第六十三条（节选）　（三）日常生活或者为日常生活提供服务的活动中废弃的电器电子产品，体积较小的应当投入可回收物收集容器，体积较大的应当按照大件垃圾的管理要求予以回收，并按照国家有关废弃电器电子产品的规定进行处置。
同句分段核对义务与义务
-/
def check_247de5fb2342_63 : Rule :=
  ⟨⟨"（三）日常生活或者为日常生活提供服务的活动中废弃的电器电子产品，体积较小的", .duty, "投入可回收物收集容器"⟩, ⟨"体积较大的", .duty, "按照大件垃圾的管理要求予以回收，并按照国家有关废弃电器电子产品的规定进行处置"⟩⟩
theorem rule_247de5fb2342_63 (a b : Evidence) :
    review check_247de5fb2342_63 a b =
      (interpret check_247de5fb2342_63.first.mode .yes, interpret check_247de5fb2342_63.second.mode .yes) ↔
      (a.applies check_247de5fb2342_63.first = .yes ∧ a.occurrence check_247de5fb2342_63.first = .yes) ∧
      (b.applies check_247de5fb2342_63.second = .yes ∧ b.occurrence check_247de5fb2342_63.second = .yes) :=
  review_iff check_247de5fb2342_63 a b
example : tests check_247de5fb2342_63 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十六条（节选）　定线旅游客运应当按照班线客运管理，非定线旅游客运应当按照包车客运管理。
同句分段核对义务与义务
-/
def check_2306ce51d710_16 : Rule :=
  ⟨⟨"定线旅游客运", .duty, "按照班线客运管理"⟩, ⟨"非定线旅游客运", .duty, "按照包车客运管理"⟩⟩
theorem rule_2306ce51d710_16 (a b : Evidence) :
    review check_2306ce51d710_16 a b =
      (interpret check_2306ce51d710_16.first.mode .yes, interpret check_2306ce51d710_16.second.mode .yes) ↔
      (a.applies check_2306ce51d710_16.first = .yes ∧ a.occurrence check_2306ce51d710_16.first = .yes) ∧
      (b.applies check_2306ce51d710_16.second = .yes ∧ b.occurrence check_2306ce51d710_16.second = .yes) :=
  review_iff check_2306ce51d710_16 a b
example : tests check_2306ce51d710_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
