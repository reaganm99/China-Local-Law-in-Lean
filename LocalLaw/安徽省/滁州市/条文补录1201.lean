import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十二条（节选）　文化和旅游部门应当会同有关部门组织制定乡村旅游宣传推广计划，
会同办理
-/
def check_6aea984817b4_22 : Rule := ⟨.joint, "文化和旅游部门", "会同有关部门", "组织制定乡村旅游宣传推广计划"⟩
theorem rule_6aea984817b4_22 (e : Evidence) :
    review check_6aea984817b4_22 e = .complete ↔ fulfilled check_6aea984817b4_22 e :=
  complete_iff check_6aea984817b4_22 e
example : tests check_6aea984817b4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十四条（节选）　做好营商环境舆情收集和回应工作，对在舆情中暴露的损害营商环境的行为，应当及时调查处理，
及时办理
-/
def check_3a4a2cfe2c46_24 : Rule := ⟨.time, "做好营商环境舆情收集和回应工作，对在舆情中暴露的损害营商环境的行为，", "及时", "调查处理"⟩
theorem rule_3a4a2cfe2c46_24 (e : Evidence) :
    review check_3a4a2cfe2c46_24 e = .complete ↔ fulfilled check_3a4a2cfe2c46_24 e :=
  complete_iff check_3a4a2cfe2c46_24 e
example : tests check_3a4a2cfe2c46_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十八条（节选）　市、县（市、区）物业管理行政主管部门应当会同同级财政部门建立健全专项维修资金的使用、管理和监督制度。
会同办理
-/
def check_a25b383dc692_28 : Rule := ⟨.joint, "市、县（市、区）物业管理行政主管部门", "会同同级财政部门", "建立健全专项维修资金的使用、管理和监督制度"⟩
theorem rule_a25b383dc692_28 (e : Evidence) :
    review check_a25b383dc692_28 e = .complete ↔ fulfilled check_a25b383dc692_28 e :=
  complete_iff check_a25b383dc692_28 e
example : tests check_a25b383dc692_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十条（节选）　市、县（市）人民政府民政部门应当会同自然资源和规划、卫生健康部门根据本地国土空间规划、人口老龄化发展趋势、老年人口分布和养老服务需求，
会同办理
-/
def check_0b0baaf00115_10 : Rule := ⟨.joint, "市、县（市）人民政府民政部门", "会同自然资源和规划、卫生健康部门", "根据本地国土空间规划、人口老龄化发展趋势、老年人口分布和养老服务需求"⟩
theorem rule_0b0baaf00115_10 (e : Evidence) :
    review check_0b0baaf00115_10 e = .complete ↔ fulfilled check_0b0baaf00115_10 e :=
  complete_iff check_0b0baaf00115_10 e
example : tests check_0b0baaf00115_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十六条（节选）　养老机构收费项目和标准应当向社会公布并接受监督。
社会公开
-/
def check_0b0baaf00115_26 : Rule := ⟨.publicNotice, "养老机构收费项目和标准", "向社会", "公布并接受监督"⟩
theorem rule_0b0baaf00115_26 (e : Evidence) :
    review check_0b0baaf00115_26 e = .complete ↔ fulfilled check_0b0baaf00115_26 e :=
  complete_iff check_0b0baaf00115_26 e
example : tests check_0b0baaf00115_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第六条（节选）　城市中的单位和有劳动能力的公民，应当依照国家有关规定履行植树和其他绿化义务。
依指定依据办理
-/
def check_49cd2bc0ffd3_6 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家有关规定", "履行植树和其他绿化义务"⟩
theorem rule_49cd2bc0ffd3_6 (e : Evidence) :
    review check_49cd2bc0ffd3_6 e = .complete ↔ fulfilled check_49cd2bc0ffd3_6 e :=
  complete_iff check_49cd2bc0ffd3_6 e
example : tests check_49cd2bc0ffd3_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第十八条（节选）　监测水质状况，发现水质未达到标准或者其他影响水质情况的，应当及时报告同级人民政府采取治理措施，
及时办理
-/
def check_ce9b5e1b2b82_18 : Rule := ⟨.time, "监测水质状况，发现水质未达到标准或者其他影响水质情况的，", "及时", "报告同级人民政府采取治理措施"⟩
theorem rule_ce9b5e1b2b82_18 (e : Evidence) :
    review check_ce9b5e1b2b82_18 e = .complete ↔ fulfilled check_ce9b5e1b2b82_18 e :=
  complete_iff check_ce9b5e1b2b82_18 e
example : tests check_ce9b5e1b2b82_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十条（节选）　对其工作场所、营业场所或者服务区域范围内的不文明行为予以劝阻、制止，属于违法行为的，应当及时报告有关部门，
及时办理
-/
def check_1b32cbeff3d9_20 : Rule := ⟨.time, "对其工作场所、营业场所或者服务区域范围内的不文明行为予以劝阻、制止，属于违法行为的，", "及时", "报告有关部门"⟩
theorem rule_1b32cbeff3d9_20 (e : Evidence) :
    review check_1b32cbeff3d9_20 e = .complete ↔ fulfilled check_1b32cbeff3d9_20 e :=
  complete_iff check_1b32cbeff3d9_20 e
example : tests check_1b32cbeff3d9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十四条（节选）　编制城乡规划以及有关专项规划，涉及风景名胜区和外围保护地带的，有关部门应当书面征求风景名胜区管理机构的意见。
书面方式
-/
def check_a247c38206bb_14 : Rule := ⟨.written, "编制城乡规划以及有关专项规划，涉及风景名胜区和外围保护地带的，有关部门", "书面", "征求风景名胜区管理机构的意见"⟩
theorem rule_a247c38206bb_14 (e : Evidence) :
    review check_a247c38206bb_14 e = .complete ↔ fulfilled check_a247c38206bb_14 e :=
  complete_iff check_a247c38206bb_14 e
example : tests check_a247c38206bb_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十一条（节选）　文化主管部门应当会同有关部门制定抢救保护方案，
会同办理
-/
def check_a13211c19c37_11 : Rule := ⟨.joint, "文化主管部门", "会同有关部门", "制定抢救保护方案"⟩
theorem rule_a13211c19c37_11 (e : Evidence) :
    review check_a13211c19c37_11 e = .complete ↔ fulfilled check_a13211c19c37_11 e :=
  complete_iff check_a13211c19c37_11 e
example : tests check_a13211c19c37_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十四条（节选）　文化主管部门应当会同商务等有关部门对本市行政区域内老字号企业的传统技艺的存续状态开展调查，
会同办理
-/
def check_a13211c19c37_14 : Rule := ⟨.joint, "文化主管部门", "会同商务等有关部门", "对本市行政区域内老字号企业的传统技艺的存续状态开展调查"⟩
theorem rule_a13211c19c37_14 (e : Evidence) :
    review check_a13211c19c37_14 e = .complete ↔ fulfilled check_a13211c19c37_14 e :=
  complete_iff check_a13211c19c37_14 e
example : tests check_a13211c19c37_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十五条（节选）　文化主管部门应当会同有关部门制定保护区专项规划，
会同办理
-/
def check_a13211c19c37_15 : Rule := ⟨.joint, "文化主管部门", "会同有关部门", "制定保护区专项规划"⟩
theorem rule_a13211c19c37_15 (e : Evidence) :
    review check_a13211c19c37_15 e = .complete ↔ fulfilled check_a13211c19c37_15 e :=
  complete_iff check_a13211c19c37_15 e
example : tests check_a13211c19c37_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第九条（节选）　市、县（市、区）人民政府城市管理部门应当会同有关部门建立行政执法协调联动和信息共享机制，
会同办理
-/
def check_c34574dd3030_9 : Rule := ⟨.joint, "市、县（市、区）人民政府城市管理部门", "会同有关部门", "建立行政执法协调联动和信息共享机制"⟩
theorem rule_c34574dd3030_9 (e : Evidence) :
    review check_c34574dd3030_9 e = .complete ↔ fulfilled check_c34574dd3030_9 e :=
  complete_iff check_c34574dd3030_9 e
example : tests check_c34574dd3030_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第十条（节选）　市、县（市、区）人民政府城市管理部门应当会同有关部门制定餐厨垃圾管理应急预案，
会同办理
-/
def check_c34574dd3030_10 : Rule := ⟨.joint, "市、县（市、区）人民政府城市管理部门", "会同有关部门", "制定餐厨垃圾管理应急预案"⟩
theorem rule_c34574dd3030_10 (e : Evidence) :
    review check_c34574dd3030_10 e = .complete ↔ fulfilled check_c34574dd3030_10 e :=
  complete_iff check_c34574dd3030_10 e
example : tests check_c34574dd3030_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十三条（节选）　县（市、区）人民政府农业农村主管部门应当定期组织开展公共设施检查和维护，
周期办理
-/
def check_3e5cfa2a25a7_13 : Rule := ⟨.period, "县（市、区）人民政府农业农村主管部门", "定期", "组织开展公共设施检查和维护"⟩
theorem rule_3e5cfa2a25a7_13 (e : Evidence) :
    review check_3e5cfa2a25a7_13 e = .complete ↔ fulfilled check_3e5cfa2a25a7_13 e :=
  complete_iff check_3e5cfa2a25a7_13 e
example : tests check_3e5cfa2a25a7_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
