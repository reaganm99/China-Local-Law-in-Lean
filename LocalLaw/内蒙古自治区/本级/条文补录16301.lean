import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第五十七条（节选）　旗县级以上人民政府中医药主管部门及其他国家机关的工作人员有下列行为之一，情节严重的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）在中医医疗机构等级医院评审及其他评审鉴定工作中徇私舞弊的；（二）挪用、截留中医药专项经费的；
按引导语核对前两项的归属
-/
def check_ee63266b09b3_57 : Rule :=
  ⟨"旗县级以上人民政府中医药主管部门及其他国家机关的工作人员有下列行为之一，情节严重的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任", .member, "在中医医疗机构等级医院评审及其他评审鉴定工作中徇私舞弊的", "挪用、截留中医药专项经费的"⟩
theorem rule_ee63266b09b3_57 (e : Evidence) (i : Position) :
    review check_ee63266b09b3_57 e i = .listed ↔
    e.applies check_ee63266b09b3_57 i (words check_ee63266b09b3_57 i) = .yes ∧
    e.fact check_ee63266b09b3_57 i (words check_ee63266b09b3_57 i) = .yes :=
  positive_iff check_ee63266b09b3_57 e i
example : tests check_ee63266b09b3_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第二十二条（节选）　各级人民政府绿化委员会办公室和有关单位的工作人员在义务植树工作中有下列行为之一的，对直接负责的主管人员或者直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：(一)贪污、挪用、私分义务植树相关经费和社会捐赠资金、物资的；(二)提供的苗木不符合规定标准造成损失的；
按引导语核对前两项的归属
-/
def check_8070c128766c_22 : Rule :=
  ⟨"各级人民政府绿化委员会办公室和有关单位的工作人员在义务植树工作中有下列行为之一的，对直接负责的主管人员或者直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "贪污、挪用、私分义务植树相关经费和社会捐赠资金、物资的", "提供的苗木不符合规定标准造成损失的"⟩
theorem rule_8070c128766c_22 (e : Evidence) (i : Position) :
    review check_8070c128766c_22 e i = .listed ↔
    e.applies check_8070c128766c_22 i (words check_8070c128766c_22 i) = .yes ∧
    e.fact check_8070c128766c_22 i (words check_8070c128766c_22 i) = .yes :=
  positive_iff check_8070c128766c_22 e i
example : tests check_8070c128766c_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第八条（节选）　乌兰牧骑履行下列职能：（一）开展公益性演出；（二）创作群众喜闻乐见的优秀文艺作品；
按引导语核对前两项义务
-/
def check_72351ed1f65a_8 : Rule :=
  ⟨"乌兰牧骑履行下列职能", .must, "开展公益性演出", "创作群众喜闻乐见的优秀文艺作品"⟩
theorem rule_72351ed1f65a_8 (e : Evidence) (i : Position) :
    review check_72351ed1f65a_8 e i = .fulfilled ↔
    e.applies check_72351ed1f65a_8 i (words check_72351ed1f65a_8 i) = .yes ∧
    e.fact check_72351ed1f65a_8 i (words check_72351ed1f65a_8 i) = .yes :=
  positive_iff check_72351ed1f65a_8 e i
example : tests check_72351ed1f65a_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十六条（节选）　实施人工影响天气作业应当充分考虑当地防灾减灾的需要和作业效果，并符合下列条件：（一）具备适宜的天气气候条件和作业时机；（二）飞行管制部门已经批准作业空域和作业时限；
按引导语核对前两项义务
-/
def check_7472505594c4_16 : Rule :=
  ⟨"实施人工影响天气作业应当充分考虑当地防灾减灾的需要和作业效果，并符合下列条件", .must, "具备适宜的天气气候条件和作业时机", "飞行管制部门已经批准作业空域和作业时限"⟩
theorem rule_7472505594c4_16 (e : Evidence) (i : Position) :
    review check_7472505594c4_16 e i = .fulfilled ↔
    e.applies check_7472505594c4_16 i (words check_7472505594c4_16 i) = .yes ∧
    e.fact check_7472505594c4_16 i (words check_7472505594c4_16 i) = .yes :=
  positive_iff check_7472505594c4_16 e i
example : tests check_7472505594c4_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十四条（节选）　办公厅的主要职责：（一）负责自治区人民代表大会会议、常务委员会会议、主任会议和常务委员会召开的其他会议的服务工作；（二）负责常务委员会会议、主任会议、秘书长会议议定事项的督促检查，负责常务委员会机关日常工作的协调；
按引导语核对前两项义务
-/
def check_3f6593e7d9cb_44 : Rule :=
  ⟨"办公厅的主要职责", .must, "负责自治区人民代表大会会议、常务委员会会议、主任会议和常务委员会召开的其他会议的服务工作", "负责常务委员会会议、主任会议、秘书长会议议定事项的督促检查，负责常务委员会机关日常工作的协调"⟩
theorem rule_3f6593e7d9cb_44 (e : Evidence) (i : Position) :
    review check_3f6593e7d9cb_44 e i = .fulfilled ↔
    e.applies check_3f6593e7d9cb_44 i (words check_3f6593e7d9cb_44 i) = .yes ∧
    e.fact check_3f6593e7d9cb_44 i (words check_3f6593e7d9cb_44 i) = .yes :=
  positive_iff check_3f6593e7d9cb_44 e i
example : tests check_3f6593e7d9cb_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十三条（节选）　关系国有资产出资人权益的重大事项是指：(一)企业分立、合并、解散、变更组织形式以及申请破产；(二)增加或者减少注册资本；
按引导语核对前两项的归属
-/
def check_f2e590ff8ada_33 : Rule :=
  ⟨"关系国有资产出资人权益的重大事项是指", .member, "企业分立、合并、解散、变更组织形式以及申请破产", "增加或者减少注册资本"⟩
theorem rule_f2e590ff8ada_33 (e : Evidence) (i : Position) :
    review check_f2e590ff8ada_33 e i = .listed ↔
    e.applies check_f2e590ff8ada_33 i (words check_f2e590ff8ada_33 i) = .yes ∧
    e.fact check_f2e590ff8ada_33 i (words check_f2e590ff8ada_33 i) = .yes :=
  positive_iff check_f2e590ff8ada_33 e i
example : tests check_f2e590ff8ada_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六十七条（节选）　违反本条例规定，有下列情形之一的，由旗县级以上人民政府民族事务部门会同有关部门和单位给予批评教育、责令改正；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：（一）在图书、报刊、音像制品、影视、网络等载体以及地域名称、企业名称、品牌商标、广告信息等方面出现否定中华民族共同体、诋毁民族风俗习惯、损害民族尊严、伤害民族感情内容的；（二）散布不利于民族团结言论，收集、制作、提供、传播不利于民族团结信息，实施破坏民族团结、煽动民族仇恨和民族歧视行为的；
按引导语核对前两项的归属
-/
def check_097263a8fa0a_67 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由旗县级以上人民政府民族事务部门会同有关部门和单位给予批评教育、责令改正；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任", .member, "在图书、报刊、音像制品、影视、网络等载体以及地域名称、企业名称、品牌商标、广告信息等方面出现否定中华民族共同体、诋毁民族风俗习惯、损害民族尊严、伤害民族感情内容的", "散布不利于民族团结言论，收集、制作、提供、传播不利于民族团结信息，实施破坏民族团结、煽动民族仇恨和民族歧视行为的"⟩
theorem rule_097263a8fa0a_67 (e : Evidence) (i : Position) :
    review check_097263a8fa0a_67 e i = .listed ↔
    e.applies check_097263a8fa0a_67 i (words check_097263a8fa0a_67 i) = .yes ∧
    e.fact check_097263a8fa0a_67 i (words check_097263a8fa0a_67 i) = .yes :=
  positive_iff check_097263a8fa0a_67 e i
example : tests check_097263a8fa0a_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十一条（节选）　元上都遗址的保护对象包括物质文化遗产、非物质文化遗产、自然环境：（一）物质文化遗产包括宫城、皇城、外城、关厢、铁幡竿渠、东凉亭及羊群庙祭祀遗址、卧牛石墓地、砧子山墓地、一棵树墓地等；（二）非物质文化遗产包括与元上都遗址相关的祭敖包、民歌、传说、蒙古语标准音等；
按引导语核对前两项的归属
-/
def check_853764cc5acd_11 : Rule :=
  ⟨"元上都遗址的保护对象包括物质文化遗产、非物质文化遗产、自然环境", .member, "物质文化遗产包括宫城、皇城、外城、关厢、铁幡竿渠、东凉亭及羊群庙祭祀遗址、卧牛石墓地、砧子山墓地、一棵树墓地等", "非物质文化遗产包括与元上都遗址相关的祭敖包、民歌、传说、蒙古语标准音等"⟩
theorem rule_853764cc5acd_11 (e : Evidence) (i : Position) :
    review check_853764cc5acd_11 e i = .listed ↔
    e.applies check_853764cc5acd_11 i (words check_853764cc5acd_11 i) = .yes ∧
    e.fact check_853764cc5acd_11 i (words check_853764cc5acd_11 i) = .yes :=
  positive_iff check_853764cc5acd_11 e i
example : tests check_853764cc5acd_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十五条（节选）　严重失信信息是指性质恶劣、情节严重、社会危害程度较重的失信行为信息，包括下列内容：（一）严重危害自然人身体健康和生命安全行为的信息；（二）严重破坏市场公平竞争秩序和社会正常秩序行为的信息；
按引导语核对前两项的归属
-/
def check_d3c87271b1e8_15 : Rule :=
  ⟨"严重失信信息是指性质恶劣、情节严重、社会危害程度较重的失信行为信息，包括下列内容", .member, "严重危害自然人身体健康和生命安全行为的信息", "严重破坏市场公平竞争秩序和社会正常秩序行为的信息"⟩
theorem rule_d3c87271b1e8_15 (e : Evidence) (i : Position) :
    review check_d3c87271b1e8_15 e i = .listed ↔
    e.applies check_d3c87271b1e8_15 i (words check_d3c87271b1e8_15 i) = .yes ∧
    e.fact check_d3c87271b1e8_15 i (words check_d3c87271b1e8_15 i) = .yes :=
  positive_iff check_d3c87271b1e8_15 e i
example : tests check_d3c87271b1e8_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第三十条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织应当履行下列安全管理职责：（一）建立信息安全管理机制和应急处理机制，确定责任人员；（二）建立信用查询制度规范，明确有关工作人员的查询权限和查询程序，建立查询日志并按照国家有关规定保存；
按引导语核对前两项义务
-/
def check_d3c87271b1e8_30 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织应当履行下列安全管理职责", .must, "建立信息安全管理机制和应急处理机制，确定责任人员", "建立信用查询制度规范，明确有关工作人员的查询权限和查询程序，建立查询日志并按照国家有关规定保存"⟩
theorem rule_d3c87271b1e8_30 (e : Evidence) (i : Position) :
    review check_d3c87271b1e8_30 e i = .fulfilled ↔
    e.applies check_d3c87271b1e8_30 i (words check_d3c87271b1e8_30 i) = .yes ∧
    e.fact check_d3c87271b1e8_30 i (words check_d3c87271b1e8_30 i) = .yes :=
  positive_iff check_d3c87271b1e8_30 e i
example : tests check_d3c87271b1e8_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第五条（节选）　盟行政公署、设区的市人民政府和旗县级人民政府司法行政部门对本地公证机构的下列事项实施监督：（一）组织建设情况；（二）执业活动情况；
按引导语核对前两项的归属
-/
def check_72f411ea4910_5 : Rule :=
  ⟨"盟行政公署、设区的市人民政府和旗县级人民政府司法行政部门对本地公证机构的下列事项实施监督", .member, "组织建设情况", "执业活动情况"⟩
theorem rule_72f411ea4910_5 (e : Evidence) (i : Position) :
    review check_72f411ea4910_5 e i = .listed ↔
    e.applies check_72f411ea4910_5 i (words check_72f411ea4910_5 i) = .yes ∧
    e.fact check_72f411ea4910_5 i (words check_72f411ea4910_5 i) = .yes :=
  positive_iff check_72f411ea4910_5 e i
example : tests check_72f411ea4910_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第三十五条（节选）　在村道及其用地范围内不得实施下列行为：（一）设置障碍，损坏或者擅自移动、涂改附属设施；（二）设置加水站、加油站、停车场、洗车场、修车厂和广告牌等设施；
按引导语核对前两项禁止事项
-/
def check_96b796410faf_35 : Rule :=
  ⟨"在村道及其用地范围内不得实施下列行为", .ban, "设置障碍，损坏或者擅自移动、涂改附属设施", "设置加水站、加油站、停车场、洗车场、修车厂和广告牌等设施"⟩
theorem rule_96b796410faf_35 (e : Evidence) (i : Position) :
    review check_96b796410faf_35 e i = .prohibited ↔
    e.applies check_96b796410faf_35 i (words check_96b796410faf_35 i) = .yes ∧
    e.fact check_96b796410faf_35 i (words check_96b796410faf_35 i) = .yes :=
  positive_iff check_96b796410faf_35 e i
example : tests check_96b796410faf_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十二条（节选）　农村牧区公路建设、管理、养护和运营资金主要来源：（一）各级人民政府安排的财政预算资金；（二）上级人民政府补助资金；
按引导语核对前两项的归属
-/
def check_96b796410faf_52 : Rule :=
  ⟨"农村牧区公路建设、管理、养护和运营资金主要来源", .member, "各级人民政府安排的财政预算资金", "上级人民政府补助资金"⟩
theorem rule_96b796410faf_52 (e : Evidence) (i : Position) :
    review check_96b796410faf_52 e i = .listed ↔
    e.applies check_96b796410faf_52 i (words check_96b796410faf_52 i) = .yes ∧
    e.fact check_96b796410faf_52 i (words check_96b796410faf_52 i) = .yes :=
  positive_iff check_96b796410faf_52 e i
example : tests check_96b796410faf_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十五条（节选）　违反本条例规定，司法鉴定机构、司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门给予停止从事司法鉴定业务三个月以上一年以下处罚；情节严重的，撤销登记：（一）因严重不负责任给当事人合法权益造成重大损失的；（二）提供虚假证明文件或者采取其他欺诈手段，骗取登记的；
按引导语核对前两项的归属
-/
def check_0db48b5bed72_55 : Rule :=
  ⟨"违反本条例规定，司法鉴定机构、司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门给予停止从事司法鉴定业务三个月以上一年以下处罚；情节严重的，撤销登记", .member, "因严重不负责任给当事人合法权益造成重大损失的", "提供虚假证明文件或者采取其他欺诈手段，骗取登记的"⟩
theorem rule_0db48b5bed72_55 (e : Evidence) (i : Position) :
    review check_0db48b5bed72_55 e i = .listed ↔
    e.applies check_0db48b5bed72_55 i (words check_0db48b5bed72_55 i) = .yes ∧
    e.fact check_0db48b5bed72_55 i (words check_0db48b5bed72_55 i) = .yes :=
  positive_iff check_0db48b5bed72_55 e i
example : tests check_0db48b5bed72_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十六条（节选）　禁止任何单位和个人在保护区内从事下列活动:（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙、取土等活动，法律、行政法规另有规定的除外;（二）建设工业固体废物集中贮存、处置设施、场所和生活垃圾填埋场以及其他污染环境、破坏自然资源或者景观的项目;
按引导语核对前两项的归属
-/
def check_67ce7b90eb86_16 : Rule :=
  ⟨"禁止任何单位和个人在保护区内从事下列活动", .member, "砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙、取土等活动，法律、行政法规另有规定的除外", "建设工业固体废物集中贮存、处置设施、场所和生活垃圾填埋场以及其他污染环境、破坏自然资源或者景观的项目"⟩
theorem rule_67ce7b90eb86_16 (e : Evidence) (i : Position) :
    review check_67ce7b90eb86_16 e i = .listed ↔
    e.applies check_67ce7b90eb86_16 i (words check_67ce7b90eb86_16 i) = .yes ∧
    e.fact check_67ce7b90eb86_16 i (words check_67ce7b90eb86_16 i) = .yes :=
  positive_iff check_67ce7b90eb86_16 e i
example : tests check_67ce7b90eb86_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第二十四条（节选）　在禁采区内，除下列情形外，禁止取用地下水：（一）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水；（二）为消除对公共安全或者公共利益的危害临时应急取水；
按引导语核对前两项的归属
-/
def check_68fb8c479f28_24 : Rule :=
  ⟨"在禁采区内，除下列情形外，禁止取用地下水", .member, "为保障地下工程施工安全和生产安全必须进行临时应急取（排）水", "为消除对公共安全或者公共利益的危害临时应急取水"⟩
theorem rule_68fb8c479f28_24 (e : Evidence) (i : Position) :
    review check_68fb8c479f28_24 e i = .listed ↔
    e.applies check_68fb8c479f28_24 i (words check_68fb8c479f28_24 i) = .yes ∧
    e.fact check_68fb8c479f28_24 i (words check_68fb8c479f28_24 i) = .yes :=
  positive_iff check_68fb8c479f28_24 e i
example : tests check_68fb8c479f28_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第四十五条（节选）　在供热管道及其附属设施安全保护距离范围内，任何单位和个人不得实施下列行为：（一）建造建筑物、构筑物、敷设管线；（二）开挖沟渠、挖坑取土；
按引导语核对前两项禁止事项
-/
def check_bf8296c44935_45 : Rule :=
  ⟨"在供热管道及其附属设施安全保护距离范围内，任何单位和个人不得实施下列行为", .ban, "建造建筑物、构筑物、敷设管线", "开挖沟渠、挖坑取土"⟩
theorem rule_bf8296c44935_45 (e : Evidence) (i : Position) :
    review check_bf8296c44935_45 e i = .prohibited ↔
    e.applies check_bf8296c44935_45 i (words check_bf8296c44935_45 i) = .yes ∧
    e.fact check_bf8296c44935_45 i (words check_bf8296c44935_45 i) = .yes :=
  positive_iff check_bf8296c44935_45 e i
example : tests check_bf8296c44935_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第五十八条（节选）　供热行政主管部门或者其他有关部门的工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更经批准的供热专项规划的；（二）未依法审批供热工程项目和供热经营许可证的；
按引导语核对前两项的归属
-/
def check_bf8296c44935_58 : Rule :=
  ⟨"供热行政主管部门或者其他有关部门的工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "擅自变更经批准的供热专项规划的", "未依法审批供热工程项目和供热经营许可证的"⟩
theorem rule_bf8296c44935_58 (e : Evidence) (i : Position) :
    review check_bf8296c44935_58 e i = .listed ↔
    e.applies check_bf8296c44935_58 i (words check_bf8296c44935_58 i) = .yes ∧
    e.fact check_bf8296c44935_58 i (words check_bf8296c44935_58 i) = .yes :=
  positive_iff check_bf8296c44935_58 e i
example : tests check_bf8296c44935_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十三条（节选）　参保人员的义务：（一）依法参加城镇基本医疗保险；（二）按时足额缴纳基本医疗保险费；
按引导语核对前两项的归属
-/
def check_0900a18a86fb_13 : Rule :=
  ⟨"参保人员的义务", .member, "依法参加城镇基本医疗保险", "按时足额缴纳基本医疗保险费"⟩
theorem rule_0900a18a86fb_13 (e : Evidence) (i : Position) :
    review check_0900a18a86fb_13 e i = .listed ↔
    e.applies check_0900a18a86fb_13 i (words check_0900a18a86fb_13 i) = .yes ∧
    e.fact check_0900a18a86fb_13 i (words check_0900a18a86fb_13 i) = .yes :=
  positive_iff check_0900a18a86fb_13 e i
example : tests check_0900a18a86fb_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十九条（节选）　灵活就业人员参加职工基本医疗保险，参保人员应当按照统筹地区规定，以统筹地区上年度在岗职工平均工资为缴费基数，由个人选择下列标准缴纳基本医疗保险费：（一）按照统筹地区城镇职工基本医疗保险单位和个人缴费比例全额缴费的，享受统筹地区职工基本医疗保险待遇，建立个人帐户。（二）按照不低于统筹地区职工基本医疗保险单位缴费比例的百分之八十缴费的，享受统筹地区职工基本医疗保险住院和门诊特殊慢性病等待遇，不建立个人账户。
按引导语核对前两项的归属
-/
def check_0900a18a86fb_19 : Rule :=
  ⟨"灵活就业人员参加职工基本医疗保险，参保人员应当按照统筹地区规定，以统筹地区上年度在岗职工平均工资为缴费基数，由个人选择下列标准缴纳基本医疗保险费", .member, "按照统筹地区城镇职工基本医疗保险单位和个人缴费比例全额缴费的，享受统筹地区职工基本医疗保险待遇，建立个人帐户", "按照不低于统筹地区职工基本医疗保险单位缴费比例的百分之八十缴费的，享受统筹地区职工基本医疗保险住院和门诊特殊慢性病等待遇，不建立个人账户"⟩
theorem rule_0900a18a86fb_19 (e : Evidence) (i : Position) :
    review check_0900a18a86fb_19 e i = .listed ↔
    e.applies check_0900a18a86fb_19 i (words check_0900a18a86fb_19 i) = .yes ∧
    e.fact check_0900a18a86fb_19 i (words check_0900a18a86fb_19 i) = .yes :=
  positive_iff check_0900a18a86fb_19 e i
example : tests check_0900a18a86fb_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第五十三条（节选）　医疗保险经办机构或者其工作人员有下列行为之一的，由医疗保险行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；造成当事人经济损失的，依法承担赔偿责任：（一）不按照规定管理医疗保险个人权益记录的，包括未按照规定保存用人单位及其职工的缴费记录和享受待遇情况的；（二）不按照规定核定和支付基本医疗保险待遇的；
按引导语核对前两项的归属
-/
def check_0900a18a86fb_53 : Rule :=
  ⟨"医疗保险经办机构或者其工作人员有下列行为之一的，由医疗保险行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；造成当事人经济损失的，依法承担赔偿责任", .member, "不按照规定管理医疗保险个人权益记录的，包括未按照规定保存用人单位及其职工的缴费记录和享受待遇情况的", "不按照规定核定和支付基本医疗保险待遇的"⟩
theorem rule_0900a18a86fb_53 (e : Evidence) (i : Position) :
    review check_0900a18a86fb_53 e i = .listed ↔
    e.applies check_0900a18a86fb_53 i (words check_0900a18a86fb_53 i) = .yes ∧
    e.fact check_0900a18a86fb_53 i (words check_0900a18a86fb_53 i) = .yes :=
  positive_iff check_0900a18a86fb_53 e i
example : tests check_0900a18a86fb_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十五条（节选）　保护区一般控制区内仅允许开展下列人为活动：（一）核心保护区允许开展的活动；（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
按引导语核对前两项的归属
-/
def check_f312c8f03281_25 : Rule :=
  ⟨"保护区一般控制区内仅允许开展下列人为活动", .member, "核心保护区允许开展的活动", "符合国土空间规划且无法避让的重要基础设施的建设、运行和维护"⟩
theorem rule_f312c8f03281_25 (e : Evidence) (i : Position) :
    review check_f312c8f03281_25 e i = .listed ↔
    e.applies check_f312c8f03281_25 i (words check_f312c8f03281_25 i) = .yes ∧
    e.fact check_f312c8f03281_25 i (words check_f312c8f03281_25 i) = .yes :=
  positive_iff check_f312c8f03281_25 e i
example : tests check_f312c8f03281_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第二十条（节选）　医疗保健机构为婴幼儿提供下列保健服务：（一）对早产儿、低出生体重儿实行重点监护；（二）对新生儿进行家庭访视，建立儿童保健手册；
按引导语核对前两项的归属
-/
def check_1465f11e94df_20 : Rule :=
  ⟨"医疗保健机构为婴幼儿提供下列保健服务", .member, "对早产儿、低出生体重儿实行重点监护", "对新生儿进行家庭访视，建立儿童保健手册"⟩
theorem rule_1465f11e94df_20 (e : Evidence) (i : Position) :
    review check_1465f11e94df_20 e i = .listed ↔
    e.applies check_1465f11e94df_20 i (words check_1465f11e94df_20 i) = .yes ∧
    e.fact check_1465f11e94df_20 i (words check_1465f11e94df_20 i) = .yes :=
  positive_iff check_1465f11e94df_20 e i
example : tests check_1465f11e94df_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五十九条（节选）　经营者提供商品或者服务有下列欺诈行为之一，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品价款或者接受服务费用的三倍，增加赔偿的金额不足500元的，为500元：（一）以虚假的“清仓价”、“甩卖价”、“优惠价”、“折扣价”或者其他欺骗性价格骗取消费者购买商品或者接受服务的；（二）进行欺骗性的现场演示和说明等销售诱导活动，使消费者合法权益受到损害的；
按引导语核对前两项的归属
-/
def check_ea70e8b522a3_59 : Rule :=
  ⟨"经营者提供商品或者服务有下列欺诈行为之一，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品价款或者接受服务费用的三倍，增加赔偿的金额不足500元的，为500元", .member, "以虚假的“清仓价”、“甩卖价”、“优惠价”、“折扣价”或者其他欺骗性价格骗取消费者购买商品或者接受服务的", "进行欺骗性的现场演示和说明等销售诱导活动，使消费者合法权益受到损害的"⟩
theorem rule_ea70e8b522a3_59 (e : Evidence) (i : Position) :
    review check_ea70e8b522a3_59 e i = .listed ↔
    e.applies check_ea70e8b522a3_59 i (words check_ea70e8b522a3_59 i) = .yes ∧
    e.fact check_ea70e8b522a3_59 i (words check_ea70e8b522a3_59 i) = .yes :=
  positive_iff check_ea70e8b522a3_59 e i
example : tests check_ea70e8b522a3_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百零七条（节选）　违反本条例规定，义务教育学校有下列行为之一的，由旗县级人民政府教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）以各类考试、竞赛、校外培训机构培训成绩或者证书证明等作为招生依据的；（二）通过面试、评测等选拔学生的；
按引导语核对前两项的归属
-/
def check_b3f9693070ff_107 : Rule :=
  ⟨"违反本条例规定，义务教育学校有下列行为之一的，由旗县级人民政府教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "以各类考试、竞赛、校外培训机构培训成绩或者证书证明等作为招生依据的", "通过面试、评测等选拔学生的"⟩
theorem rule_b3f9693070ff_107 (e : Evidence) (i : Position) :
    review check_b3f9693070ff_107 e i = .listed ↔
    e.applies check_b3f9693070ff_107 i (words check_b3f9693070ff_107 i) = .yes ∧
    e.fact check_b3f9693070ff_107 i (words check_b3f9693070ff_107 i) = .yes :=
  positive_iff check_b3f9693070ff_107 e i
example : tests check_b3f9693070ff_107 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十五条（节选）　维护公共场所秩序，遵守下列行为规范：（一）升国旗、唱国歌、祭奠烈士、参观英雄烈士纪念设施时，保持庄严肃穆；（二）遵循公共礼仪，着装整洁大方，不大声喧哗，不使用低俗语言；
按引导语核对前两项的归属
-/
def check_65c2a0754ffb_15 : Rule :=
  ⟨"维护公共场所秩序，遵守下列行为规范", .member, "升国旗、唱国歌、祭奠烈士、参观英雄烈士纪念设施时，保持庄严肃穆", "遵循公共礼仪，着装整洁大方，不大声喧哗，不使用低俗语言"⟩
theorem rule_65c2a0754ffb_15 (e : Evidence) (i : Position) :
    review check_65c2a0754ffb_15 e i = .listed ↔
    e.applies check_65c2a0754ffb_15 i (words check_65c2a0754ffb_15 i) = .yes ∧
    e.fact check_65c2a0754ffb_15 i (words check_65c2a0754ffb_15 i) = .yes :=
  positive_iff check_65c2a0754ffb_15 e i
example : tests check_65c2a0754ffb_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十八条（节选）　文明就医行医，遵守下列行为规范：（一）遵守诊疗制度和医疗卫生服务秩序，尊重和配合医疗卫生人员开展诊疗活动；（二）通过合法途径妥善处理医患矛盾和医疗纠纷，不以任何理由扰乱医疗卫生机构正常工作秩序；
按引导语核对前两项的归属
-/
def check_65c2a0754ffb_18 : Rule :=
  ⟨"文明就医行医，遵守下列行为规范", .member, "遵守诊疗制度和医疗卫生服务秩序，尊重和配合医疗卫生人员开展诊疗活动", "通过合法途径妥善处理医患矛盾和医疗纠纷，不以任何理由扰乱医疗卫生机构正常工作秩序"⟩
theorem rule_65c2a0754ffb_18 (e : Evidence) (i : Position) :
    review check_65c2a0754ffb_18 e i = .listed ↔
    e.applies check_65c2a0754ffb_18 i (words check_65c2a0754ffb_18 i) = .yes ∧
    e.fact check_65c2a0754ffb_18 i (words check_65c2a0754ffb_18 i) = .yes :=
  positive_iff check_65c2a0754ffb_18 e i
example : tests check_65c2a0754ffb_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十三条（节选）　建设文明社区，遵守下列行为规范：（一）不从建筑物中抛掷物品；（二）进行装修作业、文化娱乐、体育锻炼等活动时，采取有效措施，避免干扰邻里正常生活；
按引导语核对前两项的归属
-/
def check_65c2a0754ffb_23 : Rule :=
  ⟨"建设文明社区，遵守下列行为规范", .member, "不从建筑物中抛掷物品", "进行装修作业、文化娱乐、体育锻炼等活动时，采取有效措施，避免干扰邻里正常生活"⟩
theorem rule_65c2a0754ffb_23 (e : Evidence) (i : Position) :
    review check_65c2a0754ffb_23 e i = .listed ↔
    e.applies check_65c2a0754ffb_23 i (words check_65c2a0754ffb_23 i) = .yes ∧
    e.fact check_65c2a0754ffb_23 i (words check_65c2a0754ffb_23 i) = .yes :=
  positive_iff check_65c2a0754ffb_23 e i
example : tests check_65c2a0754ffb_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十三条（节选）　设置、使用下列无线电台(站)不需要领取电台执照：（一）公众移动通信终端；（二）微功率(短距离)无线电台(站)；
按引导语核对前两项的归属
-/
def check_d214ececace4_13 : Rule :=
  ⟨"设置、使用下列无线电台(站)不需要领取电台执照", .member, "公众移动通信终端", "微功率(短距离)无线电台(站)"⟩
theorem rule_d214ececace4_13 (e : Evidence) (i : Position) :
    review check_d214ececace4_13 e i = .listed ↔
    e.applies check_d214ececace4_13 i (words check_d214ececace4_13 i) = .yes ∧
    e.fact check_d214ececace4_13 i (words check_d214ececace4_13 i) = .yes :=
  positive_iff check_d214ececace4_13 e i
example : tests check_d214ececace4_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四十条（节选）　发现下列可疑情形的，应当立即向公安机关报告，及时联系未成年人的父母或者其他监护人，并采取相应的安全保护措施：（一）未成年人单独入住、异性未成年人或者多名未成年人共同入住，没有合理解释的；（二）未成年人和成年人共同入住，不能说明身份关系或者身份关系有疑点的；
按引导语核对前两项的归属
-/
def check_061993441a02_40 : Rule :=
  ⟨"发现下列可疑情形的，应当立即向公安机关报告，及时联系未成年人的父母或者其他监护人，并采取相应的安全保护措施", .member, "未成年人单独入住、异性未成年人或者多名未成年人共同入住，没有合理解释的", "未成年人和成年人共同入住，不能说明身份关系或者身份关系有疑点的"⟩
theorem rule_061993441a02_40 (e : Evidence) (i : Position) :
    review check_061993441a02_40 e i = .listed ↔
    e.applies check_061993441a02_40 i (words check_061993441a02_40 i) = .yes ∧
    e.fact check_061993441a02_40 i (words check_061993441a02_40 i) = .yes :=
  positive_iff check_061993441a02_40 e i
example : tests check_061993441a02_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第五十四条（节选）　各级人民政府及其有关部门应当保障校园安全，按照各自职责做好下列工作：（一）教育行政部门应当加强校园安全风险防控，会同公安、应急管理等部门指导和监督学校、幼儿园落实校园安全主体责任；（二）市场监督管理、卫生健康、应急管理、住房和城乡建设、文化和旅游、生态环境等部门，应当按照各自职责加强学校、幼儿园周边生产、经营、服务、建筑施工等行为的监督管理，优化学校、幼儿园周边环境，维护学校、幼儿园正常的教育教学秩序；
按引导语核对前两项的归属
-/
def check_061993441a02_54 : Rule :=
  ⟨"各级人民政府及其有关部门应当保障校园安全，按照各自职责做好下列工作", .member, "教育行政部门应当加强校园安全风险防控，会同公安、应急管理等部门指导和监督学校、幼儿园落实校园安全主体责任", "市场监督管理、卫生健康、应急管理、住房和城乡建设、文化和旅游、生态环境等部门，应当按照各自职责加强学校、幼儿园周边生产、经营、服务、建筑施工等行为的监督管理，优化学校、幼儿园周边环境，维护学校、幼儿园正常的教育教学秩序"⟩
theorem rule_061993441a02_54 (e : Evidence) (i : Position) :
    review check_061993441a02_54 e i = .listed ↔
    e.applies check_061993441a02_54 i (words check_061993441a02_54 i) = .yes ∧
    e.fact check_061993441a02_54 i (words check_061993441a02_54 i) = .yes :=
  positive_iff check_061993441a02_54 e i
example : tests check_061993441a02_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二十四条（节选）　有森林草原防火任务的单位和嘎查村，应当履行下列森林草原防火安全职责：（一）制定森林草原防火安全制度；（二）履行森林草原防火安全责任和义务，确定防火责任人和责任区；
按引导语核对前两项义务
-/
def check_462d6246078b_24 : Rule :=
  ⟨"有森林草原防火任务的单位和嘎查村，应当履行下列森林草原防火安全职责", .must, "制定森林草原防火安全制度", "履行森林草原防火安全责任和义务，确定防火责任人和责任区"⟩
theorem rule_462d6246078b_24 (e : Evidence) (i : Position) :
    review check_462d6246078b_24 e i = .fulfilled ↔
    e.applies check_462d6246078b_24 i (words check_462d6246078b_24 i) = .yes ∧
    e.fact check_462d6246078b_24 i (words check_462d6246078b_24 i) = .yes :=
  positive_iff check_462d6246078b_24 e i
example : tests check_462d6246078b_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第六十二条（节选）　本条例中下列用语的含义是：（一）民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑。（二）绿色建筑，是指在全寿命周期内节约资源、保护环境、减少污染，为人们提供健康、适用、高效的使用空间，实现人与自然和谐共生的高质量建筑。
按引导语核对前两项的归属
-/
def check_10b765ff0dd5_62 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑", "绿色建筑，是指在全寿命周期内节约资源、保护环境、减少污染，为人们提供健康、适用、高效的使用空间，实现人与自然和谐共生的高质量建筑"⟩
theorem rule_10b765ff0dd5_62 (e : Evidence) (i : Position) :
    review check_10b765ff0dd5_62 e i = .listed ↔
    e.applies check_10b765ff0dd5_62 i (words check_10b765ff0dd5_62 i) = .yes ∧
    e.fact check_10b765ff0dd5_62 i (words check_10b765ff0dd5_62 i) = .yes :=
  positive_iff check_10b765ff0dd5_62 e i
example : tests check_10b765ff0dd5_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十七条（节选）　下列人员应当接受消防安全培训：（一）专职消防队、志愿消防队队员；（二）机关、团体、企业、事业单位的消防安全责任人、消防安全管理人；
按引导语核对前两项的归属
-/
def check_f1006d1b24f5_47 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .member, "专职消防队、志愿消防队队员", "机关、团体、企业、事业单位的消防安全责任人、消防安全管理人"⟩
theorem rule_f1006d1b24f5_47 (e : Evidence) (i : Position) :
    review check_f1006d1b24f5_47 e i = .listed ↔
    e.applies check_f1006d1b24f5_47 i (words check_f1006d1b24f5_47 i) = .yes ∧
    e.fact check_f1006d1b24f5_47 i (words check_f1006d1b24f5_47 i) = .yes :=
  positive_iff check_f1006d1b24f5_47 e i
example : tests check_f1006d1b24f5_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第二十九条（节选）　有下列情形之一的，燃气经营者不得与其签订供用气合同，不得供气：（一）用气场所为违法建设的;（二）用气场所、燃气设施或者燃气燃烧器具不符合安全用气条件的;
按引导语核对前两项禁止事项
-/
def check_ef5ac17367ca_29 : Rule :=
  ⟨"有下列情形之一的，燃气经营者不得与其签订供用气合同，不得供气", .ban, "用气场所为违法建设的", "用气场所、燃气设施或者燃气燃烧器具不符合安全用气条件的"⟩
theorem rule_ef5ac17367ca_29 (e : Evidence) (i : Position) :
    review check_ef5ac17367ca_29 e i = .prohibited ↔
    e.applies check_ef5ac17367ca_29 i (words check_ef5ac17367ca_29 i) = .yes ∧
    e.fact check_ef5ac17367ca_29 i (words check_ef5ac17367ca_29 i) = .yes :=
  positive_iff check_ef5ac17367ca_29 e i
example : tests check_ef5ac17367ca_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第三十一条（节选）　燃气用户不得有下列行为：（一）擅自操作公用燃气阀门;（二）将燃气管道作为负重支架或者接地引线;
按引导语核对前两项禁止事项
-/
def check_ef5ac17367ca_31 : Rule :=
  ⟨"燃气用户不得有下列行为", .ban, "擅自操作公用燃气阀门", "将燃气管道作为负重支架或者接地引线"⟩
theorem rule_ef5ac17367ca_31 (e : Evidence) (i : Position) :
    review check_ef5ac17367ca_31 e i = .prohibited ↔
    e.applies check_ef5ac17367ca_31 i (words check_ef5ac17367ca_31 i) = .yes ∧
    e.fact check_ef5ac17367ca_31 i (words check_ef5ac17367ca_31 i) = .yes :=
  positive_iff check_ef5ac17367ca_31 e i
example : tests check_ef5ac17367ca_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第五十八条（节选）　物业服务人有下列失信行为之一的，应当按照有关规定录入物业服务人信用档案，纳入企业信用信息公示系统：（一）在物业项目招投标活动中提供虚假信息，骗取中标的；（二）物业服务合同依法解除或者终止后拒不撤出物业管理区域，撤出时未按照规定办理交接手续，或者未按照规定移交资料，造成物业服务混乱的；
按引导语核对前两项的归属
-/
def check_3a4804a65aff_58 : Rule :=
  ⟨"物业服务人有下列失信行为之一的，应当按照有关规定录入物业服务人信用档案，纳入企业信用信息公示系统", .member, "在物业项目招投标活动中提供虚假信息，骗取中标的", "物业服务合同依法解除或者终止后拒不撤出物业管理区域，撤出时未按照规定办理交接手续，或者未按照规定移交资料，造成物业服务混乱的"⟩
theorem rule_3a4804a65aff_58 (e : Evidence) (i : Position) :
    review check_3a4804a65aff_58 e i = .listed ↔
    e.applies check_3a4804a65aff_58 i (words check_3a4804a65aff_58 i) = .yes ∧
    e.fact check_3a4804a65aff_58 i (words check_3a4804a65aff_58 i) = .yes :=
  positive_iff check_3a4804a65aff_58 e i
example : tests check_3a4804a65aff_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第八十条（节选）　本条例下列用语的含义是：（一）物业使用人是指物业的承租人和实际使用物业的其他人；（二）房屋承重结构是指房屋的基础、楼板、屋顶、梁、柱、承重墙体等；
按引导语核对前两项的归属
-/
def check_3a4804a65aff_80 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "物业使用人是指物业的承租人和实际使用物业的其他人", "房屋承重结构是指房屋的基础、楼板、屋顶、梁、柱、承重墙体等"⟩
theorem rule_3a4804a65aff_80 (e : Evidence) (i : Position) :
    review check_3a4804a65aff_80 e i = .listed ↔
    e.applies check_3a4804a65aff_80 i (words check_3a4804a65aff_80 i) = .yes ∧
    e.fact check_3a4804a65aff_80 i (words check_3a4804a65aff_80 i) = .yes :=
  positive_iff check_3a4804a65aff_80 e i
example : tests check_3a4804a65aff_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十七条（节选）　移动式压力容器、气瓶充装单位进行充装前应当对移动式压力容器、气瓶的安全状况进行检查，并不得有下列行为:（一）对超检验有效期、非法改装、报废或者不能保证充装和使用安全的移动式压力容器、气瓶进行充装；（二）充装非自有或者非托管的气瓶（车用气瓶、呼吸器用气瓶除外）；
按引导语核对前两项的归属
-/
def check_9e1afc177b30_17 : Rule :=
  ⟨"移动式压力容器、气瓶充装单位进行充装前应当对移动式压力容器、气瓶的安全状况进行检查，并不得有下列行为", .member, "对超检验有效期、非法改装、报废或者不能保证充装和使用安全的移动式压力容器、气瓶进行充装", "充装非自有或者非托管的气瓶（车用气瓶、呼吸器用气瓶除外）"⟩
theorem rule_9e1afc177b30_17 (e : Evidence) (i : Position) :
    review check_9e1afc177b30_17 e i = .listed ↔
    e.applies check_9e1afc177b30_17 i (words check_9e1afc177b30_17 i) = .yes ∧
    e.fact check_9e1afc177b30_17 i (words check_9e1afc177b30_17 i) = .yes :=
  positive_iff check_9e1afc177b30_17 e i
example : tests check_9e1afc177b30_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二十条（节选）　出租特种设备，出租人应当对所出租的特种设备安全性能负责，并向承租人提供以下资料：(一)特种设备制造许可证；(二)设计文件、产品质量合格证明、安装与使用修理说明、监督检验证明；
按引导语核对前两项义务
-/
def check_9e1afc177b30_20 : Rule :=
  ⟨"出租特种设备，出租人应当对所出租的特种设备安全性能负责，并向承租人提供以下资料", .must, "特种设备制造许可证", "设计文件、产品质量合格证明、安装与使用修理说明、监督检验证明"⟩
theorem rule_9e1afc177b30_20 (e : Evidence) (i : Position) :
    review check_9e1afc177b30_20 e i = .fulfilled ↔
    e.applies check_9e1afc177b30_20 i (words check_9e1afc177b30_20 i) = .yes ∧
    e.fact check_9e1afc177b30_20 i (words check_9e1afc177b30_20 i) = .yes :=
  positive_iff check_9e1afc177b30_20 e i
example : tests check_9e1afc177b30_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十五条（节选）　将信用主体列入严重失信主体名单，应当执行法律、法规和国家规定的依据和认定标准，并限于下列行为：（一）严重危害人民群众身体健康和生命安全的行为；（二）严重破坏市场公平竞争秩序和社会正常秩序的行为；
按引导语核对前两项的归属
-/
def check_e5e4a3629762_35 : Rule :=
  ⟨"将信用主体列入严重失信主体名单，应当执行法律、法规和国家规定的依据和认定标准，并限于下列行为", .member, "严重危害人民群众身体健康和生命安全的行为", "严重破坏市场公平竞争秩序和社会正常秩序的行为"⟩
theorem rule_e5e4a3629762_35 (e : Evidence) (i : Position) :
    review check_e5e4a3629762_35 e i = .listed ↔
    e.applies check_e5e4a3629762_35 i (words check_e5e4a3629762_35 i) = .yes ∧
    e.fact check_e5e4a3629762_35 i (words check_e5e4a3629762_35 i) = .yes :=
  positive_iff check_e5e4a3629762_35 e i
example : tests check_e5e4a3629762_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第四十一条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织应当履行下列信用信息安全管理职责：（一）建立信用信息安全管理机制和应急处理机制；（二）建立信用信息查询制度规范；
按引导语核对前两项义务
-/
def check_e5e4a3629762_41 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织应当履行下列信用信息安全管理职责", .must, "建立信用信息安全管理机制和应急处理机制", "建立信用信息查询制度规范"⟩
theorem rule_e5e4a3629762_41 (e : Evidence) (i : Position) :
    review check_e5e4a3629762_41 e i = .fulfilled ↔
    e.applies check_e5e4a3629762_41 i (words check_e5e4a3629762_41 i) = .yes ∧
    e.fact check_e5e4a3629762_41 i (words check_e5e4a3629762_41 i) = .yes :=
  positive_iff check_e5e4a3629762_41 e i
example : tests check_e5e4a3629762_41 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十八条（节选）　心理咨询机构以及心理咨询人员应当按照法律、法规、规章和执业规范提供心理咨询服务，并遵守下列规定：（一）向接受咨询者告知心理咨询服务的内容以及相关的权利和义务；（二）发现接受咨询者有伤害自身或者危害他人安全危险的，应当采取必要的安全措施，防止意外事件发生，并及时通知其近亲属或者监护人；
按引导语核对前两项的归属
-/
def check_b498fa8ea938_18 : Rule :=
  ⟨"心理咨询机构以及心理咨询人员应当按照法律、法规、规章和执业规范提供心理咨询服务，并遵守下列规定", .member, "向接受咨询者告知心理咨询服务的内容以及相关的权利和义务", "发现接受咨询者有伤害自身或者危害他人安全危险的，应当采取必要的安全措施，防止意外事件发生，并及时通知其近亲属或者监护人"⟩
theorem rule_b498fa8ea938_18 (e : Evidence) (i : Position) :
    review check_b498fa8ea938_18 e i = .listed ↔
    e.applies check_b498fa8ea938_18 i (words check_b498fa8ea938_18 i) = .yes ∧
    e.fact check_b498fa8ea938_18 i (words check_b498fa8ea938_18 i) = .yes :=
  positive_iff check_b498fa8ea938_18 e i
example : tests check_b498fa8ea938_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十二条（节选）　旗县级以上红十字会财产的主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的财产；
按引导语核对前两项的归属
-/
def check_6d56e5c5938b_32 : Rule :=
  ⟨"旗县级以上红十字会财产的主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的财产"⟩
theorem rule_6d56e5c5938b_32 (e : Evidence) (i : Position) :
    review check_6d56e5c5938b_32 e i = .listed ↔
    e.applies check_6d56e5c5938b_32 i (words check_6d56e5c5938b_32 i) = .yes ∧
    e.fact check_6d56e5c5938b_32 i (words check_6d56e5c5938b_32 i) = .yes :=
  positive_iff check_6d56e5c5938b_32 e i
example : tests check_6d56e5c5938b_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十五条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）阻碍红十字会工作人员依法履行救援、救助、救护职责的；（二）制造、发布、传播涉及红十字会的虚假信息，损害红十字会名誉的；
按引导语核对前两项的归属
-/
def check_6d56e5c5938b_45 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍红十字会工作人员依法履行救援、救助、救护职责的", "制造、发布、传播涉及红十字会的虚假信息，损害红十字会名誉的"⟩
theorem rule_6d56e5c5938b_45 (e : Evidence) (i : Position) :
    review check_6d56e5c5938b_45 e i = .listed ↔
    e.applies check_6d56e5c5938b_45 i (words check_6d56e5c5938b_45 i) = .yes ∧
    e.fact check_6d56e5c5938b_45 i (words check_6d56e5c5938b_45 i) = .yes :=
  positive_iff check_6d56e5c5938b_45 e i
example : tests check_6d56e5c5938b_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二十九条（节选）　行政执法部门对违法或者不当的行政行为未在规定时间内作出处理的，由有监督权的机构根据违法或者不当的行政行为的性质、程度等情况，依照职权分别作出如下处理：（一）责令限期履行；（二）责令补正或者更正；
按引导语核对前两项的归属
-/
def check_b978bc9677f3_29 : Rule :=
  ⟨"行政执法部门对违法或者不当的行政行为未在规定时间内作出处理的，由有监督权的机构根据违法或者不当的行政行为的性质、程度等情况，依照职权分别作出如下处理", .member, "责令限期履行", "责令补正或者更正"⟩
theorem rule_b978bc9677f3_29 (e : Evidence) (i : Position) :
    review check_b978bc9677f3_29 e i = .listed ↔
    e.applies check_b978bc9677f3_29 i (words check_b978bc9677f3_29 i) = .yes ∧
    e.fact check_b978bc9677f3_29 i (words check_b978bc9677f3_29 i) = .yes :=
  positive_iff check_b978bc9677f3_29 e i
example : tests check_b978bc9677f3_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十九条（节选）　旗县级以上人民政府及其有关部门应当依法对下列事项进行监督检查：(一)防震减灾规划的编制与实施；(二)组织机构的建立和经费投入；
按引导语核对前两项的归属
-/
def check_92768b507d8b_49 : Rule :=
  ⟨"旗县级以上人民政府及其有关部门应当依法对下列事项进行监督检查", .member, "防震减灾规划的编制与实施", "组织机构的建立和经费投入"⟩
theorem rule_92768b507d8b_49 (e : Evidence) (i : Position) :
    review check_92768b507d8b_49 e i = .listed ↔
    e.applies check_92768b507d8b_49 i (words check_92768b507d8b_49 i) = .yes ∧
    e.fact check_92768b507d8b_49 i (words check_92768b507d8b_49 i) = .yes :=
  positive_iff check_92768b507d8b_49 e i
example : tests check_92768b507d8b_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
