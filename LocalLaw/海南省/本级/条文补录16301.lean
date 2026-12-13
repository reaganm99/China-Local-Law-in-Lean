import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十四条（节选）　海南热带雨林国家公园一般控制区仅允许开展下列人为活动：（一）核心保护区允许开展的活动；（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
按引导语核对前两项的归属
-/
def check_498efbd5e64d_24 : Rule :=
  ⟨"海南热带雨林国家公园一般控制区仅允许开展下列人为活动", .member, "核心保护区允许开展的活动", "符合国土空间规划且无法避让的重要基础设施的建设、运行和维护"⟩
theorem rule_498efbd5e64d_24 (e : Evidence) (i : Position) :
    review check_498efbd5e64d_24 e i = .listed ↔
    e.applies check_498efbd5e64d_24 i (words check_498efbd5e64d_24 i) = .yes ∧
    e.fact check_498efbd5e64d_24 i (words check_498efbd5e64d_24 i) = .yes :=
  positive_iff check_498efbd5e64d_24 e i
example : tests check_498efbd5e64d_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十九条（节选）　省人大常委会、省人民政府对办理代表建议、批评和意见工作成效显著的单位、个人予以表彰和奖励；对有下列情形之一的单位或者个人，予以通报批评，并责令改正；情节严重的，由有管理权限的部门对单位负责人及其他有关责任人员给予行政处分：（一）违反本条例第十一条规定的；（二）无正当理由逾期不办理建议、批评和意见，或者办理答复后不按计划落实又不说明原因的；
按引导语核对前两项的归属
-/
def check_a51730f02f87_29 : Rule :=
  ⟨"省人大常委会、省人民政府对办理代表建议、批评和意见工作成效显著的单位、个人予以表彰和奖励；对有下列情形之一的单位或者个人，予以通报批评，并责令改正；情节严重的，由有管理权限的部门对单位负责人及其他有关责任人员给予行政处分", .member, "违反本条例第十一条规定的", "无正当理由逾期不办理建议、批评和意见，或者办理答复后不按计划落实又不说明原因的"⟩
theorem rule_a51730f02f87_29 (e : Evidence) (i : Position) :
    review check_a51730f02f87_29 e i = .listed ↔
    e.applies check_a51730f02f87_29 i (words check_a51730f02f87_29 i) = .yes ∧
    e.fact check_a51730f02f87_29 i (words check_a51730f02f87_29 i) = .yes :=
  positive_iff check_a51730f02f87_29 e i
example : tests check_a51730f02f87_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第四条（节选）　省人大常委会任免本省国家权力机关中的下列人员：（一）在省人民代表大会闭会期间，根据省人大常委会主任会议的提名，任免省人民代表大会专门委员会的个别副主任委员和部分委员；（二）根据省人大常委会主任会议的提名，任免省人大常委会代表资格审查委员会主任委员、副主任委员、委员；
按引导语核对前两项的归属
-/
def check_172da9795a45_4 : Rule :=
  ⟨"省人大常委会任免本省国家权力机关中的下列人员", .member, "在省人民代表大会闭会期间，根据省人大常委会主任会议的提名，任免省人民代表大会专门委员会的个别副主任委员和部分委员", "根据省人大常委会主任会议的提名，任免省人大常委会代表资格审查委员会主任委员、副主任委员、委员"⟩
theorem rule_172da9795a45_4 (e : Evidence) (i : Position) :
    review check_172da9795a45_4 e i = .listed ↔
    e.applies check_172da9795a45_4 i (words check_172da9795a45_4 i) = .yes ∧
    e.fact check_172da9795a45_4 i (words check_172da9795a45_4 i) = .yes :=
  positive_iff check_172da9795a45_4 e i
example : tests check_172da9795a45_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三十条（节选）　辅警在履行职责过程中，有下列情形之一，应当回避；当事人或者其法定代理人有权提出回避申请：（一）是案（事）件的当事人或者当事人的近亲属的；（二）本人或者其近亲属与案（事）件有利害关系的；
按引导语核对前两项的归属
-/
def check_1f63e24732fc_30 : Rule :=
  ⟨"辅警在履行职责过程中，有下列情形之一，应当回避；当事人或者其法定代理人有权提出回避申请", .member, "是案（事）件的当事人或者当事人的近亲属的", "本人或者其近亲属与案（事）件有利害关系的"⟩
theorem rule_1f63e24732fc_30 (e : Evidence) (i : Position) :
    review check_1f63e24732fc_30 e i = .listed ↔
    e.applies check_1f63e24732fc_30 i (words check_1f63e24732fc_30 i) = .yes ∧
    e.fact check_1f63e24732fc_30 i (words check_1f63e24732fc_30 i) = .yes :=
  positive_iff check_1f63e24732fc_30 e i
example : tests check_1f63e24732fc_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十二条（节选）　居家社区养老服务主要包括以下内容：（一）生活照料、助餐、助浴、助洁、助行、代缴代购等日常生活服务；（二）居家护理、健康管理、医疗康复、安宁疗护等健康护理服务；
按引导语核对前两项的归属
-/
def check_0fd56186d8c8_12 : Rule :=
  ⟨"居家社区养老服务主要包括以下内容", .member, "生活照料、助餐、助浴、助洁、助行、代缴代购等日常生活服务", "居家护理、健康管理、医疗康复、安宁疗护等健康护理服务"⟩
theorem rule_0fd56186d8c8_12 (e : Evidence) (i : Position) :
    review check_0fd56186d8c8_12 e i = .listed ↔
    e.applies check_0fd56186d8c8_12 i (words check_0fd56186d8c8_12 i) = .yes ∧
    e.fact check_0fd56186d8c8_12 i (words check_0fd56186d8c8_12 i) = .yes :=
  positive_iff check_0fd56186d8c8_12 e i
example : tests check_0fd56186d8c8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二十二条（节选）　对列入农产品质量安全严重失信主体名单的单位和个人，应当实施以下惩戒措施：（一）列为重点监管对象，加大日常监管和查验力度，提高随机抽查的比例和频次；（二）运输农产品出省时，不适用快捷、便利性政策措施；
按引导语核对前两项的归属
-/
def check_bd1d39290ad4_22 : Rule :=
  ⟨"对列入农产品质量安全严重失信主体名单的单位和个人，应当实施以下惩戒措施", .member, "列为重点监管对象，加大日常监管和查验力度，提高随机抽查的比例和频次", "运输农产品出省时，不适用快捷、便利性政策措施"⟩
theorem rule_bd1d39290ad4_22 (e : Evidence) (i : Position) :
    review check_bd1d39290ad4_22 e i = .listed ↔
    e.applies check_bd1d39290ad4_22 i (words check_bd1d39290ad4_22 i) = .yes ∧
    e.fact check_bd1d39290ad4_22 i (words check_bd1d39290ad4_22 i) = .yes :=
  positive_iff check_bd1d39290ad4_22 e i
example : tests check_bd1d39290ad4_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第七条（节选）　劳动保障行政部门依法对下列用工事项进行监督检查：（一）用人单位遵守禁止使用童工规定的情况；（二）用人单位遵守女职工和未成年工特殊劳动保护规定的情况；
按引导语核对前两项的归属
-/
def check_5222498be841_7 : Rule :=
  ⟨"劳动保障行政部门依法对下列用工事项进行监督检查", .member, "用人单位遵守禁止使用童工规定的情况", "用人单位遵守女职工和未成年工特殊劳动保护规定的情况"⟩
theorem rule_5222498be841_7 (e : Evidence) (i : Position) :
    review check_5222498be841_7 e i = .listed ↔
    e.applies check_5222498be841_7 i (words check_5222498be841_7 i) = .yes ∧
    e.fact check_5222498be841_7 i (words check_5222498be841_7 i) = .yes :=
  positive_iff check_5222498be841_7 e i
example : tests check_5222498be841_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第四条（节选）　各级人大常委会信访工作的任务：(一)受理和接待人民群众的来信来访；(二)受理人大常委会组成人员交办的信访事项；
按引导语核对前两项的归属
-/
def check_c556b32112ac_4 : Rule :=
  ⟨"各级人大常委会信访工作的任务", .member, "受理和接待人民群众的来信来访", "受理人大常委会组成人员交办的信访事项"⟩
theorem rule_c556b32112ac_4 (e : Evidence) (i : Position) :
    review check_c556b32112ac_4 e i = .listed ↔
    e.applies check_c556b32112ac_4 i (words check_c556b32112ac_4 i) = .yes ∧
    e.fact check_c556b32112ac_4 i (words check_c556b32112ac_4 i) = .yes :=
  positive_iff check_c556b32112ac_4 e i
example : tests check_c556b32112ac_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第五条（节选）　各级人大常委会办理下列范围内的人民群众来信来访：(一)对本级人大及其常委会通过的决议、决定和制定的地方性法规的建议、批评和意见；(二)对本级人大及其常委会工作的建议、批评和意见；
按引导语核对前两项的归属
-/
def check_c556b32112ac_5 : Rule :=
  ⟨"各级人大常委会办理下列范围内的人民群众来信来访", .member, "对本级人大及其常委会通过的决议、决定和制定的地方性法规的建议、批评和意见", "对本级人大及其常委会工作的建议、批评和意见"⟩
theorem rule_c556b32112ac_5 (e : Evidence) (i : Position) :
    review check_c556b32112ac_5 e i = .listed ↔
    e.applies check_c556b32112ac_5 i (words check_c556b32112ac_5 i) = .yes ∧
    e.fact check_c556b32112ac_5 i (words check_c556b32112ac_5 i) = .yes :=
  positive_iff check_c556b32112ac_5 e i
example : tests check_c556b32112ac_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五条（节选）　下列土地属于全民所有即国家所有：（一）城市市区的土地；（二）农村和城市郊区中已经依法没收、征收、征购为国有的土地；
按引导语核对前两项的归属
-/
def check_21ef2179a007_5 : Rule :=
  ⟨"下列土地属于全民所有即国家所有", .member, "城市市区的土地", "农村和城市郊区中已经依法没收、征收、征购为国有的土地"⟩
theorem rule_21ef2179a007_5 (e : Evidence) (i : Position) :
    review check_21ef2179a007_5 e i = .listed ↔
    e.applies check_21ef2179a007_5 i (words check_21ef2179a007_5 i) = .yes ∧
    e.fact check_21ef2179a007_5 i (words check_21ef2179a007_5 i) = .yes :=
  positive_iff check_21ef2179a007_5 e i
example : tests check_21ef2179a007_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十七条（节选）　在土地所有权和使用权争议未解决之前，争议的任何一方除继续进行正常的生产、生活活动外，不得有改变土地利用现状的下列行为：（一）砍伐、损毁争议土地上的作物、建筑物或者构筑物的；（二）在争议土地上套种、抢种、圈占或者采取其他方式损毁作物侵占土地的；
按引导语核对前两项的归属
-/
def check_21ef2179a007_47 : Rule :=
  ⟨"在土地所有权和使用权争议未解决之前，争议的任何一方除继续进行正常的生产、生活活动外，不得有改变土地利用现状的下列行为", .member, "砍伐、损毁争议土地上的作物、建筑物或者构筑物的", "在争议土地上套种、抢种、圈占或者采取其他方式损毁作物侵占土地的"⟩
theorem rule_21ef2179a007_47 (e : Evidence) (i : Position) :
    review check_21ef2179a007_47 e i = .listed ↔
    e.applies check_21ef2179a007_47 i (words check_21ef2179a007_47 i) = .yes ∧
    e.fact check_21ef2179a007_47 i (words check_21ef2179a007_47 i) = .yes :=
  positive_iff check_21ef2179a007_47 e i
example : tests check_21ef2179a007_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第二条（节选）　本条例适用于本省城镇下列用人单位及其从业人员：（一）企业及其从业人员；（二）民办非企业单位、基金会、律师事务所、会计师事务所等组织及其从业人员；
按引导语核对前两项的归属
-/
def check_5be887f8ce9a_2 : Rule :=
  ⟨"本条例适用于本省城镇下列用人单位及其从业人员", .member, "企业及其从业人员", "民办非企业单位、基金会、律师事务所、会计师事务所等组织及其从业人员"⟩
theorem rule_5be887f8ce9a_2 (e : Evidence) (i : Position) :
    review check_5be887f8ce9a_2 e i = .listed ↔
    e.applies check_5be887f8ce9a_2 i (words check_5be887f8ce9a_2 i) = .yes ∧
    e.fact check_5be887f8ce9a_2 i (words check_5be887f8ce9a_2 i) = .yes :=
  positive_iff check_5be887f8ce9a_2 e i
example : tests check_5be887f8ce9a_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十一条（节选）　生育保险基金来源：（一）生育保险费；（二）生育保险基金的利息收入；
按引导语核对前两项的归属
-/
def check_fb8c9920aa3f_11 : Rule :=
  ⟨"生育保险基金来源", .member, "生育保险费", "生育保险基金的利息收入"⟩
theorem rule_fb8c9920aa3f_11 (e : Evidence) (i : Position) :
    review check_fb8c9920aa3f_11 e i = .listed ↔
    e.applies check_fb8c9920aa3f_11 i (words check_fb8c9920aa3f_11 i) = .yes ∧
    e.fact check_fb8c9920aa3f_11 i (words check_fb8c9920aa3f_11 i) = .yes :=
  positive_iff check_fb8c9920aa3f_11 e i
example : tests check_fb8c9920aa3f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十一条（节选）　下列生育及其并发症医疗费用、计划生育手术医疗费用，生育保险基金不予支付：（一）不符合本省生育保险药品目录、诊疗项目和医疗服务设施项目规定的；（二）在国外或者香港、澳门特别行政区以及台湾地区发生的；
按引导语核对前两项的归属
-/
def check_fb8c9920aa3f_21 : Rule :=
  ⟨"下列生育及其并发症医疗费用、计划生育手术医疗费用，生育保险基金不予支付", .member, "不符合本省生育保险药品目录、诊疗项目和医疗服务设施项目规定的", "在国外或者香港、澳门特别行政区以及台湾地区发生的"⟩
theorem rule_fb8c9920aa3f_21 (e : Evidence) (i : Position) :
    review check_fb8c9920aa3f_21 e i = .listed ↔
    e.applies check_fb8c9920aa3f_21 i (words check_fb8c9920aa3f_21 i) = .yes ∧
    e.fact check_fb8c9920aa3f_21 i (words check_fb8c9920aa3f_21 i) = .yes :=
  positive_iff check_fb8c9920aa3f_21 e i
example : tests check_fb8c9920aa3f_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第六条（节选）　人民调解委员会依法自主开展调解活动，其任务是:（一）调解民间纠纷，防止纠纷激化；（二）通过调解工作开展法制宣传教育；
按引导语核对前两项的归属
-/
def check_78e0ec4873ab_6 : Rule :=
  ⟨"人民调解委员会依法自主开展调解活动，其任务是", .member, "调解民间纠纷，防止纠纷激化", "通过调解工作开展法制宣传教育"⟩
theorem rule_78e0ec4873ab_6 (e : Evidence) (i : Position) :
    review check_78e0ec4873ab_6 e i = .listed ↔
    e.applies check_78e0ec4873ab_6 i (words check_78e0ec4873ab_6 i) = .yes ∧
    e.fact check_78e0ec4873ab_6 i (words check_78e0ec4873ab_6 i) = .yes :=
  positive_iff check_78e0ec4873ab_6 e i
example : tests check_78e0ec4873ab_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第八条（节选）　下列情形应当使用规范汉字：（一）国家机关及其他具有公共管理职能组织的公文、证件、印章等公务用字；（二）学校、幼儿园及其他教育机构的汉语文教材、讲义、讲稿、试卷、板报、板书等教育教学用字；
按引导语核对前两项的归属
-/
def check_93a2bf78f879_8 : Rule :=
  ⟨"下列情形应当使用规范汉字", .member, "国家机关及其他具有公共管理职能组织的公文、证件、印章等公务用字", "学校、幼儿园及其他教育机构的汉语文教材、讲义、讲稿、试卷、板报、板书等教育教学用字"⟩
theorem rule_93a2bf78f879_8 (e : Evidence) (i : Position) :
    review check_93a2bf78f879_8 e i = .listed ↔
    e.applies check_93a2bf78f879_8 i (words check_93a2bf78f879_8 i) = .yes ∧
    e.fact check_93a2bf78f879_8 i (words check_93a2bf78f879_8 i) = .yes :=
  positive_iff check_93a2bf78f879_8 e i
example : tests check_93a2bf78f879_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十五条（节选）　财政部门应当在本部门职责范围内，对参加政府采购评审活动的专家进行监督检查：（一）专业水平和执业能力情况；（二）熟悉和掌握政府采购法律、行政法规和规章制度情况；
按引导语核对前两项的归属
-/
def check_fcd4a79e07d1_35 : Rule :=
  ⟨"财政部门应当在本部门职责范围内，对参加政府采购评审活动的专家进行监督检查", .member, "专业水平和执业能力情况", "熟悉和掌握政府采购法律、行政法规和规章制度情况"⟩
theorem rule_fcd4a79e07d1_35 (e : Evidence) (i : Position) :
    review check_fcd4a79e07d1_35 e i = .listed ↔
    e.applies check_fcd4a79e07d1_35 i (words check_fcd4a79e07d1_35 i) = .yes ∧
    e.fact check_fcd4a79e07d1_35 i (words check_fcd4a79e07d1_35 i) = .yes :=
  positive_iff check_fcd4a79e07d1_35 e i
example : tests check_fcd4a79e07d1_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十四条（节选）　供应商有下列情形之一的，由财政部门给予警告；情节严重的，禁止参加政府采购活动一至三年；构成犯罪的，依法追究刑事责任：（一）收到中标、成交通知书后无正当理由拖延或者放弃与采购人签订采购合同的；（二）无正当理由拒不履行或者拖延履行采购合同义务的；
按引导语核对前两项的归属
-/
def check_fcd4a79e07d1_44 : Rule :=
  ⟨"供应商有下列情形之一的，由财政部门给予警告；情节严重的，禁止参加政府采购活动一至三年；构成犯罪的，依法追究刑事责任", .member, "收到中标、成交通知书后无正当理由拖延或者放弃与采购人签订采购合同的", "无正当理由拒不履行或者拖延履行采购合同义务的"⟩
theorem rule_fcd4a79e07d1_44 (e : Evidence) (i : Position) :
    review check_fcd4a79e07d1_44 e i = .listed ↔
    e.applies check_fcd4a79e07d1_44 i (words check_fcd4a79e07d1_44 i) = .yes ∧
    e.fact check_fcd4a79e07d1_44 i (words check_fcd4a79e07d1_44 i) = .yes :=
  positive_iff check_fcd4a79e07d1_44 e i
example : tests check_fcd4a79e07d1_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第十一条（节选）　经营者向消费者提供商品或者服务，不得有下列行为：(一)在商品中掺杂、掺假、以假充真、以次充好；(二)销售失效、变质的商品；
按引导语核对前两项禁止事项
-/
def check_f748abf5ed92_11 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，不得有下列行为", .ban, "在商品中掺杂、掺假、以假充真、以次充好", "销售失效、变质的商品"⟩
theorem rule_f748abf5ed92_11 (e : Evidence) (i : Position) :
    review check_f748abf5ed92_11 e i = .prohibited ↔
    e.applies check_f748abf5ed92_11 i (words check_f748abf5ed92_11 i) = .yes ∧
    e.fact check_f748abf5ed92_11 i (words check_f748abf5ed92_11 i) = .yes :=
  positive_iff check_f748abf5ed92_11 e i
example : tests check_f748abf5ed92_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十条（节选）　驾驶机动车违反限速规定的，对驾驶人按下列规定处罚：（一）超过规定时速20%不足50%的，处200元罚款；（二）超过规定时速50%不足70%的，处500元罚款；
按引导语核对前两项的归属
-/
def check_e83476478a4d_70 : Rule :=
  ⟨"驾驶机动车违反限速规定的，对驾驶人按下列规定处罚", .member, "超过规定时速20%不足50%的，处200元罚款", "超过规定时速50%不足70%的，处500元罚款"⟩
theorem rule_e83476478a4d_70 (e : Evidence) (i : Position) :
    review check_e83476478a4d_70 e i = .listed ↔
    e.applies check_e83476478a4d_70 i (words check_e83476478a4d_70 i) = .yes ∧
    e.fact check_e83476478a4d_70 i (words check_e83476478a4d_70 i) = .yes :=
  positive_iff check_e83476478a4d_70 e i
example : tests check_e83476478a4d_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十四条（节选）　获准举行的集会、游行、示威必须遵守下列规定：(一)遵守宪法和法律，不得反对宪法所确定的基本原则；(二)服从主管机关派出的管理人员的管理；
按引导语核对前两项的归属
-/
def check_b0ec215c7918_14 : Rule :=
  ⟨"获准举行的集会、游行、示威必须遵守下列规定", .member, "遵守宪法和法律，不得反对宪法所确定的基本原则", "服从主管机关派出的管理人员的管理"⟩
theorem rule_b0ec215c7918_14 (e : Evidence) (i : Position) :
    review check_b0ec215c7918_14 e i = .listed ↔
    e.applies check_b0ec215c7918_14 i (words check_b0ec215c7918_14 i) = .yes ∧
    e.fact check_b0ec215c7918_14 i (words check_b0ec215c7918_14 i) = .yes :=
  positive_iff check_b0ec215c7918_14 e i
example : tests check_b0ec215c7918_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十三条（节选）　审计人员在履行审计监督职责时，有下列情形之一的，依法给予行政处分，并可依照有关规定予以问责；构成犯罪的，依法追究刑事责任：（一）隐瞒审计发现的重要问题的；（二）与违法违纪者合谋串通舞弊的；
按引导语核对前两项的归属
-/
def check_c1ad6430e66b_63 : Rule :=
  ⟨"审计人员在履行审计监督职责时，有下列情形之一的，依法给予行政处分，并可依照有关规定予以问责；构成犯罪的，依法追究刑事责任", .member, "隐瞒审计发现的重要问题的", "与违法违纪者合谋串通舞弊的"⟩
theorem rule_c1ad6430e66b_63 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_63 e i = .listed ↔
    e.applies check_c1ad6430e66b_63 i (words check_c1ad6430e66b_63 i) = .yes ∧
    e.fact check_c1ad6430e66b_63 i (words check_c1ad6430e66b_63 i) = .yes :=
  positive_iff check_c1ad6430e66b_63 e i
example : tests check_c1ad6430e66b_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十二条（节选）　单位有下列行为之一的，由县级以上征兵办公室通报批评；情节严重的，由其上级主管部门或者监察部门对单位负责人和直接责任人给予行政处分：(一)不按照规定组织公民进行兵役登记的；(二)隐瞒适龄公民人数或者不接受征兵任务的；
按引导语核对前两项的归属
-/
def check_01ae8465a5f7_42 : Rule :=
  ⟨"单位有下列行为之一的，由县级以上征兵办公室通报批评；情节严重的，由其上级主管部门或者监察部门对单位负责人和直接责任人给予行政处分", .member, "不按照规定组织公民进行兵役登记的", "隐瞒适龄公民人数或者不接受征兵任务的"⟩
theorem rule_01ae8465a5f7_42 (e : Evidence) (i : Position) :
    review check_01ae8465a5f7_42 e i = .listed ↔
    e.applies check_01ae8465a5f7_42 i (words check_01ae8465a5f7_42 i) = .yes ∧
    e.fact check_01ae8465a5f7_42 i (words check_01ae8465a5f7_42 i) = .yes :=
  positive_iff check_01ae8465a5f7_42 e i
example : tests check_01ae8465a5f7_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十三条（节选）　公民应当维护道路交通秩序与安全，遵守下列规定：（一）乘坐公共交通工具时，主动为老、幼、病、残、孕乘客让座；（二）驾驶机动车时，主动避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，通过斑马线时礼让行人；
按引导语核对前两项义务
-/
def check_d75aef215379_13 : Rule :=
  ⟨"公民应当维护道路交通秩序与安全，遵守下列规定", .must, "乘坐公共交通工具时，主动为老、幼、病、残、孕乘客让座", "驾驶机动车时，主动避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，通过斑马线时礼让行人"⟩
theorem rule_d75aef215379_13 (e : Evidence) (i : Position) :
    review check_d75aef215379_13 e i = .fulfilled ↔
    e.applies check_d75aef215379_13 i (words check_d75aef215379_13 i) = .yes ∧
    e.fact check_d75aef215379_13 i (words check_d75aef215379_13 i) = .yes :=
  positive_iff check_d75aef215379_13 e i
example : tests check_d75aef215379_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十四条（节选）　公民应当文明健康生活，遵守下列规定：（一）文明用餐，反对浪费，在公共场所使用公筷公勺；（二）不食用陆生野生动物，不买卖野生动物及其制品；
按引导语核对前两项义务
-/
def check_d75aef215379_14 : Rule :=
  ⟨"公民应当文明健康生活，遵守下列规定", .must, "文明用餐，反对浪费，在公共场所使用公筷公勺", "不食用陆生野生动物，不买卖野生动物及其制品"⟩
theorem rule_d75aef215379_14 (e : Evidence) (i : Position) :
    review check_d75aef215379_14 e i = .fulfilled ↔
    e.applies check_d75aef215379_14 i (words check_d75aef215379_14 i) = .yes ∧
    e.fact check_d75aef215379_14 i (words check_d75aef215379_14 i) = .yes :=
  positive_iff check_d75aef215379_14 e i
example : tests check_d75aef215379_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十五条（节选）　公民应当维护社区文明，遵守下列规定：（一）合理使用公共区域，不占用公用设施，不占用公共绿地种植私人作物，不乱搭乱建；（二）在室内进行装修装饰作业、居家娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理有关规定；
按引导语核对前两项义务
-/
def check_d75aef215379_15 : Rule :=
  ⟨"公民应当维护社区文明，遵守下列规定", .must, "合理使用公共区域，不占用公用设施，不占用公共绿地种植私人作物，不乱搭乱建", "在室内进行装修装饰作业、居家娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理有关规定"⟩
theorem rule_d75aef215379_15 (e : Evidence) (i : Position) :
    review check_d75aef215379_15 e i = .fulfilled ↔
    e.applies check_d75aef215379_15 i (words check_d75aef215379_15 i) = .yes ∧
    e.fact check_d75aef215379_15 i (words check_d75aef215379_15 i) = .yes :=
  positive_iff check_d75aef215379_15 e i
example : tests check_d75aef215379_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十八条（节选）　本条例中有关专业用语：（一）无线电频率，是指无线电波每秒钟振动（重复）的次数；（二）无线电频率划分，是指将某个特定的频带列入频率划分表，规定该频带可以在指定的条件下供一种或者多种地面或者空间无线电业务或者射电天文业务使用；
按引导语核对前两项的归属
-/
def check_f42452526143_58 : Rule :=
  ⟨"本条例中有关专业用语", .member, "无线电频率，是指无线电波每秒钟振动（重复）的次数", "无线电频率划分，是指将某个特定的频带列入频率划分表，规定该频带可以在指定的条件下供一种或者多种地面或者空间无线电业务或者射电天文业务使用"⟩
theorem rule_f42452526143_58 (e : Evidence) (i : Position) :
    review check_f42452526143_58 e i = .listed ↔
    e.applies check_f42452526143_58 i (words check_f42452526143_58 i) = .yes ∧
    e.fact check_f42452526143_58 i (words check_f42452526143_58 i) = .yes :=
  positive_iff check_f42452526143_58 e i
example : tests check_f42452526143_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第四十九条（节选）　有下列贿选行为之一的，由乡级或者县级人民政府负责调查并依法处理；违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）使用金钱、有价证券或者实物拉选票的；（二）贿赂选举工作人员的；
按引导语核对前两项的归属
-/
def check_95be9d924bec_49 : Rule :=
  ⟨"有下列贿选行为之一的，由乡级或者县级人民政府负责调查并依法处理；违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .member, "使用金钱、有价证券或者实物拉选票的", "贿赂选举工作人员的"⟩
theorem rule_95be9d924bec_49 (e : Evidence) (i : Position) :
    review check_95be9d924bec_49 e i = .listed ↔
    e.applies check_95be9d924bec_49 i (words check_95be9d924bec_49 i) = .yes ∧
    e.fact check_95be9d924bec_49 i (words check_95be9d924bec_49 i) = .yes :=
  positive_iff check_95be9d924bec_49 e i
example : tests check_95be9d924bec_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第四条（节选）　实施林长制应当推动下列工作：（一）加强林业资源、重要生态区域和生态脆弱区域保护，建立以国家公园为主体的自然保护地体系，维护生物多样性；（二）加强林业资源生态修复、水土流失治理，科学推进国土绿化，提高森林、湿地、草地质量，提升固碳增汇能力；
按引导语核对前两项的归属
-/
def check_6da3d22aaf0e_4 : Rule :=
  ⟨"实施林长制应当推动下列工作", .member, "加强林业资源、重要生态区域和生态脆弱区域保护，建立以国家公园为主体的自然保护地体系，维护生物多样性", "加强林业资源生态修复、水土流失治理，科学推进国土绿化，提高森林、湿地、草地质量，提升固碳增汇能力"⟩
theorem rule_6da3d22aaf0e_4 (e : Evidence) (i : Position) :
    review check_6da3d22aaf0e_4 e i = .listed ↔
    e.applies check_6da3d22aaf0e_4 i (words check_6da3d22aaf0e_4 i) = .yes ∧
    e.fact check_6da3d22aaf0e_4 i (words check_6da3d22aaf0e_4 i) = .yes :=
  positive_iff check_6da3d22aaf0e_4 e i
example : tests check_6da3d22aaf0e_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第八条（节选）　市、县（区）林长、副林长履行下列职责：（一）组织领导本责任区林业资源保护发展工作，督促落实林业资源保护发展责任，推动林业改革、林业保护发展规划实施，组织制定、实施林长制工作计划和工作方案，组织完成林业资源保护发展目标任务；（二）统筹推进以村（社区）林长、副林长和生态护林员为主体的林业资源源头管理体系建设，加强林业资源网格化、信息化管理；
按引导语核对前两项义务
-/
def check_6da3d22aaf0e_8 : Rule :=
  ⟨"市、县（区）林长、副林长履行下列职责", .must, "组织领导本责任区林业资源保护发展工作，督促落实林业资源保护发展责任，推动林业改革、林业保护发展规划实施，组织制定、实施林长制工作计划和工作方案，组织完成林业资源保护发展目标任务", "统筹推进以村（社区）林长、副林长和生态护林员为主体的林业资源源头管理体系建设，加强林业资源网格化、信息化管理"⟩
theorem rule_6da3d22aaf0e_8 (e : Evidence) (i : Position) :
    review check_6da3d22aaf0e_8 e i = .fulfilled ↔
    e.applies check_6da3d22aaf0e_8 i (words check_6da3d22aaf0e_8 i) = .yes ∧
    e.fact check_6da3d22aaf0e_8 i (words check_6da3d22aaf0e_8 i) = .yes :=
  positive_iff check_6da3d22aaf0e_8 e i
example : tests check_6da3d22aaf0e_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十九条（节选）　违反本条例规定，气象主管机构以及有关单位有下列情形之一的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制和实施气象灾害风险区划、防御规划和应急预案的；（二）未按照规定建设气象灾害防御设施和预警信息接收与传播设施，造成严重后果的；
按引导语核对前两项的归属
-/
def check_8dff7c4621df_49 : Rule :=
  ⟨"违反本条例规定，气象主管机构以及有关单位有下列情形之一的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制和实施气象灾害风险区划、防御规划和应急预案的", "未按照规定建设气象灾害防御设施和预警信息接收与传播设施，造成严重后果的"⟩
theorem rule_8dff7c4621df_49 (e : Evidence) (i : Position) :
    review check_8dff7c4621df_49 e i = .listed ↔
    e.applies check_8dff7c4621df_49 i (words check_8dff7c4621df_49 i) = .yes ∧
    e.fact check_8dff7c4621df_49 i (words check_8dff7c4621df_49 i) = .yes :=
  positive_iff check_8dff7c4621df_49 e i
example : tests check_8dff7c4621df_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第九条（节选）　下列耕地不划为永久基本农田：（一）根据国土空间规划和农业生产结构调整规划，需要退耕还林、还牧、还湖和调整为其他农用地的耕地；（二）国家和省重点建设项目规划范围内的耕地，已列入国家或者本省城镇建设规划近期建设控制区内的耕地，已列入国家或者本省规划的非农业开发区近期建设控制区内的耕地；
按引导语核对前两项的归属
-/
def check_64607af8c7d6_9 : Rule :=
  ⟨"下列耕地不划为永久基本农田", .member, "根据国土空间规划和农业生产结构调整规划，需要退耕还林、还牧、还湖和调整为其他农用地的耕地", "国家和省重点建设项目规划范围内的耕地，已列入国家或者本省城镇建设规划近期建设控制区内的耕地，已列入国家或者本省规划的非农业开发区近期建设控制区内的耕地"⟩
theorem rule_64607af8c7d6_9 (e : Evidence) (i : Position) :
    review check_64607af8c7d6_9 e i = .listed ↔
    e.applies check_64607af8c7d6_9 i (words check_64607af8c7d6_9 i) = .yes ∧
    e.fact check_64607af8c7d6_9 i (words check_64607af8c7d6_9 i) = .yes :=
  positive_iff check_64607af8c7d6_9 e i
example : tests check_64607af8c7d6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三十一条（节选）　外国船舶及其人员进入本省管辖海域，应当遵守国家法律、法规，不得有下列违反沿海边防治安管理的行为：（一）通过本省管辖领海海域时非法停船或者下锚，寻衅滋事；（二）未经查验准许擅自出境入境或者未经批准擅自改变出境入境口岸；
按引导语核对前两项的归属
-/
def check_6ac0902661c9_31 : Rule :=
  ⟨"外国船舶及其人员进入本省管辖海域，应当遵守国家法律、法规，不得有下列违反沿海边防治安管理的行为", .member, "通过本省管辖领海海域时非法停船或者下锚，寻衅滋事", "未经查验准许擅自出境入境或者未经批准擅自改变出境入境口岸"⟩
theorem rule_6ac0902661c9_31 (e : Evidence) (i : Position) :
    review check_6ac0902661c9_31 e i = .listed ↔
    e.applies check_6ac0902661c9_31 i (words check_6ac0902661c9_31 i) = .yes ∧
    e.fact check_6ac0902661c9_31 i (words check_6ac0902661c9_31 i) = .yes :=
  positive_iff check_6ac0902661c9_31 e i
example : tests check_6ac0902661c9_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第四条（节选）　法制宣传教育的基本任务是：（一）普及宪法和法律、法规的基本知识；（二）增强公民法律意识，提高法律素质，引导公民自觉学法、守法和用法，依法行使权利、履行义务、维护合法权益；
按引导语核对前两项的归属
-/
def check_5f1c1849c1ef_4 : Rule :=
  ⟨"法制宣传教育的基本任务是", .member, "普及宪法和法律、法规的基本知识", "增强公民法律意识，提高法律素质，引导公民自觉学法、守法和用法，依法行使权利、履行义务、维护合法权益"⟩
theorem rule_5f1c1849c1ef_4 (e : Evidence) (i : Position) :
    review check_5f1c1849c1ef_4 e i = .listed ↔
    e.applies check_5f1c1849c1ef_4 i (words check_5f1c1849c1ef_4 i) = .yes ∧
    e.fact check_5f1c1849c1ef_4 i (words check_5f1c1849c1ef_4 i) = .yes :=
  positive_iff check_5f1c1849c1ef_4 e i
example : tests check_5f1c1849c1ef_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第十二条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_0b01b1ab2899_12 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_0b01b1ab2899_12 (e : Evidence) (i : Position) :
    review check_0b01b1ab2899_12 e i = .listed ↔
    e.applies check_0b01b1ab2899_12 i (words check_0b01b1ab2899_12 i) = .yes ∧
    e.fact check_0b01b1ab2899_12 i (words check_0b01b1ab2899_12 i) = .yes :=
  positive_iff check_0b01b1ab2899_12 e i
example : tests check_0b01b1ab2899_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二十三条（节选）　在勘查许可证有效期内，有下列变更情形之一的，探矿权人应当向省人民政府自然资源主管部门申请办理变更登记手续：（一）经依法批准扩大勘查区块范围的；（二）探矿权人要求缩小勘查区块范围的；
按引导语核对前两项的归属
-/
def check_06c0be1e6aae_23 : Rule :=
  ⟨"在勘查许可证有效期内，有下列变更情形之一的，探矿权人应当向省人民政府自然资源主管部门申请办理变更登记手续", .member, "经依法批准扩大勘查区块范围的", "探矿权人要求缩小勘查区块范围的"⟩
theorem rule_06c0be1e6aae_23 (e : Evidence) (i : Position) :
    review check_06c0be1e6aae_23 e i = .listed ↔
    e.applies check_06c0be1e6aae_23 i (words check_06c0be1e6aae_23 i) = .yes ∧
    e.fact check_06c0be1e6aae_23 i (words check_06c0be1e6aae_23 i) = .yes :=
  positive_iff check_06c0be1e6aae_23 e i
example : tests check_06c0be1e6aae_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十七条（节选）　在采矿许可证有效期内，有下列变更情形之一的，采矿权人应当向颁发采矿许可证的自然资源主管部门申请办理变更登记手续：（一）经依法批准变更矿区范围的；（二）经依法批准变更主要开采矿种的；
按引导语核对前两项的归属
-/
def check_06c0be1e6aae_47 : Rule :=
  ⟨"在采矿许可证有效期内，有下列变更情形之一的，采矿权人应当向颁发采矿许可证的自然资源主管部门申请办理变更登记手续", .member, "经依法批准变更矿区范围的", "经依法批准变更主要开采矿种的"⟩
theorem rule_06c0be1e6aae_47 (e : Evidence) (i : Position) :
    review check_06c0be1e6aae_47 e i = .listed ↔
    e.applies check_06c0be1e6aae_47 i (words check_06c0be1e6aae_47 i) = .yes ∧
    e.fact check_06c0be1e6aae_47 i (words check_06c0be1e6aae_47 i) = .yes :=
  positive_iff check_06c0be1e6aae_47 e i
example : tests check_06c0be1e6aae_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十四条（节选）　人民法院主要职责：(一)加强刑事审判工作，依法严惩严重危害社会治安的刑事犯罪分子和严重经济犯罪分子；(二)及时审理民事、经济、行政案件，依法调整各种法律关系，做好告诉、申诉工作，纠正错案，减少社会不安定因素；
按引导语核对前两项义务
-/
def check_87004d71769d_14 : Rule :=
  ⟨"人民法院主要职责", .must, "加强刑事审判工作，依法严惩严重危害社会治安的刑事犯罪分子和严重经济犯罪分子", "及时审理民事、经济、行政案件，依法调整各种法律关系，做好告诉、申诉工作，纠正错案，减少社会不安定因素"⟩
theorem rule_87004d71769d_14 (e : Evidence) (i : Position) :
    review check_87004d71769d_14 e i = .fulfilled ↔
    e.applies check_87004d71769d_14 i (words check_87004d71769d_14 i) = .yes ∧
    e.fact check_87004d71769d_14 i (words check_87004d71769d_14 i) = .yes :=
  positive_iff check_87004d71769d_14 e i
example : tests check_87004d71769d_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十九条（节选）　符合下列条件之一的，由各级社会治安综合治理委员会或者有关机关给予表彰奖励；有突出贡献的，由县级以上社会治安综合治理委员会推荐，报请有关机关批准，给予记功、晋级或者授予荣誉称号：(一)落实社会治安综合治理目标管理责任制成绩显著的；(二)检举揭发违法犯罪分子，见义勇为同违法犯罪分子作斗争，事迹突出的；
按引导语核对前两项的归属
-/
def check_87004d71769d_39 : Rule :=
  ⟨"符合下列条件之一的，由各级社会治安综合治理委员会或者有关机关给予表彰奖励；有突出贡献的，由县级以上社会治安综合治理委员会推荐，报请有关机关批准，给予记功、晋级或者授予荣誉称号", .member, "落实社会治安综合治理目标管理责任制成绩显著的", "检举揭发违法犯罪分子，见义勇为同违法犯罪分子作斗争，事迹突出的"⟩
theorem rule_87004d71769d_39 (e : Evidence) (i : Position) :
    review check_87004d71769d_39 e i = .listed ↔
    e.applies check_87004d71769d_39 i (words check_87004d71769d_39 i) = .yes ∧
    e.fact check_87004d71769d_39 i (words check_87004d71769d_39 i) = .yes :=
  positive_iff check_87004d71769d_39 e i
example : tests check_87004d71769d_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十九条（节选）　科协的经费来源：（一）人民政府的拨款和补助；（二）科协依法兴办的企业、事业所得收入和有偿服务收入；
按引导语核对前两项的归属
-/
def check_6ad3129aa173_19 : Rule :=
  ⟨"科协的经费来源", .member, "人民政府的拨款和补助", "科协依法兴办的企业、事业所得收入和有偿服务收入"⟩
theorem rule_6ad3129aa173_19 (e : Evidence) (i : Position) :
    review check_6ad3129aa173_19 e i = .listed ↔
    e.applies check_6ad3129aa173_19 i (words check_6ad3129aa173_19 i) = .yes ∧
    e.fact check_6ad3129aa173_19 i (words check_6ad3129aa173_19 i) = .yes :=
  positive_iff check_6ad3129aa173_19 e i
example : tests check_6ad3129aa173_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第四十二条（节选）　对依照本条例规定列入严重失信主体名单的，可以实施下列惩戒措施：（一）在行政管理和公共服务中，不适用告知承诺制等便利措施；（二）列为重点监管对象，加大日常监管和查验力度，提高随机抽查的比例和频次；
按引导语核对前两项的归属
-/
def check_6f95e019e52d_42 : Rule :=
  ⟨"对依照本条例规定列入严重失信主体名单的，可以实施下列惩戒措施", .member, "在行政管理和公共服务中，不适用告知承诺制等便利措施", "列为重点监管对象，加大日常监管和查验力度，提高随机抽查的比例和频次"⟩
theorem rule_6f95e019e52d_42 (e : Evidence) (i : Position) :
    review check_6f95e019e52d_42 e i = .listed ↔
    e.applies check_6f95e019e52d_42 i (words check_6f95e019e52d_42 i) = .yes ∧
    e.fact check_6f95e019e52d_42 i (words check_6f95e019e52d_42 i) = .yes :=
  positive_iff check_6f95e019e52d_42 e i
example : tests check_6f95e019e52d_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第五十条（节选）　自然保护区管理机构违反本条例规定，有下列行为之一的，由有关自然保护区主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未经批准变更自然保护区总体规划的；（二）擅自改变自然保护区区界的；
按引导语核对前两项的归属
-/
def check_91fccf5c65b4_50 : Rule :=
  ⟨"自然保护区管理机构违反本条例规定，有下列行为之一的，由有关自然保护区主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未经批准变更自然保护区总体规划的", "擅自改变自然保护区区界的"⟩
theorem rule_91fccf5c65b4_50 (e : Evidence) (i : Position) :
    review check_91fccf5c65b4_50 e i = .listed ↔
    e.applies check_91fccf5c65b4_50 i (words check_91fccf5c65b4_50 i) = .yes ∧
    e.fact check_91fccf5c65b4_50 i (words check_91fccf5c65b4_50 i) = .yes :=
  positive_iff check_91fccf5c65b4_50 e i
example : tests check_91fccf5c65b4_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十四条（节选）　计量行政部门对计量器具的质量和商品、服务量值的监督检查依据是：（一）法律、法规、规章和技术规程的规定；（二）产品标准说明、合同、实物样品或其他方式所标明的符合法律、法规及规章规定的指标；
按引导语核对前两项的归属
-/
def check_80853f44d315_24 : Rule :=
  ⟨"计量行政部门对计量器具的质量和商品、服务量值的监督检查依据是", .member, "法律、法规、规章和技术规程的规定", "产品标准说明、合同、实物样品或其他方式所标明的符合法律、法规及规章规定的指标"⟩
theorem rule_80853f44d315_24 (e : Evidence) (i : Position) :
    review check_80853f44d315_24 e i = .listed ↔
    e.applies check_80853f44d315_24 i (words check_80853f44d315_24 i) = .yes ∧
    e.fact check_80853f44d315_24 i (words check_80853f44d315_24 i) = .yes :=
  positive_iff check_80853f44d315_24 e i
example : tests check_80853f44d315_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
