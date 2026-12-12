import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第七条（节选）　市、县人民政府教育主管部门应当会同自然资源和规划、住房城乡建设等相关部门，组织编制中小学校、幼儿园布局规划，经本级人民政府批准后公布实施，并报同级人民代表大会常务委员会备案。
并列行为核对
-/
def check_27540e950a77_7 : Rule := ⟨"市、县人民政府教育主管部门", "会同自然资源和规划、住房城乡建设等相关部门，组织编制中小学校、幼儿园布局规划，经本级人民政府批准后公布实施", .none, "报同级人民代表大会常务委员会备案"⟩
theorem rule_27540e950a77_7 (e : Evidence) :
    review check_27540e950a77_7 e = .met ↔ fulfilled check_27540e950a77_7 e :=
  met_iff check_27540e950a77_7 e
example : tests check_27540e950a77_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十七条（节选）　市、县、区人民政府应当按照中小学校、幼儿园布局规划，根据入学需求和急需程度，将中小学校、幼儿园建设列入政府年度投资建设计划，并组织建设。
并列行为核对
-/
def check_27540e950a77_17 : Rule := ⟨"市、县、区人民政府", "按照中小学校、幼儿园布局规划，根据入学需求和急需程度，将中小学校、幼儿园建设列入政府年度投资建设计划", .none, "组织建设"⟩
theorem rule_27540e950a77_17 (e : Evidence) :
    review check_27540e950a77_17 e = .met ↔ fulfilled check_27540e950a77_17 e :=
  met_iff check_27540e950a77_17 e
example : tests check_27540e950a77_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第十五条（节选）　市、卫河流域县人民政府水行政主管部门应当会同生态环境主管部门和卫河河务部门，按照国家和省确定的卫河流域生态流量目标，制定本行政区域内生态流量保障方案并组织实施。
并列行为核对
-/
def check_ade3587b5d82_15 : Rule := ⟨"市、卫河流域县人民政府水行政主管部门", "会同生态环境主管部门和卫河河务部门，按照国家和省确定的卫河流域生态流量目标，制定本行政区域内生态流量保障方案", .none, "组织实施"⟩
theorem rule_ade3587b5d82_15 (e : Evidence) :
    review check_ade3587b5d82_15 e = .met ↔ fulfilled check_ade3587b5d82_15 e :=
  met_iff check_ade3587b5d82_15 e
example : tests check_ade3587b5d82_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十一条（节选）　立法规划、立法计划应当印发有关单位和常务委员会组成人员并向社会公布。
并列公开核对
-/
def check_8197d3d17f94_11 : Rule := ⟨"立法规划、立法计划", "印发有关单位和常务委员会组成人员", .audience "向社会", "公布"⟩
theorem rule_8197d3d17f94_11 (e : Evidence) :
    review check_8197d3d17f94_11 e = .met ↔ fulfilled check_8197d3d17f94_11 e :=
  met_iff check_8197d3d17f94_11 e
example : tests check_8197d3d17f94_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十三条（节选）　提出地方性法规案，应当同时提交地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_8197d3d17f94_53 : Rule := ⟨"提出地方性法规案，", "同时提交地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_8197d3d17f94_53 (e : Evidence) :
    review check_8197d3d17f94_53 e = .met ↔ fulfilled check_8197d3d17f94_53 e :=
  met_iff check_8197d3d17f94_53 e
example : tests check_8197d3d17f94_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第六条（节选）　市、县人民政府城乡供水主管部门应当会同有关部门，依据国土空间总体规划编制城乡供水专项规划，经本级人民政府批准后实施，并报上一级城乡供水主管部门备案。
并列行为核对
-/
def check_076c07539ec0_6 : Rule := ⟨"市、县人民政府城乡供水主管部门", "会同有关部门，依据国土空间总体规划编制城乡供水专项规划，经本级人民政府批准后实施", .none, "报上一级城乡供水主管部门备案"⟩
theorem rule_076c07539ec0_6 (e : Evidence) :
    review check_076c07539ec0_6 e = .met ↔ fulfilled check_076c07539ec0_6 e :=
  met_iff check_076c07539ec0_6 e
example : tests check_076c07539ec0_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第三十条（节选）　价格部门制定和调整居民生活用水价格，应当依法组织听证，并向社会公布水价构成。
并列公开核对
-/
def check_076c07539ec0_30 : Rule := ⟨"价格部门制定和调整居民生活用水价格，", "依法组织听证", .audience "向社会", "公布水价构成"⟩
theorem rule_076c07539ec0_30 (e : Evidence) :
    review check_076c07539ec0_30 e = .met ↔ fulfilled check_076c07539ec0_30 e :=
  met_iff check_076c07539ec0_30 e
example : tests check_076c07539ec0_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第七条（节选）　网格的划分、调整情况应当向社会公布，并报市基层网格化服务管理主管部门备案。
并列行为核对
-/
def check_049aef27d1f1_7 : Rule := ⟨"网格的划分、调整情况", "向社会公布", .none, "报市基层网格化服务管理主管部门备案"⟩
theorem rule_049aef27d1f1_7 (e : Evidence) :
    review check_049aef27d1f1_7 e = .met ↔ fulfilled check_049aef27d1f1_7 e :=
  met_iff check_049aef27d1f1_7 e
example : tests check_049aef27d1f1_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十六条（节选）　基层网格化服务管理事项实行准入和退出的动态调整机制，有关部门需要纳入、退出和调整的，应当经县、区基层网格化服务管理主管部门同意，并报市基层网格化服务管理主管部门备案。
并列行为核对
-/
def check_049aef27d1f1_16 : Rule := ⟨"基层网格化服务管理事项实行准入和退出的动态调整机制，有关部门需要纳入、退出和调整的，", "经县、区基层网格化服务管理主管部门同意", .none, "报市基层网格化服务管理主管部门备案"⟩
theorem rule_049aef27d1f1_16 (e : Evidence) :
    review check_049aef27d1f1_16 e = .met ↔ fulfilled check_049aef27d1f1_16 e :=
  met_iff check_049aef27d1f1_16 e
example : tests check_049aef27d1f1_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第十一条（节选）　预拌混凝土和预拌砂浆生产企业，应当在密闭条件下进行粉碎、筛分、搅拌等作业，并采取抑尘、除尘、防尘措施。
并列行为核对
-/
def check_3577e14b683f_11 : Rule := ⟨"预拌混凝土和预拌砂浆生产企业，", "在密闭条件下进行粉碎、筛分、搅拌等作业", .none, "采取抑尘、除尘、防尘措施"⟩
theorem rule_3577e14b683f_11 (e : Evidence) :
    review check_3577e14b683f_11 e = .met ↔ fulfilled check_3577e14b683f_11 e :=
  met_iff check_3577e14b683f_11 e
example : tests check_3577e14b683f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十六条（节选）　市、有关县（区）人民政府和管理机构、乡（镇）人民政府应当通过林地征用、林地租用、提高生态补偿标准等方式扩大生态公益林面积，提高生态公益林质量，并建设河道防护林、水源涵养林等生态隔离带，
并列行为核对
-/
def check_64efa20cae60_16 : Rule := ⟨"市、有关县（区）人民政府和管理机构、乡（镇）人民政府", "通过林地征用、林地租用、提高生态补偿标准等方式扩大生态公益林面积，提高生态公益林质量", .none, "建设河道防护林、水源涵养林等生态隔离带"⟩
theorem rule_64efa20cae60_16 (e : Evidence) :
    review check_64efa20cae60_16 e = .met ↔ fulfilled check_64efa20cae60_16 e :=
  met_iff check_64efa20cae60_16 e
example : tests check_64efa20cae60_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十七条（节选）　马颊河保护重点区域内应当合理建设垃圾收集设施、公共厕所等环境卫生设施，并保证垃圾及时清运。
并列行为核对
-/
def check_64efa20cae60_17 : Rule := ⟨"马颊河保护重点区域内", "合理建设垃圾收集设施、公共厕所等环境卫生设施", .none, "保证垃圾及时清运"⟩
theorem rule_64efa20cae60_17 (e : Evidence) :
    review check_64efa20cae60_17 e = .met ↔ fulfilled check_64efa20cae60_17 e :=
  met_iff check_64efa20cae60_17 e
example : tests check_64efa20cae60_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十四条（节选）　城镇污水管网覆盖范围外的地区，建设单位应当按照经批准的生态环境影响评价文件的要求单独配套建设污水处理设施，并保障其正常运行，
并列行为核对
-/
def check_64efa20cae60_24 : Rule := ⟨"城镇污水管网覆盖范围外的地区，建设单位", "按照经批准的生态环境影响评价文件的要求单独配套建设污水处理设施", .none, "保障其正常运行"⟩
theorem rule_64efa20cae60_24 (e : Evidence) :
    review check_64efa20cae60_24 e = .met ↔ fulfilled check_64efa20cae60_24 e :=
  met_iff check_64efa20cae60_24 e
example : tests check_64efa20cae60_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
