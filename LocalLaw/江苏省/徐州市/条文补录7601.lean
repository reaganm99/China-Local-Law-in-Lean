import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第三条（节选）　本市国家机关和组织都必须尊重代表提出建议、批评和意见的权利，
正向行为及其限定核对
-/
def check_521b9a902060_3 : Rule :=
  ⟨"本市国家机关和组织都", .duty, none, "尊重", "代表提出建议、批评和意见的权利"⟩
theorem rule_521b9a902060_3 (e : Evidence) :
    review check_521b9a902060_3 e = .fulfilled ∨ review check_521b9a902060_3 e = .exercised ∨
      review check_521b9a902060_3 e = .prohibited ↔ occurred check_521b9a902060_3 e :=
  event_iff check_521b9a902060_3 e
example : tests check_521b9a902060_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第十八条（节选）　出租汽车驾驶员应当依法取得从业资格证，
正向行为及其限定核对
-/
def check_c6581baf50d3_18 : Rule :=
  ⟨"出租汽车驾驶员", .duty, (some "依法"), "取得", "从业资格证"⟩
theorem rule_c6581baf50d3_18 (e : Evidence) :
    review check_c6581baf50d3_18 e = .fulfilled ∨ review check_c6581baf50d3_18 e = .exercised ∨
      review check_c6581baf50d3_18 e = .prohibited ↔ occurred check_c6581baf50d3_18 e :=
  event_iff check_c6581baf50d3_18 e
example : tests check_c6581baf50d3_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_c2deb917b3d7_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_c2deb917b3d7_4 (e : Evidence) :
    review check_c2deb917b3d7_4 e = .fulfilled ∨ review check_c2deb917b3d7_4 e = .exercised ∨
      review check_c2deb917b3d7_4 e = .prohibited ↔ occurred check_c2deb917b3d7_4 e :=
  event_iff check_c2deb917b3d7_4 e
example : tests check_c2deb917b3d7_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_c2deb917b3d7_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_c2deb917b3d7_5 (e : Evidence) :
    review check_c2deb917b3d7_5 e = .fulfilled ∨ review check_c2deb917b3d7_5 e = .exercised ∨
      review check_c2deb917b3d7_5 e = .prohibited ↔ occurred check_c2deb917b3d7_5 e :=
  event_iff check_c2deb917b3d7_5 e
example : tests check_c2deb917b3d7_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第八条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_c2deb917b3d7_8 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_c2deb917b3d7_8 (e : Evidence) :
    review check_c2deb917b3d7_8 e = .fulfilled ∨ review check_c2deb917b3d7_8 e = .exercised ∨
      review check_c2deb917b3d7_8 e = .prohibited ↔ occurred check_c2deb917b3d7_8 e :=
  event_iff check_c2deb917b3d7_8 e
example : tests check_c2deb917b3d7_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十八条（节选）　在地方性法规起草过程中，专门委员会、常务委员会工作机构应当参与有关问题的调研和论证，
正向行为及其限定核对
-/
def check_c2deb917b3d7_18 : Rule :=
  ⟨"在地方性法规起草过程中，专门委员会、常务委员会工作机构", .duty, none, "参与", "有关问题的调研和论证"⟩
theorem rule_c2deb917b3d7_18 (e : Evidence) :
    review check_c2deb917b3d7_18 e = .fulfilled ∨ review check_c2deb917b3d7_18 e = .exercised ∨
      review check_c2deb917b3d7_18 e = .prohibited ↔ occurred check_c2deb917b3d7_18 e :=
  event_iff check_c2deb917b3d7_18 e
example : tests check_c2deb917b3d7_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十三条（节选）　在历史文化街区、名镇、名村的核心保护范围和建设控制地带内进行建设活动，应当符合保护规划确定的建设控制要求，
正向行为及其限定核对
-/
def check_ce53811ab09c_33 : Rule :=
  ⟨"在历史文化街区、名镇、名村的核心保护范围和建设控制地带内进行建设活动，", .duty, none, "符合", "保护规划确定的建设控制要求"⟩
theorem rule_ce53811ab09c_33 (e : Evidence) :
    review check_ce53811ab09c_33 e = .fulfilled ∨ review check_ce53811ab09c_33 e = .exercised ∨
      review check_ce53811ab09c_33 e = .prohibited ↔ occurred check_ce53811ab09c_33 e :=
  event_iff check_ce53811ab09c_33 e
example : tests check_ce53811ab09c_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十八条（节选）　市、县（市）、区及其有关部门、新闻媒体应当宣传网格化服务管理工作，
正向行为及其限定核对
-/
def check_82a0736ffbda_28 : Rule :=
  ⟨"市、县（市）、区及其有关部门、新闻媒体", .duty, none, "宣传", "网格化服务管理工作"⟩
theorem rule_82a0736ffbda_28 (e : Evidence) :
    review check_82a0736ffbda_28 e = .fulfilled ∨ review check_82a0736ffbda_28 e = .exercised ∨
      review check_82a0736ffbda_28 e = .prohibited ↔ occurred check_82a0736ffbda_28 e :=
  event_iff check_82a0736ffbda_28 e
example : tests check_82a0736ffbda_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第十七条（节选）　城乡规划组织编制机关和单位，应当委托具有相应资质等级的单位承担城乡规划的编制工作。
正向行为及其限定核对
-/
def check_759c76a728db_17 : Rule :=
  ⟨"城乡规划组织编制机关和单位，", .duty, none, "委托", "具有相应资质等级的单位承担城乡规划的编制工作"⟩
theorem rule_759c76a728db_17 (e : Evidence) :
    review check_759c76a728db_17 e = .fulfilled ∨ review check_759c76a728db_17 e = .exercised ∨
      review check_759c76a728db_17 e = .prohibited ↔ occurred check_759c76a728db_17 e :=
  event_iff check_759c76a728db_17 e
example : tests check_759c76a728db_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第六条（节选）　建筑物、构筑物和公共设施应当保持外形整洁、美观，
正向行为及其限定核对
-/
def check_17f102269b67_6 : Rule :=
  ⟨"建筑物、构筑物和公共设施", .duty, none, "保持", "外形整洁、美观"⟩
theorem rule_17f102269b67_6 (e : Evidence) :
    review check_17f102269b67_6 e = .fulfilled ∨ review check_17f102269b67_6 e = .exercised ∨
      review check_17f102269b67_6 e = .prohibited ↔ occurred check_17f102269b67_6 e :=
  event_iff check_17f102269b67_6 e
example : tests check_17f102269b67_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十三条（节选）　市人民政府应当建设科技馆和未成年人综合社会实践基地，
正向行为及其限定核对
-/
def check_66676db82969_13 : Rule :=
  ⟨"市人民政府", .duty, none, "建设", "科技馆和未成年人综合社会实践基地"⟩
theorem rule_66676db82969_13 (e : Evidence) :
    review check_66676db82969_13 e = .fulfilled ∨ review check_66676db82969_13 e = .exercised ∨
      review check_66676db82969_13 e = .prohibited ↔ occurred check_66676db82969_13 e :=
  event_iff check_66676db82969_13 e
example : tests check_66676db82969_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第十七条（节选）　市、县（市）、区人力资源和社会保障部门、教育主管部门以及中小学（幼儿园）应当贯彻落实学生为本、师德为先、能力为重、终身学习的教师专业发展理念，
正向行为及其限定核对
-/
def check_66676db82969_17 : Rule :=
  ⟨"市、县（市）、区人力资源和社会保障部门、教育主管部门以及中小学（幼儿园）", .duty, none, "贯彻", "落实学生为本、师德为先、能力为重、终身学习的教师专业发展理念"⟩
theorem rule_66676db82969_17 (e : Evidence) :
    review check_66676db82969_17 e = .fulfilled ∨ review check_66676db82969_17 e = .exercised ∨
      review check_66676db82969_17 e = .prohibited ↔ occurred check_66676db82969_17 e :=
  event_iff check_66676db82969_17 e
example : tests check_66676db82969_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十九条（节选）　中小学应当提高课堂教学效率，
正向行为及其限定核对
-/
def check_66676db82969_29 : Rule :=
  ⟨"中小学", .duty, none, "提高", "课堂教学效率"⟩
theorem rule_66676db82969_29 (e : Evidence) :
    review check_66676db82969_29 e = .fulfilled ∨ review check_66676db82969_29 e = .exercised ∨
      review check_66676db82969_29 e = .prohibited ↔ occurred check_66676db82969_29 e :=
  event_iff check_66676db82969_29 e
example : tests check_66676db82969_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十条（节选）　特殊教育学校以及有随班就读残疾儿童、少年的中小学（幼儿园），应当尊重残疾儿童、少年身心发展特点和个体差异，
正向行为及其限定核对
-/
def check_66676db82969_30 : Rule :=
  ⟨"特殊教育学校以及有随班就读残疾儿童、少年的中小学（幼儿园），", .duty, none, "尊重", "残疾儿童、少年身心发展特点和个体差异"⟩
theorem rule_66676db82969_30 (e : Evidence) :
    review check_66676db82969_30 e = .fulfilled ∨ review check_66676db82969_30 e = .exercised ∨
      review check_66676db82969_30 e = .prohibited ↔ occurred check_66676db82969_30 e :=
  event_iff check_66676db82969_30 e
example : tests check_66676db82969_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十条（节选）　任何单位和个人不得扰乱快递正常生产秩序，
禁止行为与对象同案核对
-/
def check_6d93102ff9e3_40 : Rule :=
  ⟨"任何单位和个人", .ban, none, "扰乱", "快递正常生产秩序"⟩
theorem rule_6d93102ff9e3_40 (e : Evidence) :
    review check_6d93102ff9e3_40 e = .fulfilled ∨ review check_6d93102ff9e3_40 e = .exercised ∨
      review check_6d93102ff9e3_40 e = .prohibited ↔ occurred check_6d93102ff9e3_40 e :=
  event_iff check_6d93102ff9e3_40 e
example : tests check_6d93102ff9e3_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十五条（节选）　村集体经济组织的非生产性支出应当实行总量控制，
正向行为及其限定核对
-/
def check_430f518651dd_15 : Rule :=
  ⟨"村集体经济组织的非生产性支出", .duty, none, "实行", "总量控制"⟩
theorem rule_430f518651dd_15 (e : Evidence) :
    review check_430f518651dd_15 e = .fulfilled ∨ review check_430f518651dd_15 e = .exercised ∨
      review check_430f518651dd_15 e = .prohibited ↔ occurred check_430f518651dd_15 e :=
  event_iff check_430f518651dd_15 e
example : tests check_430f518651dd_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第二十七条（节选）　船队在泄洪航段或者在恶劣天气危及船舶安全时停泊的，拖轮应当保持备航状态，
正向行为及其限定核对
-/
def check_ce61188afabf_27 : Rule :=
  ⟨"船队在泄洪航段或者在恶劣天气危及船舶安全时停泊的，拖轮", .duty, none, "保持", "备航状态"⟩
theorem rule_ce61188afabf_27 (e : Evidence) :
    review check_ce61188afabf_27 e = .fulfilled ∨ review check_ce61188afabf_27 e = .exercised ∨
      review check_ce61188afabf_27 e = .prohibited ↔ occurred check_ce61188afabf_27 e :=
  event_iff check_ce61188afabf_27 e
example : tests check_ce61188afabf_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第四条（节选）　爱国卫生工作应当纳入社会发展总体规划，
正向行为及其限定核对
-/
def check_e049e6c4dd10_4 : Rule :=
  ⟨"爱国卫生工作", .duty, none, "纳入", "社会发展总体规划"⟩
theorem rule_e049e6c4dd10_4 (e : Evidence) :
    review check_e049e6c4dd10_4 e = .fulfilled ∨ review check_e049e6c4dd10_4 e = .exercised ∨
      review check_e049e6c4dd10_4 e = .prohibited ↔ occurred check_e049e6c4dd10_4 e :=
  event_iff check_e049e6c4dd10_4 e
example : tests check_e049e6c4dd10_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第五条（节选）　电梯制造、安装、改造、修理、维护保养单位和电梯检验、检测机构，应当依法取得相应许可，
正向行为及其限定核对
-/
def check_5df0436db855_5 : Rule :=
  ⟨"电梯制造、安装、改造、修理、维护保养单位和电梯检验、检测机构，", .duty, (some "依法"), "取得", "相应许可"⟩
theorem rule_5df0436db855_5 (e : Evidence) :
    review check_5df0436db855_5 e = .fulfilled ∨ review check_5df0436db855_5 e = .exercised ∨
      review check_5df0436db855_5 e = .prohibited ↔ occurred check_5df0436db855_5 e :=
  event_iff check_5df0436db855_5 e
example : tests check_5df0436db855_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第九条（节选）　人民团体、行业协会商会、企业事业单位、村（居）民委员会和其他组织，应当做好本团体、本单位、本组织以及与其职责相关的矛盾纠纷预防化解工作。
正向行为及其限定核对
-/
def check_a94ebaa7eec6_9 : Rule :=
  ⟨"人民团体、行业协会商会、企业事业单位、村（居）民委员会和其他组织，", .duty, none, "做好", "本团体、本单位、本组织以及与其职责相关的矛盾纠纷预防化解工作"⟩
theorem rule_a94ebaa7eec6_9 (e : Evidence) :
    review check_a94ebaa7eec6_9 e = .fulfilled ∨ review check_a94ebaa7eec6_9 e = .exercised ∨
      review check_a94ebaa7eec6_9 e = .prohibited ↔ occurred check_a94ebaa7eec6_9 e :=
  event_iff check_a94ebaa7eec6_9 e
example : tests check_a94ebaa7eec6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十四条（节选）　人民法院应当保障当事人依法申请保全的权利。
正向行为及其限定核对
-/
def check_a94ebaa7eec6_34 : Rule :=
  ⟨"人民法院", .duty, none, "保障", "当事人依法申请保全的权利"⟩
theorem rule_a94ebaa7eec6_34 (e : Evidence) :
    review check_a94ebaa7eec6_34 e = .fulfilled ∨ review check_a94ebaa7eec6_34 e = .exercised ∨
      review check_a94ebaa7eec6_34 e = .prohibited ↔ occurred check_a94ebaa7eec6_34 e :=
  event_iff check_a94ebaa7eec6_34 e
example : tests check_a94ebaa7eec6_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第三十四条（节选）　乘客应当自觉遵守轨道交通乘客守则和公共秩序，
正向行为及其限定核对
-/
def check_9394495c249c_34 : Rule :=
  ⟨"乘客", .duty, (some "自觉"), "遵守", "轨道交通乘客守则和公共秩序"⟩
theorem rule_9394495c249c_34 (e : Evidence) :
    review check_9394495c249c_34 e = .fulfilled ∨ review check_9394495c249c_34 e = .exercised ∨
      review check_9394495c249c_34 e = .prohibited ↔ occurred check_9394495c249c_34 e :=
  event_iff check_9394495c249c_34 e
example : tests check_9394495c249c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十五条（节选）　市人民政府、相关县级人民政府及其有关部门应当科学规划建设骆马湖区域内尾水导流工程，
正向行为及其限定核对
-/
def check_1933e621584d_15 : Rule :=
  ⟨"市人民政府、相关县级人民政府及其有关部门", .duty, (some "科学"), "规划", "建设骆马湖区域内尾水导流工程"⟩
theorem rule_1933e621584d_15 (e : Evidence) :
    review check_1933e621584d_15 e = .fulfilled ∨ review check_1933e621584d_15 e = .exercised ∨
      review check_1933e621584d_15 e = .prohibited ↔ occurred check_1933e621584d_15 e :=
  event_iff check_1933e621584d_15 e
example : tests check_1933e621584d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
