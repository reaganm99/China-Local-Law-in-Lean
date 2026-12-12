import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十条（节选）　市、区人民政府应当开展古城范围内非物质文化遗产的普查、征集、抢救、研究、传播、宣传教育等，鼓励、支持非物质文化遗产代表性传承人进行传承活动。
并列两项任务
-/
def check_be6abbd573cf_30 : Rule := ⟨"市、区人民政府", "开展古城范围内非物质文化遗产的普查、征集、抢救、研究、传播、宣传教育等", "鼓励、支持非物质文化遗产代表性传承人进行传承活动", []⟩
theorem rule_be6abbd573cf_30 (x : Record) :
    review check_be6abbd573cf_30 x = .missing ↔ gap check_be6abbd573cf_30 x :=
  missing_iff check_be6abbd573cf_30 x
example : tests check_be6abbd573cf_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十三条（节选）　市、区人民政府应当制定优惠政策，鼓励社会组织和个人参与历史文化街区的修缮。
并列两项任务
-/
def check_be6abbd573cf_33 : Rule := ⟨"市、区人民政府", "制定优惠政策", "鼓励社会组织和个人参与历史文化街区的修缮", []⟩
theorem rule_be6abbd573cf_33 (x : Record) :
    review check_be6abbd573cf_33 x = .missing ↔ gap check_be6abbd573cf_33 x :=
  missing_iff check_be6abbd573cf_33 x
example : tests check_be6abbd573cf_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第八条（节选）　常务委员会应当加强立法智库建设，发挥专家在立法论证评估、立法理论研究等方面的作用。
并列两项任务
-/
def check_76a43f957cc2_8 : Rule := ⟨"常务委员会", "加强立法智库建设", "发挥专家在立法论证评估、立法理论研究等方面的作用", []⟩
theorem rule_76a43f957cc2_8 (x : Record) :
    review check_76a43f957cc2_8 x = .missing ↔ gap check_76a43f957cc2_8 x :=
  missing_iff check_76a43f957cc2_8 x
example : tests check_76a43f957cc2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十六条（节选）　市、区人民政府应当加强饮用水水源地保护和管理，组织相关主管部门依法监测和评估本行政区域内饮用水水源、供水单位供水、用水端水质等饮用水安全状况，制定饮用水安全突发事件应急预案，加强饮用水备用应急水源建设，保障饮用水安全。
并列五项任务
-/
def check_eec162da5149_16 : Rule := ⟨"市、区人民政府", "加强饮用水水源地保护和管理", "组织相关主管部门依法监测和评估本行政区域内饮用水水源、供水单位供水、用水端水质等饮用水安全状况", ["制定饮用水安全突发事件应急预案", "加强饮用水备用应急水源建设", "保障饮用水安全"]⟩
theorem rule_eec162da5149_16 (x : Record) :
    review check_eec162da5149_16 x = .missing ↔ gap check_eec162da5149_16 x :=
  missing_iff check_eec162da5149_16 x
example : tests check_eec162da5149_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十七条（节选）　市、区人民政府及其有关部门应当加强沮漳河流域区域用水总量和用水效率管控，健全计划用水、节约用水等制度，加强农业、工业、城镇等重点领域节水，推动非常规水资源开发利用。
并列四项任务
-/
def check_eec162da5149_17 : Rule := ⟨"市、区人民政府及其有关部门", "加强沮漳河流域区域用水总量和用水效率管控", "健全计划用水、节约用水等制度", ["加强农业、工业、城镇等重点领域节水", "推动非常规水资源开发利用"]⟩
theorem rule_eec162da5149_17 (x : Record) :
    review check_eec162da5149_17 x = .missing ↔ gap check_eec162da5149_17 x :=
  missing_iff check_eec162da5149_17 x
example : tests check_eec162da5149_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十四条（节选）　市、区人民政府应当统筹规划、组织建设城乡生活污水集中处理设施和配套管网，推进雨污分流，采取有效措施保障生活污水集中处理设施正常运行。
并列三项任务
-/
def check_eec162da5149_24 : Rule := ⟨"市、区人民政府", "统筹规划、组织建设城乡生活污水集中处理设施和配套管网", "推进雨污分流", ["采取有效措施保障生活污水集中处理设施正常运行"]⟩
theorem rule_eec162da5149_24 (x : Record) :
    review check_eec162da5149_24 x = .missing ↔ gap check_eec162da5149_24 x :=
  missing_iff check_eec162da5149_24 x
example : tests check_eec162da5149_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十五条（节选）　市、区人民政府应当加强小流域综合治理，统筹实施水土流失综合治理、流域水系整治。
并列两项任务
-/
def check_eec162da5149_35 : Rule := ⟨"市、区人民政府", "加强小流域综合治理", "统筹实施水土流失综合治理、流域水系整治", []⟩
theorem rule_eec162da5149_35 (x : Record) :
    review check_eec162da5149_35 x = .missing ↔ gap check_eec162da5149_35 x :=
  missing_iff check_eec162da5149_35 x
example : tests check_eec162da5149_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十七条（节选）　市、区人民政府应当加大财政投入，统筹相关资金用于沮漳河流域保护；
并列两项任务
-/
def check_eec162da5149_37 : Rule := ⟨"市、区人民政府", "加大财政投入", "统筹相关资金用于沮漳河流域保护", []⟩
theorem rule_eec162da5149_37 (x : Record) :
    review check_eec162da5149_37 x = .missing ↔ gap check_eec162da5149_37 x :=
  missing_iff check_eec162da5149_37 x
example : tests check_eec162da5149_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十八条（节选）　市、区人民政府应当组织生态环境、水行政等主管部门，定期开展沮漳河流域水环境风险调查评估和安全隐患排查；
并列两项任务
-/
def check_eec162da5149_38 : Rule := ⟨"市、区人民政府", "组织生态环境、水行政等主管部门", "定期开展沮漳河流域水环境风险调查评估和安全隐患排查", []⟩
theorem rule_eec162da5149_38 (x : Record) :
    review check_eec162da5149_38 x = .missing ↔ gap check_eec162da5149_38 x :=
  missing_iff check_eec162da5149_38 x
example : tests check_eec162da5149_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第十一条（节选）　市、县两级文化和旅游部门应当定期组织开展革命遗存保护工作的普查和专项调查，建立档案并进行数字化管理。
并列两项任务
-/
def check_cf7f1cc76ff7_11 : Rule := ⟨"市、县两级文化和旅游部门", "定期组织开展革命遗存保护工作的普查和专项调查", "建立档案并进行数字化管理", []⟩
theorem rule_cf7f1cc76ff7_11 (x : Record) :
    review check_cf7f1cc76ff7_11 x = .missing ↔ gap check_cf7f1cc76ff7_11 x :=
  missing_iff check_cf7f1cc76ff7_11 x
example : tests check_cf7f1cc76ff7_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三十二条（节选）　市、区人民政府和纪南生态文化旅游区管理委员会应当采取退田还湿、退垸还湿、封滩育草、种植护岸林等措施，建设河道湿地、入湖口湿地、湖区湿地、滨湖湿地，修复长湖流域湿地生态系统。
并列三项任务
-/
def check_da85bf6c716e_32 : Rule := ⟨"市、区人民政府和纪南生态文化旅游区管理委员会", "采取退田还湿、退垸还湿、封滩育草、种植护岸林等措施", "建设河道湿地、入湖口湿地、湖区湿地、滨湖湿地", ["修复长湖流域湿地生态系统"]⟩
theorem rule_da85bf6c716e_32 (x : Record) :
    review check_da85bf6c716e_32 x = .missing ↔ gap check_da85bf6c716e_32 x :=
  missing_iff check_da85bf6c716e_32 x
example : tests check_da85bf6c716e_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
