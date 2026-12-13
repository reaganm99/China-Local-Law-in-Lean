import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十九条（节选）　文职辅警协助开展下列工作：（一）文书助理、档案管理、接线查询、窗口服务、证件办理、证件制作、信息采集与录入等工作；
列举首项与共同条件之按项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8259e09b21f0_19 : Rule :=
  ⟨"文职辅警协助开展下列工作：", .task, ["文书助理、档案管理、接线查询、窗口服务、证件办理、证件制作、信息采集与录入等工作；"]⟩
theorem rule_8259e09b21f0_19 (e : Evidence) :
    review check_8259e09b21f0_19 1 e = positive check_8259e09b21f0_19.mode ↔
    e.scope check_8259e09b21f0_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8259e09b21f0_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8259e09b21f0_19 1 e
set_option maxRecDepth 4096 in
example : tests check_8259e09b21f0_19 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8259e09b21f0_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第七条（节选）　承担地震安全性评价的单位或者机构应当具备下列条件：\（一）具有独立法人资格；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7fb85d647a08_7 : Rule :=
  ⟨"承担地震安全性评价的单位或者机构应当具备下列条件：", .duty, ["具有独立法人资格；"]⟩
theorem rule_7fb85d647a08_7 (e : Evidence) :
    review check_7fb85d647a08_7 1 e = positive check_7fb85d647a08_7.mode ↔
    e.scope check_7fb85d647a08_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fb85d647a08_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7fb85d647a08_7 1 e
set_option maxRecDepth 4096 in
example : tests check_7fb85d647a08_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7fb85d647a08_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三十九条（节选）　教师不得有下列行为：\（一）未经教育行政部门同意，擅自在社会办学机构兼职、兼课；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_824ff4829c3a_39 : Rule :=
  ⟨"教师不得有下列行为：", .ban, ["未经教育行政部门同意，擅自在社会办学机构兼职、兼课；"]⟩
theorem rule_824ff4829c3a_39 (e : Evidence) :
    review check_824ff4829c3a_39 1 e = positive check_824ff4829c3a_39.mode ↔
    e.scope check_824ff4829c3a_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_824ff4829c3a_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_824ff4829c3a_39 1 e
set_option maxRecDepth 4096 in
example : tests check_824ff4829c3a_39 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_824ff4829c3a_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第四十二条（节选）　学校和教师应当创新教学方法，开足开齐课时，保证达到国家规定的教育教学基本质量要求，并不得有下列行为：\（一）擅自减少或者增加课时；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_824ff4829c3a_42 : Rule :=
  ⟨"学校和教师应当创新教学方法，开足开齐课时，保证达到国家规定的教育教学基本质量要求，并不得有下列行为：", .includeItem, ["擅自减少或者增加课时；"]⟩
theorem rule_824ff4829c3a_42 (e : Evidence) :
    review check_824ff4829c3a_42 1 e = positive check_824ff4829c3a_42.mode ↔
    e.scope check_824ff4829c3a_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_824ff4829c3a_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_824ff4829c3a_42 1 e
set_option maxRecDepth 4096 in
example : tests check_824ff4829c3a_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_824ff4829c3a_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十九条（节选）　修建直接为草原保护和畜牧业生产服务的工程设施使用草原的，依照下列规定的权限办理审批：（一）七十公顷以上的，由省人民政府林业草原主管部门审批；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d4ff5d87c899_39 : Rule :=
  ⟨"修建直接为草原保护和畜牧业生产服务的工程设施使用草原的，依照下列规定的权限办理审批：", .standard, ["七十公顷以上的，由省人民政府林业草原主管部门审批；"]⟩
theorem rule_d4ff5d87c899_39 (e : Evidence) :
    review check_d4ff5d87c899_39 1 e = positive check_d4ff5d87c899_39.mode ↔
    e.scope check_d4ff5d87c899_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4ff5d87c899_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d4ff5d87c899_39 1 e
set_option maxRecDepth 4096 in
example : tests check_d4ff5d87c899_39 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d4ff5d87c899_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五十五条（节选）　县级以上人民政府林业草原主管部门和草原监督管理机构的职责是：\（一）宣传贯彻草原法律、法规和规章，监督检查草原法律、法规和规章的贯彻执行；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d4ff5d87c899_55 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门和草原监督管理机构的职责是：", .includeItem, ["宣传贯彻草原法律、法规和规章，监督检查草原法律、法规和规章的贯彻执行；"]⟩
theorem rule_d4ff5d87c899_55 (e : Evidence) :
    review check_d4ff5d87c899_55 1 e = positive check_d4ff5d87c899_55.mode ↔
    e.scope check_d4ff5d87c899_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4ff5d87c899_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d4ff5d87c899_55 1 e
set_option maxRecDepth 4096 in
example : tests check_d4ff5d87c899_55 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d4ff5d87c899_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五十六条（节选）　草原监督检查人员履行监督检查职责时，有权采取以下措施：\（一）要求被检查单位或者个人提供相关的文件和资料，进行查阅或者复制；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d4ff5d87c899_56 : Rule :=
  ⟨"草原监督检查人员履行监督检查职责时，有权采取以下措施：", .includeItem, ["要求被检查单位或者个人提供相关的文件和资料，进行查阅或者复制；"]⟩
theorem rule_d4ff5d87c899_56 (e : Evidence) :
    review check_d4ff5d87c899_56 1 e = positive check_d4ff5d87c899_56.mode ↔
    e.scope check_d4ff5d87c899_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4ff5d87c899_56 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d4ff5d87c899_56 1 e
set_option maxRecDepth 4096 in
example : tests check_d4ff5d87c899_56 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d4ff5d87c899_56 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第五条（节选）　生产经营清真食品的企业，除具备有关法律、法规对食品生产经营所规定的条件外，必须具备下列条件：\（一）企业生产经营过程中有清真饮食习惯的少数民族人员进行监管；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f4a70640f0d7_5 : Rule :=
  ⟨"生产经营清真食品的企业，除具备有关法律、法规对食品生产经营所规定的条件外，必须具备下列条件：", .duty, ["企业生产经营过程中有清真饮食习惯的少数民族人员进行监管；"]⟩
theorem rule_f4a70640f0d7_5 (e : Evidence) :
    review check_f4a70640f0d7_5 1 e = positive check_f4a70640f0d7_5.mode ↔
    e.scope check_f4a70640f0d7_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4a70640f0d7_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f4a70640f0d7_5 1 e
set_option maxRecDepth 4096 in
example : tests check_f4a70640f0d7_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f4a70640f0d7_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第九条（节选）　申请从事客运经营，应当依法向工商行政管理机关办理有关登记手续后，按照下列规定提出申请并提交符合本条例第八条规定条件的相关材料：\（一）在县级行政区域内从事客运经营，向当地运管机构提出申请；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b44766a6920_9 : Rule :=
  ⟨"申请从事客运经营，应当依法向工商行政管理机关办理有关登记手续后，按照下列规定提出申请并提交符合本条例第八条规定条件的相关材料：", .duty, ["在县级行政区域内从事客运经营，向当地运管机构提出申请；"]⟩
theorem rule_2b44766a6920_9 (e : Evidence) :
    review check_2b44766a6920_9 1 e = positive check_2b44766a6920_9.mode ↔
    e.scope check_2b44766a6920_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b44766a6920_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b44766a6920_9 1 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b44766a6920_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十二条（节选）　客运班线实行分类管理，从事客运经营的车辆技术要求、车辆类型等级应当符合国家道路运输管理的行业规定，车辆数应当符合下列规定：\（一）经营一类、二类客运班线的经营者应当自有营运客车三十五辆以上；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b44766a6920_12 : Rule :=
  ⟨"客运班线实行分类管理，从事客运经营的车辆技术要求、车辆类型等级应当符合国家道路运输管理的行业规定，车辆数应当符合下列规定：", .duty, ["经营一类、二类客运班线的经营者应当自有营运客车三十五辆以上；"]⟩
theorem rule_2b44766a6920_12 (e : Evidence) :
    review check_2b44766a6920_12 1 e = positive check_2b44766a6920_12.mode ↔
    e.scope check_2b44766a6920_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b44766a6920_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b44766a6920_12 1 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b44766a6920_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十二条（节选）　申请从事货运经营，应当具备《道路运输条例》第二十一条规定的准入条件，并提供下列材料：\（一）道路货物运输经营申请表；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b44766a6920_22 : Rule :=
  ⟨"申请从事货运经营，应当具备《道路运输条例》第二十一条规定的准入条件，并提供下列材料：", .duty, ["道路货物运输经营申请表；"]⟩
theorem rule_2b44766a6920_22 (e : Evidence) :
    review check_2b44766a6920_22 1 e = positive check_2b44766a6920_22.mode ↔
    e.scope check_2b44766a6920_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b44766a6920_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b44766a6920_22 1 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b44766a6920_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十三条（节选）　申请从事货运经营，应当依法向工商行政管理机关办理有关登记手续后，按照下列规定提出申请并提交符合本条例第二十二条规定条件的相关材料：\（一）从事危险货物运输以外货运经营的，向县级人民政府运管机构提出申请；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b44766a6920_23 : Rule :=
  ⟨"申请从事货运经营，应当依法向工商行政管理机关办理有关登记手续后，按照下列规定提出申请并提交符合本条例第二十二条规定条件的相关材料：", .duty, ["从事危险货物运输以外货运经营的，向县级人民政府运管机构提出申请；"]⟩
theorem rule_2b44766a6920_23 (e : Evidence) :
    review check_2b44766a6920_23 1 e = positive check_2b44766a6920_23.mode ↔
    e.scope check_2b44766a6920_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b44766a6920_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b44766a6920_23 1 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b44766a6920_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十三条（节选）　违反本条例规定有下列行为之一的，由运管机构责令改正，处一百元以上三百元以下的罚款：\（一）客运班车不按规定悬挂或者张贴线路标志牌、里程票价表的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b44766a6920_63 : Rule :=
  ⟨"违反本条例规定有下列行为之一的，由运管机构责令改正，处一百元以上三百元以下的罚款：", .includeItem, ["客运班车不按规定悬挂或者张贴线路标志牌、里程票价表的；"]⟩
theorem rule_2b44766a6920_63 (e : Evidence) :
    review check_2b44766a6920_63 1 e = positive check_2b44766a6920_63.mode ↔
    e.scope check_2b44766a6920_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b44766a6920_63 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b44766a6920_63 1 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_63 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b44766a6920_63 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十二条（节选）　高速公路经营者及其工作人员不得有下列行为:\（一）擅自设立收费项目、提高收费标准和扩大收费范围；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_32250ed8d37c_32 : Rule :=
  ⟨"高速公路经营者及其工作人员不得有下列行为:", .ban, ["擅自设立收费项目、提高收费标准和扩大收费范围；"]⟩
theorem rule_32250ed8d37c_32 (e : Evidence) :
    review check_32250ed8d37c_32 1 e = positive check_32250ed8d37c_32.mode ↔
    e.scope check_32250ed8d37c_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32250ed8d37c_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_32250ed8d37c_32 1 e
set_option maxRecDepth 4096 in
example : tests check_32250ed8d37c_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_32250ed8d37c_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
