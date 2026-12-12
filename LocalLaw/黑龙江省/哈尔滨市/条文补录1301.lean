import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十八条（节选）　中小学校用地范围内禁止建设住宅、商业用房、公共停车场等与教育教学无关的建筑物、构筑物和设施。
直接禁止行为
-/
def check_88fd3e1c00e3_18 : Rule := ⟨.direct, "中小学校用地范围内", "", "建设住宅、商业用房、公共停车场等与教育教学无关的建筑物、构筑物和设施"⟩
theorem rule_88fd3e1c00e3_18 (e : Evidence) :
    review check_88fd3e1c00e3_18 e = .conflict ↔ conflictFacts check_88fd3e1c00e3_18 e :=
  conflict_iff check_88fd3e1c00e3_18 e
example : tests check_88fd3e1c00e3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十二条（节选）　任何单位和个人不得在作业站周围500米以内建设妨碍人工影响天气作业的建筑物和其他设施；
直接禁止行为
-/
def check_b2d3751c88c0_12 : Rule := ⟨.direct, "任何单位和个人", "", "在作业站周围500米以内建设妨碍人工影响天气作业的建筑物和其他设施"⟩
theorem rule_b2d3751c88c0_12 (e : Evidence) :
    review check_b2d3751c88c0_12 e = .conflict ↔ conflictFacts check_b2d3751c88c0_12 e :=
  conflict_iff check_b2d3751c88c0_12 e
example : tests check_b2d3751c88c0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第十七条（节选）　在旧址建设控制地带内，禁止进行对旧址构成危害和破坏旧址历史风貌的建设项目。
直接禁止行为
-/
def check_5b477d01b66e_17 : Rule := ⟨.direct, "在旧址建设控制地带内，", "", "进行对旧址构成危害和破坏旧址历史风貌的建设项目"⟩
theorem rule_5b477d01b66e_17 (e : Evidence) :
    review check_5b477d01b66e_17 e = .conflict ↔ conflictFacts check_5b477d01b66e_17 e :=
  conflict_iff check_5b477d01b66e_17 e
example : tests check_5b477d01b66e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第十八条（节选）　在旧址保护范围和建设控制地带内，禁止建设污染旧址及其环境的设施。
直接禁止行为
-/
def check_5b477d01b66e_18 : Rule := ⟨.direct, "在旧址保护范围和建设控制地带内，", "", "建设污染旧址及其环境的设施"⟩
theorem rule_5b477d01b66e_18 (e : Evidence) :
    review check_5b477d01b66e_18 e = .conflict ↔ conflictFacts check_5b477d01b66e_18 e :=
  conflict_iff check_5b477d01b66e_18 e
example : tests check_5b477d01b66e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第二十六条（节选）　不得滥用职权、徇私舞弊。
直接禁止行为
-/
def check_5b477d01b66e_26 : Rule := ⟨.direct, "", "", "滥用职权、徇私舞弊"⟩
theorem rule_5b477d01b66e_26 (e : Evidence) :
    review check_5b477d01b66e_26 e = .conflict ↔ conflictFacts check_5b477d01b66e_26 e :=
  conflict_iff check_5b477d01b66e_26 e
example : tests check_5b477d01b66e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十二条（节选）　禁止利用敞开式阳台饲养犬只。
直接禁止行为
-/
def check_fe3a14d16910_32 : Rule := ⟨.direct, "", "", "利用敞开式阳台饲养犬只"⟩
theorem rule_fe3a14d16910_32 (e : Evidence) :
    review check_fe3a14d16910_32 e = .conflict ↔ conflictFacts check_fe3a14d16910_32 e :=
  conflict_iff check_fe3a14d16910_32 e
example : tests check_fe3a14d16910_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十八条（节选）　紫线依法划定后不得擅自调整和改变城市紫线。
擅自行为限制
-/
def check_826390397154_28 : Rule := ⟨.unilateral, "紫线依法划定后", "擅自", "调整和改变城市紫线"⟩
theorem rule_826390397154_28 (e : Evidence) :
    review check_826390397154_28 e = .conflict ↔ conflictFacts check_826390397154_28 e :=
  conflict_iff check_826390397154_28 e
example : tests check_826390397154_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第五十一条（节选）　未补建的，建设项目不得投入使用。
直接禁止行为
-/
def check_3dc8d3147aba_51 : Rule := ⟨.direct, "未补建的，建设项目", "", "投入使用"⟩
theorem rule_3dc8d3147aba_51 (e : Evidence) :
    review check_3dc8d3147aba_51 e = .conflict ↔ conflictFacts check_3dc8d3147aba_51 e :=
  conflict_iff check_3dc8d3147aba_51 e
example : tests check_3dc8d3147aba_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十二条（节选）　城乡规划主管部门不得在基础设施不能满足需要、又无有效措施加以解决的区域批准新建项目。
直接禁止行为
-/
def check_74a9f6ad62ef_22 : Rule := ⟨.direct, "城乡规划主管部门", "", "在基础设施不能满足需要、又无有效措施加以解决的区域批准新建项目"⟩
theorem rule_74a9f6ad62ef_22 (e : Evidence) :
    review check_74a9f6ad62ef_22 e = .conflict ↔ conflictFacts check_74a9f6ad62ef_22 e :=
  conflict_iff check_74a9f6ad62ef_22 e
example : tests check_74a9f6ad62ef_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十四条（节选）　在文物保护区、风景游览区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，不得建设与用地功能无关的建设项目。
直接禁止行为
-/
def check_74a9f6ad62ef_24 : Rule := ⟨.direct, "在文物保护区、风景游览区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，", "", "建设与用地功能无关的建设项目"⟩
theorem rule_74a9f6ad62ef_24 (e : Evidence) :
    review check_74a9f6ad62ef_24 e = .conflict ↔ conflictFacts check_74a9f6ad62ef_24 e :=
  conflict_iff check_74a9f6ad62ef_24 e
example : tests check_74a9f6ad62ef_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三十一条（节选）　未编制控制性详细规划的地块，城乡规划主管部门不得出具规划条件；
直接禁止行为
-/
def check_74a9f6ad62ef_31 : Rule := ⟨.direct, "未编制控制性详细规划的地块，城乡规划主管部门", "", "出具规划条件"⟩
theorem rule_74a9f6ad62ef_31 (e : Evidence) :
    review check_74a9f6ad62ef_31 e = .conflict ↔ conflictFacts check_74a9f6ad62ef_31 e :=
  conflict_iff check_74a9f6ad62ef_31 e
example : tests check_74a9f6ad62ef_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十四条（节选）　禁止将供热、工业生产用水、再生水、污水、排水等管道系统与城市供水管网连接。
直接禁止行为
-/
def check_5631913bfe46_34 : Rule := ⟨.direct, "", "", "将供热、工业生产用水、再生水、污水、排水等管道系统与城市供水管网连接"⟩
theorem rule_5631913bfe46_34 (e : Evidence) :
    review check_5631913bfe46_34 e = .conflict ↔ conflictFacts check_5631913bfe46_34 e :=
  conflict_iff check_5631913bfe46_34 e
example : tests check_5631913bfe46_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十四条（节选）　用户不得转供、转售城市供水。
直接禁止行为
-/
def check_5631913bfe46_44 : Rule := ⟨.direct, "用户", "", "转供、转售城市供水"⟩
theorem rule_5631913bfe46_44 (e : Evidence) :
    review check_5631913bfe46_44 e = .conflict ↔ conflictFacts check_5631913bfe46_44 e :=
  conflict_iff check_5631913bfe46_44 e
example : tests check_5631913bfe46_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十六条（节选）　其产生的残渣、废物不得排入下水管道。
直接禁止行为
-/
def check_bc0254bd9d34_16 : Rule := ⟨.direct, "其产生的残渣、废物", "", "排入下水管道"⟩
theorem rule_bc0254bd9d34_16 (e : Evidence) :
    review check_bc0254bd9d34_16 e = .conflict ↔ conflictFacts check_bc0254bd9d34_16 e :=
  conflict_iff check_bc0254bd9d34_16 e
example : tests check_bc0254bd9d34_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十七条（节选）　在新建住宅楼内禁止设置锅炉房、水泵房、换热站和机房、变压器房等。
直接禁止行为
-/
def check_bc0254bd9d34_17 : Rule := ⟨.direct, "在新建住宅楼内", "", "设置锅炉房、水泵房、换热站和机房、变压器房等"⟩
theorem rule_bc0254bd9d34_17 (e : Evidence) :
    review check_bc0254bd9d34_17 e = .conflict ↔ conflictFacts check_bc0254bd9d34_17 e :=
  conflict_iff check_bc0254bd9d34_17 e
example : tests check_bc0254bd9d34_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十二条（节选）　禁止在室外使用高噪声的方法从事商业经营活动。
直接禁止行为
-/
def check_bc0254bd9d34_22 : Rule := ⟨.direct, "", "", "在室外使用高噪声的方法从事商业经营活动"⟩
theorem rule_bc0254bd9d34_22 (e : Evidence) :
    review check_bc0254bd9d34_22 e = .conflict ↔ conflictFacts check_bc0254bd9d34_22 e :=
  conflict_iff check_bc0254bd9d34_22 e
example : tests check_bc0254bd9d34_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十三条（节选）　禁止在居民居住区开办污染环境的废品收购站及从事污染环境的废品贮存、处置活动。
直接禁止行为
-/
def check_bc0254bd9d34_23 : Rule := ⟨.direct, "", "", "在居民居住区开办污染环境的废品收购站及从事污染环境的废品贮存、处置活动"⟩
theorem rule_bc0254bd9d34_23 (e : Evidence) :
    review check_bc0254bd9d34_23 e = .conflict ↔ conflictFacts check_bc0254bd9d34_23 e :=
  conflict_iff check_bc0254bd9d34_23 e
example : tests check_bc0254bd9d34_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十九条（节选）　禁止在居民居住区内倾倒液化石油气残液或者废机油、废油脂。
直接禁止行为
-/
def check_bc0254bd9d34_29 : Rule := ⟨.direct, "", "", "在居民居住区内倾倒液化石油气残液或者废机油、废油脂"⟩
theorem rule_bc0254bd9d34_29 (e : Evidence) :
    review check_bc0254bd9d34_29 e = .conflict ↔ conflictFacts check_bc0254bd9d34_29 e :=
  conflict_iff check_bc0254bd9d34_29 e
example : tests check_bc0254bd9d34_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十七条（节选）　因季节原因不能与主体工程同步竣工的，竣工时间不得晚于主体工程竣工后的下一个绿化季节。
直接禁止行为
-/
def check_89070957948b_27 : Rule := ⟨.direct, "因季节原因不能与主体工程同步竣工的，竣工时间", "", "晚于主体工程竣工后的下一个绿化季节"⟩
theorem rule_89070957948b_27 (e : Evidence) :
    review check_89070957948b_27 e = .conflict ↔ conflictFacts check_89070957948b_27 e :=
  conflict_iff check_89070957948b_27 e
example : tests check_89070957948b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第十二条（节选）　配餐单位对其配送食品的安全负责，不得转包或者分包学校配餐业务。
直接禁止行为
-/
def check_1d5d10721ebf_12 : Rule := ⟨.direct, "配餐单位对其配送食品的安全负责，", "", "转包或者分包学校配餐业务"⟩
theorem rule_1d5d10721ebf_12 (e : Evidence) :
    review check_1d5d10721ebf_12 e = .conflict ↔ conflictFacts check_1d5d10721ebf_12 e :=
  conflict_iff check_1d5d10721ebf_12 e
example : tests check_1d5d10721ebf_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十五条（节选）　禁止在本市（不含县、县级市）城区内的建筑工地现场搅拌混凝土。
直接禁止行为
-/
def check_8b7cb6ae18ec_25 : Rule := ⟨.direct, "", "", "在本市（不含县、县级市）城区内的建筑工地现场搅拌混凝土"⟩
theorem rule_8b7cb6ae18ec_25 (e : Evidence) :
    review check_8b7cb6ae18ec_25 e = .conflict ↔ conflictFacts check_8b7cb6ae18ec_25 e :=
  conflict_iff check_8b7cb6ae18ec_25 e
example : tests check_8b7cb6ae18ec_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第十五条（节选）　住宅房屋装饰装修不得变动房屋的建筑主体或者承重结构。
直接禁止行为
-/
def check_5c720787244a_15 : Rule := ⟨.direct, "住宅房屋装饰装修", "", "变动房屋的建筑主体或者承重结构"⟩
theorem rule_5c720787244a_15 (e : Evidence) :
    review check_5c720787244a_15 e = .conflict ↔ conflictFacts check_5c720787244a_15 e :=
  conflict_iff check_5c720787244a_15 e
example : tests check_5c720787244a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第二十四条（节选）　同一项技术合同不得重复认定登记。
直接禁止行为
-/
def check_4bb0702fabce_24 : Rule := ⟨.direct, "同一项技术合同", "", "重复认定登记"⟩
theorem rule_4bb0702fabce_24 (e : Evidence) :
    review check_4bb0702fabce_24 e = .conflict ↔ conflictFacts check_4bb0702fabce_24 e :=
  conflict_iff check_4bb0702fabce_24 e
example : tests check_4bb0702fabce_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第八条（节选）　禁止销售未列入《道路机动车辆生产企业及产品公告》的摩托车。
直接禁止行为
-/
def check_f3464ab0702f_8 : Rule := ⟨.direct, "", "", "销售未列入《道路机动车辆生产企业及产品公告》的摩托车"⟩
theorem rule_f3464ab0702f_8 (e : Evidence) :
    review check_f3464ab0702f_8 e = .conflict ↔ conflictFacts check_f3464ab0702f_8 e :=
  conflict_iff check_f3464ab0702f_8 e
example : tests check_f3464ab0702f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第二十二条（节选）　已建成的公共停车场、配建的专用停车场，任何单位和个人不得擅自改变用途。
擅自行为限制
-/
def check_5bb1250bb6e6_22 : Rule := ⟨.unilateral, "已建成的公共停车场、配建的专用停车场，任何单位和个人", "擅自", "改变用途"⟩
theorem rule_5bb1250bb6e6_22 (e : Evidence) :
    review check_5bb1250bb6e6_22 e = .conflict ↔ conflictFacts check_5bb1250bb6e6_22 e :=
  conflict_iff check_5bb1250bb6e6_22 e
example : tests check_5bb1250bb6e6_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十五条（节选）　禁止在城镇街道烧纸、焚烧遗物或者抛撒纸钱。
直接禁止行为
-/
def check_1b7ca53c8619_15 : Rule := ⟨.direct, "", "", "在城镇街道烧纸、焚烧遗物或者抛撒纸钱"⟩
theorem rule_1b7ca53c8619_15 (e : Evidence) :
    review check_1b7ca53c8619_15 e = .conflict ↔ conflictFacts check_1b7ca53c8619_15 e :=
  conflict_iff check_1b7ca53c8619_15 e
example : tests check_1b7ca53c8619_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十六条（节选）　禁止在城镇街道或者其他公共场所停放遗体、搭设灵棚。
直接禁止行为
-/
def check_1b7ca53c8619_16 : Rule := ⟨.direct, "", "", "在城镇街道或者其他公共场所停放遗体、搭设灵棚"⟩
theorem rule_1b7ca53c8619_16 (e : Evidence) :
    review check_1b7ca53c8619_16 e = .conflict ↔ conflictFacts check_1b7ca53c8619_16 e :=
  conflict_iff check_1b7ca53c8619_16 e
example : tests check_1b7ca53c8619_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十五条（节选）　不得在公墓、公益性墓地以外修墓立碑。
直接禁止行为
-/
def check_1b7ca53c8619_25 : Rule := ⟨.direct, "", "", "在公墓、公益性墓地以外修墓立碑"⟩
theorem rule_1b7ca53c8619_25 (e : Evidence) :
    review check_1b7ca53c8619_25 e = .conflict ↔ conflictFacts check_1b7ca53c8619_25 e :=
  conflict_iff check_1b7ca53c8619_25 e
example : tests check_1b7ca53c8619_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十条（节选）　行政机关不得以行政区划调整、机构或者职能调整、政府换届以及相关责任人更替为由不履行或者不适当履行约定义务。
直接禁止行为
-/
def check_afde33c0db01_40 : Rule := ⟨.direct, "行政机关", "", "以行政区划调整、机构或者职能调整、政府换届以及相关责任人更替为由不履行或者不适当履行约定义务"⟩
theorem rule_afde33c0db01_40 (e : Evidence) :
    review check_afde33c0db01_40 e = .conflict ↔ conflictFacts check_afde33c0db01_40 e :=
  conflict_iff check_afde33c0db01_40 e
example : tests check_afde33c0db01_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十一条（节选）　国家机关和事业单位不得违反法律、法规规定和合同约定迟延向民营企业支付货物、服务、工程等账款。
直接禁止行为
-/
def check_afde33c0db01_41 : Rule := ⟨.direct, "国家机关和事业单位", "", "违反法律、法规规定和合同约定迟延向民营企业支付货物、服务、工程等账款"⟩
theorem rule_afde33c0db01_41 (e : Evidence) :
    review check_afde33c0db01_41 e = .conflict ↔ conflictFacts check_afde33c0db01_41 e :=
  conflict_iff check_afde33c0db01_41 e
example : tests check_afde33c0db01_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第二十条（节选）　其他单位或者个人不得向社会发布水生态监测信息和评价报告。
直接禁止行为
-/
def check_06f057ae29d9_20 : Rule := ⟨.direct, "其他单位或者个人", "", "向社会发布水生态监测信息和评价报告"⟩
theorem rule_06f057ae29d9_20 (e : Evidence) :
    review check_06f057ae29d9_20 e = .conflict ↔ conflictFacts check_06f057ae29d9_20 e :=
  conflict_iff check_06f057ae29d9_20 e
example : tests check_06f057ae29d9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十四条（节选）　禁止随意倾倒、抛撒、堆放或者焚烧生活垃圾。
直接禁止行为
-/
def check_1f3345a79058_14 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放或者焚烧生活垃圾"⟩
theorem rule_1f3345a79058_14 (e : Evidence) :
    review check_1f3345a79058_14 e = .conflict ↔ conflictFacts check_1f3345a79058_14 e :=
  conflict_iff check_1f3345a79058_14 e
example : tests check_1f3345a79058_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第二十五条（节选）　在水库灌溉洞出口和溢洪道出口至下游1000米范围内，不得进行养殖、捕鱼、游泳、划船等活动。
直接禁止行为
-/
def check_11efe21df3fe_25 : Rule := ⟨.direct, "在水库灌溉洞出口和溢洪道出口至下游1000米范围内，", "", "进行养殖、捕鱼、游泳、划船等活动"⟩
theorem rule_11efe21df3fe_25 (e : Evidence) :
    review check_11efe21df3fe_25 e = .conflict ↔ conflictFacts check_11efe21df3fe_25 e :=
  conflict_iff check_11efe21df3fe_25 e
example : tests check_11efe21df3fe_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第二十七条（节选）　共享信息不得侵犯社会信用主体商业秘密、个人隐私。
直接禁止行为
-/
def check_94544702489d_27 : Rule := ⟨.direct, "共享信息", "", "侵犯社会信用主体商业秘密、个人隐私"⟩
theorem rule_94544702489d_27 (e : Evidence) :
    review check_94544702489d_27 e = .conflict ↔ conflictFacts check_94544702489d_27 e :=
  conflict_iff check_94544702489d_27 e
example : tests check_94544702489d_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第九条（节选）　市人大专门委员会、常务委员会法制工作机构一般不得就相同事项重复举行听证会。
直接禁止行为
-/
def check_38db80434386_9 : Rule := ⟨.direct, "市人大专门委员会、常务委员会法制工作机构一般", "", "就相同事项重复举行听证会"⟩
theorem rule_38db80434386_9 (e : Evidence) :
    review check_38db80434386_9 e = .conflict ↔ conflictFacts check_38db80434386_9 e :=
  conflict_iff check_38db80434386_9 e
example : tests check_38db80434386_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十八条（节选）　听证陈述人发言不得进行人身攻击或者诽谤。
直接禁止行为
-/
def check_38db80434386_28 : Rule := ⟨.direct, "听证陈述人发言", "", "进行人身攻击或者诽谤"⟩
theorem rule_38db80434386_28 (e : Evidence) :
    review check_38db80434386_28 e = .conflict ↔ conflictFacts check_38db80434386_28 e :=
  conflict_iff check_38db80434386_28 e
example : tests check_38db80434386_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十七条（节选）　听证费用由听证会举办单位负担，不得以任何名义向听证陈述人收取。
直接禁止行为
-/
def check_38db80434386_47 : Rule := ⟨.direct, "听证费用由听证会举办单位负担，", "", "以任何名义向听证陈述人收取"⟩
theorem rule_38db80434386_47 (e : Evidence) :
    review check_38db80434386_47 e = .conflict ↔ conflictFacts check_38db80434386_47 e :=
  conflict_iff check_38db80434386_47 e
example : tests check_38db80434386_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十六条（节选）　在遗址建设控制地带内，不得进行对遗址构成危害和破坏遗址历史风貌的建设项目。
直接禁止行为
-/
def check_0413cc6581f6_16 : Rule := ⟨.direct, "在遗址建设控制地带内，", "", "进行对遗址构成危害和破坏遗址历史风貌的建设项目"⟩
theorem rule_0413cc6581f6_16 (e : Evidence) :
    review check_0413cc6581f6_16 e = .conflict ↔ conflictFacts check_0413cc6581f6_16 e :=
  conflict_iff check_0413cc6581f6_16 e
example : tests check_0413cc6581f6_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十七条（节选）　在遗址保护区划内，不得建设污染遗址及其环境的设施；
直接禁止行为
-/
def check_0413cc6581f6_17 : Rule := ⟨.direct, "在遗址保护区划内，", "", "建设污染遗址及其环境的设施"⟩
theorem rule_0413cc6581f6_17 (e : Evidence) :
    review check_0413cc6581f6_17 e = .conflict ↔ conflictFacts check_0413cc6581f6_17 e :=
  conflict_iff check_0413cc6581f6_17 e
example : tests check_0413cc6581f6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十九条（节选）　禁止任何组织或者个人私自发掘遗址。
直接禁止行为
-/
def check_0413cc6581f6_19 : Rule := ⟨.direct, "", "", "任何组织或者个人私自发掘遗址"⟩
theorem rule_0413cc6581f6_19 (e : Evidence) :
    review check_0413cc6581f6_19 e = .conflict ↔ conflictFacts check_0413cc6581f6_19 e :=
  conflict_iff check_0413cc6581f6_19 e
example : tests check_0413cc6581f6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十七条（节选）　禁止非院前医疗急救救护车喷涂院前医疗急救救护车专用的标志图案或者与其相似的标志图案。
直接禁止行为
-/
def check_f83d7fcb1036_17 : Rule := ⟨.direct, "", "", "非院前医疗急救救护车喷涂院前医疗急救救护车专用的标志图案或者与其相似的标志图案"⟩
theorem rule_f83d7fcb1036_17 (e : Evidence) :
    review check_f83d7fcb1036_17 e = .conflict ↔ conflictFacts check_f83d7fcb1036_17 e :=
  conflict_iff check_f83d7fcb1036_17 e
example : tests check_f83d7fcb1036_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
