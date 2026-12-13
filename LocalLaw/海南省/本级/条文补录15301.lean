import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十一条（节选）　省和流域内市、县、自治县人民政府渔业行政主管部门应当每年向万泉河干流水域投放鱼苗，引导、组织社会自愿投放有利于万泉河水生生物生态系统的鱼苗和其他水生物种。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d858a1088755_11 : Rule :=
  ⟨"省和流域内市、县、自治县人民政府渔业行政主管部门", "省和流域内市、县、自治县人民政府渔业行政主管部门", "", "每年向万泉河干流水域投放鱼苗，引导、组织社会自愿投放有利于万泉河水生生物生态系统的鱼苗和其他水生物种", .duty⟩
theorem rule_d858a1088755_11 (e : Evidence) :
    review check_d858a1088755_11 e = outcome check_d858a1088755_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d858a1088755_11.context = .yes ∧ e.party check_d858a1088755_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d858a1088755_11.action = .yes ∧ qualification check_d858a1088755_11 e = .yes :=
  review_iff check_d858a1088755_11 e
example : tests check_d858a1088755_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第十二条（节选）　省人民政府商务、农业农村主管部门应当对标国际高标准经贸规则，研究落实农产品进出口促进政策，加强进出口公共服务，指导农产品出口企业开展国际认证，扶持壮大农产品出口市场主体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06db1280a219_12 : Rule :=
  ⟨"省人民政府商务、农业农村主管部门", "省人民政府商务、农业农村主管部门", "", "对标国际高标准经贸规则，研究落实农产品进出口促进政策，加强进出口公共服务，指导农产品出口企业开展国际认证，扶持壮大农产品出口市场主体", .duty⟩
theorem rule_06db1280a219_12 (e : Evidence) :
    review check_06db1280a219_12 e = outcome check_06db1280a219_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_06db1280a219_12.context = .yes ∧ e.party check_06db1280a219_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06db1280a219_12.action = .yes ∧ qualification check_06db1280a219_12 e = .yes :=
  review_iff check_06db1280a219_12 e
example : tests check_06db1280a219_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十三条（节选）　查封、扣押的期限不得超过三十日；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_817c99c75cae_13 : Rule :=
  ⟨"查封、扣押的期限", "本分句依上下文确定的适用主体", "", "超过三十日", .ban⟩
theorem rule_817c99c75cae_13 (e : Evidence) :
    review check_817c99c75cae_13 e = outcome check_817c99c75cae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_817c99c75cae_13.context = .yes ∧ e.party check_817c99c75cae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_817c99c75cae_13.action = .yes ∧ qualification check_817c99c75cae_13 e = .yes :=
  review_iff check_817c99c75cae_13 e
example : tests check_817c99c75cae_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第九条（节选）　必要时,经主任会议决定，可以暂不公开有关议程。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03894ebd38e9_9 : Rule :=
  ⟨"必要时,经主任会议决定，", "本分句依上下文确定的适用主体", "", "暂不公开有关议程", .choice⟩
theorem rule_03894ebd38e9_9 (e : Evidence) :
    review check_03894ebd38e9_9 e = outcome check_03894ebd38e9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_03894ebd38e9_9.context = .yes ∧ e.party check_03894ebd38e9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03894ebd38e9_9.action = .yes ∧ qualification check_03894ebd38e9_9 e = .yes :=
  review_iff check_03894ebd38e9_9 e
example : tests check_03894ebd38e9_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第九条（节选）　勤务辅警协助开展与执法有关的辅助性工作时，应当按照国家有关规定进行执法全过程记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f63e24732fc_9 : Rule :=
  ⟨"勤务辅警协助开展与执法有关的辅助性工作时，", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行执法全过程记录", .duty⟩
theorem rule_1f63e24732fc_9 (e : Evidence) :
    review check_1f63e24732fc_9 e = outcome check_1f63e24732fc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f63e24732fc_9.context = .yes ∧ e.party check_1f63e24732fc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f63e24732fc_9.action = .yes ∧ qualification check_1f63e24732fc_9 e = .yes :=
  review_iff check_1f63e24732fc_9 e
example : tests check_1f63e24732fc_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十条（节选）　辅警不得单独执法或者以个人名义执法。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f63e24732fc_10 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "单独执法或者以个人名义执法", .ban⟩
theorem rule_1f63e24732fc_10 (e : Evidence) :
    review check_1f63e24732fc_10 e = outcome check_1f63e24732fc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f63e24732fc_10.context = .yes ∧ e.party check_1f63e24732fc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f63e24732fc_10.action = .yes ∧ qualification check_1f63e24732fc_10 e = .yes :=
  review_iff check_1f63e24732fc_10 e
example : tests check_1f63e24732fc_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十一条（节选）　遇有危害公共安全、社会秩序和公民人身、财产安全等紧急情况，勤务辅警可以在人民警察的带领下，协助使用警绳、手铐等约束性警械。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f63e24732fc_11 : Rule :=
  ⟨"遇有危害公共安全、社会秩序和公民人身、财产安全等紧急情况，勤务辅警", "本分句依上下文确定的适用主体", "", "在人民警察的带领下，协助使用警绳、手铐等约束性警械", .choice⟩
theorem rule_1f63e24732fc_11 (e : Evidence) :
    review check_1f63e24732fc_11 e = outcome check_1f63e24732fc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f63e24732fc_11.context = .yes ∧ e.party check_1f63e24732fc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f63e24732fc_11.action = .yes ∧ qualification check_1f63e24732fc_11 e = .yes :=
  review_iff check_1f63e24732fc_11 e
example : tests check_1f63e24732fc_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十二条（节选）　辅警应当执行公安机关及其人民警察的决定和命令。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f63e24732fc_12 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "执行公安机关及其人民警察的决定和命令", .duty⟩
theorem rule_1f63e24732fc_12 (e : Evidence) :
    review check_1f63e24732fc_12 e = outcome check_1f63e24732fc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f63e24732fc_12.context = .yes ∧ e.party check_1f63e24732fc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f63e24732fc_12.action = .yes ∧ qualification check_1f63e24732fc_12 e = .yes :=
  review_iff check_1f63e24732fc_12 e
example : tests check_1f63e24732fc_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十四条（节选）　县级以上人民政府农业农村主管部门应当加强对本行政区域内省重点监管农产品的监督抽查，及时发现和阻止不符合规定的农产品运离产地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd1d39290ad4_14 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "加强对本行政区域内省重点监管农产品的监督抽查，及时发现和阻止不符合规定的农产品运离产地", .duty⟩
theorem rule_bd1d39290ad4_14 (e : Evidence) :
    review check_bd1d39290ad4_14 e = outcome check_bd1d39290ad4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd1d39290ad4_14.context = .yes ∧ e.party check_bd1d39290ad4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd1d39290ad4_14.action = .yes ∧ qualification check_bd1d39290ad4_14 e = .yes :=
  review_iff check_bd1d39290ad4_14 e
example : tests check_bd1d39290ad4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第十七条（节选）　属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种引种到本省的，引种者应当报省人民政府农业农村主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9e6a14006ed_17 : Rule :=
  ⟨"属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种引种到本省的，引种者", "本分句依上下文确定的适用主体", "", "报省人民政府农业农村主管部门备案", .duty⟩
theorem rule_d9e6a14006ed_17 (e : Evidence) :
    review check_d9e6a14006ed_17 e = outcome check_d9e6a14006ed_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9e6a14006ed_17.context = .yes ∧ e.party check_d9e6a14006ed_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9e6a14006ed_17.action = .yes ∧ qualification check_d9e6a14006ed_17 e = .yes :=
  review_iff check_d9e6a14006ed_17 e
example : tests check_d9e6a14006ed_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第十八条（节选）　列入非主要农作物登记目录的品种在推广前应当登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9e6a14006ed_18 : Rule :=
  ⟨"列入非主要农作物登记目录的品种在推广前", "本分句依上下文确定的适用主体", "", "登记", .duty⟩
theorem rule_d9e6a14006ed_18 (e : Evidence) :
    review check_d9e6a14006ed_18 e = outcome check_d9e6a14006ed_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9e6a14006ed_18.context = .yes ∧ e.party check_d9e6a14006ed_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9e6a14006ed_18.action = .yes ∧ qualification check_d9e6a14006ed_18 e = .yes :=
  review_iff check_d9e6a14006ed_18 e
example : tests check_d9e6a14006ed_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十条（节选）　省人大常委会制定除应当由省人民代表大会制定的地方性法规以外，属其职权范围内的地方性法规；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f96c7ddec92d_30 : Rule :=
  ⟨"省人大常委会制定除", "本分句依上下文确定的适用主体", "", "由省人民代表大会制定的地方性法规以外，属其职权范围内的地方性法规", .duty⟩
theorem rule_f96c7ddec92d_30 (e : Evidence) :
    review check_f96c7ddec92d_30 e = outcome check_f96c7ddec92d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f96c7ddec92d_30.context = .yes ∧ e.party check_f96c7ddec92d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f96c7ddec92d_30.action = .yes ∧ qualification check_f96c7ddec92d_30 e = .yes :=
  review_iff check_f96c7ddec92d_30 e
example : tests check_f96c7ddec92d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第七条（节选）　华侨捐赠财产兴办的公益事业项目可以留名纪念；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd9f468901c0_7 : Rule :=
  ⟨"华侨捐赠财产兴办的公益事业项目", "华侨捐赠财产兴办的公益事业项目", "", "留名纪念", .choice⟩
theorem rule_cd9f468901c0_7 (e : Evidence) :
    review check_cd9f468901c0_7 e = outcome check_cd9f468901c0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd9f468901c0_7.context = .yes ∧ e.party check_cd9f468901c0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd9f468901c0_7.action = .yes ∧ qualification check_cd9f468901c0_7 e = .yes :=
  review_iff check_cd9f468901c0_7 e
example : tests check_cd9f468901c0_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十六条（节选）　在流域内的水库、湖泊等其他水体内从事渔业养殖生产的，应当保护水域生态环境，防止造成水域污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85a1932dad39_16 : Rule :=
  ⟨"在流域内的水库、湖泊等其他水体内从事渔业养殖生产的，", "本分句依上下文确定的适用主体", "", "保护水域生态环境，防止造成水域污染", .duty⟩
theorem rule_85a1932dad39_16 (e : Evidence) :
    review check_85a1932dad39_16 e = outcome check_85a1932dad39_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a1932dad39_16.context = .yes ∧ e.party check_85a1932dad39_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a1932dad39_16.action = .yes ∧ qualification check_85a1932dad39_16 e = .yes :=
  review_iff check_85a1932dad39_16 e
example : tests check_85a1932dad39_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第三十五条（节选）　乡镇人民政府可以受理本行政区域内的农村集体经济组织之间的土地权属争议案件，进行调查、调解，提出处理意见，报上一级人民政府做出处理决定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_21ef2179a007_35 : Rule :=
  ⟨"乡镇人民政府", "乡镇人民政府", "", "受理本行政区域内的农村集体经济组织之间的土地权属争议案件，进行调查、调解，提出处理意见，报上一级人民政府做出处理决定", .choice⟩
theorem rule_21ef2179a007_35 (e : Evidence) :
    review check_21ef2179a007_35 e = outcome check_21ef2179a007_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_21ef2179a007_35.context = .yes ∧ e.party check_21ef2179a007_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21ef2179a007_35.action = .yes ∧ qualification check_21ef2179a007_35 e = .yes :=
  review_iff check_21ef2179a007_35 e
example : tests check_21ef2179a007_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第七条（节选）　城乡供水设施建设应当充分考虑设计年限内区域人口增长和经济社会发展用水需求、用水峰谷变化等特点，推进区域联网和城乡统筹供水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f50b929bac03_7 : Rule :=
  ⟨"城乡供水设施建设", "城乡供水设施建设", "", "充分考虑设计年限内区域人口增长和经济社会发展用水需求、用水峰谷变化等特点，推进区域联网和城乡统筹供水", .duty⟩
theorem rule_f50b929bac03_7 (e : Evidence) :
    review check_f50b929bac03_7 e = outcome check_f50b929bac03_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50b929bac03_7.context = .yes ∧ e.party check_f50b929bac03_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50b929bac03_7.action = .yes ∧ qualification check_f50b929bac03_7 e = .yes :=
  review_iff check_f50b929bac03_7 e
example : tests check_f50b929bac03_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十四条（节选）　在城乡供水设施安全保护范围外可能影响供水设施安全的工程项目开工前，建设单位应当采取相应的保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f50b929bac03_14 : Rule :=
  ⟨"在城乡供水设施安全保护范围外可能影响供水设施安全的工程项目开工前", "建设单位", "", "采取相应的保护措施", .duty⟩
theorem rule_f50b929bac03_14 (e : Evidence) :
    review check_f50b929bac03_14 e = outcome check_f50b929bac03_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50b929bac03_14.context = .yes ∧ e.party check_f50b929bac03_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50b929bac03_14.action = .yes ∧ qualification check_f50b929bac03_14 e = .yes :=
  review_iff check_f50b929bac03_14 e
example : tests check_f50b929bac03_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十六条（节选）　自建供水设施管网系统因特殊情况确需与城乡公共供水管网系统连接的，应当经供水单位同意，并在管道连接处采取必要的防护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f50b929bac03_16 : Rule :=
  ⟨"自建供水设施管网系统因特殊情况确需与城乡公共供水管网系统连接的，", "本分句依上下文确定的适用主体", "", "经供水单位同意，并在管道连接处采取必要的防护措施", .duty⟩
theorem rule_f50b929bac03_16 (e : Evidence) :
    review check_f50b929bac03_16 e = outcome check_f50b929bac03_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50b929bac03_16.context = .yes ∧ e.party check_f50b929bac03_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50b929bac03_16.action = .yes ∧ qualification check_f50b929bac03_16 e = .yes :=
  review_iff check_f50b929bac03_16 e
example : tests check_f50b929bac03_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第八条（节选）　低于百分之六十的，不足部分应当缴纳的基本医疗保险费全部由其用人单位缴纳。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42f4603e0bfc_8 : Rule :=
  ⟨"低于百分之六十的，不足部分", "本分句依上下文确定的适用主体", "", "缴纳的基本医疗保险费全部由其用人单位缴纳", .duty⟩
theorem rule_42f4603e0bfc_8 (e : Evidence) :
    review check_42f4603e0bfc_8 e = outcome check_42f4603e0bfc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_8.context = .yes ∧ e.party check_42f4603e0bfc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_8.action = .yes ∧ qualification check_42f4603e0bfc_8 e = .yes :=
  review_iff check_42f4603e0bfc_8 e
example : tests check_42f4603e0bfc_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十四条（节选）　用人单位及其从业人员缴纳的基本医疗保险费，应当按月征缴。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42f4603e0bfc_14 : Rule :=
  ⟨"用人单位及其从业人员缴纳的基本医疗保险费，", "本分句依上下文确定的适用主体", "", "按月征缴", .duty⟩
theorem rule_42f4603e0bfc_14 (e : Evidence) :
    review check_42f4603e0bfc_14 e = outcome check_42f4603e0bfc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_14.context = .yes ∧ e.party check_42f4603e0bfc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_14.action = .yes ∧ qualification check_42f4603e0bfc_14 e = .yes :=
  review_iff check_42f4603e0bfc_14 e
example : tests check_42f4603e0bfc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十五条（节选）　个人账户应当用于支付参保人及其配偶、父母、子女在定点医疗机构就医或者在定点零售药店购买药品、医疗器械、医用耗材等发生的由个人负担的费用以及省人民政府规定的其他费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42f4603e0bfc_25 : Rule :=
  ⟨"个人账户", "本分句依上下文确定的适用主体", "", "用于支付参保人及其配偶、父母、子女在定点医疗机构就医或者在定点零售药店购买药品、医疗器械、医用耗材等发生的由个人负担的费用以及省人民政府规定的其他费用", .duty⟩
theorem rule_42f4603e0bfc_25 (e : Evidence) :
    review check_42f4603e0bfc_25 e = outcome check_42f4603e0bfc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_25.context = .yes ∧ e.party check_42f4603e0bfc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_25.action = .yes ∧ qualification check_42f4603e0bfc_25 e = .yes :=
  review_iff check_42f4603e0bfc_25 e
example : tests check_42f4603e0bfc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十八条（节选）　统筹基金可以对定点医疗机构采取总额预付、单病种结算、服务项目结算等结算方式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42f4603e0bfc_38 : Rule :=
  ⟨"统筹基金", "本分句依上下文确定的适用主体", "", "对定点医疗机构采取总额预付、单病种结算、服务项目结算等结算方式", .choice⟩
theorem rule_42f4603e0bfc_38 (e : Evidence) :
    review check_42f4603e0bfc_38 e = outcome check_42f4603e0bfc_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_38.context = .yes ∧ e.party check_42f4603e0bfc_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_38.action = .yes ∧ qualification check_42f4603e0bfc_38 e = .yes :=
  review_iff check_42f4603e0bfc_38 e
example : tests check_42f4603e0bfc_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十五条（节选）　医疗保险费征收机构征收、管理基本医疗保险费和医疗保障经办机构管理基本医疗保险所需经费，由财政拨付，不得从基本医疗保险基金中列支。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42f4603e0bfc_45 : Rule :=
  ⟨"医疗保险费征收机构征收、管理基本医疗保险费和医疗保障经办机构管理基本医疗保险所需经费，由财政拨付，", "本分句依上下文确定的适用主体", "", "从基本医疗保险基金中列支", .ban⟩
theorem rule_42f4603e0bfc_45 (e : Evidence) :
    review check_42f4603e0bfc_45 e = outcome check_42f4603e0bfc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_45.context = .yes ∧ e.party check_42f4603e0bfc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_45.action = .yes ∧ qualification check_42f4603e0bfc_45 e = .yes :=
  review_iff check_42f4603e0bfc_45 e
example : tests check_42f4603e0bfc_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十六条（节选）　城镇园林绿化项目，采用本地乔木树种的比例应当占该项目绿地乔木树种总量的百分之七十以上；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeadc4615c3a_16 : Rule :=
  ⟨"城镇园林绿化项目，采用本地乔木树种的比例", "本分句依上下文确定的适用主体", "", "占该项目绿地乔木树种总量的百分之七十以上", .duty⟩
theorem rule_aeadc4615c3a_16 (e : Evidence) :
    review check_aeadc4615c3a_16 e = outcome check_aeadc4615c3a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeadc4615c3a_16.context = .yes ∧ e.party check_aeadc4615c3a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeadc4615c3a_16.action = .yes ∧ qualification check_aeadc4615c3a_16 e = .yes :=
  review_iff check_aeadc4615c3a_16 e
example : tests check_aeadc4615c3a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十八条（节选）　园林绿化主管部门审批前，应当将砍伐原因和株数在砍伐现场公示，接受公众监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeadc4615c3a_28 : Rule :=
  ⟨"园林绿化主管部门审批前，", "本分句依上下文确定的适用主体", "", "将砍伐原因和株数在砍伐现场公示，接受公众监督", .duty⟩
theorem rule_aeadc4615c3a_28 (e : Evidence) :
    review check_aeadc4615c3a_28 e = outcome check_aeadc4615c3a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeadc4615c3a_28.context = .yes ∧ e.party check_aeadc4615c3a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeadc4615c3a_28.action = .yes ∧ qualification check_aeadc4615c3a_28 e = .yes :=
  review_iff check_aeadc4615c3a_28 e
example : tests check_aeadc4615c3a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十八条（节选）　以给付为内容的和解协议、调解协议，当事人可以共同向公证机构申请办理具有强制执行效力的债权文书公证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efdd6ec6e3bf_38 : Rule :=
  ⟨"以给付为内容的和解协议、调解协议", "当事人", "共同", "向公证机构申请办理具有强制执行效力的债权文书公证", .choice⟩
theorem rule_efdd6ec6e3bf_38 (e : Evidence) :
    review check_efdd6ec6e3bf_38 e = outcome check_efdd6ec6e3bf_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_efdd6ec6e3bf_38.context = .yes ∧ e.party check_efdd6ec6e3bf_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efdd6ec6e3bf_38.action = .yes ∧ qualification check_efdd6ec6e3bf_38 e = .yes :=
  review_iff check_efdd6ec6e3bf_38 e
example : tests check_efdd6ec6e3bf_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三十四条（节选）　人民调解员依法履行职责，受到非法干涉、打击报复、侮辱或者人身、财产侵害的，人民调解委员会或者公安、司法行政等有关部门应当依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78e0ec4873ab_34 : Rule :=
  ⟨"人民调解员依法履行职责，受到非法干涉、打击报复、侮辱或者人身、财产侵害的", "人民调解委员会或者公安、司法行政等有关部门", "依法", "予以保护", .duty⟩
theorem rule_78e0ec4873ab_34 (e : Evidence) :
    review check_78e0ec4873ab_34 e = outcome check_78e0ec4873ab_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_78e0ec4873ab_34.context = .yes ∧ e.party check_78e0ec4873ab_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78e0ec4873ab_34.action = .yes ∧ qualification check_78e0ec4873ab_34 e = .yes :=
  review_iff check_78e0ec4873ab_34 e
example : tests check_78e0ec4873ab_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十六条（节选）　国家机关及其工作人员不得利用职权干涉农村土地承包，变更、解除承包合同，或者强迫、阻碍土地承包经营权流转；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12f4262db827_36 : Rule :=
  ⟨"国家机关及其工作人员", "国家机关及其工作人员", "", "利用职权干涉农村土地承包，变更、解除承包合同，或者强迫、阻碍土地承包经营权流转", .ban⟩
theorem rule_12f4262db827_36 (e : Evidence) :
    review check_12f4262db827_36 e = outcome check_12f4262db827_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f4262db827_36.context = .yes ∧ e.party check_12f4262db827_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f4262db827_36.action = .yes ∧ qualification check_12f4262db827_36 e = .yes :=
  review_iff check_12f4262db827_36 e
example : tests check_12f4262db827_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十八条（节选）　作出责令接受家庭教育指导决定的公安机关、人民检察院、人民法院可以自行开展家庭教育指导，或者会同教育、民政、妇女联合会等有关部门和单位联合开展家庭教育指导，或者委托专业机构、专业人员开展家庭教育指导。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99cf8c9b3150_28 : Rule :=
  ⟨"作出责令接受家庭教育指导决定的公安机关、人民检察院、人民法院", "作出责令接受家庭教育指导决定的公安机关、人民检察院、人民法院", "", "自行开展家庭教育指导，或者会同教育、民政、妇女联合会等有关部门和单位联合开展家庭教育指导，或者委托专业机构、专业人员开展家庭教育指导", .choice⟩
theorem rule_99cf8c9b3150_28 (e : Evidence) :
    review check_99cf8c9b3150_28 e = outcome check_99cf8c9b3150_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_99cf8c9b3150_28.context = .yes ∧ e.party check_99cf8c9b3150_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99cf8c9b3150_28.action = .yes ∧ qualification check_99cf8c9b3150_28 e = .yes :=
  review_iff check_99cf8c9b3150_28 e
example : tests check_99cf8c9b3150_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十二条（节选）　企业、事业单位提交职工大会或者职工代表大会审议、通过、决定的事项，应当于会议召开七日前以书面形式提交工会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b30070b3e33a_12 : Rule :=
  ⟨"企业、事业单位提交职工大会或者职工代表大会审议、通过、决定的事项，", "本分句依上下文确定的适用主体", "", "于会议召开七日前以书面形式提交工会", .duty⟩
theorem rule_b30070b3e33a_12 (e : Evidence) :
    review check_b30070b3e33a_12 e = outcome check_b30070b3e33a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b30070b3e33a_12.context = .yes ∧ e.party check_b30070b3e33a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b30070b3e33a_12.action = .yes ∧ qualification check_b30070b3e33a_12 e = .yes :=
  review_iff check_b30070b3e33a_12 e
example : tests check_b30070b3e33a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十三条（节选）　集体合同草案、工资协议草案应当提交职工大会或者职工代表大会审议通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b30070b3e33a_13 : Rule :=
  ⟨"集体合同草案、工资协议草案", "集体合同草案、工资协议草案", "", "提交职工大会或者职工代表大会审议通过", .duty⟩
theorem rule_b30070b3e33a_13 (e : Evidence) :
    review check_b30070b3e33a_13 e = outcome check_b30070b3e33a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b30070b3e33a_13.context = .yes ∧ e.party check_b30070b3e33a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b30070b3e33a_13.action = .yes ∧ qualification check_b30070b3e33a_13 e = .yes :=
  review_iff check_b30070b3e33a_13 e
example : tests check_b30070b3e33a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第十七条（节选）　民族自治地方的自治机关应当根据国家和本省有关规定，编制本行政区域人口发展规划，制定人口与计划生育实施方案，调控人口数量，实行优生优育，提高各民族人口素质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_682abff5c0bc_17 : Rule :=
  ⟨"民族自治地方的自治机关", "民族自治地方的自治机关", "", "根据国家和本省有关规定，编制本行政区域人口发展规划，制定人口与计划生育实施方案，调控人口数量，实行优生优育，提高各民族人口素质", .duty⟩
theorem rule_682abff5c0bc_17 (e : Evidence) :
    review check_682abff5c0bc_17 e = outcome check_682abff5c0bc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_682abff5c0bc_17.context = .yes ∧ e.party check_682abff5c0bc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_682abff5c0bc_17.action = .yes ∧ qualification check_682abff5c0bc_17 e = .yes :=
  review_iff check_682abff5c0bc_17 e
example : tests check_682abff5c0bc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第十三条（节选）　非气象主管机构所属的气象台站，可以在本部门内部发布供本部门使用的专项气象预报。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39ea35ecfdcb_13 : Rule :=
  ⟨"非气象主管机构所属的气象台站，", "本分句依上下文确定的适用主体", "", "在本部门内部发布供本部门使用的专项气象预报", .choice⟩
theorem rule_39ea35ecfdcb_13 (e : Evidence) :
    review check_39ea35ecfdcb_13 e = outcome check_39ea35ecfdcb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_13.context = .yes ∧ e.party check_39ea35ecfdcb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_13.action = .yes ∧ qualification check_39ea35ecfdcb_13 e = .yes :=
  review_iff check_39ea35ecfdcb_13 e
example : tests check_39ea35ecfdcb_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十一条（节选）　从事雷电防护装置检测的单位，应当按照国家规定取得相应的资质，并在资质范围内从事检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39ea35ecfdcb_21 : Rule :=
  ⟨"从事雷电防护装置检测的单位，", "本分句依上下文确定的适用主体", "", "按照国家规定取得相应的资质，并在资质范围内从事检测", .duty⟩
theorem rule_39ea35ecfdcb_21 (e : Evidence) :
    review check_39ea35ecfdcb_21 e = outcome check_39ea35ecfdcb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_21.context = .yes ∧ e.party check_39ea35ecfdcb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_21.action = .yes ∧ qualification check_39ea35ecfdcb_21 e = .yes :=
  review_iff check_39ea35ecfdcb_21 e
example : tests check_39ea35ecfdcb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十二条（节选）　检测单位应当将检测结果抄送气象主管机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39ea35ecfdcb_22 : Rule :=
  ⟨"检测单位", "检测单位", "", "将检测结果抄送气象主管机构", .duty⟩
theorem rule_39ea35ecfdcb_22 (e : Evidence) :
    review check_39ea35ecfdcb_22 e = outcome check_39ea35ecfdcb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_22.context = .yes ∧ e.party check_39ea35ecfdcb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_22.action = .yes ∧ qualification check_39ea35ecfdcb_22 e = .yes :=
  review_iff check_39ea35ecfdcb_22 e
example : tests check_39ea35ecfdcb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第七条（节选）　生态环境明显退化，崩塌、滑坡危险区和泥石流易发区等水土流失较严重的区域，应当划定为水土流失重点治理区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a0fea2e80a9_7 : Rule :=
  ⟨"生态环境明显退化，崩塌、滑坡危险区和泥石流易发区等水土流失较严重的区域，", "本分句依上下文确定的适用主体", "", "划定为水土流失重点治理区", .duty⟩
theorem rule_1a0fea2e80a9_7 (e : Evidence) :
    review check_1a0fea2e80a9_7 e = outcome check_1a0fea2e80a9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0fea2e80a9_7.context = .yes ∧ e.party check_1a0fea2e80a9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0fea2e80a9_7.action = .yes ∧ qualification check_1a0fea2e80a9_7 e = .yes :=
  review_iff check_1a0fea2e80a9_7 e
example : tests check_1a0fea2e80a9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二十四条（节选）　因养殖、科学研究或者其他特殊需要，采捕、收购具有重要经济价值的水生生物苗种或者怀卵亲体的，应当经省人民政府渔业行政主管部门批准，领取专项捕捞许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e1f08581592_24 : Rule :=
  ⟨"因养殖、科学研究或者其他特殊需要，采捕、收购具有重要经济价值的水生生物苗种或者怀卵亲体的，", "本分句依上下文确定的适用主体", "", "经省人民政府渔业行政主管部门批准，领取专项捕捞许可证", .duty⟩
theorem rule_0e1f08581592_24 (e : Evidence) :
    review check_0e1f08581592_24 e = outcome check_0e1f08581592_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e1f08581592_24.context = .yes ∧ e.party check_0e1f08581592_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e1f08581592_24.action = .yes ∧ qualification check_0e1f08581592_24 e = .yes :=
  review_iff check_0e1f08581592_24 e
example : tests check_0e1f08581592_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第五条（节选）　报刊、广播、电视等新闻媒体，应当加强对社会公众道路交通安全宣传，发布交通安全公益广告，宣传交通安全知识，报道道路交通安全信息和公安机关交通管理部门采取的交通管制措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e83476478a4d_5 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体，", "本分句依上下文确定的适用主体", "", "加强对社会公众道路交通安全宣传，发布交通安全公益广告，宣传交通安全知识，报道道路交通安全信息和公安机关交通管理部门采取的交通管制措施", .duty⟩
theorem rule_e83476478a4d_5 (e : Evidence) :
    review check_e83476478a4d_5 e = outcome check_e83476478a4d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_5.context = .yes ∧ e.party check_e83476478a4d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_5.action = .yes ∧ qualification check_e83476478a4d_5 e = .yes :=
  review_iff check_e83476478a4d_5 e
example : tests check_e83476478a4d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十二条（节选）　公安机关交通管理部门接到交通事故报警后，应当就近指令警力赶赴现场处理事故，清理现场，恢复交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e83476478a4d_42 : Rule :=
  ⟨"公安机关交通管理部门接到交通事故报警后，", "本分句依上下文确定的适用主体", "", "就近指令警力赶赴现场处理事故，清理现场，恢复交通", .duty⟩
theorem rule_e83476478a4d_42 (e : Evidence) :
    review check_e83476478a4d_42 e = outcome check_e83476478a4d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_42.context = .yes ∧ e.party check_e83476478a4d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_42.action = .yes ∧ qualification check_e83476478a4d_42 e = .yes :=
  review_iff check_e83476478a4d_42 e
example : tests check_e83476478a4d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第十一条（节选）　县级以上人民政府应当根据需要划定本行政区域内的禁猎（渔）区，规定禁猎（渔）期。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a98e0f40762a_11 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据需要划定本行政区域内的禁猎（渔）区，规定禁猎（渔）期", .duty⟩
theorem rule_a98e0f40762a_11 (e : Evidence) :
    review check_a98e0f40762a_11 e = outcome check_a98e0f40762a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a98e0f40762a_11.context = .yes ∧ e.party check_a98e0f40762a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a98e0f40762a_11.action = .yes ∧ qualification check_a98e0f40762a_11 e = .yes :=
  review_iff check_a98e0f40762a_11 e
example : tests check_a98e0f40762a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第九条（节选）　审计机关和审计人员办理审计事项，应当客观公正，实事求是，廉洁奉公，保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1ad6430e66b_9 : Rule :=
  ⟨"审计机关和审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "客观公正，实事求是，廉洁奉公，保守秘密", .duty⟩
theorem rule_c1ad6430e66b_9 (e : Evidence) :
    review check_c1ad6430e66b_9 e = outcome check_c1ad6430e66b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1ad6430e66b_9.context = .yes ∧ e.party check_c1ad6430e66b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1ad6430e66b_9.action = .yes ∧ qualification check_c1ad6430e66b_9 e = .yes :=
  review_iff check_c1ad6430e66b_9 e
example : tests check_c1ad6430e66b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十七条（节选）　全日制高级中学(含职业学校)、中等专业学校(含技工学校)和高等院校(不含业余大学、函授大学、夜大学和非全日制的广播电视大学、职工业余大学等)的在校学生，可以暂缓登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01ae8465a5f7_17 : Rule :=
  ⟨"全日制高级中学(含职业学校)、中等专业学校(含技工学校)和高等院校(不含业余大学、函授大学、夜大学和非全日制的广播电视大学、职工业余大学等)的在校学生，", "本分句依上下文确定的适用主体", "", "暂缓登记", .choice⟩
theorem rule_01ae8465a5f7_17 (e : Evidence) :
    review check_01ae8465a5f7_17 e = outcome check_01ae8465a5f7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_17.context = .yes ∧ e.party check_01ae8465a5f7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_17.action = .yes ∧ qualification check_01ae8465a5f7_17 e = .yes :=
  review_iff check_01ae8465a5f7_17 e
example : tests check_01ae8465a5f7_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十条（节选）　应征公民应当在规定时间内持本人居民身份证、公民兵役登记证和预征对象通知书，到户籍所在地征兵报名站报名应征。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01ae8465a5f7_20 : Rule :=
  ⟨"应征公民", "应征公民", "", "在规定时间内持本人居民身份证、公民兵役登记证和预征对象通知书，到户籍所在地征兵报名站报名应征", .duty⟩
theorem rule_01ae8465a5f7_20 (e : Evidence) :
    review check_01ae8465a5f7_20 e = outcome check_01ae8465a5f7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_20.context = .yes ∧ e.party check_01ae8465a5f7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_20.action = .yes ∧ qualification check_01ae8465a5f7_20 e = .yes :=
  review_iff check_01ae8465a5f7_20 e
example : tests check_01ae8465a5f7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十六条（节选）　县级以上征兵办公室应当在新兵输送一日前与接兵部队办理完毕新兵及档案材料的交接手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01ae8465a5f7_36 : Rule :=
  ⟨"县级以上征兵办公室", "本分句依上下文确定的适用主体", "", "在新兵输送一日前与接兵部队办理完毕新兵及档案材料的交接手续", .duty⟩
theorem rule_01ae8465a5f7_36 (e : Evidence) :
    review check_01ae8465a5f7_36 e = outcome check_01ae8465a5f7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_36.context = .yes ∧ e.party check_01ae8465a5f7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_36.action = .yes ∧ qualification check_01ae8465a5f7_36 e = .yes :=
  review_iff check_01ae8465a5f7_36 e
example : tests check_01ae8465a5f7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十七条（节选）　县级以上征兵办公室、接兵部队和交通、铁路、航空、公安部门，应当按照新兵运输计划，做好新兵运送工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01ae8465a5f7_37 : Rule :=
  ⟨"县级以上征兵办公室、接兵部队和交通、铁路、航空、公安部门，", "本分句依上下文确定的适用主体", "", "按照新兵运输计划，做好新兵运送工作", .duty⟩
theorem rule_01ae8465a5f7_37 (e : Evidence) :
    review check_01ae8465a5f7_37 e = outcome check_01ae8465a5f7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_37.context = .yes ∧ e.party check_01ae8465a5f7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_37.action = .yes ∧ qualification check_01ae8465a5f7_37 e = .yes :=
  review_iff check_01ae8465a5f7_37 e
example : tests check_01ae8465a5f7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三十六条（节选）　政务服务窗口单位、医疗机构、金融机构、公共服务企业等，应当发挥文明服务示范作用，合理布局服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d75aef215379_36 : Rule :=
  ⟨"政务服务窗口单位、医疗机构、金融机构、公共服务企业等，", "本分句依上下文确定的适用主体", "", "发挥文明服务示范作用，合理布局服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_d75aef215379_36 (e : Evidence) :
    review check_d75aef215379_36 e = outcome check_d75aef215379_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d75aef215379_36.context = .yes ∧ e.party check_d75aef215379_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d75aef215379_36.action = .yes ∧ qualification check_d75aef215379_36 e = .yes :=
  review_iff check_d75aef215379_36 e
example : tests check_d75aef215379_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三十七条（节选）　共享交通工具运营单位应当科学合理投放运营车辆，加强车辆的日常养护和停放管理，保持车辆干净整洁，及时对故障、报废车辆进行清理更换；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d75aef215379_37 : Rule :=
  ⟨"共享交通工具运营单位", "共享交通工具运营单位", "", "科学合理投放运营车辆，加强车辆的日常养护和停放管理，保持车辆干净整洁，及时对故障、报废车辆进行清理更换", .duty⟩
theorem rule_d75aef215379_37 (e : Evidence) :
    review check_d75aef215379_37 e = outcome check_d75aef215379_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d75aef215379_37.context = .yes ∧ e.party check_d75aef215379_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d75aef215379_37.action = .yes ∧ qualification check_d75aef215379_37 e = .yes :=
  review_iff check_d75aef215379_37 e
example : tests check_d75aef215379_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十一条（节选）　省人民政府可以将水下文物分布较为集中、需要整体保护的水域划定公布为水下文物保护区，明确标示水下文物保护区的范围和界线，制定相应的保护措施，并公告施行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de2f62edfbfe_11 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "将水下文物分布较为集中、需要整体保护的水域划定公布为水下文物保护区，明确标示水下文物保护区的范围和界线，制定相应的保护措施，并公告施行", .choice⟩
theorem rule_de2f62edfbfe_11 (e : Evidence) :
    review check_de2f62edfbfe_11 e = outcome check_de2f62edfbfe_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_de2f62edfbfe_11.context = .yes ∧ e.party check_de2f62edfbfe_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de2f62edfbfe_11.action = .yes ∧ qualification check_de2f62edfbfe_11 e = .yes :=
  review_iff check_de2f62edfbfe_11 e
example : tests check_de2f62edfbfe_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十九条（节选）　旅游景区经营高空、高速、水上、潜水、探险等高风险旅游项目，应当按照国家和本省有关规定取得经营许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b2cdf90fd3b_19 : Rule :=
  ⟨"旅游景区经营高空、高速、水上、潜水、探险等高风险旅游项目，", "本分句依上下文确定的适用主体", "", "按照国家和本省有关规定取得经营许可", .duty⟩
theorem rule_1b2cdf90fd3b_19 (e : Evidence) :
    review check_1b2cdf90fd3b_19 e = outcome check_1b2cdf90fd3b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b2cdf90fd3b_19.context = .yes ∧ e.party check_1b2cdf90fd3b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b2cdf90fd3b_19.action = .yes ∧ qualification check_1b2cdf90fd3b_19 e = .yes :=
  review_iff check_1b2cdf90fd3b_19 e
example : tests check_1b2cdf90fd3b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二条（节选）　在本省使用无线电频率，设置、使用无线电台（站），研制、生产、进口和销售无线电发射设备，使用可以辐射无线电波的非无线电设备，以及无线电监督管理、监测等相关活动，适用本条例。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f42452526143_2 : Rule :=
  ⟨"在本省使用无线电频率，设置、使用无线电台（站），研制、生产、进口和销售无线电发射设备", "使用", "", "辐射无线电波的非无线电设备，以及无线电监督管理、监测等相关活动，适用本条例", .choice⟩
theorem rule_f42452526143_2 (e : Evidence) :
    review check_f42452526143_2 e = outcome check_f42452526143_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42452526143_2.context = .yes ∧ e.party check_f42452526143_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42452526143_2.action = .yes ∧ qualification check_f42452526143_2 e = .yes :=
  review_iff check_f42452526143_2 e
example : tests check_f42452526143_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第十六条（节选）　被征用的无线电频率使用完毕，应当及时返还。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f42452526143_16 : Rule :=
  ⟨"被征用的无线电频率使用完毕，", "本分句依上下文确定的适用主体", "", "及时返还", .duty⟩
theorem rule_f42452526143_16 (e : Evidence) :
    review check_f42452526143_16 e = outcome check_f42452526143_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42452526143_16.context = .yes ∧ e.party check_f42452526143_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42452526143_16.action = .yes ∧ qualification check_f42452526143_16 e = .yes :=
  review_iff check_f42452526143_16 e
example : tests check_f42452526143_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二条（节选）　各级人民政府、社会、学校和家庭应当教育和帮助未成年人维护自身合法权益，增强自我保护的意识和能力，及时消除滋生未成年人违法犯罪行为的各种消极因素，为未成年人身心健康发展创造良好的社会环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_211c1696d7b9_2 : Rule :=
  ⟨"各级人民政府、社会、学校和家庭", "本分句依上下文确定的适用主体", "", "教育和帮助未成年人维护自身合法权益，增强自我保护的意识和能力，及时消除滋生未成年人违法犯罪行为的各种消极因素，为未成年人身心健康发展创造良好的社会环境", .duty⟩
theorem rule_211c1696d7b9_2 (e : Evidence) :
    review check_211c1696d7b9_2 e = outcome check_211c1696d7b9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_211c1696d7b9_2.context = .yes ∧ e.party check_211c1696d7b9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211c1696d7b9_2.action = .yes ∧ qualification check_211c1696d7b9_2 e = .yes :=
  review_iff check_211c1696d7b9_2 e
example : tests check_211c1696d7b9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十三条（节选）　学校、幼儿园周边直线延伸二百米范围内不得设置营业性娱乐场所、酒吧、文身服务场所、成人用品商店、互联网上网服务营业场所等不适宜未成年人活动的场所。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_211c1696d7b9_23 : Rule :=
  ⟨"学校、幼儿园周边直线延伸二百米范围内", "本分句依上下文确定的适用主体", "", "设置营业性娱乐场所、酒吧、文身服务场所、成人用品商店、互联网上网服务营业场所等不适宜未成年人活动的场所", .ban⟩
theorem rule_211c1696d7b9_23 (e : Evidence) :
    review check_211c1696d7b9_23 e = outcome check_211c1696d7b9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_211c1696d7b9_23.context = .yes ∧ e.party check_211c1696d7b9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211c1696d7b9_23.action = .yes ∧ qualification check_211c1696d7b9_23 e = .yes :=
  review_iff check_211c1696d7b9_23 e
example : tests check_211c1696d7b9_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十四条（节选）　旅馆、宾馆、酒店、民宿等住宿经营者接待未成年人入住时，应当询问并如实记录未成年人的父母或者其他监护人的联系方式、同住人员身份关系等情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_211c1696d7b9_24 : Rule :=
  ⟨"旅馆、宾馆、酒店、民宿等住宿经营者接待未成年人入住时，", "本分句依上下文确定的适用主体", "", "询问并如实记录未成年人的父母或者其他监护人的联系方式、同住人员身份关系等情况", .duty⟩
theorem rule_211c1696d7b9_24 (e : Evidence) :
    review check_211c1696d7b9_24 e = outcome check_211c1696d7b9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_211c1696d7b9_24.context = .yes ∧ e.party check_211c1696d7b9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211c1696d7b9_24.action = .yes ∧ qualification check_211c1696d7b9_24 e = .yes :=
  review_iff check_211c1696d7b9_24 e
example : tests check_211c1696d7b9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第十四条（节选）　机动车排放检验机构及其负责人应当对检验数据的真实性、准确性和完整性负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_020c32d3a2f5_14 : Rule :=
  ⟨"机动车排放检验机构及其负责人", "机动车排放检验机构及其负责人", "", "对检验数据的真实性、准确性和完整性负责", .duty⟩
theorem rule_020c32d3a2f5_14 (e : Evidence) :
    review check_020c32d3a2f5_14 e = outcome check_020c32d3a2f5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_020c32d3a2f5_14.context = .yes ∧ e.party check_020c32d3a2f5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_020c32d3a2f5_14.action = .yes ∧ qualification check_020c32d3a2f5_14 e = .yes :=
  review_iff check_020c32d3a2f5_14 e
example : tests check_020c32d3a2f5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十九条（节选）　市、县、自治县人民政府应当因地制宜，鼓励和支持本行政区域特有南药种子的生产经营活动，开展南药种子研发、培育，促进南药产业发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b74b4ce88ee8_29 : Rule :=
  ⟨"市、县、自治县人民政府", "市、县、自治县人民政府", "", "因地制宜，鼓励和支持本行政区域特有南药种子的生产经营活动，开展南药种子研发、培育，促进南药产业发展", .duty⟩
theorem rule_b74b4ce88ee8_29 (e : Evidence) :
    review check_b74b4ce88ee8_29 e = outcome check_b74b4ce88ee8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b74b4ce88ee8_29.context = .yes ∧ e.party check_b74b4ce88ee8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b74b4ce88ee8_29.action = .yes ∧ qualification check_b74b4ce88ee8_29 e = .yes :=
  review_iff check_b74b4ce88ee8_29 e
example : tests check_b74b4ce88ee8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十六条（节选）　单位和个人利用档案馆未开放的档案或者其他单位保存的档案，应当经档案馆或者有关单位同意，并遵守保密规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68bc4ca3ed03_16 : Rule :=
  ⟨"单位和个人利用档案馆未开放的档案或者其他单位保存的档案，", "本分句依上下文确定的适用主体", "", "经档案馆或者有关单位同意，并遵守保密规定", .duty⟩
theorem rule_68bc4ca3ed03_16 (e : Evidence) :
    review check_68bc4ca3ed03_16 e = outcome check_68bc4ca3ed03_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_68bc4ca3ed03_16.context = .yes ∧ e.party check_68bc4ca3ed03_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68bc4ca3ed03_16.action = .yes ∧ qualification check_68bc4ca3ed03_16 e = .yes :=
  review_iff check_68bc4ca3ed03_16 e
example : tests check_68bc4ca3ed03_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第六条（节选）　森林防火指挥机构应当建立火灾现场专职指挥制度，推进森林火灾扑救的专业化、规范化、科学化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9152350f818_6 : Rule :=
  ⟨"森林防火指挥机构", "森林防火指挥机构", "", "建立火灾现场专职指挥制度，推进森林火灾扑救的专业化、规范化、科学化", .duty⟩
theorem rule_e9152350f818_6 (e : Evidence) :
    review check_e9152350f818_6 e = outcome check_e9152350f818_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_6.context = .yes ∧ e.party check_e9152350f818_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_6.action = .yes ∧ qualification check_e9152350f818_6 e = .yes :=
  review_iff check_e9152350f818_6 e
example : tests check_e9152350f818_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十四条（节选）　市、县、自治县人民政府应当根据森林防火规划，加强森林防火基础设施建设，设置瞭望台（塔）、火险监测站；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9152350f818_24 : Rule :=
  ⟨"市、县、自治县人民政府", "市、县、自治县人民政府", "", "根据森林防火规划，加强森林防火基础设施建设，设置瞭望台（塔）、火险监测站", .duty⟩
theorem rule_e9152350f818_24 (e : Evidence) :
    review check_e9152350f818_24 e = outcome check_e9152350f818_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_24.context = .yes ∧ e.party check_e9152350f818_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_24.action = .yes ∧ qualification check_e9152350f818_24 e = .yes :=
  review_iff check_e9152350f818_24 e
example : tests check_e9152350f818_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十七条（节选）　在森林火灾现场，可以根据需要组成扑火前线指挥部。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9152350f818_47 : Rule :=
  ⟨"在森林火灾现场，", "本分句依上下文确定的适用主体", "", "根据需要组成扑火前线指挥部", .choice⟩
theorem rule_e9152350f818_47 (e : Evidence) :
    review check_e9152350f818_47 e = outcome check_e9152350f818_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_47.context = .yes ∧ e.party check_e9152350f818_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_47.action = .yes ∧ qualification check_e9152350f818_47 e = .yes :=
  review_iff check_e9152350f818_47 e
example : tests check_e9152350f818_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第五十四条（节选）　误工补贴和生活补助以及扑救森林火灾所发生的其他费用，可以由火灾发生地的市、县、自治县人民政府先行支付。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9152350f818_54 : Rule :=
  ⟨"误工补贴和生活补助以及扑救森林火灾所发生的其他费用，", "本分句依上下文确定的适用主体", "", "由火灾发生地的市、县、自治县人民政府先行支付", .choice⟩
theorem rule_e9152350f818_54 (e : Evidence) :
    review check_e9152350f818_54 e = outcome check_e9152350f818_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_54.context = .yes ∧ e.party check_e9152350f818_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_54.action = .yes ∧ qualification check_e9152350f818_54 e = .yes :=
  review_iff check_e9152350f818_54 e
example : tests check_e9152350f818_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十一条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dff7c4621df_21 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_8dff7c4621df_21 (e : Evidence) :
    review check_8dff7c4621df_21 e = outcome check_8dff7c4621df_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dff7c4621df_21.context = .yes ∧ e.party check_8dff7c4621df_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dff7c4621df_21.action = .yes ∧ qualification check_8dff7c4621df_21 e = .yes :=
  review_iff check_8dff7c4621df_21 e
example : tests check_8dff7c4621df_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十七条（节选）　向水体排放含热废水，应当采取措施，保证水体的水温符合水环境质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92329498e39f_17 : Rule :=
  ⟨"向水体排放含热废水，", "本分句依上下文确定的适用主体", "", "采取措施，保证水体的水温符合水环境质量标准", .duty⟩
theorem rule_92329498e39f_17 (e : Evidence) :
    review check_92329498e39f_17 e = outcome check_92329498e39f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_17.context = .yes ∧ e.party check_92329498e39f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_17.action = .yes ∧ qualification check_92329498e39f_17 e = .yes :=
  review_iff check_92329498e39f_17 e
example : tests check_92329498e39f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二十八条（节选）　运输、存贮农药和处置过期失效农药，应当加强管理，防止造成水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92329498e39f_28 : Rule :=
  ⟨"运输、存贮农药和处置过期失效农药，", "本分句依上下文确定的适用主体", "", "加强管理，防止造成水污染", .duty⟩
theorem rule_92329498e39f_28 (e : Evidence) :
    review check_92329498e39f_28 e = outcome check_92329498e39f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_28.context = .yes ∧ e.party check_92329498e39f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_28.action = .yes ∧ qualification check_92329498e39f_28 e = .yes :=
  review_iff check_92329498e39f_28 e
example : tests check_92329498e39f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十一条（节选）　水产养殖排水应当符合国家和本省水污染物排放标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92329498e39f_31 : Rule :=
  ⟨"水产养殖排水", "本分句依上下文确定的适用主体", "", "符合国家和本省水污染物排放标准", .duty⟩
theorem rule_92329498e39f_31 (e : Evidence) :
    review check_92329498e39f_31 e = outcome check_92329498e39f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_31.context = .yes ∧ e.party check_92329498e39f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_31.action = .yes ∧ qualification check_92329498e39f_31 e = .yes :=
  review_iff check_92329498e39f_31 e
example : tests check_92329498e39f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第九条（节选）　出海船舶除依照规定向主管部门领取有关证件外，应当向船籍港或者船舶所在地公安边防机关申请办理船舶户籍注册，领取《出海船舶户口簿》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_9 : Rule :=
  ⟨"出海船舶除依照规定向主管部门领取有关证件外，", "本分句依上下文确定的适用主体", "", "向船籍港或者船舶所在地公安边防机关申请办理船舶户籍注册，领取《出海船舶户口簿》", .duty⟩
theorem rule_6ac0902661c9_9 (e : Evidence) :
    review check_6ac0902661c9_9 e = outcome check_6ac0902661c9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_9.context = .yes ∧ e.party check_6ac0902661c9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_9.action = .yes ∧ qualification check_6ac0902661c9_9 e = .yes :=
  review_iff check_6ac0902661c9_9 e
example : tests check_6ac0902661c9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第十三条（节选）　三沙市公安边防机关可以接受原发证公安边防机关的委托，对在三沙市所属岛礁及其海域生产作业的出海船舶和人员，就近办理出海边防证件的变更、注销等手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_13 : Rule :=
  ⟨"三沙市公安边防机关", "三沙市公安边防机关", "", "接受原发证公安边防机关的委托，对在三沙市所属岛礁及其海域生产作业的出海船舶和人员，就近办理出海边防证件的变更、注销等手续", .choice⟩
theorem rule_6ac0902661c9_13 (e : Evidence) :
    review check_6ac0902661c9_13 e = outcome check_6ac0902661c9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_13.context = .yes ∧ e.party check_6ac0902661c9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_13.action = .yes ∧ qualification check_6ac0902661c9_13 e = .yes :=
  review_iff check_6ac0902661c9_13 e
example : tests check_6ac0902661c9_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第十九条（节选）　具备条件的，应当建立治安保卫组织或者确定治安保卫人员，协助维护边防治安。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_19 : Rule :=
  ⟨"具备条件的，", "本分句依上下文确定的适用主体", "", "建立治安保卫组织或者确定治安保卫人员，协助维护边防治安", .duty⟩
theorem rule_6ac0902661c9_19 (e : Evidence) :
    review check_6ac0902661c9_19 e = outcome check_6ac0902661c9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_19.context = .yes ∧ e.party check_6ac0902661c9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_19.action = .yes ∧ qualification check_6ac0902661c9_19 e = .yes :=
  review_iff check_6ac0902661c9_19 e
example : tests check_6ac0902661c9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十一条（节选）　沿海船舶集中停泊的地方，可以设立群众性的船舶管理组织，负责船舶的看管和检查工作，协助公安边防机关维护港口、船舶边防治安秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_21 : Rule :=
  ⟨"沿海船舶集中停泊的地方，", "本分句依上下文确定的适用主体", "", "设立群众性的船舶管理组织，负责船舶的看管和检查工作，协助公安边防机关维护港口、船舶边防治安秩序", .choice⟩
theorem rule_6ac0902661c9_21 (e : Evidence) :
    review check_6ac0902661c9_21 e = outcome check_6ac0902661c9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_21.context = .yes ∧ e.party check_6ac0902661c9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_21.action = .yes ∧ qualification check_6ac0902661c9_21 e = .yes :=
  review_iff check_6ac0902661c9_21 e
example : tests check_6ac0902661c9_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十三条（节选）　邮轮、游艇出航前，游艇俱乐部或者邮轮、游艇所有人应当通过公安边防机关信息系统，以网络、传真等方式，将操作人员和乘员的名单及应急联系方式向当地公安边防机关报备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_23 : Rule :=
  ⟨"邮轮、游艇出航前", "游艇俱乐部或者邮轮、游艇所有人", "", "通过公安边防机关信息系统，以网络、传真等方式，将操作人员和乘员的名单及应急联系方式向当地公安边防机关报备", .duty⟩
theorem rule_6ac0902661c9_23 (e : Evidence) :
    review check_6ac0902661c9_23 e = outcome check_6ac0902661c9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_23.context = .yes ∧ e.party check_6ac0902661c9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_23.action = .yes ∧ qualification check_6ac0902661c9_23 e = .yes :=
  review_iff check_6ac0902661c9_23 e
example : tests check_6ac0902661c9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十七条（节选）　在本省管辖海域捡拾船舶、渔具、养殖物资等物品的，应当及时返还权利人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_27 : Rule :=
  ⟨"在本省管辖海域捡拾船舶、渔具、养殖物资等物品的，", "本分句依上下文确定的适用主体", "及时", "返还权利人", .duty⟩
theorem rule_6ac0902661c9_27 (e : Evidence) :
    review check_6ac0902661c9_27 e = outcome check_6ac0902661c9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_27.context = .yes ∧ e.party check_6ac0902661c9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_27.action = .yes ∧ qualification check_6ac0902661c9_27 e = .yes :=
  review_iff check_6ac0902661c9_27 e
example : tests check_6ac0902661c9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三十五条（节选）　公安边防机关工作人员在执行公务时，应当着制式服装，出示工作证件，文明执勤。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_35 : Rule :=
  ⟨"公安边防机关工作人员在执行公务时，", "本分句依上下文确定的适用主体", "", "着制式服装，出示工作证件，文明执勤", .duty⟩
theorem rule_6ac0902661c9_35 (e : Evidence) :
    review check_6ac0902661c9_35 e = outcome check_6ac0902661c9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_35.context = .yes ∧ e.party check_6ac0902661c9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_35.action = .yes ∧ qualification check_6ac0902661c9_35 e = .yes :=
  review_iff check_6ac0902661c9_35 e
example : tests check_6ac0902661c9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第四十八条（节选）　公安边防机关办理边防治安案件，为制止违法行为、防止证据损毁、避免危害发生、控制危险扩大等情形，经县级以上公安边防机关负责人批准，可以暂扣涉案船舶或者附属通航设备。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac0902661c9_48 : Rule :=
  ⟨"公安边防机关办理边防治安案件，为制止违法行为、防止证据损毁、避免危害发生、控制危险扩大等情形，经县级以上公安边防机关负责人批准，", "本分句依上下文确定的适用主体", "", "暂扣涉案船舶或者附属通航设备", .choice⟩
theorem rule_6ac0902661c9_48 (e : Evidence) :
    review check_6ac0902661c9_48 e = outcome check_6ac0902661c9_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac0902661c9_48.context = .yes ∧ e.party check_6ac0902661c9_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac0902661c9_48.action = .yes ∧ qualification check_6ac0902661c9_48 e = .yes :=
  review_iff check_6ac0902661c9_48 e
example : tests check_6ac0902661c9_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十四条（节选）　沿海防护林应当以营造防风混交林和防护性景观林为主，形成多树种、多层次、多效益的防护林。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e65e8c1b75f_14 : Rule :=
  ⟨"沿海防护林", "本分句依上下文确定的适用主体", "", "以营造防风混交林和防护性景观林为主，形成多树种、多层次、多效益的防护林", .duty⟩
theorem rule_8e65e8c1b75f_14 (e : Evidence) :
    review check_8e65e8c1b75f_14 e = outcome check_8e65e8c1b75f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e65e8c1b75f_14.context = .yes ∧ e.party check_8e65e8c1b75f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e65e8c1b75f_14.action = .yes ∧ qualification check_8e65e8c1b75f_14 e = .yes :=
  review_iff check_8e65e8c1b75f_14 e
example : tests check_8e65e8c1b75f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十九条（节选）　沿海市、县、自治县人民政府和乡镇人民政府应当组织做好沿海防护林火灾的预防、扑救工作，落实森林防火责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e65e8c1b75f_19 : Rule :=
  ⟨"沿海市、县、自治县人民政府和乡镇人民政府", "沿海市、县、自治县人民政府和乡镇人民政府", "", "组织做好沿海防护林火灾的预防、扑救工作，落实森林防火责任", .duty⟩
theorem rule_8e65e8c1b75f_19 (e : Evidence) :
    review check_8e65e8c1b75f_19 e = outcome check_8e65e8c1b75f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e65e8c1b75f_19.context = .yes ∧ e.party check_8e65e8c1b75f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e65e8c1b75f_19.action = .yes ∧ qualification check_8e65e8c1b75f_19 e = .yes :=
  review_iff check_8e65e8c1b75f_19 e
example : tests check_8e65e8c1b75f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十三条（节选）　在不改变沿海防护林林地性质、不破坏沿海防护林林地和林木资源的前提下，沿海防护林产权人可以发展林下种养业和林带观光游览业。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e65e8c1b75f_23 : Rule :=
  ⟨"在不改变沿海防护林林地性质、不破坏沿海防护林林地和林木资源的前提下，沿海防护林产权人", "本分句依上下文确定的适用主体", "", "发展林下种养业和林带观光游览业", .choice⟩
theorem rule_8e65e8c1b75f_23 (e : Evidence) :
    review check_8e65e8c1b75f_23 e = outcome check_8e65e8c1b75f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e65e8c1b75f_23.context = .yes ∧ e.party check_8e65e8c1b75f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e65e8c1b75f_23.action = .yes ∧ qualification check_8e65e8c1b75f_23 e = .yes :=
  review_iff check_8e65e8c1b75f_23 e
example : tests check_8e65e8c1b75f_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第六条（节选）　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师为其提供法律援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b01b1ab2899_6 : Rule :=
  ⟨"强制医疗案件的被申请人或者被告人没有委托诉讼代理人的", "人民法院", "", "通知法律援助机构指派律师为其提供法律援助", .duty⟩
theorem rule_0b01b1ab2899_6 (e : Evidence) :
    review check_0b01b1ab2899_6 e = outcome check_0b01b1ab2899_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b01b1ab2899_6.context = .yes ∧ e.party check_0b01b1ab2899_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b01b1ab2899_6.action = .yes ∧ qualification check_0b01b1ab2899_6 e = .yes :=
  review_iff check_0b01b1ab2899_6 e
example : tests check_0b01b1ab2899_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十四条（节选）　报纸、电视台、电台等各类媒体应当开展海上突发事件预防与应急、自救与互救知识的公益宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40a5c8f5e54a_34 : Rule :=
  ⟨"报纸、电视台、电台等各类媒体", "本分句依上下文确定的适用主体", "", "开展海上突发事件预防与应急、自救与互救知识的公益宣传", .duty⟩
theorem rule_40a5c8f5e54a_34 (e : Evidence) :
    review check_40a5c8f5e54a_34 e = outcome check_40a5c8f5e54a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_40a5c8f5e54a_34.context = .yes ∧ e.party check_40a5c8f5e54a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40a5c8f5e54a_34.action = .yes ∧ qualification check_40a5c8f5e54a_34 e = .yes :=
  review_iff check_40a5c8f5e54a_34 e
example : tests check_40a5c8f5e54a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十五条（节选）　发生海洋环境污染事故时，责任人应当采取有效措施，减轻或者消除危害，及时通知可能受到危害的单位和个人，就近向沿海市、县、自治县环保、海洋、海事、渔业等行使海洋环境监督管理权的任一部门报告，并配合有关部门调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf28889c0d39_15 : Rule :=
  ⟨"发生海洋环境污染事故时", "责任人", "", "采取有效措施，减轻或者消除危害，及时通知可能受到危害的单位和个人，就近向沿海市、县、自治县环保、海洋、海事、渔业等行使海洋环境监督管理权的任一部门报告，并配合有关部门调查处理", .duty⟩
theorem rule_cf28889c0d39_15 (e : Evidence) :
    review check_cf28889c0d39_15 e = outcome check_cf28889c0d39_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf28889c0d39_15.context = .yes ∧ e.party check_cf28889c0d39_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf28889c0d39_15.action = .yes ∧ qualification check_cf28889c0d39_15 e = .yes :=
  review_iff check_cf28889c0d39_15 e
example : tests check_cf28889c0d39_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十条（节选）　省及沿海市、县、自治县人民政府应当组织建设海岸防护堤、沿海防护林等海岸防护设施，防止海浪、风暴潮对海岸的侵蚀，并对海岸侵蚀和海水入侵地带进行综合治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf28889c0d39_20 : Rule :=
  ⟨"省及沿海市、县、自治县人民政府", "省及沿海市、县、自治县人民政府", "", "组织建设海岸防护堤、沿海防护林等海岸防护设施，防止海浪、风暴潮对海岸的侵蚀，并对海岸侵蚀和海水入侵地带进行综合治理", .duty⟩
theorem rule_cf28889c0d39_20 (e : Evidence) :
    review check_cf28889c0d39_20 e = outcome check_cf28889c0d39_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf28889c0d39_20.context = .yes ∧ e.party check_cf28889c0d39_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf28889c0d39_20.action = .yes ∧ qualification check_cf28889c0d39_20 e = .yes :=
  review_iff check_cf28889c0d39_20 e
example : tests check_cf28889c0d39_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十三条（节选）　行政检查过程中，确有必要由企业法定代表人、主要负责人陪同的，应当书面记载需要陪同的理由并经行政检查主体主要负责人批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea681ae97780_23 : Rule :=
  ⟨"行政检查过程中，确有必要由企业法定代表人、主要负责人陪同的，", "本分句依上下文确定的适用主体", "", "书面记载需要陪同的理由并经行政检查主体主要负责人批准", .duty⟩
theorem rule_ea681ae97780_23 (e : Evidence) :
    review check_ea681ae97780_23 e = outcome check_ea681ae97780_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea681ae97780_23.context = .yes ∧ e.party check_ea681ae97780_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea681ae97780_23.action = .yes ∧ qualification check_ea681ae97780_23 e = .yes :=
  review_iff check_ea681ae97780_23 e
example : tests check_ea681ae97780_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第八条（节选）　管道燃气覆盖范围内的新建住宅小区应当配套建设管道燃气设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f668803a248_8 : Rule :=
  ⟨"管道燃气覆盖范围内的新建住宅小区", "本分句依上下文确定的适用主体", "", "配套建设管道燃气设施", .duty⟩
theorem rule_1f668803a248_8 (e : Evidence) :
    review check_1f668803a248_8 e = outcome check_1f668803a248_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f668803a248_8.context = .yes ∧ e.party check_1f668803a248_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f668803a248_8.action = .yes ∧ qualification check_1f668803a248_8 e = .yes :=
  review_iff check_1f668803a248_8 e
example : tests check_1f668803a248_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十条（节选）　广播、电视、报刊、网站等媒体应当积极开展卫生知识宣传和健康教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e8dbf9f5a46_10 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体", "本分句依上下文确定的适用主体", "", "积极开展卫生知识宣传和健康教育", .duty⟩
theorem rule_1e8dbf9f5a46_10 (e : Evidence) :
    review check_1e8dbf9f5a46_10 e = outcome check_1e8dbf9f5a46_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_10.context = .yes ∧ e.party check_1e8dbf9f5a46_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_10.action = .yes ∧ qualification check_1e8dbf9f5a46_10 e = .yes :=
  review_iff check_1e8dbf9f5a46_10 e
example : tests check_1e8dbf9f5a46_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十七条（节选）　携带犬、猫等动物外出的，应当由成年人用束犬链（绳）等牵领或者装入笼内，主动避让行人，及时清理动物粪便等排泄物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e8dbf9f5a46_17 : Rule :=
  ⟨"携带犬、猫等动物外出的，", "本分句依上下文确定的适用主体", "", "由成年人用束犬链（绳）等牵领或者装入笼内，主动避让行人，及时清理动物粪便等排泄物", .duty⟩
theorem rule_1e8dbf9f5a46_17 (e : Evidence) :
    review check_1e8dbf9f5a46_17 e = outcome check_1e8dbf9f5a46_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_17.context = .yes ∧ e.party check_1e8dbf9f5a46_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_17.action = .yes ∧ qualification check_1e8dbf9f5a46_17 e = .yes :=
  review_iff check_1e8dbf9f5a46_17 e
example : tests check_1e8dbf9f5a46_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十三条（节选）　各级人民政府应当组织全社会采取以环境治理为主，化学防制为辅的病媒生物综合预防控制措施，消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物，消除病媒生物孳生条件；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e8dbf9f5a46_23 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织全社会采取以环境治理为主，化学防制为辅的病媒生物综合预防控制措施，消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物，消除病媒生物孳生条件", .duty⟩
theorem rule_1e8dbf9f5a46_23 (e : Evidence) :
    review check_1e8dbf9f5a46_23 e = outcome check_1e8dbf9f5a46_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_23.context = .yes ∧ e.party check_1e8dbf9f5a46_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_23.action = .yes ∧ qualification check_1e8dbf9f5a46_23 e = .yes :=
  review_iff check_1e8dbf9f5a46_23 e
example : tests check_1e8dbf9f5a46_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十五条（节选）　医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理厂等易孳生病媒生物场所，应当建立健全病媒生物预防控制制度，设置病媒生物控制设施，落实专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e8dbf9f5a46_25 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理厂等易孳生病媒生物场所，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物控制设施，落实专人负责病媒生物预防控制工作", .duty⟩
theorem rule_1e8dbf9f5a46_25 (e : Evidence) :
    review check_1e8dbf9f5a46_25 e = outcome check_1e8dbf9f5a46_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_25.context = .yes ∧ e.party check_1e8dbf9f5a46_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_25.action = .yes ∧ qualification check_1e8dbf9f5a46_25 e = .yes :=
  review_iff check_1e8dbf9f5a46_25 e
example : tests check_1e8dbf9f5a46_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十六条（节选）　从事防制病媒生物有偿服务的单位，应当予以备案和使用安全有效的药械，保证服务质量；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e8dbf9f5a46_26 : Rule :=
  ⟨"从事防制病媒生物有偿服务的单位，", "本分句依上下文确定的适用主体", "", "予以备案和使用安全有效的药械，保证服务质量", .duty⟩
theorem rule_1e8dbf9f5a46_26 (e : Evidence) :
    review check_1e8dbf9f5a46_26 e = outcome check_1e8dbf9f5a46_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e8dbf9f5a46_26.context = .yes ∧ e.party check_1e8dbf9f5a46_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e8dbf9f5a46_26.action = .yes ∧ qualification check_1e8dbf9f5a46_26 e = .yes :=
  review_iff check_1e8dbf9f5a46_26 e
example : tests check_1e8dbf9f5a46_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第九条（节选）　因科学研究需要采挖珊瑚礁的，应当严格控制，并经省人民政府海洋主管部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6b24cae87af_9 : Rule :=
  ⟨"因科学研究需要采挖珊瑚礁的，", "本分句依上下文确定的适用主体", "", "严格控制，并经省人民政府海洋主管部门批准", .duty⟩
theorem rule_d6b24cae87af_9 (e : Evidence) :
    review check_d6b24cae87af_9 e = outcome check_d6b24cae87af_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6b24cae87af_9.context = .yes ∧ e.party check_d6b24cae87af_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6b24cae87af_9.action = .yes ∧ qualification check_d6b24cae87af_9 e = .yes :=
  review_iff check_d6b24cae87af_9 e
example : tests check_d6b24cae87af_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第二十二条（节选）　在通信光（电）缆保护区从事海上作业的单位和个人应当了解作业海区海底通信光（电）缆的铺设情况，并采取有效的防护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9cae984094d0_22 : Rule :=
  ⟨"在通信光（电）缆保护区从事海上作业的单位和个人", "在通信光（电）缆保护区从事海上作业的单位和个人", "", "了解作业海区海底通信光（电）缆的铺设情况，并采取有效的防护措施", .duty⟩
theorem rule_9cae984094d0_22 (e : Evidence) :
    review check_9cae984094d0_22 e = outcome check_9cae984094d0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9cae984094d0_22.context = .yes ∧ e.party check_9cae984094d0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9cae984094d0_22.action = .yes ∧ qualification check_9cae984094d0_22 e = .yes :=
  review_iff check_9cae984094d0_22 e
example : tests check_9cae984094d0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十三条（节选）　在本省管辖的陆域和海域内勘查矿产资源，应当经省人民政府自然资源主管部门审批登记，颁发勘查许可证，取得探矿权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06c0be1e6aae_13 : Rule :=
  ⟨"在本省管辖的陆域和海域内勘查矿产资源，", "本分句依上下文确定的适用主体", "", "经省人民政府自然资源主管部门审批登记，颁发勘查许可证，取得探矿权", .duty⟩
theorem rule_06c0be1e6aae_13 (e : Evidence) :
    review check_06c0be1e6aae_13 e = outcome check_06c0be1e6aae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_06c0be1e6aae_13.context = .yes ∧ e.party check_06c0be1e6aae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06c0be1e6aae_13.action = .yes ∧ qualification check_06c0be1e6aae_13 e = .yes :=
  review_iff check_06c0be1e6aae_13 e
example : tests check_06c0be1e6aae_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三十一条（节选）　在本省管辖的陆域和海域内开采矿产资源，应当经自然资源主管部门审批登记、颁发采矿许可证，取得采矿权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06c0be1e6aae_31 : Rule :=
  ⟨"在本省管辖的陆域和海域内开采矿产资源，", "本分句依上下文确定的适用主体", "", "经自然资源主管部门审批登记、颁发采矿许可证，取得采矿权", .duty⟩
theorem rule_06c0be1e6aae_31 (e : Evidence) :
    review check_06c0be1e6aae_31 e = outcome check_06c0be1e6aae_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_06c0be1e6aae_31.context = .yes ∧ e.party check_06c0be1e6aae_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06c0be1e6aae_31.action = .yes ∧ qualification check_06c0be1e6aae_31 e = .yes :=
  review_iff check_06c0be1e6aae_31 e
example : tests check_06c0be1e6aae_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三条（节选）　社会治安综合治理必须坚持打击和防范并举，治标和治本兼顾，重在治本的方针，遵循依法治理、谁主管谁负责、专门机关工作与群众路线相结合和属地管理原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87004d71769d_3 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "坚持打击和防范并举，治标和治本兼顾，重在治本的方针，遵循依法治理、谁主管谁负责、专门机关工作与群众路线相结合和属地管理原则", .duty⟩
theorem rule_87004d71769d_3 (e : Evidence) :
    review check_87004d71769d_3 e = outcome check_87004d71769d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_3.context = .yes ∧ e.party check_87004d71769d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_3.action = .yes ∧ qualification check_87004d71769d_3 e = .yes :=
  review_iff check_87004d71769d_3 e
example : tests check_87004d71769d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十条（节选）　县级以上人民代表大会常务委员会对社会治安综合治理工作应当经常进行检查、监督，听取同级人民政府、人民法院、人民检察院有关社会治安综合治理工作的汇报，组织代表、委员督促检查社会治安综合治理工作的开展和落实情况，提出意见、建议，促进社会治安综合治理工作深入开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87004d71769d_10 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对社会治安综合治理工作", "县级以上人民代表大会常务委员会对社会治安综合治理工作", "", "经常进行检查、监督，听取同级人民政府、人民法院、人民检察院有关社会治安综合治理工作的汇报，组织代表、委员督促检查社会治安综合治理工作的开展和落实情况，提出意见、建议，促进社会治安综合治理工作深入开展", .duty⟩
theorem rule_87004d71769d_10 (e : Evidence) :
    review check_87004d71769d_10 e = outcome check_87004d71769d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_10.context = .yes ∧ e.party check_87004d71769d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_10.action = .yes ∧ qualification check_87004d71769d_10 e = .yes :=
  review_iff check_87004d71769d_10 e
example : tests check_87004d71769d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十一条（节选）　在社会治安综合治理中，公安机关必须发挥骨干作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87004d71769d_11 : Rule :=
  ⟨"在社会治安综合治理中", "公安机关", "", "发挥骨干作用", .duty⟩
theorem rule_87004d71769d_11 (e : Evidence) :
    review check_87004d71769d_11 e = outcome check_87004d71769d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_11.context = .yes ∧ e.party check_87004d71769d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_11.action = .yes ∧ qualification check_87004d71769d_11 e = .yes :=
  review_iff check_87004d71769d_11 e
example : tests check_87004d71769d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十六条（节选）　社会治安群防群治组织必需的经费，除当地财政拨款外，经省人民政府审查批准，坚持自愿、受益、适度、资金定向使用的原则，可以适当集资；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87004d71769d_36 : Rule :=
  ⟨"社会治安群防群治组织必需的经费，除当地财政拨款外，经省人民政府审查批准，坚持自愿、受益、适度、资金定向使用的原则，", "本分句依上下文确定的适用主体", "", "适当集资", .choice⟩
theorem rule_87004d71769d_36 (e : Evidence) :
    review check_87004d71769d_36 e = outcome check_87004d71769d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_87004d71769d_36.context = .yes ∧ e.party check_87004d71769d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87004d71769d_36.action = .yes ∧ qualification check_87004d71769d_36 e = .yes :=
  review_iff check_87004d71769d_36 e
example : tests check_87004d71769d_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第二十五条（节选）　县级以上税务机关接到税收违法行为检举后，应当及时调查，依法处理，对检举人的情况严格保密，并按照国家有关规定对检举人给予奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4aad6caace83_25 : Rule :=
  ⟨"县级以上税务机关接到税收违法行为检举后，", "本分句依上下文确定的适用主体", "及时", "调查，依法处理，对检举人的情况严格保密，并按照国家有关规定对检举人给予奖励", .duty⟩
theorem rule_4aad6caace83_25 (e : Evidence) :
    review check_4aad6caace83_25 e = outcome check_4aad6caace83_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aad6caace83_25.context = .yes ∧ e.party check_4aad6caace83_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aad6caace83_25.action = .yes ∧ qualification check_4aad6caace83_25 e = .yes :=
  review_iff check_4aad6caace83_25 e
example : tests check_4aad6caace83_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十四条（节选）　县级以上红十字会可以设立固定的红十字卫生救护培训场所，配备必要设施，组织开展群众性卫生救护培训和防病知识的宣传普及。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71b23470f524_14 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "设立固定的红十字卫生救护培训场所，配备必要设施，组织开展群众性卫生救护培训和防病知识的宣传普及", .choice⟩
theorem rule_71b23470f524_14 (e : Evidence) :
    review check_71b23470f524_14 e = outcome check_71b23470f524_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_71b23470f524_14.context = .yes ∧ e.party check_71b23470f524_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71b23470f524_14.action = .yes ∧ qualification check_71b23470f524_14 e = .yes :=
  review_iff check_71b23470f524_14 e
example : tests check_71b23470f524_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第三十条（节选）　绿色建筑应当结合当地自然环境特点，科学布局场地和景观，合理选择乡土植物，保护场地内原有的自然水域、湿地、植被等生态资源，最大程度地维护生态系统和生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f95e019e52d_30 : Rule :=
  ⟨"绿色建筑", "本分句依上下文确定的适用主体", "", "结合当地自然环境特点，科学布局场地和景观，合理选择乡土植物，保护场地内原有的自然水域、湿地、植被等生态资源，最大程度地维护生态系统和生物多样性", .duty⟩
theorem rule_6f95e019e52d_30 (e : Evidence) :
    review check_6f95e019e52d_30 e = outcome check_6f95e019e52d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f95e019e52d_30.context = .yes ∧ e.party check_6f95e019e52d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f95e019e52d_30.action = .yes ∧ qualification check_6f95e019e52d_30 e = .yes :=
  review_iff check_6f95e019e52d_30 e
example : tests check_6f95e019e52d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十九条（节选）　自然保护区所在地的公安机关，可以根据需要在自然保护区设置公安派出机构，依法查处自然保护区内的违法行为。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91fccf5c65b4_39 : Rule :=
  ⟨"自然保护区所在地的公安机关，", "本分句依上下文确定的适用主体", "", "根据需要在自然保护区设置公安派出机构，依法查处自然保护区内的违法行为", .choice⟩
theorem rule_91fccf5c65b4_39 (e : Evidence) :
    review check_91fccf5c65b4_39 e = outcome check_91fccf5c65b4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_91fccf5c65b4_39.context = .yes ∧ e.party check_91fccf5c65b4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91fccf5c65b4_39.action = .yes ∧ qualification check_91fccf5c65b4_39 e = .yes :=
  review_iff check_91fccf5c65b4_39 e
example : tests check_91fccf5c65b4_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二条（节选）　在本省通航水域和港口航行、停泊、作业的船舶，以及从事船舶有关作业活动的单位（以下统称有关作业单位）、个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ea86ae5dc84_2 : Rule :=
  ⟨"在本省通航水域和港口航行、停泊、作业的船舶，以及从事船舶有关作业活动的单位（以下统称有关作业单位）、个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_3ea86ae5dc84_2 (e : Evidence) :
    review check_3ea86ae5dc84_2 e = outcome check_3ea86ae5dc84_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea86ae5dc84_2.context = .yes ∧ e.party check_3ea86ae5dc84_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea86ae5dc84_2.action = .yes ∧ qualification check_3ea86ae5dc84_2 e = .yes :=
  review_iff check_3ea86ae5dc84_2 e
example : tests check_3ea86ae5dc84_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
