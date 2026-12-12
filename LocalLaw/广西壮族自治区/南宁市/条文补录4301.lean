import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第十六条（节选）　市、城区人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：（一）给予适当的资金支持；（二）在不改变用地性质、不减少停车位的前提下，配建一定比例的附属商业设施；（三）新建项目同步建设地下公共停车场和已建项目扩建地下公共停车场的，地下公共停车场的面积不计入容积率，不计收地价款；（四）利用存量建设用地建设公共停车场，涉及划拨建设用地使用权出让、出租或者转让的，在原土地用途符合规划相关标准的前提下，可以不改变土地用途，允许补缴土地出让金、租金，办理协议出让或者出租手续。
逐项权限核对
-/
def check_22daafd5699d_16 : Rule := ⟨.option, "市、城区人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：", ["给予适当的资金支持", "在不改变用地性质、不减少停车位的前提下，配建一定比例的附属商业设施", "新建项目同步建设地下公共停车场和已建项目扩建地下公共停车场的，地下公共停车场的面积不计入容积率，不计收地价款", "利用存量建设用地建设公共停车场，涉及划拨建设用地使用权出让、出租或者转让的，在原土地用途符合规划相关标准的前提下，可以不改变土地用途，允许补缴土地出让金、租金，办理协议出让或者出租手续"]⟩
theorem rule_22daafd5699d_16 (e : Evidence) (k : Nat) (s : String) (h : check_22daafd5699d_16.items[k]? = some s) :
    (review check_22daafd5699d_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_22daafd5699d_16 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_22daafd5699d_16 e k s h, applicable check_22daafd5699d_16 e k s h⟩
example : probes check_22daafd5699d_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十七条（节选）　公园园容应当整洁、美观并符合下列要求：（一）植被长势良好，植物造型美观；（二）建（构）筑物及园内各类设施维护完好，物件齐全、整洁；（三）水体水面清洁，无漂浮杂物，无异味；（四）古树、名木、文物、古迹保护完好；（五）地面无明显积水、垃圾和废弃物。
逐项履行核对
-/
def check_53f630ee850d_27 : Rule := ⟨.duty, "公园园容应当整洁、美观并符合下列要求：", ["植被长势良好，植物造型美观", "建（构）筑物及园内各类设施维护完好，物件齐全、整洁", "水体水面清洁，无漂浮杂物，无异味", "古树、名木、文物、古迹保护完好", "地面无明显积水、垃圾和废弃物"]⟩
theorem rule_53f630ee850d_27 (e : Evidence) (k : Nat) (s : String) (h : check_53f630ee850d_27.items[k]? = some s) :
    (review check_53f630ee850d_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_53f630ee850d_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_53f630ee850d_27 e k s h, applicable check_53f630ee850d_27 e k s h⟩
example : probes check_53f630ee850d_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第十七条（节选）　市场开办者应当建立健全食品安全管理制度，履行下列食品安全管理责任：（一）建立场内经营者档案，如实记录并及时更新场内经营者名称或者姓名、统一社会信用代码或者身份证号码、联系方式，以及市场自查和抽检中发现的问题和处理信息，档案保存期限不少于场内经营者停止经营后六个月；（二）查验入场食用农产品的进货凭证和产品质量合格凭证，与场内经营者签订食用农产品质量安全协议并列明违反食品安全法律、法规规定的退市条款，查验自产食用农产品的承诺达标合格证或者查验并留存销售者身份证号码、联系方式、住所以及食用农产品名称、数量、入场日期等信息；（三）对无法提供承诺达标合格证或者其他产品质量合格凭证的食用农产品，应当进行抽样检验或者快速检测，结果合格的，方可允许进入市场销售；（四）配备检验设备和检验人员，或者委托具有相关资质的食品检验机构，开展食用农产品抽样检验或者快速检测；（五）配备食品安全员等食品安全管理人员，加强对食品安全管理人员的培训和考核；（六）发现场内食用农产品不符合食品安全标准的，应当要求场内经营者立即停止销售，依照市场管理规定或者与场内经营者签订的协议进行销毁或者无害化处理，如实记录不合格食用农产品数量、产地、经营者、销毁方式等内容，留存不合格食用农产品销毁影像信息，并向所在地县（市、区）人民政府市场监督管理部门报告，记录保存期限不少于场内经营者停止经营后六个月；（七）在信息公示栏及时公布本市场食品安全情况自查结果、食用农产品抽样检验信息以及不合格食用农产品处理结果等信息，公布的食用农产品抽样检验信息应当包括检验项目和检验结果；（八）法律、法规规定的其他食品安全管理责任。
逐项履行核对
-/
def check_2a2244430007_17 : Rule := ⟨.duty, "市场开办者应当建立健全食品安全管理制度，履行下列食品安全管理责任：", ["建立场内经营者档案，如实记录并及时更新场内经营者名称或者姓名、统一社会信用代码或者身份证号码、联系方式，以及市场自查和抽检中发现的问题和处理信息，档案保存期限不少于场内经营者停止经营后六个月", "查验入场食用农产品的进货凭证和产品质量合格凭证，与场内经营者签订食用农产品质量安全协议并列明违反食品安全法律、法规规定的退市条款，查验自产食用农产品的承诺达标合格证或者查验并留存销售者身份证号码、联系方式、住所以及食用农产品名称、数量、入场日期等信息", "对无法提供承诺达标合格证或者其他产品质量合格凭证的食用农产品，应当进行抽样检验或者快速检测，结果合格的，方可允许进入市场销售", "配备检验设备和检验人员，或者委托具有相关资质的食品检验机构，开展食用农产品抽样检验或者快速检测", "配备食品安全员等食品安全管理人员，加强对食品安全管理人员的培训和考核", "发现场内食用农产品不符合食品安全标准的，应当要求场内经营者立即停止销售，依照市场管理规定或者与场内经营者签订的协议进行销毁或者无害化处理，如实记录不合格食用农产品数量、产地、经营者、销毁方式等内容，留存不合格食用农产品销毁影像信息，并向所在地县（市、区）人民政府市场监督管理部门报告，记录保存期限不少于场内经营者停止经营后六个月", "在信息公示栏及时公布本市场食品安全情况自查结果、食用农产品抽样检验信息以及不合格食用农产品处理结果等信息，公布的食用农产品抽样检验信息应当包括检验项目和检验结果", "法律、法规规定的其他食品安全管理责任"]⟩
theorem rule_2a2244430007_17 (e : Evidence) (k : Nat) (s : String) (h : check_2a2244430007_17.items[k]? = some s) :
    (review check_2a2244430007_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2a2244430007_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2a2244430007_17 e k s h, applicable check_2a2244430007_17 e k s h⟩
example : probes check_2a2244430007_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第十八条（节选）　市场开办者应当建立健全市场容貌和环境卫生管理制度，履行下列市场容貌和环境卫生管理责任：（一）配备与市场规模相适应的卫生管理和保洁人员，及时清扫场地，保持市场环境干净、整洁；（二）督促场内经营者按照要求进行垃圾分类，落实环境卫生管理制度；（三）制止市场内违反规定丢弃垃圾、排放污水的行为；（四）制止市场内违反规定张贴、散发、喷涂广告传单，违反规定涂写、刻画、悬挂、堆放、搭盖等行为；（五）制止市场内跨门槛、超摊位、占用公共通道或者区域经营的行为，保持市场内通道畅通；（六）法律、法规规定的其他市场容貌和环境卫生管理责任。
逐项履行核对
-/
def check_2a2244430007_18 : Rule := ⟨.duty, "市场开办者应当建立健全市场容貌和环境卫生管理制度，履行下列市场容貌和环境卫生管理责任：", ["配备与市场规模相适应的卫生管理和保洁人员，及时清扫场地，保持市场环境干净、整洁", "督促场内经营者按照要求进行垃圾分类，落实环境卫生管理制度", "制止市场内违反规定丢弃垃圾、排放污水的行为", "制止市场内违反规定张贴、散发、喷涂广告传单，违反规定涂写、刻画、悬挂、堆放、搭盖等行为", "制止市场内跨门槛、超摊位、占用公共通道或者区域经营的行为，保持市场内通道畅通", "法律、法规规定的其他市场容貌和环境卫生管理责任"]⟩
theorem rule_2a2244430007_18 (e : Evidence) (k : Nat) (s : String) (h : check_2a2244430007_18.items[k]? = some s) :
    (review check_2a2244430007_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2a2244430007_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2a2244430007_18 e k s h, applicable check_2a2244430007_18 e k s h⟩
example : probes check_2a2244430007_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第十三条（节选）　在城市内河湖泊不得从事下列活动：（一）擅自填河、填湖造地，明河改暗河；（二）擅自修建拦河湖、跨河湖、临河湖建筑物、构筑物，铺设跨河湖管道、电缆；（三）违反规定向水体排放未经处理或者经处理未达到规定标准的废水、污水；（四）法律、法规规定的其他侵占城市内河湖泊、破坏城市内河湖泊水环境的活动。
逐项禁令核对
-/
def check_fc0bdabb3c50_13 : Rule := ⟨.prohibition, "在城市内河湖泊不得从事下列活动：", ["擅自填河、填湖造地，明河改暗河", "擅自修建拦河湖、跨河湖、临河湖建筑物、构筑物，铺设跨河湖管道、电缆", "违反规定向水体排放未经处理或者经处理未达到规定标准的废水、污水", "法律、法规规定的其他侵占城市内河湖泊、破坏城市内河湖泊水环境的活动"]⟩
theorem rule_fc0bdabb3c50_13 (e : Evidence) (k : Nat) (s : String) (h : check_fc0bdabb3c50_13.items[k]? = some s) :
    (review check_fc0bdabb3c50_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fc0bdabb3c50_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_fc0bdabb3c50_13 e k s h, applicable check_fc0bdabb3c50_13 e k s h⟩
example : probes check_fc0bdabb3c50_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十四条（节选）　禁止下列电动自行车停放、充电（含为其蓄电池充电）的行为：（一）在建筑内的首层门厅、共用走道、楼梯间、疏散通道、安全出口等公共区域停放或者充电；（二）在没有防火隔墙的群租屋和人员密集场所内充电；（三）在不符合消防安全条件的地下车库、地下室、半地下室内以及架空层停放、充电；（四）圈占、遮挡消火栓或者占用防火间距停放、充电；（五）违反安全用电要求乱拉电线和插座充电；（六）使用老化、破损的蓄电池、充电器、插座充电；（七）其他违反消防安全规定的停放、充电行为。
逐项禁令核对
-/
def check_35a80e532b79_34 : Rule := ⟨.prohibition, "禁止下列电动自行车停放、充电（含为其蓄电池充电）的行为：", ["在建筑内的首层门厅、共用走道、楼梯间、疏散通道、安全出口等公共区域停放或者充电", "在没有防火隔墙的群租屋和人员密集场所内充电", "在不符合消防安全条件的地下车库、地下室、半地下室内以及架空层停放、充电", "圈占、遮挡消火栓或者占用防火间距停放、充电", "违反安全用电要求乱拉电线和插座充电", "使用老化、破损的蓄电池、充电器、插座充电", "其他违反消防安全规定的停放、充电行为"]⟩
theorem rule_35a80e532b79_34 (e : Evidence) (k : Nat) (s : String) (h : check_35a80e532b79_34.items[k]? = some s) :
    (review check_35a80e532b79_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_35a80e532b79_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_35a80e532b79_34 e k s h, applicable check_35a80e532b79_34 e k s h⟩
example : probes check_35a80e532b79_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
