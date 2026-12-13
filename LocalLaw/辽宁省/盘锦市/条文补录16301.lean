import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十五条（节选）　下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原料，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石化、煤化工等含挥发性有机物原料的生产；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_cd7a6bbd4b11_25 : Rule :=
  ⟨"下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原料，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石化、煤化工等含挥发性有机物原料的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_cd7a6bbd4b11_25 (e : Evidence) (i : Position) :
    review check_cd7a6bbd4b11_25 e i = .listed ↔
    e.applies check_cd7a6bbd4b11_25 i (words check_cd7a6bbd4b11_25 i) = .yes ∧
    e.fact check_cd7a6bbd4b11_25 i (words check_cd7a6bbd4b11_25 i) = .yes :=
  positive_iff check_cd7a6bbd4b11_25 e i
example : tests check_cd7a6bbd4b11_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第五十四条（节选）　市、县（区）生态环境主管部门及其他负有监督管理职责的部门及其工作人员，有下列情形之一的，由上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任：（一）未按照规定制定、实施大气环境质量限期达标规划的；（二）未依法审批建设项目环境影响评价文件的；
按引导语核对前两项的归属
-/
def check_cd7a6bbd4b11_54 : Rule :=
  ⟨"市、县（区）生态环境主管部门及其他负有监督管理职责的部门及其工作人员，有下列情形之一的，由上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定制定、实施大气环境质量限期达标规划的", "未依法审批建设项目环境影响评价文件的"⟩
theorem rule_cd7a6bbd4b11_54 (e : Evidence) (i : Position) :
    review check_cd7a6bbd4b11_54 e i = .listed ↔
    e.applies check_cd7a6bbd4b11_54 i (words check_cd7a6bbd4b11_54 i) = .yes ∧
    e.fact check_cd7a6bbd4b11_54 i (words check_cd7a6bbd4b11_54 i) = .yes :=
  positive_iff check_cd7a6bbd4b11_54 e i
example : tests check_cd7a6bbd4b11_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第九条（节选）　倡导下列文明行为：（一）维护国家形象，维护社会稳定，接受爱国主义教育，抵制不良思想和腐朽文化；（二）尊重、关怀、礼遇军人、退役军人、军属及英雄烈士遗属；
按引导语核对前两项的归属
-/
def check_94ed7415319b_9 : Rule :=
  ⟨"倡导下列文明行为", .member, "维护国家形象，维护社会稳定，接受爱国主义教育，抵制不良思想和腐朽文化", "尊重、关怀、礼遇军人、退役军人、军属及英雄烈士遗属"⟩
theorem rule_94ed7415319b_9 (e : Evidence) (i : Position) :
    review check_94ed7415319b_9 e i = .listed ↔
    e.applies check_94ed7415319b_9 i (words check_94ed7415319b_9 i) = .yes ∧
    e.fact check_94ed7415319b_9 i (words check_94ed7415319b_9 i) = .yes :=
  positive_iff check_94ed7415319b_9 e i
example : tests check_94ed7415319b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十条（节选）　鼓励下列文明行为：（一）参与救灾、抢险、扶贫、济困、助残、救孤等社会公益或者慈善活动；（二）参与志愿服务活动；
按引导语核对前两项的归属
-/
def check_94ed7415319b_10 : Rule :=
  ⟨"鼓励下列文明行为", .member, "参与救灾、抢险、扶贫、济困、助残、救孤等社会公益或者慈善活动", "参与志愿服务活动"⟩
theorem rule_94ed7415319b_10 (e : Evidence) (i : Position) :
    review check_94ed7415319b_10 e i = .listed ↔
    e.applies check_94ed7415319b_10 i (words check_94ed7415319b_10 i) = .yes ∧
    e.fact check_94ed7415319b_10 i (words check_94ed7415319b_10 i) = .yes :=
  positive_iff check_94ed7415319b_10 e i
example : tests check_94ed7415319b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十三条（节选）　市、县（区）人民政府及有关部门应当科学规划、合理布局下列公共服务设施，保障文明行为促进工作的实施:（一）道路、桥梁和交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明和停车泊位等市政设施；
按引导语核对前两项的归属
-/
def check_94ed7415319b_13 : Rule :=
  ⟨"市、县（区）人民政府及有关部门应当科学规划、合理布局下列公共服务设施，保障文明行为促进工作的实施", .member, "道路、桥梁和交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明和停车泊位等市政设施"⟩
theorem rule_94ed7415319b_13 (e : Evidence) (i : Position) :
    review check_94ed7415319b_13 e i = .listed ↔
    e.applies check_94ed7415319b_13 i (words check_94ed7415319b_13 i) = .yes ∧
    e.fact check_94ed7415319b_13 i (words check_94ed7415319b_13 i) = .yes :=
  positive_iff check_94ed7415319b_13 e i
example : tests check_94ed7415319b_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第三十五条（节选）　市、区（县）相关部门做好下列工作：（一）城乡规划行政主管部门在规划许可、竣工验收过程中，应当对物业服务用房建筑面积、位置等作为规划设计指标进行审查；（二）国土资源行政主管部门负责在办理不动产登记时，注明物业服务用房建筑位置、面积等事项；
按引导语核对前两项的归属
-/
def check_7ec2117abf3f_35 : Rule :=
  ⟨"市、区（县）相关部门做好下列工作", .member, "城乡规划行政主管部门在规划许可、竣工验收过程中，应当对物业服务用房建筑面积、位置等作为规划设计指标进行审查", "国土资源行政主管部门负责在办理不动产登记时，注明物业服务用房建筑位置、面积等事项"⟩
theorem rule_7ec2117abf3f_35 (e : Evidence) (i : Position) :
    review check_7ec2117abf3f_35 e i = .listed ↔
    e.applies check_7ec2117abf3f_35 i (words check_7ec2117abf3f_35 i) = .yes ∧
    e.fact check_7ec2117abf3f_35 i (words check_7ec2117abf3f_35 i) = .yes :=
  positive_iff check_7ec2117abf3f_35 e i
example : tests check_7ec2117abf3f_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十二条（节选）　生活垃圾分类管理责任人应当遵守下列分类投放规定：（一）按照相关规范设置生活垃圾分类收集容器，保持齐全完好和整洁美观；定时清理垃圾收集点，保持周边环境整洁；（二）在显著位置设立公示牌，公示垃圾收集点地点、分类投放标准、管理责任人以及收集单位名称、联系人和联系方式；
按引导语核对前两项义务
-/
def check_89320eefb500_12 : Rule :=
  ⟨"生活垃圾分类管理责任人应当遵守下列分类投放规定", .must, "按照相关规范设置生活垃圾分类收集容器，保持齐全完好和整洁美观；定时清理垃圾收集点，保持周边环境整洁", "在显著位置设立公示牌，公示垃圾收集点地点、分类投放标准、管理责任人以及收集单位名称、联系人和联系方式"⟩
theorem rule_89320eefb500_12 (e : Evidence) (i : Position) :
    review check_89320eefb500_12 e i = .fulfilled ↔
    e.applies check_89320eefb500_12 i (words check_89320eefb500_12 i) = .yes ∧
    e.fact check_89320eefb500_12 i (words check_89320eefb500_12 i) = .yes :=
  positive_iff check_89320eefb500_12 e i
example : tests check_89320eefb500_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
