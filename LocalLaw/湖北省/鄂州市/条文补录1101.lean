import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第二十九条（节选）　市、区人民政府应当组织城市管理、自然资源和城乡建设、住房和城市更新、交通运输、生态环境、公安机关交通管理等主管部门建立健全建筑垃圾管理联合执法机制，依法查处违法行为。
并列两项任务
-/
def check_e953b6735b21_29 : Rule := ⟨"市、区人民政府", "组织城市管理、自然资源和城乡建设、住房和城市更新、交通运输、生态环境、公安机关交通管理等主管部门建立健全建筑垃圾管理联合执法机制", "依法查处违法行为", []⟩
theorem rule_e953b6735b21_29 (x : Record) :
    review check_e953b6735b21_29 x = .missing ↔ gap check_e953b6735b21_29 x :=
  missing_iff check_e953b6735b21_29 x
example : tests check_e953b6735b21_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第二十条（节选）　市、区人民政府应当组织生态环境、自然资源和城乡建设等主管部门建立扬尘污染环境监测网络，加强对扬尘污染的实时监测和数据分析。
并列两项任务
-/
def check_07c1cb5ad336_20 : Rule := ⟨"市、区人民政府", "组织生态环境、自然资源和城乡建设等主管部门建立扬尘污染环境监测网络", "加强对扬尘污染的实时监测和数据分析", []⟩
theorem rule_07c1cb5ad336_20 (x : Record) :
    review check_07c1cb5ad336_20 x = .missing ↔ gap check_07c1cb5ad336_20 x :=
  missing_iff check_07c1cb5ad336_20 x
example : tests check_07c1cb5ad336_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第三条（节选）　市、区（开发区）人民政府（管委会）及其有关部门应当建立、健全文明行为激励机制，完善道德模范等荣誉表彰和礼遇办法。
并列两项任务
-/
def check_abfb1bdaf2ed_3 : Rule := ⟨"市、区（开发区）人民政府（管委会）及其有关部门", "建立、健全文明行为激励机制", "完善道德模范等荣誉表彰和礼遇办法", []⟩
theorem rule_abfb1bdaf2ed_3 (x : Record) :
    review check_abfb1bdaf2ed_3 x = .missing ↔ gap check_abfb1bdaf2ed_3 x :=
  missing_iff check_abfb1bdaf2ed_3 x
example : tests check_abfb1bdaf2ed_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第二十一条（节选）　城市管理、城乡建设、环境保护、水务等行政主管部门应当及时制止城乡建设和管理中的不文明行为，依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气等违法行为。
并列两项任务
-/
def check_abfb1bdaf2ed_21 : Rule := ⟨"城市管理、城乡建设、环境保护、水务等行政主管部门", "及时制止城乡建设和管理中的不文明行为", "依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气等违法行为", []⟩
theorem rule_abfb1bdaf2ed_21 (x : Record) :
    review check_abfb1bdaf2ed_21 x = .missing ↔ gap check_abfb1bdaf2ed_21 x :=
  missing_iff check_abfb1bdaf2ed_21 x
example : tests check_abfb1bdaf2ed_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第二十三条（节选）　工商行政管理、食品药品监管、质量监督、物价、商务、旅游等行政主管部门应当加强协调配合，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
并列四项任务
-/
def check_abfb1bdaf2ed_23 : Rule := ⟨"工商行政管理、食品药品监管、质量监督、物价、商务、旅游等行政主管部门", "加强协调配合", "及时处理投诉、举报", ["制止不文明经营行为", "依法查处欺诈消费者等违法经营行为"]⟩
theorem rule_abfb1bdaf2ed_23 (x : Record) :
    review check_abfb1bdaf2ed_23 x = .missing ↔ gap check_abfb1bdaf2ed_23 x :=
  missing_iff check_abfb1bdaf2ed_23 x
example : tests check_abfb1bdaf2ed_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十一条（节选）　物流发展、发展改革、交通运输、邮政管理等部门应当推动低空物流发展，建立多层次低空物流枢纽体系。
并列两项任务
-/
def check_f56d63836b01_11 : Rule := ⟨"物流发展、发展改革、交通运输、邮政管理等部门", "推动低空物流发展", "建立多层次低空物流枢纽体系", []⟩
theorem rule_f56d63836b01_11 (x : Record) :
    review check_f56d63836b01_11 x = .missing ↔ gap check_f56d63836b01_11 x :=
  missing_iff check_f56d63836b01_11 x
example : tests check_f56d63836b01_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十七条（节选）　市、区人民政府应当支持物流企业品牌建设，鼓励企业申报认证省、国家等级企业。
并列两项任务
-/
def check_f56d63836b01_17 : Rule := ⟨"市、区人民政府", "支持物流企业品牌建设", "鼓励企业申报认证省、国家等级企业", []⟩
theorem rule_f56d63836b01_17 (x : Record) :
    review check_f56d63836b01_17 x = .missing ↔ gap check_f56d63836b01_17 x :=
  missing_iff check_f56d63836b01_17 x
example : tests check_f56d63836b01_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十八条（节选）　市、区人民政府应当支持物流企业在本市设立总部，完善货物集散、存储、转运等多种功能，优化物流组织模式，提高运营效率。
并列四项任务
-/
def check_f56d63836b01_18 : Rule := ⟨"市、区人民政府", "支持物流企业在本市设立总部", "完善货物集散、存储、转运等多种功能", ["优化物流组织模式", "提高运营效率"]⟩
theorem rule_f56d63836b01_18 (x : Record) :
    review check_f56d63836b01_18 x = .missing ↔ gap check_f56d63836b01_18 x :=
  missing_iff check_f56d63836b01_18 x
example : tests check_f56d63836b01_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二十七条（节选）　市、区人民政府应当加强长港河水生生物资源保护，完善长江与梁子湖之间鱼类洄游通道功能，采取增殖放流等措施，维护水生生物多样性。
并列四项任务
-/
def check_749cfb72197b_27 : Rule := ⟨"市、区人民政府", "加强长港河水生生物资源保护", "完善长江与梁子湖之间鱼类洄游通道功能", ["采取增殖放流等措施", "维护水生生物多样性"]⟩
theorem rule_749cfb72197b_27 (x : Record) :
    review check_749cfb72197b_27 x = .missing ↔ gap check_749cfb72197b_27 x :=
  missing_iff check_749cfb72197b_27 x
example : tests check_749cfb72197b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十一条（节选）　市、区人民政府应当建立部门联合执法机制，明确联合执法任务、联合执法频率、牵头单位职责等内容。
并列两项任务
-/
def check_749cfb72197b_31 : Rule := ⟨"市、区人民政府", "建立部门联合执法机制", "明确联合执法任务、联合执法频率、牵头单位职责等内容", []⟩
theorem rule_749cfb72197b_31 (x : Record) :
    review check_749cfb72197b_31 x = .missing ↔ gap check_749cfb72197b_31 x :=
  missing_iff check_749cfb72197b_31 x
example : tests check_749cfb72197b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
