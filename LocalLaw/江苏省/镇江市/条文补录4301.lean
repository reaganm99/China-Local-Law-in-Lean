import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第十八条（节选）　农贸市场开办者应当履行下列市场经营秩序管理责任：（一）根据食用农产品的种类、贮存条件、鲜活生熟干湿等情况，按照规范要求划分经营区域，实行分区经营；（二）督促场内经营者明码标价、诚信经营、合法经营；（三）及时制止哄抬物价、欺行霸市、串通操纵价格等违反经营秩序的行为，并立即报告相关部门；（四）法律、法规规定的其他市场经营秩序管理责任。
逐项履行核对
-/
def check_2b7ce37ec522_18 : Rule := ⟨.duty, "农贸市场开办者应当履行下列市场经营秩序管理责任：", ["根据食用农产品的种类、贮存条件、鲜活生熟干湿等情况，按照规范要求划分经营区域，实行分区经营", "督促场内经营者明码标价、诚信经营、合法经营", "及时制止哄抬物价、欺行霸市、串通操纵价格等违反经营秩序的行为，并立即报告相关部门", "法律、法规规定的其他市场经营秩序管理责任"]⟩
theorem rule_2b7ce37ec522_18 (e : Evidence) (k : Nat) (s : String) (h : check_2b7ce37ec522_18.items[k]? = some s) :
    (review check_2b7ce37ec522_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b7ce37ec522_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2b7ce37ec522_18 e k s h, applicable check_2b7ce37ec522_18 e k s h⟩
example : probes check_2b7ce37ec522_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第十条（节选）　教育部门和残疾人联合会应当完善未成年残疾人助学制度，落实下列措施：（一）对困难家庭的未成年残疾人给予资助；（二）对未成年残疾人实行学前三年开始至高中三年的十五年免费教育；（三）对接受高中阶段教育的未成年残疾人实行教育专项补贴；（四）为在特殊教育学校就读的未成年残疾人免费提供午餐。
逐项履行核对
-/
def check_f7c25936246c_10 : Rule := ⟨.duty, "教育部门和残疾人联合会应当完善未成年残疾人助学制度，落实下列措施：", ["对困难家庭的未成年残疾人给予资助", "对未成年残疾人实行学前三年开始至高中三年的十五年免费教育", "对接受高中阶段教育的未成年残疾人实行教育专项补贴", "为在特殊教育学校就读的未成年残疾人免费提供午餐"]⟩
theorem rule_f7c25936246c_10 (e : Evidence) (k : Nat) (s : String) (h : check_f7c25936246c_10.items[k]? = some s) :
    (review check_f7c25936246c_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f7c25936246c_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f7c25936246c_10 e k s h, applicable check_f7c25936246c_10 e k s h⟩
example : probes check_f7c25936246c_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十三条（节选）　长江岸线资源保护区内不得从事下列活动：（一）在饮用水水源一级保护区内从事与供水设施和保护水源无关的建设活动，在调水水源保护区内从事影响引调水口门正常运行的活动；（二）在水产种质资源保护区核心区内围垦、建设排污口以及其他与水产种质资源保护方向不一致的项目；（三）在沿江重要湿地、森林公园等生态功能保护区内建设破坏生态功能的项目；（四）在沿江国家级风景名胜区核心景区内建设违反风景名胜区规划或者与风景名胜资源保护无关的项目；（五）在重要航运枢纽内建设可能影响安全与正常运行的项目；（六）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_6e25e1714a0c_13 : Rule := ⟨.prohibition, "长江岸线资源保护区内不得从事下列活动：", ["在饮用水水源一级保护区内从事与供水设施和保护水源无关的建设活动，在调水水源保护区内从事影响引调水口门正常运行的活动", "在水产种质资源保护区核心区内围垦、建设排污口以及其他与水产种质资源保护方向不一致的项目", "在沿江重要湿地、森林公园等生态功能保护区内建设破坏生态功能的项目", "在沿江国家级风景名胜区核心景区内建设违反风景名胜区规划或者与风景名胜资源保护无关的项目", "在重要航运枢纽内建设可能影响安全与正常运行的项目", "法律、法规禁止的其他活动"]⟩
theorem rule_6e25e1714a0c_13 (e : Evidence) (k : Nat) (s : String) (h : check_6e25e1714a0c_13.items[k]? = some s) :
    (review check_6e25e1714a0c_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e25e1714a0c_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6e25e1714a0c_13 e k s h, applicable check_6e25e1714a0c_13 e k s h⟩
example : probes check_6e25e1714a0c_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十二条（节选）　申报市、辖市（区）非遗代表性传承人，应当填写申报表并提交下列材料：（一）申请人的基本情况；（二）申请人在项目历史传承谱系中的地位、学习时间、技艺水平、个人成就等；（三）申请人传承、传播项目的情况；（四）其他证明申请人具有代表性的材料。
逐项履行核对
-/
def check_7da007a04c20_12 : Rule := ⟨.duty, "申报市、辖市（区）非遗代表性传承人，应当填写申报表并提交下列材料：", ["申请人的基本情况", "申请人在项目历史传承谱系中的地位、学习时间、技艺水平、个人成就等", "申请人传承、传播项目的情况", "其他证明申请人具有代表性的材料"]⟩
theorem rule_7da007a04c20_12 (e : Evidence) (k : Nat) (s : String) (h : check_7da007a04c20_12.items[k]? = some s) :
    (review check_7da007a04c20_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7da007a04c20_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7da007a04c20_12 e k s h, applicable check_7da007a04c20_12 e k s h⟩
example : probes check_7da007a04c20_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十六条（节选）　任何单位和个人不得从事下列行为：（一）伪造、擅自制造或者销售伪造、擅自制造的镇江香醋集体商标标识、地理标志产品专用标志；（二）擅自在醋产品上使用与镇江香醋集体商标、地理标志产品专用标志相同、近似的标识或者在类似产品上使用相同或者近似的标识，容易导致混淆的;（三）在醋产品或者类似产品上将与镇江香醋集体商标、地理标志产品专用标志相同或者近似的标识作为商品名称或者商品装潢使用，误导公众的;（四）在镇江行政区域以外生产醋产品，使用镇江香醋集体商标和地理标志产品专用标志；（五）广告、宣传所用文字、图案、名称等仿冒镇江香醋集体商标、地理标志产品专用标志；（六）其他侵犯镇江香醋知识产权的行为。
逐项禁令核对
-/
def check_f257aa95d353_16 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列行为：", ["伪造、擅自制造或者销售伪造、擅自制造的镇江香醋集体商标标识、地理标志产品专用标志", "擅自在醋产品上使用与镇江香醋集体商标、地理标志产品专用标志相同、近似的标识或者在类似产品上使用相同或者近似的标识，容易导致混淆的", "在醋产品或者类似产品上将与镇江香醋集体商标、地理标志产品专用标志相同或者近似的标识作为商品名称或者商品装潢使用，误导公众的", "在镇江行政区域以外生产醋产品，使用镇江香醋集体商标和地理标志产品专用标志", "广告、宣传所用文字、图案、名称等仿冒镇江香醋集体商标、地理标志产品专用标志", "其他侵犯镇江香醋知识产权的行为"]⟩
theorem rule_f257aa95d353_16 (e : Evidence) (k : Nat) (s : String) (h : check_f257aa95d353_16.items[k]? = some s) :
    (review check_f257aa95d353_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f257aa95d353_16 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f257aa95d353_16 e k s h, applicable check_f257aa95d353_16 e k s h⟩
example : probes check_f257aa95d353_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
