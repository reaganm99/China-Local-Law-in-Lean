import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十六条（节选）　在乡、镇人民代表大会闭会期间，乡、镇人民代表大会主席团开展以下工作：（一）每年选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告；（二）组织代表检查了解宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会决议、决定在本行政区域内的贯彻实施情况；（三）组织代表对本行政区域内经济、文化和社会发展的一些重大问题进行调查研究，向本级人民政府提出意见和建议，或者提交本级人民代表大会审议；（四）向本级人民政府和其他组织转交代表提出的建议、批评和意见，并检查督促承办单位认真办理并按时答复代表；（五）根据本级人民代表大会通过的工作计划，组织代表评议本级人民政府及其组成人员和一些站、所的工作；（六）联系本级人民代表大会代表，指导代表小组活动，组织本级代表开展视察、执法检查和调查，并向乡、镇人民代表大会写出书面报告，提出意见和建议；（七）受理代表和人民群众的来信来访，及时反映代表和选民的意见和要求；（八）组织代表集中学习和培训；（九）研究完成上级人民代表大会常务委员会交办的有关工作。
按项核对列明工作
-/
def check_5b8472ceeae1_26 : Rule :=
  ⟨"在乡、镇人民代表大会闭会期间，乡、镇人民代表大会主席团开展以下工作：", .task, ["每年选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告", "组织代表检查了解宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会决议、决定在本行政区域内的贯彻实施情况", "组织代表对本行政区域内经济、文化和社会发展的一些重大问题进行调查研究，向本级人民政府提出意见和建议，或者提交本级人民代表大会审议", "向本级人民政府和其他组织转交代表提出的建议、批评和意见，并检查督促承办单位认真办理并按时答复代表", "根据本级人民代表大会通过的工作计划，组织代表评议本级人民政府及其组成人员和一些站、所的工作", "联系本级人民代表大会代表，指导代表小组活动，组织本级代表开展视察、执法检查和调查，并向乡、镇人民代表大会写出书面报告，提出意见和建议", "受理代表和人民群众的来信来访，及时反映代表和选民的意见和要求", "组织代表集中学习和培训", "研究完成上级人民代表大会常务委员会交办的有关工作"]⟩
theorem rule_5b8472ceeae1_26 (i : Nat) (e : Evidence) :
    review check_5b8472ceeae1_26 i e = positive check_5b8472ceeae1_26.mode ↔
    e.scope check_5b8472ceeae1_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b8472ceeae1_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b8472ceeae1_26 i e
example : tests check_5b8472ceeae1_26 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十九条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）关于决算报告、审计工作报告、审计查出问题整改情况的报告；（三）关于年度环境状况和环境保护目标完成情况的报告；（四）关于国有资产管理情况的报告；（五）关于地方政府债务管理情况的报告；（六）关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果或者处理情况的报告；（七）关于市人民代表大会代表建议、批评和意见办理情况的报告；（八）关于备案审查工作情况的报告；（九）其他需要定期听取的报告。
按项核对审议与决定事项
-/
def check_37b178b023ed_29 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "关于决算报告、审计工作报告、审计查出问题整改情况的报告", "关于年度环境状况和环境保护目标完成情况的报告", "关于国有资产管理情况的报告", "关于地方政府债务管理情况的报告", "关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果或者处理情况的报告", "关于市人民代表大会代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他需要定期听取的报告"]⟩
theorem rule_37b178b023ed_29 (i : Nat) (e : Evidence) :
    review check_37b178b023ed_29 i e = positive check_37b178b023ed_29.mode ↔
    e.scope check_37b178b023ed_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_37b178b023ed_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_37b178b023ed_29 i e
example : tests check_37b178b023ed_29 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十条（节选）　新建住宅区应当按照下列规定规划社区回收站（点）所需场地：（一）小区建筑总面积不足四万平方米的，规划二十平方米；（二）小区建筑总面积四万以上不足八万平方米的，规划三十平方米；（三）小区建筑总面积八万以上不足十二万平方米的，规划四十平方米；（四）小区建筑总面积十二万以上不足十五万平方米的，规划五十平方米；（五）小区建筑总面积十五万平方米以上的，规划五十至七十平方米。
按项核对办理要求
-/
def check_b32ac3500a45_10 : Rule :=
  ⟨"新建住宅区应当按照下列规定规划社区回收站（点）所需场地：", .duty, ["小区建筑总面积不足四万平方米的，规划二十平方米", "小区建筑总面积四万以上不足八万平方米的，规划三十平方米", "小区建筑总面积八万以上不足十二万平方米的，规划四十平方米", "小区建筑总面积十二万以上不足十五万平方米的，规划五十平方米", "小区建筑总面积十五万平方米以上的，规划五十至七十平方米"]⟩
theorem rule_b32ac3500a45_10 (i : Nat) (e : Evidence) :
    review check_b32ac3500a45_10 i e = positive check_b32ac3500a45_10.mode ↔
    e.scope check_b32ac3500a45_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b32ac3500a45_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b32ac3500a45_10 i e
example : tests check_b32ac3500a45_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十四条（节选）　编制控制性详细规划涉及下列区域的，市、县城乡规划主管部门应当组织制定城市设计导则：（一）大同古城、历史文化保护区和风景名胜区；（二）城市各级行政中心、公共活动中心以及镇的商业文化中心；（三）城市广场周边和城市主要干道沿线；（四）城市滨水地区及城市公园；（五）火车站、民用机场和客运交通枢纽地区；（六）城乡规划确定的其他重要区域。
按项核对办理要求
-/
def check_f61218c63b89_14 : Rule :=
  ⟨"编制控制性详细规划涉及下列区域的，市、县城乡规划主管部门应当组织制定城市设计导则：", .duty, ["大同古城、历史文化保护区和风景名胜区", "城市各级行政中心、公共活动中心以及镇的商业文化中心", "城市广场周边和城市主要干道沿线", "城市滨水地区及城市公园", "火车站、民用机场和客运交通枢纽地区", "城乡规划确定的其他重要区域"]⟩
theorem rule_f61218c63b89_14 (i : Nat) (e : Evidence) :
    review check_f61218c63b89_14 i e = positive check_f61218c63b89_14.mode ↔
    e.scope check_f61218c63b89_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f61218c63b89_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f61218c63b89_14 i e
example : tests check_f61218c63b89_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十四条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，建设单位应当持以下材料向市、县城乡规划主管部门申请办理建设用地规划许可证：（一）建设用地规划许可申请；（二）选址意见书；（三）建设项目批准、核准、备案文件；（四）土地权属单位或者土地部门预审意见以及其他相关部门意见；（五）修建性详细规划或者建设工程总平面设计方案规划技术审查报告；（六）法律法规规定的其他材料。
按项核对办理要求
-/
def check_f61218c63b89_44 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，建设单位应当持以下材料向市、县城乡规划主管部门申请办理建设用地规划许可证：", .duty, ["建设用地规划许可申请", "选址意见书", "建设项目批准、核准、备案文件", "土地权属单位或者土地部门预审意见以及其他相关部门意见", "修建性详细规划或者建设工程总平面设计方案规划技术审查报告", "法律法规规定的其他材料"]⟩
theorem rule_f61218c63b89_44 (i : Nat) (e : Evidence) :
    review check_f61218c63b89_44 i e = positive check_f61218c63b89_44.mode ↔
    e.scope check_f61218c63b89_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f61218c63b89_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f61218c63b89_44 i e
example : tests check_f61218c63b89_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十八条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路和其他工程建设的，建设单位或者个人应当持以下材料向市、县城乡规划主管部门申请办理建设工程规划许可证：（一）建设工程规划许可申请；（二）以划拨方式提供国有土地使用权建设项目的选址意见书；（三）建设用地规划许可证；（四）土地使用的有关证明文件；（五）建设项目批准、核准或者备案文件以及相关部门手续；（六）建筑方案和施工图规划技术审查报告；（七）法律法规规定的其他材料。
按项核对办理要求
-/
def check_f61218c63b89_48 : Rule :=
  ⟨"在城市、镇规划区内进行建筑物、构筑物、道路和其他工程建设的，建设单位或者个人应当持以下材料向市、县城乡规划主管部门申请办理建设工程规划许可证：", .duty, ["建设工程规划许可申请", "以划拨方式提供国有土地使用权建设项目的选址意见书", "建设用地规划许可证", "土地使用的有关证明文件", "建设项目批准、核准或者备案文件以及相关部门手续", "建筑方案和施工图规划技术审查报告", "法律法规规定的其他材料"]⟩
theorem rule_f61218c63b89_48 (i : Nat) (e : Evidence) :
    review check_f61218c63b89_48 i e = positive check_f61218c63b89_48.mode ↔
    e.scope check_f61218c63b89_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f61218c63b89_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f61218c63b89_48 i e
example : tests check_f61218c63b89_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十二条（节选）　倡导下列文明健康生活方式：（一）家庭和睦，勤俭持家，尊长爱幼，邻里融洽；（二）文明就餐，使用公筷公勺，分餐进食，适量点餐取餐，不浪费食物，不酗酒闹事；（三）低碳生活，节约水、电、气等资源，分类投放生活垃圾；（四）绿色出行，优先乘坐、使用公共交通工具，不强行占座，主动为老、幼、病、残、孕乘客让座；（五）移风易俗，文明节俭操办婚丧喜庆事宜；（六）崇尚科学，抵制愚昧迷信及其他低俗活动；（七）法律法规的其他有关规定。
按项核对政策支持
-/
def check_bfb042dda410_12 : Rule :=
  ⟨"倡导下列文明健康生活方式：", .support, ["家庭和睦，勤俭持家，尊长爱幼，邻里融洽", "文明就餐，使用公筷公勺，分餐进食，适量点餐取餐，不浪费食物，不酗酒闹事", "低碳生活，节约水、电、气等资源，分类投放生活垃圾", "绿色出行，优先乘坐、使用公共交通工具，不强行占座，主动为老、幼、病、残、孕乘客让座", "移风易俗，文明节俭操办婚丧喜庆事宜", "崇尚科学，抵制愚昧迷信及其他低俗活动", "法律法规的其他有关规定"]⟩
theorem rule_bfb042dda410_12 (i : Nat) (e : Evidence) :
    review check_bfb042dda410_12 i e = positive check_bfb042dda410_12.mode ↔
    e.scope check_bfb042dda410_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfb042dda410_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfb042dda410_12 i e
example : tests check_bfb042dda410_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十七条（节选）　在文瀛湖景区从事下列活动，应当经文瀛湖景区管理机构审核后，依法报有关行政主管部门批准：（一）设置、张贴商业广告；（二）临时占用水域、绿地、道路；（三）拍摄影视作品，举办大型游乐、体育等活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_49f911ba85e6_17 : Rule :=
  ⟨"在文瀛湖景区从事下列活动，应当经文瀛湖景区管理机构审核后，依法报有关行政主管部门批准：", .duty, ["设置、张贴商业广告", "临时占用水域、绿地、道路", "拍摄影视作品，举办大型游乐、体育等活动", "其他影响生态和景观的活动"]⟩
theorem rule_49f911ba85e6_17 (i : Nat) (e : Evidence) :
    review check_49f911ba85e6_17 i e = positive check_49f911ba85e6_17.mode ↔
    e.scope check_49f911ba85e6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_49f911ba85e6_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_49f911ba85e6_17 i e
example : tests check_49f911ba85e6_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三十条（节选）　新建物业管理区域内，建设单位应当按照下列规定配置物业管理用房（包括业主委员会工作用房）：（一）物业建筑总面积三十万平方米以下的，按物业建筑总面积的千分之三提供，超过三十万平方米以上的部分，按物业建筑总面积的千分之一提供；（二）具备水、电等基本使用功能，且位于地面以上的建筑面积不低于物业管理用房建筑面积的百分之五十。
按项核对办理要求
-/
def check_e3545483c009_30 : Rule :=
  ⟨"新建物业管理区域内，建设单位应当按照下列规定配置物业管理用房（包括业主委员会工作用房）：", .duty, ["物业建筑总面积三十万平方米以下的，按物业建筑总面积的千分之三提供，超过三十万平方米以上的部分，按物业建筑总面积的千分之一提供", "具备水、电等基本使用功能，且位于地面以上的建筑面积不低于物业管理用房建筑面积的百分之五十"]⟩
theorem rule_e3545483c009_30 (i : Nat) (e : Evidence) :
    review check_e3545483c009_30 i e = positive check_e3545483c009_30.mode ↔
    e.scope check_e3545483c009_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3545483c009_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3545483c009_30 i e
example : tests check_e3545483c009_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三十六条（节选）　供水、供电、供气、供热等专业经营单位，应当按照下列规定向物业管理区域内的最终用户收取有关费用：（一）业主自用的按分户的计量器具显示的量值向业主收取；（二）部分业主共同使用的，由相关业主分摊；（三）全体业主共同使用的，由全体业主分摊；（四）物业服务企业使用的，由物业服务企业承担。
按项核对办理要求
-/
def check_e3545483c009_36 : Rule :=
  ⟨"供水、供电、供气、供热等专业经营单位，应当按照下列规定向物业管理区域内的最终用户收取有关费用：", .duty, ["业主自用的按分户的计量器具显示的量值向业主收取", "部分业主共同使用的，由相关业主分摊", "全体业主共同使用的，由全体业主分摊", "物业服务企业使用的，由物业服务企业承担"]⟩
theorem rule_e3545483c009_36 (i : Nat) (e : Evidence) :
    review check_e3545483c009_36 i e = positive check_e3545483c009_36.mode ↔
    e.scope check_e3545483c009_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3545483c009_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3545483c009_36 i e
example : tests check_e3545483c009_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十八条（节选）　物业管理区域内物业的维护责任，除在质量保修期内按规定由建设单位承担的以外，按下列规定划分：（一）业主房屋自用部分、自用设备，维修、更新和改造，由业主负责，费用由业主承担；（二）物业共用部分、共用设施设备的大修、中修和更新、改造等维修养护项目，由物业服务企业组织实施，其费用从专项维修资金中支出；（三）物业共用部分、共用设施设备的日常维护，由物业服务企业负责，费用从物业服务收费中支出；（四）人为造成物业共用部分、共用设施设备损坏的，其维修、更新费用由责任人承担。
按项核对办理规定
-/
def check_e3545483c009_48 : Rule :=
  ⟨"物业管理区域内物业的维护责任，除在质量保修期内按规定由建设单位承担的以外，按下列规定划分：", .standard, ["业主房屋自用部分、自用设备，维修、更新和改造，由业主负责，费用由业主承担", "物业共用部分、共用设施设备的大修、中修和更新、改造等维修养护项目，由物业服务企业组织实施，其费用从专项维修资金中支出", "物业共用部分、共用设施设备的日常维护，由物业服务企业负责，费用从物业服务收费中支出", "人为造成物业共用部分、共用设施设备损坏的，其维修、更新费用由责任人承担"]⟩
theorem rule_e3545483c009_48 (i : Nat) (e : Evidence) :
    review check_e3545483c009_48 i e = positive check_e3545483c009_48.mode ↔
    e.scope check_e3545483c009_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3545483c009_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3545483c009_48 i e
example : tests check_e3545483c009_48 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十六条（节选）　市、县（区）人民代表大会常务委员会可按照下列规定对本辖区内本级行政执法机关实行执法责任制工作实施监督：（一）听取和审议关于实行执法责任制情况的报告；（二）依法组织开展执法检查、调查和视察；（三）对执法人员掌握、熟悉法律的情况进行考试、考核；（四）下达《法律监督书》；（五）对人民政府报送备案的规范性文件进行审查；（六）依法提出询问和质询；（七）依法组织特定问题调查委员会进行调查；（八）法律、法规规定的其他监督方式。
按项核对办理规定
-/
def check_5fe93e8bc769_36 : Rule :=
  ⟨"市、县（区）人民代表大会常务委员会可按照下列规定对本辖区内本级行政执法机关实行执法责任制工作实施监督：", .standard, ["听取和审议关于实行执法责任制情况的报告", "依法组织开展执法检查、调查和视察", "对执法人员掌握、熟悉法律的情况进行考试、考核", "下达《法律监督书》", "对人民政府报送备案的规范性文件进行审查", "依法提出询问和质询", "依法组织特定问题调查委员会进行调查", "法律、法规规定的其他监督方式"]⟩
theorem rule_5fe93e8bc769_36 (i : Nat) (e : Evidence) :
    review check_5fe93e8bc769_36 i e = positive check_5fe93e8bc769_36.mode ↔
    e.scope check_5fe93e8bc769_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5fe93e8bc769_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5fe93e8bc769_36 i e
example : tests check_5fe93e8bc769_36 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
