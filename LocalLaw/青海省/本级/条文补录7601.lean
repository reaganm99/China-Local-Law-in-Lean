import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十七条（节选）　景区管理局和青海湖景区所在地各级人民政府应当建设污水、垃圾收集处理设施，
正向行为及其限定核对
-/
def check_ca7e241896f9_27 : Rule :=
  ⟨"景区管理局和青海湖景区所在地各级人民政府", .duty, none, "建设", "污水、垃圾收集处理设施"⟩
theorem rule_ca7e241896f9_27 (e : Evidence) :
    review check_ca7e241896f9_27 e = .fulfilled ∨ review check_ca7e241896f9_27 e = .exercised ∨
      review check_ca7e241896f9_27 e = .prohibited ↔ occurred check_ca7e241896f9_27 e :=
  event_iff check_ca7e241896f9_27 e
example : tests check_ca7e241896f9_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第三十七条（节选）　设在青海湖景区内的所有单位，应当服从景区管理局对青海湖景区的统一管理。
正向行为及其限定核对
-/
def check_ca7e241896f9_37 : Rule :=
  ⟨"设在青海湖景区内的所有单位，", .duty, none, "服从", "景区管理局对青海湖景区的统一管理"⟩
theorem rule_ca7e241896f9_37 (e : Evidence) :
    review check_ca7e241896f9_37 e = .fulfilled ∨ review check_ca7e241896f9_37 e = .exercised ∨
      review check_ca7e241896f9_37 e = .prohibited ↔ occurred check_ca7e241896f9_37 e :=
  event_iff check_ca7e241896f9_37 e
example : tests check_ca7e241896f9_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_e847b4816944_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_e847b4816944_4 (e : Evidence) :
    review check_e847b4816944_4 e = .fulfilled ∨ review check_e847b4816944_4 e = .exercised ∨
      review check_e847b4816944_4 e = .prohibited ↔ occurred check_e847b4816944_4 e :=
  event_iff check_e847b4816944_4 e
example : tests check_e847b4816944_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_e847b4816944_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_e847b4816944_5 (e : Evidence) :
    review check_e847b4816944_5 e = .fulfilled ∨ review check_e847b4816944_5 e = .exercised ∨
      review check_e847b4816944_5 e = .prohibited ↔ occurred check_e847b4816944_5 e :=
  event_iff check_e847b4816944_5 e
example : tests check_e847b4816944_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第八条（节选）　立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_e847b4816944_8 : Rule :=
  ⟨"立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_e847b4816944_8 (e : Evidence) :
    review check_e847b4816944_8 e = .fulfilled ∨ review check_e847b4816944_8 e = .exercised ∨
      review check_e847b4816944_8 e = .prohibited ↔ occurred check_e847b4816944_8 e :=
  event_iff check_e847b4816944_8 e
example : tests check_e847b4816944_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第九条（节选）　常委会组成人员在闭会期间应当积极参加履职活动，
正向行为及其限定核对
-/
def check_9617f1cc44be_9 : Rule :=
  ⟨"常委会组成人员在闭会期间", .duty, (some "积极"), "参加", "履职活动"⟩
theorem rule_9617f1cc44be_9 (e : Evidence) :
    review check_9617f1cc44be_9 e = .fulfilled ∨ review check_9617f1cc44be_9 e = .exercised ∨
      review check_9617f1cc44be_9 e = .prohibited ↔ occurred check_9617f1cc44be_9 e :=
  event_iff check_9617f1cc44be_9 e
example : tests check_9617f1cc44be_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十五条（节选）　省人民政府审计部门应当依法加强国有资产的审计监督，
正向行为及其限定核对
-/
def check_cf03917619ca_15 : Rule :=
  ⟨"省人民政府审计部门", .duty, (some "依法"), "加强", "国有资产的审计监督"⟩
theorem rule_cf03917619ca_15 (e : Evidence) :
    review check_cf03917619ca_15 e = .fulfilled ∨ review check_cf03917619ca_15 e = .exercised ∨
      review check_cf03917619ca_15 e = .prohibited ↔ occurred check_cf03917619ca_15 e :=
  event_iff check_cf03917619ca_15 e
example : tests check_cf03917619ca_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第八条（节选）　各级人民政府对在人民调解工作中做出显著成绩的人民调解委员会和人民调解员，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_b40bb51e2733_8 : Rule :=
  ⟨"各级人民政府对在人民调解工作中做出显著成绩的人民调解委员会和人民调解员，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_b40bb51e2733_8 (e : Evidence) :
    review check_b40bb51e2733_8 e = .fulfilled ∨ review check_b40bb51e2733_8 e = .exercised ∨
      review check_b40bb51e2733_8 e = .prohibited ↔ occurred check_b40bb51e2733_8 e :=
  event_iff check_b40bb51e2733_8 e
example : tests check_b40bb51e2733_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第十二条（节选）　协商双方首席代表可以书面委托本企业以外的专业人员作为本方协商代表。
可选行为及其限定核对
-/
def check_2e4dd505878b_12 : Rule :=
  ⟨"协商双方首席代表", .option, (some "书面"), "委托", "本企业以外的专业人员作为本方协商代表"⟩
theorem rule_2e4dd505878b_12 (e : Evidence) :
    review check_2e4dd505878b_12 e = .fulfilled ∨ review check_2e4dd505878b_12 e = .exercised ∨
      review check_2e4dd505878b_12 e = .prohibited ↔ occurred check_2e4dd505878b_12 e :=
  event_iff check_2e4dd505878b_12 e
example : tests check_2e4dd505878b_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十六条（节选）　工资集体协商应当采用会议形式。
正向行为及其限定核对
-/
def check_2e4dd505878b_26 : Rule :=
  ⟨"工资集体协商", .duty, none, "采用", "会议形式"⟩
theorem rule_2e4dd505878b_26 (e : Evidence) :
    review check_2e4dd505878b_26 e = .fulfilled ∨ review check_2e4dd505878b_26 e = .exercised ∨
      review check_2e4dd505878b_26 e = .prohibited ↔ occurred check_2e4dd505878b_26 e :=
  event_iff check_2e4dd505878b_26 e
example : tests check_2e4dd505878b_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十九条（节选）　工资集体合同草案应当提交职工代表大会或者职工大会讨论通过，
正向行为及其限定核对
-/
def check_2e4dd505878b_29 : Rule :=
  ⟨"工资集体合同草案", .duty, none, "提交", "职工代表大会或者职工大会讨论通过"⟩
theorem rule_2e4dd505878b_29 (e : Evidence) :
    review check_2e4dd505878b_29 e = .fulfilled ∨ review check_2e4dd505878b_29 e = .exercised ∨
      review check_2e4dd505878b_29 e = .prohibited ↔ occurred check_2e4dd505878b_29 e :=
  event_iff check_2e4dd505878b_29 e
example : tests check_2e4dd505878b_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第七条（节选）　各级人民政府和有关部门、新闻媒体应当宣传优化营商环境的措施和成效，
正向行为及其限定核对
-/
def check_b0874dab98fa_7 : Rule :=
  ⟨"各级人民政府和有关部门、新闻媒体", .duty, none, "宣传", "优化营商环境的措施和成效"⟩
theorem rule_b0874dab98fa_7 (e : Evidence) :
    review check_b0874dab98fa_7 e = .fulfilled ∨ review check_b0874dab98fa_7 e = .exercised ∨
      review check_b0874dab98fa_7 e = .prohibited ↔ occurred check_b0874dab98fa_7 e :=
  event_iff check_b0874dab98fa_7 e
example : tests check_b0874dab98fa_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十二条（节选）　经主席团审议，决定交由常务委员会或者专门委员会在大会闭会后审议的代表议案，专门委员会、常务委员会工作机构或者办事机构应当进行调查研究，
正向行为及其限定核对
-/
def check_19b73bc83fbb_12 : Rule :=
  ⟨"经主席团审议，决定交由常务委员会或者专门委员会在大会闭会后审议的代表议案，专门委员会、常务委员会工作机构或者办事机构", .duty, none, "进行", "调查研究"⟩
theorem rule_19b73bc83fbb_12 (e : Evidence) :
    review check_19b73bc83fbb_12 e = .fulfilled ∨ review check_19b73bc83fbb_12 e = .exercised ∨
      review check_19b73bc83fbb_12 e = .prohibited ↔ occurred check_19b73bc83fbb_12 e :=
  event_iff check_19b73bc83fbb_12 e
example : tests check_19b73bc83fbb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十四条（节选）　申请从事的司法鉴定业务，相关行业对执业资格有特别规定的，应当符合行业规定。
正向行为及其限定核对
-/
def check_10e746c3e530_14 : Rule :=
  ⟨"申请从事的司法鉴定业务，相关行业对执业资格有特别规定的，", .duty, none, "符合", "行业规定"⟩
theorem rule_10e746c3e530_14 (e : Evidence) :
    review check_10e746c3e530_14 e = .fulfilled ∨ review check_10e746c3e530_14 e = .exercised ∨
      review check_10e746c3e530_14 e = .prohibited ↔ occurred check_10e746c3e530_14 e :=
  event_iff check_10e746c3e530_14 e
example : tests check_10e746c3e530_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第四条（节选）　国家生态文明高地建设应当尊重自然、顺应自然、保护自然，
正向行为及其限定核对
-/
def check_725980c6b219_4 : Rule :=
  ⟨"国家生态文明高地建设", .duty, none, "尊重", "自然、顺应自然、保护自然"⟩
theorem rule_725980c6b219_4 (e : Evidence) :
    review check_725980c6b219_4 e = .fulfilled ∨ review check_725980c6b219_4 e = .exercised ∨
      review check_725980c6b219_4 e = .prohibited ↔ occurred check_725980c6b219_4 e :=
  event_iff check_725980c6b219_4 e
example : tests check_725980c6b219_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第六条（节选）　建设国家生态文明高地是全社会的共同责任，应当发挥国家机关、人民团体、企业事业单位、其他组织和公民的作用。
正向行为及其限定核对
-/
def check_725980c6b219_6 : Rule :=
  ⟨"建设国家生态文明高地是全社会的共同责任，", .duty, none, "发挥", "国家机关、人民团体、企业事业单位、其他组织和公民的作用"⟩
theorem rule_725980c6b219_6 (e : Evidence) :
    review check_725980c6b219_6 e = .fulfilled ∨ review check_725980c6b219_6 e = .exercised ∨
      review check_725980c6b219_6 e = .prohibited ↔ occurred check_725980c6b219_6 e :=
  event_iff check_725980c6b219_6 e
example : tests check_725980c6b219_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十六条（节选）　被征收人不得采取伪造文书、恶意串通等方式骗取房屋征收补偿，
禁止行为与对象同案核对
-/
def check_4379b9a28128_46 : Rule :=
  ⟨"被征收人", .ban, none, "采取", "伪造文书、恶意串通等方式骗取房屋征收补偿"⟩
theorem rule_4379b9a28128_46 (e : Evidence) :
    review check_4379b9a28128_46 e = .fulfilled ∨ review check_4379b9a28128_46 e = .exercised ∨
      review check_4379b9a28128_46 e = .prohibited ↔ occurred check_4379b9a28128_46 e :=
  event_iff check_4379b9a28128_46 e
example : tests check_4379b9a28128_46 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十条（节选）　设区的市、县级人民政府应当组织有关部门、单位或者委托第三方机构开展社会稳定风险评估，
正向行为及其限定核对
-/
def check_97e01ac587f5_30 : Rule :=
  ⟨"设区的市、县级人民政府", .duty, none, "组织", "有关部门、单位或者委托第三方机构开展社会稳定风险评估"⟩
theorem rule_97e01ac587f5_30 (e : Evidence) :
    review check_97e01ac587f5_30 e = .fulfilled ∨ review check_97e01ac587f5_30 e = .exercised ∨
      review check_97e01ac587f5_30 e = .prohibited ↔ occurred check_97e01ac587f5_30 e :=
  event_iff check_97e01ac587f5_30 e
example : tests check_97e01ac587f5_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十六条（节选）　房地产开发企业预售商品房的，必须符合法定的预售条件，
正向行为及其限定核对
-/
def check_fbe7b8f32a14_16 : Rule :=
  ⟨"房地产开发企业预售商品房的，", .duty, none, "符合", "法定的预售条件"⟩
theorem rule_fbe7b8f32a14_16 (e : Evidence) :
    review check_fbe7b8f32a14_16 e = .fulfilled ∨ review check_fbe7b8f32a14_16 e = .exercised ∨
      review check_fbe7b8f32a14_16 e = .prohibited ↔ occurred check_fbe7b8f32a14_16 e :=
  event_iff check_fbe7b8f32a14_16 e
example : tests check_fbe7b8f32a14_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十八条（节选）　享受国家优惠政策的居民住宅价格，应当实行政府指导价或者政府定价。
正向行为及其限定核对
-/
def check_fbe7b8f32a14_18 : Rule :=
  ⟨"享受国家优惠政策的居民住宅价格，", .duty, none, "实行", "政府指导价或者政府定价"⟩
theorem rule_fbe7b8f32a14_18 (e : Evidence) :
    review check_fbe7b8f32a14_18 e = .fulfilled ∨ review check_fbe7b8f32a14_18 e = .exercised ∨
      review check_fbe7b8f32a14_18 e = .prohibited ↔ occurred check_fbe7b8f32a14_18 e :=
  event_iff check_fbe7b8f32a14_18 e
example : tests check_fbe7b8f32a14_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十七条（节选）　设立房地产咨询、房地产价格评估、房地产经纪等中介服务机构，应当符合国家规定的条件和资质，
正向行为及其限定核对
-/
def check_fbe7b8f32a14_27 : Rule :=
  ⟨"设立房地产咨询、房地产价格评估、房地产经纪等中介服务机构，", .duty, none, "符合", "国家规定的条件和资质"⟩
theorem rule_fbe7b8f32a14_27 (e : Evidence) :
    review check_fbe7b8f32a14_27 e = .fulfilled ∨ review check_fbe7b8f32a14_27 e = .exercised ∨
      review check_fbe7b8f32a14_27 e = .prohibited ↔ occurred check_fbe7b8f32a14_27 e :=
  event_iff check_fbe7b8f32a14_27 e
example : tests check_fbe7b8f32a14_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十八条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当保持大气污染防治设施的正常使用，
正向行为及其限定核对
-/
def check_938f4dc14bcd_18 : Rule :=
  ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", .duty, none, "保持", "大气污染防治设施的正常使用"⟩
theorem rule_938f4dc14bcd_18 (e : Evidence) :
    review check_938f4dc14bcd_18 e = .fulfilled ∨ review check_938f4dc14bcd_18 e = .exercised ∨
      review check_938f4dc14bcd_18 e = .prohibited ↔ occurred check_938f4dc14bcd_18 e :=
  event_iff check_938f4dc14bcd_18 e
example : tests check_938f4dc14bcd_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第七条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_f3c20823b84a_7 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_f3c20823b84a_7 (e : Evidence) :
    review check_f3c20823b84a_7 e = .fulfilled ∨ review check_f3c20823b84a_7 e = .exercised ∨
      review check_f3c20823b84a_7 e = .prohibited ↔ occurred check_f3c20823b84a_7 e :=
  event_iff check_f3c20823b84a_7 e
example : tests check_f3c20823b84a_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十条（节选）　宗教团体、宗教院校、宗教活动场所所有的房屋和使用的土地等不动产，应当依法办理不动产登记等手续，
正向行为及其限定核对
-/
def check_f3c20823b84a_60 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所所有的房屋和使用的土地等不动产，", .duty, (some "依法"), "办理", "不动产登记等手续"⟩
theorem rule_f3c20823b84a_60 (e : Evidence) :
    review check_f3c20823b84a_60 e = .fulfilled ∨ review check_f3c20823b84a_60 e = .exercised ∨
      review check_f3c20823b84a_60 e = .prohibited ↔ occurred check_f3c20823b84a_60 e :=
  event_iff check_f3c20823b84a_60 e
example : tests check_f3c20823b84a_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十五条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，应当依法进行财产清算，
正向行为及其限定核对
-/
def check_f3c20823b84a_65 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所注销或者终止的，", .duty, (some "依法"), "进行", "财产清算"⟩
theorem rule_f3c20823b84a_65 (e : Evidence) :
    review check_f3c20823b84a_65 e = .fulfilled ∨ review check_f3c20823b84a_65 e = .exercised ∨
      review check_f3c20823b84a_65 e = .prohibited ↔ occurred check_f3c20823b84a_65 e :=
  event_iff check_f3c20823b84a_65 e
example : tests check_f3c20823b84a_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十三条（节选）　生产者应当严格执行产品质量出厂检验制度。
正向行为及其限定核对
-/
def check_21f017c20b8f_23 : Rule :=
  ⟨"生产者", .duty, (some "严格"), "执行", "产品质量出厂检验制度"⟩
theorem rule_21f017c20b8f_23 (e : Evidence) :
    review check_21f017c20b8f_23 e = .fulfilled ∨ review check_21f017c20b8f_23 e = .exercised ∨
      review check_21f017c20b8f_23 e = .prohibited ↔ occurred check_21f017c20b8f_23 e :=
  event_iff check_21f017c20b8f_23 e
example : tests check_21f017c20b8f_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十八条（节选）　代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位必须给予时间保障。
正向行为及其限定核对
-/
def check_934efe060df5_38 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_934efe060df5_38 (e : Evidence) :
    review check_934efe060df5_38 e = .fulfilled ∨ review check_934efe060df5_38 e = .exercised ∨
      review check_934efe060df5_38 e = .prohibited ↔ occurred check_934efe060df5_38 e :=
  event_iff check_934efe060df5_38 e
example : tests check_934efe060df5_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五条（节选）　代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_3f133be2ef77_5 : Rule :=
  ⟨"代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_3f133be2ef77_5 (e : Evidence) :
    review check_3f133be2ef77_5 e = .fulfilled ∨ review check_3f133be2ef77_5 e = .exercised ∨
      review check_3f133be2ef77_5 e = .prohibited ↔ occurred check_3f133be2ef77_5 e :=
  event_iff check_3f133be2ef77_5 e
example : tests check_3f133be2ef77_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十五条（节选）　通过其他方式承包取得的土地承包经营权可以采取转让、出租、入股、抵押或者其他方式流转。
可选行为及其限定核对
-/
def check_3f743455ffc4_25 : Rule :=
  ⟨"通过其他方式承包取得的土地承包经营权", .option, none, "采取", "转让、出租、入股、抵押或者其他方式流转"⟩
theorem rule_3f743455ffc4_25 (e : Evidence) :
    review check_3f743455ffc4_25 e = .fulfilled ∨ review check_3f743455ffc4_25 e = .exercised ∨
      review check_3f743455ffc4_25 e = .prohibited ↔ occurred check_3f743455ffc4_25 e :=
  event_iff check_3f743455ffc4_25 e
example : tests check_3f743455ffc4_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十八条（节选）　通过家庭承包取得的土地承包经营权可以依法采取转包、出租、互换、转让、入股等形式流转。
可选行为及其限定核对
-/
def check_3f743455ffc4_28 : Rule :=
  ⟨"通过家庭承包取得的土地承包经营权", .option, (some "依法"), "采取", "转包、出租、互换、转让、入股等形式流转"⟩
theorem rule_3f743455ffc4_28 (e : Evidence) :
    review check_3f743455ffc4_28 e = .fulfilled ∨ review check_3f743455ffc4_28 e = .exercised ∨
      review check_3f743455ffc4_28 e = .prohibited ↔ occurred check_3f743455ffc4_28 e :=
  event_iff check_3f743455ffc4_28 e
example : tests check_3f743455ffc4_28 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四十五条（节选）　建设单位不得改变临时建筑物、构筑物的使用性质，
禁止行为与对象同案核对
-/
def check_06da40a84176_45 : Rule :=
  ⟨"建设单位", .ban, none, "改变", "临时建筑物、构筑物的使用性质"⟩
theorem rule_06da40a84176_45 (e : Evidence) :
    review check_06da40a84176_45 e = .fulfilled ∨ review check_06da40a84176_45 e = .exercised ∨
      review check_06da40a84176_45 e = .prohibited ↔ occurred check_06da40a84176_45 e :=
  event_iff check_06da40a84176_45 e
example : tests check_06da40a84176_45 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第七条（节选）　各级人民政府和有关部门对保障妇女合法权益成绩显著的组织和个人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_dfad5a081c20_7 : Rule :=
  ⟨"各级人民政府和有关部门对保障妇女合法权益成绩显著的组织和个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_dfad5a081c20_7 (e : Evidence) :
    review check_dfad5a081c20_7 e = .fulfilled ∨ review check_dfad5a081c20_7 e = .exercised ∨
      review check_dfad5a081c20_7 e = .prohibited ↔ occurred check_dfad5a081c20_7 e :=
  event_iff check_dfad5a081c20_7 e
example : tests check_dfad5a081c20_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十条（节选）　工会应当自觉接受职工的监督。
正向行为及其限定核对
-/
def check_caa763980188_30 : Rule :=
  ⟨"工会", .duty, (some "自觉"), "接受", "职工的监督"⟩
theorem rule_caa763980188_30 (e : Evidence) :
    review check_caa763980188_30 e = .fulfilled ∨ review check_caa763980188_30 e = .exercised ∨
      review check_caa763980188_30 e = .prohibited ↔ occurred check_caa763980188_30 e :=
  event_iff check_caa763980188_30 e
example : tests check_caa763980188_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十条（节选）　不可移动文物的所有人、管理人或者使用人，必须保持文物原有的整体性，
正向行为及其限定核对
-/
def check_b050fcd417b2_20 : Rule :=
  ⟨"不可移动文物的所有人、管理人或者使用人，", .duty, none, "保持", "文物原有的整体性"⟩
theorem rule_b050fcd417b2_20 (e : Evidence) :
    review check_b050fcd417b2_20 e = .fulfilled ∨ review check_b050fcd417b2_20 e = .exercised ∨
      review check_b050fcd417b2_20 e = .prohibited ↔ occurred check_b050fcd417b2_20 e :=
  event_iff check_b050fcd417b2_20 e
example : tests check_b050fcd417b2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十六条（节选）　国有文物收藏单位进行文物展览必须具有符合安全规范和展览条件的文物展室。
正向行为及其限定核对
-/
def check_b050fcd417b2_36 : Rule :=
  ⟨"国有文物收藏单位进行文物展览", .duty, none, "具有", "符合安全规范和展览条件的文物展室"⟩
theorem rule_b050fcd417b2_36 (e : Evidence) :
    review check_b050fcd417b2_36 e = .fulfilled ∨ review check_b050fcd417b2_36 e = .exercised ∨
      review check_b050fcd417b2_36 e = .prohibited ↔ occurred check_b050fcd417b2_36 e :=
  event_iff check_b050fcd417b2_36 e
example : tests check_b050fcd417b2_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第六条（节选）　从事测绘活动，应当使用全国统一的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_21a7bf31c675_6 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "全国统一的测绘基准和测绘系统"⟩
theorem rule_21a7bf31c675_6 (e : Evidence) :
    review check_21a7bf31c675_6 e = .fulfilled ∨ review check_21a7bf31c675_6 e = .exercised ∨
      review check_21a7bf31c675_6 e = .prohibited ↔ occurred check_21a7bf31c675_6 e :=
  event_iff check_21a7bf31c675_6 e
example : tests check_21a7bf31c675_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十二条（节选）　跨行政区域河湖所在地的河长制湖长制办公室应当共同推动建立联合共治机制，
正向行为及其限定核对
-/
def check_64ca5f05315d_22 : Rule :=
  ⟨"跨行政区域河湖所在地的河长制湖长制办公室", .duty, (some "共同"), "推动", "建立联合共治机制"⟩
theorem rule_64ca5f05315d_22 (e : Evidence) :
    review check_64ca5f05315d_22 e = .fulfilled ∨ review check_64ca5f05315d_22 e = .exercised ∨
      review check_64ca5f05315d_22 e = .prohibited ↔ occurred check_64ca5f05315d_22 e :=
  event_iff check_64ca5f05315d_22 e
example : tests check_64ca5f05315d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三条（节选）　家庭教育促进工作应当全面贯彻党的教育方针，
正向行为及其限定核对
-/
def check_640598eb8fb8_3 : Rule :=
  ⟨"家庭教育促进工作", .duty, (some "全面"), "贯彻", "党的教育方针"⟩
theorem rule_640598eb8fb8_3 (e : Evidence) :
    review check_640598eb8fb8_3 e = .fulfilled ∨ review check_640598eb8fb8_3 e = .exercised ∨
      review check_640598eb8fb8_3 e = .prohibited ↔ occurred check_640598eb8fb8_3 e :=
  event_iff check_640598eb8fb8_3 e
example : tests check_640598eb8fb8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十六条（节选）　工会、共产主义青年团、科学技术协会、残疾人联合会、关心下一代工作委员会等，应当发挥各自优势协助和配合有关部门做好家庭教育工作。
正向行为及其限定核对
-/
def check_640598eb8fb8_36 : Rule :=
  ⟨"工会、共产主义青年团、科学技术协会、残疾人联合会、关心下一代工作委员会等，", .duty, none, "发挥", "各自优势协助和配合有关部门做好家庭教育工作"⟩
theorem rule_640598eb8fb8_36 (e : Evidence) :
    review check_640598eb8fb8_36 e = .fulfilled ∨ review check_640598eb8fb8_36 e = .exercised ∨
      review check_640598eb8fb8_36 e = .prohibited ↔ occurred check_640598eb8fb8_36 e :=
  event_iff check_640598eb8fb8_36 e
example : tests check_640598eb8fb8_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十二条（节选）　建设工程勘察、设计、施工、监理的招标发包，应当符合国家和省规定的条件，
正向行为及其限定核对
-/
def check_37664d9b87a1_12 : Rule :=
  ⟨"建设工程勘察、设计、施工、监理的招标发包，", .duty, none, "符合", "国家和省规定的条件"⟩
theorem rule_37664d9b87a1_12 (e : Evidence) :
    review check_37664d9b87a1_12 e = .fulfilled ∨ review check_37664d9b87a1_12 e = .exercised ∨
      review check_37664d9b87a1_12 e = .prohibited ↔ occurred check_37664d9b87a1_12 e :=
  event_iff check_37664d9b87a1_12 e
example : tests check_37664d9b87a1_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第三条（节选）　循环经济发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_a8790f13aa39_3 : Rule :=
  ⟨"循环经济发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_a8790f13aa39_3 (e : Evidence) :
    review check_a8790f13aa39_3 e = .fulfilled ∨ review check_a8790f13aa39_3 e = .exercised ∨
      review check_a8790f13aa39_3 e = .prohibited ↔ occurred check_a8790f13aa39_3 e :=
  event_iff check_a8790f13aa39_3 e
example : tests check_a8790f13aa39_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第三十三条（节选）　对废电器电子产品、报废机动车船、废轮胎、废旧光伏组件、废旧风电组件、废铅酸电池、废旧储能和动力锂电池等特定产品进行拆解或者再利用，应当符合有关法律、行政法规的规定，
正向行为及其限定核对
-/
def check_a8790f13aa39_33 : Rule :=
  ⟨"对废电器电子产品、报废机动车船、废轮胎、废旧光伏组件、废旧风电组件、废铅酸电池、废旧储能和动力锂电池等特定产品进行拆解或者再利用，", .duty, none, "符合", "有关法律、行政法规的规定"⟩
theorem rule_a8790f13aa39_33 (e : Evidence) :
    review check_a8790f13aa39_33 e = .fulfilled ∨ review check_a8790f13aa39_33 e = .exercised ∨
      review check_a8790f13aa39_33 e = .prohibited ↔ occurred check_a8790f13aa39_33 e :=
  event_iff check_a8790f13aa39_33 e
example : tests check_a8790f13aa39_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十八条（节选）　户外广告使用的文字、计量单位等应当符合国家规定，
正向行为及其限定核对
-/
def check_0466b24a3275_18 : Rule :=
  ⟨"户外广告使用的文字、计量单位等", .duty, none, "符合", "国家规定"⟩
theorem rule_0466b24a3275_18 (e : Evidence) :
    review check_0466b24a3275_18 e = .fulfilled ∨ review check_0466b24a3275_18 e = .exercised ∨
      review check_0466b24a3275_18 e = .prohibited ↔ occurred check_0466b24a3275_18 e :=
  event_iff check_0466b24a3275_18 e
example : tests check_0466b24a3275_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十九条（节选）　户外广告的安装设置、设计制作应当符合相应的技术质量标准，
正向行为及其限定核对
-/
def check_0466b24a3275_19 : Rule :=
  ⟨"户外广告的安装设置、设计制作", .duty, none, "符合", "相应的技术质量标准"⟩
theorem rule_0466b24a3275_19 (e : Evidence) :
    review check_0466b24a3275_19 e = .fulfilled ∨ review check_0466b24a3275_19 e = .exercised ∨
      review check_0466b24a3275_19 e = .prohibited ↔ occurred check_0466b24a3275_19 e :=
  event_iff check_0466b24a3275_19 e
example : tests check_0466b24a3275_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三条（节选）　发展旅游业应当符合生态文明建设要求，
正向行为及其限定核对
-/
def check_6b7d01b36648_3 : Rule :=
  ⟨"发展旅游业", .duty, none, "符合", "生态文明建设要求"⟩
theorem rule_6b7d01b36648_3 (e : Evidence) :
    review check_6b7d01b36648_3 e = .fulfilled ∨ review check_6b7d01b36648_3 e = .exercised ∨
      review check_6b7d01b36648_3 e = .prohibited ↔ occurred check_6b7d01b36648_3 e :=
  event_iff check_6b7d01b36648_3 e
example : tests check_6b7d01b36648_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第九条（节选）　编制旅游发展规划和重点旅游资源开发利用的专项规划，应当体现地方特色、民族特色、文化内涵、生态环境保护理念和区域功能优势，
正向行为及其限定核对
-/
def check_6b7d01b36648_9 : Rule :=
  ⟨"编制旅游发展规划和重点旅游资源开发利用的专项规划，", .duty, none, "体现", "地方特色、民族特色、文化内涵、生态环境保护理念和区域功能优势"⟩
theorem rule_6b7d01b36648_9 (e : Evidence) :
    review check_6b7d01b36648_9 e = .fulfilled ∨ review check_6b7d01b36648_9 e = .exercised ∨
      review check_6b7d01b36648_9 e = .prohibited ↔ occurred check_6b7d01b36648_9 e :=
  event_iff check_6b7d01b36648_9 e
example : tests check_6b7d01b36648_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第四十条（节选）　经营高空、高速、水上、潜水、探险等高风险旅游项目，应当依法取得经营许可，
正向行为及其限定核对
-/
def check_6b7d01b36648_40 : Rule :=
  ⟨"经营高空、高速、水上、潜水、探险等高风险旅游项目，", .duty, (some "依法"), "取得", "经营许可"⟩
theorem rule_6b7d01b36648_40 (e : Evidence) :
    review check_6b7d01b36648_40 e = .fulfilled ∨ review check_6b7d01b36648_40 e = .exercised ∨
      review check_6b7d01b36648_40 e = .prohibited ↔ occurred check_6b7d01b36648_40 e :=
  event_iff check_6b7d01b36648_40 e
example : tests check_6b7d01b36648_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第二十五条（节选）　航空运输企业以及其他驻场单位、经营服务单位、旅客、货主应当自觉遵守机场的公共秩序，
正向行为及其限定核对
-/
def check_a87929740bc3_25 : Rule :=
  ⟨"航空运输企业以及其他驻场单位、经营服务单位、旅客、货主", .duty, (some "自觉"), "遵守", "机场的公共秩序"⟩
theorem rule_a87929740bc3_25 (e : Evidence) :
    review check_a87929740bc3_25 e = .fulfilled ∨ review check_a87929740bc3_25 e = .exercised ∨
      review check_a87929740bc3_25 e = .prohibited ↔ occurred check_a87929740bc3_25 e :=
  event_iff check_a87929740bc3_25 e
example : tests check_a87929740bc3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第二十一条（节选）　寒潮、霜冻灾害多发区域的各级人民政府以及农业农村、林业草原等有关部门和单位，应当引导农牧民调整农牧业生产布局和种植业结构，
正向行为及其限定核对
-/
def check_6da46b3c6fbf_21 : Rule :=
  ⟨"寒潮、霜冻灾害多发区域的各级人民政府以及农业农村、林业草原等有关部门和单位，", .duty, none, "引导", "农牧民调整农牧业生产布局和种植业结构"⟩
theorem rule_6da46b3c6fbf_21 (e : Evidence) :
    review check_6da46b3c6fbf_21 e = .fulfilled ∨ review check_6da46b3c6fbf_21 e = .exercised ∨
      review check_6da46b3c6fbf_21 e = .prohibited ↔ occurred check_6da46b3c6fbf_21 e :=
  event_iff check_6da46b3c6fbf_21 e
example : tests check_6da46b3c6fbf_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第六条（节选）　民族自治地方和少数民族聚集地方开展法制宣传教育，应当使用当地通用的一种或者几种语言文字。
正向行为及其限定核对
-/
def check_f407cb3cd8e6_6 : Rule :=
  ⟨"民族自治地方和少数民族聚集地方开展法制宣传教育，", .duty, none, "使用", "当地通用的一种或者几种语言文字"⟩
theorem rule_f407cb3cd8e6_6 (e : Evidence) :
    review check_f407cb3cd8e6_6 e = .fulfilled ∨ review check_f407cb3cd8e6_6 e = .exercised ∨
      review check_f407cb3cd8e6_6 e = .prohibited ↔ occurred check_f407cb3cd8e6_6 e :=
  event_iff check_f407cb3cd8e6_6 e
example : tests check_f407cb3cd8e6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第七条（节选）　省电信管理机构、各级人民政府生态环境部门，电信业务经营者和新闻媒体应当做好电信设施安全、电磁辐射等相关知识的宣传普及工作，
正向行为及其限定核对
-/
def check_78c568db1442_7 : Rule :=
  ⟨"省电信管理机构、各级人民政府生态环境部门，电信业务经营者和新闻媒体", .duty, none, "做好", "电信设施安全、电磁辐射等相关知识的宣传普及工作"⟩
theorem rule_78c568db1442_7 (e : Evidence) :
    review check_78c568db1442_7 e = .fulfilled ∨ review check_78c568db1442_7 e = .exercised ∨
      review check_78c568db1442_7 e = .prohibited ↔ occurred check_78c568db1442_7 e :=
  event_iff check_78c568db1442_7 e
example : tests check_78c568db1442_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第十二条（节选）　从事盐湖产业的企业事业单位等应当加强生态环境风险防控，
正向行为及其限定核对
-/
def check_39a728ffefc6_12 : Rule :=
  ⟨"从事盐湖产业的企业事业单位等", .duty, none, "加强", "生态环境风险防控"⟩
theorem rule_39a728ffefc6_12 (e : Evidence) :
    review check_39a728ffefc6_12 e = .fulfilled ∨ review check_39a728ffefc6_12 e = .exercised ∨
      review check_39a728ffefc6_12 e = .prohibited ↔ occurred check_39a728ffefc6_12 e :=
  event_iff check_39a728ffefc6_12 e
example : tests check_39a728ffefc6_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十六条（节选）　图书馆、博物馆、文化馆、纪念馆、体育馆、展览馆、乡镇综合文化站等公益性文化单位，应当利用场馆、设施开展社会科学普及活动。
正向行为及其限定核对
-/
def check_5d4de8d3b67a_16 : Rule :=
  ⟨"图书馆、博物馆、文化馆、纪念馆、体育馆、展览馆、乡镇综合文化站等公益性文化单位，", .duty, none, "利用", "场馆、设施开展社会科学普及活动"⟩
theorem rule_5d4de8d3b67a_16 (e : Evidence) :
    review check_5d4de8d3b67a_16 e = .fulfilled ∨ review check_5d4de8d3b67a_16 e = .exercised ∨
      review check_5d4de8d3b67a_16 e = .prohibited ↔ occurred check_5d4de8d3b67a_16 e :=
  event_iff check_5d4de8d3b67a_16 e
example : tests check_5d4de8d3b67a_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_dc3f6704bba5_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_dc3f6704bba5_3 (e : Evidence) :
    review check_dc3f6704bba5_3 e = .fulfilled ∨ review check_dc3f6704bba5_3 e = .exercised ∨
      review check_dc3f6704bba5_3 e = .prohibited ↔ occurred check_dc3f6704bba5_3 e :=
  event_iff check_dc3f6704bba5_3 e
example : tests check_dc3f6704bba5_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四条（节选）　禁毒工作应当遵循预防为主，
正向行为及其限定核对
-/
def check_dc3f6704bba5_4 : Rule :=
  ⟨"禁毒工作", .duty, none, "遵循", "预防为主"⟩
theorem rule_dc3f6704bba5_4 (e : Evidence) :
    review check_dc3f6704bba5_4 e = .fulfilled ∨ review check_dc3f6704bba5_4 e = .exercised ∨
      review check_dc3f6704bba5_4 e = .prohibited ↔ occurred check_dc3f6704bba5_4 e :=
  event_iff check_dc3f6704bba5_4 e
example : tests check_dc3f6704bba5_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十八条（节选）　图书馆、科技馆、阅览室、基层综合性文化服务中心等公共文化服务场所应当配备禁毒宣传教育读物。
正向行为及其限定核对
-/
def check_dc3f6704bba5_18 : Rule :=
  ⟨"图书馆、科技馆、阅览室、基层综合性文化服务中心等公共文化服务场所", .duty, none, "配备", "禁毒宣传教育读物"⟩
theorem rule_dc3f6704bba5_18 (e : Evidence) :
    review check_dc3f6704bba5_18 e = .fulfilled ∨ review check_dc3f6704bba5_18 e = .exercised ∨
      review check_dc3f6704bba5_18 e = .prohibited ↔ occurred check_dc3f6704bba5_18 e :=
  event_iff check_dc3f6704bba5_18 e
example : tests check_dc3f6704bba5_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十条（节选）　科技馆（宫）、博物馆、青少年校外活动机构和其他科普基地，应当组织科普展览或者科技知识讲座，
正向行为及其限定核对
-/
def check_1c0ae4883950_20 : Rule :=
  ⟨"科技馆（宫）、博物馆、青少年校外活动机构和其他科普基地，", .duty, none, "组织", "科普展览或者科技知识讲座"⟩
theorem rule_1c0ae4883950_20 (e : Evidence) :
    review check_1c0ae4883950_20 e = .fulfilled ∨ review check_1c0ae4883950_20 e = .exercised ∨
      review check_1c0ae4883950_20 e = .prohibited ↔ occurred check_1c0ae4883950_20 e :=
  event_iff check_1c0ae4883950_20 e
example : tests check_1c0ae4883950_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第九条（节选）　老年人养老以居家为基础，家庭成员应当自觉承担家庭责任，
正向行为及其限定核对
-/
def check_c62b7ada4f1a_9 : Rule :=
  ⟨"老年人养老以居家为基础，家庭成员", .duty, (some "自觉"), "承担", "家庭责任"⟩
theorem rule_c62b7ada4f1a_9 (e : Evidence) :
    review check_c62b7ada4f1a_9 e = .fulfilled ∨ review check_c62b7ada4f1a_9 e = .exercised ∨
      review check_c62b7ada4f1a_9 e = .prohibited ↔ occurred check_c62b7ada4f1a_9 e :=
  event_iff check_c62b7ada4f1a_9 e
example : tests check_c62b7ada4f1a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第十七条（节选）　行政许可实施机关不得擅自变更法定行政许可条件或者将同一行政许可事项、环节、步骤拆分实施，
禁止行为明示修饰语核对
-/
def check_3b67ee5ada2f_17 : Rule :=
  ⟨"行政许可实施机关", .ban, (some "擅自"), "变更", "法定行政许可条件或者将同一行政许可事项、环节、步骤拆分实施"⟩
theorem rule_3b67ee5ada2f_17 (e : Evidence) :
    review check_3b67ee5ada2f_17 e = .fulfilled ∨ review check_3b67ee5ada2f_17 e = .exercised ∨
      review check_3b67ee5ada2f_17 e = .prohibited ↔ occurred check_3b67ee5ada2f_17 e :=
  event_iff check_3b67ee5ada2f_17 e
example : tests check_3b67ee5ada2f_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
