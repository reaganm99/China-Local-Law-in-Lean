import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十一条（节选）　历史城区应当优化公共交通线路设计，
正向行为及其限定核对
-/
def check_d27836e9ba4b_41 : Rule :=
  ⟨"历史城区", .duty, none, "优化", "公共交通线路设计"⟩
theorem rule_d27836e9ba4b_41 (e : Evidence) :
    review check_d27836e9ba4b_41 e = .fulfilled ∨ review check_d27836e9ba4b_41 e = .exercised ∨
      review check_d27836e9ba4b_41 e = .prohibited ↔ occurred check_d27836e9ba4b_41 e :=
  event_iff check_d27836e9ba4b_41 e
example : tests check_d27836e9ba4b_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第十四条（节选）　为学生学习和生活提供有关物品与服务的单位、个人，应当保证其所提供的物品与服务符合安全、卫生标准。
正向行为及其限定核对
-/
def check_143a44566586_14 : Rule :=
  ⟨"为学生学习和生活提供有关物品与服务的单位、个人，", .duty, none, "保证", "其所提供的物品与服务符合安全、卫生标准"⟩
theorem rule_143a44566586_14 (e : Evidence) :
    review check_143a44566586_14 e = .fulfilled ∨ review check_143a44566586_14 e = .exercised ∨
      review check_143a44566586_14 e = .prohibited ↔ occurred check_143a44566586_14 e :=
  event_iff check_143a44566586_14 e
example : tests check_143a44566586_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第四条（节选）　中等职业教育必须全面贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_ab9b3469abc2_4 : Rule :=
  ⟨"中等职业教育", .duty, (some "全面"), "贯彻", "国家的教育方针"⟩
theorem rule_ab9b3469abc2_4 (e : Evidence) :
    review check_ab9b3469abc2_4 e = .fulfilled ∨ review check_ab9b3469abc2_4 e = .exercised ∨
      review check_ab9b3469abc2_4 e = .prohibited ↔ occurred check_ab9b3469abc2_4 e :=
  event_iff check_ab9b3469abc2_4 e
example : tests check_ab9b3469abc2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第六条（节选）　市、区县人民政府应当适应农村经济、科学技术、教育统筹发展的需要，
正向行为及其限定核对
-/
def check_ab9b3469abc2_6 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "适应", "农村经济、科学技术、教育统筹发展的需要"⟩
theorem rule_ab9b3469abc2_6 (e : Evidence) :
    review check_ab9b3469abc2_6 e = .fulfilled ∨ review check_ab9b3469abc2_6 e = .exercised ∨
      review check_ab9b3469abc2_6 e = .prohibited ↔ occurred check_ab9b3469abc2_6 e :=
  event_iff check_ab9b3469abc2_6 e
example : tests check_ab9b3469abc2_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十九条（节选）　中等职业教育机构的文化课、专业课和实习指导教师，必须具备教师资格。
正向行为及其限定核对
-/
def check_ab9b3469abc2_29 : Rule :=
  ⟨"中等职业教育机构的文化课、专业课和实习指导教师，", .duty, none, "具备", "教师资格"⟩
theorem rule_ab9b3469abc2_29 (e : Evidence) :
    review check_ab9b3469abc2_29 e = .fulfilled ∨ review check_ab9b3469abc2_29 e = .exercised ∨
      review check_ab9b3469abc2_29 e = .prohibited ↔ occurred check_ab9b3469abc2_29 e :=
  event_iff check_ab9b3469abc2_29 e
example : tests check_ab9b3469abc2_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第三十条（节选）　场馆单位、举办单位等不得滥用市场支配地位，
禁止行为与对象同案核对
-/
def check_e3e6db7db8c6_30 : Rule :=
  ⟨"场馆单位、举办单位等", .ban, none, "滥用", "市场支配地位"⟩
theorem rule_e3e6db7db8c6_30 (e : Evidence) :
    review check_e3e6db7db8c6_30 e = .fulfilled ∨ review check_e3e6db7db8c6_30 e = .exercised ∨
      review check_e3e6db7db8c6_30 e = .prohibited ↔ occurred check_e3e6db7db8c6_30 e :=
  event_iff check_e3e6db7db8c6_30 e
example : tests check_e3e6db7db8c6_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十一条（节选）　体育活动的经营者应当做好体育设施、器材的维修保养，
正向行为及其限定核对
-/
def check_70f79fc066e5_11 : Rule :=
  ⟨"体育活动的经营者", .duty, none, "做好", "体育设施、器材的维修保养"⟩
theorem rule_70f79fc066e5_11 (e : Evidence) :
    review check_70f79fc066e5_11 e = .fulfilled ∨ review check_70f79fc066e5_11 e = .exercised ∨
      review check_70f79fc066e5_11 e = .prohibited ↔ occurred check_70f79fc066e5_11 e :=
  event_iff check_70f79fc066e5_11 e
example : tests check_70f79fc066e5_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第五条（节选）　大众传播媒介应当做好维护消费者合法权益的宣传，
正向行为及其限定核对
-/
def check_7193f0a2cdcc_5 : Rule :=
  ⟨"大众传播媒介", .duty, none, "做好", "维护消费者合法权益的宣传"⟩
theorem rule_7193f0a2cdcc_5 (e : Evidence) :
    review check_7193f0a2cdcc_5 e = .fulfilled ∨ review check_7193f0a2cdcc_5 e = .exercised ∨
      review check_7193f0a2cdcc_5 e = .prohibited ↔ occurred check_7193f0a2cdcc_5 e :=
  event_iff check_7193f0a2cdcc_5 e
example : tests check_7193f0a2cdcc_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第四条（节选）　本市公园事业的发展应当体现公益性质，
正向行为及其限定核对
-/
def check_429505fb179b_4 : Rule :=
  ⟨"本市公园事业的发展", .duty, none, "体现", "公益性质"⟩
theorem rule_429505fb179b_4 (e : Evidence) :
    review check_429505fb179b_4 e = .fulfilled ∨ review check_429505fb179b_4 e = .exercised ∨
      review check_429505fb179b_4 e = .prohibited ↔ occurred check_429505fb179b_4 e :=
  event_iff check_429505fb179b_4 e
example : tests check_429505fb179b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十七条（节选）　对已经建成的公园应当进行合理改造，
正向行为及其限定核对
-/
def check_429505fb179b_27 : Rule :=
  ⟨"对已经建成的公园", .duty, none, "进行", "合理改造"⟩
theorem rule_429505fb179b_27 (e : Evidence) :
    review check_429505fb179b_27 e = .fulfilled ∨ review check_429505fb179b_27 e = .exercised ∨
      review check_429505fb179b_27 e = .prohibited ↔ occurred check_429505fb179b_27 e :=
  event_iff check_429505fb179b_27 e
example : tests check_429505fb179b_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十三条（节选）　公园管理单位应当加强游园管理，
正向行为及其限定核对
-/
def check_429505fb179b_33 : Rule :=
  ⟨"公园管理单位", .duty, none, "加强", "游园管理"⟩
theorem rule_429505fb179b_33 (e : Evidence) :
    review check_429505fb179b_33 e = .fulfilled ∨ review check_429505fb179b_33 e = .exercised ∨
      review check_429505fb179b_33 e = .prohibited ↔ occurred check_429505fb179b_33 e :=
  event_iff check_429505fb179b_33 e
example : tests check_429505fb179b_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六十条（节选）　公园行政主管部门可以委托符合《中华人民共和国行政处罚法》第十九条规定条件的公园管理单位，
可选行为及其限定核对
-/
def check_429505fb179b_60 : Rule :=
  ⟨"公园行政主管部门", .option, none, "委托", "符合《中华人民共和国行政处罚法》第十九条规定条件的公园管理单位"⟩
theorem rule_429505fb179b_60 (e : Evidence) :
    review check_429505fb179b_60 e = .fulfilled ∨ review check_429505fb179b_60 e = .exercised ∨
      review check_429505fb179b_60 e = .prohibited ↔ occurred check_429505fb179b_60 e :=
  event_iff check_429505fb179b_60 e
example : tests check_429505fb179b_60 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第十九条（节选）　出租汽车经营权使用期限届满，未重新办理经营许可手续，不得从事出租汽车营运活动。
禁止行为与对象同案核对
-/
def check_64a2967834fa_19 : Rule :=
  ⟨"出租汽车经营权使用期限届满，未重新办理经营许可手续，", .ban, none, "从事", "出租汽车营运活动"⟩
theorem rule_64a2967834fa_19 (e : Evidence) :
    review check_64a2967834fa_19 e = .fulfilled ∨ review check_64a2967834fa_19 e = .exercised ∨
      review check_64a2967834fa_19 e = .prohibited ↔ occurred check_64a2967834fa_19 e :=
  event_iff check_64a2967834fa_19 e
example : tests check_64a2967834fa_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十七条（节选）　在遗址建设控制地带内进行工程建设或者从事其他生产经营活动的，不得破坏遗址的历史风貌，
禁止行为与对象同案核对
-/
def check_ae25c5f531da_17 : Rule :=
  ⟨"在遗址建设控制地带内进行工程建设或者从事其他生产经营活动的，", .ban, none, "破坏", "遗址的历史风貌"⟩
theorem rule_ae25c5f531da_17 (e : Evidence) :
    review check_ae25c5f531da_17 e = .fulfilled ∨ review check_ae25c5f531da_17 e = .exercised ∨
      review check_ae25c5f531da_17 e = .prohibited ↔ occurred check_ae25c5f531da_17 e :=
  event_iff check_ae25c5f531da_17 e
example : tests check_ae25c5f531da_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_3c64ec771c33_60 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_3c64ec771c33_60 (e : Evidence) :
    review check_3c64ec771c33_60 e = .fulfilled ∨ review check_3c64ec771c33_60 e = .exercised ∨
      review check_3c64ec771c33_60 e = .prohibited ↔ occurred check_3c64ec771c33_60 e :=
  event_iff check_3c64ec771c33_60 e
example : tests check_3c64ec771c33_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十一条（节选）　建设工程竣工验收后，建设单位和个人不得改变建设工程的使用性质，
禁止行为与对象同案核对
-/
def check_c9ea1e6622f2_51 : Rule :=
  ⟨"建设工程竣工验收后，建设单位和个人", .ban, none, "改变", "建设工程的使用性质"⟩
theorem rule_c9ea1e6622f2_51 (e : Evidence) :
    review check_c9ea1e6622f2_51 e = .fulfilled ∨ review check_c9ea1e6622f2_51 e = .exercised ∨
      review check_c9ea1e6622f2_51 e = .prohibited ↔ occurred check_c9ea1e6622f2_51 e :=
  event_iff check_c9ea1e6622f2_51 e
example : tests check_c9ea1e6622f2_51 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第四十一条（节选）　废旧物品收购经营场所，应当保持环境整洁，
正向行为及其限定核对
-/
def check_1ea097c8c981_41 : Rule :=
  ⟨"废旧物品收购经营场所，", .duty, none, "保持", "环境整洁"⟩
theorem rule_1ea097c8c981_41 (e : Evidence) :
    review check_1ea097c8c981_41 e = .fulfilled ∨ review check_1ea097c8c981_41 e = .exercised ∨
      review check_1ea097c8c981_41 e = .prohibited ↔ occurred check_1ea097c8c981_41 e :=
  event_iff check_1ea097c8c981_41 e
example : tests check_1ea097c8c981_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十一条（节选）　单位和个人向水体和城市排水管网排放的污水应当达到国家、省和市规定的排放水质标准。
正向行为及其限定核对
-/
def check_c71cad8116bb_21 : Rule :=
  ⟨"单位和个人向水体和城市排水管网排放的污水", .duty, none, "达到", "国家、省和市规定的排放水质标准"⟩
theorem rule_c71cad8116bb_21 (e : Evidence) :
    review check_c71cad8116bb_21 e = .fulfilled ∨ review check_c71cad8116bb_21 e = .exercised ∨
      review check_c71cad8116bb_21 e = .prohibited ↔ occurred check_c71cad8116bb_21 e :=
  event_iff check_c71cad8116bb_21 e
example : tests check_c71cad8116bb_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三十三条（节选）　在城市轨道交通地面线路或者高架线路两侧新建、改建建筑物、构筑物或者种植树木的，不得妨碍行车瞭望，
禁止行为与对象同案核对
-/
def check_8b2372de0ece_33 : Rule :=
  ⟨"在城市轨道交通地面线路或者高架线路两侧新建、改建建筑物、构筑物或者种植树木的，", .ban, none, "妨碍", "行车瞭望"⟩
theorem rule_8b2372de0ece_33 (e : Evidence) :
    review check_8b2372de0ece_33 e = .fulfilled ∨ review check_8b2372de0ece_33 e = .exercised ∨
      review check_8b2372de0ece_33 e = .prohibited ↔ occurred check_8b2372de0ece_33 e :=
  event_iff check_8b2372de0ece_33 e
example : tests check_8b2372de0ece_33 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三十九条（节选）　城市轨道交通经营单位，应当保证无障碍设施完好、畅通，
正向行为及其限定核对
-/
def check_8b2372de0ece_39 : Rule :=
  ⟨"城市轨道交通经营单位，", .duty, none, "保证", "无障碍设施完好、畅通"⟩
theorem rule_8b2372de0ece_39 (e : Evidence) :
    review check_8b2372de0ece_39 e = .fulfilled ∨ review check_8b2372de0ece_39 e = .exercised ∨
      review check_8b2372de0ece_39 e = .prohibited ↔ occurred check_8b2372de0ece_39 e :=
  event_iff check_8b2372de0ece_39 e
example : tests check_8b2372de0ece_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十六条（节选）　因自然灾害、恶劣气象条件等原因，严重影响城市轨道交通运营安全的，城市轨道交通经营单位应当停止线路运营或者部分路段运营，
正向行为及其限定核对
-/
def check_8b2372de0ece_56 : Rule :=
  ⟨"因自然灾害、恶劣气象条件等原因，严重影响城市轨道交通运营安全的，城市轨道交通经营单位", .duty, none, "停止", "线路运营或者部分路段运营"⟩
theorem rule_8b2372de0ece_56 (e : Evidence) :
    review check_8b2372de0ece_56 e = .fulfilled ∨ review check_8b2372de0ece_56 e = .exercised ∨
      review check_8b2372de0ece_56 e = .prohibited ↔ occurred check_8b2372de0ece_56 e :=
  event_iff check_8b2372de0ece_56 e
example : tests check_8b2372de0ece_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十一条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_8c883f548e4a_11 : Rule :=
  ⟨"企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员的人选"⟩
theorem rule_8c883f548e4a_11 (e : Evidence) :
    review check_8c883f548e4a_11 e = .fulfilled ∨ review check_8c883f548e4a_11 e = .exercised ∨
      review check_8c883f548e4a_11 e = .prohibited ↔ occurred check_8c883f548e4a_11 e :=
  event_iff check_8c883f548e4a_11 e
example : tests check_8c883f548e4a_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第十四条（节选）　工业企业应当严格执行国家用能产品和设备的能效标准及单位产品能耗限额标准等强制性标准，
正向行为及其限定核对
-/
def check_a705fd01a9b7_14 : Rule :=
  ⟨"工业企业", .duty, (some "严格"), "执行", "国家用能产品和设备的能效标准及单位产品能耗限额标准等强制性标准"⟩
theorem rule_a705fd01a9b7_14 (e : Evidence) :
    review check_a705fd01a9b7_14 e = .fulfilled ∨ review check_a705fd01a9b7_14 e = .exercised ∨
      review check_a705fd01a9b7_14 e = .prohibited ↔ occurred check_a705fd01a9b7_14 e :=
  event_iff check_a705fd01a9b7_14 e
example : tests check_a705fd01a9b7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十二条（节选）　利用城市道路设置停车场、停车位和隔离设施等的，应当符合道路通行功能和承载力要求，
正向行为及其限定核对
-/
def check_138cc67b1861_22 : Rule :=
  ⟨"利用城市道路设置停车场、停车位和隔离设施等的，", .duty, none, "符合", "道路通行功能和承载力要求"⟩
theorem rule_138cc67b1861_22 (e : Evidence) :
    review check_138cc67b1861_22 e = .fulfilled ∨ review check_138cc67b1861_22 e = .exercised ∨
      review check_138cc67b1861_22 e = .prohibited ↔ occurred check_138cc67b1861_22 e :=
  event_iff check_138cc67b1861_22 e
example : tests check_138cc67b1861_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六条（节选）　建筑装饰装修设计、施工应当保证建筑物、构筑物的整体性、抗震性和结构安全。
正向行为及其限定核对
-/
def check_f4013dba9c85_6 : Rule :=
  ⟨"建筑装饰装修设计、施工", .duty, none, "保证", "建筑物、构筑物的整体性、抗震性和结构安全"⟩
theorem rule_f4013dba9c85_6 (e : Evidence) :
    review check_f4013dba9c85_6 e = .fulfilled ∨ review check_f4013dba9c85_6 e = .exercised ∨
      review check_f4013dba9c85_6 e = .prohibited ↔ occurred check_f4013dba9c85_6 e :=
  event_iff check_f4013dba9c85_6 e
example : tests check_f4013dba9c85_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三十一条（节选）　房屋建筑使用者应当保证住宅装饰装修质量和安全，
正向行为及其限定核对
-/
def check_f4013dba9c85_31 : Rule :=
  ⟨"房屋建筑使用者", .duty, none, "保证", "住宅装饰装修质量和安全"⟩
theorem rule_f4013dba9c85_31 (e : Evidence) :
    review check_f4013dba9c85_31 e = .fulfilled ∨ review check_f4013dba9c85_31 e = .exercised ∨
      review check_f4013dba9c85_31 e = .prohibited ↔ occurred check_f4013dba9c85_31 e :=
  event_iff check_f4013dba9c85_31 e
example : tests check_f4013dba9c85_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十六条（节选）　利用建筑物、构筑物设置户外广告，不得妨碍相邻权人的通风、采光、通行等合法权益。
禁止行为与对象同案核对
-/
def check_99a294d7202d_16 : Rule :=
  ⟨"利用建筑物、构筑物设置户外广告，", .ban, none, "妨碍", "相邻权人的通风、采光、通行等合法权益"⟩
theorem rule_99a294d7202d_16 (e : Evidence) :
    review check_99a294d7202d_16 e = .fulfilled ∨ review check_99a294d7202d_16 e = .exercised ∨
      review check_99a294d7202d_16 e = .prohibited ↔ occurred check_99a294d7202d_16 e :=
  event_iff check_99a294d7202d_16 e
example : tests check_99a294d7202d_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十七条（节选）　设置电子显示屏或者其他附带夜景光源的户外广告，应当符合亮度控制标准，
正向行为及其限定核对
-/
def check_99a294d7202d_17 : Rule :=
  ⟨"设置电子显示屏或者其他附带夜景光源的户外广告，", .duty, none, "符合", "亮度控制标准"⟩
theorem rule_99a294d7202d_17 (e : Evidence) :
    review check_99a294d7202d_17 e = .fulfilled ∨ review check_99a294d7202d_17 e = .exercised ∨
      review check_99a294d7202d_17 e = .prohibited ↔ occurred check_99a294d7202d_17 e :=
  event_iff check_99a294d7202d_17 e
example : tests check_99a294d7202d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十七条（节选）　煤炭、矿石、砂石、灰土等易产生扬尘污染物料的运输应当保持车辆整洁，
正向行为及其限定核对
-/
def check_725e4391ea74_17 : Rule :=
  ⟨"煤炭、矿石、砂石、灰土等易产生扬尘污染物料的运输", .duty, none, "保持", "车辆整洁"⟩
theorem rule_725e4391ea74_17 (e : Evidence) :
    review check_725e4391ea74_17 e = .fulfilled ∨ review check_725e4391ea74_17 e = .exercised ∨
      review check_725e4391ea74_17 e = .prohibited ↔ occurred check_725e4391ea74_17 e :=
  event_iff check_725e4391ea74_17 e
example : tests check_725e4391ea74_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十九条（节选）　建筑施工脚手架外侧应当设置符合标准的密目防尘网或者防尘布，
正向行为及其限定核对
-/
def check_725e4391ea74_19 : Rule :=
  ⟨"建筑施工脚手架外侧", .duty, none, "设置", "符合标准的密目防尘网或者防尘布"⟩
theorem rule_725e4391ea74_19 (e : Evidence) :
    review check_725e4391ea74_19 e = .fulfilled ∨ review check_725e4391ea74_19 e = .exercised ∨
      review check_725e4391ea74_19 e = .prohibited ↔ occurred check_725e4391ea74_19 e :=
  event_iff check_725e4391ea74_19 e
example : tests check_725e4391ea74_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十七条（节选）　拆除施工现场必须采取湿法作业。
正向行为及其限定核对
-/
def check_725e4391ea74_27 : Rule :=
  ⟨"拆除施工现场", .duty, none, "采取", "湿法作业"⟩
theorem rule_725e4391ea74_27 (e : Evidence) :
    review check_725e4391ea74_27 e = .fulfilled ∨ review check_725e4391ea74_27 e = .exercised ∨
      review check_725e4391ea74_27 e = .prohibited ↔ occurred check_725e4391ea74_27 e :=
  event_iff check_725e4391ea74_27 e
example : tests check_725e4391ea74_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十八条（节选）　从事易产生扬尘污染的石材、砂石、石灰石等矿石及粘土开采和加工活动的单位和个人，应当依法取得许可并采用先进工艺、设置除尘设施，
正向行为及其限定核对
-/
def check_725e4391ea74_38 : Rule :=
  ⟨"从事易产生扬尘污染的石材、砂石、石灰石等矿石及粘土开采和加工活动的单位和个人，", .duty, (some "依法"), "取得", "许可并采用先进工艺、设置除尘设施"⟩
theorem rule_725e4391ea74_38 (e : Evidence) :
    review check_725e4391ea74_38 e = .fulfilled ∨ review check_725e4391ea74_38 e = .exercised ∨
      review check_725e4391ea74_38 e = .prohibited ↔ occurred check_725e4391ea74_38 e :=
  event_iff check_725e4391ea74_38 e
example : tests check_725e4391ea74_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十九条（节选）　市、区县人民政府和开发区管理委员会应当加强文明行为促进工作相关设施的规划、建设、管理，
正向行为及其限定核对
-/
def check_b941546247ee_39 : Rule :=
  ⟨"市、区县人民政府和开发区管理委员会", .duty, none, "加强", "文明行为促进工作相关设施的规划、建设、管理"⟩
theorem rule_b941546247ee_39 (e : Evidence) :
    review check_b941546247ee_39 e = .fulfilled ∨ review check_b941546247ee_39 e = .exercised ∨
      review check_b941546247ee_39 e = .prohibited ↔ occurred check_b941546247ee_39 e :=
  event_iff check_b941546247ee_39 e
example : tests check_b941546247ee_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十二条（节选）　公共停车场建设应当依法取得土地使用权，
正向行为及其限定核对
-/
def check_e298ba20766e_12 : Rule :=
  ⟨"公共停车场建设", .duty, (some "依法"), "取得", "土地使用权"⟩
theorem rule_e298ba20766e_12 (e : Evidence) :
    review check_e298ba20766e_12 e = .fulfilled ∨ review check_e298ba20766e_12 e = .exercised ∨
      review check_e298ba20766e_12 e = .prohibited ↔ occurred check_e298ba20766e_12 e :=
  event_iff check_e298ba20766e_12 e
example : tests check_e298ba20766e_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十九条（节选）　停车场建设应当符合停车场设计要求，
正向行为及其限定核对
-/
def check_e298ba20766e_19 : Rule :=
  ⟨"停车场建设", .duty, none, "符合", "停车场设计要求"⟩
theorem rule_e298ba20766e_19 (e : Evidence) :
    review check_e298ba20766e_19 e = .fulfilled ∨ review check_e298ba20766e_19 e = .exercised ∨
      review check_e298ba20766e_19 e = .prohibited ↔ occurred check_e298ba20766e_19 e :=
  event_iff check_e298ba20766e_19 e
example : tests check_e298ba20766e_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十三条（节选）　单位、居民住宅区闲置的土地，广场、学校操场、公园、绿地等场所的地下空间，可以采用市场化方式投资建设公共停车场，
可选行为及其限定核对
-/
def check_e298ba20766e_23 : Rule :=
  ⟨"单位、居民住宅区闲置的土地，广场、学校操场、公园、绿地等场所的地下空间，", .option, none, "采用", "市场化方式投资建设公共停车场"⟩
theorem rule_e298ba20766e_23 (e : Evidence) :
    review check_e298ba20766e_23 e = .fulfilled ∨ review check_e298ba20766e_23 e = .exercised ∨
      review check_e298ba20766e_23 e = .prohibited ↔ occurred check_e298ba20766e_23 e :=
  event_iff check_e298ba20766e_23 e
example : tests check_e298ba20766e_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十五条（节选）　公共停车场及公共建筑配建停车场中设置的公共停车位，不得改变公共使用性质和用途。
禁止行为与对象同案核对
-/
def check_e298ba20766e_45 : Rule :=
  ⟨"公共停车场及公共建筑配建停车场中设置的公共停车位，", .ban, none, "改变", "公共使用性质和用途"⟩
theorem rule_e298ba20766e_45 (e : Evidence) :
    review check_e298ba20766e_45 e = .fulfilled ∨ review check_e298ba20766e_45 e = .exercised ∨
      review check_e298ba20766e_45 e = .prohibited ↔ occurred check_e298ba20766e_45 e :=
  event_iff check_e298ba20766e_45 e
example : tests check_e298ba20766e_45 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十条（节选）　基础设施、公共设施和企业生产经营性设施工程施工，应当使用符合工程质量要求的建筑材料和构件，
正向行为及其限定核对
-/
def check_d93acc19c5bc_20 : Rule :=
  ⟨"基础设施、公共设施和企业生产经营性设施工程施工，", .duty, none, "使用", "符合工程质量要求的建筑材料和构件"⟩
theorem rule_d93acc19c5bc_20 (e : Evidence) :
    review check_d93acc19c5bc_20 e = .fulfilled ∨ review check_d93acc19c5bc_20 e = .exercised ∨
      review check_d93acc19c5bc_20 e = .prohibited ↔ occurred check_d93acc19c5bc_20 e :=
  event_iff check_d93acc19c5bc_20 e
example : tests check_d93acc19c5bc_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十六条（节选）　现场验线、定点放线应当确定宅基地的位置、面积、四至、基础标高、房屋层高。
正向行为及其限定核对
-/
def check_d93acc19c5bc_36 : Rule :=
  ⟨"现场验线、定点放线", .duty, none, "确定", "宅基地的位置、面积、四至、基础标高、房屋层高"⟩
theorem rule_d93acc19c5bc_36 (e : Evidence) :
    review check_d93acc19c5bc_36 e = .fulfilled ∨ review check_d93acc19c5bc_36 e = .exercised ∨
      review check_d93acc19c5bc_36 e = .prohibited ↔ occurred check_d93acc19c5bc_36 e :=
  event_iff check_d93acc19c5bc_36 e
example : tests check_d93acc19c5bc_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十条（节选）　城市基础设施改造、旧城区改造等，应当结合进行既有民用建筑节能改造。
正向行为及其限定核对
-/
def check_954c46650cc6_30 : Rule :=
  ⟨"城市基础设施改造、旧城区改造等，", .duty, none, "结合", "进行既有民用建筑节能改造"⟩
theorem rule_954c46650cc6_30 (e : Evidence) :
    review check_954c46650cc6_30 e = .fulfilled ∨ review check_954c46650cc6_30 e = .exercised ∨
      review check_954c46650cc6_30 e = .prohibited ↔ occurred check_954c46650cc6_30 e :=
  event_iff check_954c46650cc6_30 e
example : tests check_954c46650cc6_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十一条（节选）　既有公共建筑节能改造及其他实行集中供热的既有民用建筑节能改造，应当安装供热系统调控、用热计量和室内温度调控装置。
正向行为及其限定核对
-/
def check_954c46650cc6_31 : Rule :=
  ⟨"既有公共建筑节能改造及其他实行集中供热的既有民用建筑节能改造，", .duty, none, "安装", "供热系统调控、用热计量和室内温度调控装置"⟩
theorem rule_954c46650cc6_31 (e : Evidence) :
    review check_954c46650cc6_31 e = .fulfilled ∨ review check_954c46650cc6_31 e = .exercised ∨
      review check_954c46650cc6_31 e = .prohibited ↔ occurred check_954c46650cc6_31 e :=
  event_iff check_954c46650cc6_31 e
example : tests check_954c46650cc6_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第五十条（节选）　民用建筑装饰性景观照明应当采用节能环保产品，
正向行为及其限定核对
-/
def check_954c46650cc6_50 : Rule :=
  ⟨"民用建筑装饰性景观照明", .duty, none, "采用", "节能环保产品"⟩
theorem rule_954c46650cc6_50 (e : Evidence) :
    review check_954c46650cc6_50 e = .fulfilled ∨ review check_954c46650cc6_50 e = .exercised ∨
      review check_954c46650cc6_50 e = .prohibited ↔ occurred check_954c46650cc6_50 e :=
  event_iff check_954c46650cc6_50 e
example : tests check_954c46650cc6_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十九条（节选）　城镇周边村庄应当纳入城镇污水集中处理体系；
正向行为及其限定核对
-/
def check_13c7196527c7_49 : Rule :=
  ⟨"城镇周边村庄", .duty, none, "纳入", "城镇污水集中处理体系"⟩
theorem rule_13c7196527c7_49 (e : Evidence) :
    review check_13c7196527c7_49 e = .fulfilled ∨ review check_13c7196527c7_49 e = .exercised ∨
      review check_13c7196527c7_49 e = .prohibited ↔ occurred check_13c7196527c7_49 e :=
  event_iff check_13c7196527c7_49 e
example : tests check_13c7196527c7_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二十二条（节选）　出租或者出借房屋给流动人口居住的单位和个人，应当协助政府做好流动人口计划生育工作，
正向行为及其限定核对
-/
def check_4c967de3368c_22 : Rule :=
  ⟨"出租或者出借房屋给流动人口居住的单位和个人，", .duty, none, "协助", "政府做好流动人口计划生育工作"⟩
theorem rule_4c967de3368c_22 (e : Evidence) :
    review check_4c967de3368c_22 e = .fulfilled ∨ review check_4c967de3368c_22 e = .exercised ∨
      review check_4c967de3368c_22 e = .prohibited ↔ occurred check_4c967de3368c_22 e :=
  event_iff check_4c967de3368c_22 e
example : tests check_4c967de3368c_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十二条（节选）　编制湿地保护规划，应当体现维护生态平衡、实现人与自然和谐相处的要求，
正向行为及其限定核对
-/
def check_216763adea20_12 : Rule :=
  ⟨"编制湿地保护规划，", .duty, none, "体现", "维护生态平衡、实现人与自然和谐相处的要求"⟩
theorem rule_216763adea20_12 (e : Evidence) :
    review check_216763adea20_12 e = .fulfilled ∨ review check_216763adea20_12 e = .exercised ∨
      review check_216763adea20_12 e = .prohibited ↔ occurred check_216763adea20_12 e :=
  event_iff check_216763adea20_12 e
example : tests check_216763adea20_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十七条（节选）　灞河重点区域内标志标识的设置应当符合相关规范和标准要求，
正向行为及其限定核对
-/
def check_fb8aa0af7602_17 : Rule :=
  ⟨"灞河重点区域内标志标识的设置", .duty, none, "符合", "相关规范和标准要求"⟩
theorem rule_fb8aa0af7602_17 (e : Evidence) :
    review check_fb8aa0af7602_17 e = .fulfilled ∨ review check_fb8aa0af7602_17 e = .exercised ∨
      review check_fb8aa0af7602_17 e = .prohibited ↔ occurred check_fb8aa0af7602_17 e :=
  event_iff check_fb8aa0af7602_17 e
example : tests check_fb8aa0af7602_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十八条（节选）　灞河重点区域内夜景照明应当符合生态环境保护及风貌管控要求，
正向行为及其限定核对
-/
def check_fb8aa0af7602_18 : Rule :=
  ⟨"灞河重点区域内夜景照明", .duty, none, "符合", "生态环境保护及风貌管控要求"⟩
theorem rule_fb8aa0af7602_18 (e : Evidence) :
    review check_fb8aa0af7602_18 e = .fulfilled ∨ review check_fb8aa0af7602_18 e = .exercised ∨
      review check_fb8aa0af7602_18 e = .prohibited ↔ occurred check_fb8aa0af7602_18 e :=
  event_iff check_fb8aa0af7602_18 e
example : tests check_fb8aa0af7602_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第十六条（节选）　业主大会会议可以采用集体讨论或者书面征求意见的形式召开。
可选行为及其限定核对
-/
def check_299bd6a0a564_16 : Rule :=
  ⟨"业主大会会议", .option, none, "采用", "集体讨论或者书面征求意见的形式召开"⟩
theorem rule_299bd6a0a564_16 (e : Evidence) :
    review check_299bd6a0a564_16 e = .fulfilled ∨ review check_299bd6a0a564_16 e = .exercised ∨
      review check_299bd6a0a564_16 e = .prohibited ↔ occurred check_299bd6a0a564_16 e :=
  event_iff check_299bd6a0a564_16 e
example : tests check_299bd6a0a564_16 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位、居民委员会、村民委员会，应当组织动员本单位或者本居住区的健康适龄公民自愿参与献血。
正向行为及其限定核对
-/
def check_9bda1af5ee4e_9 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、居民委员会、村民委员会，", .duty, none, "组织", "动员本单位或者本居住区的健康适龄公民自愿参与献血"⟩
theorem rule_9bda1af5ee4e_9 (e : Evidence) :
    review check_9bda1af5ee4e_9 e = .fulfilled ∨ review check_9bda1af5ee4e_9 e = .exercised ∨
      review check_9bda1af5ee4e_9 e = .prohibited ↔ occurred check_9bda1af5ee4e_9 e :=
  event_iff check_9bda1af5ee4e_9 e
example : tests check_9bda1af5ee4e_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十六条（节选）　在噪声敏感建筑物集中区域，不得从事采用机械方式切割、加工金属、石材、木材等材料，
禁止行为与对象同案核对
-/
def check_0ca721803c3d_16 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，", .ban, none, "从事", "采用机械方式切割、加工金属、石材、木材等材料"⟩
theorem rule_0ca721803c3d_16 (e : Evidence) :
    review check_0ca721803c3d_16 e = .fulfilled ∨ review check_0ca721803c3d_16 e = .exercised ∨
      review check_0ca721803c3d_16 e = .prohibited ↔ occurred check_0ca721803c3d_16 e :=
  event_iff check_0ca721803c3d_16 e
example : tests check_0ca721803c3d_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第十七条（节选）　规划确定的生活垃圾收集、转运、处理、回收利用设施建设用地，未经法定程序，不得改变用途。
禁止行为与对象同案核对
-/
def check_bd90f033091b_17 : Rule :=
  ⟨"规划确定的生活垃圾收集、转运、处理、回收利用设施建设用地，未经法定程序，", .ban, none, "改变", "用途"⟩
theorem rule_bd90f033091b_17 (e : Evidence) :
    review check_bd90f033091b_17 e = .fulfilled ∨ review check_bd90f033091b_17 e = .exercised ∨
      review check_bd90f033091b_17 e = .prohibited ↔ occurred check_bd90f033091b_17 e :=
  event_iff check_bd90f033091b_17 e
example : tests check_bd90f033091b_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三条（节选）　科技创新工作应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_545fe7bb1520_3 : Rule :=
  ⟨"科技创新工作", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_545fe7bb1520_3 (e : Evidence) :
    review check_545fe7bb1520_3 e = .fulfilled ∨ review check_545fe7bb1520_3 e = .exercised ∨
      review check_545fe7bb1520_3 e = .prohibited ↔ occurred check_545fe7bb1520_3 e :=
  event_iff check_545fe7bb1520_3 e
example : tests check_545fe7bb1520_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十四条（节选）　市、区县人民政府应当保障民营经济组织依法参与市场公平竞争的权利，
正向行为及其限定核对
-/
def check_545fe7bb1520_34 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "保障", "民营经济组织依法参与市场公平竞争的权利"⟩
theorem rule_545fe7bb1520_34 (e : Evidence) :
    review check_545fe7bb1520_34 e = .fulfilled ∨ review check_545fe7bb1520_34 e = .exercised ∨
      review check_545fe7bb1520_34 e = .prohibited ↔ occurred check_545fe7bb1520_34 e :=
  event_iff check_545fe7bb1520_34 e
example : tests check_545fe7bb1520_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十条（节选）　对承担急难险重科研攻关任务、重大基础研究或者长期在高危岗位、基层和野外从事科研工作并做出重要贡献的科研人员，在人才评价中应当给予相应支持。
正向行为及其限定核对
-/
def check_545fe7bb1520_40 : Rule :=
  ⟨"对承担急难险重科研攻关任务、重大基础研究或者长期在高危岗位、基层和野外从事科研工作并做出重要贡献的科研人员，在人才评价中", .duty, none, "给予", "相应支持"⟩
theorem rule_545fe7bb1520_40 (e : Evidence) :
    review check_545fe7bb1520_40 e = .fulfilled ∨ review check_545fe7bb1520_40 e = .exercised ∨
      review check_545fe7bb1520_40 e = .prohibited ↔ occurred check_545fe7bb1520_40 e :=
  event_iff check_545fe7bb1520_40 e
example : tests check_545fe7bb1520_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四十七条（节选）　饮用水水源保护区内，禁止设置排污口，
禁止行为与对象同案核对
-/
def check_d3c2dd0ec7f5_47 : Rule :=
  ⟨"饮用水水源保护区内，", .ban, none, "设置", "排污口"⟩
theorem rule_d3c2dd0ec7f5_47 (e : Evidence) :
    review check_d3c2dd0ec7f5_47 e = .fulfilled ∨ review check_d3c2dd0ec7f5_47 e = .exercised ∨
      review check_d3c2dd0ec7f5_47 e = .prohibited ↔ occurred check_d3c2dd0ec7f5_47 e :=
  event_iff check_d3c2dd0ec7f5_47 e
example : tests check_d3c2dd0ec7f5_47 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十三条（节选）　城镇园林绿化应当提高用水效率，
正向行为及其限定核对
-/
def check_4cd559c5f47e_33 : Rule :=
  ⟨"城镇园林绿化", .duty, none, "提高", "用水效率"⟩
theorem rule_4cd559c5f47e_33 (e : Evidence) :
    review check_4cd559c5f47e_33 e = .fulfilled ∨ review check_4cd559c5f47e_33 e = .exercised ∨
      review check_4cd559c5f47e_33 e = .prohibited ↔ occurred check_4cd559c5f47e_33 e :=
  event_iff check_4cd559c5f47e_33 e
example : tests check_4cd559c5f47e_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四十一条（节选）　从事犬类经营活动，应当具有专门场所。
正向行为及其限定核对
-/
def check_763c0c26e42b_41 : Rule :=
  ⟨"从事犬类经营活动，", .duty, none, "具有", "专门场所"⟩
theorem rule_763c0c26e42b_41 (e : Evidence) :
    review check_763c0c26e42b_41 e = .fulfilled ∨ review check_763c0c26e42b_41 e = .exercised ∨
      review check_763c0c26e42b_41 e = .prohibited ↔ occurred check_763c0c26e42b_41 e :=
  event_iff check_763c0c26e42b_41 e
example : tests check_763c0c26e42b_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十一条（节选）　编制集中供热专项规划，应当体现城乡统筹、节能减排、科学配置热源、长远与近期相结合的要求，
正向行为及其限定核对
-/
def check_e4c0864c3966_11 : Rule :=
  ⟨"编制集中供热专项规划，", .duty, none, "体现", "城乡统筹、节能减排、科学配置热源、长远与近期相结合的要求"⟩
theorem rule_e4c0864c3966_11 (e : Evidence) :
    review check_e4c0864c3966_11 e = .fulfilled ∨ review check_e4c0864c3966_11 e = .exercised ∨
      review check_e4c0864c3966_11 e = .prohibited ↔ occurred check_e4c0864c3966_11 e :=
  event_iff check_e4c0864c3966_11 e
example : tests check_e4c0864c3966_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第五十三条（节选）　供热企业工作人员对用户室内供热设施检查、维修时，应当出示有效工作证件，
正向行为及其限定核对
-/
def check_e4c0864c3966_53 : Rule :=
  ⟨"供热企业工作人员对用户室内供热设施检查、维修时，", .duty, none, "出示", "有效工作证件"⟩
theorem rule_e4c0864c3966_53 (e : Evidence) :
    review check_e4c0864c3966_53 e = .fulfilled ∨ review check_e4c0864c3966_53 e = .exercised ∨
      review check_e4c0864c3966_53 e = .prohibited ↔ occurred check_e4c0864c3966_53 e :=
  event_iff check_e4c0864c3966_53 e
example : tests check_e4c0864c3966_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
