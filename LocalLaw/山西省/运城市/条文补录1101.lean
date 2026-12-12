import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十六条（节选）　市、永济市人民政府应当采取建设人工湿地、水源涵养林和生态缓冲带等措施，提高伍姓湖环境资源承载能力。
并列两项任务
-/
def check_20af533136c1_16 : Rule := ⟨"市、永济市人民政府", "采取建设人工湿地、水源涵养林和生态缓冲带等措施", "提高伍姓湖环境资源承载能力", []⟩
theorem rule_20af533136c1_16 (x : Record) :
    review check_20af533136c1_16 x = .missing ↔ gap check_20af533136c1_16 x :=
  missing_iff check_20af533136c1_16 x
example : tests check_20af533136c1_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第三十条（节选）　乡镇人民政府、街道办事处和村民委员会应当建立农村环境卫生管理日常巡查机制，督促有关单位和个人依法履行环境卫生保护责任。
并列两项任务
-/
def check_d49ce57f65e5_30 : Rule := ⟨"乡镇人民政府、街道办事处和村民委员会", "建立农村环境卫生管理日常巡查机制", "督促有关单位和个人依法履行环境卫生保护责任", []⟩
theorem rule_d49ce57f65e5_30 (x : Record) :
    review check_d49ce57f65e5_30 x = .missing ↔ gap check_d49ce57f65e5_30 x :=
  missing_iff check_d49ce57f65e5_30 x
example : tests check_d49ce57f65e5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第三条（节选）　市、新绛县人民政府应当加强古堆泉水资源保护工作的领导，建立生态保护补偿制度，加大财政投入。
并列三项任务
-/
def check_a5a2842ebe55_3 : Rule := ⟨"市、新绛县人民政府", "加强古堆泉水资源保护工作的领导", "建立生态保护补偿制度", ["加大财政投入"]⟩
theorem rule_a5a2842ebe55_3 (x : Record) :
    review check_a5a2842ebe55_3 x = .missing ↔ gap check_a5a2842ebe55_3 x :=
  missing_iff check_a5a2842ebe55_3 x
example : tests check_a5a2842ebe55_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强建筑垃圾污染环境的防治，制定建筑垃圾分类处理制度并向社会公布。
并列两项任务
-/
def check_0896c1ab7523_10 : Rule := ⟨"市、县（市、区）人民政府", "加强建筑垃圾污染环境的防治", "制定建筑垃圾分类处理制度并向社会公布", []⟩
theorem rule_0896c1ab7523_10 (x : Record) :
    review check_0896c1ab7523_10 x = .missing ↔ gap check_0896c1ab7523_10 x :=
  missing_iff check_0896c1ab7523_10 x
example : tests check_0896c1ab7523_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强城镇绿化、村庄绿化、平川绿化、河流堤岸绿化、荒山荒坡荒沟绿化等造林绿化工作，提高城乡林木绿化率、森林覆盖率，改善大气环境质量，构建绿色生态屏障。
并列四项任务
-/
def check_d04c33921bfa_22 : Rule := ⟨"市、县（市、区）人民政府", "加强城镇绿化、村庄绿化、平川绿化、河流堤岸绿化、荒山荒坡荒沟绿化等造林绿化工作", "提高城乡林木绿化率、森林覆盖率", ["改善大气环境质量", "构建绿色生态屏障"]⟩
theorem rule_d04c33921bfa_22 (x : Record) :
    review check_d04c33921bfa_22 x = .missing ↔ gap check_d04c33921bfa_22 x :=
  missing_iff check_d04c33921bfa_22 x
example : tests check_d04c33921bfa_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第五条（节选）　市、县（市、区）精神文明建设指导委员会应当建立工作协调机制，统筹推进本行政区域内的文明行为促进工作。
并列两项任务
-/
def check_731e89f3927c_5 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会", "建立工作协调机制", "统筹推进本行政区域内的文明行为促进工作", []⟩
theorem rule_731e89f3927c_5 (x : Record) :
    review check_731e89f3927c_5 x = .missing ↔ gap check_731e89f3927c_5 x :=
  missing_iff check_731e89f3927c_5 x
example : tests check_731e89f3927c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第二十条（节选）　公安机关交通管理部门应当加强道路交通法律法规和安全知识宣传教育，及时制止交通不文明行为，依法查处交通违法行为；
并列三项任务
-/
def check_731e89f3927c_20 : Rule := ⟨"公安机关交通管理部门", "加强道路交通法律法规和安全知识宣传教育", "及时制止交通不文明行为", ["依法查处交通违法行为"]⟩
theorem rule_731e89f3927c_20 (x : Record) :
    review check_731e89f3927c_20 x = .missing ↔ gap check_731e89f3927c_20 x :=
  missing_iff check_731e89f3927c_20 x
example : tests check_731e89f3927c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第十一条（节选）　市、永济市文物行政部门和遗址保护管理机构应当建立健全公众参与机制，公开遗址保护信息，听取公众意见和建议。
并列三项任务
-/
def check_66cb47dcb11d_11 : Rule := ⟨"市、永济市文物行政部门和遗址保护管理机构", "建立健全公众参与机制", "公开遗址保护信息", ["听取公众意见和建议"]⟩
theorem rule_66cb47dcb11d_11 (x : Record) :
    review check_66cb47dcb11d_11 x = .missing ↔ gap check_66cb47dcb11d_11 x :=
  missing_iff check_66cb47dcb11d_11 x
example : tests check_66cb47dcb11d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
