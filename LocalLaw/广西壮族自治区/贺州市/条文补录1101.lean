import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第七条（节选）　市、区人民政府应当加大城区公共停车场建设投入，安排专项资金用于公共停车场建设。
并列两项任务
-/
def check_ba7e7447f6be_7 : Rule := ⟨"市、区人民政府", "加大城区公共停车场建设投入", "安排专项资金用于公共停车场建设", []⟩
theorem rule_ba7e7447f6be_7 (x : Record) :
    review check_ba7e7447f6be_7 x = .missing ↔ gap check_ba7e7447f6be_7 x :=
  missing_iff check_ba7e7447f6be_7 x
example : tests check_ba7e7447f6be_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第三十条（节选）　市、城区人民政府应当加强地下管线的安全监督管理，组织有关部门和单位编制地下管线安全应急综合预案。
并列两项任务
-/
def check_aff1c7d77bbf_30 : Rule := ⟨"市、城区人民政府", "加强地下管线的安全监督管理", "组织有关部门和单位编制地下管线安全应急综合预案", []⟩
theorem rule_aff1c7d77bbf_30 (x : Record) :
    review check_aff1c7d77bbf_30 x = .missing ↔ gap check_aff1c7d77bbf_30 x :=
  missing_iff check_aff1c7d77bbf_30 x
example : tests check_aff1c7d77bbf_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第四条（节选）　市、县（区）人民政府应当组织有关部门加强对户外广告设置的监督管理，统筹协调重大事项。
并列两项任务
-/
def check_dbce7bd39cdd_4 : Rule := ⟨"市、县（区）人民政府", "组织有关部门加强对户外广告设置的监督管理", "统筹协调重大事项", []⟩
theorem rule_dbce7bd39cdd_4 (x : Record) :
    review check_dbce7bd39cdd_4 x = .missing ↔ gap check_dbce7bd39cdd_4 x :=
  missing_iff check_dbce7bd39cdd_4 x
example : tests check_dbce7bd39cdd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十三条（节选）　市、县（区）人民政府应当推动碳酸钙产业绿色设计、节能降碳和清洁生产，建设碳酸钙产业循环经济园区，推进产业绿色低碳转型，发展绿色循环经济。
并列四项任务
-/
def check_611785c54e3e_13 : Rule := ⟨"市、县（区）人民政府", "推动碳酸钙产业绿色设计、节能降碳和清洁生产", "建设碳酸钙产业循环经济园区", ["推进产业绿色低碳转型", "发展绿色循环经济"]⟩
theorem rule_611785c54e3e_13 (x : Record) :
    review check_611785c54e3e_13 x = .missing ↔ gap check_611785c54e3e_13 x :=
  missing_iff check_611785c54e3e_13 x
example : tests check_611785c54e3e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十四条（节选）　市、县（区）人民政府应当加强对碳酸钙矿山开采和生产加工产生的固体废物的规范处置和综合利用，完善固体废物集中处置等设施。
并列两项任务
-/
def check_611785c54e3e_14 : Rule := ⟨"市、县（区）人民政府", "加强对碳酸钙矿山开采和生产加工产生的固体废物的规范处置和综合利用", "完善固体废物集中处置等设施", []⟩
theorem rule_611785c54e3e_14 (x : Record) :
    review check_611785c54e3e_14 x = .missing ↔ gap check_611785c54e3e_14 x :=
  missing_iff check_611785c54e3e_14 x
example : tests check_611785c54e3e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当完善碳酸钙产业质量监管制度，推进碳酸钙产业质量提升。
并列两项任务
-/
def check_611785c54e3e_17 : Rule := ⟨"市、县（区）人民政府及其有关部门", "完善碳酸钙产业质量监管制度", "推进碳酸钙产业质量提升", []⟩
theorem rule_611785c54e3e_17 (x : Record) :
    review check_611785c54e3e_17 x = .missing ↔ gap check_611785c54e3e_17 x :=
  missing_iff check_611785c54e3e_17 x
example : tests check_611785c54e3e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立健全涉及碳酸钙产业发展相关政策跟踪落实制度，开展对碳酸钙产业发展促进工作情况的监督检查。
并列两项任务
-/
def check_611785c54e3e_24 : Rule := ⟨"市、县（区）人民政府", "建立健全涉及碳酸钙产业发展相关政策跟踪落实制度", "开展对碳酸钙产业发展促进工作情况的监督检查", []⟩
theorem rule_611785c54e3e_24 (x : Record) :
    review check_611785c54e3e_24 x = .missing ↔ gap check_611785c54e3e_24 x :=
  missing_iff check_611785c54e3e_24 x
example : tests check_611785c54e3e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十七条（节选）　市、县（区）人民政府应当制定秸秆综合利用工作方案，建立健全秸秆收集、贮存、运输和综合利用服务体系，推进秸秆肥料化、饲料化、燃料化、原料化和基料化利用。
并列三项任务
-/
def check_40c11a770837_17 : Rule := ⟨"市、县（区）人民政府", "制定秸秆综合利用工作方案", "建立健全秸秆收集、贮存、运输和综合利用服务体系", ["推进秸秆肥料化、饲料化、燃料化、原料化和基料化利用"]⟩
theorem rule_40c11a770837_17 (x : Record) :
    review check_40c11a770837_17 x = .missing ↔ gap check_40c11a770837_17 x :=
  missing_iff check_40c11a770837_17 x
example : tests check_40c11a770837_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十九条（节选）　市、县（区）人民政府应当推进秸秆综合利用示范项目建设，建立以市场为导向、秸秆利用企业为主体、农业生产经营组织和农民参与的秸秆综合利用机制。
并列两项任务
-/
def check_40c11a770837_19 : Rule := ⟨"市、县（区）人民政府", "推进秸秆综合利用示范项目建设", "建立以市场为导向、秸秆利用企业为主体、农业生产经营组织和农民参与的秸秆综合利用机制", []⟩
theorem rule_40c11a770837_19 (x : Record) :
    review check_40c11a770837_19 x = .missing ↔ gap check_40c11a770837_19 x :=
  missing_iff check_40c11a770837_19 x
example : tests check_40c11a770837_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第二十条（节选）　市、县（区）人民政府应当推进秸秆肥料化利用，鼓励、支持农业生产经营组织和农民采取科学还田、制作有机肥等方式，提高秸秆肥料化利用效率。
并列三项任务
-/
def check_40c11a770837_20 : Rule := ⟨"市、县（区）人民政府", "推进秸秆肥料化利用", "鼓励、支持农业生产经营组织和农民采取科学还田、制作有机肥等方式", ["提高秸秆肥料化利用效率"]⟩
theorem rule_40c11a770837_20 (x : Record) :
    review check_40c11a770837_20 x = .missing ↔ gap check_40c11a770837_20 x :=
  missing_iff check_40c11a770837_20 x
example : tests check_40c11a770837_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第二十一条（节选）　市、县（区）人民政府应当支持开展秸秆饲料化技术研究开发，引导秸秆饲料加工企业和养殖场（户）等开发利用秸秆饲料。
并列两项任务
-/
def check_40c11a770837_21 : Rule := ⟨"市、县（区）人民政府", "支持开展秸秆饲料化技术研究开发", "引导秸秆饲料加工企业和养殖场（户）等开发利用秸秆饲料", []⟩
theorem rule_40c11a770837_21 (x : Record) :
    review check_40c11a770837_21 x = .missing ↔ gap check_40c11a770837_21 x :=
  missing_iff check_40c11a770837_21 x
example : tests check_40c11a770837_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第二十二条（节选）　市、县（区）人民政府应当支持发展秸秆基料化利用项目，引导农业生产经营组织和农民发展以秸秆为基料的食用菌生产、秸秆育苗等产业。
并列两项任务
-/
def check_40c11a770837_22 : Rule := ⟨"市、县（区）人民政府", "支持发展秸秆基料化利用项目", "引导农业生产经营组织和农民发展以秸秆为基料的食用菌生产、秸秆育苗等产业", []⟩
theorem rule_40c11a770837_22 (x : Record) :
    review check_40c11a770837_22 x = .missing ↔ gap check_40c11a770837_22 x :=
  missing_iff check_40c11a770837_22 x
example : tests check_40c11a770837_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第三条（节选）　市和钟山县、富川瑶族自治县人民政府应当建立健全龟石水库饮用水水源保护联席会议制度和应急联动、联合执法等联防联控联治工作机制，协调解决饮用水水源保护的重大事项。
并列两项任务
-/
def check_9547c38a30c2_3 : Rule := ⟨"市和钟山县、富川瑶族自治县人民政府", "建立健全龟石水库饮用水水源保护联席会议制度和应急联动、联合执法等联防联控联治工作机制", "协调解决饮用水水源保护的重大事项", []⟩
theorem rule_9547c38a30c2_3 (x : Record) :
    review check_9547c38a30c2_3 x = .missing ↔ gap check_9547c38a30c2_3 x :=
  missing_iff check_9547c38a30c2_3 x
example : tests check_9547c38a30c2_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
