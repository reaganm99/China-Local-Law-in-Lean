import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十五条（节选）　度假区内不得兴办污染环境、破坏生态资源、不符合国家产业政策的项目。
直接禁止行为
-/
def check_12f93dcd5b03_15 : Rule := ⟨.direct, "度假区内", "", "兴办污染环境、破坏生态资源、不符合国家产业政策的项目"⟩
theorem rule_12f93dcd5b03_15 (e : Evidence) :
    review check_12f93dcd5b03_15 e = .conflict ↔ conflictFacts check_12f93dcd5b03_15 e :=
  conflict_iff check_12f93dcd5b03_15 e
example : tests check_12f93dcd5b03_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十五条（节选）　禁止在高新区内新设污染环境的企业和项目。
直接禁止行为
-/
def check_97021d2cfcef_25 : Rule := ⟨.direct, "", "", "在高新区内新设污染环境的企业和项目"⟩
theorem rule_97021d2cfcef_25 (e : Evidence) :
    review check_97021d2cfcef_25 e = .conflict ↔ conflictFacts check_97021d2cfcef_25 e :=
  conflict_iff check_97021d2cfcef_25 e
example : tests check_97021d2cfcef_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第八条（节选）　尊重员工的非职务发明，不得压制员工的非职务发明创造申请专利。
直接禁止行为
-/
def check_459260f1d5f9_8 : Rule := ⟨.direct, "尊重员工的非职务发明，", "", "压制员工的非职务发明创造申请专利"⟩
theorem rule_459260f1d5f9_8 (e : Evidence) :
    review check_459260f1d5f9_8 e = .conflict ↔ conflictFacts check_459260f1d5f9_8 e :=
  conflict_iff check_459260f1d5f9_8 e
example : tests check_459260f1d5f9_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第十条（节选）　任何人未经单位许可不得将与职务发明创造有关的、不对外公开的技术资料泄露或者出卖给其他单位或者个人。
须事先办理手续
-/
def check_459260f1d5f9_10 : Rule := ⟨.prior .procedure, "任何人未经单位许可", "未经单位许可", "将与职务发明创造有关的、不对外公开的技术资料泄露或者出卖给其他单位或者个人"⟩
theorem rule_459260f1d5f9_10 (e : Evidence) :
    review check_459260f1d5f9_10 e = .conflict ↔ conflictFacts check_459260f1d5f9_10 e :=
  conflict_iff check_459260f1d5f9_10 e
example : tests check_459260f1d5f9_10 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第四十六条（节选）　建设单位不得擅自占用、处分物业共用部位、共用设施设备。
擅自行为限制
-/
def check_b4d71d310d83_46 : Rule := ⟨.unilateral, "建设单位", "擅自", "占用、处分物业共用部位、共用设施设备"⟩
theorem rule_b4d71d310d83_46 (e : Evidence) :
    review check_b4d71d310d83_46 e = .conflict ↔ conflictFacts check_b4d71d310d83_46 e :=
  conflict_iff check_b4d71d310d83_46 e
example : tests check_b4d71d310d83_46 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十条（节选）　专项维修资金用于物业保修期届满后物业共用部位、共用设施设备的维修、更新和改造，不得挪作他用。
直接禁止行为
-/
def check_b4d71d310d83_70 : Rule := ⟨.direct, "专项维修资金用于物业保修期届满后物业共用部位、共用设施设备的维修、更新和改造，", "", "挪作他用"⟩
theorem rule_b4d71d310d83_70 (e : Evidence) :
    review check_b4d71d310d83_70 e = .conflict ↔ conflictFacts check_b4d71d310d83_70 e :=
  conflict_iff check_b4d71d310d83_70 e
example : tests check_b4d71d310d83_70 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第十七条（节选）　禁止在余姚江最高水位线以下的滩地和岸坡堆放、存贮可能造成水体污染的固体废弃物和其他污染物。
直接禁止行为
-/
def check_9ffaadf3ac04_17 : Rule := ⟨.direct, "", "", "在余姚江最高水位线以下的滩地和岸坡堆放、存贮可能造成水体污染的固体废弃物和其他污染物"⟩
theorem rule_9ffaadf3ac04_17 (e : Evidence) :
    review check_9ffaadf3ac04_17 e = .conflict ↔ conflictFacts check_9ffaadf3ac04_17 e :=
  conflict_iff check_9ffaadf3ac04_17 e
example : tests check_9ffaadf3ac04_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十条（节选）　在余姚江饮用水水源保护区范围内禁止使用农药、化肥、含磷洗涤剂。
直接禁止行为
-/
def check_9ffaadf3ac04_20 : Rule := ⟨.direct, "在余姚江饮用水水源保护区范围内", "", "使用农药、化肥、含磷洗涤剂"⟩
theorem rule_9ffaadf3ac04_20 (e : Evidence) :
    review check_9ffaadf3ac04_20 e = .conflict ↔ conflictFacts check_9ffaadf3ac04_20 e :=
  conflict_iff check_9ffaadf3ac04_20 e
example : tests check_9ffaadf3ac04_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十条（节选）　禁止擅自将自建供水设施管网系统与公共供水管网系统连接；
擅自行为限制
-/
def check_6a34b440c0dd_30 : Rule := ⟨.unilateral, "", "擅自", "将自建供水设施管网系统与公共供水管网系统连接"⟩
theorem rule_6a34b440c0dd_30 (e : Evidence) :
    review check_6a34b440c0dd_30 e = .conflict ↔ conflictFacts check_6a34b440c0dd_30 e :=
  conflict_iff check_6a34b440c0dd_30 e
example : tests check_6a34b440c0dd_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十四条（节选）　线路经营权取得后，经营者不得擅自以转让、出租、承包、入股、质押、带车挂靠等方式予以处分。
擅自行为限制
-/
def check_0c395085d9ab_14 : Rule := ⟨.unilateral, "线路经营权取得后，经营者", "擅自", "以转让、出租、承包、入股、质押、带车挂靠等方式予以处分"⟩
theorem rule_0c395085d9ab_14 (e : Evidence) :
    review check_0c395085d9ab_14 e = .conflict ↔ conflictFacts check_0c395085d9ab_14 e :=
  conflict_iff check_0c395085d9ab_14 e
example : tests check_0c395085d9ab_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第三十二条（节选）　商住综合楼和居民住宅楼的商铺内禁止设立犬只养殖、寄养、交易经营场所。
直接禁止行为
-/
def check_7b35da58f37a_32 : Rule := ⟨.direct, "商住综合楼和居民住宅楼的商铺内", "", "设立犬只养殖、寄养、交易经营场所"⟩
theorem rule_7b35da58f37a_32 (e : Evidence) :
    review check_7b35da58f37a_32 e = .conflict ↔ conflictFacts check_7b35da58f37a_32 e :=
  conflict_iff check_7b35da58f37a_32 e
example : tests check_7b35da58f37a_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第三十七条（节选）　支持和鼓励合法登记的养犬协会、动物保护组织等社会团体和动物诊疗机构依法参与犬只收容、领养等救助活动，但不得利用被救助的犬只从事经营活动。
直接禁止行为
-/
def check_7b35da58f37a_37 : Rule := ⟨.direct, "支持和鼓励合法登记的养犬协会、动物保护组织等社会团体和动物诊疗机构依法参与犬只收容、领养等救助活动，但", "", "利用被救助的犬只从事经营活动"⟩
theorem rule_7b35da58f37a_37 (e : Evidence) :
    review check_7b35da58f37a_37 e = .conflict ↔ conflictFacts check_7b35da58f37a_37 e :=
  conflict_iff check_7b35da58f37a_37 e
example : tests check_7b35da58f37a_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第十八条（节选）　禁止生产和销售不符合安全技术规范强制性标准、存在危害人身健康和生命财产安全隐患、假冒伪劣和国家明令淘汰的农业机械产品及其配件。
直接禁止行为
-/
def check_4c123555cc00_18 : Rule := ⟨.direct, "", "", "生产和销售不符合安全技术规范强制性标准、存在危害人身健康和生命财产安全隐患、假冒伪劣和国家明令淘汰的农业机械产品及其配件"⟩
theorem rule_4c123555cc00_18 (e : Evidence) :
    review check_4c123555cc00_18 e = .conflict ↔ conflictFacts check_4c123555cc00_18 e :=
  conflict_iff check_4c123555cc00_18 e
example : tests check_4c123555cc00_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第二十六条（节选）　禁止驾驶拼装的或者已达到国家报废条件的拖拉机、联合收割机。
直接禁止行为
-/
def check_4c123555cc00_26 : Rule := ⟨.direct, "", "", "驾驶拼装的或者已达到国家报废条件的拖拉机、联合收割机"⟩
theorem rule_4c123555cc00_26 (e : Evidence) :
    review check_4c123555cc00_26 e = .conflict ↔ conflictFacts check_4c123555cc00_26 e :=
  conflict_iff check_4c123555cc00_26 e
example : tests check_4c123555cc00_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十六条（节选）　禁止毁林开垦。
直接禁止行为
-/
def check_c6b6ef9adba5_16 : Rule := ⟨.direct, "", "", "毁林开垦"⟩
theorem rule_c6b6ef9adba5_16 (e : Evidence) :
    review check_c6b6ef9adba5_16 e = .conflict ↔ conflictFacts check_c6b6ef9adba5_16 e :=
  conflict_iff check_c6b6ef9adba5_16 e
example : tests check_c6b6ef9adba5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十三条（节选）　禁止攀折树枝、滥挖树桩、在林木周围焚烧物品、倾倒垃圾和污水污物等损坏林木的行为。
直接禁止行为
-/
def check_c6b6ef9adba5_23 : Rule := ⟨.direct, "", "", "攀折树枝、滥挖树桩、在林木周围焚烧物品、倾倒垃圾和污水污物等损坏林木的行为"⟩
theorem rule_c6b6ef9adba5_23 (e : Evidence) :
    review check_c6b6ef9adba5_23 e = .conflict ↔ conflictFacts check_c6b6ef9adba5_23 e :=
  conflict_iff check_c6b6ef9adba5_23 e
example : tests check_c6b6ef9adba5_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十五条（节选）　在已有的公路绿化带的上下不得架设、铺设可能破坏绿化的电力线路、通信线路和其他各类管线；
直接禁止行为
-/
def check_c6b6ef9adba5_25 : Rule := ⟨.direct, "在已有的公路绿化带的上下", "", "架设、铺设可能破坏绿化的电力线路、通信线路和其他各类管线"⟩
theorem rule_c6b6ef9adba5_25 (e : Evidence) :
    review check_c6b6ef9adba5_25 e = .conflict ↔ conflictFacts check_c6b6ef9adba5_25 e :=
  conflict_iff check_c6b6ef9adba5_25 e
example : tests check_c6b6ef9adba5_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十六条（节选）　高火险天气，禁止携带火种上山。
直接禁止行为
-/
def check_c6b6ef9adba5_26 : Rule := ⟨.direct, "高火险天气，", "", "携带火种上山"⟩
theorem rule_c6b6ef9adba5_26 (e : Evidence) :
    review check_c6b6ef9adba5_26 e = .conflict ↔ conflictFacts check_c6b6ef9adba5_26 e :=
  conflict_iff check_c6b6ef9adba5_26 e
example : tests check_c6b6ef9adba5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第二十七条（节选）　禁止生态保护红线内的生态空间违法转为城镇空间和农业空间。
直接禁止行为
-/
def check_b3a1bd18e58b_27 : Rule := ⟨.direct, "", "", "生态保护红线内的生态空间违法转为城镇空间和农业空间"⟩
theorem rule_b3a1bd18e58b_27 (e : Evidence) :
    review check_b3a1bd18e58b_27 e = .conflict ↔ conflictFacts check_b3a1bd18e58b_27 e :=
  conflict_iff check_b3a1bd18e58b_27 e
example : tests check_b3a1bd18e58b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二十一条（节选）　房屋装修不得产生妨碍他人正常生活、学习和工作的噪声、粉尘、臭气等环境污染。
直接禁止行为
-/
def check_2106932b6914_21 : Rule := ⟨.direct, "房屋装修", "", "产生妨碍他人正常生活、学习和工作的噪声、粉尘、臭气等环境污染"⟩
theorem rule_2106932b6914_21 (e : Evidence) :
    review check_2106932b6914_21 e = .conflict ↔ conflictFacts check_2106932b6914_21 e :=
  conflict_iff check_2106932b6914_21 e
example : tests check_2106932b6914_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第二十四条（节选）　再生水不得用于饮用、游泳、洗浴、生活洗涤、食品生产等不适宜的情形。
直接禁止行为
-/
def check_6ce645655e0c_24 : Rule := ⟨.direct, "再生水", "", "用于饮用、游泳、洗浴、生活洗涤、食品生产等不适宜的情形"⟩
theorem rule_6ce645655e0c_24 (e : Evidence) :
    review check_6ce645655e0c_24 e = .conflict ↔ conflictFacts check_6ce645655e0c_24 e :=
  conflict_iff check_6ce645655e0c_24 e
example : tests check_6ce645655e0c_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十二条（节选）　禁止违反规定拆除、迁移具有保护价值的老建筑、古民居或者更改、弃用具有重要历史文化价值和体现中华历史文脉的地名。
直接禁止行为
-/
def check_f29068d5e79f_22 : Rule := ⟨.direct, "", "", "违反规定拆除、迁移具有保护价值的老建筑、古民居或者更改、弃用具有重要历史文化价值和体现中华历史文脉的地名"⟩
theorem rule_f29068d5e79f_22 (e : Evidence) :
    review check_f29068d5e79f_22 e = .conflict ↔ conflictFacts check_f29068d5e79f_22 e :=
  conflict_iff check_f29068d5e79f_22 e
example : tests check_f29068d5e79f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十五条（节选）　禁止违背原住居民意愿腾空进行开发利用。
直接禁止行为
-/
def check_f29068d5e79f_35 : Rule := ⟨.direct, "", "", "违背原住居民意愿腾空进行开发利用"⟩
theorem rule_f29068d5e79f_35 (e : Evidence) :
    review check_f29068d5e79f_35 e = .conflict ↔ conflictFacts check_f29068d5e79f_35 e :=
  conflict_iff check_f29068d5e79f_35 e
example : tests check_f29068d5e79f_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第十一条（节选）　本市严格控制污染大气的产业发展，禁止新建、改建、扩建严重污染大气的项目。
直接禁止行为
-/
def check_32273f68a95a_11 : Rule := ⟨.direct, "本市严格控制污染大气的产业发展，", "", "新建、改建、扩建严重污染大气的项目"⟩
theorem rule_32273f68a95a_11 (e : Evidence) :
    review check_32273f68a95a_11 e = .conflict ↔ conflictFacts check_32273f68a95a_11 e :=
  conflict_iff check_32273f68a95a_11 e
example : tests check_32273f68a95a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第五十一条（节选）　禁止露天焚烧秸秆、落叶、木柴、树木等产生烟尘污染的物质。
直接禁止行为
-/
def check_32273f68a95a_51 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、落叶、木柴、树木等产生烟尘污染的物质"⟩
theorem rule_32273f68a95a_51 (e : Evidence) :
    review check_32273f68a95a_51 e = .conflict ↔ conflictFacts check_32273f68a95a_51 e :=
  conflict_iff check_32273f68a95a_51 e
example : tests check_32273f68a95a_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第十六条（节选）　学前教育机构招生不得进行任何形式的考试或者测查。
直接禁止行为
-/
def check_7fec29b3729d_16 : Rule := ⟨.direct, "学前教育机构招生", "", "进行任何形式的考试或者测查"⟩
theorem rule_7fec29b3729d_16 (e : Evidence) :
    review check_7fec29b3729d_16 e = .conflict ↔ conflictFacts check_7fec29b3729d_16 e :=
  conflict_iff check_7fec29b3729d_16 e
example : tests check_7fec29b3729d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第二十九条（节选）　学校周边不得新建可能对环境造成重大影响的项目。
直接禁止行为
-/
def check_d0bbd11e06a9_29 : Rule := ⟨.direct, "学校周边", "", "新建可能对环境造成重大影响的项目"⟩
theorem rule_d0bbd11e06a9_29 (e : Evidence) :
    review check_d0bbd11e06a9_29 e = .conflict ↔ conflictFacts check_d0bbd11e06a9_29 e :=
  conflict_iff check_d0bbd11e06a9_29 e
example : tests check_d0bbd11e06a9_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十三条（节选）　任何组织和个人未经宗教活动场所管理组织同意，不得在该场所内设立商业服务网点、兜售商品和举办陈列展览等活动。
须事先取得同意
-/
def check_674c77bc9eb8_23 : Rule := ⟨.prior .consent, "任何组织和个人未经宗教活动场所管理组织同意，", "未经宗教活动场所管理组织同意", "在该场所内设立商业服务网点、兜售商品和举办陈列展览等活动"⟩
theorem rule_674c77bc9eb8_23 (e : Evidence) :
    review check_674c77bc9eb8_23 e = .conflict ↔ conflictFacts check_674c77bc9eb8_23 e :=
  conflict_iff check_674c77bc9eb8_23 e
example : tests check_674c77bc9eb8_23 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十九条（节选）　主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，不得堆放或者吊挂有碍市容、危及安全的物品。
直接禁止行为
-/
def check_df9634484fae_19 : Rule := ⟨.direct, "主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，", "", "堆放或者吊挂有碍市容、危及安全的物品"⟩
theorem rule_df9634484fae_19 (e : Evidence) :
    review check_df9634484fae_19 e = .conflict ↔ conflictFacts check_df9634484fae_19 e :=
  conflict_iff check_df9634484fae_19 e
example : tests check_df9634484fae_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十条（节选）　城市建成区内禁止饲养家禽、家畜、食用鸽。
直接禁止行为
-/
def check_df9634484fae_40 : Rule := ⟨.direct, "城市建成区内", "", "饲养家禽、家畜、食用鸽"⟩
theorem rule_df9634484fae_40 (e : Evidence) :
    review check_df9634484fae_40 e = .conflict ↔ conflictFacts check_df9634484fae_40 e :=
  conflict_iff check_df9634484fae_40 e
example : tests check_df9634484fae_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_47fe2886eb36_10 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_47fe2886eb36_10 (e : Evidence) :
    review check_47fe2886eb36_10 e = .conflict ↔ conflictFacts check_47fe2886eb36_10 e :=
  conflict_iff check_47fe2886eb36_10 e
example : tests check_47fe2886eb36_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十条（节选）　禁止在慈城古县城保护范围内覆盖、改道、堵截现有水系、缩小过水断面和开采地下水。
直接禁止行为
-/
def check_8d7238f19493_20 : Rule := ⟨.direct, "", "", "在慈城古县城保护范围内覆盖、改道、堵截现有水系、缩小过水断面和开采地下水"⟩
theorem rule_8d7238f19493_20 (e : Evidence) :
    review check_8d7238f19493_20 e = .conflict ↔ conflictFacts check_8d7238f19493_20 e :=
  conflict_iff check_8d7238f19493_20 e
example : tests check_8d7238f19493_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十二条（节选）　禁止乱倒粪便、污水。
直接禁止行为
-/
def check_8d7238f19493_22 : Rule := ⟨.direct, "", "", "乱倒粪便、污水"⟩
theorem rule_8d7238f19493_22 (e : Evidence) :
    review check_8d7238f19493_22 e = .conflict ↔ conflictFacts check_8d7238f19493_22 e :=
  conflict_iff check_8d7238f19493_22 e
example : tests check_8d7238f19493_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十三条（节选）　不得依附市容环境卫生设施搭建构筑物。
直接禁止行为
-/
def check_8d7238f19493_23 : Rule := ⟨.direct, "", "", "依附市容环境卫生设施搭建构筑物"⟩
theorem rule_8d7238f19493_23 (e : Evidence) :
    review check_8d7238f19493_23 e = .conflict ↔ conflictFacts check_8d7238f19493_23 e :=
  conflict_iff check_8d7238f19493_23 e
example : tests check_8d7238f19493_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第十条（节选）　在文物保护点的建设控制地带内，不得建设破坏文物保护点历史风貌的设施。
直接禁止行为
-/
def check_d78dbc6c625a_10 : Rule := ⟨.direct, "在文物保护点的建设控制地带内，", "", "建设破坏文物保护点历史风貌的设施"⟩
theorem rule_d78dbc6c625a_10 (e : Evidence) :
    review check_d78dbc6c625a_10 e = .conflict ↔ conflictFacts check_d78dbc6c625a_10 e :=
  conflict_iff check_d78dbc6c625a_10 e
example : tests check_d78dbc6c625a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第二十四条（节选）　单位和个人不得擅自移动或损坏无居民海岛名称标志。
擅自行为限制
-/
def check_f9bcf2b6665a_24 : Rule := ⟨.unilateral, "单位和个人", "擅自", "移动或损坏无居民海岛名称标志"⟩
theorem rule_f9bcf2b6665a_24 (e : Evidence) :
    review check_f9bcf2b6665a_24 e = .conflict ↔ conflictFacts check_f9bcf2b6665a_24 e :=
  conflict_iff check_f9bcf2b6665a_24 e
example : tests check_f9bcf2b6665a_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二十三条（节选）　不得损害国家利益、集体利益或者其他公民的合法权益。
直接禁止行为
-/
def check_3cae32e0732e_23 : Rule := ⟨.direct, "", "", "损害国家利益、集体利益或者其他公民的合法权益"⟩
theorem rule_3cae32e0732e_23 (e : Evidence) :
    review check_3cae32e0732e_23 e = .conflict ↔ conflictFacts check_3cae32e0732e_23 e :=
  conflict_iff check_3cae32e0732e_23 e
example : tests check_3cae32e0732e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十二条（节选）　禁止生产、销售和使用棺木等土葬用品。
直接禁止行为
-/
def check_75aea8d96bfc_12 : Rule := ⟨.direct, "", "", "生产、销售和使用棺木等土葬用品"⟩
theorem rule_75aea8d96bfc_12 (e : Evidence) :
    review check_75aea8d96bfc_12 e = .conflict ↔ conflictFacts check_75aea8d96bfc_12 e :=
  conflict_iff check_75aea8d96bfc_12 e
example : tests check_75aea8d96bfc_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十八条（节选）　禁止超面积建造坟墓。
直接禁止行为
-/
def check_75aea8d96bfc_18 : Rule := ⟨.direct, "", "", "超面积建造坟墓"⟩
theorem rule_75aea8d96bfc_18 (e : Evidence) :
    review check_75aea8d96bfc_18 e = .conflict ↔ conflictFacts check_75aea8d96bfc_18 e :=
  conflict_iff check_75aea8d96bfc_18 e
example : tests check_75aea8d96bfc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十条（节选）　公益性墓地不得从事经营活动。
直接禁止行为
-/
def check_75aea8d96bfc_20 : Rule := ⟨.direct, "公益性墓地", "", "从事经营活动"⟩
theorem rule_75aea8d96bfc_20 (e : Evidence) :
    review check_75aea8d96bfc_20 e = .conflict ↔ conflictFacts check_75aea8d96bfc_20 e :=
  conflict_iff check_75aea8d96bfc_20 e
example : tests check_75aea8d96bfc_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十一条（节选）　禁止在公墓、公益性墓地规划区周围三百米范围内开辟采石、取土场地。
直接禁止行为
-/
def check_75aea8d96bfc_21 : Rule := ⟨.direct, "", "", "在公墓、公益性墓地规划区周围三百米范围内开辟采石、取土场地"⟩
theorem rule_75aea8d96bfc_21 (e : Evidence) :
    review check_75aea8d96bfc_21 e = .conflict ↔ conflictFacts check_75aea8d96bfc_21 e :=
  conflict_iff check_75aea8d96bfc_21 e
example : tests check_75aea8d96bfc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十三条（节选）　任何单位和个人蓄水、引水、排水不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_684860845023_13 : Rule := ⟨.direct, "任何单位和个人蓄水、引水、排水", "", "损害公共利益和他人的合法权益"⟩
theorem rule_684860845023_13 (e : Evidence) :
    review check_684860845023_13 e = .conflict ↔ conflictFacts check_684860845023_13 e :=
  conflict_iff check_684860845023_13 e
example : tests check_684860845023_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第十九条（节选）　河道水域内禁止使用禁用的渔具以及使用炸鱼、毒鱼、电鱼等破坏河道渔业资源和生态环境的方式进行捕捞。
直接禁止行为
-/
def check_4b613b7f200e_19 : Rule := ⟨.direct, "河道水域内", "", "使用禁用的渔具以及使用炸鱼、毒鱼、电鱼等破坏河道渔业资源和生态环境的方式进行捕捞"⟩
theorem rule_4b613b7f200e_19 (e : Evidence) :
    review check_4b613b7f200e_19 e = .conflict ↔ conflictFacts check_4b613b7f200e_19 e :=
  conflict_iff check_4b613b7f200e_19 e
example : tests check_4b613b7f200e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第八条（节选）　管道燃气设施已覆盖的区域，在住宅小区内不得新建气化站、瓶组站。
直接禁止行为
-/
def check_96e9ff15fea7_8 : Rule := ⟨.direct, "管道燃气设施已覆盖的区域，在住宅小区内", "", "新建气化站、瓶组站"⟩
theorem rule_96e9ff15fea7_8 (e : Evidence) :
    review check_96e9ff15fea7_8 e = .conflict ↔ conflictFacts check_96e9ff15fea7_8 e :=
  conflict_iff check_96e9ff15fea7_8 e
example : tests check_96e9ff15fea7_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十二条（节选）　禁止个人从事管道燃气经营。
直接禁止行为
-/
def check_96e9ff15fea7_12 : Rule := ⟨.direct, "", "", "个人从事管道燃气经营"⟩
theorem rule_96e9ff15fea7_12 (e : Evidence) :
    review check_96e9ff15fea7_12 e = .conflict ↔ conflictFacts check_96e9ff15fea7_12 e :=
  conflict_iff check_96e9ff15fea7_12 e
example : tests check_96e9ff15fea7_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十二条（节选）　禁止在储罐和槽车罐体的取样阀上充装燃气、通过槽车向气瓶充装燃气或者气瓶之间相互充装燃气。
直接禁止行为
-/
def check_96e9ff15fea7_22 : Rule := ⟨.direct, "", "", "在储罐和槽车罐体的取样阀上充装燃气、通过槽车向气瓶充装燃气或者气瓶之间相互充装燃气"⟩
theorem rule_96e9ff15fea7_22 (e : Evidence) :
    review check_96e9ff15fea7_22 e = .conflict ↔ conflictFacts check_96e9ff15fea7_22 e :=
  conflict_iff check_96e9ff15fea7_22 e
example : tests check_96e9ff15fea7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第二十六条（节选）　禁止利用虚假证明材料骗取医疗临床用血相关费用。
直接禁止行为
-/
def check_34e2718ac47e_26 : Rule := ⟨.direct, "", "", "利用虚假证明材料骗取医疗临床用血相关费用"⟩
theorem rule_34e2718ac47e_26 (e : Evidence) :
    review check_34e2718ac47e_26 e = .conflict ↔ conflictFacts check_34e2718ac47e_26 e :=
  conflict_iff check_34e2718ac47e_26 e
example : tests check_34e2718ac47e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二十四条（节选）　在本市道路上行驶的机动车不得排放明显可见的黑烟。
直接禁止行为
-/
def check_2acdb610d04e_24 : Rule := ⟨.direct, "在本市道路上行驶的机动车", "", "排放明显可见的黑烟"⟩
theorem rule_2acdb610d04e_24 (e : Evidence) :
    review check_2acdb610d04e_24 e = .conflict ↔ conflictFacts check_2acdb610d04e_24 e :=
  conflict_iff check_2acdb610d04e_24 e
example : tests check_2acdb610d04e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第十六条（节选）　政府投资建设的科普场馆和其他科普设施，任何单位和个人不得擅自拆除或者改变用途。
擅自行为限制
-/
def check_60c958db5407_16 : Rule := ⟨.unilateral, "政府投资建设的科普场馆和其他科普设施，任何单位和个人", "擅自", "拆除或者改变用途"⟩
theorem rule_60c958db5407_16 (e : Evidence) :
    review check_60c958db5407_16 e = .conflict ↔ conflictFacts check_60c958db5407_16 e :=
  conflict_iff check_60c958db5407_16 e
example : tests check_60c958db5407_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第六条（节选）　禁止歧视、侮辱、虐待、遗弃精神障碍者。
直接禁止行为
-/
def check_37398e1d1bef_6 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待、遗弃精神障碍者"⟩
theorem rule_37398e1d1bef_6 (e : Evidence) :
    review check_37398e1d1bef_6 e = .conflict ↔ conflictFacts check_37398e1d1bef_6 e :=
  conflict_iff check_37398e1d1bef_6 e
example : tests check_37398e1d1bef_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十五条（节选）　与精神障碍者有亲属关系或者有其他利害关系的精神科执业医师，不得为其进行诊断、诊断复核和会诊。
直接禁止行为
-/
def check_37398e1d1bef_25 : Rule := ⟨.direct, "与精神障碍者有亲属关系或者有其他利害关系的精神科执业医师，", "", "为其进行诊断、诊断复核和会诊"⟩
theorem rule_37398e1d1bef_25 (e : Evidence) :
    review check_37398e1d1bef_25 e = .conflict ↔ conflictFacts check_37398e1d1bef_25 e :=
  conflict_iff check_37398e1d1bef_25 e
example : tests check_37398e1d1bef_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第二十八条（节选）　社会培训评价组织对经其培训的学员不得违反有关规定开展同一职业（工种）的技能等级认定。
直接禁止行为
-/
def check_f6abd23a9fe9_28 : Rule := ⟨.direct, "社会培训评价组织对经其培训的学员", "", "违反有关规定开展同一职业（工种）的技能等级认定"⟩
theorem rule_f6abd23a9fe9_28 (e : Evidence) :
    review check_f6abd23a9fe9_28 e = .conflict ↔ conflictFacts check_f6abd23a9fe9_28 e :=
  conflict_iff check_f6abd23a9fe9_28 e
example : tests check_f6abd23a9fe9_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十一条（节选）　不得销售非法捕捞的渔获品。
直接禁止行为
-/
def check_e4bc445c2a98_21 : Rule := ⟨.direct, "", "", "销售非法捕捞的渔获品"⟩
theorem rule_e4bc445c2a98_21 (e : Evidence) :
    review check_e4bc445c2a98_21 e = .conflict ↔ conflictFacts check_e4bc445c2a98_21 e :=
  conflict_iff check_e4bc445c2a98_21 e
example : tests check_e4bc445c2a98_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十三条（节选）　禁止在象山港沿岸及岛屿新建、扩建化工、印染、造纸、电镀、电解、制革、炼油、有色金属冶炼、水泥、拆船以及其他严重污染环境的项目。
直接禁止行为
-/
def check_28c97f0a803d_13 : Rule := ⟨.direct, "", "", "在象山港沿岸及岛屿新建、扩建化工、印染、造纸、电镀、电解、制革、炼油、有色金属冶炼、水泥、拆船以及其他严重污染环境的项目"⟩
theorem rule_28c97f0a803d_13 (e : Evidence) :
    review check_28c97f0a803d_13 e = .conflict ↔ conflictFacts check_28c97f0a803d_13 e :=
  conflict_iff check_28c97f0a803d_13 e
example : tests check_28c97f0a803d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十八条（节选）　禁止船舶在象山港内冲洗沾有污染物、有毒有害物质的甲板、船舱和从事舷外拷铲及油漆作业。
直接禁止行为
-/
def check_28c97f0a803d_18 : Rule := ⟨.direct, "", "", "船舶在象山港内冲洗沾有污染物、有毒有害物质的甲板、船舱和从事舷外拷铲及油漆作业"⟩
theorem rule_28c97f0a803d_18 (e : Evidence) :
    review check_28c97f0a803d_18 e = .conflict ↔ conflictFacts check_28c97f0a803d_18 e :=
  conflict_iff check_28c97f0a803d_18 e
example : tests check_28c97f0a803d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十六条（节选）　禁止在象山港建设影响潮汐通道、行洪安全以及明显降低水体交换能力和纳潮量的工程项目。
直接禁止行为
-/
def check_28c97f0a803d_36 : Rule := ⟨.direct, "", "", "在象山港建设影响潮汐通道、行洪安全以及明显降低水体交换能力和纳潮量的工程项目"⟩
theorem rule_28c97f0a803d_36 (e : Evidence) :
    review check_28c97f0a803d_36 e = .conflict ↔ conflictFacts check_28c97f0a803d_36 e :=
  conflict_iff check_28c97f0a803d_36 e
example : tests check_28c97f0a803d_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十四条（节选）　承担院前医疗急救服务的机构不得因费用问题拒绝或者拖延救治。
直接禁止行为
-/
def check_459dbc8a5f25_24 : Rule := ⟨.direct, "承担院前医疗急救服务的机构", "", "因费用问题拒绝或者拖延救治"⟩
theorem rule_459dbc8a5f25_24 (e : Evidence) :
    review check_459dbc8a5f25_24 e = .conflict ↔ conflictFacts check_459dbc8a5f25_24 e :=
  conflict_iff check_459dbc8a5f25_24 e
example : tests check_459dbc8a5f25_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十四条（节选）　承担院前医疗急救服务工作的机构及其工作人员依法开展院前医疗急救服务受法律保护，任何单位和个人不得干扰、阻碍其正常工作。
直接禁止行为
-/
def check_459dbc8a5f25_34 : Rule := ⟨.direct, "承担院前医疗急救服务工作的机构及其工作人员依法开展院前医疗急救服务受法律保护，任何单位和个人", "", "干扰、阻碍其正常工作"⟩
theorem rule_459dbc8a5f25_34 (e : Evidence) :
    review check_459dbc8a5f25_34 e = .conflict ↔ conflictFacts check_459dbc8a5f25_34 e :=
  conflict_iff check_459dbc8a5f25_34 e
example : tests check_459dbc8a5f25_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十二条（节选）　禁止违反用电安全规定私拉电线和插座为电动自行车充电。
直接禁止行为
-/
def check_019cb12078a6_22 : Rule := ⟨.direct, "", "", "违反用电安全规定私拉电线和插座为电动自行车充电"⟩
theorem rule_019cb12078a6_22 (e : Evidence) :
    review check_019cb12078a6_22 e = .conflict ↔ conflictFacts check_019cb12078a6_22 e :=
  conflict_iff check_019cb12078a6_22 e
example : tests check_019cb12078a6_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十一条（节选）　禁止任何人进入核心区。
直接禁止行为
-/
def check_a390109c28f6_11 : Rule := ⟨.direct, "", "", "任何人进入核心区"⟩
theorem rule_a390109c28f6_11 (e : Evidence) :
    review check_a390109c28f6_11 e = .conflict ↔ conflictFacts check_a390109c28f6_11 e :=
  conflict_iff check_a390109c28f6_11 e
example : tests check_a390109c28f6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十二条（节选）　禁止在缓冲区内开展旅游和生产经营活动。
直接禁止行为
-/
def check_a390109c28f6_12 : Rule := ⟨.direct, "", "", "在缓冲区内开展旅游和生产经营活动"⟩
theorem rule_a390109c28f6_12 (e : Evidence) :
    review check_a390109c28f6_12 e = .conflict ↔ conflictFacts check_a390109c28f6_12 e :=
  conflict_iff check_a390109c28f6_12 e
example : tests check_a390109c28f6_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十五条（节选）　禁止在核心区和缓冲区内建设任何生产设施。
直接禁止行为
-/
def check_a390109c28f6_15 : Rule := ⟨.direct, "", "", "在核心区和缓冲区内建设任何生产设施"⟩
theorem rule_a390109c28f6_15 (e : Evidence) :
    review check_a390109c28f6_15 e = .conflict ↔ conflictFacts check_a390109c28f6_15 e :=
  conflict_iff check_a390109c28f6_15 e
example : tests check_a390109c28f6_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
