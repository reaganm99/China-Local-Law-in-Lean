import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十四条（节选）　在西安历史文化名城、历史文化街区、历史地段、历史文化名镇、名村保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用或者破坏保护规划确定保留的园林绿地、河湖水系、道路、古树名木、古井、古桥以及其他历史环境要素等；
按引导语核对前两项禁止事项
-/
def check_d27836e9ba4b_54 : Rule :=
  ⟨"在西安历史文化名城、历史文化街区、历史地段、历史文化名镇、名村保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用或者破坏保护规划确定保留的园林绿地、河湖水系、道路、古树名木、古井、古桥以及其他历史环境要素等"⟩
theorem rule_d27836e9ba4b_54 (e : Evidence) (i : Position) :
    review check_d27836e9ba4b_54 e i = .prohibited ↔
    e.applies check_d27836e9ba4b_54 i (words check_d27836e9ba4b_54 i) = .yes ∧
    e.fact check_d27836e9ba4b_54 i (words check_d27836e9ba4b_54 i) = .yes :=
  positive_iff check_d27836e9ba4b_54 e i
example : tests check_d27836e9ba4b_54 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第八十条（节选）　本条例下列用语的含义：（一）历史文化街区，是指经依法核定公布的保存文物特别丰富、历史建筑集中成片，能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。（二）历史地段，是指经依法核定公布的能够真实反映西安一定历史时期传统风貌和民族、地方特色的区域。
按引导语核对前两项的归属
-/
def check_d27836e9ba4b_80 : Rule :=
  ⟨"本条例下列用语的含义", .member, "历史文化街区，是指经依法核定公布的保存文物特别丰富、历史建筑集中成片，能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域", "历史地段，是指经依法核定公布的能够真实反映西安一定历史时期传统风貌和民族、地方特色的区域"⟩
theorem rule_d27836e9ba4b_80 (e : Evidence) (i : Position) :
    review check_d27836e9ba4b_80 e i = .listed ↔
    e.applies check_d27836e9ba4b_80 i (words check_d27836e9ba4b_80 i) = .yes ∧
    e.fact check_d27836e9ba4b_80 i (words check_d27836e9ba4b_80 i) = .yes :=
  positive_iff check_d27836e9ba4b_80 e i
example : tests check_d27836e9ba4b_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十六条（节选）　除法律、法规另有规定外，在文物保护单位保护范围内禁止下列行为：（一）在文物和文物保护单位标志上刻划、涂画、张贴；（二）排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全的行为；
按引导语核对前两项的归属
-/
def check_01dfc3440344_16 : Rule :=
  ⟨"除法律、法规另有规定外，在文物保护单位保护范围内禁止下列行为", .member, "在文物和文物保护单位标志上刻划、涂画、张贴", "排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全的行为"⟩
theorem rule_01dfc3440344_16 (e : Evidence) (i : Position) :
    review check_01dfc3440344_16 e i = .listed ↔
    e.applies check_01dfc3440344_16 i (words check_01dfc3440344_16 i) = .yes ∧
    e.fact check_01dfc3440344_16 i (words check_01dfc3440344_16 i) = .yes :=
  positive_iff check_01dfc3440344_16 e i
example : tests check_01dfc3440344_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十七条（节选）　违反本条例规定，企业有下列情形之一的，由地方总工会或者产业工会要求限期改正，逾期不改正的，提请政府有关部门依法处理：（一）不建立或者不实行民主管理制度的；（二）不召开或者不按照规定召开职工代表大会的；
按引导语核对前两项的归属
-/
def check_fbb1087d55a0_47 : Rule :=
  ⟨"违反本条例规定，企业有下列情形之一的，由地方总工会或者产业工会要求限期改正，逾期不改正的，提请政府有关部门依法处理", .member, "不建立或者不实行民主管理制度的", "不召开或者不按照规定召开职工代表大会的"⟩
theorem rule_fbb1087d55a0_47 (e : Evidence) (i : Position) :
    review check_fbb1087d55a0_47 e i = .listed ↔
    e.applies check_fbb1087d55a0_47 i (words check_fbb1087d55a0_47 i) = .yes ∧
    e.fact check_fbb1087d55a0_47 i (words check_fbb1087d55a0_47 i) = .yes :=
  positive_iff check_fbb1087d55a0_47 e i
example : tests check_fbb1087d55a0_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十三条（节选）　经营者向消费者提供商品或者服务，不得有下列欺诈行为：（一）销售掺杂、掺假、以假充真、以次充好的商品；（二）采取虚假或者其他不正当手段使销售的商品份量不足；
按引导语核对前两项禁止事项
-/
def check_7193f0a2cdcc_13 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，不得有下列欺诈行为", .ban, "销售掺杂、掺假、以假充真、以次充好的商品", "采取虚假或者其他不正当手段使销售的商品份量不足"⟩
theorem rule_7193f0a2cdcc_13 (e : Evidence) (i : Position) :
    review check_7193f0a2cdcc_13 e i = .prohibited ↔
    e.applies check_7193f0a2cdcc_13 i (words check_7193f0a2cdcc_13 i) = .yes ∧
    e.fact check_7193f0a2cdcc_13 i (words check_7193f0a2cdcc_13 i) = .yes :=
  positive_iff check_7193f0a2cdcc_13 e i
example : tests check_7193f0a2cdcc_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第三十九条（节选）　从事公共汽车运营服务的驾驶员、乘务员，应当具备下列条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及行车安全的疾病或者病史；
按引导语核对前两项义务
-/
def check_deb1de553f84_39 : Rule :=
  ⟨"从事公共汽车运营服务的驾驶员、乘务员，应当具备下列条件", .must, "具有履行岗位职责的能力", "身心健康，无可能危及行车安全的疾病或者病史"⟩
theorem rule_deb1de553f84_39 (e : Evidence) (i : Position) :
    review check_deb1de553f84_39 e i = .fulfilled ↔
    e.applies check_deb1de553f84_39 i (words check_deb1de553f84_39 i) = .yes ∧
    e.fact check_deb1de553f84_39 i (words check_deb1de553f84_39 i) = .yes :=
  positive_iff check_deb1de553f84_39 e i
example : tests check_deb1de553f84_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十七条（节选）　公园管理单位应当按照下列要求养护公园植被，做好设施维护和园容保洁工作：（一）植被长势良好，植物造型美观；（二）树木枯枝及时清理，植株缺损及时补种；
按引导语核对前两项的归属
-/
def check_429505fb179b_37 : Rule :=
  ⟨"公园管理单位应当按照下列要求养护公园植被，做好设施维护和园容保洁工作", .member, "植被长势良好，植物造型美观", "树木枯枝及时清理，植株缺损及时补种"⟩
theorem rule_429505fb179b_37 (e : Evidence) (i : Position) :
    review check_429505fb179b_37 e i = .listed ↔
    e.applies check_429505fb179b_37 i (words check_429505fb179b_37 i) = .yes ∧
    e.fact check_429505fb179b_37 i (words check_429505fb179b_37 i) = .yes :=
  positive_iff check_429505fb179b_37 e i
example : tests check_429505fb179b_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十九条（节选）　房屋有下列情形之一，区县房屋使用安全行政主管部门或者开发区管理委员会应当责令停止使用；房屋使用人拒不迁出或者不停止使用的，可以依法采取措施，暂时强制其停止使用该房屋：（一）出现局部垮塌的；（二）随时有垮塌危险的；
按引导语核对前两项的归属
-/
def check_6308d9e71cf0_39 : Rule :=
  ⟨"房屋有下列情形之一，区县房屋使用安全行政主管部门或者开发区管理委员会应当责令停止使用；房屋使用人拒不迁出或者不停止使用的，可以依法采取措施，暂时强制其停止使用该房屋", .member, "出现局部垮塌的", "随时有垮塌危险的"⟩
theorem rule_6308d9e71cf0_39 (e : Evidence) (i : Position) :
    review check_6308d9e71cf0_39 e i = .listed ↔
    e.applies check_6308d9e71cf0_39 i (words check_6308d9e71cf0_39 i) = .yes ∧
    e.fact check_6308d9e71cf0_39 i (words check_6308d9e71cf0_39 i) = .yes :=
  positive_iff check_6308d9e71cf0_39 e i
example : tests check_6308d9e71cf0_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十四条（节选）　应急、住建、资源规划、城管、教育、文化旅游、体育、民族宗教等相关部门，应当履行下列房屋使用安全监督管理职责：（一）应急管理部门负责指导、协调和监督有关部门做好房屋使用安全监督管理工作；（二）住房建设行政主管部门负责规范房屋建设、勘察、设计、施工、监理单位的行为，监督管理建筑工程质量、装饰装修工程和既有建筑幕墙使用安全；
按引导语核对前两项义务
-/
def check_6308d9e71cf0_44 : Rule :=
  ⟨"应急、住建、资源规划、城管、教育、文化旅游、体育、民族宗教等相关部门，应当履行下列房屋使用安全监督管理职责", .must, "应急管理部门负责指导、协调和监督有关部门做好房屋使用安全监督管理工作", "住房建设行政主管部门负责规范房屋建设、勘察、设计、施工、监理单位的行为，监督管理建筑工程质量、装饰装修工程和既有建筑幕墙使用安全"⟩
theorem rule_6308d9e71cf0_44 (e : Evidence) (i : Position) :
    review check_6308d9e71cf0_44 e i = .fulfilled ↔
    e.applies check_6308d9e71cf0_44 i (words check_6308d9e71cf0_44 i) = .yes ∧
    e.fact check_6308d9e71cf0_44 i (words check_6308d9e71cf0_44 i) = .yes :=
  positive_iff check_6308d9e71cf0_44 e i
example : tests check_6308d9e71cf0_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十一条（节选）　企业违反劳动法律、法规规定，有下列侵犯职工劳动权益情形，工会应当代表职工与企业交涉，要求企业采取措施予以改正，企业应当予以研究处理，并书面答复工会；企业拒不改正的，企业工会可以提请劳动和社会保障行政部门或者劳动安全监察、卫生监督等部门依法处理：（一）不与职工签订劳动合同的；（二）收取劳动保证金、押金的；
按引导语核对前两项的归属
-/
def check_8c883f548e4a_21 : Rule :=
  ⟨"企业违反劳动法律、法规规定，有下列侵犯职工劳动权益情形，工会应当代表职工与企业交涉，要求企业采取措施予以改正，企业应当予以研究处理，并书面答复工会；企业拒不改正的，企业工会可以提请劳动和社会保障行政部门或者劳动安全监察、卫生监督等部门依法处理", .member, "不与职工签订劳动合同的", "收取劳动保证金、押金的"⟩
theorem rule_8c883f548e4a_21 (e : Evidence) (i : Position) :
    review check_8c883f548e4a_21 e i = .listed ↔
    e.applies check_8c883f548e4a_21 i (words check_8c883f548e4a_21 i) = .yes ∧
    e.fact check_8c883f548e4a_21 i (words check_8c883f548e4a_21 i) = .yes :=
  positive_iff check_8c883f548e4a_21 e i
example : tests check_8c883f548e4a_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十二条（节选）　企业工会的经费来源：（一）会员缴纳的会费；（二）企业每月按上月全部职工工资总额的百分之二拨缴的经费；
按引导语核对前两项的归属
-/
def check_8c883f548e4a_32 : Rule :=
  ⟨"企业工会的经费来源", .member, "会员缴纳的会费", "企业每月按上月全部职工工资总额的百分之二拨缴的经费"⟩
theorem rule_8c883f548e4a_32 (e : Evidence) (i : Position) :
    review check_8c883f548e4a_32 e i = .listed ↔
    e.applies check_8c883f548e4a_32 i (words check_8c883f548e4a_32 i) = .yes ∧
    e.fact check_8c883f548e4a_32 i (words check_8c883f548e4a_32 i) = .yes :=
  positive_iff check_8c883f548e4a_32 e i
example : tests check_8c883f548e4a_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第三十四条（节选）　市人民政府应当依据重污染天气预警等级，及时启动应急预案，并可以根据应急需要采取下列应急措施：（一）责令有关企业限产或者停产；（二）限制部分机动车行驶；
按引导语核对前两项的归属
-/
def check_cb6296618fdc_34 : Rule :=
  ⟨"市人民政府应当依据重污染天气预警等级，及时启动应急预案，并可以根据应急需要采取下列应急措施", .member, "责令有关企业限产或者停产", "限制部分机动车行驶"⟩
theorem rule_cb6296618fdc_34 (e : Evidence) (i : Position) :
    review check_cb6296618fdc_34 e i = .listed ↔
    e.applies check_cb6296618fdc_34 i (words check_cb6296618fdc_34 i) = .yes ∧
    e.fact check_cb6296618fdc_34 i (words check_cb6296618fdc_34 i) = .yes :=
  positive_iff check_cb6296618fdc_34 e i
example : tests check_cb6296618fdc_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第九条（节选）　业主、物业使用人应当履行下列消防安全义务：（一）遵守防火安全公约和管理规约、服务合同中有关消防安全事项的约定；（二）配合村民委员会、居民委员会、物业服务人、消防技术服务机构以及供电、供气等专业经营单位做好消防安全工作；
按引导语核对前两项义务
-/
def check_077758eb21d3_9 : Rule :=
  ⟨"业主、物业使用人应当履行下列消防安全义务", .must, "遵守防火安全公约和管理规约、服务合同中有关消防安全事项的约定", "配合村民委员会、居民委员会、物业服务人、消防技术服务机构以及供电、供气等专业经营单位做好消防安全工作"⟩
theorem rule_077758eb21d3_9 (e : Evidence) (i : Position) :
    review check_077758eb21d3_9 e i = .fulfilled ↔
    e.applies check_077758eb21d3_9 i (words check_077758eb21d3_9 i) = .yes ∧
    e.fact check_077758eb21d3_9 i (words check_077758eb21d3_9 i) = .yes :=
  positive_iff check_077758eb21d3_9 e i
example : tests check_077758eb21d3_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十五条（节选）　禁止下列危及城市排水、防洪设施安全的活动：（一）掩埋、堵塞、占压、移动、损毁、偷盗或者非法收购城市排水、防洪设施；（二）向排水、防洪设施排放、倾倒垃圾、渣土、混凝土、施工泥浆及其他废弃物；
按引导语核对前两项禁止事项
-/
def check_138cc67b1861_45 : Rule :=
  ⟨"禁止下列危及城市排水、防洪设施安全的活动", .ban, "掩埋、堵塞、占压、移动、损毁、偷盗或者非法收购城市排水、防洪设施", "向排水、防洪设施排放、倾倒垃圾、渣土、混凝土、施工泥浆及其他废弃物"⟩
theorem rule_138cc67b1861_45 (e : Evidence) (i : Position) :
    review check_138cc67b1861_45 e i = .prohibited ↔
    e.applies check_138cc67b1861_45 i (words check_138cc67b1861_45 i) = .yes ∧
    e.fact check_138cc67b1861_45 i (words check_138cc67b1861_45 i) = .yes :=
  positive_iff check_138cc67b1861_45 e i
example : tests check_138cc67b1861_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第八条（节选）　建筑垃圾排放人应当向建筑垃圾产生地所在区县城市管理部门申请办理《西安市建筑垃圾处置（排放）证》，并提交以下材料：（一）有关部门核发批准建设的相关文件；（二）建筑垃圾排放量及核算的相关资料；
按引导语核对前两项义务
-/
def check_d115a318d2bd_8 : Rule :=
  ⟨"建筑垃圾排放人应当向建筑垃圾产生地所在区县城市管理部门申请办理《西安市建筑垃圾处置（排放）证》，并提交以下材料", .must, "有关部门核发批准建设的相关文件", "建筑垃圾排放量及核算的相关资料"⟩
theorem rule_d115a318d2bd_8 (e : Evidence) (i : Position) :
    review check_d115a318d2bd_8 e i = .fulfilled ↔
    e.applies check_d115a318d2bd_8 i (words check_d115a318d2bd_8 i) = .yes ∧
    e.fact check_d115a318d2bd_8 i (words check_d115a318d2bd_8 i) = .yes :=
  positive_iff check_d115a318d2bd_8 e i
example : tests check_d115a318d2bd_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第四十四条（节选）　户外广告设置相关部门应当按照下列规定，履行户外广告设置监督管理职责：（一）资源规划主管部门负责依据户外广告设置规划，合理规划新建、改建、扩建建筑物外立面户外广告设置位置，并征求户外广告设置行政主管部门意见；（二）市场监督管理部门负责户外广告内容监督管理，查处违法广告内容的行为；
按引导语核对前两项义务
-/
def check_99a294d7202d_44 : Rule :=
  ⟨"户外广告设置相关部门应当按照下列规定，履行户外广告设置监督管理职责", .must, "资源规划主管部门负责依据户外广告设置规划，合理规划新建、改建、扩建建筑物外立面户外广告设置位置，并征求户外广告设置行政主管部门意见", "市场监督管理部门负责户外广告内容监督管理，查处违法广告内容的行为"⟩
theorem rule_99a294d7202d_44 (e : Evidence) (i : Position) :
    review check_99a294d7202d_44 e i = .fulfilled ↔
    e.applies check_99a294d7202d_44 i (words check_99a294d7202d_44 i) = .yes ∧
    e.fact check_99a294d7202d_44 i (words check_99a294d7202d_44 i) = .yes :=
  positive_iff check_99a294d7202d_44 e i
example : tests check_99a294d7202d_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十三条（节选）　工程施工应当符合下列扬尘污染防治要求：（一）施工工地周围按照规范要求设置硬质密闭围挡或者围墙；（二）施工工地内的裸露地面覆盖防尘布或者防尘网；
按引导语核对前两项义务
-/
def check_725e4391ea74_13 : Rule :=
  ⟨"工程施工应当符合下列扬尘污染防治要求", .must, "施工工地周围按照规范要求设置硬质密闭围挡或者围墙", "施工工地内的裸露地面覆盖防尘布或者防尘网"⟩
theorem rule_725e4391ea74_13 (e : Evidence) (i : Position) :
    review check_725e4391ea74_13 e i = .fulfilled ↔
    e.applies check_725e4391ea74_13 i (words check_725e4391ea74_13 i) = .yes ∧
    e.fact check_725e4391ea74_13 i (words check_725e4391ea74_13 i) = .yes :=
  positive_iff check_725e4391ea74_13 e i
example : tests check_725e4391ea74_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十一条（节选）　城市道路园林绿化作业应当符合下列要求：（一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，进行覆盖、洒水降尘；（二）栽植行道树，所挖树穴在24小时内不能栽植的，种植土和树穴采取覆盖、洒水等抑尘措施；
按引导语核对前两项的归属
-/
def check_725e4391ea74_31 : Rule :=
  ⟨"城市道路园林绿化作业应当符合下列要求", .member, "种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，进行覆盖、洒水降尘", "栽植行道树，所挖树穴在24小时内不能栽植的，种植土和树穴采取覆盖、洒水等抑尘措施"⟩
theorem rule_725e4391ea74_31 (e : Evidence) (i : Position) :
    review check_725e4391ea74_31 e i = .listed ↔
    e.applies check_725e4391ea74_31 i (words check_725e4391ea74_31 i) = .yes ∧
    e.fact check_725e4391ea74_31 i (words check_725e4391ea74_31 i) = .yes :=
  positive_iff check_725e4391ea74_31 e i
example : tests check_725e4391ea74_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十一条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在公共场所着装整洁得体，言行举止文明得当；（二）等候服务时依次排队，乘坐电梯时先出后进，使用楼梯或者天桥、地下通道等过街设施时靠右侧通行；
按引导语核对前两项义务
-/
def check_b941546247ee_11 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .must, "在公共场所着装整洁得体，言行举止文明得当", "等候服务时依次排队，乘坐电梯时先出后进，使用楼梯或者天桥、地下通道等过街设施时靠右侧通行"⟩
theorem rule_b941546247ee_11 (e : Evidence) (i : Position) :
    review check_b941546247ee_11 e i = .fulfilled ↔
    e.applies check_b941546247ee_11 i (words check_b941546247ee_11 i) = .yes ∧
    e.fact check_b941546247ee_11 i (words check_b941546247ee_11 i) = .yes :=
  positive_iff check_b941546247ee_11 e i
example : tests check_b941546247ee_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十八条（节选）　禁止在下列区域设置道路路内停车泊位：（一）城市主干道车行道以及其他交通流量大的市区道路；（二）双向通行宽度不足八米或者单向通行宽度不足六米的路段；
按引导语核对前两项禁止事项
-/
def check_e298ba20766e_28 : Rule :=
  ⟨"禁止在下列区域设置道路路内停车泊位", .ban, "城市主干道车行道以及其他交通流量大的市区道路", "双向通行宽度不足八米或者单向通行宽度不足六米的路段"⟩
theorem rule_e298ba20766e_28 (e : Evidence) (i : Position) :
    review check_e298ba20766e_28 e i = .prohibited ↔
    e.applies check_e298ba20766e_28 i (words check_e298ba20766e_28 i) = .yes ∧
    e.fact check_e298ba20766e_28 i (words check_e298ba20766e_28 i) = .yes :=
  positive_iff check_e298ba20766e_28 e i
example : tests check_e298ba20766e_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十七条（节选）　档案馆和档案机构应当按照国家规定的标准和程序进行档案资料鉴定：（一）对档案进行鉴定，确定保管期限；（二）对需要公开的档案进行鉴定，向社会提供利用；
按引导语核对前两项的归属
-/
def check_99e3e5a0c876_27 : Rule :=
  ⟨"档案馆和档案机构应当按照国家规定的标准和程序进行档案资料鉴定", .member, "对档案进行鉴定，确定保管期限", "对需要公开的档案进行鉴定，向社会提供利用"⟩
theorem rule_99e3e5a0c876_27 (e : Evidence) (i : Position) :
    review check_99e3e5a0c876_27 e i = .listed ↔
    e.applies check_99e3e5a0c876_27 i (words check_99e3e5a0c876_27 i) = .yes ∧
    e.fact check_99e3e5a0c876_27 i (words check_99e3e5a0c876_27 i) = .yes :=
  positive_iff check_99e3e5a0c876_27 e i
example : tests check_99e3e5a0c876_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第十三条（节选）　流动人口现居住地的有关单位按照本条例有关规定，负责对相关流动人口实施经常性计划生育管理：（一）流动人口与用人单位形成劳动关系的，由用人单位负责；（二）流动人口在商场、集贸市场内从事个体经营的，由商场经营者或者市场管理机构负责；
按引导语核对前两项的归属
-/
def check_4c967de3368c_13 : Rule :=
  ⟨"流动人口现居住地的有关单位按照本条例有关规定，负责对相关流动人口实施经常性计划生育管理", .member, "流动人口与用人单位形成劳动关系的，由用人单位负责", "流动人口在商场、集贸市场内从事个体经营的，由商场经营者或者市场管理机构负责"⟩
theorem rule_4c967de3368c_13 (e : Evidence) (i : Position) :
    review check_4c967de3368c_13 e i = .listed ↔
    e.applies check_4c967de3368c_13 i (words check_4c967de3368c_13 i) = .yes ∧
    e.fact check_4c967de3368c_13 i (words check_4c967de3368c_13 i) = .yes :=
  positive_iff check_4c967de3368c_13 e i
example : tests check_4c967de3368c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第十九条（节选）　未办理婚育证明的流动人口符合下列条件的，现居住地镇人民政府、街道办事处可为其办理婚育证明，并及时将办理情况通报户籍所在地：（一）经核实，婚姻、生育信息完整、准确的；（二）在现居住地依法办理暂住登记一年以上，并且有稳定职业和住所的；
按引导语核对前两项的归属
-/
def check_4c967de3368c_19 : Rule :=
  ⟨"未办理婚育证明的流动人口符合下列条件的，现居住地镇人民政府、街道办事处可为其办理婚育证明，并及时将办理情况通报户籍所在地", .member, "经核实，婚姻、生育信息完整、准确的", "在现居住地依法办理暂住登记一年以上，并且有稳定职业和住所的"⟩
theorem rule_4c967de3368c_19 (e : Evidence) (i : Position) :
    review check_4c967de3368c_19 e i = .listed ↔
    e.applies check_4c967de3368c_19 i (words check_4c967de3368c_19 i) = .yes ∧
    e.fact check_4c967de3368c_19 i (words check_4c967de3368c_19 i) = .yes :=
  positive_iff check_4c967de3368c_19 e i
example : tests check_4c967de3368c_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第六十四条（节选）　本条例下列用语的含义：（一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。（二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具。
按引导语核对前两项的归属
-/
def check_4e370f67cd8c_64 : Rule :=
  ⟨"本条例下列用语的含义", .member, "燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等", "燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具"⟩
theorem rule_4e370f67cd8c_64 (e : Evidence) (i : Position) :
    review check_4e370f67cd8c_64 e i = .listed ↔
    e.applies check_4e370f67cd8c_64 i (words check_4e370f67cd8c_64 i) = .yes ∧
    e.fact check_4e370f67cd8c_64 i (words check_4e370f67cd8c_64 i) = .yes :=
  positive_iff check_4e370f67cd8c_64 e i
example : tests check_4e370f67cd8c_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十六条（节选）　物业服务企业应当将下列信息在物业管理区域内显著位置公示并及时更新：（一）物业服务企业项目经理的基本情况、联系方式，客服、工程维修电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准等；
按引导语核对前两项的归属
-/
def check_299bd6a0a564_76 : Rule :=
  ⟨"物业服务企业应当将下列信息在物业管理区域内显著位置公示并及时更新", .member, "物业服务企业项目经理的基本情况、联系方式，客服、工程维修电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准等"⟩
theorem rule_299bd6a0a564_76 (e : Evidence) (i : Position) :
    review check_299bd6a0a564_76 e i = .listed ↔
    e.applies check_299bd6a0a564_76 i (words check_299bd6a0a564_76 i) = .yes ∧
    e.fact check_299bd6a0a564_76 i (words check_299bd6a0a564_76 i) = .yes :=
  positive_iff check_299bd6a0a564_76 e i
example : tests check_299bd6a0a564_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第九十九条（节选）　相关部门应当按照各自职责，负责下列工作：（一）住房建设行政主管部门负责新建住宅交付使用备案，监督建设单位履行建筑工程质量保修责任，监督检查建筑装饰装修活动；（二）资源规划主管部门负责物业管理用房规划，负责对违法建筑的认定；
按引导语核对前两项的归属
-/
def check_299bd6a0a564_99 : Rule :=
  ⟨"相关部门应当按照各自职责，负责下列工作", .member, "住房建设行政主管部门负责新建住宅交付使用备案，监督建设单位履行建筑工程质量保修责任，监督检查建筑装饰装修活动", "资源规划主管部门负责物业管理用房规划，负责对违法建筑的认定"⟩
theorem rule_299bd6a0a564_99 (e : Evidence) (i : Position) :
    review check_299bd6a0a564_99 e i = .listed ↔
    e.applies check_299bd6a0a564_99 i (words check_299bd6a0a564_99 i) = .yes ∧
    e.fact check_299bd6a0a564_99 i (words check_299bd6a0a564_99 i) = .yes :=
  positive_iff check_299bd6a0a564_99 e i
example : tests check_299bd6a0a564_99 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第九条（节选）　申领《特种行业许可证》，应当向经营场所所在地的区县或者开发区公安机关提出书面申请，并提交下列材料：（一）经营场所的所有权或者使用权证明；（二）营业执照及其复印件；
按引导语核对前两项义务
-/
def check_89ac5b2ca3da_9 : Rule :=
  ⟨"申领《特种行业许可证》，应当向经营场所所在地的区县或者开发区公安机关提出书面申请，并提交下列材料", .must, "经营场所的所有权或者使用权证明", "营业执照及其复印件"⟩
theorem rule_89ac5b2ca3da_9 (e : Evidence) (i : Position) :
    review check_89ac5b2ca3da_9 e i = .fulfilled ↔
    e.applies check_89ac5b2ca3da_9 i (words check_89ac5b2ca3da_9 i) = .yes ∧
    e.fact check_89ac5b2ca3da_9 i (words check_89ac5b2ca3da_9 i) = .yes :=
  positive_iff check_89ac5b2ca3da_9 e i
example : tests check_89ac5b2ca3da_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第二十六条（节选）　提供按摩服务的洗浴、足浴等经营性休闲场所的经营者应当遵守下列规定：（一）包厢、包间内不得设置阻碍展现室内整体环境的屏风、隔扇、板壁等隔断，除卫生间外不得设立任何形式的房中房；（二）按摩房的房门部分使用透明材质，确保能够由外而内观察室内按摩区域整体情况；
按引导语核对前两项的归属
-/
def check_89ac5b2ca3da_26 : Rule :=
  ⟨"提供按摩服务的洗浴、足浴等经营性休闲场所的经营者应当遵守下列规定", .member, "包厢、包间内不得设置阻碍展现室内整体环境的屏风、隔扇、板壁等隔断，除卫生间外不得设立任何形式的房中房", "按摩房的房门部分使用透明材质，确保能够由外而内观察室内按摩区域整体情况"⟩
theorem rule_89ac5b2ca3da_26 (e : Evidence) (i : Position) :
    review check_89ac5b2ca3da_26 e i = .listed ↔
    e.applies check_89ac5b2ca3da_26 i (words check_89ac5b2ca3da_26 i) = .yes ∧
    e.fact check_89ac5b2ca3da_26 i (words check_89ac5b2ca3da_26 i) = .yes :=
  positive_iff check_89ac5b2ca3da_26 e i
example : tests check_89ac5b2ca3da_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十七条（节选）　在噪声敏感建筑物集中区域，禁止在夜间进行产生环境噪声污染的建筑施工作业，但有下列情形之一的除外：（一）因生产工艺要求或者特殊需要必须连续作业的；（二）抢修、抢险、应急作业的；
按引导语核对前两项的归属
-/
def check_0ca721803c3d_27 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，禁止在夜间进行产生环境噪声污染的建筑施工作业，但有下列情形之一的除外", .member, "因生产工艺要求或者特殊需要必须连续作业的", "抢修、抢险、应急作业的"⟩
theorem rule_0ca721803c3d_27 (e : Evidence) (i : Position) :
    review check_0ca721803c3d_27 e i = .listed ↔
    e.applies check_0ca721803c3d_27 i (words check_0ca721803c3d_27 i) = .yes ∧
    e.fact check_0ca721803c3d_27 i (words check_0ca721803c3d_27 i) = .yes :=
  positive_iff check_0ca721803c3d_27 e i
example : tests check_0ca721803c3d_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第四十九条（节选）　违反本条例规定，有下列行为的，由公安机关按照下列规定处理：（一）违反本条例第十六条规定，在噪声敏感建筑物集中区域采用机械方式切割、加工金属、石材、木材等材料产生噪声，干扰周围环境的，责令改正，给予警告，可以并处五百元罚款；（二）违反本条例第十九条规定，未按规定进行装饰装修作业的，说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款；
按引导语核对前两项的归属
-/
def check_0ca721803c3d_49 : Rule :=
  ⟨"违反本条例规定，有下列行为的，由公安机关按照下列规定处理", .member, "违反本条例第十六条规定，在噪声敏感建筑物集中区域采用机械方式切割、加工金属、石材、木材等材料产生噪声，干扰周围环境的，责令改正，给予警告，可以并处五百元罚款", "违反本条例第十九条规定，未按规定进行装饰装修作业的，说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款"⟩
theorem rule_0ca721803c3d_49 (e : Evidence) (i : Position) :
    review check_0ca721803c3d_49 e i = .listed ↔
    e.applies check_0ca721803c3d_49 i (words check_0ca721803c3d_49 i) = .yes ∧
    e.fact check_0ca721803c3d_49 i (words check_0ca721803c3d_49 i) = .yes :=
  positive_iff check_0ca721803c3d_49 e i
example : tests check_0ca721803c3d_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第五十条（节选）　违反本条例规定，有下列行为的，由公安机关交通管理部门责令改正，并依法予以处理：（一）违反第三十四条第二款规定，改装或者拆除消声器及其他防治噪声污染设备的；（二）违反第三十五条规定，违反禁止鸣放喇叭和限制通行规定的。
按引导语核对前两项的归属
-/
def check_0ca721803c3d_50 : Rule :=
  ⟨"违反本条例规定，有下列行为的，由公安机关交通管理部门责令改正，并依法予以处理", .member, "违反第三十四条第二款规定，改装或者拆除消声器及其他防治噪声污染设备的", "违反第三十五条规定，违反禁止鸣放喇叭和限制通行规定的"⟩
theorem rule_0ca721803c3d_50 (e : Evidence) (i : Position) :
    review check_0ca721803c3d_50 e i = .listed ↔
    e.applies check_0ca721803c3d_50 i (words check_0ca721803c3d_50 i) = .yes ∧
    e.fact check_0ca721803c3d_50 i (words check_0ca721803c3d_50 i) = .yes :=
  positive_iff check_0ca721803c3d_50 e i
example : tests check_0ca721803c3d_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第五十五条（节选）　生态环境、公安、城管和其他行政管理部门及其工作人员有下列行为之一的，由任免机关责令改正；情节严重的依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合规定条件的申请应当受理而不受理的；（二）未按规定处理或者不及时处理环境噪声举报和投诉的；
按引导语核对前两项的归属
-/
def check_0ca721803c3d_55 : Rule :=
  ⟨"生态环境、公安、城管和其他行政管理部门及其工作人员有下列行为之一的，由任免机关责令改正；情节严重的依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对符合规定条件的申请应当受理而不受理的", "未按规定处理或者不及时处理环境噪声举报和投诉的"⟩
theorem rule_0ca721803c3d_55 (e : Evidence) (i : Position) :
    review check_0ca721803c3d_55 e i = .listed ↔
    e.applies check_0ca721803c3d_55 i (words check_0ca721803c3d_55 i) = .yes ∧
    e.fact check_0ca721803c3d_55 i (words check_0ca721803c3d_55 i) = .yes :=
  positive_iff check_0ca721803c3d_55 e i
example : tests check_0ca721803c3d_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第五十六条（节选）　本条例下列用语的含义：（一）噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。（二）夜间，是指二十二时至次日六时。
按引导语核对前两项的归属
-/
def check_0ca721803c3d_56 : Rule :=
  ⟨"本条例下列用语的含义", .member, "噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物", "夜间，是指二十二时至次日六时"⟩
theorem rule_0ca721803c3d_56 (e : Evidence) (i : Position) :
    review check_0ca721803c3d_56 e i = .listed ↔
    e.applies check_0ca721803c3d_56 i (words check_0ca721803c3d_56 i) = .yes ∧
    e.fact check_0ca721803c3d_56 i (words check_0ca721803c3d_56 i) = .yes :=
  positive_iff check_0ca721803c3d_56 e i
example : tests check_0ca721803c3d_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十四条（节选）　秦岭范围下列区域，除核心保护区、国土空间规划确定的城镇开发边界范围外，应当划为重点保护区：（一）海拔1500米至2000米之间的区域；（二）国家公园、自然保护区的一般控制区，饮用水水源二级保护区；
按引导语核对前两项的归属
-/
def check_d3c2dd0ec7f5_34 : Rule :=
  ⟨"秦岭范围下列区域，除核心保护区、国土空间规划确定的城镇开发边界范围外，应当划为重点保护区", .member, "海拔1500米至2000米之间的区域", "国家公园、自然保护区的一般控制区，饮用水水源二级保护区"⟩
theorem rule_d3c2dd0ec7f5_34 (e : Evidence) (i : Position) :
    review check_d3c2dd0ec7f5_34 e i = .listed ↔
    e.applies check_d3c2dd0ec7f5_34 i (words check_d3c2dd0ec7f5_34 i) = .yes ∧
    e.fact check_d3c2dd0ec7f5_34 i (words check_d3c2dd0ec7f5_34 i) = .yes :=
  positive_iff check_d3c2dd0ec7f5_34 e i
example : tests check_d3c2dd0ec7f5_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第六十条（节选）　有下列行为之一的，依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任：（一）伪造、变造、买卖或者使用伪造、变造的养犬登记证的；（二）驱使犬只伤害他人的。
按引导语核对前两项的归属
-/
def check_763c0c26e42b_60 : Rule :=
  ⟨"有下列行为之一的，依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任", .member, "伪造、变造、买卖或者使用伪造、变造的养犬登记证的", "驱使犬只伤害他人的"⟩
theorem rule_763c0c26e42b_60 (e : Evidence) (i : Position) :
    review check_763c0c26e42b_60 e i = .listed ↔
    e.applies check_763c0c26e42b_60 i (words check_763c0c26e42b_60 i) = .yes ∧
    e.fact check_763c0c26e42b_60 i (words check_763c0c26e42b_60 i) = .yes :=
  positive_iff check_763c0c26e42b_60 e i
example : tests check_763c0c26e42b_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
