import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第十三条（节选）　对应当提请市人大常委会讨论、决定的重大事项不报告或者越权作出决定，
正向行为及其限定核对
-/
def check_f41fe4b5c920_13 : Rule :=
  ⟨"对", .duty, none, "提请", "市人大常委会讨论、决定的重大事项不报告或者越权作出决定"⟩
theorem rule_f41fe4b5c920_13 (e : Evidence) :
    review check_f41fe4b5c920_13 e = .fulfilled ∨ review check_f41fe4b5c920_13 e = .exercised ∨
      review check_f41fe4b5c920_13 e = .prohibited ↔ occurred check_f41fe4b5c920_13 e :=
  event_iff check_f41fe4b5c920_13 e
example : tests check_f41fe4b5c920_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_4fb05441b184_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_4fb05441b184_4 (e : Evidence) :
    review check_4fb05441b184_4 e = .fulfilled ∨ review check_4fb05441b184_4 e = .exercised ∨
      review check_4fb05441b184_4 e = .prohibited ↔ occurred check_4fb05441b184_4 e :=
  event_iff check_4fb05441b184_4 e
example : tests check_4fb05441b184_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第七条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_4fb05441b184_7 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_4fb05441b184_7 (e : Evidence) :
    review check_4fb05441b184_7 e = .fulfilled ∨ review check_4fb05441b184_7 e = .exercised ∨
      review check_4fb05441b184_7 e = .prohibited ↔ occurred check_4fb05441b184_7 e :=
  event_iff check_4fb05441b184_7 e
example : tests check_4fb05441b184_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十三条（节选）　制定地方性法规所需经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_4fb05441b184_13 : Rule :=
  ⟨"制定地方性法规所需经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_4fb05441b184_13 (e : Evidence) :
    review check_4fb05441b184_13 e = .fulfilled ∨ review check_4fb05441b184_13 e = .exercised ∨
      review check_4fb05441b184_13 e = .prohibited ↔ occurred check_4fb05441b184_13 e :=
  event_iff check_4fb05441b184_13 e
example : tests check_4fb05441b184_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十一条（节选）　编制决算草案，必须符合法律、行政法规，
正向行为及其限定核对
-/
def check_55f0e797b17b_11 : Rule :=
  ⟨"编制决算草案，", .duty, none, "符合", "法律、行政法规"⟩
theorem rule_55f0e797b17b_11 (e : Evidence) :
    review check_55f0e797b17b_11 e = .fulfilled ∨ review check_55f0e797b17b_11 e = .exercised ∨
      review check_55f0e797b17b_11 e = .prohibited ↔ occurred check_55f0e797b17b_11 e :=
  event_iff check_55f0e797b17b_11 e
example : tests check_55f0e797b17b_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十八条（节选）　垃圾处理场、粪便处理场由市市容环境卫生行政管理部门会同规划、土地、环境保护等部门选址定点，市市容环境卫生行政管理部门负责组织修建，任何单位和个人不得随意设置垃圾、粪便处理场。
禁止行为明示修饰语核对
-/
def check_c566d4a0ec6d_38 : Rule :=
  ⟨"垃圾处理场、粪便处理场由市市容环境卫生行政管理部门会同规划、土地、环境保护等部门选址定点，市市容环境卫生行政管理部门负责组织修建，任何单位和个人", .ban, (some "随意"), "设置", "垃圾、粪便处理场"⟩
theorem rule_c566d4a0ec6d_38 (e : Evidence) :
    review check_c566d4a0ec6d_38 e = .fulfilled ∨ review check_c566d4a0ec6d_38 e = .exercised ∨
      review check_c566d4a0ec6d_38 e = .prohibited ↔ occurred check_c566d4a0ec6d_38 e :=
  event_iff check_c566d4a0ec6d_38 e
example : tests check_c566d4a0ec6d_38 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五条（节选）　本市禁止新建各类燃煤供热设施。
禁止行为与对象同案核对
-/
def check_b5316fb27c78_5 : Rule :=
  ⟨"本市", .ban, none, "新建", "各类燃煤供热设施"⟩
theorem rule_b5316fb27c78_5 (e : Evidence) :
    review check_b5316fb27c78_5 e = .fulfilled ∨ review check_b5316fb27c78_5 e = .exercised ∨
      review check_b5316fb27c78_5 e = .prohibited ↔ occurred check_b5316fb27c78_5 e :=
  event_iff check_b5316fb27c78_5 e
example : tests check_b5316fb27c78_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第九条（节选）　新建、改建、扩建城市热力工程，应当符合控制性详细规划和城市热力专项规划，
正向行为及其限定核对
-/
def check_b5316fb27c78_9 : Rule :=
  ⟨"新建、改建、扩建城市热力工程，", .duty, none, "符合", "控制性详细规划和城市热力专项规划"⟩
theorem rule_b5316fb27c78_9 (e : Evidence) :
    review check_b5316fb27c78_9 e = .fulfilled ∨ review check_b5316fb27c78_9 e = .exercised ∨
      review check_b5316fb27c78_9 e = .prohibited ↔ occurred check_b5316fb27c78_9 e :=
  event_iff check_b5316fb27c78_9 e
example : tests check_b5316fb27c78_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十九条（节选）　营业性洗车场（点）、洗浴（桑拿）、游泳场所，必须使用节水型设备或建立循环用水系统。
正向行为及其限定核对
-/
def check_e2be91c522d3_19 : Rule :=
  ⟨"营业性洗车场（点）、洗浴（桑拿）、游泳场所，", .duty, none, "使用", "节水型设备或建立循环用水系统"⟩
theorem rule_e2be91c522d3_19 (e : Evidence) :
    review check_e2be91c522d3_19 e = .fulfilled ∨ review check_e2be91c522d3_19 e = .exercised ∨
      review check_e2be91c522d3_19 e = .prohibited ↔ occurred check_e2be91c522d3_19 e :=
  event_iff check_e2be91c522d3_19 e
example : tests check_e2be91c522d3_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十七条（节选）　承担建筑节能保温工程的施工企业应当具备相应资质。
正向行为及其限定核对
-/
def check_fcff33f0bec0_27 : Rule :=
  ⟨"承担建筑节能保温工程的施工企业", .duty, none, "具备", "相应资质"⟩
theorem rule_fcff33f0bec0_27 (e : Evidence) :
    review check_fcff33f0bec0_27 e = .fulfilled ∨ review check_fcff33f0bec0_27 e = .exercised ∨
      review check_fcff33f0bec0_27 e = .prohibited ↔ occurred check_fcff33f0bec0_27 e :=
  event_iff check_fcff33f0bec0_27 e
example : tests check_fcff33f0bec0_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十条（节选）　供水、供电、供气、供热、通信、有线电视等专业经营单位，应当承担业主分户计量装置及入户端口以外设施设备的维修、养护、更新等责任及费用。
正向行为及其限定核对
-/
def check_5a700e25ed78_40 : Rule :=
  ⟨"供水、供电、供气、供热、通信、有线电视等专业经营单位，", .duty, none, "承担", "业主分户计量装置及入户端口以外设施设备的维修、养护、更新等责任及费用"⟩
theorem rule_5a700e25ed78_40 (e : Evidence) :
    review check_5a700e25ed78_40 e = .fulfilled ∨ review check_5a700e25ed78_40 e = .exercised ∨
      review check_5a700e25ed78_40 e = .prohibited ↔ occurred check_5a700e25ed78_40 e :=
  event_iff check_5a700e25ed78_40 e
example : tests check_5a700e25ed78_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十九条（节选）　专项维修资金以及其存储利息、增值收益归业主所有，专项用于物业保修期满后物业共用部位、共用设施设备的维修和更新、改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_5a700e25ed78_49 : Rule :=
  ⟨"专项维修资金以及其存储利息、增值收益归业主所有，专项用于物业保修期满后物业共用部位、共用设施设备的维修和更新、改造，", .ban, none, "挪作", "他用"⟩
theorem rule_5a700e25ed78_49 (e : Evidence) :
    review check_5a700e25ed78_49 e = .fulfilled ∨ review check_5a700e25ed78_49 e = .exercised ∨
      review check_5a700e25ed78_49 e = .prohibited ↔ occurred check_5a700e25ed78_49 e :=
  event_iff check_5a700e25ed78_49 e
example : tests check_5a700e25ed78_49 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十六条（节选）　居民生活用水户应当采用节水型器具，
正向行为及其限定核对
-/
def check_6ecc7719b904_16 : Rule :=
  ⟨"居民生活用水户", .duty, none, "采用", "节水型器具"⟩
theorem rule_6ecc7719b904_16 (e : Evidence) :
    review check_6ecc7719b904_16 e = .fulfilled ∨ review check_6ecc7719b904_16 e = .exercised ∨
      review check_6ecc7719b904_16 e = .prohibited ↔ occurred check_6ecc7719b904_16 e :=
  event_iff check_6ecc7719b904_16 e
example : tests check_6ecc7719b904_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十三条（节选）　工业企业以水为原料生产纯净水、矿泉水、饮料等产品的，应当采用节约用水生产工艺、技术和设备，
正向行为及其限定核对
-/
def check_6ecc7719b904_23 : Rule :=
  ⟨"工业企业以水为原料生产纯净水、矿泉水、饮料等产品的，", .duty, none, "采用", "节约用水生产工艺、技术和设备"⟩
theorem rule_6ecc7719b904_23 (e : Evidence) :
    review check_6ecc7719b904_23 e = .fulfilled ∨ review check_6ecc7719b904_23 e = .exercised ∨
      review check_6ecc7719b904_23 e = .prohibited ↔ occurred check_6ecc7719b904_23 e :=
  event_iff check_6ecc7719b904_23 e
example : tests check_6ecc7719b904_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十四条（节选）　新建、改建、扩建污水处理厂，应当采用先进的污水处理技术、工艺，
正向行为及其限定核对
-/
def check_6ecc7719b904_34 : Rule :=
  ⟨"新建、改建、扩建污水处理厂，", .duty, none, "采用", "先进的污水处理技术、工艺"⟩
theorem rule_6ecc7719b904_34 (e : Evidence) :
    review check_6ecc7719b904_34 e = .fulfilled ∨ review check_6ecc7719b904_34 e = .exercised ∨
      review check_6ecc7719b904_34 e = .prohibited ↔ occurred check_6ecc7719b904_34 e :=
  event_iff check_6ecc7719b904_34 e
example : tests check_6ecc7719b904_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第五条（节选）　道路交通安全责任和宣传、教育工作应当纳入社会管理综合治理和政府目标管理工作内容。
正向行为及其限定核对
-/
def check_3be8499e9693_5 : Rule :=
  ⟨"道路交通安全责任和宣传、教育工作", .duty, none, "纳入", "社会管理综合治理和政府目标管理工作内容"⟩
theorem rule_3be8499e9693_5 (e : Evidence) :
    review check_3be8499e9693_5 e = .fulfilled ∨ review check_3be8499e9693_5 e = .exercised ∨
      review check_3be8499e9693_5 e = .prohibited ↔ occurred check_3be8499e9693_5 e :=
  event_iff check_3be8499e9693_5 e
example : tests check_3be8499e9693_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十三条（节选）　经营快递业务，应当依法取得快递业务经营许可。
正向行为及其限定核对
-/
def check_eb4dafc7cff9_13 : Rule :=
  ⟨"经营快递业务，", .duty, (some "依法"), "取得", "快递业务经营许可"⟩
theorem rule_eb4dafc7cff9_13 (e : Evidence) :
    review check_eb4dafc7cff9_13 e = .fulfilled ∨ review check_eb4dafc7cff9_13 e = .exercised ∨
      review check_eb4dafc7cff9_13 e = .prohibited ↔ occurred check_eb4dafc7cff9_13 e :=
  event_iff check_eb4dafc7cff9_13 e
example : tests check_eb4dafc7cff9_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第二十二条（节选）　市邮政管理机构应当加强对邮政企业、快递企业的监督管理，
正向行为及其限定核对
-/
def check_eb4dafc7cff9_22 : Rule :=
  ⟨"市邮政管理机构", .duty, none, "加强", "对邮政企业、快递企业的监督管理"⟩
theorem rule_eb4dafc7cff9_22 (e : Evidence) :
    review check_eb4dafc7cff9_22 e = .fulfilled ∨ review check_eb4dafc7cff9_22 e = .exercised ∨
      review check_eb4dafc7cff9_22 e = .prohibited ↔ occurred check_eb4dafc7cff9_22 e :=
  event_iff check_eb4dafc7cff9_22 e
example : tests check_eb4dafc7cff9_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第二十三条（节选）　气象主管机构应当加强对防雷装置使用、维护情况的监督检查，
正向行为及其限定核对
-/
def check_4dbf274a3075_23 : Rule :=
  ⟨"气象主管机构", .duty, none, "加强", "对防雷装置使用、维护情况的监督检查"⟩
theorem rule_4dbf274a3075_23 (e : Evidence) :
    review check_4dbf274a3075_23 e = .fulfilled ∨ review check_4dbf274a3075_23 e = .exercised ∨
      review check_4dbf274a3075_23 e = .prohibited ↔ occurred check_4dbf274a3075_23 e :=
  event_iff check_4dbf274a3075_23 e
example : tests check_4dbf274a3075_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第九条（节选）　工业、仓储物流、科研用地在法定最高出让年限内，根据产业生命周期和企业发展状况，可以采取长期租赁、先租后让、租让结合、弹性年期等方式供应。
可选行为及其限定核对
-/
def check_ffcc97c95ed1_9 : Rule :=
  ⟨"工业、仓储物流、科研用地在法定最高出让年限内，根据产业生命周期和企业发展状况，", .option, none, "采取", "长期租赁、先租后让、租让结合、弹性年期等方式供应"⟩
theorem rule_ffcc97c95ed1_9 (e : Evidence) :
    review check_ffcc97c95ed1_9 e = .fulfilled ∨ review check_ffcc97c95ed1_9 e = .exercised ∨
      review check_ffcc97c95ed1_9 e = .prohibited ↔ occurred check_ffcc97c95ed1_9 e :=
  event_iff check_ffcc97c95ed1_9 e
example : tests check_ffcc97c95ed1_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第十条（节选）　经开区管委会应当保障各类市场主体依法平等使用资金、技术、人力资源、土地使用权及其他自然资源等各类生产要素和公共服务资源。
正向行为及其限定核对
-/
def check_ffcc97c95ed1_10 : Rule :=
  ⟨"经开区管委会", .duty, none, "保障", "各类市场主体依法平等使用资金、技术、人力资源、土地使用权及其他自然资源等各类生产要素和公共服务资源"⟩
theorem rule_ffcc97c95ed1_10 (e : Evidence) :
    review check_ffcc97c95ed1_10 e = .fulfilled ∨ review check_ffcc97c95ed1_10 e = .exercised ∨
      review check_ffcc97c95ed1_10 e = .prohibited ↔ occurred check_ffcc97c95ed1_10 e :=
  event_iff check_ffcc97c95ed1_10 e
example : tests check_ffcc97c95ed1_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第十一条（节选）　经开区管委会应当优化政务服务，
正向行为及其限定核对
-/
def check_ffcc97c95ed1_11 : Rule :=
  ⟨"经开区管委会", .duty, none, "优化", "政务服务"⟩
theorem rule_ffcc97c95ed1_11 (e : Evidence) :
    review check_ffcc97c95ed1_11 e = .fulfilled ∨ review check_ffcc97c95ed1_11 e = .exercised ∨
      review check_ffcc97c95ed1_11 e = .prohibited ↔ occurred check_ffcc97c95ed1_11 e :=
  event_iff check_ffcc97c95ed1_11 e
example : tests check_ffcc97c95ed1_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
