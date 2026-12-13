import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十六条（节选）　承办人员办理代表建议、批评和意见，有下列情形的，由其所在单位予以批评教育，情节严重的，给予处分；其他法律、法规有处理规定的，从其规定：（一）擅自滞留、延误转办代表建议、批评和意见的；（二）敷衍塞责、相互推诿的；
按引导语核对前两项的归属
-/
def check_6d1388a5ca37_36 : Rule :=
  ⟨"承办人员办理代表建议、批评和意见，有下列情形的，由其所在单位予以批评教育，情节严重的，给予处分；其他法律、法规有处理规定的，从其规定", .member, "擅自滞留、延误转办代表建议、批评和意见的", "敷衍塞责、相互推诿的"⟩
theorem rule_6d1388a5ca37_36 (e : Evidence) (i : Position) :
    review check_6d1388a5ca37_36 e i = .listed ↔
    e.applies check_6d1388a5ca37_36 i (words check_6d1388a5ca37_36 i) = .yes ∧
    e.fact check_6d1388a5ca37_36 i (words check_6d1388a5ca37_36 i) = .yes :=
  positive_iff check_6d1388a5ca37_36 e i
example : tests check_6d1388a5ca37_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十八条（节选）　各级人民政府、有关部门及其工作人员有下列损害营商环境情形的，由有权机关责令改正；造成严重后果的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定在市场准入等领域设置不合理的限制或者排斥条件的；（二）违反规定增加或者变相增加办事事项、办事环节、办事材料、办事时限的；
按引导语核对前两项的归属
-/
def check_f1fa9058ea0b_68 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员有下列损害营商环境情形的，由有权机关责令改正；造成严重后果的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定在市场准入等领域设置不合理的限制或者排斥条件的", "违反规定增加或者变相增加办事事项、办事环节、办事材料、办事时限的"⟩
theorem rule_f1fa9058ea0b_68 (e : Evidence) (i : Position) :
    review check_f1fa9058ea0b_68 e i = .listed ↔
    e.applies check_f1fa9058ea0b_68 i (words check_f1fa9058ea0b_68 i) = .yes ∧
    e.fact check_f1fa9058ea0b_68 i (words check_f1fa9058ea0b_68 i) = .yes :=
  positive_iff check_f1fa9058ea0b_68 e i
example : tests check_f1fa9058ea0b_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第九条（节选）　供电设施与受电设施的分界以及责任分界点，由供电企业与用户在供用电合同中约定；双方没有约定或者约定不明确的，按照下列原则确定：（一）10千伏及以上架空线路供电的，以公用电力设施与用户专用支线连接处的引线搭接点为分界点，分界点及以上电源侧属于供电设施。（二）电缆供电的，以公用电力设施与用户专用支线相连接的电缆头接线端子为分界点，分界点及以上电源侧属于供电设施。
按引导语核对前两项的归属
-/
def check_1932c9dd51bc_9 : Rule :=
  ⟨"供电设施与受电设施的分界以及责任分界点，由供电企业与用户在供用电合同中约定；双方没有约定或者约定不明确的，按照下列原则确定", .member, "10千伏及以上架空线路供电的，以公用电力设施与用户专用支线连接处的引线搭接点为分界点，分界点及以上电源侧属于供电设施", "电缆供电的，以公用电力设施与用户专用支线相连接的电缆头接线端子为分界点，分界点及以上电源侧属于供电设施"⟩
theorem rule_1932c9dd51bc_9 (e : Evidence) (i : Position) :
    review check_1932c9dd51bc_9 e i = .listed ↔
    e.applies check_1932c9dd51bc_9 i (words check_1932c9dd51bc_9 i) = .yes ∧
    e.fact check_1932c9dd51bc_9 i (words check_1932c9dd51bc_9 i) = .yes :=
  positive_iff check_1932c9dd51bc_9 e i
example : tests check_1932c9dd51bc_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第四十三条（节选）　非法用电时间不能确定的，非法用电的电量按照下列方法确定：（一）能查明产量的，按照同类产品平均耗电量乘以产品产量，加上其他辅助用电量抄见电量对比的差额计算；（二）在总表上非法接线用电的，按照总表抄见电量与分表电量及正常损耗之和的差额计算；
按引导语核对前两项的归属
-/
def check_1932c9dd51bc_43 : Rule :=
  ⟨"非法用电时间不能确定的，非法用电的电量按照下列方法确定", .member, "能查明产量的，按照同类产品平均耗电量乘以产品产量，加上其他辅助用电量抄见电量对比的差额计算", "在总表上非法接线用电的，按照总表抄见电量与分表电量及正常损耗之和的差额计算"⟩
theorem rule_1932c9dd51bc_43 (e : Evidence) (i : Position) :
    review check_1932c9dd51bc_43 e i = .listed ↔
    e.applies check_1932c9dd51bc_43 i (words check_1932c9dd51bc_43 i) = .yes ∧
    e.fact check_1932c9dd51bc_43 i (words check_1932c9dd51bc_43 i) = .yes :=
  positive_iff check_1932c9dd51bc_43 e i
example : tests check_1932c9dd51bc_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十五条（节选）　本条例下列用语的含义：（一）政务部门，指各级政府部门和行政执法机构。（二）政务数据，指政务部门在履行职责过程中制作或者获取的，以一定形式记录、保存的文件、资料、图表和数据等各类信息资源。
按引导语核对前两项的归属
-/
def check_2523c83fab3b_55 : Rule :=
  ⟨"本条例下列用语的含义", .member, "政务部门，指各级政府部门和行政执法机构", "政务数据，指政务部门在履行职责过程中制作或者获取的，以一定形式记录、保存的文件、资料、图表和数据等各类信息资源"⟩
theorem rule_2523c83fab3b_55 (e : Evidence) (i : Position) :
    review check_2523c83fab3b_55 e i = .listed ↔
    e.applies check_2523c83fab3b_55 i (words check_2523c83fab3b_55 i) = .yes ∧
    e.fact check_2523c83fab3b_55 i (words check_2523c83fab3b_55 i) = .yes :=
  positive_iff check_2523c83fab3b_55 e i
example : tests check_2523c83fab3b_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第二十一条（节选）　本规定中下列用语的含义：（一）“海水淡化”是指脱除海水中的盐分，生产淡水的过程。（二）“海水淡化浓盐水”是指海水经淡化装置处理后排放的比原水总含盐量高的水。
按引导语核对前两项的归属
-/
def check_7dd19bbaff8f_21 : Rule :=
  ⟨"本规定中下列用语的含义", .member, "“海水淡化”是指脱除海水中的盐分，生产淡水的过程", "“海水淡化浓盐水”是指海水经淡化装置处理后排放的比原水总含盐量高的水"⟩
theorem rule_7dd19bbaff8f_21 (e : Evidence) (i : Position) :
    review check_7dd19bbaff8f_21 e i = .listed ↔
    e.applies check_7dd19bbaff8f_21 i (words check_7dd19bbaff8f_21 i) = .yes ∧
    e.fact check_7dd19bbaff8f_21 i (words check_7dd19bbaff8f_21 i) = .yes :=
  positive_iff check_7dd19bbaff8f_21 e i
example : tests check_7dd19bbaff8f_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十八条（节选）　农民专业合作社的下列情形，按照国家有关规定享受税收优惠：（一）销售本社成员生产的农产品；（二）向本社成员销售农膜、种子、种苗、化肥、农药、农机；
按引导语核对前两项的归属
-/
def check_d0155772349b_28 : Rule :=
  ⟨"农民专业合作社的下列情形，按照国家有关规定享受税收优惠", .member, "销售本社成员生产的农产品", "向本社成员销售农膜、种子、种苗、化肥、农药、农机"⟩
theorem rule_d0155772349b_28 (e : Evidence) (i : Position) :
    review check_d0155772349b_28 e i = .listed ↔
    e.applies check_d0155772349b_28 i (words check_d0155772349b_28 i) = .yes ∧
    e.fact check_d0155772349b_28 i (words check_d0155772349b_28 i) = .yes :=
  positive_iff check_d0155772349b_28 e i
example : tests check_d0155772349b_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十六条（节选）　患者、家属及其他人员有下列行为之一的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：(一)在医疗场所殴打医务人员或者故意伤害医务人员身体、故意损毁公私财物的；(二)在医疗场所设置灵堂、摆放花圈、焚烧纸钱、悬挂横幅、堵塞大门或者以其他方式扰乱医疗秩序的；
按引导语核对前两项的归属
-/
def check_d66391822e46_36 : Rule :=
  ⟨"患者、家属及其他人员有下列行为之一的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "在医疗场所殴打医务人员或者故意伤害医务人员身体、故意损毁公私财物的", "在医疗场所设置灵堂、摆放花圈、焚烧纸钱、悬挂横幅、堵塞大门或者以其他方式扰乱医疗秩序的"⟩
theorem rule_d66391822e46_36 (e : Evidence) (i : Position) :
    review check_d66391822e46_36 e i = .listed ↔
    e.applies check_d66391822e46_36 i (words check_d66391822e46_36 i) = .yes ∧
    e.fact check_d66391822e46_36 i (words check_d66391822e46_36 i) = .yes :=
  positive_iff check_d66391822e46_36 e i
example : tests check_d66391822e46_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第二十五条（节选）　在历史文化名城、名镇、名村、街区保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_cb0a147a2168_25 : Rule :=
  ⟨"在历史文化名城、名镇、名村、街区保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_cb0a147a2168_25 (e : Evidence) (i : Position) :
    review check_cb0a147a2168_25 e i = .prohibited ↔
    e.applies check_cb0a147a2168_25 i (words check_cb0a147a2168_25 i) = .yes ∧
    e.fact check_cb0a147a2168_25 i (words check_cb0a147a2168_25 i) = .yes :=
  positive_iff check_cb0a147a2168_25 e i
example : tests check_cb0a147a2168_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第二十六条（节选）　在历史文化名城、名镇、名村保护范围内进行下列活动，应当保护其传统格局、历史风貌和历史建筑；制订保护方案，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；
按引导语核对前两项的归属
-/
def check_cb0a147a2168_26 : Rule :=
  ⟨"在历史文化名城、名镇、名村保护范围内进行下列活动，应当保护其传统格局、历史风貌和历史建筑；制订保护方案，并依照有关法律、法规的规定办理相关手续", .member, "改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动"⟩
theorem rule_cb0a147a2168_26 (e : Evidence) (i : Position) :
    review check_cb0a147a2168_26 e i = .listed ↔
    e.applies check_cb0a147a2168_26 i (words check_cb0a147a2168_26 i) = .yes ∧
    e.fact check_cb0a147a2168_26 i (words check_cb0a147a2168_26 i) = .yes :=
  positive_iff check_cb0a147a2168_26 e i
example : tests check_cb0a147a2168_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第十条（节选）　具备下列条件的法人或者非法人组织，可以向市司法行政部门申请司法鉴定机构登记：（一）有自己的名称、住所和符合国家有关规定的资金；（二）有明确的司法鉴定业务范围；
按引导语核对前两项的归属
-/
def check_ee98dc9bc782_10 : Rule :=
  ⟨"具备下列条件的法人或者非法人组织，可以向市司法行政部门申请司法鉴定机构登记", .member, "有自己的名称、住所和符合国家有关规定的资金", "有明确的司法鉴定业务范围"⟩
theorem rule_ee98dc9bc782_10 (e : Evidence) (i : Position) :
    review check_ee98dc9bc782_10 e i = .listed ↔
    e.applies check_ee98dc9bc782_10 i (words check_ee98dc9bc782_10 i) = .yes ∧
    e.fact check_ee98dc9bc782_10 i (words check_ee98dc9bc782_10 i) = .yes :=
  positive_iff check_ee98dc9bc782_10 e i
example : tests check_ee98dc9bc782_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十六条（节选）　与司法鉴定事项有利害关系的自然人、法人和非法人组织，认为司法鉴定人或者司法鉴定机构在执业活动中有下列违法违规情形之一的，可以向司法鉴定人执业机构住所地或者司法鉴定机构住所地的区司法行政部门投诉：（一）司法鉴定人私自接受司法鉴定委托的;（二）司法鉴定机构组织未取得司法鉴定人执业证的人员从事司法鉴定业务的；
按引导语核对前两项的归属
-/
def check_ee98dc9bc782_36 : Rule :=
  ⟨"与司法鉴定事项有利害关系的自然人、法人和非法人组织，认为司法鉴定人或者司法鉴定机构在执业活动中有下列违法违规情形之一的，可以向司法鉴定人执业机构住所地或者司法鉴定机构住所地的区司法行政部门投诉", .member, "司法鉴定人私自接受司法鉴定委托的", "司法鉴定机构组织未取得司法鉴定人执业证的人员从事司法鉴定业务的"⟩
theorem rule_ee98dc9bc782_36 (e : Evidence) (i : Position) :
    review check_ee98dc9bc782_36 e i = .listed ↔
    e.applies check_ee98dc9bc782_36 i (words check_ee98dc9bc782_36 i) = .yes ∧
    e.fact check_ee98dc9bc782_36 i (words check_ee98dc9bc782_36 i) = .yes :=
  positive_iff check_ee98dc9bc782_36 e i
example : tests check_ee98dc9bc782_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第四十二条（节选）　司法鉴定人有下列情形之一的，由市司法行政部门给予警告，并责令其改正；拒不改正的，给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记：（一）同时在两个以上司法鉴定机构执业的；（二）超出登记的执业类别执业的；
按引导语核对前两项的归属
-/
def check_ee98dc9bc782_42 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由市司法行政部门给予警告，并责令其改正；拒不改正的，给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记", .member, "同时在两个以上司法鉴定机构执业的", "超出登记的执业类别执业的"⟩
theorem rule_ee98dc9bc782_42 (e : Evidence) (i : Position) :
    review check_ee98dc9bc782_42 e i = .listed ↔
    e.applies check_ee98dc9bc782_42 i (words check_ee98dc9bc782_42 i) = .yes ∧
    e.fact check_ee98dc9bc782_42 i (words check_ee98dc9bc782_42 i) = .yes :=
  positive_iff check_ee98dc9bc782_42 e i
example : tests check_ee98dc9bc782_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第二十六条（节选）　图书、报刊印刷企业应当遵守以下规定：（一）不得印刷伪造、假冒出版单位名称出版的图书、报刊，不得擅自加印和销售承印的图书、报刊，不得将接受委托印刷的图书、报刊纸型及印刷底片等出售、出租、出借或者以其他形式转让给其他单位或者个人；（二）对出版行政部门和出版单位通知停印、封存的图书、报刊，立即停印、封存，不得截留、转移或者销售；
按引导语核对前两项的归属
-/
def check_b45572ad6059_26 : Rule :=
  ⟨"图书、报刊印刷企业应当遵守以下规定", .member, "不得印刷伪造、假冒出版单位名称出版的图书、报刊，不得擅自加印和销售承印的图书、报刊，不得将接受委托印刷的图书、报刊纸型及印刷底片等出售、出租、出借或者以其他形式转让给其他单位或者个人", "对出版行政部门和出版单位通知停印、封存的图书、报刊，立即停印、封存，不得截留、转移或者销售"⟩
theorem rule_b45572ad6059_26 (e : Evidence) (i : Position) :
    review check_b45572ad6059_26 e i = .listed ↔
    e.applies check_b45572ad6059_26 i (words check_b45572ad6059_26 i) = .yes ∧
    e.fact check_b45572ad6059_26 i (words check_b45572ad6059_26 i) = .yes :=
  positive_iff check_b45572ad6059_26 e i
example : tests check_b45572ad6059_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十一条（节选）　下列耕地划入基本农田保护区：（一）国务院有关主管部门和市人民政府批准确定的粮、棉、油和名、优、特、新农产品生产基地；（二）高产、稳产田，有良好的水利与水土保持设施的耕地，经过治理、改造和正在实施改造计划的中低产田；
按引导语核对前两项的归属
-/
def check_b05ff8383ac8_11 : Rule :=
  ⟨"下列耕地划入基本农田保护区", .member, "国务院有关主管部门和市人民政府批准确定的粮、棉、油和名、优、特、新农产品生产基地", "高产、稳产田，有良好的水利与水土保持设施的耕地，经过治理、改造和正在实施改造计划的中低产田"⟩
theorem rule_b05ff8383ac8_11 (e : Evidence) (i : Position) :
    review check_b05ff8383ac8_11 e i = .listed ↔
    e.applies check_b05ff8383ac8_11 i (words check_b05ff8383ac8_11 i) = .yes ∧
    e.fact check_b05ff8383ac8_11 i (words check_b05ff8383ac8_11 i) = .yes :=
  positive_iff check_b05ff8383ac8_11 e i
example : tests check_b05ff8383ac8_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十八条（节选）　符合基本医疗保险药品目录、诊疗项目、医疗服务设施标准以及急诊、抢救等报销范围内的医疗费用，按照规定从基本医疗保险基金中支付，但有下列情形之一的除外：（一）应当从工伤保险基金中支付的；（二）应当由第三人负担的；
按引导语核对前两项的归属
-/
def check_83ad3ddb4c04_18 : Rule :=
  ⟨"符合基本医疗保险药品目录、诊疗项目、医疗服务设施标准以及急诊、抢救等报销范围内的医疗费用，按照规定从基本医疗保险基金中支付，但有下列情形之一的除外", .member, "应当从工伤保险基金中支付的", "应当由第三人负担的"⟩
theorem rule_83ad3ddb4c04_18 (e : Evidence) (i : Position) :
    review check_83ad3ddb4c04_18 e i = .listed ↔
    e.applies check_83ad3ddb4c04_18 i (words check_83ad3ddb4c04_18 i) = .yes ∧
    e.fact check_83ad3ddb4c04_18 i (words check_83ad3ddb4c04_18 i) = .yes :=
  positive_iff check_83ad3ddb4c04_18 e i
example : tests check_83ad3ddb4c04_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第九十一条（节选）　违反本条例规定，企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：（一）超过污染物排放标准或者超过重点大气污染物排放总量控制指标，排放大气污染物的。（二）通过偷排、篡改或者伪造监测数据等逃避监管的方式，排放大气污染物的。
按引导语核对前两项的归属
-/
def check_9a0d228dba15_91 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .member, "超过污染物排放标准或者超过重点大气污染物排放总量控制指标，排放大气污染物的", "通过偷排、篡改或者伪造监测数据等逃避监管的方式，排放大气污染物的"⟩
theorem rule_9a0d228dba15_91 (e : Evidence) (i : Position) :
    review check_9a0d228dba15_91 e i = .listed ↔
    e.applies check_9a0d228dba15_91 i (words check_9a0d228dba15_91 i) = .yes ∧
    e.fact check_9a0d228dba15_91 i (words check_9a0d228dba15_91 i) = .yes :=
  positive_iff check_9a0d228dba15_91 e i
example : tests check_9a0d228dba15_91 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第九十三条（节选）　违反本条例规定，企业事业单位和其他生产经营者有下列行为之一，尚不构成犯罪的，除按照有关法律、法规规定予以处罚外，由生态环境主管部门移送公安机关，对其直接负责的主管人员和其他直接责任人员，由公安机关依照法律规定处以拘留：（一）建设项目未依法进行环境影响评价，被责令停止建设，拒不执行的。（二）违反法律规定，未取得排污许可证排放污染物，被责令停止排污，拒不执行的。
按引导语核对前两项的归属
-/
def check_9a0d228dba15_93 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者有下列行为之一，尚不构成犯罪的，除按照有关法律、法规规定予以处罚外，由生态环境主管部门移送公安机关，对其直接负责的主管人员和其他直接责任人员，由公安机关依照法律规定处以拘留", .member, "建设项目未依法进行环境影响评价，被责令停止建设，拒不执行的", "违反法律规定，未取得排污许可证排放污染物，被责令停止排污，拒不执行的"⟩
theorem rule_9a0d228dba15_93 (e : Evidence) (i : Position) :
    review check_9a0d228dba15_93 e i = .listed ↔
    e.applies check_9a0d228dba15_93 i (words check_9a0d228dba15_93 i) = .yes ∧
    e.fact check_9a0d228dba15_93 i (words check_9a0d228dba15_93 i) = .yes :=
  positive_iff check_9a0d228dba15_93 e i
example : tests check_9a0d228dba15_93 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第四条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规、规章和国家的政策，维护居民的合法权益，教育居民遵纪守法，履行依法应尽的义务，爱护公共财产；（二）发动和组织居民开展多种形式的社会主义精神文明建设活动，创建文明家庭、文明楼院、文明居民区；
按引导语核对前两项的归属
-/
def check_20c636b1e497_4 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规、规章和国家的政策，维护居民的合法权益，教育居民遵纪守法，履行依法应尽的义务，爱护公共财产", "发动和组织居民开展多种形式的社会主义精神文明建设活动，创建文明家庭、文明楼院、文明居民区"⟩
theorem rule_20c636b1e497_4 (e : Evidence) (i : Position) :
    review check_20c636b1e497_4 e i = .listed ↔
    e.applies check_20c636b1e497_4 i (words check_20c636b1e497_4 i) = .yes ∧
    e.fact check_20c636b1e497_4 i (words check_20c636b1e497_4 i) = .yes :=
  positive_iff check_20c636b1e497_4 e i
example : tests check_20c636b1e497_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第五条（节选）　母婴保健服务主要包括下列事项：（一）有关母婴保健的科普宣传、教育和咨询；（二）婚前医学检查、婚前卫生咨询和指导；
按引导语核对前两项的归属
-/
def check_2f6c88a4c174_5 : Rule :=
  ⟨"母婴保健服务主要包括下列事项", .member, "有关母婴保健的科普宣传、教育和咨询", "婚前医学检查、婚前卫生咨询和指导"⟩
theorem rule_2f6c88a4c174_5 (e : Evidence) (i : Position) :
    review check_2f6c88a4c174_5 e i = .listed ↔
    e.applies check_2f6c88a4c174_5 i (words check_2f6c88a4c174_5 i) = .yes ∧
    e.fact check_2f6c88a4c174_5 i (words check_2f6c88a4c174_5 i) = .yes :=
  positive_iff check_2f6c88a4c174_5 e i
example : tests check_2f6c88a4c174_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十九条（节选）　通过市级审定的农作物品种和林木良种，有以下情形之一的，经市农作物品种、林木品种审定委员会审核确认后，撤销审定，由市农业、林业主管部门发布公告，停止在本市推广、销售：（一）在使用过程中出现不可克服的严重缺陷的；（二）种性严重退化或者失去生产利用价值的；
按引导语核对前两项的归属
-/
def check_cde4d7109e23_19 : Rule :=
  ⟨"通过市级审定的农作物品种和林木良种，有以下情形之一的，经市农作物品种、林木品种审定委员会审核确认后，撤销审定，由市农业、林业主管部门发布公告，停止在本市推广、销售", .member, "在使用过程中出现不可克服的严重缺陷的", "种性严重退化或者失去生产利用价值的"⟩
theorem rule_cde4d7109e23_19 (e : Evidence) (i : Position) :
    review check_cde4d7109e23_19 e i = .listed ↔
    e.applies check_cde4d7109e23_19 i (words check_cde4d7109e23_19 i) = .yes ∧
    e.fact check_cde4d7109e23_19 i (words check_cde4d7109e23_19 i) = .yes :=
  positive_iff check_cde4d7109e23_19 e i
example : tests check_cde4d7109e23_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十九条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止，任何人不得阻碍或者抗拒人民警察依法执行公务：（一）未依法申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线以及其他事项进行的；
按引导语核对前两项的归属
-/
def check_630fae7820ff_29 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止，任何人不得阻碍或者抗拒人民警察依法执行公务", .member, "未依法申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线以及其他事项进行的"⟩
theorem rule_630fae7820ff_29 (e : Evidence) (i : Position) :
    review check_630fae7820ff_29 e i = .listed ↔
    e.applies check_630fae7820ff_29 i (words check_630fae7820ff_29 i) = .yes ∧
    e.fact check_630fae7820ff_29 i (words check_630fae7820ff_29 i) = .yes :=
  positive_iff check_630fae7820ff_29 e i
example : tests check_630fae7820ff_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第六条（节选）　家庭医生由下列人员担任：（一）基层医疗卫生机构注册全科医生（含助理全科医生和中医类别全科医生）；（二）具备能力的乡镇卫生院医师和乡村医生；
按引导语核对前两项的归属
-/
def check_6fb6a990c229_6 : Rule :=
  ⟨"家庭医生由下列人员担任", .member, "基层医疗卫生机构注册全科医生（含助理全科医生和中医类别全科医生）", "具备能力的乡镇卫生院医师和乡村医生"⟩
theorem rule_6fb6a990c229_6 (e : Evidence) (i : Position) :
    review check_6fb6a990c229_6 e i = .listed ↔
    e.applies check_6fb6a990c229_6 i (words check_6fb6a990c229_6 i) = .yes ∧
    e.fact check_6fb6a990c229_6 i (words check_6fb6a990c229_6 i) = .yes :=
  positive_iff check_6fb6a990c229_6 e i
example : tests check_6fb6a990c229_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀；（二）教育未成年人崇德向善、尊老爱幼、热爱家庭、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识；
按引导语核对前两项的归属
-/
def check_c3fd5a83cc88_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当针对不同年龄段未成年人的身心发展特点，以下列内容为指引，开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀", "教育未成年人崇德向善、尊老爱幼、热爱家庭、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识"⟩
theorem rule_c3fd5a83cc88_14 (e : Evidence) (i : Position) :
    review check_c3fd5a83cc88_14 e i = .listed ↔
    e.applies check_c3fd5a83cc88_14 i (words check_c3fd5a83cc88_14 i) = .yes ∧
    e.fact check_c3fd5a83cc88_14 i (words check_c3fd5a83cc88_14 i) = .yes :=
  positive_iff check_c3fd5a83cc88_14 e i
example : tests check_c3fd5a83cc88_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四条（节选）　本市平安建设的主要任务是：（一）维护国家政治安全；（二）防范和化解重点领域风险；
按引导语核对前两项义务
-/
def check_28bde0b0a6f8_4 : Rule :=
  ⟨"本市平安建设的主要任务是", .must, "维护国家政治安全", "防范和化解重点领域风险"⟩
theorem rule_28bde0b0a6f8_4 (e : Evidence) (i : Position) :
    review check_28bde0b0a6f8_4 e i = .fulfilled ↔
    e.applies check_28bde0b0a6f8_4 i (words check_28bde0b0a6f8_4 i) = .yes ∧
    e.fact check_28bde0b0a6f8_4 i (words check_28bde0b0a6f8_4 i) = .yes :=
  positive_iff check_28bde0b0a6f8_4 e i
example : tests check_28bde0b0a6f8_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第五条（节选）　政府及其有关部门选择下列项目的投资人、经营人或者承办人的，应当通过招标的方式确定；法律、行政法规规定可以采取拍卖等方式确定的，从其规定：（一）土地、矿产等自然资源开发利用项目；（二）供水、供气、供热、公共交通、污水和固体废物处理等政府特许经营项目；
按引导语核对前两项的归属
-/
def check_ace1addfd1ec_5 : Rule :=
  ⟨"政府及其有关部门选择下列项目的投资人、经营人或者承办人的，应当通过招标的方式确定；法律、行政法规规定可以采取拍卖等方式确定的，从其规定", .member, "土地、矿产等自然资源开发利用项目", "供水、供气、供热、公共交通、污水和固体废物处理等政府特许经营项目"⟩
theorem rule_ace1addfd1ec_5 (e : Evidence) (i : Position) :
    review check_ace1addfd1ec_5 e i = .listed ↔
    e.applies check_ace1addfd1ec_5 i (words check_ace1addfd1ec_5 i) = .yes ∧
    e.fact check_ace1addfd1ec_5 i (words check_ace1addfd1ec_5 i) = .yes :=
  positive_iff check_ace1addfd1ec_5 e i
example : tests check_ace1addfd1ec_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第三十条（节选）　评标委员会成员有下列情形之一的，应当申请回避；未申请回避的，招标人或者行政监督部门发现后，应当立即停止其参与评标活动：（一）是投标人的主要负责人或者亲属的；（二）是招标项目行政监督部门的工作人员的；
按引导语核对前两项的归属
-/
def check_ace1addfd1ec_30 : Rule :=
  ⟨"评标委员会成员有下列情形之一的，应当申请回避；未申请回避的，招标人或者行政监督部门发现后，应当立即停止其参与评标活动", .member, "是投标人的主要负责人或者亲属的", "是招标项目行政监督部门的工作人员的"⟩
theorem rule_ace1addfd1ec_30 (e : Evidence) (i : Position) :
    review check_ace1addfd1ec_30 e i = .listed ↔
    e.applies check_ace1addfd1ec_30 i (words check_ace1addfd1ec_30 i) = .yes ∧
    e.fact check_ace1addfd1ec_30 i (words check_ace1addfd1ec_30 i) = .yes :=
  positive_iff check_ace1addfd1ec_30 e i
example : tests check_ace1addfd1ec_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第十条（节选）　教育督导分为综合督导、专项督导和经常性督导：（一）综合督导是对教育工作进行全面的、系统的督导；（二）专项督导是对教育工作进行单项或者局部的专题督导；
按引导语核对前两项的归属
-/
def check_3335d2aa1361_10 : Rule :=
  ⟨"教育督导分为综合督导、专项督导和经常性督导", .member, "综合督导是对教育工作进行全面的、系统的督导", "专项督导是对教育工作进行单项或者局部的专题督导"⟩
theorem rule_3335d2aa1361_10 (e : Evidence) (i : Position) :
    review check_3335d2aa1361_10 e i = .listed ↔
    e.applies check_3335d2aa1361_10 i (words check_3335d2aa1361_10 i) = .yes ∧
    e.fact check_3335d2aa1361_10 i (words check_3335d2aa1361_10 i) = .yes :=
  positive_iff check_3335d2aa1361_10 e i
example : tests check_3335d2aa1361_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第四条（节选）　市气象主管机构的主要职责是：（一）制定地方气象事业发展规划、计划，经市人民政府批准后组织实施；（二）组织本行政区域内重大灾害性天气跨地区、跨部门的联合监测、预报工作，为市人民政府防御气象灾害提供决策依据；
按引导语核对前两项义务
-/
def check_791c271d9640_4 : Rule :=
  ⟨"市气象主管机构的主要职责是", .must, "制定地方气象事业发展规划、计划，经市人民政府批准后组织实施", "组织本行政区域内重大灾害性天气跨地区、跨部门的联合监测、预报工作，为市人民政府防御气象灾害提供决策依据"⟩
theorem rule_791c271d9640_4 (e : Evidence) (i : Position) :
    review check_791c271d9640_4 e i = .fulfilled ↔
    e.applies check_791c271d9640_4 i (words check_791c271d9640_4 i) = .yes ∧
    e.fact check_791c271d9640_4 i (words check_791c271d9640_4 i) = .yes :=
  positive_iff check_791c271d9640_4 e i
example : tests check_791c271d9640_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十九条（节选）　违反本条例规定，市和区、县人民政府、气象主管机构和其他有关部门及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重，造成人员财产损失的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制气象灾害防御规划或者气象灾害应急预案的；（二）未按照规定采取气象灾害预防措施的；
按引导语核对前两项的归属
-/
def check_33053375771f_29 : Rule :=
  ⟨"违反本条例规定，市和区、县人民政府、气象主管机构和其他有关部门及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重，造成人员财产损失的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制气象灾害防御规划或者气象灾害应急预案的", "未按照规定采取气象灾害预防措施的"⟩
theorem rule_33053375771f_29 (e : Evidence) (i : Position) :
    review check_33053375771f_29 e i = .listed ↔
    e.applies check_33053375771f_29 i (words check_33053375771f_29 i) = .yes ∧
    e.fact check_33053375771f_29 i (words check_33053375771f_29 i) = .yes :=
  positive_iff check_33053375771f_29 e i
example : tests check_33053375771f_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十五条（节选）　在河道管理范围内进行下列活动，应当经水行政主管部门同意；依照法律、法规规定还需经其他行政管理部门审批的，应当依法办理有关手续：（一）在滩地内钻探、开采地下资源、进行考古发掘；（二）在河道内固定船只、修建水上设施。
按引导语核对前两项的归属
-/
def check_f3f9cd133403_35 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当经水行政主管部门同意；依照法律、法规规定还需经其他行政管理部门审批的，应当依法办理有关手续", .member, "在滩地内钻探、开采地下资源、进行考古发掘", "在河道内固定船只、修建水上设施"⟩
theorem rule_f3f9cd133403_35 (e : Evidence) (i : Position) :
    review check_f3f9cd133403_35 e i = .listed ↔
    e.applies check_f3f9cd133403_35 i (words check_f3f9cd133403_35 i) = .yes ∧
    e.fact check_f3f9cd133403_35 i (words check_f3f9cd133403_35 i) = .yes :=
  positive_iff check_f3f9cd133403_35 e i
example : tests check_f3f9cd133403_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第十五条（节选）　船长应当履行以下治安责任：(一)加强对出海人员的管理；(二)落实治安管理制度和安全责任，消除安全隐患；
按引导语核对前两项义务
-/
def check_93b9635b56c0_15 : Rule :=
  ⟨"船长应当履行以下治安责任", .must, "加强对出海人员的管理", "落实治安管理制度和安全责任，消除安全隐患"⟩
theorem rule_93b9635b56c0_15 (e : Evidence) (i : Position) :
    review check_93b9635b56c0_15 e i = .fulfilled ↔
    e.applies check_93b9635b56c0_15 i (words check_93b9635b56c0_15 i) = .yes ∧
    e.fact check_93b9635b56c0_15 i (words check_93b9635b56c0_15 i) = .yes :=
  positive_iff check_93b9635b56c0_15 e i
example : tests check_93b9635b56c0_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十五条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_8a4910fa2c92_25 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_8a4910fa2c92_25 (e : Evidence) (i : Position) :
    review check_8a4910fa2c92_25 e i = .listed ↔
    e.applies check_8a4910fa2c92_25 i (words check_8a4910fa2c92_25 i) = .yes ∧
    e.fact check_8a4910fa2c92_25 i (words check_8a4910fa2c92_25 i) = .yes :=
  positive_iff check_8a4910fa2c92_25 e i
example : tests check_8a4910fa2c92_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十条（节选）　单位和个人申请海域使用权，除国家另有规定外，应当向海洋行政主管部门提交下列材料：（一）申请书；（二）海域使用的论证材料；
按引导语核对前两项的归属
-/
def check_8d1b01266d62_10 : Rule :=
  ⟨"单位和个人申请海域使用权，除国家另有规定外，应当向海洋行政主管部门提交下列材料", .member, "申请书", "海域使用的论证材料"⟩
theorem rule_8d1b01266d62_10 (e : Evidence) (i : Position) :
    review check_8d1b01266d62_10 e i = .listed ↔
    e.applies check_8d1b01266d62_10 i (words check_8d1b01266d62_10 i) = .yes ∧
    e.fact check_8d1b01266d62_10 i (words check_8d1b01266d62_10 i) = .yes :=
  positive_iff check_8d1b01266d62_10 e i
example : tests check_8d1b01266d62_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第七条（节选）　市和区、县卫生行政部门监督管理本行政区域内的献血工作，在各自职权范围内履行下列职责：（一）提出献血规划和年度献血计划草案；（二）对有关单位实施献血计划的情况进行督促、检查；
按引导语核对前两项的归属
-/
def check_56e5d664e1ad_7 : Rule :=
  ⟨"市和区、县卫生行政部门监督管理本行政区域内的献血工作，在各自职权范围内履行下列职责", .member, "提出献血规划和年度献血计划草案", "对有关单位实施献血计划的情况进行督促、检查"⟩
theorem rule_56e5d664e1ad_7 (e : Evidence) (i : Position) :
    review check_56e5d664e1ad_7 e i = .listed ↔
    e.applies check_56e5d664e1ad_7 i (words check_56e5d664e1ad_7 i) = .yes ∧
    e.fact check_56e5d664e1ad_7 i (words check_56e5d664e1ad_7 i) = .yes :=
  positive_iff check_56e5d664e1ad_7 e i
example : tests check_56e5d664e1ad_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十九条（节选）　鼓励、引导、支持下列场所建设生态文明教育基地：（一）科技馆、文化馆、博物馆、动物园、植物园等；（二）风景名胜区、自然保护区依法可以对外开放的区域等；
按引导语核对前两项的归属
-/
def check_23eba352c589_19 : Rule :=
  ⟨"鼓励、引导、支持下列场所建设生态文明教育基地", .member, "科技馆、文化馆、博物馆、动物园、植物园等", "风景名胜区、自然保护区依法可以对外开放的区域等"⟩
theorem rule_23eba352c589_19 (e : Evidence) (i : Position) :
    review check_23eba352c589_19 e i = .listed ↔
    e.applies check_23eba352c589_19 i (words check_23eba352c589_19 i) = .yes ∧
    e.fact check_23eba352c589_19 i (words check_23eba352c589_19 i) = .yes :=
  positive_iff check_23eba352c589_19 e i
example : tests check_23eba352c589_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十一条（节选）　本市生活垃圾分为以下四类：（一）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括居民家庭日常生活过程中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾；（二）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
按引导语核对前两项的归属
-/
def check_97e8557f0368_21 : Rule :=
  ⟨"本市生活垃圾分为以下四类", .member, "厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括居民家庭日常生活过程中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾", "可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等"⟩
theorem rule_97e8557f0368_21 (e : Evidence) (i : Position) :
    review check_97e8557f0368_21 e i = .listed ↔
    e.applies check_97e8557f0368_21 i (words check_97e8557f0368_21 i) = .yes ∧
    e.fact check_97e8557f0368_21 i (words check_97e8557f0368_21 i) = .yes :=
  positive_iff check_97e8557f0368_21 e i
example : tests check_97e8557f0368_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第十五条（节选）　任何单位和个人不得在架空电力线路保护区内实施下列行为：(一)兴建建筑物、构筑物；(二)挖掘鱼塘、水池，垂钓；
按引导语核对前两项的归属
-/
def check_42d4e63e4bc2_15 : Rule :=
  ⟨"任何单位和个人不得在架空电力线路保护区内实施下列行为", .member, "兴建建筑物、构筑物", "挖掘鱼塘、水池，垂钓"⟩
theorem rule_42d4e63e4bc2_15 (e : Evidence) (i : Position) :
    review check_42d4e63e4bc2_15 e i = .listed ↔
    e.applies check_42d4e63e4bc2_15 i (words check_42d4e63e4bc2_15 i) = .yes ∧
    e.fact check_42d4e63e4bc2_15 i (words check_42d4e63e4bc2_15 i) = .yes :=
  positive_iff check_42d4e63e4bc2_15 e i
example : tests check_42d4e63e4bc2_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十八条（节选）　畜牧兽医行政主管部门在监督检查中可以采取下列措施：（一）调查了解与生产、经营活动有关的情况；（二）进入有关场所进行现场检查，查阅、复制涉及生产经营活动的记录、档案、票据、协议、证明等资料；
按引导语核对前两项的归属
-/
def check_51f6bbf57ecc_38 : Rule :=
  ⟨"畜牧兽医行政主管部门在监督检查中可以采取下列措施", .member, "调查了解与生产、经营活动有关的情况", "进入有关场所进行现场检查，查阅、复制涉及生产经营活动的记录、档案、票据、协议、证明等资料"⟩
theorem rule_51f6bbf57ecc_38 (e : Evidence) (i : Position) :
    review check_51f6bbf57ecc_38 e i = .listed ↔
    e.applies check_51f6bbf57ecc_38 i (words check_51f6bbf57ecc_38 i) = .yes ∧
    e.fact check_51f6bbf57ecc_38 i (words check_51f6bbf57ecc_38 i) = .yes :=
  positive_iff check_51f6bbf57ecc_38 e i
example : tests check_51f6bbf57ecc_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十九条（节选）　有下列情形之一的，对承担矛盾纠纷化解职能的单位，由本级或者上一级平安建设工作组织协调部门予以通报、约谈、督办；造成严重后果的，对直接负责的主管人员和直接责任人员，由有权机关依法予以处理：（一）负有矛盾纠纷化解职责，无正当理由，拒不受理纠纷化解申请的；（二）未及时采取有效措施化解矛盾纠纷，造成严重后果的；
按引导语核对前两项的归属
-/
def check_2aa8d306f41a_49 : Rule :=
  ⟨"有下列情形之一的，对承担矛盾纠纷化解职能的单位，由本级或者上一级平安建设工作组织协调部门予以通报、约谈、督办；造成严重后果的，对直接负责的主管人员和直接责任人员，由有权机关依法予以处理", .member, "负有矛盾纠纷化解职责，无正当理由，拒不受理纠纷化解申请的", "未及时采取有效措施化解矛盾纠纷，造成严重后果的"⟩
theorem rule_2aa8d306f41a_49 (e : Evidence) (i : Position) :
    review check_2aa8d306f41a_49 e i = .listed ↔
    e.applies check_2aa8d306f41a_49 i (words check_2aa8d306f41a_49 i) = .yes ∧
    e.fact check_2aa8d306f41a_49 i (words check_2aa8d306f41a_49 i) = .yes :=
  positive_iff check_2aa8d306f41a_49 e i
example : tests check_2aa8d306f41a_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十八条（节选）　知识产权主管部门和知识产权管理部门调查知识产权案件，依法行使下列职权：（一）采用测量、拍照、摄像等方式对涉嫌违法行为的场所实施现场检查和勘查；（二）查阅、复制当事人与涉嫌违法行为有关的经营记录、票据、财务账册、合同等资料；
按引导语核对前两项的归属
-/
def check_9845eba9a994_38 : Rule :=
  ⟨"知识产权主管部门和知识产权管理部门调查知识产权案件，依法行使下列职权", .member, "采用测量、拍照、摄像等方式对涉嫌违法行为的场所实施现场检查和勘查", "查阅、复制当事人与涉嫌违法行为有关的经营记录、票据、财务账册、合同等资料"⟩
theorem rule_9845eba9a994_38 (e : Evidence) (i : Position) :
    review check_9845eba9a994_38 e i = .listed ↔
    e.applies check_9845eba9a994_38 i (words check_9845eba9a994_38 i) = .yes ∧
    e.fact check_9845eba9a994_38 i (words check_9845eba9a994_38 i) = .yes :=
  positive_iff check_9845eba9a994_38 e i
example : tests check_9845eba9a994_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十六条（节选）　技术调查员有下列行为之一的，由聘用的知识产权主管部门和知识产权管理部门予以解聘，并从专家库中除名；给当事人造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任：（一）泄露在知识产权案件调查过程中知悉的应予以保密的涉案信息的；（二）与当事人串通，影响调查取证或者提供不实技术审查意见的；
按引导语核对前两项的归属
-/
def check_9845eba9a994_56 : Rule :=
  ⟨"技术调查员有下列行为之一的，由聘用的知识产权主管部门和知识产权管理部门予以解聘，并从专家库中除名；给当事人造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任", .member, "泄露在知识产权案件调查过程中知悉的应予以保密的涉案信息的", "与当事人串通，影响调查取证或者提供不实技术审查意见的"⟩
theorem rule_9845eba9a994_56 (e : Evidence) (i : Position) :
    review check_9845eba9a994_56 e i = .listed ↔
    e.applies check_9845eba9a994_56 i (words check_9845eba9a994_56 i) = .yes ∧
    e.fact check_9845eba9a994_56 i (words check_9845eba9a994_56 i) = .yes :=
  positive_iff check_9845eba9a994_56 e i
example : tests check_9845eba9a994_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二十五条（节选）　进行下列施工作业，施工单位应当向管道所在地的区发展改革部门提出申请：（一）穿跨越管道的施工作业；（二）在管道线路中心线两侧各五米至五十米和管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场周边一百米地域范围内，新建、改建、扩建铁路、公路、河渠，架设电力线路，埋设地下电缆、光缆，设置安全接地体、避雷接地体；
按引导语核对前两项的归属
-/
def check_90dd59f693af_25 : Rule :=
  ⟨"进行下列施工作业，施工单位应当向管道所在地的区发展改革部门提出申请", .member, "穿跨越管道的施工作业", "在管道线路中心线两侧各五米至五十米和管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场周边一百米地域范围内，新建、改建、扩建铁路、公路、河渠，架设电力线路，埋设地下电缆、光缆，设置安全接地体、避雷接地体"⟩
theorem rule_90dd59f693af_25 (e : Evidence) (i : Position) :
    review check_90dd59f693af_25 e i = .listed ↔
    e.applies check_90dd59f693af_25 i (words check_90dd59f693af_25 i) = .yes ∧
    e.fact check_90dd59f693af_25 i (words check_90dd59f693af_25 i) = .yes :=
  positive_iff check_90dd59f693af_25 e i
example : tests check_90dd59f693af_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十一条（节选）　社会信用信息提供单位以及管理和服务机构应当履行以下信息安全管理职责：（一）建立信息安全管理机制，确定责任人员；（二）制定信息查询制度规范，明确本单位工作人员的查询权限和程序；
按引导语核对前两项义务
-/
def check_3f085cebdfae_21 : Rule :=
  ⟨"社会信用信息提供单位以及管理和服务机构应当履行以下信息安全管理职责", .must, "建立信息安全管理机制，确定责任人员", "制定信息查询制度规范，明确本单位工作人员的查询权限和程序"⟩
theorem rule_3f085cebdfae_21 (e : Evidence) (i : Position) :
    review check_3f085cebdfae_21 e i = .fulfilled ↔
    e.applies check_3f085cebdfae_21 i (words check_3f085cebdfae_21 i) = .yes ∧
    e.fact check_3f085cebdfae_21 i (words check_3f085cebdfae_21 i) = .yes :=
  positive_iff check_3f085cebdfae_21 e i
example : tests check_3f085cebdfae_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十二条（节选）　本市各级国家机关、企业事业单位和组织及其工作人员不得实施以下行为：（一）超越权限查询社会信用信息；（二）篡改、虚构、隐匿或者违规删除社会信用信息；
按引导语核对前两项禁止事项
-/
def check_3f085cebdfae_22 : Rule :=
  ⟨"本市各级国家机关、企业事业单位和组织及其工作人员不得实施以下行为", .ban, "超越权限查询社会信用信息", "篡改、虚构、隐匿或者违规删除社会信用信息"⟩
theorem rule_3f085cebdfae_22 (e : Evidence) (i : Position) :
    review check_3f085cebdfae_22 e i = .prohibited ↔
    e.applies check_3f085cebdfae_22 i (words check_3f085cebdfae_22 i) = .yes ∧
    e.fact check_3f085cebdfae_22 i (words check_3f085cebdfae_22 i) = .yes :=
  positive_iff check_3f085cebdfae_22 e i
example : tests check_3f085cebdfae_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十七条（节选）　信用主体的下列失信行为属于严重失信行为：（一）严重损害自然人身体健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_3f085cebdfae_27 : Rule :=
  ⟨"信用主体的下列失信行为属于严重失信行为", .member, "严重损害自然人身体健康和生命安全的", "严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_3f085cebdfae_27 (e : Evidence) (i : Position) :
    review check_3f085cebdfae_27 e i = .listed ↔
    e.applies check_3f085cebdfae_27 i (words check_3f085cebdfae_27 i) = .yes ∧
    e.fact check_3f085cebdfae_27 i (words check_3f085cebdfae_27 i) = .yes :=
  positive_iff check_3f085cebdfae_27 e i
example : tests check_3f085cebdfae_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十一条（节选）　接到报告的市卫生健康主管部门、区人民政府及其卫生健康主管部门在按照规定报告的同时，应当立即组织力量对报告事项调查核实、确证，根据需要依法采取下列紧急措施：（一）对突发公共卫生事件现场进行临时控制，限制人员出入；（二）封存可能导致突发公共卫生事件发生的设备、材料、物品；
按引导语核对前两项的归属
-/
def check_65f63c8970f6_11 : Rule :=
  ⟨"接到报告的市卫生健康主管部门、区人民政府及其卫生健康主管部门在按照规定报告的同时，应当立即组织力量对报告事项调查核实、确证，根据需要依法采取下列紧急措施", .member, "对突发公共卫生事件现场进行临时控制，限制人员出入", "封存可能导致突发公共卫生事件发生的设备、材料、物品"⟩
theorem rule_65f63c8970f6_11 (e : Evidence) (i : Position) :
    review check_65f63c8970f6_11 e i = .listed ↔
    e.applies check_65f63c8970f6_11 i (words check_65f63c8970f6_11 i) = .yes ∧
    e.fact check_65f63c8970f6_11 i (words check_65f63c8970f6_11 i) = .yes :=
  positive_iff check_65f63c8970f6_11 e i
example : tests check_65f63c8970f6_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十四条（节选）　医疗卫生机构违反本办法规定，有下列情形之一的，由卫生健康主管部门责令改正、通报批评、给予警告；情节严重的，依法吊销《医疗机构执业许可证》；对主要负责人、负有责任的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任：（一）未履行报告职责，隐瞒、缓报或者谎报的；（二）未及时采取控制措施的；
按引导语核对前两项的归属
-/
def check_65f63c8970f6_24 : Rule :=
  ⟨"医疗卫生机构违反本办法规定，有下列情形之一的，由卫生健康主管部门责令改正、通报批评、给予警告；情节严重的，依法吊销《医疗机构执业许可证》；对主要负责人、负有责任的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任", .member, "未履行报告职责，隐瞒、缓报或者谎报的", "未及时采取控制措施的"⟩
theorem rule_65f63c8970f6_24 (e : Evidence) (i : Position) :
    review check_65f63c8970f6_24 e i = .listed ↔
    e.applies check_65f63c8970f6_24 i (words check_65f63c8970f6_24 i) = .yes ∧
    e.fact check_65f63c8970f6_24 i (words check_65f63c8970f6_24 i) = .yes :=
  positive_iff check_65f63c8970f6_24 e i
example : tests check_65f63c8970f6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三十一条（节选）　公安机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对举荐、自荐见义勇为不及时调查取证的；（二）在见义勇为确认工作中弄虚作假的；
按引导语核对前两项的归属
-/
def check_43572fc1f7f1_31 : Rule :=
  ⟨"公安机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对举荐、自荐见义勇为不及时调查取证的", "在见义勇为确认工作中弄虚作假的"⟩
theorem rule_43572fc1f7f1_31 (e : Evidence) (i : Position) :
    review check_43572fc1f7f1_31 e i = .listed ↔
    e.applies check_43572fc1f7f1_31 i (words check_43572fc1f7f1_31 i) = .yes ∧
    e.fact check_43572fc1f7f1_31 i (words check_43572fc1f7f1_31 i) = .yes :=
  positive_iff check_43572fc1f7f1_31 e i
example : tests check_43572fc1f7f1_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第八条（节选）　从事下列活动应当使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编制广播、电视节目；
按引导语核对前两项的归属
-/
def check_7a93d9ae69e7_8 : Rule :=
  ⟨"从事下列活动应当使用国家法定计量单位", .member, "制发公文、公报、统计报表", "编制广播、电视节目"⟩
theorem rule_7a93d9ae69e7_8 (e : Evidence) (i : Position) :
    review check_7a93d9ae69e7_8 e i = .listed ↔
    e.applies check_7a93d9ae69e7_8 i (words check_7a93d9ae69e7_8 i) = .yes ∧
    e.fact check_7a93d9ae69e7_8 i (words check_7a93d9ae69e7_8 i) = .yes :=
  positive_iff check_7a93d9ae69e7_8 e i
example : tests check_7a93d9ae69e7_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第四十四条（节选）　违反本条例规定，有下列行为之一的，视情节轻重和危害后果，由其所在单位或者上级主管部门给予行政处分；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任：（一）拒不执行经批准的调度方案、预案的；（二）拒不服从防汛抗旱指挥机构统一调度和指挥的；
按引导语核对前两项的归属
-/
def check_9a1738c56eb8_44 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，视情节轻重和危害后果，由其所在单位或者上级主管部门给予行政处分；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任", .member, "拒不执行经批准的调度方案、预案的", "拒不服从防汛抗旱指挥机构统一调度和指挥的"⟩
theorem rule_9a1738c56eb8_44 (e : Evidence) (i : Position) :
    review check_9a1738c56eb8_44 e i = .listed ↔
    e.applies check_9a1738c56eb8_44 i (words check_9a1738c56eb8_44 i) = .yes ∧
    e.fact check_9a1738c56eb8_44 i (words check_9a1738c56eb8_44 i) = .yes :=
  positive_iff check_9a1738c56eb8_44 e i
example : tests check_9a1738c56eb8_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十七条（节选）　高新技术企业是知识密集、技术密集的经济实体，必须具备下列条件：（一）从事本条例第四条规定的一种或者多种高新技术及其产品的研究、开发、生产和经营业务。单纯的商业经营除外。（二）实行自筹资金、自愿组合、自主经营、自负盈亏、自我发展、自我约束的运行机制。
按引导语核对前两项义务
-/
def check_680d457bf860_17 : Rule :=
  ⟨"高新技术企业是知识密集、技术密集的经济实体，必须具备下列条件", .must, "从事本条例第四条规定的一种或者多种高新技术及其产品的研究、开发、生产和经营业务。单纯的商业经营除外", "实行自筹资金、自愿组合、自主经营、自负盈亏、自我发展、自我约束的运行机制"⟩
theorem rule_680d457bf860_17 (e : Evidence) (i : Position) :
    review check_680d457bf860_17 e i = .fulfilled ↔
    e.applies check_680d457bf860_17 i (words check_680d457bf860_17 i) = .yes ∧
    e.fact check_680d457bf860_17 i (words check_680d457bf860_17 i) = .yes :=
  positive_iff check_680d457bf860_17 e i
example : tests check_680d457bf860_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三十四条（节选）　园区内的高新技术企业享受以下关税优惠：（一）为生产出口产品而进口的原材料和零部件，免领进口许可证，海关凭出口合同以及园区管委会的批准文件验放。（二）经海关批准，可以在园区内设立保税仓库。
按引导语核对前两项的归属
-/
def check_680d457bf860_34 : Rule :=
  ⟨"园区内的高新技术企业享受以下关税优惠", .member, "为生产出口产品而进口的原材料和零部件，免领进口许可证，海关凭出口合同以及园区管委会的批准文件验放", "经海关批准，可以在园区内设立保税仓库"⟩
theorem rule_680d457bf860_34 (e : Evidence) (i : Position) :
    review check_680d457bf860_34 e i = .listed ↔
    e.applies check_680d457bf860_34 i (words check_680d457bf860_34 i) = .yes ∧
    e.fact check_680d457bf860_34 i (words check_680d457bf860_34 i) = .yes :=
  positive_iff check_680d457bf860_34 e i
example : tests check_680d457bf860_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
