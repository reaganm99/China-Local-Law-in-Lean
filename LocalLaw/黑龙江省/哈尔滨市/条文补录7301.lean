import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第二条（节选）　本条例所称中小学校用地，是指中小学校正在使用和规划利用的国有土地。
定义的属类与限定语核对
-/
def check_88fd3e1c00e3_2 : Rule :=
  ⟨"中小学校用地", "中小学校正在使用和规划利用", "国有土地", []⟩
theorem rule_88fd3e1c00e3_2 (e : Evidence) :
    review check_88fd3e1c00e3_2 e = .matched ↔ fits check_88fd3e1c00e3_2 e :=
  matched_iff check_88fd3e1c00e3_2 e
example : tests check_88fd3e1c00e3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二条（节选）　本条例所称规章、规范性文件，是指市人民政府制定的规章以及市人民政府及其办公厅、市监察委员会、市中级人民法院、市人民检察院、区县（市）人民代表大会及其常务委员会制定的规范性文件。
定义的属类与限定语核对
-/
def check_bfd4409ecff7_2 : Rule :=
  ⟨"规章、规范性文件", "市人民政府制定的规章以及市人民政府及其办公厅、市监察委员会、市中级人民法院、市人民检察院、区县（市）人民代表大会及其常务委员会制定", "规范性文件", []⟩
theorem rule_bfd4409ecff7_2 (e : Evidence) :
    review check_bfd4409ecff7_2 e = .matched ↔ fits check_bfd4409ecff7_2 e :=
  matched_iff check_bfd4409ecff7_2 e
example : tests check_bfd4409ecff7_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第三条（节选）　本条例所称城市公共汽车、电车和轮渡船客运，是指利用公共汽车、电车和轮渡船按照固定线路（航线）、站点（码头）和时间运载乘客，并按照政府核定价格收费的运输活动。
定义的属类与限定语核对
-/
def check_b5fb1aad4ce3_3 : Rule :=
  ⟨"城市公共汽车、电车和轮渡船客运", "利用公共汽车、电车和轮渡船按照固定线路（航线）、站点（码头）和时间运载乘客，并按照政府核定价格收费", "运输活动", []⟩
theorem rule_b5fb1aad4ce3_3 (e : Evidence) :
    review check_b5fb1aad4ce3_3 e = .matched ↔ fits check_b5fb1aad4ce3_3 e :=
  matched_iff check_b5fb1aad4ce3_3 e
example : tests check_b5fb1aad4ce3_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第三条（节选）　本条例所称环卫作业人员，是指在城市道路、广场、桥梁等公共场所从事清扫、保洁、粪便清掏和垃圾收集、运输等市容环境卫生作业的人员。
定义的属类与限定语核对
-/
def check_9f4c47e96ee3_3 : Rule :=
  ⟨"环卫作业人员", "在城市道路、广场、桥梁等公共场所从事清扫、保洁、粪便清掏和垃圾收集、运输等市容环境卫生作业", "人员", []⟩
theorem rule_9f4c47e96ee3_3 (e : Evidence) :
    review check_9f4c47e96ee3_3 e = .matched ↔ fits check_9f4c47e96ee3_3 e :=
  matched_iff check_9f4c47e96ee3_3 e
example : tests check_9f4c47e96ee3_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第三条（节选）　本条例所称房地产经纪，是指房地产经纪机构和房地产经纪从业人员，为促成房地产交易，向委托人提供房地产中介、代理等服务并收取佣金的行为。
定义的属类与限定语核对
-/
def check_149080b38a14_3 : Rule :=
  ⟨"房地产经纪", "房地产经纪机构和房地产经纪从业人员，为促成房地产交易，向委托人提供房地产中介、代理等服务并收取佣金", "行为", []⟩
theorem rule_149080b38a14_3 (e : Evidence) :
    review check_149080b38a14_3 e = .matched ↔ fits check_149080b38a14_3 e :=
  matched_iff check_149080b38a14_3 e
example : tests check_149080b38a14_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
