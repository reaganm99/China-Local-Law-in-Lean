import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十三条（节选）　自贸试验区应当实行一点接入、一次申报、一次办结的国际贸易单一窗口服务模式，
正向行为及其限定核对
-/
def check_15853e7aa7af_23 : Rule :=
  ⟨"自贸试验区", .duty, none, "实行", "一点接入、一次申报、一次办结的国际贸易单一窗口服务模式"⟩
theorem rule_15853e7aa7af_23 (e : Evidence) :
    review check_15853e7aa7af_23 e = .fulfilled ∨ review check_15853e7aa7af_23 e = .exercised ∨
      review check_15853e7aa7af_23 e = .prohibited ↔ occurred check_15853e7aa7af_23 e :=
  event_iff check_15853e7aa7af_23 e
example : tests check_15853e7aa7af_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十二条（节选）　自贸试验区应当提高监管公众参与水平，
正向行为及其限定核对
-/
def check_15853e7aa7af_62 : Rule :=
  ⟨"自贸试验区", .duty, none, "提高", "监管公众参与水平"⟩
theorem rule_15853e7aa7af_62 (e : Evidence) :
    review check_15853e7aa7af_62 e = .fulfilled ∨ review check_15853e7aa7af_62 e = .exercised ∨
      review check_15853e7aa7af_62 e = .prohibited ↔ occurred check_15853e7aa7af_62 e :=
  event_iff check_15853e7aa7af_62 e
example : tests check_15853e7aa7af_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第四条（节选）　对财政确有困难的乡镇，上级人民政府应当给予必要的补助。
正向行为及其限定核对
-/
def check_771f7932214d_4 : Rule :=
  ⟨"对财政确有困难的乡镇，上级人民政府", .duty, none, "给予", "必要的补助"⟩
theorem rule_771f7932214d_4 (e : Evidence) :
    review check_771f7932214d_4 e = .fulfilled ∨ review check_771f7932214d_4 e = .exercised ∨
      review check_771f7932214d_4 e = .prohibited ↔ occurred check_771f7932214d_4 e :=
  event_iff check_771f7932214d_4 e
example : tests check_771f7932214d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第四十二条（节选）　代表出席本级人民代表大会会议和闭会期间参加由主席团安排的代表活动，其所在单位应当给予时间保障，
正向行为及其限定核对
-/
def check_771f7932214d_42 : Rule :=
  ⟨"代表出席本级人民代表大会会议和闭会期间参加由主席团安排的代表活动，其所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_771f7932214d_42 (e : Evidence) :
    review check_771f7932214d_42 e = .fulfilled ∨ review check_771f7932214d_42 e = .exercised ∨
      review check_771f7932214d_42 e = .prohibited ↔ occurred check_771f7932214d_42 e :=
  event_iff check_771f7932214d_42 e
example : tests check_771f7932214d_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十二条（节选）　人才激励应当实行精神激励和物质激励相结合，
正向行为及其限定核对
-/
def check_e065a9c9c60c_32 : Rule :=
  ⟨"人才激励", .duty, none, "实行", "精神激励和物质激励相结合"⟩
theorem rule_e065a9c9c60c_32 (e : Evidence) :
    review check_e065a9c9c60c_32 e = .fulfilled ∨ review check_e065a9c9c60c_32 e = .exercised ∨
      review check_e065a9c9c60c_32 e = .prohibited ↔ occurred check_e065a9c9c60c_32 e :=
  event_iff check_e065a9c9c60c_32 e
example : tests check_e065a9c9c60c_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第九条（节选）　工商业联合会、企业联合会、企业家协会、行业协会、商会应当加强行业自律，
正向行为及其限定核对
-/
def check_ee848b5b04cf_9 : Rule :=
  ⟨"工商业联合会、企业联合会、企业家协会、行业协会、商会", .duty, none, "加强", "行业自律"⟩
theorem rule_ee848b5b04cf_9 (e : Evidence) :
    review check_ee848b5b04cf_9 e = .fulfilled ∨ review check_ee848b5b04cf_9 e = .exercised ∨
      review check_ee848b5b04cf_9 e = .prohibited ↔ occurred check_ee848b5b04cf_9 e :=
  event_iff check_ee848b5b04cf_9 e
example : tests check_ee848b5b04cf_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十七条（节选）　行政机关不得限制其他地区的个人或者企业到本地区从事生产经营和提供服务，
禁止行为与对象同案核对
-/
def check_ee848b5b04cf_17 : Rule :=
  ⟨"行政机关", .ban, none, "限制", "其他地区的个人或者企业到本地区从事生产经营和提供服务"⟩
theorem rule_ee848b5b04cf_17 (e : Evidence) :
    review check_ee848b5b04cf_17 e = .fulfilled ∨ review check_ee848b5b04cf_17 e = .exercised ∨
      review check_ee848b5b04cf_17 e = .prohibited ↔ occurred check_ee848b5b04cf_17 e :=
  event_iff check_ee848b5b04cf_17 e
example : tests check_ee848b5b04cf_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十一条（节选）　职工方与企业开展工资集体协商，可以提出工资增长、不增长或者负增长的协商要求。
可选行为及其限定核对
-/
def check_bc12a371715c_11 : Rule :=
  ⟨"职工方与企业开展工资集体协商，", .option, none, "提出", "工资增长、不增长或者负增长的协商要求"⟩
theorem rule_bc12a371715c_11 (e : Evidence) :
    review check_bc12a371715c_11 e = .fulfilled ∨ review check_bc12a371715c_11 e = .exercised ∨
      review check_bc12a371715c_11 e = .prohibited ↔ occurred check_bc12a371715c_11 e :=
  event_iff check_bc12a371715c_11 e
example : tests check_bc12a371715c_11 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第十条（节选）　省应当做好优秀运动队伍集训设施的规划和建设，
正向行为及其限定核对
-/
def check_0000635c91b0_10 : Rule :=
  ⟨"省", .duty, none, "做好", "优秀运动队伍集训设施的规划和建设"⟩
theorem rule_0000635c91b0_10 (e : Evidence) :
    review check_0000635c91b0_10 e = .fulfilled ∨ review check_0000635c91b0_10 e = .exercised ∨
      review check_0000635c91b0_10 e = .prohibited ↔ occurred check_0000635c91b0_10 e :=
  event_iff check_0000635c91b0_10 e
example : tests check_0000635c91b0_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第三条（节选）　促进民族地区发展应当贯彻落实创新、协调、绿色、开放、共享的发展理念，
正向行为及其限定核对
-/
def check_f9501bf9e19b_3 : Rule :=
  ⟨"促进民族地区发展", .duty, none, "贯彻", "落实创新、协调、绿色、开放、共享的发展理念"⟩
theorem rule_f9501bf9e19b_3 (e : Evidence) :
    review check_f9501bf9e19b_3 e = .fulfilled ∨ review check_f9501bf9e19b_3 e = .exercised ∨
      review check_f9501bf9e19b_3 e = .prohibited ↔ occurred check_f9501bf9e19b_3 e :=
  event_iff check_f9501bf9e19b_3 e
example : tests check_f9501bf9e19b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三条（节选）　促进科技成果转化应当尊重科技创新和市场规律，
正向行为及其限定核对
-/
def check_2f3252d08cc9_3 : Rule :=
  ⟨"促进科技成果转化", .duty, none, "尊重", "科技创新和市场规律"⟩
theorem rule_2f3252d08cc9_3 (e : Evidence) :
    review check_2f3252d08cc9_3 e = .fulfilled ∨ review check_2f3252d08cc9_3 e = .exercised ∨
      review check_2f3252d08cc9_3 e = .prohibited ↔ occurred check_2f3252d08cc9_3 e :=
  event_iff check_2f3252d08cc9_3 e
example : tests check_2f3252d08cc9_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十四条（节选）　对已经立项即将开工或者正在建设的公路，公路管理机构应当予以公告并依法实施路政管理。
正向行为及其限定核对
-/
def check_98c9515980b5_24 : Rule :=
  ⟨"对已经立项即将开工或者正在建设的公路，公路管理机构", .duty, none, "予以", "公告并依法实施路政管理"⟩
theorem rule_98c9515980b5_24 (e : Evidence) :
    review check_98c9515980b5_24 e = .fulfilled ∨ review check_98c9515980b5_24 e = .exercised ∨
      review check_98c9515980b5_24 e = .prohibited ↔ occurred check_98c9515980b5_24 e :=
  event_iff check_98c9515980b5_24 e
example : tests check_98c9515980b5_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第十条（节选）　生产农业机械产品，应当具备相应的生产条件，
正向行为及其限定核对
-/
def check_4180d4cc159d_10 : Rule :=
  ⟨"生产农业机械产品，", .duty, none, "具备", "相应的生产条件"⟩
theorem rule_4180d4cc159d_10 (e : Evidence) :
    review check_4180d4cc159d_10 e = .fulfilled ∨ review check_4180d4cc159d_10 e = .exercised ∨
      review check_4180d4cc159d_10 e = .prohibited ↔ occurred check_4180d4cc159d_10 e :=
  event_iff check_4180d4cc159d_10 e
example : tests check_4180d4cc159d_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十一条（节选）　农村公路建设项目应当选择具有相应资质的单位施工。
正向行为及其限定核对
-/
def check_03304b9e1c24_21 : Rule :=
  ⟨"农村公路建设项目", .duty, none, "选择", "具有相应资质的单位施工"⟩
theorem rule_03304b9e1c24_21 (e : Evidence) :
    review check_03304b9e1c24_21 e = .fulfilled ∨ review check_03304b9e1c24_21 e = .exercised ∨
      review check_03304b9e1c24_21 e = .prohibited ↔ occurred check_03304b9e1c24_21 e :=
  event_iff check_03304b9e1c24_21 e
example : tests check_03304b9e1c24_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第三十条（节选）　集中交易市场的开办者、柜台出租者和展销会举办者，应当承担经营安全管理责任，
正向行为及其限定核对
-/
def check_da649505dfcc_30 : Rule :=
  ⟨"集中交易市场的开办者、柜台出租者和展销会举办者，", .duty, none, "承担", "经营安全管理责任"⟩
theorem rule_da649505dfcc_30 (e : Evidence) :
    review check_da649505dfcc_30 e = .fulfilled ∨ review check_da649505dfcc_30 e = .exercised ∨
      review check_da649505dfcc_30 e = .prohibited ↔ occurred check_da649505dfcc_30 e :=
  event_iff check_da649505dfcc_30 e
example : tests check_da649505dfcc_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第九条（节选）　在本省的华侨，可以依法申请成立社会团体并开展活动，
可选行为及其限定核对
-/
def check_09e86461a432_9 : Rule :=
  ⟨"在本省的华侨，", .option, (some "依法"), "申请", "成立社会团体并开展活动"⟩
theorem rule_09e86461a432_9 (e : Evidence) :
    review check_09e86461a432_9 e = .fulfilled ∨ review check_09e86461a432_9 e = .exercised ∨
      review check_09e86461a432_9 e = .prohibited ↔ occurred check_09e86461a432_9 e :=
  event_iff check_09e86461a432_9 e
example : tests check_09e86461a432_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十三条（节选）　华侨依法取得用于生产经营的土地，有关部门应当给予确权并发放土地使用权证。
正向行为及其限定核对
-/
def check_09e86461a432_23 : Rule :=
  ⟨"华侨依法取得用于生产经营的土地，有关部门", .duty, none, "给予", "确权并发放土地使用权证"⟩
theorem rule_09e86461a432_23 (e : Evidence) :
    review check_09e86461a432_23 e = .fulfilled ∨ review check_09e86461a432_23 e = .exercised ∨
      review check_09e86461a432_23 e = .prohibited ↔ occurred check_09e86461a432_23 e :=
  event_iff check_09e86461a432_23 e
example : tests check_09e86461a432_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十四条（节选）　华侨投资企业可以依法参加政府采购，
可选行为及其限定核对
-/
def check_09e86461a432_24 : Rule :=
  ⟨"华侨投资企业", .option, (some "依法"), "参加", "政府采购"⟩
theorem rule_09e86461a432_24 (e : Evidence) :
    review check_09e86461a432_24 e = .fulfilled ∨ review check_09e86461a432_24 e = .exercised ∨
      review check_09e86461a432_24 e = .prohibited ↔ occurred check_09e86461a432_24 e :=
  event_iff check_09e86461a432_24 e
example : tests check_09e86461a432_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十条（节选）　市场开办者应当设立市场服务管理机构或者委托具有市场服务管理经营范围的经营主体对市场进行服务管理。
正向行为及其限定核对
-/
def check_a240eddbb710_10 : Rule :=
  ⟨"市场开办者", .duty, none, "设立", "市场服务管理机构或者委托具有市场服务管理经营范围的经营主体对市场进行服务管理"⟩
theorem rule_a240eddbb710_10 (e : Evidence) :
    review check_a240eddbb710_10 e = .fulfilled ∨ review check_a240eddbb710_10 e = .exercised ∨
      review check_a240eddbb710_10 e = .prohibited ↔ occurred check_a240eddbb710_10 e :=
  event_iff check_a240eddbb710_10 e
example : tests check_a240eddbb710_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第六条（节选）　在土地权属纠纷未解决前，任何一方不得改变争议范围内的土地现状，
禁止行为与对象同案核对
-/
def check_b7e614c390f1_6 : Rule :=
  ⟨"在土地权属纠纷未解决前，任何一方", .ban, none, "改变", "争议范围内的土地现状"⟩
theorem rule_b7e614c390f1_6 (e : Evidence) :
    review check_b7e614c390f1_6 e = .fulfilled ∨ review check_b7e614c390f1_6 e = .exercised ∨
      review check_b7e614c390f1_6 e = .prohibited ↔ occurred check_b7e614c390f1_6 e :=
  event_iff check_b7e614c390f1_6 e
example : tests check_b7e614c390f1_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第十三条（节选）　人民政府对双方当事人所提供的证据材料，应当进行调查核实，
正向行为及其限定核对
-/
def check_b7e614c390f1_13 : Rule :=
  ⟨"人民政府对双方当事人所提供的证据材料，", .duty, none, "进行", "调查核实"⟩
theorem rule_b7e614c390f1_13 (e : Evidence) :
    review check_b7e614c390f1_13 e = .fulfilled ∨ review check_b7e614c390f1_13 e = .exercised ∨
      review check_b7e614c390f1_13 e = .prohibited ↔ occurred check_b7e614c390f1_13 e :=
  event_iff check_b7e614c390f1_13 e
example : tests check_b7e614c390f1_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第七条（节选）　地名的命名、更名应当尊重当地地名的历史和现状，
正向行为及其限定核对
-/
def check_de589094c9ee_7 : Rule :=
  ⟨"地名的命名、更名", .duty, none, "尊重", "当地地名的历史和现状"⟩
theorem rule_de589094c9ee_7 (e : Evidence) :
    review check_de589094c9ee_7 e = .fulfilled ∨ review check_de589094c9ee_7 e = .exercised ∨
      review check_de589094c9ee_7 e = .prohibited ↔ occurred check_de589094c9ee_7 e :=
  event_iff check_de589094c9ee_7 e
example : tests check_de589094c9ee_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十四条（节选）　地名的命名、更名应当进行充分论证，
正向行为及其限定核对
-/
def check_de589094c9ee_14 : Rule :=
  ⟨"地名的命名、更名", .duty, none, "进行", "充分论证"⟩
theorem rule_de589094c9ee_14 (e : Evidence) :
    review check_de589094c9ee_14 e = .fulfilled ∨ review check_de589094c9ee_14 e = .exercised ∨
      review check_de589094c9ee_14 e = .prohibited ↔ occurred check_de589094c9ee_14 e :=
  event_iff check_de589094c9ee_14 e
example : tests check_de589094c9ee_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_a9ef6a47ad76_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_a9ef6a47ad76_5 (e : Evidence) :
    review check_a9ef6a47ad76_5 e = .fulfilled ∨ review check_a9ef6a47ad76_5 e = .exercised ∨
      review check_a9ef6a47ad76_5 e = .prohibited ↔ occurred check_a9ef6a47ad76_5 e :=
  event_iff check_a9ef6a47ad76_5 e
example : tests check_a9ef6a47ad76_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_a9ef6a47ad76_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_a9ef6a47ad76_9 (e : Evidence) :
    review check_a9ef6a47ad76_9 e = .fulfilled ∨ review check_a9ef6a47ad76_9 e = .exercised ∨
      review check_a9ef6a47ad76_9 e = .prohibited ↔ occurred check_a9ef6a47ad76_9 e :=
  event_iff check_a9ef6a47ad76_9 e
example : tests check_a9ef6a47ad76_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十四条（节选）　地方性法规草案与省人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a9ef6a47ad76_44 : Rule :=
  ⟨"地方性法规草案与省人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a9ef6a47ad76_44 (e : Evidence) :
    review check_a9ef6a47ad76_44 e = .fulfilled ∨ review check_a9ef6a47ad76_44 e = .exercised ∨
      review check_a9ef6a47ad76_44 e = .prohibited ↔ occurred check_a9ef6a47ad76_44 e :=
  event_iff check_a9ef6a47ad76_44 e
example : tests check_a9ef6a47ad76_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第五条（节选）　各级人民政府及其城市规划行政主管部门应当加强对本条例执行情况和控制性详细规划实施情况的监督检查。
正向行为及其限定核对
-/
def check_dca7ece526e2_5 : Rule :=
  ⟨"各级人民政府及其城市规划行政主管部门", .duty, none, "加强", "对本条例执行情况和控制性详细规划实施情况的监督检查"⟩
theorem rule_dca7ece526e2_5 (e : Evidence) :
    review check_dca7ece526e2_5 e = .fulfilled ∨ review check_dca7ece526e2_5 e = .exercised ∨
      review check_dca7ece526e2_5 e = .prohibited ↔ occurred check_dca7ece526e2_5 e :=
  event_iff check_dca7ece526e2_5 e
example : tests check_dca7ece526e2_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第七条（节选）　公民、法人和其他组织应当支持控制性详细规划的依法实施，
正向行为及其限定核对
-/
def check_dca7ece526e2_7 : Rule :=
  ⟨"公民、法人和其他组织", .duty, none, "支持", "控制性详细规划的依法实施"⟩
theorem rule_dca7ece526e2_7 (e : Evidence) :
    review check_dca7ece526e2_7 e = .fulfilled ∨ review check_dca7ece526e2_7 e = .exercised ∨
      review check_dca7ece526e2_7 e = .prohibited ↔ occurred check_dca7ece526e2_7 e :=
  event_iff check_dca7ece526e2_7 e
example : tests check_dca7ece526e2_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十七条（节选）　经依法批准占用基本农田的单位，应当承担保护所占用基本农田耕作层土壤的义务，
正向行为及其限定核对
-/
def check_7d307a6cf9f1_17 : Rule :=
  ⟨"经依法批准占用基本农田的单位，", .duty, none, "承担", "保护所占用基本农田耕作层土壤的义务"⟩
theorem rule_7d307a6cf9f1_17 (e : Evidence) :
    review check_7d307a6cf9f1_17 e = .fulfilled ∨ review check_7d307a6cf9f1_17 e = .exercised ∨
      review check_7d307a6cf9f1_17 e = .prohibited ↔ occurred check_7d307a6cf9f1_17 e :=
  event_iff check_7d307a6cf9f1_17 e
example : tests check_7d307a6cf9f1_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十八条（节选）　火电、钢铁、石油、化工、平板玻璃、水泥、陶瓷等大气污染重点行业企业及锅炉项目，应当采用污染防治先进可行技术，
正向行为及其限定核对
-/
def check_2365ca7868c5_18 : Rule :=
  ⟨"火电、钢铁、石油、化工、平板玻璃、水泥、陶瓷等大气污染重点行业企业及锅炉项目，", .duty, none, "采用", "污染防治先进可行技术"⟩
theorem rule_2365ca7868c5_18 (e : Evidence) :
    review check_2365ca7868c5_18 e = .fulfilled ∨ review check_2365ca7868c5_18 e = .exercised ∨
      review check_2365ca7868c5_18 e = .prohibited ↔ occurred check_2365ca7868c5_18 e :=
  event_iff check_2365ca7868c5_18 e
example : tests check_2365ca7868c5_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十四条（节选）　运输煤炭、垃圾、渣土、土方、砂石和灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，
正向行为及其限定核对
-/
def check_2365ca7868c5_54 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、土方、砂石和灰浆等散装、流体物料的车辆", .duty, none, "采取", "密闭或者其他有效措施防止物料遗撒造成扬尘污染"⟩
theorem rule_2365ca7868c5_54 (e : Evidence) :
    review check_2365ca7868c5_54 e = .fulfilled ∨ review check_2365ca7868c5_54 e = .exercised ∨
      review check_2365ca7868c5_54 e = .prohibited ↔ occurred check_2365ca7868c5_54 e :=
  event_iff check_2365ca7868c5_54 e
example : tests check_2365ca7868c5_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十六条（节选）　干散货码头应当采取干雾抑尘、喷淋除尘、防风抑尘网或者密闭运输系统等措施降低扬尘污染。
正向行为及其限定核对
-/
def check_2365ca7868c5_56 : Rule :=
  ⟨"干散货码头", .duty, none, "采取", "干雾抑尘、喷淋除尘、防风抑尘网或者密闭运输系统等措施降低扬尘污染"⟩
theorem rule_2365ca7868c5_56 (e : Evidence) :
    review check_2365ca7868c5_56 e = .fulfilled ∨ review check_2365ca7868c5_56 e = .exercised ∨
      review check_2365ca7868c5_56 e = .prohibited ↔ occurred check_2365ca7868c5_56 e :=
  event_iff check_2365ca7868c5_56 e
example : tests check_2365ca7868c5_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十三条（节选）　失业保险基金应当列入预算管理。
正向行为及其限定核对
-/
def check_9a248f14b8e5_13 : Rule :=
  ⟨"失业保险基金", .duty, none, "列入", "预算管理"⟩
theorem rule_9a248f14b8e5_13 (e : Evidence) :
    review check_9a248f14b8e5_13 e = .fulfilled ∨ review check_9a248f14b8e5_13 e = .exercised ∨
      review check_9a248f14b8e5_13 e = .prohibited ↔ occurred check_9a248f14b8e5_13 e :=
  event_iff check_9a248f14b8e5_13 e
example : tests check_9a248f14b8e5_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第六条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_64a6d65d61f0_6 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_64a6d65d61f0_6 (e : Evidence) :
    review check_64a6d65d61f0_6 e = .fulfilled ∨ review check_64a6d65d61f0_6 e = .exercised ∨
      review check_64a6d65d61f0_6 e = .prohibited ↔ occurred check_64a6d65d61f0_6 e :=
  event_iff check_64a6d65d61f0_6 e
example : tests check_64a6d65d61f0_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十条（节选）　编制国土空间规划、开展建设活动应当保护具有历史价值的重点宗教活动场所。
正向行为及其限定核对
-/
def check_64a6d65d61f0_40 : Rule :=
  ⟨"编制国土空间规划、开展建设活动", .duty, none, "保护", "具有历史价值的重点宗教活动场所"⟩
theorem rule_64a6d65d61f0_40 (e : Evidence) :
    review check_64a6d65d61f0_40 e = .fulfilled ∨ review check_64a6d65d61f0_40 e = .exercised ∨
      review check_64a6d65d61f0_40 e = .prohibited ↔ occurred check_64a6d65d61f0_40 e :=
  event_iff check_64a6d65d61f0_40 e
example : tests check_64a6d65d61f0_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十四条（节选）　经省人民政府对外经济贸易工作行政主管部门批准，其产品可以提高内销比例。
可选行为及其限定核对
-/
def check_96c1fcec6903_14 : Rule :=
  ⟨"经省人民政府对外经济贸易工作行政主管部门批准，其产品", .option, none, "提高", "内销比例"⟩
theorem rule_96c1fcec6903_14 (e : Evidence) :
    review check_96c1fcec6903_14 e = .fulfilled ∨ review check_96c1fcec6903_14 e = .exercised ∨
      review check_96c1fcec6903_14 e = .prohibited ↔ occurred check_96c1fcec6903_14 e :=
  event_iff check_96c1fcec6903_14 e
example : tests check_96c1fcec6903_14 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第三条（节选）　不设区的市、市辖区、乡、民族乡、镇的人民政府或者街道办事处应当加强对城市居民委员会工作的指导、支持和帮助，
正向行为及其限定核对
-/
def check_abc328e3d9af_3 : Rule :=
  ⟨"不设区的市、市辖区、乡、民族乡、镇的人民政府或者街道办事处", .duty, none, "加强", "对城市居民委员会工作的指导、支持和帮助"⟩
theorem rule_abc328e3d9af_3 (e : Evidence) :
    review check_abc328e3d9af_3 e = .fulfilled ∨ review check_abc328e3d9af_3 e = .exercised ∨
      review check_abc328e3d9af_3 e = .prohibited ↔ occurred check_abc328e3d9af_3 e :=
  event_iff check_abc328e3d9af_3 e
example : tests check_abc328e3d9af_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十一条（节选）　婚姻关系被依法解除后，未成年子女协议、调解或者判决由一方直接抚养的，任何人不得妨碍其行使抚养权，
禁止行为与对象同案核对
-/
def check_085a7ebd5578_51 : Rule :=
  ⟨"婚姻关系被依法解除后，未成年子女协议、调解或者判决由一方直接抚养的，任何人", .ban, none, "妨碍", "其行使抚养权"⟩
theorem rule_085a7ebd5578_51 (e : Evidence) :
    review check_085a7ebd5578_51 e = .fulfilled ∨ review check_085a7ebd5578_51 e = .exercised ∨
      review check_085a7ebd5578_51 e = .prohibited ↔ occurred check_085a7ebd5578_51 e :=
  event_iff check_085a7ebd5578_51 e
example : tests check_085a7ebd5578_51 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十六条（节选）　律师应当维护国家法律正确实施，
正向行为及其限定核对
-/
def check_3f7309f9e04f_46 : Rule :=
  ⟨"律师", .duty, none, "维护", "国家法律正确实施"⟩
theorem rule_3f7309f9e04f_46 (e : Evidence) :
    review check_3f7309f9e04f_46 e = .fulfilled ∨ review check_3f7309f9e04f_46 e = .exercised ∨
      review check_3f7309f9e04f_46 e = .prohibited ↔ occurred check_3f7309f9e04f_46 e :=
  event_iff check_3f7309f9e04f_46 e
example : tests check_3f7309f9e04f_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十条（节选）　确需利用文物保护单位拍摄电影、电视或者举办大型文化活动的，拍摄单位或者举办者应当征得文物管理人同意，
正向行为及其限定核对
-/
def check_796684305ebc_20 : Rule :=
  ⟨"确需利用文物保护单位拍摄电影、电视或者举办大型文化活动的，拍摄单位或者举办者", .duty, none, "征得", "文物管理人同意"⟩
theorem rule_796684305ebc_20 (e : Evidence) :
    review check_796684305ebc_20 e = .fulfilled ∨ review check_796684305ebc_20 e = .exercised ∨
      review check_796684305ebc_20 e = .prohibited ↔ occurred check_796684305ebc_20 e :=
  event_iff check_796684305ebc_20 e
example : tests check_796684305ebc_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四条（节选）　村民委员会应当维护中国共产党农村基层组织的领导核心地位。
正向行为及其限定核对
-/
def check_232e4e643036_4 : Rule :=
  ⟨"村民委员会", .duty, none, "维护", "中国共产党农村基层组织的领导核心地位"⟩
theorem rule_232e4e643036_4 (e : Evidence) :
    review check_232e4e643036_4 e = .fulfilled ∨ review check_232e4e643036_4 e = .exercised ∨
      review check_232e4e643036_4 e = .prohibited ↔ occurred check_232e4e643036_4 e :=
  event_iff check_232e4e643036_4 e
example : tests check_232e4e643036_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第四条（节选）　省、市国家机关应当保障民族自治地方的自治机关行使自治权，
正向行为及其限定核对
-/
def check_20b9e05bf9b0_4 : Rule :=
  ⟨"省、市国家机关", .duty, none, "保障", "民族自治地方的自治机关行使自治权"⟩
theorem rule_20b9e05bf9b0_4 (e : Evidence) :
    review check_20b9e05bf9b0_4 e = .fulfilled ∨ review check_20b9e05bf9b0_4 e = .exercised ∨
      review check_20b9e05bf9b0_4 e = .prohibited ↔ occurred check_20b9e05bf9b0_4 e :=
  event_iff check_20b9e05bf9b0_4 e
example : tests check_20b9e05bf9b0_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十二条（节选）　专业规划应当服从综合规划。
正向行为及其限定核对
-/
def check_f60d1610963a_12 : Rule :=
  ⟨"专业规划", .duty, none, "服从", "综合规划"⟩
theorem rule_f60d1610963a_12 (e : Evidence) :
    review check_f60d1610963a_12 e = .fulfilled ∨ review check_f60d1610963a_12 e = .exercised ∨
      review check_f60d1610963a_12 e = .prohibited ↔ occurred check_f60d1610963a_12 e :=
  event_iff check_f60d1610963a_12 e
example : tests check_f60d1610963a_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十七条（节选）　开发利用水资源，应当服从防洪总体安排，
正向行为及其限定核对
-/
def check_f60d1610963a_17 : Rule :=
  ⟨"开发利用水资源，", .duty, none, "服从", "防洪总体安排"⟩
theorem rule_f60d1610963a_17 (e : Evidence) :
    review check_f60d1610963a_17 e = .fulfilled ∨ review check_f60d1610963a_17 e = .exercised ∨
      review check_f60d1610963a_17 e = .prohibited ↔ occurred check_f60d1610963a_17 e :=
  event_iff check_f60d1610963a_17 e
example : tests check_f60d1610963a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第四十一条（节选）　河道岸线的利用和建设，应当服从防洪规划、河道岸线规划和航道规划，
正向行为及其限定核对
-/
def check_f60d1610963a_41 : Rule :=
  ⟨"河道岸线的利用和建设，", .duty, none, "服从", "防洪规划、河道岸线规划和航道规划"⟩
theorem rule_f60d1610963a_41 (e : Evidence) :
    review check_f60d1610963a_41 e = .fulfilled ∨ review check_f60d1610963a_41 e = .exercised ∨
      review check_f60d1610963a_41 e = .prohibited ↔ occurred check_f60d1610963a_41 e :=
  event_iff check_f60d1610963a_41 e
example : tests check_f60d1610963a_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十五条（节选）　从事饮食业的经营者，提供的食物应当符合卫生的要求，
正向行为及其限定核对
-/
def check_4b7ae1f89117_25 : Rule :=
  ⟨"从事饮食业的经营者，提供的食物", .duty, none, "符合", "卫生的要求"⟩
theorem rule_4b7ae1f89117_25 (e : Evidence) :
    review check_4b7ae1f89117_25 e = .fulfilled ∨ review check_4b7ae1f89117_25 e = .exercised ∨
      review check_4b7ae1f89117_25 e = .prohibited ↔ occurred check_4b7ae1f89117_25 e :=
  event_iff check_4b7ae1f89117_25 e
example : tests check_4b7ae1f89117_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十三条（节选）　眼镜制配使用的计量器具应当具有制造计量器具许可证标志、编号、出厂产品合格证书以及计量器具检定证书。
正向行为及其限定核对
-/
def check_ee598fe0c04e_33 : Rule :=
  ⟨"眼镜制配使用的计量器具", .duty, none, "具有", "制造计量器具许可证标志、编号、出厂产品合格证书以及计量器具检定证书"⟩
theorem rule_ee598fe0c04e_33 (e : Evidence) :
    review check_ee598fe0c04e_33 e = .fulfilled ∨ review check_ee598fe0c04e_33 e = .exercised ∨
      review check_ee598fe0c04e_33 e = .prohibited ↔ occurred check_ee598fe0c04e_33 e :=
  event_iff check_ee598fe0c04e_33 e
example : tests check_ee598fe0c04e_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第四十二条（节选）　计量行政主管部门应当做好查封、扣押物品登记工作，
正向行为及其限定核对
-/
def check_ee598fe0c04e_42 : Rule :=
  ⟨"计量行政主管部门", .duty, none, "做好", "查封、扣押物品登记工作"⟩
theorem rule_ee598fe0c04e_42 (e : Evidence) :
    review check_ee598fe0c04e_42 e = .fulfilled ∨ review check_ee598fe0c04e_42 e = .exercised ∨
      review check_ee598fe0c04e_42 e = .prohibited ↔ occurred check_ee598fe0c04e_42 e :=
  event_iff check_ee598fe0c04e_42 e
example : tests check_ee598fe0c04e_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十二条（节选）　履行监护责任的儿童福利机构、未成年人救助保护机构、亲属抚养家庭或者寄养家庭，应当依法履行家庭教育责任。
正向行为及其限定核对
-/
def check_b7f049e921a7_12 : Rule :=
  ⟨"履行监护责任的儿童福利机构、未成年人救助保护机构、亲属抚养家庭或者寄养家庭，", .duty, (some "依法"), "履行", "家庭教育责任"⟩
theorem rule_b7f049e921a7_12 (e : Evidence) :
    review check_b7f049e921a7_12 e = .fulfilled ∨ review check_b7f049e921a7_12 e = .exercised ∨
      review check_b7f049e921a7_12 e = .prohibited ↔ occurred check_b7f049e921a7_12 e :=
  event_iff check_b7f049e921a7_12 e
example : tests check_b7f049e921a7_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第三十二条（节选）　监管部门对新技术、新产业、新业态、新模式等应当实行包容审慎监管，
正向行为及其限定核对
-/
def check_4dc9ee201108_32 : Rule :=
  ⟨"监管部门对新技术、新产业、新业态、新模式等", .duty, none, "实行", "包容审慎监管"⟩
theorem rule_4dc9ee201108_32 (e : Evidence) :
    review check_4dc9ee201108_32 e = .fulfilled ∨ review check_4dc9ee201108_32 e = .exercised ∨
      review check_4dc9ee201108_32 e = .prohibited ↔ occurred check_4dc9ee201108_32 e :=
  event_iff check_4dc9ee201108_32 e
example : tests check_4dc9ee201108_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第十三条（节选）　具备现场综合利用条件的建设工程，应当进行建筑垃圾现场综合利用。
正向行为及其限定核对
-/
def check_c9fd52e585b6_13 : Rule :=
  ⟨"具备现场综合利用条件的建设工程，", .duty, none, "进行", "建筑垃圾现场综合利用"⟩
theorem rule_c9fd52e585b6_13 (e : Evidence) :
    review check_c9fd52e585b6_13 e = .fulfilled ∨ review check_c9fd52e585b6_13 e = .exercised ∨
      review check_c9fd52e585b6_13 e = .prohibited ↔ occurred check_c9fd52e585b6_13 e :=
  event_iff check_c9fd52e585b6_13 e
example : tests check_c9fd52e585b6_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第十三条（节选）　政务服务机构应当结合实际推动政务服务事项进驻移动政务服务平台和政务服务自助终端。
正向行为及其限定核对
-/
def check_dfc53b17879f_13 : Rule :=
  ⟨"政务服务机构", .duty, none, "结合", "实际推动政务服务事项进驻移动政务服务平台和政务服务自助终端"⟩
theorem rule_dfc53b17879f_13 (e : Evidence) :
    review check_dfc53b17879f_13 e = .fulfilled ∨ review check_dfc53b17879f_13 e = .exercised ∨
      review check_dfc53b17879f_13 e = .prohibited ↔ occurred check_dfc53b17879f_13 e :=
  event_iff check_dfc53b17879f_13 e
example : tests check_dfc53b17879f_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第五十二条（节选）　数字基础设施的建设和布局应当纳入国土空间规划，
正向行为及其限定核对
-/
def check_d52d99da2583_52 : Rule :=
  ⟨"数字基础设施的建设和布局", .duty, none, "纳入", "国土空间规划"⟩
theorem rule_d52d99da2583_52 (e : Evidence) :
    review check_d52d99da2583_52 e = .fulfilled ∨ review check_d52d99da2583_52 e = .exercised ∨
      review check_d52d99da2583_52 e = .prohibited ↔ occurred check_d52d99da2583_52 e :=
  event_iff check_d52d99da2583_52 e
example : tests check_d52d99da2583_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十六条（节选）　各级人民政府应当加强对公共文化设施项目资金的监督管理，
正向行为及其限定核对
-/
def check_296539ecca20_16 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "对公共文化设施项目资金的监督管理"⟩
theorem rule_296539ecca20_16 (e : Evidence) :
    review check_296539ecca20_16 e = .fulfilled ∨ review check_296539ecca20_16 e = .exercised ∨
      review check_296539ecca20_16 e = .prohibited ↔ occurred check_296539ecca20_16 e :=
  event_iff check_296539ecca20_16 e
example : tests check_296539ecca20_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第四十七条（节选）　人民法院开庭审理未成年人案件，应当采取适合未成年人身心发展特点的审判方式。
正向行为及其限定核对
-/
def check_a2efe1393b67_47 : Rule :=
  ⟨"人民法院开庭审理未成年人案件，", .duty, none, "采取", "适合未成年人身心发展特点的审判方式"⟩
theorem rule_a2efe1393b67_47 (e : Evidence) :
    review check_a2efe1393b67_47 e = .fulfilled ∨ review check_a2efe1393b67_47 e = .exercised ∨
      review check_a2efe1393b67_47 e = .prohibited ↔ occurred check_a2efe1393b67_47 e :=
  event_iff check_a2efe1393b67_47 e
example : tests check_a2efe1393b67_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十五条（节选）　当事人对已经生效的行政调解书、裁决书、复议决定书拒不履行的，对方当事人或者调处机构可以申请人民法院对生效的行政调解书、裁决书、复议决定书进行合法性审查，
可选行为及其限定核对
-/
def check_49b213a3db02_45 : Rule :=
  ⟨"当事人对已经生效的行政调解书、裁决书、复议决定书拒不履行的，对方当事人或者调处机构", .option, none, "申请", "人民法院对生效的行政调解书、裁决书、复议决定书进行合法性审查"⟩
theorem rule_49b213a3db02_45 (e : Evidence) :
    review check_49b213a3db02_45 e = .fulfilled ∨ review check_49b213a3db02_45 e = .exercised ∨
      review check_49b213a3db02_45 e = .prohibited ↔ occurred check_49b213a3db02_45 e :=
  event_iff check_49b213a3db02_45 e
example : tests check_49b213a3db02_45 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十八条（节选）　对生态环境脆弱仅适宜生长灌木林的公益林应当予以严格保护。
正向行为及其限定核对
-/
def check_3dc273cf44ae_38 : Rule :=
  ⟨"对生态环境脆弱仅适宜生长灌木林的公益林", .duty, none, "予以", "严格保护"⟩
theorem rule_3dc273cf44ae_38 (e : Evidence) :
    review check_3dc273cf44ae_38 e = .fulfilled ∨ review check_3dc273cf44ae_38 e = .exercised ∨
      review check_3dc273cf44ae_38 e = .prohibited ↔ occurred check_3dc273cf44ae_38 e :=
  event_iff check_3dc273cf44ae_38 e
example : tests check_3dc273cf44ae_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第九条（节选）　申请设立专用水文测站应当符合水文事业发展规划，
正向行为及其限定核对
-/
def check_a1b48d54ba55_9 : Rule :=
  ⟨"申请设立专用水文测站", .duty, none, "符合", "水文事业发展规划"⟩
theorem rule_a1b48d54ba55_9 (e : Evidence) :
    review check_a1b48d54ba55_9 e = .fulfilled ∨ review check_a1b48d54ba55_9 e = .exercised ∨
      review check_a1b48d54ba55_9 e = .prohibited ↔ occurred check_a1b48d54ba55_9 e :=
  event_iff check_a1b48d54ba55_9 e
example : tests check_a1b48d54ba55_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十四条（节选）　在两岸临水控制线之间的区域内整治河道、航道以及兴建桥梁、码头等建设项目，应当符合河道行洪所需要的河宽，
正向行为及其限定核对
-/
def check_0a4d2fb00dff_34 : Rule :=
  ⟨"在两岸临水控制线之间的区域内整治河道、航道以及兴建桥梁、码头等建设项目，", .duty, none, "符合", "河道行洪所需要的河宽"⟩
theorem rule_0a4d2fb00dff_34 (e : Evidence) :
    review check_0a4d2fb00dff_34 e = .fulfilled ∨ review check_0a4d2fb00dff_34 e = .exercised ∨
      review check_0a4d2fb00dff_34 e = .prohibited ↔ occurred check_0a4d2fb00dff_34 e :=
  event_iff check_0a4d2fb00dff_34 e
example : tests check_0a4d2fb00dff_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三条（节选）　河道采砂应当实行总量控制、计划开采，
正向行为及其限定核对
-/
def check_bdb86caab565_3 : Rule :=
  ⟨"河道采砂", .duty, none, "实行", "总量控制、计划开采"⟩
theorem rule_bdb86caab565_3 (e : Evidence) :
    review check_bdb86caab565_3 e = .fulfilled ∨ review check_bdb86caab565_3 e = .exercised ∨
      review check_bdb86caab565_3 e = .prohibited ↔ occurred check_bdb86caab565_3 e :=
  event_iff check_bdb86caab565_3 e
example : tests check_bdb86caab565_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十三条（节选）　法治宣传教育的实施情况，应当纳入年度法治建设考核内容。
正向行为及其限定核对
-/
def check_b7dbaa5b76f6_23 : Rule :=
  ⟨"法治宣传教育的实施情况，", .duty, none, "纳入", "年度法治建设考核内容"⟩
theorem rule_b7dbaa5b76f6_23 (e : Evidence) :
    review check_b7dbaa5b76f6_23 e = .fulfilled ∨ review check_b7dbaa5b76f6_23 e = .exercised ∨
      review check_b7dbaa5b76f6_23 e = .prohibited ↔ occurred check_b7dbaa5b76f6_23 e :=
  event_iff check_b7dbaa5b76f6_23 e
example : tests check_b7dbaa5b76f6_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第六条（节选）　测绘活动应当使用国家统一的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_ba3a17fc959b_6 : Rule :=
  ⟨"测绘活动", .duty, none, "使用", "国家统一的测绘基准和测绘系统"⟩
theorem rule_ba3a17fc959b_6 (e : Evidence) :
    review check_ba3a17fc959b_6 e = .fulfilled ∨ review check_ba3a17fc959b_6 e = .exercised ∨
      review check_ba3a17fc959b_6 e = .prohibited ↔ occurred check_ba3a17fc959b_6 e :=
  event_iff check_ba3a17fc959b_6 e
example : tests check_ba3a17fc959b_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十二条（节选）　从事测绘活动的专业技术人员，应当依法取得相应的执业资格。
正向行为及其限定核对
-/
def check_ba3a17fc959b_22 : Rule :=
  ⟨"从事测绘活动的专业技术人员，", .duty, (some "依法"), "取得", "相应的执业资格"⟩
theorem rule_ba3a17fc959b_22 (e : Evidence) :
    review check_ba3a17fc959b_22 e = .fulfilled ∨ review check_ba3a17fc959b_22 e = .exercised ∨
      review check_ba3a17fc959b_22 e = .prohibited ↔ occurred check_ba3a17fc959b_22 e :=
  event_iff check_ba3a17fc959b_22 e
example : tests check_ba3a17fc959b_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十八条（节选）　编制地图和提供互联网地图服务的单位应当取得相应的测绘资质，
正向行为及其限定核对
-/
def check_ba3a17fc959b_38 : Rule :=
  ⟨"编制地图和提供互联网地图服务的单位", .duty, none, "取得", "相应的测绘资质"⟩
theorem rule_ba3a17fc959b_38 (e : Evidence) :
    review check_ba3a17fc959b_38 e = .fulfilled ∨ review check_ba3a17fc959b_38 e = .exercised ∨
      review check_ba3a17fc959b_38 e = .prohibited ↔ occurred check_ba3a17fc959b_38 e :=
  event_iff check_ba3a17fc959b_38 e
example : tests check_ba3a17fc959b_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三条（节选）　组织和个人使用海域，必须依法取得海域使用权。
正向行为及其限定核对
-/
def check_fc170a2f30e4_3 : Rule :=
  ⟨"组织和个人使用海域，", .duty, (some "依法"), "取得", "海域使用权"⟩
theorem rule_fc170a2f30e4_3 (e : Evidence) :
    review check_fc170a2f30e4_3 e = .fulfilled ∨ review check_fc170a2f30e4_3 e = .exercised ∨
      review check_fc170a2f30e4_3 e = .prohibited ↔ occurred check_fc170a2f30e4_3 e :=
  event_iff check_fc170a2f30e4_3 e
example : tests check_fc170a2f30e4_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第六条（节选）　渔港布局规划、建设规划应当体现合理利用岸线资源的原则，
正向行为及其限定核对
-/
def check_1f04223f90c3_6 : Rule :=
  ⟨"渔港布局规划、建设规划", .duty, none, "体现", "合理利用岸线资源的原则"⟩
theorem rule_1f04223f90c3_6 (e : Evidence) :
    review check_1f04223f90c3_6 e = .fulfilled ∨ review check_1f04223f90c3_6 e = .exercised ∨
      review check_1f04223f90c3_6 e = .prohibited ↔ occurred check_1f04223f90c3_6 e :=
  event_iff check_1f04223f90c3_6 e
example : tests check_1f04223f90c3_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第三十一条（节选）　农村公共厕所、农村无害化卫生户厕建设管理应当纳入乡村振兴战略、美丽乡村建设、农村人居环境整治、脱贫攻坚等规划。
正向行为及其限定核对
-/
def check_27e71cb82a11_31 : Rule :=
  ⟨"农村公共厕所、农村无害化卫生户厕建设管理", .duty, none, "纳入", "乡村振兴战略、美丽乡村建设、农村人居环境整治、脱贫攻坚等规划"⟩
theorem rule_27e71cb82a11_31 (e : Evidence) :
    review check_27e71cb82a11_31 e = .fulfilled ∨ review check_27e71cb82a11_31 e = .exercised ∨
      review check_27e71cb82a11_31 e = .prohibited ↔ occurred check_27e71cb82a11_31 e :=
  event_iff check_27e71cb82a11_31 e
example : tests check_27e71cb82a11_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二十七条（节选）　特种设备使用管理人不得使用国家或者省明令淘汰和已经报废的特种设备，
禁止行为与对象同案核对
-/
def check_ecbb29321be5_27 : Rule :=
  ⟨"特种设备使用管理人", .ban, none, "使用", "国家或者省明令淘汰和已经报废的特种设备"⟩
theorem rule_ecbb29321be5_27 (e : Evidence) :
    review check_ecbb29321be5_27 e = .fulfilled ∨ review check_ecbb29321be5_27 e = .exercised ∨
      review check_ecbb29321be5_27 e = .prohibited ↔ occurred check_ecbb29321be5_27 e :=
  event_iff check_ecbb29321be5_27 e
example : tests check_ecbb29321be5_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十七条（节选）　负责知识产权保护的主管部门可以委托下级部门或者知识产权领域管理公共事务的组织处理专利侵权纠纷，
可选行为及其限定核对
-/
def check_8e1f04055e97_27 : Rule :=
  ⟨"负责知识产权保护的主管部门", .option, none, "委托", "下级部门或者知识产权领域管理公共事务的组织处理专利侵权纠纷"⟩
theorem rule_8e1f04055e97_27 (e : Evidence) :
    review check_8e1f04055e97_27 e = .fulfilled ∨ review check_8e1f04055e97_27 e = .exercised ∨
      review check_8e1f04055e97_27 e = .prohibited ↔ occurred check_8e1f04055e97_27 e :=
  event_iff check_8e1f04055e97_27 e
example : tests check_8e1f04055e97_27 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第三十二条（节选）　负责社会保险基金监督的行政部门开展监督工作，应当实行日常监督和专项监督相结合，
正向行为及其限定核对
-/
def check_1f31acfacfe0_32 : Rule :=
  ⟨"负责社会保险基金监督的行政部门开展监督工作，", .duty, none, "实行", "日常监督和专项监督相结合"⟩
theorem rule_1f31acfacfe0_32 (e : Evidence) :
    review check_1f31acfacfe0_32 e = .fulfilled ∨ review check_1f31acfacfe0_32 e = .exercised ∨
      review check_1f31acfacfe0_32 e = .prohibited ↔ occurred check_1f31acfacfe0_32 e :=
  event_iff check_1f31acfacfe0_32 e
example : tests check_1f31acfacfe0_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十四条（节选）　养老保险基金必须实行全额征收、全额拨付，
正向行为及其限定核对
-/
def check_dbc68c29efae_24 : Rule :=
  ⟨"养老保险基金", .duty, none, "实行", "全额征收、全额拨付"⟩
theorem rule_dbc68c29efae_24 (e : Evidence) :
    review check_dbc68c29efae_24 e = .fulfilled ∨ review check_dbc68c29efae_24 e = .exercised ∨
      review check_dbc68c29efae_24 e = .prohibited ↔ occurred check_dbc68c29efae_24 e :=
  event_iff check_dbc68c29efae_24 e
example : tests check_dbc68c29efae_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第八条（节选）　科普工作应当适应时代发展，
正向行为及其限定核对
-/
def check_f0bfc5e30677_8 : Rule :=
  ⟨"科普工作", .duty, none, "适应", "时代发展"⟩
theorem rule_f0bfc5e30677_8 (e : Evidence) :
    review check_f0bfc5e30677_8 e = .fulfilled ∨ review check_f0bfc5e30677_8 e = .exercised ∨
      review check_f0bfc5e30677_8 e = .prohibited ↔ occurred check_f0bfc5e30677_8 e :=
  event_iff check_f0bfc5e30677_8 e
example : tests check_f0bfc5e30677_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十四条（节选）　修建本条例第十三条所列工程设施，建设单位或个人开工前必须通知航道部门参与监督放线；
正向行为及其限定核对
-/
def check_07285a1726b2_14 : Rule :=
  ⟨"修建本条例第十三条所列工程设施，建设单位或个人开工前", .duty, none, "通知", "航道部门参与监督放线"⟩
theorem rule_07285a1726b2_14 (e : Evidence) :
    review check_07285a1726b2_14 e = .fulfilled ∨ review check_07285a1726b2_14 e = .exercised ∨
      review check_07285a1726b2_14 e = .prohibited ↔ occurred check_07285a1726b2_14 e :=
  event_iff check_07285a1726b2_14 e
example : tests check_07285a1726b2_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第三十一条（节选）　营运机动车辆、船舶的能耗应当符合国家规定的能耗指标，
正向行为及其限定核对
-/
def check_50409fafc431_31 : Rule :=
  ⟨"营运机动车辆、船舶的能耗", .duty, none, "符合", "国家规定的能耗指标"⟩
theorem rule_50409fafc431_31 (e : Evidence) :
    review check_50409fafc431_31 e = .fulfilled ∨ review check_50409fafc431_31 e = .exercised ∨
      review check_50409fafc431_31 e = .prohibited ↔ occurred check_50409fafc431_31 e :=
  event_iff check_50409fafc431_31 e
example : tests check_50409fafc431_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十条（节选）　听取意见可以采取公开征求意见、书面征求意见、座谈会、论证会、听证会等形式。
可选行为及其限定核对
-/
def check_89d8cbfbea7f_10 : Rule :=
  ⟨"听取意见", .option, none, "采取", "公开征求意见、书面征求意见、座谈会、论证会、听证会等形式"⟩
theorem rule_89d8cbfbea7f_10 (e : Evidence) :
    review check_89d8cbfbea7f_10 e = .fulfilled ∨ review check_89d8cbfbea7f_10 e = .exercised ∨
      review check_89d8cbfbea7f_10 e = .prohibited ↔ occurred check_89d8cbfbea7f_10 e :=
  event_iff check_89d8cbfbea7f_10 e
example : tests check_89d8cbfbea7f_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第七条（节选）　上级人民政府行政机构不得干预下级人民政府行政机构的设置和编制管理工作，
禁止行为与对象同案核对
-/
def check_1606ed57b61b_7 : Rule :=
  ⟨"上级人民政府行政机构", .ban, none, "干预", "下级人民政府行政机构的设置和编制管理工作"⟩
theorem rule_1606ed57b61b_7 (e : Evidence) :
    review check_1606ed57b61b_7 e = .fulfilled ∨ review check_1606ed57b61b_7 e = .exercised ∨
      review check_1606ed57b61b_7 e = .prohibited ↔ occurred check_1606ed57b61b_7 e :=
  event_iff check_1606ed57b61b_7 e
example : tests check_1606ed57b61b_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十三条（节选）　机构编制管理机关审核机构设立、撤销、合并方案和机构职责、规格调整方案，应当进行调查、论证。
正向行为及其限定核对
-/
def check_1606ed57b61b_23 : Rule :=
  ⟨"机构编制管理机关审核机构设立、撤销、合并方案和机构职责、规格调整方案，", .duty, none, "进行", "调查、论证"⟩
theorem rule_1606ed57b61b_23 (e : Evidence) :
    review check_1606ed57b61b_23 e = .fulfilled ∨ review check_1606ed57b61b_23 e = .exercised ∨
      review check_1606ed57b61b_23 e = .prohibited ↔ occurred check_1606ed57b61b_23 e :=
  event_iff check_1606ed57b61b_23 e
example : tests check_1606ed57b61b_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四条（节选）　计算机信息系统的安全保护，应当保障计算机及其相关的和配套的设备、设施、网络的安全，
正向行为及其限定核对
-/
def check_ff0f08617738_4 : Rule :=
  ⟨"计算机信息系统的安全保护，", .duty, none, "保障", "计算机及其相关的和配套的设备、设施、网络的安全"⟩
theorem rule_ff0f08617738_4 (e : Evidence) :
    review check_ff0f08617738_4 e = .fulfilled ∨ review check_ff0f08617738_4 e = .exercised ∨
      review check_ff0f08617738_4 e = .prohibited ↔ occurred check_ff0f08617738_4 e :=
  event_iff check_ff0f08617738_4 e
example : tests check_ff0f08617738_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十八条（节选）　提供互联网上网服务的场所应当安装国家规定的安全管理系统。
正向行为及其限定核对
-/
def check_ff0f08617738_28 : Rule :=
  ⟨"提供互联网上网服务的场所", .duty, none, "安装", "国家规定的安全管理系统"⟩
theorem rule_ff0f08617738_28 (e : Evidence) :
    review check_ff0f08617738_28 e = .fulfilled ∨ review check_ff0f08617738_28 e = .exercised ∨
      review check_ff0f08617738_28 e = .prohibited ↔ occurred check_ff0f08617738_28 e :=
  event_iff check_ff0f08617738_28 e
example : tests check_ff0f08617738_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十五条（节选）　道路运输站场应当纳入国土空间规划，
正向行为及其限定核对
-/
def check_853061e5b1f4_25 : Rule :=
  ⟨"道路运输站场", .duty, none, "纳入", "国土空间规划"⟩
theorem rule_853061e5b1f4_25 (e : Evidence) :
    review check_853061e5b1f4_25 e = .fulfilled ∨ review check_853061e5b1f4_25 e = .exercised ∨
      review check_853061e5b1f4_25 e = .prohibited ↔ occurred check_853061e5b1f4_25 e :=
  event_iff check_853061e5b1f4_25 e
example : tests check_853061e5b1f4_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第八条（节选）　文化馆（站）、村民委员会、居民委员会开展相应的非物质文化遗产保护、保存工作，文化主管部门应当给予指导和支持。
正向行为及其限定核对
-/
def check_f545c813c3d9_8 : Rule :=
  ⟨"文化馆（站）、村民委员会、居民委员会开展相应的非物质文化遗产保护、保存工作，文化主管部门", .duty, none, "给予", "指导和支持"⟩
theorem rule_f545c813c3d9_8 (e : Evidence) :
    review check_f545c813c3d9_8 e = .fulfilled ∨ review check_f545c813c3d9_8 e = .exercised ∨
      review check_f545c813c3d9_8 e = .prohibited ↔ occurred check_f545c813c3d9_8 e :=
  event_iff check_f545c813c3d9_8 e
example : tests check_f545c813c3d9_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第二十三条（节选）　对列入非物质文化遗产代表性项目名录的项目，文化主管部门可以认定保护单位和代表性传承人。
可选行为及其限定核对
-/
def check_f545c813c3d9_23 : Rule :=
  ⟨"对列入非物质文化遗产代表性项目名录的项目，文化主管部门", .option, none, "认定", "保护单位和代表性传承人"⟩
theorem rule_f545c813c3d9_23 (e : Evidence) :
    review check_f545c813c3d9_23 e = .fulfilled ∨ review check_f545c813c3d9_23 e = .exercised ∨
      review check_f545c813c3d9_23 e = .prohibited ↔ occurred check_f545c813c3d9_23 e :=
  event_iff check_f545c813c3d9_23 e
example : tests check_f545c813c3d9_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第二十七条（节选）　非物质文化遗产代表性项目的代表性传承人应当符合法定条件。
正向行为及其限定核对
-/
def check_f545c813c3d9_27 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人", .duty, none, "符合", "法定条件"⟩
theorem rule_f545c813c3d9_27 (e : Evidence) :
    review check_f545c813c3d9_27 e = .fulfilled ∨ review check_f545c813c3d9_27 e = .exercised ∨
      review check_f545c813c3d9_27 e = .prohibited ↔ occurred check_f545c813c3d9_27 e :=
  event_iff check_f545c813c3d9_27 e
example : tests check_f545c813c3d9_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第十六条（节选）　食品经营者运输、配送食品的容器、工具和设备应当符合卫生要求，
正向行为及其限定核对
-/
def check_963e732d8d37_16 : Rule :=
  ⟨"食品经营者运输、配送食品的容器、工具和设备", .duty, none, "符合", "卫生要求"⟩
theorem rule_963e732d8d37_16 (e : Evidence) :
    review check_963e732d8d37_16 e = .fulfilled ∨ review check_963e732d8d37_16 e = .exercised ∨
      review check_963e732d8d37_16 e = .prohibited ↔ occurred check_963e732d8d37_16 e :=
  event_iff check_963e732d8d37_16 e
example : tests check_963e732d8d37_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十条（节选）　集中交易市场的开办者、柜台出租者和展销会举办者或者其服务管理机构应当具备相应的食品安全设备、设施，
正向行为及其限定核对
-/
def check_963e732d8d37_20 : Rule :=
  ⟨"集中交易市场的开办者、柜台出租者和展销会举办者或者其服务管理机构", .duty, none, "具备", "相应的食品安全设备、设施"⟩
theorem rule_963e732d8d37_20 (e : Evidence) :
    review check_963e732d8d37_20 e = .fulfilled ∨ review check_963e732d8d37_20 e = .exercised ∨
      review check_963e732d8d37_20 e = .prohibited ↔ occurred check_963e732d8d37_20 e :=
  event_iff check_963e732d8d37_20 e
example : tests check_963e732d8d37_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第三十条（节选）　餐饮服务提供者应当保障消费者对食品加工安全的知情权和监督权，
正向行为及其限定核对
-/
def check_963e732d8d37_30 : Rule :=
  ⟨"餐饮服务提供者", .duty, none, "保障", "消费者对食品加工安全的知情权和监督权"⟩
theorem rule_963e732d8d37_30 (e : Evidence) :
    review check_963e732d8d37_30 e = .fulfilled ∨ review check_963e732d8d37_30 e = .exercised ∨
      review check_963e732d8d37_30 e = .prohibited ↔ occurred check_963e732d8d37_30 e :=
  event_iff check_963e732d8d37_30 e
example : tests check_963e732d8d37_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第三十二条（节选）　承担食品安全风险监测工作的技术机构开展监测工作，当地食品安全监督管理部门和其他有关部门应当给予必要的协助。
正向行为及其限定核对
-/
def check_963e732d8d37_32 : Rule :=
  ⟨"承担食品安全风险监测工作的技术机构开展监测工作，当地食品安全监督管理部门和其他有关部门", .duty, none, "给予", "必要的协助"⟩
theorem rule_963e732d8d37_32 (e : Evidence) :
    review check_963e732d8d37_32 e = .fulfilled ∨ review check_963e732d8d37_32 e = .exercised ∨
      review check_963e732d8d37_32 e = .prohibited ↔ occurred check_963e732d8d37_32 e :=
  event_iff check_963e732d8d37_32 e
example : tests check_963e732d8d37_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第二十条（节选）　任何组织和个人不得非法占用体育经营场所，
禁止行为明示修饰语核对
-/
def check_85a933f48918_20 : Rule :=
  ⟨"任何组织和个人", .ban, (some "非法"), "占用", "体育经营场所"⟩
theorem rule_85a933f48918_20 (e : Evidence) :
    review check_85a933f48918_20 e = .fulfilled ∨ review check_85a933f48918_20 e = .exercised ∨
      review check_85a933f48918_20 e = .prohibited ↔ occurred check_85a933f48918_20 e :=
  event_iff check_85a933f48918_20 e
example : tests check_85a933f48918_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十三条（节选）　见习人员见习期满，见习单位应当进行考核鉴定并为其出具见习证明。
正向行为及其限定核对
-/
def check_ba9d2c273243_43 : Rule :=
  ⟨"见习人员见习期满，见习单位", .duty, none, "进行", "考核鉴定并为其出具见习证明"⟩
theorem rule_ba9d2c273243_43 (e : Evidence) :
    review check_ba9d2c273243_43 e = .fulfilled ∨ review check_ba9d2c273243_43 e = .exercised ∨
      review check_ba9d2c273243_43 e = .prohibited ↔ occurred check_ba9d2c273243_43 e :=
  event_iff check_ba9d2c273243_43 e
example : tests check_ba9d2c273243_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
