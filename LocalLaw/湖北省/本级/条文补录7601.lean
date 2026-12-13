import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十八条（节选）　经省、市人民政府批准的共建园区，可以参照施行本条例有关促进创新创业的政策措施。
可选行为及其限定核对
-/
def check_db4bbb9103b7_48 : Rule :=
  ⟨"经省、市人民政府批准的共建园区，", .option, none, "参照", "施行本条例有关促进创新创业的政策措施"⟩
theorem rule_db4bbb9103b7_48 (e : Evidence) :
    review check_db4bbb9103b7_48 e = .fulfilled ∨ review check_db4bbb9103b7_48 e = .exercised ∨
      review check_db4bbb9103b7_48 e = .prohibited ↔ occurred check_db4bbb9103b7_48 e :=
  event_iff check_db4bbb9103b7_48 e
example : tests check_db4bbb9103b7_48 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十五条（节选）　学校不得采取考试或者变相考试的形式选拔学生，
禁止行为与对象同案核对
-/
def check_ff0a24b463c4_15 : Rule :=
  ⟨"学校", .ban, none, "采取", "考试或者变相考试的形式选拔学生"⟩
theorem rule_ff0a24b463c4_15 (e : Evidence) :
    review check_ff0a24b463c4_15 e = .fulfilled ∨ review check_ff0a24b463c4_15 e = .exercised ∨
      review check_ff0a24b463c4_15 e = .prohibited ↔ occurred check_ff0a24b463c4_15 e :=
  event_iff check_ff0a24b463c4_15 e
example : tests check_ff0a24b463c4_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第十七条（节选）　乡镇人民代表大会代表应当保持同人民群众之间的联系，
正向行为及其限定核对
-/
def check_520d7301fdcd_17 : Rule :=
  ⟨"乡镇人民代表大会代表", .duty, none, "保持", "同人民群众之间的联系"⟩
theorem rule_520d7301fdcd_17 (e : Evidence) :
    review check_520d7301fdcd_17 e = .fulfilled ∨ review check_520d7301fdcd_17 e = .exercised ∨
      review check_520d7301fdcd_17 e = .prohibited ↔ occurred check_520d7301fdcd_17 e :=
  event_iff check_520d7301fdcd_17 e
example : tests check_520d7301fdcd_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第七条（节选）　交通建设项目法人和从业单位进入交通建设市场，必须具备国家规定的市场准入条件。
正向行为及其限定核对
-/
def check_23f9fa0dddb8_7 : Rule :=
  ⟨"交通建设项目法人和从业单位进入交通建设市场，", .duty, none, "具备", "国家规定的市场准入条件"⟩
theorem rule_23f9fa0dddb8_7 (e : Evidence) :
    review check_23f9fa0dddb8_7 e = .fulfilled ∨ review check_23f9fa0dddb8_7 e = .exercised ∨
      review check_23f9fa0dddb8_7 e = .prohibited ↔ occurred check_23f9fa0dddb8_7 e :=
  event_iff check_23f9fa0dddb8_7 e
example : tests check_23f9fa0dddb8_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第二十五条（节选）　经营性人力资源服务机构接受用人单位委托，提供人力资源服务外包的，不得改变用人单位与个人的劳动关系，
禁止行为与对象同案核对
-/
def check_e89c8cff8cf9_25 : Rule :=
  ⟨"经营性人力资源服务机构接受用人单位委托，提供人力资源服务外包的，", .ban, none, "改变", "用人单位与个人的劳动关系"⟩
theorem rule_e89c8cff8cf9_25 (e : Evidence) :
    review check_e89c8cff8cf9_25 e = .fulfilled ∨ review check_e89c8cff8cf9_25 e = .exercised ∨
      review check_e89c8cff8cf9_25 e = .prohibited ↔ occurred check_e89c8cff8cf9_25 e :=
  event_iff check_e89c8cff8cf9_25 e
example : tests check_e89c8cff8cf9_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第四条（节选）　专门委员会应当贯彻落实党中央决策部署和省委、省人大常委会党组的工作要求，
正向行为及其限定核对
-/
def check_d82efa15a255_4 : Rule :=
  ⟨"专门委员会", .duty, none, "贯彻", "落实党中央决策部署和省委、省人大常委会党组的工作要求"⟩
theorem rule_d82efa15a255_4 (e : Evidence) :
    review check_d82efa15a255_4 e = .fulfilled ∨ review check_d82efa15a255_4 e = .exercised ∨
      review check_d82efa15a255_4 e = .prohibited ↔ occurred check_d82efa15a255_4 e :=
  event_iff check_d82efa15a255_4 e
example : tests check_d82efa15a255_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_52bf21deac90_4 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_52bf21deac90_4 (e : Evidence) :
    review check_52bf21deac90_4 e = .fulfilled ∨ review check_52bf21deac90_4 e = .exercised ∨
      review check_52bf21deac90_4 e = .prohibited ↔ occurred check_52bf21deac90_4 e :=
  event_iff check_52bf21deac90_4 e
example : tests check_52bf21deac90_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_52bf21deac90_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_52bf21deac90_5 (e : Evidence) :
    review check_52bf21deac90_5 e = .fulfilled ∨ review check_52bf21deac90_5 e = .exercised ∨
      review check_52bf21deac90_5 e = .prohibited ↔ occurred check_52bf21deac90_5 e :=
  event_iff check_52bf21deac90_5 e
example : tests check_52bf21deac90_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十三条（节选）　行业组织应当依法加强价格行为自律，
正向行为及其限定核对
-/
def check_6de1381e0511_13 : Rule :=
  ⟨"行业组织", .duty, (some "依法"), "加强", "价格行为自律"⟩
theorem rule_6de1381e0511_13 (e : Evidence) :
    review check_6de1381e0511_13 e = .fulfilled ∨ review check_6de1381e0511_13 e = .exercised ∨
      review check_6de1381e0511_13 e = .prohibited ↔ occurred check_6de1381e0511_13 e :=
  event_iff check_6de1381e0511_13 e
example : tests check_6de1381e0511_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十四条（节选）　企业、企业工会应当共同做好困难职工帮扶和职工心理疏导工作，
正向行为及其限定核对
-/
def check_a5e0560f81e7_34 : Rule :=
  ⟨"企业、企业工会", .duty, (some "共同"), "做好", "困难职工帮扶和职工心理疏导工作"⟩
theorem rule_a5e0560f81e7_34 (e : Evidence) :
    review check_a5e0560f81e7_34 e = .fulfilled ∨ review check_a5e0560f81e7_34 e = .exercised ∨
      review check_a5e0560f81e7_34 e = .prohibited ↔ occurred check_a5e0560f81e7_34 e :=
  event_iff check_a5e0560f81e7_34 e
example : tests check_a5e0560f81e7_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第十五条（节选）　茶叶加工应当符合相关标准和技术规范要求，
正向行为及其限定核对
-/
def check_77bfe32ea24e_15 : Rule :=
  ⟨"茶叶加工", .duty, none, "符合", "相关标准和技术规范要求"⟩
theorem rule_77bfe32ea24e_15 (e : Evidence) :
    review check_77bfe32ea24e_15 e = .fulfilled ∨ review check_77bfe32ea24e_15 e = .exercised ∨
      review check_77bfe32ea24e_15 e = .prohibited ↔ occurred check_77bfe32ea24e_15 e :=
  event_iff check_77bfe32ea24e_15 e
example : tests check_77bfe32ea24e_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十四条（节选）　生态建设和环境保护应当纳入革命老区发展目标考核评价的范围。
正向行为及其限定核对
-/
def check_c07c8100ec8d_14 : Rule :=
  ⟨"生态建设和环境保护", .duty, none, "纳入", "革命老区发展目标考核评价的范围"⟩
theorem rule_c07c8100ec8d_14 (e : Evidence) :
    review check_c07c8100ec8d_14 e = .fulfilled ∨ review check_c07c8100ec8d_14 e = .exercised ∨
      review check_c07c8100ec8d_14 e = .prohibited ↔ occurred check_c07c8100ec8d_14 e :=
  event_iff check_c07c8100ec8d_14 e
example : tests check_c07c8100ec8d_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三条（节选）　开展养老服务应当尊重老年人的意愿，
正向行为及其限定核对
-/
def check_1fe3565e0c3c_3 : Rule :=
  ⟨"开展养老服务", .duty, none, "尊重", "老年人的意愿"⟩
theorem rule_1fe3565e0c3c_3 (e : Evidence) :
    review check_1fe3565e0c3c_3 e = .fulfilled ∨ review check_1fe3565e0c3c_3 e = .exercised ∨
      review check_1fe3565e0c3c_3 e = .prohibited ↔ occurred check_1fe3565e0c3c_3 e :=
  event_iff check_1fe3565e0c3c_3 e
example : tests check_1fe3565e0c3c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第十七条（节选）　供养服务机构提供的供养服务，应当符合有关法律法规的规定和国家的标准规范，
正向行为及其限定核对
-/
def check_d1ef06c1e5ea_17 : Rule :=
  ⟨"供养服务机构提供的供养服务，", .duty, none, "符合", "有关法律法规的规定和国家的标准规范"⟩
theorem rule_d1ef06c1e5ea_17 (e : Evidence) :
    review check_d1ef06c1e5ea_17 e = .fulfilled ∨ review check_d1ef06c1e5ea_17 e = .exercised ∨
      review check_d1ef06c1e5ea_17 e = .prohibited ↔ occurred check_d1ef06c1e5ea_17 e :=
  event_iff check_d1ef06c1e5ea_17 e
example : tests check_d1ef06c1e5ea_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第十四条（节选）　沥青（水泥混凝土）路面、桥梁、隧道等建设项目，应当选择具有相应资质的专业队伍施工。
正向行为及其限定核对
-/
def check_d1ff492bedb4_14 : Rule :=
  ⟨"沥青（水泥混凝土）路面、桥梁、隧道等建设项目，", .duty, none, "选择", "具有相应资质的专业队伍施工"⟩
theorem rule_d1ff492bedb4_14 (e : Evidence) :
    review check_d1ff492bedb4_14 e = .fulfilled ∨ review check_d1ff492bedb4_14 e = .exercised ∨
      review check_d1ff492bedb4_14 e = .prohibited ↔ occurred check_d1ff492bedb4_14 e :=
  event_iff check_d1ff492bedb4_14 e
example : tests check_d1ff492bedb4_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十四条（节选）　土地承包经营权流转不得改变承包地的集体所有性质，
禁止行为与对象同案核对
-/
def check_5f82e110aae9_34 : Rule :=
  ⟨"土地承包经营权流转", .ban, none, "改变", "承包地的集体所有性质"⟩
theorem rule_5f82e110aae9_34 (e : Evidence) :
    review check_5f82e110aae9_34 e = .fulfilled ∨ review check_5f82e110aae9_34 e = .exercised ∨
      review check_5f82e110aae9_34 e = .prohibited ↔ occurred check_5f82e110aae9_34 e :=
  event_iff check_5f82e110aae9_34 e
example : tests check_5f82e110aae9_34 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十八条（节选）　各种扶贫资金不得用于规定以外的地区，
禁止行为与对象同案核对
-/
def check_26c40f5c1c83_38 : Rule :=
  ⟨"各种扶贫资金", .ban, none, "用于", "规定以外的地区"⟩
theorem rule_26c40f5c1c83_38 (e : Evidence) :
    review check_26c40f5c1c83_38 e = .fulfilled ∨ review check_26c40f5c1c83_38 e = .exercised ∨
      review check_26c40f5c1c83_38 e = .prohibited ↔ occurred check_26c40f5c1c83_38 e :=
  event_iff check_26c40f5c1c83_38 e
example : tests check_26c40f5c1c83_38 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十七条（节选）　分洪区通信和报警必须保证畅通无阻。
正向行为及其限定核对
-/
def check_65e679f0a48d_17 : Rule :=
  ⟨"分洪区通信和报警", .duty, none, "保证", "畅通无阻"⟩
theorem rule_65e679f0a48d_17 (e : Evidence) :
    review check_65e679f0a48d_17 e = .fulfilled ∨ review check_65e679f0a48d_17 e = .exercised ∨
      review check_65e679f0a48d_17 e = .prohibited ↔ occurred check_65e679f0a48d_17 e :=
  event_iff check_65e679f0a48d_17 e
example : tests check_65e679f0a48d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十五条（节选）　华侨投资企业可以依法参加政府采购，
可选行为及其限定核对
-/
def check_e4b29cf23f13_25 : Rule :=
  ⟨"华侨投资企业", .option, (some "依法"), "参加", "政府采购"⟩
theorem rule_e4b29cf23f13_25 (e : Evidence) :
    review check_e4b29cf23f13_25 e = .fulfilled ∨ review check_e4b29cf23f13_25 e = .exercised ∨
      review check_e4b29cf23f13_25 e = .prohibited ↔ occurred check_e4b29cf23f13_25 e :=
  event_iff check_e4b29cf23f13_25 e
example : tests check_e4b29cf23f13_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第四条（节选）　县乡两级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_1baae04b3e56_4 : Rule :=
  ⟨"县乡两级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_1baae04b3e56_4 (e : Evidence) :
    review check_1baae04b3e56_4 e = .fulfilled ∨ review check_1baae04b3e56_4 e = .exercised ∨
      review check_1baae04b3e56_4 e = .prohibited ↔ occurred check_1baae04b3e56_4 e :=
  event_iff check_1baae04b3e56_4 e
example : tests check_1baae04b3e56_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十九条（节选）　各政党、各人民团体和选民联名推荐的代表候选人，都应当列入代表候选人名单，
正向行为及其限定核对
-/
def check_1baae04b3e56_29 : Rule :=
  ⟨"各政党、各人民团体和选民联名推荐的代表候选人，都", .duty, none, "列入", "代表候选人名单"⟩
theorem rule_1baae04b3e56_29 (e : Evidence) :
    review check_1baae04b3e56_29 e = .fulfilled ∨ review check_1baae04b3e56_29 e = .exercised ∨
      review check_1baae04b3e56_29 e = .prohibited ↔ occurred check_1baae04b3e56_29 e :=
  event_iff check_1baae04b3e56_29 e
example : tests check_1baae04b3e56_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三十五条（节选）　重新鉴定应当委托原司法鉴定机构以外的其他司法鉴定机构进行；
正向行为及其限定核对
-/
def check_8d9affa2c75a_35 : Rule :=
  ⟨"重新鉴定", .duty, none, "委托", "原司法鉴定机构以外的其他司法鉴定机构进行"⟩
theorem rule_8d9affa2c75a_35 (e : Evidence) :
    review check_8d9affa2c75a_35 e = .fulfilled ∨ review check_8d9affa2c75a_35 e = .exercised ∨
      review check_8d9affa2c75a_35 e = .prohibited ↔ occurred check_8d9affa2c75a_35 e :=
  event_iff check_8d9affa2c75a_35 e
example : tests check_8d9affa2c75a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第十七条（节选）　上级人民政府及其生态环境主管部门对重大土壤污染事故的处理和重点排污单位的土壤污染防治工作，应当实行挂牌督办；
正向行为及其限定核对
-/
def check_b306c911ce54_17 : Rule :=
  ⟨"上级人民政府及其生态环境主管部门对重大土壤污染事故的处理和重点排污单位的土壤污染防治工作，", .duty, none, "实行", "挂牌督办"⟩
theorem rule_b306c911ce54_17 (e : Evidence) :
    review check_b306c911ce54_17 e = .fulfilled ∨ review check_b306c911ce54_17 e = .exercised ∨
      review check_b306c911ce54_17 e = .prohibited ↔ occurred check_b306c911ce54_17 e :=
  event_iff check_b306c911ce54_17 e
example : tests check_b306c911ce54_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十六条（节选）　勘查、开采矿产资源的单位和个人应当保护矿山地质环境，
正向行为及其限定核对
-/
def check_0c3a3bae48f9_16 : Rule :=
  ⟨"勘查、开采矿产资源的单位和个人", .duty, none, "保护", "矿山地质环境"⟩
theorem rule_0c3a3bae48f9_16 (e : Evidence) :
    review check_0c3a3bae48f9_16 e = .fulfilled ∨ review check_0c3a3bae48f9_16 e = .exercised ∨
      review check_0c3a3bae48f9_16 e = .prohibited ↔ occurred check_0c3a3bae48f9_16 e :=
  event_iff check_0c3a3bae48f9_16 e
example : tests check_0c3a3bae48f9_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十四条（节选）　在地质遗迹自然保护区内开展旅游活动，应当服从该保护区行政主管部门的管理。
正向行为及其限定核对
-/
def check_0c3a3bae48f9_24 : Rule :=
  ⟨"在地质遗迹自然保护区内开展旅游活动，", .duty, none, "服从", "该保护区行政主管部门的管理"⟩
theorem rule_0c3a3bae48f9_24 (e : Evidence) :
    review check_0c3a3bae48f9_24 e = .fulfilled ∨ review check_0c3a3bae48f9_24 e = .exercised ∨
      review check_0c3a3bae48f9_24 e = .prohibited ↔ occurred check_0c3a3bae48f9_24 e :=
  event_iff check_0c3a3bae48f9_24 e
example : tests check_0c3a3bae48f9_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十五条（节选）　在城市市区运行的车辆，应当保持外观整洁，
正向行为及其限定核对
-/
def check_9cd7a1ce2d4c_15 : Rule :=
  ⟨"在城市市区运行的车辆，", .duty, none, "保持", "外观整洁"⟩
theorem rule_9cd7a1ce2d4c_15 (e : Evidence) :
    review check_9cd7a1ce2d4c_15 e = .fulfilled ∨ review check_9cd7a1ce2d4c_15 e = .exercised ∨
      review check_9cd7a1ce2d4c_15 e = .prohibited ↔ occurred check_9cd7a1ce2d4c_15 e :=
  event_iff check_9cd7a1ce2d4c_15 e
example : tests check_9cd7a1ce2d4c_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十三条（节选）　担任宗教活动场所主要教职的，应当具备宗教教职人员资格，
正向行为及其限定核对
-/
def check_eb60720ae008_33 : Rule :=
  ⟨"担任宗教活动场所主要教职的，", .duty, none, "具备", "宗教教职人员资格"⟩
theorem rule_eb60720ae008_33 (e : Evidence) :
    review check_eb60720ae008_33 e = .fulfilled ∨ review check_eb60720ae008_33 e = .exercised ∨
      review check_eb60720ae008_33 e = .prohibited ↔ occurred check_eb60720ae008_33 e :=
  event_iff check_eb60720ae008_33 e
example : tests check_eb60720ae008_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十二条（节选）　会计代理机构从事代理记账业务应当具备规定条件；
正向行为及其限定核对
-/
def check_b2205d435db5_12 : Rule :=
  ⟨"会计代理机构从事代理记账业务", .duty, none, "具备", "规定条件"⟩
theorem rule_b2205d435db5_12 (e : Evidence) :
    review check_b2205d435db5_12 e = .fulfilled ∨ review check_b2205d435db5_12 e = .exercised ∨
      review check_b2205d435db5_12 e = .prohibited ↔ occurred check_b2205d435db5_12 e :=
  event_iff check_b2205d435db5_12 e
example : tests check_b2205d435db5_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第八条（节选）　影视屏幕上的字幕及其他公示性的文字，必须使用规范汉字。
正向行为及其限定核对
-/
def check_bedfb3cb109e_8 : Rule :=
  ⟨"影视屏幕上的字幕及其他公示性的文字，", .duty, none, "使用", "规范汉字"⟩
theorem rule_bedfb3cb109e_8 (e : Evidence) :
    review check_bedfb3cb109e_8 e = .fulfilled ∨ review check_bedfb3cb109e_8 e = .exercised ∨
      review check_bedfb3cb109e_8 e = .prohibited ↔ occurred check_bedfb3cb109e_8 e :=
  event_iff check_bedfb3cb109e_8 e
example : tests check_bedfb3cb109e_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第二十二条（节选）　房地产抵押物由抵押人占管，抵押人在占管期内应当保持抵押物的安全、完好。
正向行为及其限定核对
-/
def check_fda55aeaff0f_22 : Rule :=
  ⟨"房地产抵押物由抵押人占管，抵押人在占管期内", .duty, none, "保持", "抵押物的安全、完好"⟩
theorem rule_fda55aeaff0f_22 (e : Evidence) :
    review check_fda55aeaff0f_22 e = .fulfilled ∨ review check_fda55aeaff0f_22 e = .exercised ∨
      review check_fda55aeaff0f_22 e = .prohibited ↔ occurred check_fda55aeaff0f_22 e :=
  event_iff check_fda55aeaff0f_22 e
example : tests check_fda55aeaff0f_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第五十二条（节选）　申请离婚登记期间、离婚诉讼期间以及婚姻关系依法解除后，任何人不得干扰女方及其亲属的正常生活、学习和工作。
禁止行为与对象同案核对
-/
def check_404c86af48be_52 : Rule :=
  ⟨"申请离婚登记期间、离婚诉讼期间以及婚姻关系依法解除后，任何人", .ban, none, "干扰", "女方及其亲属的正常生活、学习和工作"⟩
theorem rule_404c86af48be_52 (e : Evidence) :
    review check_404c86af48be_52 e = .fulfilled ∨ review check_404c86af48be_52 e = .exercised ∨
      review check_404c86af48be_52 e = .prohibited ↔ occurred check_404c86af48be_52 e :=
  event_iff check_404c86af48be_52 e
example : tests check_404c86af48be_52 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第九条（节选）　推销设备、种子、种苗和技术的广告，不得含有分析、预测利用该设备、种子、种苗和技术等所生产的产品市场供求情况和经济效果，
禁止行为与对象同案核对
-/
def check_926344260f0c_9 : Rule :=
  ⟨"推销设备、种子、种苗和技术的广告，", .ban, none, "含有", "分析、预测利用该设备、种子、种苗和技术等所生产的产品市场供求情况和经济效果"⟩
theorem rule_926344260f0c_9 (e : Evidence) :
    review check_926344260f0c_9 e = .fulfilled ∨ review check_926344260f0c_9 e = .exercised ∨
      review check_926344260f0c_9 e = .prohibited ↔ occurred check_926344260f0c_9 e :=
  event_iff check_926344260f0c_9 e
example : tests check_926344260f0c_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第六条（节选）　各级人民政府及有关部门、学校和其他教育机构应当保证教师正确行使自己的权利和履行自己的义务。
正向行为及其限定核对
-/
def check_db3efb96d407_6 : Rule :=
  ⟨"各级人民政府及有关部门、学校和其他教育机构", .duty, none, "保证", "教师正确行使自己的权利和履行自己的义务"⟩
theorem rule_db3efb96d407_6 (e : Evidence) :
    review check_db3efb96d407_6 e = .fulfilled ∨ review check_db3efb96d407_6 e = .exercised ∨
      review check_db3efb96d407_6 e = .prohibited ↔ occurred check_db3efb96d407_6 e :=
  event_iff check_db3efb96d407_6 e
example : tests check_db3efb96d407_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三十一条（节选）　各级人民政府及有关部门对有突出贡献的教师应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_db3efb96d407_31 : Rule :=
  ⟨"各级人民政府及有关部门对有突出贡献的教师", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_db3efb96d407_31 (e : Evidence) :
    review check_db3efb96d407_31 e = .fulfilled ∨ review check_db3efb96d407_31 e = .exercised ∨
      review check_db3efb96d407_31 e = .prohibited ↔ occurred check_db3efb96d407_31 e :=
  event_iff check_db3efb96d407_31 e
example : tests check_db3efb96d407_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十九条（节选）　学校应当加强网络知识与技能教育，
正向行为及其限定核对
-/
def check_e363feb4d1f9_19 : Rule :=
  ⟨"学校", .duty, none, "加强", "网络知识与技能教育"⟩
theorem rule_e363feb4d1f9_19 (e : Evidence) :
    review check_e363feb4d1f9_19 e = .fulfilled ∨ review check_e363feb4d1f9_19 e = .exercised ∨
      review check_e363feb4d1f9_19 e = .prohibited ↔ occurred check_e363feb4d1f9_19 e :=
  event_iff check_e363feb4d1f9_19 e
example : tests check_e363feb4d1f9_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十三条（节选）　人民法院审理离婚案件，应当维护未成年人的合法权益，
正向行为及其限定核对
-/
def check_e363feb4d1f9_43 : Rule :=
  ⟨"人民法院审理离婚案件，", .duty, none, "维护", "未成年人的合法权益"⟩
theorem rule_e363feb4d1f9_43 (e : Evidence) :
    review check_e363feb4d1f9_43 e = .fulfilled ∨ review check_e363feb4d1f9_43 e = .exercised ∨
      review check_e363feb4d1f9_43 e = .prohibited ↔ occurred check_e363feb4d1f9_43 e :=
  event_iff check_e363feb4d1f9_43 e
example : tests check_e363feb4d1f9_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十四条（节选）　对监护人侵害未成年人合法权益或者不履行监护职责的，未成年人可以申请行政救助、法律援助或者司法救助；
可选行为及其限定核对
-/
def check_e363feb4d1f9_44 : Rule :=
  ⟨"对监护人侵害未成年人合法权益或者不履行监护职责的，未成年人", .option, none, "申请", "行政救助、法律援助或者司法救助"⟩
theorem rule_e363feb4d1f9_44 (e : Evidence) :
    review check_e363feb4d1f9_44 e = .fulfilled ∨ review check_e363feb4d1f9_44 e = .exercised ∨
      review check_e363feb4d1f9_44 e = .prohibited ↔ occurred check_e363feb4d1f9_44 e :=
  event_iff check_e363feb4d1f9_44 e
example : tests check_e363feb4d1f9_44 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第三十六条（节选）　国家机关及其工作人员不得滥用职权，
禁止行为与对象同案核对
-/
def check_d83a689ed2cf_36 : Rule :=
  ⟨"国家机关及其工作人员", .ban, none, "滥用", "职权"⟩
theorem rule_d83a689ed2cf_36 (e : Evidence) :
    review check_d83a689ed2cf_36 e = .fulfilled ∨ review check_d83a689ed2cf_36 e = .exercised ∨
      review check_d83a689ed2cf_36 e = .prohibited ↔ occurred check_d83a689ed2cf_36 e :=
  event_iff check_d83a689ed2cf_36 e
example : tests check_d83a689ed2cf_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十五条（节选）　有条件的地方，可以提高代缴比例和标准。
可选行为及其限定核对
-/
def check_b335d74bc9ca_15 : Rule :=
  ⟨"有条件的地方，", .option, none, "提高", "代缴比例和标准"⟩
theorem rule_b335d74bc9ca_15 (e : Evidence) :
    review check_b335d74bc9ca_15 e = .fulfilled ∨ review check_b335d74bc9ca_15 e = .exercised ∨
      review check_b335d74bc9ca_15 e = .prohibited ↔ occurred check_b335d74bc9ca_15 e :=
  event_iff check_b335d74bc9ca_15 e
example : tests check_b335d74bc9ca_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第四条（节选）　公民应当自觉履行《母婴保健法》和本办法规定的义务。
正向行为及其限定核对
-/
def check_55aa4e3a1c75_4 : Rule :=
  ⟨"公民", .duty, (some "自觉"), "履行", "《母婴保健法》和本办法规定的义务"⟩
theorem rule_55aa4e3a1c75_4 (e : Evidence) :
    review check_55aa4e3a1c75_4 e = .fulfilled ∨ review check_55aa4e3a1c75_4 e = .exercised ∨
      review check_55aa4e3a1c75_4 e = .prohibited ↔ occurred check_55aa4e3a1c75_4 e :=
  event_iff check_55aa4e3a1c75_4 e
example : tests check_55aa4e3a1c75_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十一条（节选）　上级国家机关和有关部门，应当帮助民族自治地方大量培养少数民族干部，
正向行为及其限定核对
-/
def check_b8a9cbb76102_21 : Rule :=
  ⟨"上级国家机关和有关部门，", .duty, none, "帮助", "民族自治地方大量培养少数民族干部"⟩
theorem rule_b8a9cbb76102_21 (e : Evidence) :
    review check_b8a9cbb76102_21 e = .fulfilled ∨ review check_b8a9cbb76102_21 e = .exercised ∨
      review check_b8a9cbb76102_21 e = .prohibited ↔ occurred check_b8a9cbb76102_21 e :=
  event_iff check_b8a9cbb76102_21 e
example : tests check_b8a9cbb76102_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十三条（节选）　民族自治地方的自治机关录用工作人员时，对实行区域自治的民族和其他少数民族的人员应当给予适当照顾。
正向行为及其限定核对
-/
def check_b8a9cbb76102_23 : Rule :=
  ⟨"民族自治地方的自治机关录用工作人员时，对实行区域自治的民族和其他少数民族的人员", .duty, none, "给予", "适当照顾"⟩
theorem rule_b8a9cbb76102_23 (e : Evidence) :
    review check_b8a9cbb76102_23 e = .fulfilled ∨ review check_b8a9cbb76102_23 e = .exercised ∨
      review check_b8a9cbb76102_23 e = .prohibited ↔ occurred check_b8a9cbb76102_23 e :=
  event_iff check_b8a9cbb76102_23 e
example : tests check_b8a9cbb76102_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第六条（节选）　自然资源、住房和城乡建设、发展改革等部门应当严格执行国家规定的气象探测环境保护标准和范围，
正向行为及其限定核对
-/
def check_cb57d4479c58_6 : Rule :=
  ⟨"自然资源、住房和城乡建设、发展改革等部门", .duty, (some "严格"), "执行", "国家规定的气象探测环境保护标准和范围"⟩
theorem rule_cb57d4479c58_6 (e : Evidence) :
    review check_cb57d4479c58_6 e = .fulfilled ∨ review check_cb57d4479c58_6 e = .exercised ∨
      review check_cb57d4479c58_6 e = .prohibited ↔ occurred check_cb57d4479c58_6 e :=
  event_iff check_cb57d4479c58_6 e
example : tests check_cb57d4479c58_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第八条（节选）　设立职业学校或者职业培训机构，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_f1126cabf11c_8 : Rule :=
  ⟨"设立职业学校或者职业培训机构，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_f1126cabf11c_8 (e : Evidence) :
    review check_f1126cabf11c_8 e = .fulfilled ∨ review check_f1126cabf11c_8 e = .exercised ∨
      review check_f1126cabf11c_8 e = .prohibited ↔ occurred check_f1126cabf11c_8 e :=
  event_iff check_f1126cabf11c_8 e
example : tests check_f1126cabf11c_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七条（节选）　对在道路交通安全工作中有突出贡献的公民、法人和其他组织，各级人民政府应当予以表彰、奖励。
正向行为及其限定核对
-/
def check_c95c89e21102_7 : Rule :=
  ⟨"对在道路交通安全工作中有突出贡献的公民、法人和其他组织，各级人民政府", .duty, none, "予以", "表彰、奖励"⟩
theorem rule_c95c89e21102_7 (e : Evidence) :
    review check_c95c89e21102_7 e = .fulfilled ∨ review check_c95c89e21102_7 e = .exercised ∨
      review check_c95c89e21102_7 e = .prohibited ↔ occurred check_c95c89e21102_7 e :=
  event_iff check_c95c89e21102_7 e
example : tests check_c95c89e21102_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十七条（节选）　学校、幼儿园应当建立心理服务平台或者通过培训校医、引入专业教师、购买专业服务等形式开展学生心理健康服务，
正向行为及其限定核对
-/
def check_ab603a8d45d2_27 : Rule :=
  ⟨"学校、幼儿园", .duty, none, "建立", "心理服务平台或者通过培训校医、引入专业教师、购买专业服务等形式开展学生心理健康服务"⟩
theorem rule_ab603a8d45d2_27 (e : Evidence) :
    review check_ab603a8d45d2_27 e = .fulfilled ∨ review check_ab603a8d45d2_27 e = .exercised ∨
      review check_ab603a8d45d2_27 e = .prohibited ↔ occurred check_ab603a8d45d2_27 e :=
  event_iff check_ab603a8d45d2_27 e
example : tests check_ab603a8d45d2_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十八条（节选）　学校、幼儿园应当协助有关部门和单位建立特殊困境未成年人的信息档案，
正向行为及其限定核对
-/
def check_ab603a8d45d2_28 : Rule :=
  ⟨"学校、幼儿园", .duty, none, "协助", "有关部门和单位建立特殊困境未成年人的信息档案"⟩
theorem rule_ab603a8d45d2_28 (e : Evidence) :
    review check_ab603a8d45d2_28 e = .fulfilled ∨ review check_ab603a8d45d2_28 e = .exercised ∨
      review check_ab603a8d45d2_28 e = .prohibited ↔ occurred check_ab603a8d45d2_28 e :=
  event_iff check_ab603a8d45d2_28 e
example : tests check_ab603a8d45d2_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三十七条（节选）　公共就业服务机构不得从事经营性活动。
禁止行为与对象同案核对
-/
def check_436973e351c5_37 : Rule :=
  ⟨"公共就业服务机构", .ban, none, "从事", "经营性活动"⟩
theorem rule_436973e351c5_37 (e : Evidence) :
    review check_436973e351c5_37 e = .fulfilled ∨ review check_436973e351c5_37 e = .exercised ∨
      review check_436973e351c5_37 e = .prohibited ↔ occurred check_436973e351c5_37 e :=
  event_iff check_436973e351c5_37 e
example : tests check_436973e351c5_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第七条（节选）　施工单位应当依法取得安全生产许可证，
正向行为及其限定核对
-/
def check_6f4ef5f0be3e_7 : Rule :=
  ⟨"施工单位", .duty, (some "依法"), "取得", "安全生产许可证"⟩
theorem rule_6f4ef5f0be3e_7 (e : Evidence) :
    review check_6f4ef5f0be3e_7 e = .fulfilled ∨ review check_6f4ef5f0be3e_7 e = .exercised ∨
      review check_6f4ef5f0be3e_7 e = .prohibited ↔ occurred check_6f4ef5f0be3e_7 e :=
  event_iff check_6f4ef5f0be3e_7 e
example : tests check_6f4ef5f0be3e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十八条（节选）　建设工程计价方式可以采用工程量清单计价办法或者定额计价办法，
可选行为及其限定核对
-/
def check_6f4ef5f0be3e_28 : Rule :=
  ⟨"建设工程计价方式", .option, none, "采用", "工程量清单计价办法或者定额计价办法"⟩
theorem rule_6f4ef5f0be3e_28 (e : Evidence) :
    review check_6f4ef5f0be3e_28 e = .fulfilled ∨ review check_6f4ef5f0be3e_28 e = .exercised ∨
      review check_6f4ef5f0be3e_28 e = .prohibited ↔ occurred check_6f4ef5f0be3e_28 e :=
  event_iff check_6f4ef5f0be3e_28 e
example : tests check_6f4ef5f0be3e_28 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第二十六条（节选）　各级人民政府及有关部门对生活困难的散居少数民族人员，应当给予照顾和救济，
正向行为及其限定核对
-/
def check_862d13e5b518_26 : Rule :=
  ⟨"各级人民政府及有关部门对生活困难的散居少数民族人员，", .duty, none, "给予", "照顾和救济"⟩
theorem rule_862d13e5b518_26 (e : Evidence) :
    review check_862d13e5b518_26 e = .fulfilled ∨ review check_862d13e5b518_26 e = .exercised ∨
      review check_862d13e5b518_26 e = .prohibited ↔ occurred check_862d13e5b518_26 e :=
  event_iff check_862d13e5b518_26 e
example : tests check_862d13e5b518_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第三十二条（节选）　上级人民政府对长期在民族乡（镇）工作的教师、医生及其他专业人才和技术工人应当给予优惠待遇。
正向行为及其限定核对
-/
def check_862d13e5b518_32 : Rule :=
  ⟨"上级人民政府对长期在民族乡（镇）工作的教师、医生及其他专业人才和技术工人", .duty, none, "给予", "优惠待遇"⟩
theorem rule_862d13e5b518_32 (e : Evidence) :
    review check_862d13e5b518_32 e = .fulfilled ∨ review check_862d13e5b518_32 e = .exercised ∨
      review check_862d13e5b518_32 e = .prohibited ↔ occurred check_862d13e5b518_32 e :=
  event_iff check_862d13e5b518_32 e
example : tests check_862d13e5b518_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十条（节选）　林地所有者和使用者，应当保证林地保护利用规划的实施，
正向行为及其限定核对
-/
def check_c5379a1fe1a7_10 : Rule :=
  ⟨"林地所有者和使用者，", .duty, none, "保证", "林地保护利用规划的实施"⟩
theorem rule_c5379a1fe1a7_10 (e : Evidence) :
    review check_c5379a1fe1a7_10 e = .fulfilled ∨ review check_c5379a1fe1a7_10 e = .exercised ∨
      review check_c5379a1fe1a7_10 e = .prohibited ↔ occurred check_c5379a1fe1a7_10 e :=
  event_iff check_c5379a1fe1a7_10 e
example : tests check_c5379a1fe1a7_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十二条（节选）　森林植被恢复费纳入预算外资金管理，专门用于造林营林、恢复森林植被和林地管理工作，不得挪作他用。
禁止行为与对象同案核对
-/
def check_c5379a1fe1a7_22 : Rule :=
  ⟨"森林植被恢复费纳入预算外资金管理，专门用于造林营林、恢复森林植被和林地管理工作，", .ban, none, "挪作", "他用"⟩
theorem rule_c5379a1fe1a7_22 (e : Evidence) :
    review check_c5379a1fe1a7_22 e = .fulfilled ∨ review check_c5379a1fe1a7_22 e = .exercised ∨
      review check_c5379a1fe1a7_22 e = .prohibited ↔ occurred check_c5379a1fe1a7_22 e :=
  event_iff check_c5379a1fe1a7_22 e
example : tests check_c5379a1fe1a7_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第九条（节选）　森林资源流转可以采取转让、转包、出租、互换、入股或者其他合法方式进行。
可选行为及其限定核对
-/
def check_e2a8a2e390c8_9 : Rule :=
  ⟨"森林资源流转", .option, none, "采取", "转让、转包、出租、互换、入股或者其他合法方式进行"⟩
theorem rule_e2a8a2e390c8_9 (e : Evidence) :
    review check_e2a8a2e390c8_9 e = .fulfilled ∨ review check_e2a8a2e390c8_9 e = .exercised ∨
      review check_e2a8a2e390c8_9 e = .prohibited ↔ occurred check_e2a8a2e390c8_9 e :=
  event_iff check_e2a8a2e390c8_9 e
example : tests check_e2a8a2e390c8_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第七条（节选）　森林经营单位和林区村、组的专职或者兼职护林员，应当加强森林巡护，
正向行为及其限定核对
-/
def check_92b41408f060_7 : Rule :=
  ⟨"森林经营单位和林区村、组的专职或者兼职护林员，", .duty, none, "加强", "森林巡护"⟩
theorem rule_92b41408f060_7 (e : Evidence) :
    review check_92b41408f060_7 e = .fulfilled ∨ review check_92b41408f060_7 e = .exercised ∨
      review check_92b41408f060_7 e = .prohibited ↔ occurred check_92b41408f060_7 e :=
  event_iff check_92b41408f060_7 e
example : tests check_92b41408f060_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十八条（节选）　从事建筑能效测评的机构，应当具备国家规定的专业人员和检测设备等条件，
正向行为及其限定核对
-/
def check_eb0208c26ead_28 : Rule :=
  ⟨"从事建筑能效测评的机构，", .duty, none, "具备", "国家规定的专业人员和检测设备等条件"⟩
theorem rule_eb0208c26ead_28 (e : Evidence) :
    review check_eb0208c26ead_28 e = .fulfilled ∨ review check_eb0208c26ead_28 e = .exercised ∨
      review check_eb0208c26ead_28 e = .prohibited ↔ occurred check_eb0208c26ead_28 e :=
  event_iff check_eb0208c26ead_28 e
example : tests check_eb0208c26ead_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第二十二条（节选）　在民用机场电磁环境保护区域内，任何单位或者个人设置的无线电发射设备及产生电磁辐射、反射的设施或者物体，不得妨碍民用航空无线电专用频率的正常使用。
禁止行为与对象同案核对
-/
def check_d4fdb04e05a8_22 : Rule :=
  ⟨"在民用机场电磁环境保护区域内，任何单位或者个人设置的无线电发射设备及产生电磁辐射、反射的设施或者物体，", .ban, none, "妨碍", "民用航空无线电专用频率的正常使用"⟩
theorem rule_d4fdb04e05a8_22 (e : Evidence) :
    review check_d4fdb04e05a8_22 e = .fulfilled ∨ review check_d4fdb04e05a8_22 e = .exercised ∨
      review check_d4fdb04e05a8_22 e = .prohibited ↔ occurred check_d4fdb04e05a8_22 e :=
  event_iff check_d4fdb04e05a8_22 e
example : tests check_d4fdb04e05a8_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第二十二条（节选）　开发利用单位应当采取措施避免或者减少对生态环境的影响。
正向行为及其限定核对
-/
def check_abc73e5515db_22 : Rule :=
  ⟨"开发利用单位", .duty, none, "采取措施", "避免或者减少对生态环境的影响"⟩
theorem rule_abc73e5515db_22 (e : Evidence) :
    review check_abc73e5515db_22 e = .fulfilled ∨ review check_abc73e5515db_22 e = .exercised ∨
      review check_abc73e5515db_22 e = .prohibited ↔ occurred check_abc73e5515db_22 e :=
  event_iff check_abc73e5515db_22 e
example : tests check_abc73e5515db_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第十五条（节选）　政府全额投资或者社会组织、个人捐资建设的船闸，以及已经建成并实行免费通行的船闸不得收取船舶过闸费。
禁止行为与对象同案核对
-/
def check_9e49b8e8a7f1_15 : Rule :=
  ⟨"政府全额投资或者社会组织、个人捐资建设的船闸，以及已经建成并实行免费通行的船闸", .ban, none, "收取", "船舶过闸费"⟩
theorem rule_9e49b8e8a7f1_15 (e : Evidence) :
    review check_9e49b8e8a7f1_15 e = .fulfilled ∨ review check_9e49b8e8a7f1_15 e = .exercised ∨
      review check_9e49b8e8a7f1_15 e = .prohibited ↔ occurred check_9e49b8e8a7f1_15 e :=
  event_iff check_9e49b8e8a7f1_15 e
example : tests check_9e49b8e8a7f1_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第三十九条（节选）　从事水路运输经营活动，应当依法取得经营许可，
正向行为及其限定核对
-/
def check_9e49b8e8a7f1_39 : Rule :=
  ⟨"从事水路运输经营活动，", .duty, (some "依法"), "取得", "经营许可"⟩
theorem rule_9e49b8e8a7f1_39 (e : Evidence) :
    review check_9e49b8e8a7f1_39 e = .fulfilled ∨ review check_9e49b8e8a7f1_39 e = .exercised ∨
      review check_9e49b8e8a7f1_39 e = .prohibited ↔ occurred check_9e49b8e8a7f1_39 e :=
  event_iff check_9e49b8e8a7f1_39 e
example : tests check_9e49b8e8a7f1_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十八条（节选）　河道采砂主管部门应当依法确定中标人或者买受人，
正向行为及其限定核对
-/
def check_4eae8bf072a2_18 : Rule :=
  ⟨"河道采砂主管部门", .duty, (some "依法"), "确定", "中标人或者买受人"⟩
theorem rule_4eae8bf072a2_18 (e : Evidence) :
    review check_4eae8bf072a2_18 e = .fulfilled ∨ review check_4eae8bf072a2_18 e = .exercised ∨
      review check_4eae8bf072a2_18 e = .prohibited ↔ occurred check_4eae8bf072a2_18 e :=
  event_iff check_4eae8bf072a2_18 e
example : tests check_4eae8bf072a2_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第二十八条（节选）　法律服务人员在办理法律援助案件时，凭法律援助公函查阅有关档案资料，有关单位应当给予配合和协助，
正向行为及其限定核对
-/
def check_09bf010a5a0e_28 : Rule :=
  ⟨"法律服务人员在办理法律援助案件时，凭法律援助公函查阅有关档案资料，有关单位", .duty, none, "给予", "配合和协助"⟩
theorem rule_09bf010a5a0e_28 (e : Evidence) :
    review check_09bf010a5a0e_28 e = .fulfilled ∨ review check_09bf010a5a0e_28 e = .exercised ∨
      review check_09bf010a5a0e_28 e = .prohibited ↔ occurred check_09bf010a5a0e_28 e :=
  event_iff check_09bf010a5a0e_28 e
example : tests check_09bf010a5a0e_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第八条（节选）　全社会都应当尊重流动人口，
正向行为及其限定核对
-/
def check_176346ce7c47_8 : Rule :=
  ⟨"全社会都", .duty, none, "尊重", "流动人口"⟩
theorem rule_176346ce7c47_8 (e : Evidence) :
    review check_176346ce7c47_8 e = .fulfilled ∨ review check_176346ce7c47_8 e = .exercised ∨
      review check_176346ce7c47_8 e = .prohibited ↔ occurred check_176346ce7c47_8 e :=
  event_iff check_176346ce7c47_8 e
example : tests check_176346ce7c47_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第五条（节选）　在本省行政区域内从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_ee0d4604dfa3_5 : Rule :=
  ⟨"在本省行政区域内从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_ee0d4604dfa3_5 (e : Evidence) :
    review check_ee0d4604dfa3_5 e = .fulfilled ∨ review check_ee0d4604dfa3_5 e = .exercised ∨
      review check_ee0d4604dfa3_5 e = .prohibited ↔ occurred check_ee0d4604dfa3_5 e :=
  event_iff check_ee0d4604dfa3_5 e
example : tests check_ee0d4604dfa3_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第二十五条（节选）　开展价格认定工作不得收取任何费用。
禁止行为与对象同案核对
-/
def check_b5ad06b48b6d_25 : Rule :=
  ⟨"开展价格认定工作", .ban, none, "收取", "任何费用"⟩
theorem rule_b5ad06b48b6d_25 (e : Evidence) :
    review check_b5ad06b48b6d_25 e = .fulfilled ∨ review check_b5ad06b48b6d_25 e = .exercised ∨
      review check_b5ad06b48b6d_25 e = .prohibited ↔ occurred check_b5ad06b48b6d_25 e :=
  event_iff check_b5ad06b48b6d_25 e
example : tests check_b5ad06b48b6d_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第五十条（节选）　必要时可以依法组织关于特定问题的调查。
可选行为及其限定核对
-/
def check_a6386d3bf255_50 : Rule :=
  ⟨"必要时", .option, (some "依法"), "组织", "关于特定问题的调查"⟩
theorem rule_a6386d3bf255_50 (e : Evidence) :
    review check_a6386d3bf255_50 e = .fulfilled ∨ review check_a6386d3bf255_50 e = .exercised ∨
      review check_a6386d3bf255_50 e = .prohibited ↔ occurred check_a6386d3bf255_50 e :=
  event_iff check_a6386d3bf255_50 e
example : tests check_a6386d3bf255_50 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十三条（节选）　爱国卫生督查员在履行职责时，应当出示相关证件，
正向行为及其限定核对
-/
def check_9b9720f8ac2b_23 : Rule :=
  ⟨"爱国卫生督查员在履行职责时，", .duty, none, "出示", "相关证件"⟩
theorem rule_9b9720f8ac2b_23 (e : Evidence) :
    review check_9b9720f8ac2b_23 e = .fulfilled ∨ review check_9b9720f8ac2b_23 e = .exercised ∨
      review check_9b9720f8ac2b_23 e = .prohibited ↔ occurred check_9b9720f8ac2b_23 e :=
  event_iff check_9b9720f8ac2b_23 e
example : tests check_9b9720f8ac2b_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第三十五条（节选）　从事物业服务业的企业应当具有独立的法人资格和相应的专业技术人员，
正向行为及其限定核对
-/
def check_298c3d502484_35 : Rule :=
  ⟨"从事物业服务业的企业", .duty, none, "具有", "独立的法人资格和相应的专业技术人员"⟩
theorem rule_298c3d502484_35 (e : Evidence) :
    review check_298c3d502484_35 e = .fulfilled ∨ review check_298c3d502484_35 e = .exercised ∨
      review check_298c3d502484_35 e = .prohibited ↔ occurred check_298c3d502484_35 e :=
  event_iff check_298c3d502484_35 e
example : tests check_298c3d502484_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十一条（节选）　业主行使权利不得危及建筑物的安全，
禁止行为与对象同案核对
-/
def check_298c3d502484_51 : Rule :=
  ⟨"业主行使权利", .ban, none, "危及", "建筑物的安全"⟩
theorem rule_298c3d502484_51 (e : Evidence) :
    review check_298c3d502484_51 e = .fulfilled ∨ review check_298c3d502484_51 e = .exercised ∨
      review check_298c3d502484_51 e = .prohibited ↔ occurred check_298c3d502484_51 e :=
  event_iff check_298c3d502484_51 e
example : tests check_298c3d502484_51 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第二十九条（节选）　畜禽养殖和畜禽产品生产应当严格执行国家和省制定的质量安全标准，
正向行为及其限定核对
-/
def check_84aaa05e14de_29 : Rule :=
  ⟨"畜禽养殖和畜禽产品生产", .duty, (some "严格"), "执行", "国家和省制定的质量安全标准"⟩
theorem rule_84aaa05e14de_29 (e : Evidence) :
    review check_84aaa05e14de_29 e = .fulfilled ∨ review check_84aaa05e14de_29 e = .exercised ∨
      review check_84aaa05e14de_29 e = .prohibited ↔ occurred check_84aaa05e14de_29 e :=
  event_iff check_84aaa05e14de_29 e
example : tests check_84aaa05e14de_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第二十四条（节选）　洗车、游泳馆、水上娱乐等高耗水服务业经营者应当采用国家规定的节水技术，
正向行为及其限定核对
-/
def check_bc94d2a8ca32_24 : Rule :=
  ⟨"洗车、游泳馆、水上娱乐等高耗水服务业经营者", .duty, none, "采用", "国家规定的节水技术"⟩
theorem rule_bc94d2a8ca32_24 (e : Evidence) :
    review check_bc94d2a8ca32_24 e = .fulfilled ∨ review check_bc94d2a8ca32_24 e = .exercised ∨
      review check_bc94d2a8ca32_24 e = .prohibited ↔ occurred check_bc94d2a8ca32_24 e :=
  event_iff check_bc94d2a8ca32_24 e
example : tests check_bc94d2a8ca32_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十四条（节选）　距燃煤电厂、煤矿及粉煤灰、煤矸石堆存处50公里运距内的筑路、筑港、回填等工程项目，应当利用粉煤灰或煤矸石。
正向行为及其限定核对
-/
def check_1e422418cc69_14 : Rule :=
  ⟨"距燃煤电厂、煤矿及粉煤灰、煤矸石堆存处50公里运距内的筑路、筑港、回填等工程项目，", .duty, none, "利用", "粉煤灰或煤矸石"⟩
theorem rule_1e422418cc69_14 (e : Evidence) :
    review check_1e422418cc69_14 e = .fulfilled ∨ review check_1e422418cc69_14 e = .exercised ∨
      review check_1e422418cc69_14 e = .prohibited ↔ occurred check_1e422418cc69_14 e :=
  event_iff check_1e422418cc69_14 e
example : tests check_1e422418cc69_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第九条（节选）　较大的车站、机场、港口、宾馆、高等院校、社区、商贸区、旅游区等公共场所应当设置邮政普遍服务的场所，
正向行为及其限定核对
-/
def check_2c9507505cfe_9 : Rule :=
  ⟨"较大的车站、机场、港口、宾馆、高等院校、社区、商贸区、旅游区等公共场所", .duty, none, "设置", "邮政普遍服务的场所"⟩
theorem rule_2c9507505cfe_9 (e : Evidence) :
    review check_2c9507505cfe_9 e = .fulfilled ∨ review check_2c9507505cfe_9 e = .exercised ∨
      review check_2c9507505cfe_9 e = .prohibited ↔ occurred check_2c9507505cfe_9 e :=
  event_iff check_2c9507505cfe_9 e
example : tests check_2c9507505cfe_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十五条（节选）　风景名胜区内的单位、经营者、居民和游客应当保护风景名胜资源，
正向行为及其限定核对
-/
def check_bb41621a16cb_25 : Rule :=
  ⟨"风景名胜区内的单位、经营者、居民和游客", .duty, none, "保护", "风景名胜资源"⟩
theorem rule_bb41621a16cb_25 (e : Evidence) :
    review check_bb41621a16cb_25 e = .fulfilled ∨ review check_bb41621a16cb_25 e = .exercised ∨
      review check_bb41621a16cb_25 e = .prohibited ↔ occurred check_bb41621a16cb_25 e :=
  event_iff check_bb41621a16cb_25 e
example : tests check_bb41621a16cb_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十四条（节选）　编制神农架国家公园规划应当符合国家和省主体功能区划，
正向行为及其限定核对
-/
def check_c51764d30e3d_14 : Rule :=
  ⟨"编制神农架国家公园规划", .duty, none, "符合", "国家和省主体功能区划"⟩
theorem rule_c51764d30e3d_14 (e : Evidence) :
    review check_c51764d30e3d_14 e = .fulfilled ∨ review check_c51764d30e3d_14 e = .exercised ∨
      review check_c51764d30e3d_14 e = .prohibited ↔ occurred check_c51764d30e3d_14 e :=
  event_iff check_c51764d30e3d_14 e
example : tests check_c51764d30e3d_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
