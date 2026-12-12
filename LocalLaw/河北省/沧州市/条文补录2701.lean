import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第十条（节选）　新建、改建、扩建的公共建筑、商业街区等，应当按照停车泊位配建标准和规划设计，配建、增（扩）建公共停车场。
遵照依据核对
-/
def check_86ce3c6480e9_10 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区等，", .source, "按照", "停车泊位配建标准和规划设计", "配建、增（扩）建公共停车场"⟩
theorem rule_86ce3c6480e9_10 (e : Evidence) :
    review check_86ce3c6480e9_10 e = .met ↔ fulfilled check_86ce3c6480e9_10 e :=
  met_iff check_86ce3c6480e9_10 e
example : tests check_86ce3c6480e9_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十五条（节选）　法规草案起草过程中，应当通过座谈、论证、听证、咨询等方式，针对主要问题深入调查研究，
明示途径核对
-/
def check_97292c2c5e99_15 : Rule := ⟨"法规草案起草过程中，", .means, "通过", "座谈、论证、听证、咨询等方式", "针对主要问题深入调查研究"⟩
theorem rule_97292c2c5e99_15 (e : Evidence) :
    review check_97292c2c5e99_15 e = .met ↔ fulfilled check_97292c2c5e99_15 e :=
  met_iff check_97292c2c5e99_15 e
example : tests check_97292c2c5e99_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十八条（节选）　文化和旅游、大运河文化带建设、城市管理、水务、生态环境等部门应当根据职责分工，对大运河河道本体重要点段进行保护维修、清淤疏浚和污染防治。
遵照依据核对
-/
def check_123e0dc55969_28 : Rule := ⟨"文化和旅游、大运河文化带建设、城市管理、水务、生态环境等部门", .source, "根据", "职责分工", "对大运河河道本体重要点段进行保护维修、清淤疏浚和污染防治"⟩
theorem rule_123e0dc55969_28 (e : Evidence) :
    review check_123e0dc55969_28 e = .met ↔ fulfilled check_123e0dc55969_28 e :=
  met_iff check_123e0dc55969_28 e
example : tests check_123e0dc55969_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第七条（节选）　市、县级人民政府应当根据规划，利用建筑、道路、绿地、水系等生态系统吸纳、蓄渗和缓释雨水。
遵照依据核对
-/
def check_f9432a4443f3_7 : Rule := ⟨"市、县级人民政府", .source, "根据", "规划", "利用建筑、道路、绿地、水系等生态系统吸纳、蓄渗和缓释雨水"⟩
theorem rule_f9432a4443f3_7 (e : Evidence) :
    review check_f9432a4443f3_7 e = .met ↔ fulfilled check_f9432a4443f3_7 e :=
  met_iff check_f9432a4443f3_7 e
example : tests check_f9432a4443f3_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第八条（节选）　国家机关、企业事业单位、人民团体、社会组织应当结合自身实际，积极支持、参与文明行为促进工作。
结合情形核对
-/
def check_70fe7d2fcdf7_8 : Rule := ⟨"国家机关、企业事业单位、人民团体、社会组织", .circumstance, "结合", "自身实际", "积极支持、参与文明行为促进工作"⟩
theorem rule_70fe7d2fcdf7_8 (e : Evidence) :
    review check_70fe7d2fcdf7_8 e = .met ↔ fulfilled check_70fe7d2fcdf7_8 e :=
  met_iff check_70fe7d2fcdf7_8 e
example : tests check_70fe7d2fcdf7_8 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
