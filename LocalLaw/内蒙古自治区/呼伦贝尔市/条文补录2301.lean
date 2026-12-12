import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十八条（节选）　苏木乡镇人民政府、街道办事处应当指导嘎查村合理配置垃圾收集点、建筑垃圾堆放点、垃圾箱、垃圾清运工具等，并且保持干净整洁、不破损、不外溢。
并列行为核对
-/
def check_23f7c63f326b_38 : Rule := ⟨"苏木乡镇人民政府、街道办事处", "指导嘎查村合理配置垃圾收集点、建筑垃圾堆放点、垃圾箱、垃圾清运工具等", .none, "保持干净整洁、不破损、不外溢"⟩
theorem rule_23f7c63f326b_38 (e : Evidence) :
    review check_23f7c63f326b_38 e = .met ↔ fulfilled check_23f7c63f326b_38 e :=
  met_iff check_23f7c63f326b_38 e
example : tests check_23f7c63f326b_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十九条（节选）　苏木乡镇人民政府、街道办事处应当指导嘎查村（居）民委员会制定并实施村规民约，
并列行为核对
-/
def check_23f7c63f326b_59 : Rule := ⟨"苏木乡镇人民政府、街道办事处", "指导嘎查村（居）民委员会制定", .none, "实施村规民约"⟩
theorem rule_23f7c63f326b_59 (e : Evidence) :
    review check_23f7c63f326b_59 e = .met ↔ fulfilled check_23f7c63f326b_59 e :=
  met_iff check_23f7c63f326b_59 e
example : tests check_23f7c63f326b_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第五十七条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_84393de6381b_57 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_84393de6381b_57 (e : Evidence) :
    review check_84393de6381b_57 e = .met ↔ fulfilled check_84393de6381b_57 e :=
  met_iff check_84393de6381b_57 e
example : tests check_84393de6381b_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十七条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门应当拟订历史建筑保护名录，报市、旗（市、区）人民政府批准，并向社会公布。
并列公开核对
-/
def check_52afc730ab25_27 : Rule := ⟨"市、旗（市、区）人民政府住房和城乡建设主管部门", "拟订历史建筑保护名录，报市、旗（市、区）人民政府批准", .audience "向社会", "公布"⟩
theorem rule_52afc730ab25_27 (e : Evidence) :
    review check_52afc730ab25_27 e = .met ↔ fulfilled check_52afc730ab25_27 e :=
  met_iff check_52afc730ab25_27 e
example : tests check_52afc730ab25_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第二十二条（节选）　公共信息栏应当安全牢固，并保持完好整洁。
并列行为核对
-/
def check_9b3e344dd748_22 : Rule := ⟨"公共信息栏", "安全牢固", .none, "保持完好整洁"⟩
theorem rule_9b3e344dd748_22 (e : Evidence) :
    review check_9b3e344dd748_22 e = .met ↔ fulfilled check_9b3e344dd748_22 e :=
  met_iff check_9b3e344dd748_22 e
example : tests check_9b3e344dd748_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第二十四条（节选）　经营者应当在规定的时间和范围内经营，并配备卫生设施，
并列行为核对
-/
def check_9b3e344dd748_24 : Rule := ⟨"经营者", "在规定的时间和范围内经营", .none, "配备卫生设施"⟩
theorem rule_9b3e344dd748_24 (e : Evidence) :
    review check_9b3e344dd748_24 e = .met ↔ fulfilled check_9b3e344dd748_24 e :=
  met_iff check_9b3e344dd748_24 e
example : tests check_9b3e344dd748_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第十条（节选）　城镇内河、湖等水体周围以及铁路、公路两侧应当按照规划和技术规范进行绿化，并符合河道防洪和铁路、公路安全运输等要求。
并列行为核对
-/
def check_716b915a4f5e_10 : Rule := ⟨"城镇内河、湖等水体周围以及铁路、公路两侧", "按照规划和技术规范进行绿化", .none, "符合河道防洪和铁路、公路安全运输等要求"⟩
theorem rule_716b915a4f5e_10 (e : Evidence) :
    review check_716b915a4f5e_10 e = .met ↔ fulfilled check_716b915a4f5e_10 e :=
  met_iff check_716b915a4f5e_10 e
example : tests check_716b915a4f5e_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第十一条（节选）　城镇绿化工程的设计，应当委托持有相应资格证书的单位承担，并严格执行国家和自治区相关技术规范和标准。
并列行为核对
-/
def check_716b915a4f5e_11 : Rule := ⟨"城镇绿化工程的设计，", "委托持有相应资格证书的单位承担", .none, "严格执行国家和自治区相关技术规范和标准"⟩
theorem rule_716b915a4f5e_11 (e : Evidence) :
    review check_716b915a4f5e_11 e = .met ↔ fulfilled check_716b915a4f5e_11 e :=
  met_iff check_716b915a4f5e_11 e
example : tests check_716b915a4f5e_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第二十五条（节选）　确需更换行道树树种的，市、旗（市、区）人民政府绿化主管部门应当组织论证并向社会公开征求意见，
并列公开核对
-/
def check_716b915a4f5e_25 : Rule := ⟨"确需更换行道树树种的，市、旗（市、区）人民政府绿化主管部门", "组织论证", .audience "向社会", "公开征求意见"⟩
theorem rule_716b915a4f5e_25 (e : Evidence) :
    review check_716b915a4f5e_25 e = .met ↔ fulfilled check_716b915a4f5e_25 e :=
  met_iff check_716b915a4f5e_25 e
example : tests check_716b915a4f5e_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第八条（节选）　市、旗（市、区）人民政府应当实行大气污染防治目标责任制和考核评价制度，并将本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况纳入政府绩效考核，
并列行为核对
-/
def check_41f11edd2e60_8 : Rule := ⟨"市、旗（市、区）人民政府", "实行大气污染防治目标责任制和考核评价制度", .none, "将本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况纳入政府绩效考核"⟩
theorem rule_41f11edd2e60_8 (e : Evidence) :
    review check_41f11edd2e60_8 e = .met ↔ fulfilled check_41f11edd2e60_8 e :=
  met_iff check_41f11edd2e60_8 e
example : tests check_41f11edd2e60_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十三条（节选）　市、旗（市、区）人民政府及其有关部门，精神文明建设委员会及其工作机构应当开展文明城市、文明村镇、文明单位、文明家庭、文明校园、道德模范、身边好人、优秀志愿者、美德少年等精神文明创建评选工作，并按照有关规定表彰奖励。
并列行为核对
-/
def check_f609c299a580_33 : Rule := ⟨"市、旗（市、区）人民政府及其有关部门，精神文明建设委员会及其工作机构", "开展文明城市、文明村镇、文明单位、文明家庭、文明校园、道德模范、身边好人、优秀志愿者、美德少年等精神文明创建评选工作", .none, "按照有关规定表彰奖励"⟩
theorem rule_f609c299a580_33 (e : Evidence) :
    review check_f609c299a580_33 e = .met ↔ fulfilled check_f609c299a580_33 e :=
  met_iff check_f609c299a580_33 e
example : tests check_f609c299a580_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
