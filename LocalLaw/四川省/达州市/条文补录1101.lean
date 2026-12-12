import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十九条（节选）　村民委员会应当加强消防管理和宣传教育，完善消防制度，开展消防安全巡查和检查，做好群众性自防自救工作。
并列四项任务
-/
def check_d2db3588535e_29 : Rule := ⟨"村民委员会", "加强消防管理和宣传教育", "完善消防制度", ["开展消防安全巡查和检查", "做好群众性自防自救工作"]⟩
theorem rule_d2db3588535e_29 (x : Record) :
    review check_d2db3588535e_29 x = .missing ↔ gap check_d2db3588535e_29 x :=
  missing_iff check_d2db3588535e_29 x
example : tests check_d2db3588535e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十六条（节选）　市、县级人民政府应当推动智慧农贸市场建设，建立农贸市场智慧监管平台。
并列两项任务
-/
def check_f239a5ad7142_26 : Rule := ⟨"市、县级人民政府", "推动智慧农贸市场建设", "建立农贸市场智慧监管平台", []⟩
theorem rule_f239a5ad7142_26 (x : Record) :
    review check_f239a5ad7142_26 x = .missing ↔ gap check_f239a5ad7142_26 x :=
  missing_iff check_f239a5ad7142_26 x
example : tests check_f239a5ad7142_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十七条（节选）　市、县级人民政府应当推广新技术、新能源、新装备，加强城市公共汽车客运智能化建设，推进物联网、大数据、移动互联网等现代信息技术在城市公共汽车客运运营、服务和管理方面的应用。
并列三项任务
-/
def check_a1349aab887a_17 : Rule := ⟨"市、县级人民政府", "推广新技术、新能源、新装备", "加强城市公共汽车客运智能化建设", ["推进物联网、大数据、移动互联网等现代信息技术在城市公共汽车客运运营、服务和管理方面的应用"]⟩
theorem rule_a1349aab887a_17 (x : Record) :
    review check_a1349aab887a_17 x = .missing ↔ gap check_a1349aab887a_17 x :=
  missing_iff check_a1349aab887a_17 x
example : tests check_a1349aab887a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十五条（节选）　市、县级人民政府应当制定城市公共汽车客运突发事件应急预案，定期组织演练，并建立应急处置联动机制，协调、解决城市公共汽车客运安全方面的重大问题。
并列四项任务
-/
def check_a1349aab887a_25 : Rule := ⟨"市、县级人民政府", "制定城市公共汽车客运突发事件应急预案", "定期组织演练", ["并建立应急处置联动机制", "协调、解决城市公共汽车客运安全方面的重大问题"]⟩
theorem rule_a1349aab887a_25 (x : Record) :
    review check_a1349aab887a_25 x = .missing ↔ gap check_a1349aab887a_25 x :=
  missing_iff check_a1349aab887a_25 x
example : tests check_a1349aab887a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第九条（节选）　市、县级人民政府应当推进智慧城市建设，鼓励运用现代科学技术加强垃圾分类、停车秩序、市政设施等市容和环境卫生方面的管理。
并列两项任务
-/
def check_efa1d446a626_9 : Rule := ⟨"市、县级人民政府", "推进智慧城市建设", "鼓励运用现代科学技术加强垃圾分类、停车秩序、市政设施等市容和环境卫生方面的管理", []⟩
theorem rule_efa1d446a626_9 (x : Record) :
    review check_efa1d446a626_9 x = .missing ↔ gap check_efa1d446a626_9 x :=
  missing_iff check_efa1d446a626_9 x
example : tests check_efa1d446a626_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二十条（节选）　市、县级人民政府应当加强政务诚信建设，完善信用信息共享平台，加快征信市场建设，培育有良好信誉的信用服务机构，鼓励研发征信产品。
并列五项任务
-/
def check_18b744163704_20 : Rule := ⟨"市、县级人民政府", "加强政务诚信建设", "完善信用信息共享平台", ["加快征信市场建设", "培育有良好信誉的信用服务机构", "鼓励研发征信产品"]⟩
theorem rule_18b744163704_20 (x : Record) :
    review check_18b744163704_20 x = .missing ↔ gap check_18b744163704_20 x :=
  missing_iff check_18b744163704_20 x
example : tests check_18b744163704_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二十四条（节选）　市、县级人民政府及其有关部门应当加大对文明促进基础设施的投入，完善环境卫生、公共秩序、交通出行、无障碍环境等文明促进基础设施的规划、建设和管理。
并列两项任务
-/
def check_18b744163704_24 : Rule := ⟨"市、县级人民政府及其有关部门", "加大对文明促进基础设施的投入", "完善环境卫生、公共秩序、交通出行、无障碍环境等文明促进基础设施的规划、建设和管理", []⟩
theorem rule_18b744163704_24 (x : Record) :
    review check_18b744163704_24 x = .missing ↔ gap check_18b744163704_24 x :=
  missing_iff check_18b744163704_24 x
example : tests check_18b744163704_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二十五条（节选）　市、县级人民政府应当设置公益广告专用设施，建立爱心公园、好人广场、荣誉墙等道德宣传教育场所；
并列两项任务
-/
def check_18b744163704_25 : Rule := ⟨"市、县级人民政府", "设置公益广告专用设施", "建立爱心公园、好人广场、荣誉墙等道德宣传教育场所", []⟩
theorem rule_18b744163704_25 (x : Record) :
    review check_18b744163704_25 x = .missing ↔ gap check_18b744163704_25 x :=
  missing_iff check_18b744163704_25 x
example : tests check_18b744163704_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十二条（节选）　市、县级人民政府应当建立红色文化遗存数据库，加强数字化建设及成果运用，推进共建共享。
并列三项任务
-/
def check_79bd50ab3973_12 : Rule := ⟨"市、县级人民政府", "建立红色文化遗存数据库", "加强数字化建设及成果运用", ["推进共建共享"]⟩
theorem rule_79bd50ab3973_12 (x : Record) :
    review check_79bd50ab3973_12 x = .missing ↔ gap check_79bd50ab3973_12 x :=
  missing_iff check_79bd50ab3973_12 x
example : tests check_79bd50ab3973_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十条（节选）　市、县（市、区）人民政府住房城乡建设部门应当依法办理施工许可证，监督管理施工图审查机构按照建设工程设计方案审查施工图，监督勘察设计单位依法履职。
并列三项任务
-/
def check_6ac9d1651f08_10 : Rule := ⟨"市、县（市、区）人民政府住房城乡建设部门", "依法办理施工许可证", "监督管理施工图审查机构按照建设工程设计方案审查施工图", ["监督勘察设计单位依法履职"]⟩
theorem rule_6ac9d1651f08_10 (x : Record) :
    review check_6ac9d1651f08_10 x = .missing ↔ gap check_6ac9d1651f08_10 x :=
  missing_iff check_6ac9d1651f08_10 x
example : tests check_6ac9d1651f08_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第八条（节选）　各级人民政府应当组织开展饮用水水源保护法律法规和科学知识的宣传教育，提高公众参与饮用水水源保护的意识和能力；
并列两项任务
-/
def check_2e4ec1da35e5_8 : Rule := ⟨"各级人民政府", "组织开展饮用水水源保护法律法规和科学知识的宣传教育", "提高公众参与饮用水水源保护的意识和能力", []⟩
theorem rule_2e4ec1da35e5_8 (x : Record) :
    review check_2e4ec1da35e5_8 x = .missing ↔ gap check_2e4ec1da35e5_8 x :=
  missing_iff check_2e4ec1da35e5_8 x
example : tests check_2e4ec1da35e5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
