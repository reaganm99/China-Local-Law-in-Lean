import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第五条（节选）　村民委员会应当制定本村环境卫生综合治理办法，组织村民参与农村环境卫生综合治理的项目建设、管理和监督，组织本区域内单位和个人做好环境卫生综合治理工作。
并列三项任务
-/
def check_d2161f2e7789_5 : Rule := ⟨"村民委员会", "制定本村环境卫生综合治理办法", "组织村民参与农村环境卫生综合治理的项目建设、管理和监督", ["组织本区域内单位和个人做好环境卫生综合治理工作"]⟩
theorem rule_d2161f2e7789_5 (x : Record) :
    review check_d2161f2e7789_5 x = .missing ↔ gap check_d2161f2e7789_5 x :=
  missing_iff check_d2161f2e7789_5 x
example : tests check_d2161f2e7789_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第七条（节选）　各级人民政府以及有关国家机关、团体、企业事业单位、村民委员会应当加强农村环境卫生综合治理的宣传教育，鼓励和引导村民参与农村环境卫生综合治理活动。
并列两项任务
-/
def check_d2161f2e7789_7 : Rule := ⟨"各级人民政府以及有关国家机关、团体、企业事业单位、村民委员会", "加强农村环境卫生综合治理的宣传教育", "鼓励和引导村民参与农村环境卫生综合治理活动", []⟩
theorem rule_d2161f2e7789_7 (x : Record) :
    review check_d2161f2e7789_7 x = .missing ↔ gap check_d2161f2e7789_7 x :=
  missing_iff check_d2161f2e7789_7 x
example : tests check_d2161f2e7789_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十条（节选）　市、县（市、区）人民政府应当采取先建后补、以奖代补等方式，引导农民自愿进行农村厕所建设改造。
并列两项任务
-/
def check_d2161f2e7789_30 : Rule := ⟨"市、县（市、区）人民政府", "采取先建后补、以奖代补等方式", "引导农民自愿进行农村厕所建设改造", []⟩
theorem rule_d2161f2e7789_30 (x : Record) :
    review check_d2161f2e7789_30 x = .missing ↔ gap check_d2161f2e7789_30 x :=
  missing_iff check_d2161f2e7789_30 x
example : tests check_d2161f2e7789_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第二十二条（节选）　市、县（市、区）住房和城乡建设、自然资源等主管部门应当引导建筑师、规划师等专家和技术骨干对农村自建房屋质量实施义务指导，提升农村自建房屋安全性和建筑品质。
并列两项任务
-/
def check_78ea5423b7fe_22 : Rule := ⟨"市、县（市、区）住房和城乡建设、自然资源等主管部门", "引导建筑师、规划师等专家和技术骨干对农村自建房屋质量实施义务指导", "提升农村自建房屋安全性和建筑品质", []⟩
theorem rule_78ea5423b7fe_22 (x : Record) :
    review check_78ea5423b7fe_22 x = .missing ↔ gap check_78ea5423b7fe_22 x :=
  missing_iff check_78ea5423b7fe_22 x
example : tests check_78ea5423b7fe_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展农村房屋建设技术与质量的普及宣传，提高村民依法建房意识。
并列两项任务
-/
def check_78ea5423b7fe_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "组织开展农村房屋建设技术与质量的普及宣传", "提高村民依法建房意识", []⟩
theorem rule_78ea5423b7fe_23 (x : Record) :
    review check_78ea5423b7fe_23 x = .missing ↔ gap check_78ea5423b7fe_23 x :=
  missing_iff check_78ea5423b7fe_23 x
example : tests check_78ea5423b7fe_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第五条（节选）　市、县（市、区）人民政府及其部门应当加强国家湿地公园保护宣传教育，提高全社会的国家湿地公园保护意识。
并列两项任务
-/
def check_0cf21354c052_5 : Rule := ⟨"市、县（市、区）人民政府及其部门", "加强国家湿地公园保护宣传教育", "提高全社会的国家湿地公园保护意识", []⟩
theorem rule_0cf21354c052_5 (x : Record) :
    review check_0cf21354c052_5 x = .missing ↔ gap check_0cf21354c052_5 x :=
  missing_iff check_0cf21354c052_5 x
example : tests check_0cf21354c052_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十九条（节选）　市、县（市、区）人民政府及其部门应当加强城市生活垃圾分类管理和源头减量的宣传教育，普及生活垃圾分类知识，引导公众养成生活垃圾分类习惯。
并列三项任务
-/
def check_fd6de7a768f1_19 : Rule := ⟨"市、县（市、区）人民政府及其部门", "加强城市生活垃圾分类管理和源头减量的宣传教育", "普及生活垃圾分类知识", ["引导公众养成生活垃圾分类习惯"]⟩
theorem rule_fd6de7a768f1_19 (x : Record) :
    review check_fd6de7a768f1_19 x = .missing ↔ gap check_fd6de7a768f1_19 x :=
  missing_iff check_fd6de7a768f1_19 x
example : tests check_fd6de7a768f1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十条（节选）　工会、共青团、妇联等群团组织应当发挥各自优势，组织开展城市生活垃圾分类的宣传动员，推动全社会共同参与生活垃圾分类工作。
并列三项任务
-/
def check_fd6de7a768f1_20 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自优势", "组织开展城市生活垃圾分类的宣传动员", ["推动全社会共同参与生活垃圾分类工作"]⟩
theorem rule_fd6de7a768f1_20 (x : Record) :
    review check_fd6de7a768f1_20 x = .missing ↔ gap check_fd6de7a768f1_20 x :=
  missing_iff check_fd6de7a768f1_20 x
example : tests check_fd6de7a768f1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第八条（节选）　市、县（市、区）人民政府及有关部门应当鼓励和支持大气污染防治的科学技术研究，推广先进实用的大气污染防治技术和装备。
并列两项任务
-/
def check_d442be7e0010_8 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "鼓励和支持大气污染防治的科学技术研究", "推广先进实用的大气污染防治技术和装备", []⟩
theorem rule_d442be7e0010_8 (x : Record) :
    review check_d442be7e0010_8 x = .missing ↔ gap check_d442be7e0010_8 x :=
  missing_iff check_d442be7e0010_8 x
example : tests check_d442be7e0010_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立并逐步完善民用优质煤炭采购、储存、供应机制，保障民用优质煤供应。
并列两项任务
-/
def check_d442be7e0010_22 : Rule := ⟨"市、县（市、区）人民政府", "建立并逐步完善民用优质煤炭采购、储存、供应机制", "保障民用优质煤供应", []⟩
theorem rule_d442be7e0010_22 (x : Record) :
    review check_d442be7e0010_22 x = .missing ↔ gap check_d442be7e0010_22 x :=
  missing_iff check_d442be7e0010_22 x
example : tests check_d442be7e0010_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十七条（节选）　市、县（市、区）人民政府农业农村、林业和草原等主管部门和乡（镇）人民政府应当推广高效、低毒、低残留的农药和有机肥以及缓控释肥技术，引导农业生产经营者科学使用农药、化肥。
并列两项任务
-/
def check_d442be7e0010_47 : Rule := ⟨"市、县（市、区）人民政府农业农村、林业和草原等主管部门和乡（镇）人民政府", "推广高效、低毒、低残留的农药和有机肥以及缓控释肥技术", "引导农业生产经营者科学使用农药、化肥", []⟩
theorem rule_d442be7e0010_47 (x : Record) :
    review check_d442be7e0010_47 x = .missing ↔ gap check_d442be7e0010_47 x :=
  missing_iff check_d442be7e0010_47 x
example : tests check_d442be7e0010_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十三条（节选）　市、区域内县级人民政府应当组织推进固沟保塬治理、小流域综合治理、坡耕地综合治理、适地植被建设等水土保持重点工程，加强塬面耕地耕作层保护和多沙粗沙区治理。
并列两项任务
-/
def check_0653bb47e2a6_13 : Rule := ⟨"市、区域内县级人民政府", "组织推进固沟保塬治理、小流域综合治理、坡耕地综合治理、适地植被建设等水土保持重点工程", "加强塬面耕地耕作层保护和多沙粗沙区治理", []⟩
theorem rule_0653bb47e2a6_13 (x : Record) :
    review check_0653bb47e2a6_13 x = .missing ↔ gap check_0653bb47e2a6_13 x :=
  missing_iff check_0653bb47e2a6_13 x
example : tests check_0653bb47e2a6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十六条（节选）　市、区域内县级人民政府应当组织开展退化农用地生态修复，实施高标准农田建设、中低产田改造等提质增效工程。
并列两项任务
-/
def check_0653bb47e2a6_16 : Rule := ⟨"市、区域内县级人民政府", "组织开展退化农用地生态修复", "实施高标准农田建设、中低产田改造等提质增效工程", []⟩
theorem rule_0653bb47e2a6_16 (x : Record) :
    review check_0653bb47e2a6_16 x = .missing ↔ gap check_0653bb47e2a6_16 x :=
  missing_iff check_0653bb47e2a6_16 x
example : tests check_0653bb47e2a6_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十八条（节选）　市、区域内县级人民政府应当加强河流水资源保护，组织开展河道生态修复和水环境治理工程。
并列两项任务
-/
def check_0653bb47e2a6_18 : Rule := ⟨"市、区域内县级人民政府", "加强河流水资源保护", "组织开展河道生态修复和水环境治理工程", []⟩
theorem rule_0653bb47e2a6_18 (x : Record) :
    review check_0653bb47e2a6_18 x = .missing ↔ gap check_0653bb47e2a6_18 x :=
  missing_iff check_0653bb47e2a6_18 x
example : tests check_0653bb47e2a6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十九条（节选）　市、区域内县级人民政府应当建立健全森林生态保护制度，开展森林保护、修复、灾害防控以及资源监测管理，提升森林和草原生态屏障系统功能。
并列三项任务
-/
def check_0653bb47e2a6_19 : Rule := ⟨"市、区域内县级人民政府", "建立健全森林生态保护制度", "开展森林保护、修复、灾害防控以及资源监测管理", ["提升森林和草原生态屏障系统功能"]⟩
theorem rule_0653bb47e2a6_19 (x : Record) :
    review check_0653bb47e2a6_19 x = .missing ↔ gap check_0653bb47e2a6_19 x :=
  missing_iff check_0653bb47e2a6_19 x
example : tests check_0653bb47e2a6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二十二条（节选）　市、区域内县级人民政府应当加强对生产矿山和在建矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任，组织开展历史遗留矿山生态修复工作。
并列三项任务
-/
def check_0653bb47e2a6_22 : Rule := ⟨"市、区域内县级人民政府", "加强对生产矿山和在建矿山的监督管理", "督促采矿权人履行矿山污染防治和生态修复责任", ["组织开展历史遗留矿山生态修复工作"]⟩
theorem rule_0653bb47e2a6_22 (x : Record) :
    review check_0653bb47e2a6_22 x = .missing ↔ gap check_0653bb47e2a6_22 x :=
  missing_iff check_0653bb47e2a6_22 x
example : tests check_0653bb47e2a6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二十五条（节选）　市、区域内县级人民政府应当加强工业污染综合治理，推动企业开展清洁生产。
并列两项任务
-/
def check_0653bb47e2a6_25 : Rule := ⟨"市、区域内县级人民政府", "加强工业污染综合治理", "推动企业开展清洁生产", []⟩
theorem rule_0653bb47e2a6_25 (x : Record) :
    review check_0653bb47e2a6_25 x = .missing ↔ gap check_0653bb47e2a6_25 x :=
  missing_iff check_0653bb47e2a6_25 x
example : tests check_0653bb47e2a6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二十七条（节选）　市、区域内县级人民政府应当统筹建设城乡生活垃圾分类投放、分类收集、分类运输、分类处理系统，提高生活垃圾回收利用率。
并列两项任务
-/
def check_0653bb47e2a6_27 : Rule := ⟨"市、区域内县级人民政府", "统筹建设城乡生活垃圾分类投放、分类收集、分类运输、分类处理系统", "提高生活垃圾回收利用率", []⟩
theorem rule_0653bb47e2a6_27 (x : Record) :
    review check_0653bb47e2a6_27 x = .missing ↔ gap check_0653bb47e2a6_27 x :=
  missing_iff check_0653bb47e2a6_27 x
example : tests check_0653bb47e2a6_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第三十五条（节选）　市、区域内县级人民政府及其有关部门应当定期组织晋西太德塬区域土地、水流、森林等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价，建立资源环境承载能力监测预警机制。
并列四项任务
-/
def check_0653bb47e2a6_35 : Rule := ⟨"市、区域内县级人民政府及其有关部门", "定期组织晋西太德塬区域土地、水流、森林等自然资源状况调查", "建立自然资源基础数据库", ["开展资源环境承载能力评价", "建立资源环境承载能力监测预警机制"]⟩
theorem rule_0653bb47e2a6_35 (x : Record) :
    review check_0653bb47e2a6_35 x = .missing ↔ gap check_0653bb47e2a6_35 x :=
  missing_iff check_0653bb47e2a6_35 x
example : tests check_0653bb47e2a6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立完善的民用优质煤采购、储存、供应机制，设立优质煤配送中心，保障居民生活采暖优质煤供应。
并列三项任务
-/
def check_80641606b31d_19 : Rule := ⟨"市、县（市、区）人民政府", "建立完善的民用优质煤采购、储存、供应机制", "设立优质煤配送中心", ["保障居民生活采暖优质煤供应"]⟩
theorem rule_80641606b31d_19 (x : Record) :
    review check_80641606b31d_19 x = .missing ↔ gap check_80641606b31d_19 x :=
  missing_iff check_80641606b31d_19 x
example : tests check_80641606b31d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当组织开展红色文化资源理论研究和宣传，提高全社会红色文化资源保护传承意识。
并列两项任务
-/
def check_91d93685b12e_22 : Rule := ⟨"市、县（市、区）人民政府", "组织开展红色文化资源理论研究和宣传", "提高全社会红色文化资源保护传承意识", []⟩
theorem rule_91d93685b12e_22 (x : Record) :
    review check_91d93685b12e_22 x = .missing ↔ gap check_91d93685b12e_22 x :=
  missing_iff check_91d93685b12e_22 x
example : tests check_91d93685b12e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当组织开展饮用水水源保护的宣传教育，普及饮用水水源保护法律、法规和科学知识，提高公众参与饮用水水源保护的意识和能力。
并列三项任务
-/
def check_95c4083e6d74_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "组织开展饮用水水源保护的宣传教育", "普及饮用水水源保护法律、法规和科学知识", ["提高公众参与饮用水水源保护的意识和能力"]⟩
theorem rule_95c4083e6d74_7 (x : Record) :
    review check_95c4083e6d74_7 x = .missing ↔ gap check_95c4083e6d74_7 x :=
  missing_iff check_95c4083e6d74_7 x
example : tests check_95c4083e6d74_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十五条（节选）　市、县（市、区）人民政府应当建设备用饮用水水源，保障应急饮用水供应。
并列两项任务
-/
def check_95c4083e6d74_15 : Rule := ⟨"市、县（市、区）人民政府", "建设备用饮用水水源", "保障应急饮用水供应", []⟩
theorem rule_95c4083e6d74_15 (x : Record) :
    review check_95c4083e6d74_15 x = .missing ↔ gap check_95c4083e6d74_15 x :=
  missing_iff check_95c4083e6d74_15 x
example : tests check_95c4083e6d74_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强饮用水水源保护区以及周边的环境综合整治，编制乡镇和农村污水处理、垃圾处理专项规划。
并列两项任务
-/
def check_95c4083e6d74_30 : Rule := ⟨"市、县（市、区）人民政府", "加强饮用水水源保护区以及周边的环境综合整治", "编制乡镇和农村污水处理、垃圾处理专项规划", []⟩
theorem rule_95c4083e6d74_30 (x : Record) :
    review check_95c4083e6d74_30 x = .missing ↔ gap check_95c4083e6d74_30 x :=
  missing_iff check_95c4083e6d74_30 x
example : tests check_95c4083e6d74_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十五条（节选）　饮用水水源保护区内的单位应当编制本单位突发水污染事故应急方案，定期开展应急演练。
并列两项任务
-/
def check_95c4083e6d74_35 : Rule := ⟨"饮用水水源保护区内的单位", "编制本单位突发水污染事故应急方案", "定期开展应急演练", []⟩
theorem rule_95c4083e6d74_35 (x : Record) :
    review check_95c4083e6d74_35 x = .missing ↔ gap check_95c4083e6d74_35 x :=
  missing_iff check_95c4083e6d74_35 x
example : tests check_95c4083e6d74_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
