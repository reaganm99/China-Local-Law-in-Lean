import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第九条（节选）　工程管理范围按照下列标准划定：（一）大伙房水库、观音阁水库、葠窝水库、汤河水库、清河水库、柴河水库、闹德海水库、白石水库、石佛寺水库、西江水库、凤鸣水库库区土地征收线以下的区域；大坝背水坡脚外，为最大坝高(含基础)的三十倍长度对应的坝下区域；大坝两端至分水岭脊线为半径（石佛寺水库为大坝两端向外延伸至五百米为半径），其圆弧与库区土地征收线和河道相交范围内的区域；（二）输水隧洞（含支洞、竖井）、地下输水管道；
按引导语核对前两项的归属
-/
def check_16a55e2d1ea0_9 : Rule :=
  ⟨"工程管理范围按照下列标准划定", .member, "大伙房水库、观音阁水库、葠窝水库、汤河水库、清河水库、柴河水库、闹德海水库、白石水库、石佛寺水库、西江水库、凤鸣水库库区土地征收线以下的区域；大坝背水坡脚外，为最大坝高(含基础)的三十倍长度对应的坝下区域；大坝两端至分水岭脊线为半径（石佛寺水库为大坝两端向外延伸至五百米为半径），其圆弧与库区土地征收线和河道相交范围内的区域", "输水隧洞（含支洞、竖井）、地下输水管道"⟩
theorem rule_16a55e2d1ea0_9 (e : Evidence) (i : Position) :
    review check_16a55e2d1ea0_9 e i = .listed ↔
    e.applies check_16a55e2d1ea0_9 i (words check_16a55e2d1ea0_9 i) = .yes ∧
    e.fact check_16a55e2d1ea0_9 i (words check_16a55e2d1ea0_9 i) = .yes :=
  positive_iff check_16a55e2d1ea0_9 e i
example : tests check_16a55e2d1ea0_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第五十七条（节选）　中医药主管部门及其他有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的；（二）违反规定颁发执业许可证或者执业证书的；
按引导语核对前两项的归属
-/
def check_83c1cf6cfbdb_57 : Rule :=
  ⟨"中医药主管部门及其他有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "违反规定颁发执业许可证或者执业证书的"⟩
theorem rule_83c1cf6cfbdb_57 (e : Evidence) (i : Position) :
    review check_83c1cf6cfbdb_57 e i = .listed ↔
    e.applies check_83c1cf6cfbdb_57 i (words check_83c1cf6cfbdb_57 i) = .yes ∧
    e.fact check_83c1cf6cfbdb_57 i (words check_83c1cf6cfbdb_57 i) = .yes :=
  positive_iff check_83c1cf6cfbdb_57 e i
example : tests check_83c1cf6cfbdb_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第七条（节选）　代表建议、批评和意见的基本要求：（一）代表建议、批评和意见应当围绕本省大政方针、重要事项以及人民群众关心的问题；（二）代表建议、批评和意见的内容应当简明扼要，实事求是，有具体的意见和要求；
按引导语核对前两项的归属
-/
def check_e9a340d2d2fb_7 : Rule :=
  ⟨"代表建议、批评和意见的基本要求", .member, "代表建议、批评和意见应当围绕本省大政方针、重要事项以及人民群众关心的问题", "代表建议、批评和意见的内容应当简明扼要，实事求是，有具体的意见和要求"⟩
theorem rule_e9a340d2d2fb_7 (e : Evidence) (i : Position) :
    review check_e9a340d2d2fb_7 e i = .listed ↔
    e.applies check_e9a340d2d2fb_7 i (words check_e9a340d2d2fb_7 i) = .yes ∧
    e.fact check_e9a340d2d2fb_7 i (words check_e9a340d2d2fb_7 i) = .yes :=
  positive_iff check_e9a340d2d2fb_7 e i
example : tests check_e9a340d2d2fb_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十六条（节选）　有下列情形之一的项目，一般不列入年度立法计划：（一）相应的法律、行政法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的；（二）制定属于实施性的地方性法规，相应的法律、行政法规实施不满一年的，但法律、行政法规有特殊要求的除外；
按引导语核对前两项的归属
-/
def check_98337048664b_76 : Rule :=
  ⟨"有下列情形之一的项目，一般不列入年度立法计划", .member, "相应的法律、行政法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的", "制定属于实施性的地方性法规，相应的法律、行政法规实施不满一年的，但法律、行政法规有特殊要求的除外"⟩
theorem rule_98337048664b_76 (e : Evidence) (i : Position) :
    review check_98337048664b_76 e i = .listed ↔
    e.applies check_98337048664b_76 i (words check_98337048664b_76 i) = .yes ∧
    e.fact check_98337048664b_76 i (words check_98337048664b_76 i) = .yes :=
  positive_iff check_98337048664b_76 e i
example : tests check_98337048664b_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十九条（节选）　各级机关和有关部门、单位工作人员违反本条例规定，由有关部门视情节轻重按照下列方式予以责任追究：（一）情节较轻的，给予责令限期整改、责令书面检查、公开道歉、通报批评、诫免谈话处理；（二）情节较重的，给予停职检查、调整职务、责令辞职、降职、免职等组织调整或者组织处理；
按引导语核对前两项的归属
-/
def check_40647c718fb4_59 : Rule :=
  ⟨"各级机关和有关部门、单位工作人员违反本条例规定，由有关部门视情节轻重按照下列方式予以责任追究", .member, "情节较轻的，给予责令限期整改、责令书面检查、公开道歉、通报批评、诫免谈话处理", "情节较重的，给予停职检查、调整职务、责令辞职、降职、免职等组织调整或者组织处理"⟩
theorem rule_40647c718fb4_59 (e : Evidence) (i : Position) :
    review check_40647c718fb4_59 e i = .listed ↔
    e.applies check_40647c718fb4_59 i (words check_40647c718fb4_59 i) = .yes ∧
    e.fact check_40647c718fb4_59 i (words check_40647c718fb4_59 i) = .yes :=
  positive_iff check_40647c718fb4_59 e i
example : tests check_40647c718fb4_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第四十三条（节选）　体育行政部门及其他有关部门的国家机关工作人员有下列行为之一的，由有关行政部门责令改正；情节严重的，由有关部门对直接负责的主管人员和其他责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不履行监督检查职责的；（二）利用发放健身器材牟利的；
按引导语核对前两项的归属
-/
def check_8524f5f043c9_43 : Rule :=
  ⟨"体育行政部门及其他有关部门的国家机关工作人员有下列行为之一的，由有关行政部门责令改正；情节严重的，由有关部门对直接负责的主管人员和其他责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不履行监督检查职责的", "利用发放健身器材牟利的"⟩
theorem rule_8524f5f043c9_43 (e : Evidence) (i : Position) :
    review check_8524f5f043c9_43 e i = .listed ↔
    e.applies check_8524f5f043c9_43 i (words check_8524f5f043c9_43 i) = .yes ∧
    e.fact check_8524f5f043c9_43 i (words check_8524f5f043c9_43 i) = .yes :=
  positive_iff check_8524f5f043c9_43 e i
example : tests check_8524f5f043c9_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第三十八条（节选）　公安机关和有关部门及其工作人员违反本条例规定，有下列行为之一的，由有关部门对相关责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违规招聘、使用辅警的；（二）未确定或者未履行辅警管理使用的第一责任、领导责任以及带辅人民警察监督管理辅警的直接责任，造成重大影响或者严重后果的；
按引导语核对前两项的归属
-/
def check_5a79a9060513_38 : Rule :=
  ⟨"公安机关和有关部门及其工作人员违反本条例规定，有下列行为之一的，由有关部门对相关责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违规招聘、使用辅警的", "未确定或者未履行辅警管理使用的第一责任、领导责任以及带辅人民警察监督管理辅警的直接责任，造成重大影响或者严重后果的"⟩
theorem rule_5a79a9060513_38 (e : Evidence) (i : Position) :
    review check_5a79a9060513_38 e i = .listed ↔
    e.applies check_5a79a9060513_38 i (words check_5a79a9060513_38 i) = .yes ∧
    e.fact check_5a79a9060513_38 i (words check_5a79a9060513_38 i) = .yes :=
  positive_iff check_5a79a9060513_38 e i
example : tests check_5a79a9060513_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第十条（节选）　单位因工作需要在养犬重点管理区内养科研用犬、护卫用犬及演艺用犬等特种犬的，应当向单位所在地公安派出所申请办理登记，并提供下列材料：（一）单位负责人的身份证明；（二）单位的资格和业务性质证明；
按引导语核对前两项义务
-/
def check_484b83c44705_10 : Rule :=
  ⟨"单位因工作需要在养犬重点管理区内养科研用犬、护卫用犬及演艺用犬等特种犬的，应当向单位所在地公安派出所申请办理登记，并提供下列材料", .must, "单位负责人的身份证明", "单位的资格和业务性质证明"⟩
theorem rule_484b83c44705_10 (e : Evidence) (i : Position) :
    review check_484b83c44705_10 e i = .fulfilled ↔
    e.applies check_484b83c44705_10 i (words check_484b83c44705_10 i) = .yes ∧
    e.fact check_484b83c44705_10 i (words check_484b83c44705_10 i) = .yes :=
  positive_iff check_484b83c44705_10 e i
example : tests check_484b83c44705_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十六条（节选）　农业农村主管部门及其工作人员有下列玩忽职守、徇私舞弊、滥用职权行为之一的，依法给予处分：（一）未按照规定核发种子生产经营许可证的；（二）未按照规定办理备案或者受理审定、登记、认定的；
按引导语核对前两项的归属
-/
def check_84f422e01734_36 : Rule :=
  ⟨"农业农村主管部门及其工作人员有下列玩忽职守、徇私舞弊、滥用职权行为之一的，依法给予处分", .member, "未按照规定核发种子生产经营许可证的", "未按照规定办理备案或者受理审定、登记、认定的"⟩
theorem rule_84f422e01734_36 (e : Evidence) (i : Position) :
    review check_84f422e01734_36 e i = .listed ↔
    e.applies check_84f422e01734_36 i (words check_84f422e01734_36 i) = .yes ∧
    e.fact check_84f422e01734_36 i (words check_84f422e01734_36 i) = .yes :=
  positive_iff check_84f422e01734_36 e i
example : tests check_84f422e01734_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十条（节选）　医疗卫生机构和医疗废物集中处置单位应当根据医疗废物收集、运送、贮存、处置各环节的特点，制定下列管理制度和措施：（一）实行分类收集，明确收集容器要求以及需要进行特殊处置的操作程序和规则；（二）明确规定收集时间、运送路线、贮存地点等内容的操作规范；
按引导语核对前两项的归属
-/
def check_fe19e983ddc7_10 : Rule :=
  ⟨"医疗卫生机构和医疗废物集中处置单位应当根据医疗废物收集、运送、贮存、处置各环节的特点，制定下列管理制度和措施", .member, "实行分类收集，明确收集容器要求以及需要进行特殊处置的操作程序和规则", "明确规定收集时间、运送路线、贮存地点等内容的操作规范"⟩
theorem rule_fe19e983ddc7_10 (e : Evidence) (i : Position) :
    review check_fe19e983ddc7_10 e i = .listed ↔
    e.applies check_fe19e983ddc7_10 i (words check_fe19e983ddc7_10 i) = .yes ∧
    e.fact check_fe19e983ddc7_10 i (words check_fe19e983ddc7_10 i) = .yes :=
  positive_iff check_fe19e983ddc7_10 e i
example : tests check_fe19e983ddc7_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十六条（节选）　地名档案管理的任务是：（一）执行有关档案管理的法律、法规及规定；（二）收集、整理、鉴定、保管地名资料，保证地名档案完整、准确；
按引导语核对前两项的归属
-/
def check_30a7c90e68c7_26 : Rule :=
  ⟨"地名档案管理的任务是", .member, "执行有关档案管理的法律、法规及规定", "收集、整理、鉴定、保管地名资料，保证地名档案完整、准确"⟩
theorem rule_30a7c90e68c7_26 (e : Evidence) (i : Position) :
    review check_30a7c90e68c7_26 e i = .listed ↔
    e.applies check_30a7c90e68c7_26 i (words check_30a7c90e68c7_26 i) = .yes ∧
    e.fact check_30a7c90e68c7_26 i (words check_30a7c90e68c7_26 i) = .yes :=
  positive_iff check_30a7c90e68c7_26 e i
example : tests check_30a7c90e68c7_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第十七条（节选）　违反本条例规定，粮食和储备行政管理部门、财政部门和其他有关部门以及运营管理企业不依法履行地方储备粮管理和监督职责，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未制定地方储备粮的储备规模、品种结构和总体布局方案的；（二）未下达地方储备粮收储、轮换、动用等计划的；未按照计划组织实施的；
按引导语核对前两项的归属
-/
def check_65ef02f4cd23_17 : Rule :=
  ⟨"违反本条例规定，粮食和储备行政管理部门、财政部门和其他有关部门以及运营管理企业不依法履行地方储备粮管理和监督职责，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未制定地方储备粮的储备规模、品种结构和总体布局方案的", "未下达地方储备粮收储、轮换、动用等计划的；未按照计划组织实施的"⟩
theorem rule_65ef02f4cd23_17 (e : Evidence) (i : Position) :
    review check_65ef02f4cd23_17 e i = .listed ↔
    e.applies check_65ef02f4cd23_17 i (words check_65ef02f4cd23_17 i) = .yes ∧
    e.fact check_65ef02f4cd23_17 i (words check_65ef02f4cd23_17 i) = .yes :=
  positive_iff check_65ef02f4cd23_17 e i
example : tests check_65ef02f4cd23_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第九条（节选）　在二级保护区内，除准保护区内禁止的活动外，禁止下列活动：（一）新建、改建、扩建排放污染物的建设项目；（二）设置排污口；
按引导语核对前两项的归属
-/
def check_0d76753d5ac8_9 : Rule :=
  ⟨"在二级保护区内，除准保护区内禁止的活动外，禁止下列活动", .member, "新建、改建、扩建排放污染物的建设项目", "设置排污口"⟩
theorem rule_0d76753d5ac8_9 (e : Evidence) (i : Position) :
    review check_0d76753d5ac8_9 e i = .listed ↔
    e.applies check_0d76753d5ac8_9 i (words check_0d76753d5ac8_9 i) = .yes ∧
    e.fact check_0d76753d5ac8_9 i (words check_0d76753d5ac8_9 i) = .yes :=
  positive_iff check_0d76753d5ac8_9 e i
example : tests check_0d76753d5ac8_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十七条（节选）　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，对个人处五百元罚款，对单位处十万元罚款；构成犯罪的，依法追究刑事责任：（一）在一级保护区内通行可能造成水体污染的船舶以及设置码头、油库的；（二）在一级保护区、二级保护区内使用含磷洗涤用品的；
按引导语核对前两项的归属
-/
def check_0d76753d5ac8_27 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，对个人处五百元罚款，对单位处十万元罚款；构成犯罪的，依法追究刑事责任", .member, "在一级保护区内通行可能造成水体污染的船舶以及设置码头、油库的", "在一级保护区、二级保护区内使用含磷洗涤用品的"⟩
theorem rule_0d76753d5ac8_27 (e : Evidence) (i : Position) :
    review check_0d76753d5ac8_27 e i = .listed ↔
    e.applies check_0d76753d5ac8_27 i (words check_0d76753d5ac8_27 i) = .yes ∧
    e.fact check_0d76753d5ac8_27 i (words check_0d76753d5ac8_27 i) = .yes :=
  positive_iff check_0d76753d5ac8_27 e i
example : tests check_0d76753d5ac8_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十五条（节选）　下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原料，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石化、煤化工等含挥发性有机物原料的生产；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_c35d5f74b45e_35 : Rule :=
  ⟨"下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原料，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石化、煤化工等含挥发性有机物原料的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_c35d5f74b45e_35 (e : Evidence) (i : Position) :
    review check_c35d5f74b45e_35 e i = .listed ↔
    e.applies check_c35d5f74b45e_35 i (words check_c35d5f74b45e_35 i) = .yes ∧
    e.fact check_c35d5f74b45e_35 i (words check_c35d5f74b45e_35 i) = .yes :=
  positive_iff check_c35d5f74b45e_35 e i
example : tests check_c35d5f74b45e_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十六条（节选）　见义勇为人员负伤、致残、死亡的，其医疗费、护理费、交通费等为治疗和康复支出的合理费用、因误工减少的收入、残疾生活辅助具费和残疾赔偿金、丧葬费、死亡赔偿金等，由责任人、加害人依法承担赔偿责任；没有责任人、加害人，或者不能确定责任人、加害人以及责任人、加害人无力支付的，依据有关法律、法规由以下各方承担：（一）由社会保险机构按规定支付；（二）由受益人适当补偿；
按引导语核对前两项的归属
-/
def check_d780a4c143d3_16 : Rule :=
  ⟨"见义勇为人员负伤、致残、死亡的，其医疗费、护理费、交通费等为治疗和康复支出的合理费用、因误工减少的收入、残疾生活辅助具费和残疾赔偿金、丧葬费、死亡赔偿金等，由责任人、加害人依法承担赔偿责任；没有责任人、加害人，或者不能确定责任人、加害人以及责任人、加害人无力支付的，依据有关法律、法规由以下各方承担", .member, "由社会保险机构按规定支付", "由受益人适当补偿"⟩
theorem rule_d780a4c143d3_16 (e : Evidence) (i : Position) :
    review check_d780a4c143d3_16 e i = .listed ↔
    e.applies check_d780a4c143d3_16 i (words check_d780a4c143d3_16 i) = .yes ∧
    e.fact check_d780a4c143d3_16 i (words check_d780a4c143d3_16 i) = .yes :=
  positive_iff check_d780a4c143d3_16 e i
example : tests check_d780a4c143d3_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十四条（节选）　有关部门、单位及其工作人员违反本条例规定，有下列行为之一的，由省、市、县人民政府或者有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员给予处分：（一）不按照规定为见义勇为人员及其近亲属办理相关待遇或者抚恤补助的；（二）不按照规定采取有效措施对应当予以保护的见义勇为人员及其近亲属提供保护的；
按引导语核对前两项的归属
-/
def check_d780a4c143d3_34 : Rule :=
  ⟨"有关部门、单位及其工作人员违反本条例规定，有下列行为之一的，由省、市、县人民政府或者有关主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员给予处分", .member, "不按照规定为见义勇为人员及其近亲属办理相关待遇或者抚恤补助的", "不按照规定采取有效措施对应当予以保护的见义勇为人员及其近亲属提供保护的"⟩
theorem rule_d780a4c143d3_34 (e : Evidence) (i : Position) :
    review check_d780a4c143d3_34 e i = .listed ↔
    e.applies check_d780a4c143d3_34 i (words check_d780a4c143d3_34 i) = .yes ∧
    e.fact check_d780a4c143d3_34 i (words check_d780a4c143d3_34 i) = .yes :=
  positive_iff check_d780a4c143d3_34 e i
example : tests check_d780a4c143d3_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第六条（节选）　娱乐、饮食、服务场所的法定代表人或者经营负责人，对本营业场所的治安管理负有下列责任：（一）遵守和落实有关治安管理的法律、法规；（二）对凡在本营业场所服务的从业人员进行治安教育，并负责监督其遵守治安管理的法律、法规；
按引导语核对前两项的归属
-/
def check_444a3ba97230_6 : Rule :=
  ⟨"娱乐、饮食、服务场所的法定代表人或者经营负责人，对本营业场所的治安管理负有下列责任", .member, "遵守和落实有关治安管理的法律、法规", "对凡在本营业场所服务的从业人员进行治安教育，并负责监督其遵守治安管理的法律、法规"⟩
theorem rule_444a3ba97230_6 (e : Evidence) (i : Position) :
    review check_444a3ba97230_6 e i = .listed ↔
    e.applies check_444a3ba97230_6 i (words check_444a3ba97230_6 i) = .yes ∧
    e.fact check_444a3ba97230_6 i (words check_444a3ba97230_6 i) = .yes :=
  positive_iff check_444a3ba97230_6 e i
example : tests check_444a3ba97230_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十一条（节选）　资金来源：（一）各级财政专项拨款，省级财政按相当于年支援农业生产资金4％比例安排，市、县由当地人民政府根据实际情况安排一定资金；（二）从农业发展基金中提取5％；
按引导语核对前两项的归属
-/
def check_32defba479e6_21 : Rule :=
  ⟨"资金来源", .member, "各级财政专项拨款，省级财政按相当于年支援农业生产资金4％比例安排，市、县由当地人民政府根据实际情况安排一定资金", "从农业发展基金中提取5％"⟩
theorem rule_32defba479e6_21 (e : Evidence) (i : Position) :
    review check_32defba479e6_21 e i = .listed ↔
    e.applies check_32defba479e6_21 i (words check_32defba479e6_21 i) = .yes ∧
    e.fact check_32defba479e6_21 i (words check_32defba479e6_21 i) = .yes :=
  positive_iff check_32defba479e6_21 e i
example : tests check_32defba479e6_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第六条（节选）　符合下列条件的农业户口人员，属于具有土地承包经营权的新增人口：（一）本集体经济组织农户的新生儿；（二）与本集体经济组织成员结婚且户口迁入本村的；
按引导语核对前两项的归属
-/
def check_06a8b8388e5b_6 : Rule :=
  ⟨"符合下列条件的农业户口人员，属于具有土地承包经营权的新增人口", .member, "本集体经济组织农户的新生儿", "与本集体经济组织成员结婚且户口迁入本村的"⟩
theorem rule_06a8b8388e5b_6 (e : Evidence) (i : Position) :
    review check_06a8b8388e5b_6 e i = .listed ↔
    e.applies check_06a8b8388e5b_6 i (words check_06a8b8388e5b_6 i) = .yes ∧
    e.fact check_06a8b8388e5b_6 i (words check_06a8b8388e5b_6 i) = .yes :=
  positive_iff check_06a8b8388e5b_6 e i
example : tests check_06a8b8388e5b_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第四条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家政策，维护居民的合法权益，教育居民履行依法应尽的义务；（二）执行居民会议的决定和决议；
按引导语核对前两项的归属
-/
def check_db8fea1af39f_4 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家政策，维护居民的合法权益，教育居民履行依法应尽的义务", "执行居民会议的决定和决议"⟩
theorem rule_db8fea1af39f_4 (e : Evidence) (i : Position) :
    review check_db8fea1af39f_4 e i = .listed ↔
    e.applies check_db8fea1af39f_4 i (words check_db8fea1af39f_4 i) = .yes ∧
    e.fact check_db8fea1af39f_4 i (words check_db8fea1af39f_4 i) = .yes :=
  positive_iff check_db8fea1af39f_4 e i
example : tests check_db8fea1af39f_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第三十四条（节选）　违反本规定，有下列行为之一的，由有关部门给予处罚：（一）将未成年人活动场所出租或者转为他用的，由其上级主管部门责令其改正；情节严重的，对有关责任人员给予行政处分。（二）互联网上网服务营业场所接纳未成年人进入或者没有在显著位置设置未成年人禁止入内标志的，由文化主管部门给予警告，并处5000元至15000元罚款；情节严重的，责令停业整顿，直至吊销《网络文化经营许可证》。
按引导语核对前两项的归属
-/
def check_af323d6bc0c2_34 : Rule :=
  ⟨"违反本规定，有下列行为之一的，由有关部门给予处罚", .member, "将未成年人活动场所出租或者转为他用的，由其上级主管部门责令其改正；情节严重的，对有关责任人员给予行政处分", "互联网上网服务营业场所接纳未成年人进入或者没有在显著位置设置未成年人禁止入内标志的，由文化主管部门给予警告，并处5000元至15000元罚款；情节严重的，责令停业整顿，直至吊销《网络文化经营许可证》"⟩
theorem rule_af323d6bc0c2_34 (e : Evidence) (i : Position) :
    review check_af323d6bc0c2_34 e i = .listed ↔
    e.applies check_af323d6bc0c2_34 i (words check_af323d6bc0c2_34 i) = .yes ∧
    e.fact check_af323d6bc0c2_34 i (words check_af323d6bc0c2_34 i) = .yes :=
  positive_iff check_af323d6bc0c2_34 e i
example : tests check_af323d6bc0c2_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十条（节选）　残疾人持残疾人证享受以下优惠或者照顾：（一）乘坐公共交通工具优先购票、检票进站（港），免费携带随身必备的辅助器具；盲人免费乘坐市内公共汽车、地铁等公共交通工具；（二）盲人或者聋人家庭安装和使用有线电视和数字电视，收费按有关规定给予优惠；
按引导语核对前两项的归属
-/
def check_2bc7a145b9b5_30 : Rule :=
  ⟨"残疾人持残疾人证享受以下优惠或者照顾", .member, "乘坐公共交通工具优先购票、检票进站（港），免费携带随身必备的辅助器具；盲人免费乘坐市内公共汽车、地铁等公共交通工具", "盲人或者聋人家庭安装和使用有线电视和数字电视，收费按有关规定给予优惠"⟩
theorem rule_2bc7a145b9b5_30 (e : Evidence) (i : Position) :
    review check_2bc7a145b9b5_30 e i = .listed ↔
    e.applies check_2bc7a145b9b5_30 i (words check_2bc7a145b9b5_30 i) = .yes ∧
    e.fact check_2bc7a145b9b5_30 i (words check_2bc7a145b9b5_30 i) = .yes :=
  positive_iff check_2bc7a145b9b5_30 e i
example : tests check_2bc7a145b9b5_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十条（节选）　矿山企业的下列设备、仪器、用品，必须由法定检测机构定期进行监测、检验：（一）提升设备、起重设备（含各种升降设备和钢丝绳）；（二）通风设备；
按引导语核对前两项的归属
-/
def check_8b7aaf407bf8_20 : Rule :=
  ⟨"矿山企业的下列设备、仪器、用品，必须由法定检测机构定期进行监测、检验", .member, "提升设备、起重设备（含各种升降设备和钢丝绳）", "通风设备"⟩
theorem rule_8b7aaf407bf8_20 (e : Evidence) (i : Position) :
    review check_8b7aaf407bf8_20 e i = .listed ↔
    e.applies check_8b7aaf407bf8_20 i (words check_8b7aaf407bf8_20 i) = .yes ∧
    e.fact check_8b7aaf407bf8_20 i (words check_8b7aaf407bf8_20 i) = .yes :=
  positive_iff check_8b7aaf407bf8_20 e i
example : tests check_8b7aaf407bf8_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第九条（节选）　红十字会财产的主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_1a986b50da23_9 : Rule :=
  ⟨"红十字会财产的主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_1a986b50da23_9 (e : Evidence) (i : Position) :
    review check_1a986b50da23_9 e i = .listed ↔
    e.applies check_1a986b50da23_9 i (words check_1a986b50da23_9 i) = .yes ∧
    e.fact check_1a986b50da23_9 i (words check_1a986b50da23_9 i) = .yes :=
  positive_iff check_1a986b50da23_9 e i
example : tests check_1a986b50da23_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第二十条（节选）　禁止下列损害公共交通设施或者影响公共交通设施使用功能的行为：（一）扒车、敲砸车辆；（二）挤占、污损公共交通设施；
按引导语核对前两项禁止事项
-/
def check_af4bfef039e4_20 : Rule :=
  ⟨"禁止下列损害公共交通设施或者影响公共交通设施使用功能的行为", .ban, "扒车、敲砸车辆", "挤占、污损公共交通设施"⟩
theorem rule_af4bfef039e4_20 (e : Evidence) (i : Position) :
    review check_af4bfef039e4_20 e i = .prohibited ↔
    e.applies check_af4bfef039e4_20 i (words check_af4bfef039e4_20 i) = .yes ∧
    e.fact check_af4bfef039e4_20 i (words check_af4bfef039e4_20 i) = .yes :=
  positive_iff check_af4bfef039e4_20 e i
example : tests check_af4bfef039e4_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二条（节选）　本条例所称文化市场是指下列文化经营活动：（一）文艺表演团体、演出场所和演出经纪机构以及个体演员从事的营业性演出活动，以营利为目的的时装、模特表演活动，营业性组台演出以及民间艺人演出活动；（二）音像制品的批发、零售、出租及营业性放映活动，社会服务行业的录像放映活动；
按引导语核对前两项的归属
-/
def check_808fd3eea8c1_2 : Rule :=
  ⟨"本条例所称文化市场是指下列文化经营活动", .member, "文艺表演团体、演出场所和演出经纪机构以及个体演员从事的营业性演出活动，以营利为目的的时装、模特表演活动，营业性组台演出以及民间艺人演出活动", "音像制品的批发、零售、出租及营业性放映活动，社会服务行业的录像放映活动"⟩
theorem rule_808fd3eea8c1_2 (e : Evidence) (i : Position) :
    review check_808fd3eea8c1_2 e i = .listed ↔
    e.applies check_808fd3eea8c1_2 i (words check_808fd3eea8c1_2 i) = .yes ∧
    e.fact check_808fd3eea8c1_2 i (words check_808fd3eea8c1_2 i) = .yes :=
  positive_iff check_808fd3eea8c1_2 e i
example : tests check_808fd3eea8c1_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十五条（节选）　申请领取主要林木种子生产许可证的单位或者个人，应当具备《种子法》规定的条件，并提交下列材料：（一）林木种子生产许可证申请表；（二）生产用地使用证明和采种林分证明；
按引导语核对前两项的归属
-/
def check_ad0f5e45c51b_15 : Rule :=
  ⟨"申请领取主要林木种子生产许可证的单位或者个人，应当具备《种子法》规定的条件，并提交下列材料", .member, "林木种子生产许可证申请表", "生产用地使用证明和采种林分证明"⟩
theorem rule_ad0f5e45c51b_15 (e : Evidence) (i : Position) :
    review check_ad0f5e45c51b_15 e i = .listed ↔
    e.applies check_ad0f5e45c51b_15 i (words check_ad0f5e45c51b_15 i) = .yes ∧
    e.fact check_ad0f5e45c51b_15 i (words check_ad0f5e45c51b_15 i) = .yes :=
  positive_iff check_ad0f5e45c51b_15 e i
example : tests check_ad0f5e45c51b_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十条（节选）　县以上卫生行政部门负责本行政区域内母婴保健工作的管理和监督，其主要职责是：（一）组织实施母婴保健法律、法规，依法进行监督管理；（二）依法制定母婴保健工作规范性文件和技术管理措施；
按引导语核对前两项义务
-/
def check_e4c371b8f299_30 : Rule :=
  ⟨"县以上卫生行政部门负责本行政区域内母婴保健工作的管理和监督，其主要职责是", .must, "组织实施母婴保健法律、法规，依法进行监督管理", "依法制定母婴保健工作规范性文件和技术管理措施"⟩
theorem rule_e4c371b8f299_30 (e : Evidence) (i : Position) :
    review check_e4c371b8f299_30 e i = .fulfilled ↔
    e.applies check_e4c371b8f299_30 i (words check_e4c371b8f299_30 i) = .yes ∧
    e.fact check_e4c371b8f299_30 i (words check_e4c371b8f299_30 i) = .yes :=
  positive_iff check_e4c371b8f299_30 e i
example : tests check_e4c371b8f299_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第二十六条（节选）　渔业行政主管部门及其水产苗种管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）从事水产苗种生产、经营活动的；（二）违反规定审批或者符合规定而拒绝审批水产苗种生产许可证的；
按引导语核对前两项的归属
-/
def check_24cfc3f36006_26 : Rule :=
  ⟨"渔业行政主管部门及其水产苗种管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任", .member, "从事水产苗种生产、经营活动的", "违反规定审批或者符合规定而拒绝审批水产苗种生产许可证的"⟩
theorem rule_24cfc3f36006_26 (e : Evidence) (i : Position) :
    review check_24cfc3f36006_26 e i = .listed ↔
    e.applies check_24cfc3f36006_26 i (words check_24cfc3f36006_26 i) = .yes ∧
    e.fact check_24cfc3f36006_26 i (words check_24cfc3f36006_26 i) = .yes :=
  positive_iff check_24cfc3f36006_26 e i
example : tests check_24cfc3f36006_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十二条（节选）　任何单位和个人不得从事下列活动：（一）侵占、拆除、损毁水利工程设施；（二）擅自蓄水、引水、放水、截流、堵塞；
按引导语核对前两项禁止事项
-/
def check_9e757a629462_22 : Rule :=
  ⟨"任何单位和个人不得从事下列活动", .ban, "侵占、拆除、损毁水利工程设施", "擅自蓄水、引水、放水、截流、堵塞"⟩
theorem rule_9e757a629462_22 (e : Evidence) (i : Position) :
    review check_9e757a629462_22 e i = .prohibited ↔
    e.applies check_9e757a629462_22 i (words check_9e757a629462_22 i) = .yes ∧
    e.fact check_9e757a629462_22 i (words check_9e757a629462_22 i) = .yes :=
  positive_iff check_9e757a629462_22 e i
example : tests check_9e757a629462_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四十条（节选）　违反本条例规定，在容易发生水土流失的沟壑边坡、沟头上部及山脊地带，水库库区周边地带，严重沙化区，崩塌、滑坡危险区及泥石流易发区等禁止区域内，从事取土、挖砂、采石等活动造成水土流失的，由县以上水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚：（一）对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高不得超过一万元；（二）对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高不得超过二十万元。
按引导语核对前两项的归属
-/
def check_f7223c0aa50d_40 : Rule :=
  ⟨"违反本条例规定，在容易发生水土流失的沟壑边坡、沟头上部及山脊地带，水库库区周边地带，严重沙化区，崩塌、滑坡危险区及泥石流易发区等禁止区域内，从事取土、挖砂、采石等活动造成水土流失的，由县以上水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚", .member, "对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高不得超过一万元", "对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高不得超过二十万元"⟩
theorem rule_f7223c0aa50d_40 (e : Evidence) (i : Position) :
    review check_f7223c0aa50d_40 e i = .listed ↔
    e.applies check_f7223c0aa50d_40 i (words check_f7223c0aa50d_40 i) = .yes ∧
    e.fact check_f7223c0aa50d_40 i (words check_f7223c0aa50d_40 i) = .yes :=
  positive_iff check_f7223c0aa50d_40 e i
example : tests check_f7223c0aa50d_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第七条（节选）　公民对下列需要代理的民事、行政等法律事项，因经济困难没有委托代理人的，可以申请法律援助：（一）依法请求国家赔偿或者行政补偿的；（二）请求给予社会保险待遇或者最低生活保障待遇的；
按引导语核对前两项的归属
-/
def check_0d78b7c20544_7 : Rule :=
  ⟨"公民对下列需要代理的民事、行政等法律事项，因经济困难没有委托代理人的，可以申请法律援助", .member, "依法请求国家赔偿或者行政补偿的", "请求给予社会保险待遇或者最低生活保障待遇的"⟩
theorem rule_0d78b7c20544_7 (e : Evidence) (i : Position) :
    review check_0d78b7c20544_7 e i = .listed ↔
    e.applies check_0d78b7c20544_7 i (words check_0d78b7c20544_7 i) = .yes ∧
    e.fact check_0d78b7c20544_7 i (words check_0d78b7c20544_7 i) = .yes :=
  positive_iff check_0d78b7c20544_7 e i
example : tests check_0d78b7c20544_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第十二条（节选）　省自然资源主管部门负责组织实施以下基础测绘项目：（一）建立和维护全省统一的大地控制网和高程控制网；（二）组织实施省级基础航空摄影，统筹获取和分发全省基础地理信息的遥感影像资料；
按引导语核对前两项的归属
-/
def check_fa85c2912a87_12 : Rule :=
  ⟨"省自然资源主管部门负责组织实施以下基础测绘项目", .member, "建立和维护全省统一的大地控制网和高程控制网", "组织实施省级基础航空摄影，统筹获取和分发全省基础地理信息的遥感影像资料"⟩
theorem rule_fa85c2912a87_12 (e : Evidence) (i : Position) :
    review check_fa85c2912a87_12 e i = .listed ↔
    e.applies check_fa85c2912a87_12 i (words check_fa85c2912a87_12 i) = .yes ∧
    e.fact check_fa85c2912a87_12 i (words check_fa85c2912a87_12 i) = .yes :=
  positive_iff check_fa85c2912a87_12 e i
example : tests check_fa85c2912a87_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十四条（节选）　为网络交易提供信用评价服务的经营者，有下列行为之一的，由市场监督管理部门予以警告，没收违法所得，责令限期改正；逾期不改正的，按照下列规定予以罚款：（一）任意调整信用级别或者相关信息的，处一万元罚款；（二）将收集的信用信息用于非法用途的，处三万元罚款。
按引导语核对前两项的归属
-/
def check_7a9adcfda7c8_54 : Rule :=
  ⟨"为网络交易提供信用评价服务的经营者，有下列行为之一的，由市场监督管理部门予以警告，没收违法所得，责令限期改正；逾期不改正的，按照下列规定予以罚款", .member, "任意调整信用级别或者相关信息的，处一万元罚款", "将收集的信用信息用于非法用途的，处三万元罚款"⟩
theorem rule_7a9adcfda7c8_54 (e : Evidence) (i : Position) :
    review check_7a9adcfda7c8_54 e i = .listed ↔
    e.applies check_7a9adcfda7c8_54 i (words check_7a9adcfda7c8_54 i) = .yes ∧
    e.fact check_7a9adcfda7c8_54 i (words check_7a9adcfda7c8_54 i) = .yes :=
  positive_iff check_7a9adcfda7c8_54 e i
example : tests check_7a9adcfda7c8_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十九条（节选）　公民应当履行下列消防安全义务：（一）遵守消防法律、法规和消防安全规定，提高消防安全意识；（二）安全用火、用电、用油、用气；
按引导语核对前两项义务
-/
def check_7de84bb45287_19 : Rule :=
  ⟨"公民应当履行下列消防安全义务", .must, "遵守消防法律、法规和消防安全规定，提高消防安全意识", "安全用火、用电、用油、用气"⟩
theorem rule_7de84bb45287_19 (e : Evidence) (i : Position) :
    review check_7de84bb45287_19 e i = .fulfilled ↔
    e.applies check_7de84bb45287_19 i (words check_7de84bb45287_19 i) = .yes ∧
    e.fact check_7de84bb45287_19 i (words check_7de84bb45287_19 i) = .yes :=
  positive_iff check_7de84bb45287_19 e i
example : tests check_7de84bb45287_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四十九条（节选）　物业服务企业应当履行以下义务：（一）按照物业服务合同约定，提供物业服务；（二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
按引导语核对前两项义务
-/
def check_c717c743a0b1_49 : Rule :=
  ⟨"物业服务企业应当履行以下义务", .must, "按照物业服务合同约定，提供物业服务", "及时向业主、物业使用人告知安全合理使用物业的注意事项"⟩
theorem rule_c717c743a0b1_49 (e : Evidence) (i : Position) :
    review check_c717c743a0b1_49 e i = .fulfilled ↔
    e.applies check_c717c743a0b1_49 i (words check_c717c743a0b1_49 i) = .yes ∧
    e.fact check_c717c743a0b1_49 i (words check_c717c743a0b1_49 i) = .yes :=
  positive_iff check_c717c743a0b1_49 e i
example : tests check_c717c743a0b1_49 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八十七条（节选）　本条例下列用语的含义是：（一）物业使用人，是指物业的承租人和实际使用物业的其他人；（二）共用部位，是指房屋主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、户外墙面、门厅、管道及电梯等设施设备井、楼梯间、地面架空层、走廊通道等；
按引导语核对前两项的归属
-/
def check_c717c743a0b1_87 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "物业使用人，是指物业的承租人和实际使用物业的其他人", "共用部位，是指房屋主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、户外墙面、门厅、管道及电梯等设施设备井、楼梯间、地面架空层、走廊通道等"⟩
theorem rule_c717c743a0b1_87 (e : Evidence) (i : Position) :
    review check_c717c743a0b1_87 e i = .listed ↔
    e.applies check_c717c743a0b1_87 i (words check_c717c743a0b1_87 i) = .yes ∧
    e.fact check_c717c743a0b1_87 i (words check_c717c743a0b1_87 i) = .yes :=
  positive_iff check_c717c743a0b1_87 e i
example : tests check_c717c743a0b1_87 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第三十一条（节选）　卫生计生行政主管部门对已经或者有证据表明可能发生生活饮用水污染事件的，应当启动应急预案并采取下列措施：（一）会同集中式供水单位主管部门报本级人民政府同意后，责令集中式供水单位停止供水；（二）责令自建设施供水单位、二次供水设施管理单位立即停止供水；
按引导语核对前两项的归属
-/
def check_cbdfd8f27e8b_31 : Rule :=
  ⟨"卫生计生行政主管部门对已经或者有证据表明可能发生生活饮用水污染事件的，应当启动应急预案并采取下列措施", .member, "会同集中式供水单位主管部门报本级人民政府同意后，责令集中式供水单位停止供水", "责令自建设施供水单位、二次供水设施管理单位立即停止供水"⟩
theorem rule_cbdfd8f27e8b_31 (e : Evidence) (i : Position) :
    review check_cbdfd8f27e8b_31 e i = .listed ↔
    e.applies check_cbdfd8f27e8b_31 i (words check_cbdfd8f27e8b_31 i) = .yes ∧
    e.fact check_cbdfd8f27e8b_31 i (words check_cbdfd8f27e8b_31 i) = .yes :=
  positive_iff check_cbdfd8f27e8b_31 e i
example : tests check_cbdfd8f27e8b_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三十五条（节选）　违反本条例规定，有下列行为之一的，由电力管理部门责令限期改正；逾期不改正的，由电力管理部门处三千元罚款，并可以依法申请拆除或者清除：（一）在水力发电设施水域保护区内炸鱼、捕鱼、游泳、划船及其他可能危及水工建筑物安全的行为；（二）在发电厂、变电站围墙外侧500米区域内烧窑、烧荒或者焚烧垃圾等；
按引导语核对前两项的归属
-/
def check_28c7987d7db7_35 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由电力管理部门责令限期改正；逾期不改正的，由电力管理部门处三千元罚款，并可以依法申请拆除或者清除", .member, "在水力发电设施水域保护区内炸鱼、捕鱼、游泳、划船及其他可能危及水工建筑物安全的行为", "在发电厂、变电站围墙外侧500米区域内烧窑、烧荒或者焚烧垃圾等"⟩
theorem rule_28c7987d7db7_35 (e : Evidence) (i : Position) :
    review check_28c7987d7db7_35 e i = .listed ↔
    e.applies check_28c7987d7db7_35 i (words check_28c7987d7db7_35 i) = .yes ∧
    e.fact check_28c7987d7db7_35 i (words check_28c7987d7db7_35 i) = .yes :=
  positive_iff check_28c7987d7db7_35 e i
example : tests check_28c7987d7db7_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第十六条（节选）　知识产权主管部门和管理部门开展行政执法时，依法行使下列职权：（一）采用测量、拍照、摄像等方式对涉嫌违法行为的场所实施现场检查；（二）查阅、复制当事人与涉嫌违法行为有关的经营记录、票据、账簿、合同等资料，要求当事人提供与被调查行为有关的其他资料；
按引导语核对前两项的归属
-/
def check_250f920bf3a6_16 : Rule :=
  ⟨"知识产权主管部门和管理部门开展行政执法时，依法行使下列职权", .member, "采用测量、拍照、摄像等方式对涉嫌违法行为的场所实施现场检查", "查阅、复制当事人与涉嫌违法行为有关的经营记录、票据、账簿、合同等资料，要求当事人提供与被调查行为有关的其他资料"⟩
theorem rule_250f920bf3a6_16 (e : Evidence) (i : Position) :
    review check_250f920bf3a6_16 e i = .listed ↔
    e.applies check_250f920bf3a6_16 i (words check_250f920bf3a6_16 i) = .yes ∧
    e.fact check_250f920bf3a6_16 i (words check_250f920bf3a6_16 i) = .yes :=
  positive_iff check_250f920bf3a6_16 e i
example : tests check_250f920bf3a6_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四十二条（节选）　自然人、法人和非法人组织有下列知识产权失信行为之一的，应当将其列入严重失信名单：（一）在人民法院或者行政机关作出知识产权侵权行为成立的判决或者决定后，有履行能力但拒不履行、逃避执行的；（二）故意侵犯他人知识产权，构成犯罪的；
按引导语核对前两项的归属
-/
def check_250f920bf3a6_42 : Rule :=
  ⟨"自然人、法人和非法人组织有下列知识产权失信行为之一的，应当将其列入严重失信名单", .member, "在人民法院或者行政机关作出知识产权侵权行为成立的判决或者决定后，有履行能力但拒不履行、逃避执行的", "故意侵犯他人知识产权，构成犯罪的"⟩
theorem rule_250f920bf3a6_42 (e : Evidence) (i : Position) :
    review check_250f920bf3a6_42 e i = .listed ↔
    e.applies check_250f920bf3a6_42 i (words check_250f920bf3a6_42 i) = .yes ∧
    e.fact check_250f920bf3a6_42 i (words check_250f920bf3a6_42 i) = .yes :=
  positive_iff check_250f920bf3a6_42 e i
example : tests check_250f920bf3a6_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十八条（节选）　未取得勘查许可证、采矿许可证，擅自进行勘查、采矿活动的，超越批准的勘查区块、矿区范围进行勘查、采矿活动的，由县级以上自然资源主管部门责令其停止违法行为、赔偿损失、恢复植被；在违法证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可以对用于违法活动的工具、设备等先行登记保存，并按照下列规定处以罚款：（一）无证勘查或越界勘查的，处以勘查项目资金30%的罚款，最多不超过10万元；（二）无证采矿的，没收违法所得，并处以违法所得50%罚款，罚款数额低于10万元的，处以10万元罚款；没有违法所得的，处以10万元罚款；
按引导语核对前两项的归属
-/
def check_4d35f96b8c0c_38 : Rule :=
  ⟨"未取得勘查许可证、采矿许可证，擅自进行勘查、采矿活动的，超越批准的勘查区块、矿区范围进行勘查、采矿活动的，由县级以上自然资源主管部门责令其停止违法行为、赔偿损失、恢复植被；在违法证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可以对用于违法活动的工具、设备等先行登记保存，并按照下列规定处以罚款", .member, "无证勘查或越界勘查的，处以勘查项目资金30%的罚款，最多不超过10万元", "无证采矿的，没收违法所得，并处以违法所得50%罚款，罚款数额低于10万元的，处以10万元罚款；没有违法所得的，处以10万元罚款"⟩
theorem rule_4d35f96b8c0c_38 (e : Evidence) (i : Position) :
    review check_4d35f96b8c0c_38 e i = .listed ↔
    e.applies check_4d35f96b8c0c_38 i (words check_4d35f96b8c0c_38 i) = .yes ∧
    e.fact check_4d35f96b8c0c_38 i (words check_4d35f96b8c0c_38 i) = .yes :=
  positive_iff check_4d35f96b8c0c_38 e i
example : tests check_4d35f96b8c0c_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十八条（节选）　下列领域的严重违法失信的责任主体，应当被列入严重失信主体名单，依法对其实施联合惩戒：（一）在食品药品、生态环境、工程质量、安全生产、消防安全、强制性产品认证等领域严重危害公民身体健康和生命安全的；（二）恶意逃废债务、恶意拖欠货款或者服务费、恶意欠薪、非法集资、合同欺诈、传销、无证照经营、制售假冒伪劣产品和故意侵犯知识产权、出借和借用资质投标、围标串标、虚假广告、侵害消费者或者证券期货投资者合法权益、严重破坏网络空间传播秩序、聚众扰乱社会秩序等严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_3605e77d032a_28 : Rule :=
  ⟨"下列领域的严重违法失信的责任主体，应当被列入严重失信主体名单，依法对其实施联合惩戒", .member, "在食品药品、生态环境、工程质量、安全生产、消防安全、强制性产品认证等领域严重危害公民身体健康和生命安全的", "恶意逃废债务、恶意拖欠货款或者服务费、恶意欠薪、非法集资、合同欺诈、传销、无证照经营、制售假冒伪劣产品和故意侵犯知识产权、出借和借用资质投标、围标串标、虚假广告、侵害消费者或者证券期货投资者合法权益、严重破坏网络空间传播秩序、聚众扰乱社会秩序等严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_3605e77d032a_28 (e : Evidence) (i : Position) :
    review check_3605e77d032a_28 e i = .listed ↔
    e.applies check_3605e77d032a_28 i (words check_3605e77d032a_28 i) = .yes ∧
    e.fact check_3605e77d032a_28 i (words check_3605e77d032a_28 i) = .yes :=
  positive_iff check_3605e77d032a_28 e i
example : tests check_3605e77d032a_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十七条（节选）　信息系统运营、使用单位应当接受公安机关的监督检查和指导，按规定如实提供下列信息系统资料：（一）运行状况记录；（二）安全保护组织、人员情况；
按引导语核对前两项的归属
-/
def check_f66d40c6aacc_17 : Rule :=
  ⟨"信息系统运营、使用单位应当接受公安机关的监督检查和指导，按规定如实提供下列信息系统资料", .member, "运行状况记录", "安全保护组织、人员情况"⟩
theorem rule_f66d40c6aacc_17 (e : Evidence) (i : Position) :
    review check_f66d40c6aacc_17 e i = .listed ↔
    e.applies check_f66d40c6aacc_17 i (words check_f66d40c6aacc_17 i) = .yes ∧
    e.fact check_f66d40c6aacc_17 i (words check_f66d40c6aacc_17 i) = .yes :=
  positive_iff check_f66d40c6aacc_17 e i
example : tests check_f66d40c6aacc_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十九条（节选）　任何单位和个人不得利用信息系统制作、复制、发布和传播下列信息：（一）反对宪法确定的基本原则的；（二）危害国家安全，泄露国家秘密，颠覆国家政权，破坏国家统一的；
按引导语核对前两项禁止事项
-/
def check_f66d40c6aacc_19 : Rule :=
  ⟨"任何单位和个人不得利用信息系统制作、复制、发布和传播下列信息", .ban, "反对宪法确定的基本原则的", "危害国家安全，泄露国家秘密，颠覆国家政权，破坏国家统一的"⟩
theorem rule_f66d40c6aacc_19 (e : Evidence) (i : Position) :
    review check_f66d40c6aacc_19 e i = .prohibited ↔
    e.applies check_f66d40c6aacc_19 i (words check_f66d40c6aacc_19 i) = .yes ∧
    e.fact check_f66d40c6aacc_19 i (words check_f66d40c6aacc_19 i) = .yes :=
  positive_iff check_f66d40c6aacc_19 e i
example : tests check_f66d40c6aacc_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第九条（节选）　任何单位或者个人不得组织或者从事下列活动：（一）攀爬、翻（穿）越铁丝网、铁栅栏、拦阻桩、水上拦阻等边境拦阻设施；（二）在国境桥梁和电站大坝上下游各一百米水域内捕鱼、游泳、滑冰；
按引导语核对前两项禁止事项
-/
def check_3f707828146f_9 : Rule :=
  ⟨"任何单位或者个人不得组织或者从事下列活动", .ban, "攀爬、翻（穿）越铁丝网、铁栅栏、拦阻桩、水上拦阻等边境拦阻设施", "在国境桥梁和电站大坝上下游各一百米水域内捕鱼、游泳、滑冰"⟩
theorem rule_3f707828146f_9 (e : Evidence) (i : Position) :
    review check_3f707828146f_9 e i = .prohibited ↔
    e.applies check_3f707828146f_9 i (words check_3f707828146f_9 i) = .yes ∧
    e.fact check_3f707828146f_9 i (words check_3f707828146f_9 i) = .yes :=
  positive_iff check_3f707828146f_9 e i
example : tests check_3f707828146f_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十条（节选）　未经批准不得从事下列活动，有关主管部门在批准前应当征求外事、移民管理机构等部门的意见：（一）在陆地国界线我侧和界江我岸一侧进行地面测绘、勘探或者拍摄影视节目；（二）砍伐界江我岸一侧和界江中岛屿、沙洲上的树木，在界江以及界江中岛屿、沙洲上挖取砂石、修建堤坝、开渠引水；
按引导语核对前两项的归属
-/
def check_3f707828146f_10 : Rule :=
  ⟨"未经批准不得从事下列活动，有关主管部门在批准前应当征求外事、移民管理机构等部门的意见", .member, "在陆地国界线我侧和界江我岸一侧进行地面测绘、勘探或者拍摄影视节目", "砍伐界江我岸一侧和界江中岛屿、沙洲上的树木，在界江以及界江中岛屿、沙洲上挖取砂石、修建堤坝、开渠引水"⟩
theorem rule_3f707828146f_10 (e : Evidence) (i : Position) :
    review check_3f707828146f_10 e i = .listed ↔
    e.applies check_3f707828146f_10 i (words check_3f707828146f_10 i) = .yes ∧
    e.fact check_3f707828146f_10 i (words check_3f707828146f_10 i) = .yes :=
  positive_iff check_3f707828146f_10 e i
example : tests check_3f707828146f_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十三条（节选）　食品摊贩从事食品经营活动应当符合食品安全标准，并符合下列要求：（一）具有符合食品卫生条件的售货亭、棚、车、台等设施和防雨、防尘、防蝇等设施；（二）保持环境整洁，保持个人卫生，接触直接入口食品时，佩戴口罩；
按引导语核对前两项义务
-/
def check_7eb974fe22eb_53 : Rule :=
  ⟨"食品摊贩从事食品经营活动应当符合食品安全标准，并符合下列要求", .must, "具有符合食品卫生条件的售货亭、棚、车、台等设施和防雨、防尘、防蝇等设施", "保持环境整洁，保持个人卫生，接触直接入口食品时，佩戴口罩"⟩
theorem rule_7eb974fe22eb_53 (e : Evidence) (i : Position) :
    review check_7eb974fe22eb_53 e i = .fulfilled ↔
    e.applies check_7eb974fe22eb_53 i (words check_7eb974fe22eb_53 i) = .yes ∧
    e.fact check_7eb974fe22eb_53 i (words check_7eb974fe22eb_53 i) = .yes :=
  positive_iff check_7eb974fe22eb_53 e i
example : tests check_7eb974fe22eb_53 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
