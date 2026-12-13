import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十四条（节选）　在东西山绿化范围内经批准划定的公墓区，不得随意扩大范围。
禁止行为明示修饰语核对
-/
def check_12753e8c963d_24 : Rule :=
  ⟨"在东西山绿化范围内经批准划定的公墓区，", .ban, (some "随意"), "扩大", "范围"⟩
theorem rule_12753e8c963d_24 (e : Evidence) :
    review check_12753e8c963d_24 e = .fulfilled ∨ review check_12753e8c963d_24 e = .exercised ∨
      review check_12753e8c963d_24 e = .prohibited ↔ occurred check_12753e8c963d_24 e :=
  event_iff check_12753e8c963d_24 e
example : tests check_12753e8c963d_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十条（节选）　农村中小学校、幼儿园布局专项规划应当纳入乡（镇）规划或者村庄规划，
正向行为及其限定核对
-/
def check_664e89766914_10 : Rule :=
  ⟨"农村中小学校、幼儿园布局专项规划", .duty, none, "纳入", "乡（镇）规划或者村庄规划"⟩
theorem rule_664e89766914_10 (e : Evidence) :
    review check_664e89766914_10 e = .fulfilled ∨ review check_664e89766914_10 e = .exercised ∨
      review check_664e89766914_10 e = .prohibited ↔ occurred check_664e89766914_10 e :=
  event_iff check_664e89766914_10 e
example : tests check_664e89766914_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第十五条（节选）　城乡地下空间开发利用应当取得地下建设用地使用权。
正向行为及其限定核对
-/
def check_3e9bd1489c3a_15 : Rule :=
  ⟨"城乡地下空间开发利用", .duty, none, "取得", "地下建设用地使用权"⟩
theorem rule_3e9bd1489c3a_15 (e : Evidence) :
    review check_3e9bd1489c3a_15 e = .fulfilled ∨ review check_3e9bd1489c3a_15 e = .exercised ∨
      review check_3e9bd1489c3a_15 e = .prohibited ↔ occurred check_3e9bd1489c3a_15 e :=
  event_iff check_3e9bd1489c3a_15 e
example : tests check_3e9bd1489c3a_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十八条（节选）　专利权人以专利权作价出资或者入股的，应当进行专利评估，
正向行为及其限定核对
-/
def check_1a7ec86dc159_18 : Rule :=
  ⟨"专利权人以专利权作价出资或者入股的，", .duty, none, "进行", "专利评估"⟩
theorem rule_1a7ec86dc159_18 (e : Evidence) :
    review check_1a7ec86dc159_18 e = .fulfilled ∨ review check_1a7ec86dc159_18 e = .exercised ∨
      review check_1a7ec86dc159_18 e = .prohibited ↔ occurred check_1a7ec86dc159_18 e :=
  event_iff check_1a7ec86dc159_18 e
example : tests check_1a7ec86dc159_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第四十五条（节选）　养老机构及其工作人员应当尊重入住老年人的人格尊严，
正向行为及其限定核对
-/
def check_b05487710c02_45 : Rule :=
  ⟨"养老机构及其工作人员", .duty, none, "尊重", "入住老年人的人格尊严"⟩
theorem rule_b05487710c02_45 (e : Evidence) :
    review check_b05487710c02_45 e = .fulfilled ∨ review check_b05487710c02_45 e = .exercised ∨
      review check_b05487710c02_45 e = .prohibited ↔ occurred check_b05487710c02_45 e :=
  event_iff check_b05487710c02_45 e
example : tests check_b05487710c02_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十条（节选）　农民专业合作社应当实行社务公开。
正向行为及其限定核对
-/
def check_e843eefbe43f_20 : Rule :=
  ⟨"农民专业合作社", .duty, none, "实行", "社务公开"⟩
theorem rule_e843eefbe43f_20 (e : Evidence) :
    review check_e843eefbe43f_20 e = .fulfilled ∨ review check_e843eefbe43f_20 e = .exercised ∨
      review check_e843eefbe43f_20 e = .prohibited ↔ occurred check_e843eefbe43f_20 e :=
  event_iff check_e843eefbe43f_20 e
example : tests check_e843eefbe43f_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十一条（节选）　市、县（市、区）人民政府城乡环境卫生主管部门应当加强对城乡环境卫生设施的监督检查，
正向行为及其限定核对
-/
def check_a40f2a7cf73e_21 : Rule :=
  ⟨"市、县（市、区）人民政府城乡环境卫生主管部门", .duty, none, "加强", "对城乡环境卫生设施的监督检查"⟩
theorem rule_a40f2a7cf73e_21 (e : Evidence) :
    review check_a40f2a7cf73e_21 e = .fulfilled ∨ review check_a40f2a7cf73e_21 e = .exercised ∨
      review check_a40f2a7cf73e_21 e = .prohibited ↔ occurred check_a40f2a7cf73e_21 e :=
  event_iff check_a40f2a7cf73e_21 e
example : tests check_a40f2a7cf73e_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十六条（节选）　任何单位和个人应当保护城乡环境卫生设施，
正向行为及其限定核对
-/
def check_a40f2a7cf73e_26 : Rule :=
  ⟨"任何单位和个人", .duty, none, "保护", "城乡环境卫生设施"⟩
theorem rule_a40f2a7cf73e_26 (e : Evidence) :
    review check_a40f2a7cf73e_26 e = .fulfilled ∨ review check_a40f2a7cf73e_26 e = .exercised ∨
      review check_a40f2a7cf73e_26 e = .prohibited ↔ occurred check_a40f2a7cf73e_26 e :=
  event_iff check_a40f2a7cf73e_26 e
example : tests check_a40f2a7cf73e_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十条（节选）　自建设施企业对外供水，应当服从城市供水主管部门的统一安排调配。
正向行为及其限定核对
-/
def check_ab59f7882512_20 : Rule :=
  ⟨"自建设施企业对外供水，", .duty, none, "服从", "城市供水主管部门的统一安排调配"⟩
theorem rule_ab59f7882512_20 (e : Evidence) :
    review check_ab59f7882512_20 e = .fulfilled ∨ review check_ab59f7882512_20 e = .exercised ∨
      review check_ab59f7882512_20 e = .prohibited ↔ occurred check_ab59f7882512_20 e :=
  event_iff check_ab59f7882512_20 e
example : tests check_ab59f7882512_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二十二条（节选）　居民热用户室温应当保持在18±2℃。
正向行为及其限定核对
-/
def check_0d7fe684ef23_22 : Rule :=
  ⟨"居民热用户室温", .duty, none, "保持", "在18±2℃"⟩
theorem rule_0d7fe684ef23_22 (e : Evidence) :
    review check_0d7fe684ef23_22 e = .fulfilled ∨ review check_0d7fe684ef23_22 e = .exercised ∨
      review check_0d7fe684ef23_22 e = .prohibited ↔ occurred check_0d7fe684ef23_22 e :=
  event_iff check_0d7fe684ef23_22 e
example : tests check_0d7fe684ef23_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十七条（节选）　城市苗圃、草圃、花圃等生产绿地的建设，应当适应城市绿化建设的需要，
正向行为及其限定核对
-/
def check_c2ddfae5d921_27 : Rule :=
  ⟨"城市苗圃、草圃、花圃等生产绿地的建设，", .duty, none, "适应", "城市绿化建设的需要"⟩
theorem rule_c2ddfae5d921_27 (e : Evidence) :
    review check_c2ddfae5d921_27 e = .fulfilled ∨ review check_c2ddfae5d921_27 e = .exercised ∨
      review check_c2ddfae5d921_27 e = .prohibited ↔ occurred check_c2ddfae5d921_27 e :=
  event_iff check_c2ddfae5d921_27 e
example : tests check_c2ddfae5d921_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十七条（节选）　临街建筑物立面和在建筑物上设置的附属设施应当保持整洁美观，
正向行为及其限定核对
-/
def check_978e1ca95937_17 : Rule :=
  ⟨"临街建筑物立面和在建筑物上设置的附属设施", .duty, none, "保持", "整洁美观"⟩
theorem rule_978e1ca95937_17 (e : Evidence) :
    review check_978e1ca95937_17 e = .fulfilled ∨ review check_978e1ca95937_17 e = .exercised ∨
      review check_978e1ca95937_17 e = .prohibited ↔ occurred check_978e1ca95937_17 e :=
  event_iff check_978e1ca95937_17 e
example : tests check_978e1ca95937_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十二条（节选）　树木、绿篱、花坛、草坪等，应当保持整洁、美观；
正向行为及其限定核对
-/
def check_978e1ca95937_22 : Rule :=
  ⟨"树木、绿篱、花坛、草坪等，", .duty, none, "保持", "整洁、美观"⟩
theorem rule_978e1ca95937_22 (e : Evidence) :
    review check_978e1ca95937_22 e = .fulfilled ∨ review check_978e1ca95937_22 e = .exercised ∨
      review check_978e1ca95937_22 e = .prohibited ↔ occurred check_978e1ca95937_22 e :=
  event_iff check_978e1ca95937_22 e
example : tests check_978e1ca95937_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十九条（节选）　环境卫生清扫保洁应当达到国家和省、市规定的标准。
正向行为及其限定核对
-/
def check_978e1ca95937_29 : Rule :=
  ⟨"环境卫生清扫保洁", .duty, none, "达到", "国家和省、市规定的标准"⟩
theorem rule_978e1ca95937_29 (e : Evidence) :
    review check_978e1ca95937_29 e = .fulfilled ∨ review check_978e1ca95937_29 e = .exercised ∨
      review check_978e1ca95937_29 e = .prohibited ↔ occurred check_978e1ca95937_29 e :=
  event_iff check_978e1ca95937_29 e
example : tests check_978e1ca95937_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十六条（节选）　在晋阳古城遗址建设控制地带内进行工程建设或者从事生产经营活动的，不得破坏遗址的环境风貌，
禁止行为与对象同案核对
-/
def check_ce1786100d58_16 : Rule :=
  ⟨"在晋阳古城遗址建设控制地带内进行工程建设或者从事生产经营活动的，", .ban, none, "破坏", "遗址的环境风貌"⟩
theorem rule_ce1786100d58_16 (e : Evidence) :
    review check_ce1786100d58_16 e = .fulfilled ∨ review check_ce1786100d58_16 e = .exercised ∨
      review check_ce1786100d58_16 e = .prohibited ↔ occurred check_ce1786100d58_16 e :=
  event_iff check_ce1786100d58_16 e
example : tests check_ce1786100d58_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十五条（节选）　公民申请可以采用书面申请、口头申请、电话申请、邮寄申请等方式。
可选行为及其限定核对
-/
def check_7b021c09fea8_15 : Rule :=
  ⟨"公民申请", .option, none, "采用", "书面申请、口头申请、电话申请、邮寄申请等方式"⟩
theorem rule_7b021c09fea8_15 (e : Evidence) :
    review check_7b021c09fea8_15 e = .fulfilled ∨ review check_7b021c09fea8_15 e = .exercised ∨
      review check_7b021c09fea8_15 e = .prohibited ↔ occurred check_7b021c09fea8_15 e :=
  event_iff check_7b021c09fea8_15 e
example : tests check_7b021c09fea8_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第十三条（节选）　房屋出租人或者其委托代理人应当协助承租房屋的流动人口办理居住登记。
正向行为及其限定核对
-/
def check_66864027d765_13 : Rule :=
  ⟨"房屋出租人或者其委托代理人", .duty, none, "协助", "承租房屋的流动人口办理居住登记"⟩
theorem rule_66864027d765_13 (e : Evidence) :
    review check_66864027d765_13 e = .fulfilled ∨ review check_66864027d765_13 e = .exercised ∨
      review check_66864027d765_13 e = .prohibited ↔ occurred check_66864027d765_13 e :=
  event_iff check_66864027d765_13 e
example : tests check_66864027d765_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第八条（节选）　海绵城市规划与建设应当尊重自然地势地貌和天然沟渠，
正向行为及其限定核对
-/
def check_1364724a2e98_8 : Rule :=
  ⟨"海绵城市规划与建设", .duty, none, "尊重", "自然地势地貌和天然沟渠"⟩
theorem rule_1364724a2e98_8 (e : Evidence) :
    review check_1364724a2e98_8 e = .fulfilled ∨ review check_1364724a2e98_8 e = .exercised ∨
      review check_1364724a2e98_8 e = .prohibited ↔ occurred check_1364724a2e98_8 e :=
  event_iff check_1364724a2e98_8 e
example : tests check_1364724a2e98_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十二条（节选）　生活垃圾分类专项规划确定的生活垃圾分类收集、转运、处置设施用地，未经法定程序，不得改变用途。
禁止行为与对象同案核对
-/
def check_785c70d9d9af_12 : Rule :=
  ⟨"生活垃圾分类专项规划确定的生活垃圾分类收集、转运、处置设施用地，未经法定程序，", .ban, none, "改变", "用途"⟩
theorem rule_785c70d9d9af_12 (e : Evidence) :
    review check_785c70d9d9af_12 e = .fulfilled ∨ review check_785c70d9d9af_12 e = .exercised ∨
      review check_785c70d9d9af_12 e = .prohibited ↔ occurred check_785c70d9d9af_12 e :=
  event_iff check_785c70d9d9af_12 e
example : tests check_785c70d9d9af_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十四条（节选）　专项资金投资可以采取股本投资、贷款贴息和融资担保等方式。
可选行为及其限定核对
-/
def check_4bca7d91571b_24 : Rule :=
  ⟨"专项资金投资", .option, none, "采取", "股本投资、贷款贴息和融资担保等方式"⟩
theorem rule_4bca7d91571b_24 (e : Evidence) :
    review check_4bca7d91571b_24 e = .fulfilled ∨ review check_4bca7d91571b_24 e = .exercised ∨
      review check_4bca7d91571b_24 e = .prohibited ↔ occurred check_4bca7d91571b_24 e :=
  event_iff check_4bca7d91571b_24 e
example : tests check_4bca7d91571b_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十六条（节选）　科技风险投资机构投资所形成具有自主知识产权的产品，市、县（市、区）人民政府及相关部门应当采取政府采购等方式予以支持。
正向行为及其限定核对
-/
def check_4bca7d91571b_36 : Rule :=
  ⟨"科技风险投资机构投资所形成具有自主知识产权的产品，市、县（市、区）人民政府及相关部门", .duty, none, "采取", "政府采购等方式予以支持"⟩
theorem rule_4bca7d91571b_36 (e : Evidence) :
    review check_4bca7d91571b_36 e = .fulfilled ∨ review check_4bca7d91571b_36 e = .exercised ∨
      review check_4bca7d91571b_36 e = .prohibited ↔ occurred check_4bca7d91571b_36 e :=
  event_iff check_4bca7d91571b_36 e
example : tests check_4bca7d91571b_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_ed9f88aacf0d_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_ed9f88aacf0d_6 (e : Evidence) :
    review check_ed9f88aacf0d_6 e = .fulfilled ∨ review check_ed9f88aacf0d_6 e = .exercised ∨
      review check_ed9f88aacf0d_6 e = .prohibited ↔ occurred check_ed9f88aacf0d_6 e :=
  event_iff check_ed9f88aacf0d_6 e
example : tests check_ed9f88aacf0d_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_ed9f88aacf0d_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_ed9f88aacf0d_8 (e : Evidence) :
    review check_ed9f88aacf0d_8 e = .fulfilled ∨ review check_ed9f88aacf0d_8 e = .exercised ∨
      review check_ed9f88aacf0d_8 e = .prohibited ↔ occurred check_ed9f88aacf0d_8 e :=
  event_iff check_ed9f88aacf0d_8 e
example : tests check_ed9f88aacf0d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第七条（节选）　制定绿色转型重大政策、规划，建设重大项目应当进行论证、听证、公示。
正向行为及其限定核对
-/
def check_85861e3d6f3a_7 : Rule :=
  ⟨"制定绿色转型重大政策、规划，建设重大项目", .duty, none, "进行", "论证、听证、公示"⟩
theorem rule_85861e3d6f3a_7 (e : Evidence) :
    review check_85861e3d6f3a_7 e = .fulfilled ∨ review check_85861e3d6f3a_7 e = .exercised ∨
      review check_85861e3d6f3a_7 e = .prohibited ↔ occurred check_85861e3d6f3a_7 e :=
  event_iff check_85861e3d6f3a_7 e
example : tests check_85861e3d6f3a_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十四条（节选）　列入政府绿色转型计划或者政府投资的研究项目、基本建设项目、技术改造项目，应当符合绿色标准和绿色转型要求，
正向行为及其限定核对
-/
def check_85861e3d6f3a_14 : Rule :=
  ⟨"列入政府绿色转型计划或者政府投资的研究项目、基本建设项目、技术改造项目，", .duty, none, "符合", "绿色标准和绿色转型要求"⟩
theorem rule_85861e3d6f3a_14 (e : Evidence) :
    review check_85861e3d6f3a_14 e = .fulfilled ∨ review check_85861e3d6f3a_14 e = .exercised ∨
      review check_85861e3d6f3a_14 e = .prohibited ↔ occurred check_85861e3d6f3a_14 e :=
  event_iff check_85861e3d6f3a_14 e
example : tests check_85861e3d6f3a_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十二条（节选）　餐饮业一次性餐具应当使用可降解餐具。
正向行为及其限定核对
-/
def check_85861e3d6f3a_32 : Rule :=
  ⟨"餐饮业一次性餐具", .duty, none, "使用", "可降解餐具"⟩
theorem rule_85861e3d6f3a_32 (e : Evidence) :
    review check_85861e3d6f3a_32 e = .fulfilled ∨ review check_85861e3d6f3a_32 e = .exercised ∨
      review check_85861e3d6f3a_32 e = .prohibited ↔ occurred check_85861e3d6f3a_32 e :=
  event_iff check_85861e3d6f3a_32 e
example : tests check_85861e3d6f3a_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十七条（节选）　报刊、广播、电视、互联网等媒体应当设置绿色转型专题或者专栏，
正向行为及其限定核对
-/
def check_85861e3d6f3a_37 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体", .duty, none, "设置", "绿色转型专题或者专栏"⟩
theorem rule_85861e3d6f3a_37 (e : Evidence) :
    review check_85861e3d6f3a_37 e = .fulfilled ∨ review check_85861e3d6f3a_37 e = .exercised ∨
      review check_85861e3d6f3a_37 e = .prohibited ↔ occurred check_85861e3d6f3a_37 e :=
  event_iff check_85861e3d6f3a_37 e
example : tests check_85861e3d6f3a_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十二条（节选）　绿色转型专项资金实行专款专用，不得挪作它用，
禁止行为与对象同案核对
-/
def check_85861e3d6f3a_42 : Rule :=
  ⟨"绿色转型专项资金实行专款专用，", .ban, none, "挪作", "它用"⟩
theorem rule_85861e3d6f3a_42 (e : Evidence) :
    review check_85861e3d6f3a_42 e = .fulfilled ∨ review check_85861e3d6f3a_42 e = .exercised ∨
      review check_85861e3d6f3a_42 e = .prohibited ↔ occurred check_85861e3d6f3a_42 e :=
  event_iff check_85861e3d6f3a_42 e
example : tests check_85861e3d6f3a_42 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第七条（节选）　财政预算资金、政府性基金、政府性融资安排的建设、维修、改造项目和其他财政性投（融）资项目应当进行财政投资评审。
正向行为及其限定核对
-/
def check_e3a1147da111_7 : Rule :=
  ⟨"财政预算资金、政府性基金、政府性融资安排的建设、维修、改造项目和其他财政性投（融）资项目", .duty, none, "进行", "财政投资评审"⟩
theorem rule_e3a1147da111_7 (e : Evidence) :
    review check_e3a1147da111_7 e = .fulfilled ∨ review check_e3a1147da111_7 e = .exercised ∨
      review check_e3a1147da111_7 e = .prohibited ↔ occurred check_e3a1147da111_7 e :=
  event_iff check_e3a1147da111_7 e
example : tests check_e3a1147da111_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第十九条（节选）　从事防雷检测的单位，应当取得气象主管机构颁发的资质证书。
正向行为及其限定核对
-/
def check_16545f4b3045_19 : Rule :=
  ⟨"从事防雷检测的单位，", .duty, none, "取得", "气象主管机构颁发的资质证书"⟩
theorem rule_16545f4b3045_19 (e : Evidence) :
    review check_16545f4b3045_19 e = .fulfilled ∨ review check_16545f4b3045_19 e = .exercised ∨
      review check_16545f4b3045_19 e = .prohibited ↔ occurred check_16545f4b3045_19 e :=
  event_iff check_16545f4b3045_19 e
example : tests check_16545f4b3045_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
