import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十条（节选）　产权单位应当定期检查维修，
周期办理
-/
def check_acc75c4018f7_20 : Rule := ⟨.period, "产权单位", "定期", "检查维修"⟩
theorem rule_acc75c4018f7_20 (e : Evidence) :
    review check_acc75c4018f7_20 e = .complete ↔ fulfilled check_acc75c4018f7_20 e :=
  complete_iff check_acc75c4018f7_20 e
example : tests check_acc75c4018f7_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十二条（节选）　出现雨雪天气，城市管理相关部门应当及时清理城市道路、桥梁（涵洞）积水、淤泥、积雪、冻冰，
及时办理
-/
def check_acc75c4018f7_22 : Rule := ⟨.time, "出现雨雪天气，城市管理相关部门", "及时", "清理城市道路、桥梁（涵洞）积水、淤泥、积雪、冻冰"⟩
theorem rule_acc75c4018f7_22 (e : Evidence) :
    review check_acc75c4018f7_22 e = .complete ↔ fulfilled check_acc75c4018f7_22 e :=
  complete_iff check_acc75c4018f7_22 e
example : tests check_acc75c4018f7_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十二条（节选）　市、县（区）人民政府应当按照有关规定对基层社会治理工作中成绩突出的组织和个人予以表彰奖励。
依指定依据办理
-/
def check_f0e6ee2ddbb1_12 : Rule := ⟨.basis, "市、县（区）人民政府", "按照有关规定", "对基层社会治理工作中成绩突出的组织和个人予以表彰奖励"⟩
theorem rule_f0e6ee2ddbb1_12 (e : Evidence) :
    review check_f0e6ee2ddbb1_12 e = .complete ↔ fulfilled check_f0e6ee2ddbb1_12 e :=
  complete_iff check_f0e6ee2ddbb1_12 e
example : tests check_f0e6ee2ddbb1_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十八条（节选）　对维护国家利益、社会公共利益或者保护他人人身、财产安全等见义勇为的人员，应当按照有关规定予以保护和表彰奖励。
依指定依据办理
-/
def check_f044ec505346_38 : Rule := ⟨.basis, "对维护国家利益、社会公共利益或者保护他人人身、财产安全等见义勇为的人员，", "按照有关规定", "予以保护和表彰奖励"⟩
theorem rule_f044ec505346_38 (e : Evidence) :
    review check_f044ec505346_38 e = .complete ↔ fulfilled check_f044ec505346_38 e :=
  complete_iff check_f044ec505346_38 e
example : tests check_f044ec505346_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十五条（节选）　新发现的河湟文化应当及时纳入数据库，
及时办理
-/
def check_1d37096abfea_15 : Rule := ⟨.time, "新发现的河湟文化", "及时", "纳入数据库"⟩
theorem rule_1d37096abfea_15 (e : Evidence) :
    review check_1d37096abfea_15 e = .complete ↔ fulfilled check_1d37096abfea_15 e :=
  complete_iff check_1d37096abfea_15 e
example : tests check_1d37096abfea_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十七条（节选）　对濒临消失的河湟文化，市、县（区）人民政府文化旅游主管部门应当及时进行抢救性保护。
及时办理
-/
def check_1d37096abfea_17 : Rule := ⟨.time, "对濒临消失的河湟文化，市、县（区）人民政府文化旅游主管部门", "及时", "进行抢救性保护"⟩
theorem rule_1d37096abfea_17 (e : Evidence) :
    review check_1d37096abfea_17 e = .complete ↔ fulfilled check_1d37096abfea_17 e :=
  complete_iff check_1d37096abfea_17 e
example : tests check_1d37096abfea_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十五条（节选）　产权单位应当定期检查维修，
周期办理
-/
def check_bb8826a2bb84_25 : Rule := ⟨.period, "产权单位", "定期", "检查维修"⟩
theorem rule_bb8826a2bb84_25 (e : Evidence) :
    review check_bb8826a2bb84_25 e = .complete ↔ fulfilled check_bb8826a2bb84_25 e :=
  complete_iff check_bb8826a2bb84_25 e
example : tests check_bb8826a2bb84_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第十六条（节选）　市、县（区）人民政府农业农村主管部门应当定期组织有关部门检查农作物种质资源保护区、保护地和种质库、种质圃的种质资源活力状况，
周期办理
-/
def check_edde271e7cee_16 : Rule := ⟨.period, "市、县（区）人民政府农业农村主管部门", "定期", "组织有关部门检查农作物种质资源保护区、保护地和种质库、种质圃的种质资源活力状况"⟩
theorem rule_edde271e7cee_16 (e : Evidence) :
    review check_edde271e7cee_16 e = .complete ↔ fulfilled check_edde271e7cee_16 e :=
  complete_iff check_edde271e7cee_16 e
example : tests check_edde271e7cee_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
