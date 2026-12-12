import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第十六条（节选）　承办单位办理代表建议、批评和意见涉及国家有关保密规定的，应当做好保密工作。
条件义务
-/
def check_d452c2f4128a_16 : Clause := .duty "承办单位办理代表建议、批评和意见涉及国家有关保密规定的" "" "做好保密工作"
theorem rule_d452c2f4128a_16 (f : Key → Fact) :
    evaluate check_d452c2f4128a_16 f = .opposed ↔ Opposed check_d452c2f4128a_16 f :=
  opposed_iff _ _
example : probes check_d452c2f4128a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十六条（节选）　材料提供者要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_7088bbed4a44_56 : Clause := .duty "材料提供者要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_7088bbed4a44_56 (f : Key → Fact) :
    evaluate check_7088bbed4a44_56 f = .opposed ↔ Opposed check_7088bbed4a44_56 f :=
  opposed_iff _ _
example : probes check_7088bbed4a44_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第二十八条（节选）　举办单位应当在会展活动现场设置投诉处理点，并在醒目位置公布商务、市场监督管理、公安等有关部门的投诉举报电话。
并列义务
-/
def check_a0e81457488b_28 : Clause := .both "举办单位" "在会展活动现场设置投诉处理点" "在醒目位置公布商务、市场监督管理、公安等有关部门的投诉举报电话"
theorem rule_a0e81457488b_28 (f : Key → Fact) :
    evaluate check_a0e81457488b_28 f = .opposed ↔ Opposed check_a0e81457488b_28 f :=
  opposed_iff _ _
example : probes check_a0e81457488b_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十七条（节选）　已经建成的，应当逐步拆除。
条件义务
-/
def check_91a3e2e534f7_17 : Clause := .duty "已经建成的" "" "逐步拆除"
theorem rule_91a3e2e534f7_17 (f : Key → Fact) :
    evaluate check_91a3e2e534f7_17 f = .opposed ↔ Opposed check_91a3e2e534f7_17 f :=
  opposed_iff _ _
example : probes check_91a3e2e534f7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十五条（节选）　已经占用公园绿地的，应当依法恢复原状。
条件义务
-/
def check_91a3e2e534f7_25 : Clause := .duty "已经占用公园绿地的" "" "依法恢复原状"
theorem rule_91a3e2e534f7_25 (f : Key → Fact) :
    evaluate check_91a3e2e534f7_25 f = .opposed ↔ Opposed check_91a3e2e534f7_25 f :=
  opposed_iff _ _
example : probes check_91a3e2e534f7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第四十二条（节选）　按规定需报其他相关部门批准后方可开展活动的，举办单位或者个人应当办理相关手续。
条件义务
-/
def check_91a3e2e534f7_42 : Clause := .duty "按规定需报其他相关部门批准后方可开展活动的" "举办单位或者个人" "办理相关手续"
theorem rule_91a3e2e534f7_42 (f : Key → Fact) :
    evaluate check_91a3e2e534f7_42 f = .opposed ↔ Opposed check_91a3e2e534f7_42 f :=
  opposed_iff _ _
example : probes check_91a3e2e534f7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十七条（节选）　决定不列入会议议程的，应当向提案人作说明。
条件义务
-/
def check_8857ef91bd5b_17 : Clause := .duty "决定不列入会议议程的" "" "向提案人作说明"
theorem rule_8857ef91bd5b_17 (f : Key → Fact) :
    evaluate check_8857ef91bd5b_17 f = .opposed ↔ Opposed check_8857ef91bd5b_17 f :=
  opposed_iff _ _
example : probes check_8857ef91bd5b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十一条（节选）　决定不列入市人大常委会会议议程的，应当向市人大常委会会议报告或者向提案人说明。
条件义务
-/
def check_8857ef91bd5b_21 : Clause := .duty "决定不列入市人大常委会会议议程的" "" "向市人大常委会会议报告或者向提案人说明"
theorem rule_8857ef91bd5b_21 (f : Key → Fact) :
    evaluate check_8857ef91bd5b_21 f = .opposed ↔ Opposed check_8857ef91bd5b_21 f :=
  opposed_iff _ _
example : probes check_8857ef91bd5b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十六条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者市人大常委会制定地方性法规。
条件义务
-/
def check_8857ef91bd5b_56 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者市人大常委会制定地方性法规"
theorem rule_8857ef91bd5b_56 (f : Key → Fact) :
    evaluate check_8857ef91bd5b_56 f = .opposed ↔ Opposed check_8857ef91bd5b_56 f :=
  opposed_iff _ _
example : probes check_8857ef91bd5b_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人大常委会说明情况。
条件义务
-/
def check_8857ef91bd5b_57 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人大常委会说明情况"
theorem rule_8857ef91bd5b_57 (f : Key → Fact) :
    evaluate check_8857ef91bd5b_57 f = .opposed ↔ Opposed check_8857ef91bd5b_57 f :=
  opposed_iff _ _
example : probes check_8857ef91bd5b_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第六条（节选）　市、区人民政府应当定期对历史文化名城的保护工作进行检查或评估，并向同级人民代表大会常务委员会报告。
并列义务
-/
def check_606fdc3be4c2_6 : Clause := .both "市、区人民政府" "定期对历史文化名城的保护工作进行检查或评估" "向同级人民代表大会常务委员会报告"
theorem rule_606fdc3be4c2_6 (f : Key → Fact) :
    evaluate check_606fdc3be4c2_6 f = .opposed ↔ Opposed check_606fdc3be4c2_6 f :=
  opposed_iff _ _
example : probes check_606fdc3be4c2_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十九条（节选）　新建、改建、扩建的建设工程影响古树名木及古树后续资源生长的，建设单位必须提出并采取避让和保护措施。
条件义务
-/
def check_d1ddec3364b8_19 : Clause := .duty "新建、改建、扩建的建设工程影响古树名木及古树后续资源生长的" "建设单位" "提出并采取避让和保护措施"
theorem rule_d1ddec3364b8_19 (f : Key → Fact) :
    evaluate check_d1ddec3364b8_19 f = .opposed ↔ Opposed check_d1ddec3364b8_19 f :=
  opposed_iff _ _
example : probes check_d1ddec3364b8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第二十四条（节选）　古树名木及古树后续资源死亡未经市古树名木行政主管部门核实注销的，不得擅自处理。
条件禁止
-/
def check_d1ddec3364b8_24 : Clause := .ban "古树名木及古树后续资源死亡未经市古树名木行政主管部门核实注销的" "" "擅自处理"
theorem rule_d1ddec3364b8_24 (f : Key → Fact) :
    evaluate check_d1ddec3364b8_24 f = .opposed ↔ Opposed check_d1ddec3364b8_24 f :=
  opposed_iff _ _
example : probes check_d1ddec3364b8_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第十六条（节选）　在噪声敏感建筑物集中区域从事经营活动的，不得进行超过噪声排放标准排放社会生活噪声的机械切割、加工等生产活动。
条件禁止
-/
def check_c6b1965e2153_16 : Clause := .ban "在噪声敏感建筑物集中区域从事经营活动的" "" "进行超过噪声排放标准排放社会生活噪声的机械切割、加工等生产活动"
theorem rule_c6b1965e2153_16 (f : Key → Fact) :
    evaluate check_c6b1965e2153_16 f = .opposed ↔ Opposed check_c6b1965e2153_16 f :=
  opposed_iff _ _
example : probes check_c6b1965e2153_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十二条（节选）　修改控制性详细规划涉及总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_bfbbf9ab7d58_62 : Clause := .duty "修改控制性详细规划涉及总体规划强制性内容的" "" "先修改总体规划"
theorem rule_bfbbf9ab7d58_62 (f : Key → Fact) :
    evaluate check_bfbbf9ab7d58_62 f = .opposed ↔ Opposed check_bfbbf9ab7d58_62 f :=
  opposed_iff _ _
example : probes check_bfbbf9ab7d58_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十四条（节选）　因修改给利害关系人合法权益造成损失的，应当依法予以补偿。
条件义务
-/
def check_bfbbf9ab7d58_64 : Clause := .duty "因修改给利害关系人合法权益造成损失的" "" "依法予以补偿"
theorem rule_bfbbf9ab7d58_64 (f : Key → Fact) :
    evaluate check_bfbbf9ab7d58_64 f = .opposed ↔ Opposed check_bfbbf9ab7d58_64 f :=
  opposed_iff _ _
example : probes check_bfbbf9ab7d58_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十七条（节选）　因撤销行政许可给当事人合法权益造成损失的，违法做出行政许可的机关应当依法给予赔偿。
条件义务
-/
def check_bfbbf9ab7d58_67 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "违法做出行政许可的机关" "依法给予赔偿"
theorem rule_bfbbf9ab7d58_67 (f : Key → Fact) :
    evaluate check_bfbbf9ab7d58_67 f = .opposed ↔ Opposed check_bfbbf9ab7d58_67 f :=
  opposed_iff _ _
example : probes check_bfbbf9ab7d58_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第十一条（节选）　其用地符合《划拨用地目录》的，市土地等行政主管部门应当按照规划标准以划拨方式供地。
条件义务
-/
def check_11d0d8697cc2_11 : Clause := .duty "其用地符合《划拨用地目录》的" "市土地等行政主管部门" "按照规划标准以划拨方式供地"
theorem rule_11d0d8697cc2_11 (f : Key → Fact) :
    evaluate check_11d0d8697cc2_11 f = .opposed ↔ Opposed check_11d0d8697cc2_11 f :=
  opposed_iff _ _
example : probes check_11d0d8697cc2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第二十条（节选）　违反规定的，综合行政执法部门或者其他有关部门应当按照国务院《城市道路管理条例》《海南省城乡容貌和环境卫生管理条例》等相关规定予以处罚。
条件义务
-/
def check_383742da7f32_20 : Clause := .duty "违反规定的" "综合行政执法部门或者其他有关部门" "按照国务院《城市道路管理条例》《海南省城乡容貌和环境卫生管理条例》等相关规定予以处罚"
theorem rule_383742da7f32_20 (f : Key → Fact) :
    evaluate check_383742da7f32_20 f = .opposed ↔ Opposed check_383742da7f32_20 f :=
  opposed_iff _ _
example : probes check_383742da7f32_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第二十二条（节选）　利用公共资源设置大型户外广告设施的，应当依法采取招标、拍卖等公平竞争的方式。
条件义务
-/
def check_383742da7f32_22 : Clause := .duty "利用公共资源设置大型户外广告设施的" "" "依法采取招标、拍卖等公平竞争的方式"
theorem rule_383742da7f32_22 (f : Key → Fact) :
    evaluate check_383742da7f32_22 f = .opposed ↔ Opposed check_383742da7f32_22 f :=
  opposed_iff _ _
example : probes check_383742da7f32_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第二十四条（节选）　属于易燃易爆物品、危险化学品等危险物品的，应当及时移送有关行政管理部门处理。
条件义务
-/
def check_d98fb19957b8_24 : Clause := .duty "属于易燃易爆物品、危险化学品等危险物品的" "" "及时移送有关行政管理部门处理"
theorem rule_d98fb19957b8_24 (f : Key → Fact) :
    evaluate check_d98fb19957b8_24 f = .opposed ↔ Opposed check_d98fb19957b8_24 f :=
  opposed_iff _ _
example : probes check_d98fb19957b8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第四十二条（节选）　综合执法部门及其工作人员违法行使职权对公民、法人或者其他组织的合法权益造成损害的，应当依法承担赔偿责任。
条件义务
-/
def check_d98fb19957b8_42 : Clause := .duty "综合执法部门及其工作人员违法行使职权对公民、法人或者其他组织的合法权益造成损害的" "" "依法承担赔偿责任"
theorem rule_d98fb19957b8_42 (f : Key → Fact) :
    evaluate check_d98fb19957b8_42 f = .opposed ↔ Opposed check_d98fb19957b8_42 f :=
  opposed_iff _ _
example : probes check_d98fb19957b8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第十四条（节选）　依法调整城市绿线导致一级、二级保护绿地面积减少的，市规划、土地行政主管部门应当在调整绿线前落实新的同等面积的绿化用地。
条件义务
-/
def check_478a8727bc8a_14 : Clause := .duty "依法调整城市绿线导致一级、二级保护绿地面积减少的" "市规划、土地行政主管部门" "在调整绿线前落实新的同等面积的绿化用地"
theorem rule_478a8727bc8a_14 (f : Key → Fact) :
    evaluate check_478a8727bc8a_14 f = .opposed ↔ Opposed check_478a8727bc8a_14 f :=
  opposed_iff _ _
example : probes check_478a8727bc8a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第九条（节选）　政府投资建设市政设施的，应当根据市政设施建设规划和年度建设计划统筹安排实施。
条件义务
-/
def check_49e1a0e23cd7_9 : Clause := .duty "政府投资建设市政设施的" "" "根据市政设施建设规划和年度建设计划统筹安排实施"
theorem rule_49e1a0e23cd7_9 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_9 f = .opposed ↔ Opposed check_49e1a0e23cd7_9 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十七条（节选）　新建的市政设施与铁路干线相交的，应当根据需要在城市规划中预留立体交通设施的建设位置。
条件义务
-/
def check_49e1a0e23cd7_17 : Clause := .duty "新建的市政设施与铁路干线相交的" "" "根据需要在城市规划中预留立体交通设施的建设位置"
theorem rule_49e1a0e23cd7_17 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_17 f = .opposed ↔ Opposed check_49e1a0e23cd7_17 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_49e1a0e23cd7_20 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_49e1a0e23cd7_20 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_20 f = .opposed ↔ Opposed check_49e1a0e23cd7_20 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十一条（节选）　对市政设施的接管单位存在争议的，市城市管理部门应当及时协调确定。
条件义务
-/
def check_49e1a0e23cd7_21 : Clause := .duty "对市政设施的接管单位存在争议的" "市城市管理部门" "及时协调确定"
theorem rule_49e1a0e23cd7_21 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_21 f = .opposed ↔ Opposed check_49e1a0e23cd7_21 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十六条（节选）　城市道路设施存在交通安全和人身安全隐患的，应当立即修复。
条件义务
-/
def check_49e1a0e23cd7_26 : Clause := .duty "城市道路设施存在交通安全和人身安全隐患的" "" "立即修复"
theorem rule_49e1a0e23cd7_26 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_26 f = .opposed ↔ Opposed check_49e1a0e23cd7_26 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十七条（节选）　管线及窨井盖等附属设施破损、移位或者丢失的，产权单位和城市道路养护维修责任单位应当及时补缺、修复或者采取有效的安全防护措施。
条件义务
-/
def check_49e1a0e23cd7_27 : Clause := .duty "管线及窨井盖等附属设施破损、移位或者丢失的" "产权单位和城市道路养护维修责任单位" "及时补缺、修复或者采取有效的安全防护措施"
theorem rule_49e1a0e23cd7_27 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_27 f = .opposed ↔ Opposed check_49e1a0e23cd7_27 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十八条（节选）　经批准占用城市道路的，应当按照规定缴纳城市道路占用费。
条件义务
-/
def check_49e1a0e23cd7_38 : Clause := .duty "经批准占用城市道路的" "" "按照规定缴纳城市道路占用费"
theorem rule_49e1a0e23cd7_38 (f : Key → Fact) :
    evaluate check_49e1a0e23cd7_38 f = .opposed ↔ Opposed check_49e1a0e23cd7_38 f :=
  opposed_iff _ _
example : probes check_49e1a0e23cd7_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第十一条（节选）　通过志愿服务组织注册的，志愿服务组织应当及时将相关信息录入国务院民政部门指定的志愿服务信息系统。
条件义务
-/
def check_fd2b0c6a2d57_11 : Clause := .duty "通过志愿服务组织注册的" "志愿服务组织" "及时将相关信息录入国务院民政部门指定的志愿服务信息系统"
theorem rule_fd2b0c6a2d57_11 (f : Key → Fact) :
    evaluate check_fd2b0c6a2d57_11 f = .opposed ↔ Opposed check_fd2b0c6a2d57_11 f :=
  opposed_iff _ _
example : probes check_fd2b0c6a2d57_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十四条（节选）　志愿服务组织应当对有关信息进行核实，并及时予以答复。
并列义务
-/
def check_fd2b0c6a2d57_24 : Clause := .both "志愿服务组织" "对有关信息进行核实" "及时予以答复"
theorem rule_fd2b0c6a2d57_24 (f : Key → Fact) :
    evaluate check_fd2b0c6a2d57_24 f = .opposed ↔ Opposed check_fd2b0c6a2d57_24 f :=
  opposed_iff _ _
example : probes check_fd2b0c6a2d57_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十三条（节选）　如检查发现危及房屋使用安全等异常情况的，应当及时向市房屋行政管理部门报告。
条件义务
-/
def check_60382a2061a4_13 : Clause := .duty "如检查发现危及房屋使用安全等异常情况的" "" "及时向市房屋行政管理部门报告"
theorem rule_60382a2061a4_13 (f : Key → Fact) :
    evaluate check_60382a2061a4_13 f = .opposed ↔ Opposed check_60382a2061a4_13 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十七条（节选）　超过设计使用年限的，应当每三年进行一次安全鉴定。
条件义务
-/
def check_60382a2061a4_17 : Clause := .duty "超过设计使用年限的" "" "每三年进行一次安全鉴定"
theorem rule_60382a2061a4_17 (f : Key → Fact) :
    evaluate check_60382a2061a4_17 f = .opposed ↔ Opposed check_60382a2061a4_17 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十八条（节选）　因工程建设造成房屋损坏的，建设单位应当依法承担治理、修复、赔偿等责任。
条件义务
-/
def check_60382a2061a4_18 : Clause := .duty "因工程建设造成房屋损坏的" "建设单位" "依法承担治理、修复、赔偿等责任"
theorem rule_60382a2061a4_18 (f : Key → Fact) :
    evaluate check_60382a2061a4_18 f = .opposed ↔ Opposed check_60382a2061a4_18 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二十九条（节选）　属住宅以外其他房屋的，区房屋行政管理部门应当及时向市房屋行政管理部门报告。
条件义务
-/
def check_60382a2061a4_29 : Clause := .duty "属住宅以外其他房屋的" "区房屋行政管理部门" "及时向市房屋行政管理部门报告"
theorem rule_60382a2061a4_29 (f : Key → Fact) :
    evaluate check_60382a2061a4_29 f = .opposed ↔ Opposed check_60382a2061a4_29 f :=
  opposed_iff _ _
example : probes check_60382a2061a4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第十一条（节选）　租赁房屋的，出租人和承租人应当依法签订房屋租赁合同。
条件义务
-/
def check_817aa7a2d896_11 : Clause := .duty "租赁房屋的" "出租人和承租人" "依法签订房屋租赁合同"
theorem rule_817aa7a2d896_11 (f : Key → Fact) :
    evaluate check_817aa7a2d896_11 f = .opposed ↔ Opposed check_817aa7a2d896_11 f :=
  opposed_iff _ _
example : probes check_817aa7a2d896_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十七条（节选）　物业服务企业、房屋租赁当事人应当配合区房屋行政管理部门对房屋租赁进行监督检查，并提供房屋租赁有关的证件和材料。
并列义务
-/
def check_817aa7a2d896_27 : Clause := .both "物业服务企业、房屋租赁当事人" "配合区房屋行政管理部门对房屋租赁进行监督检查" "提供房屋租赁有关的证件和材料"
theorem rule_817aa7a2d896_27 (f : Key → Fact) :
    evaluate check_817aa7a2d896_27 f = .opposed ↔ Opposed check_817aa7a2d896_27 f :=
  opposed_iff _ _
example : probes check_817aa7a2d896_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十三条（节选）　因特殊情况需要现场搅拌混凝土的，应当采取密闭、喷淋等防尘措施。
条件义务
-/
def check_11e05a88ce23_13 : Clause := .duty "因特殊情况需要现场搅拌混凝土的" "" "采取密闭、喷淋等防尘措施"
theorem rule_11e05a88ce23_13 (f : Key → Fact) :
    evaluate check_11e05a88ce23_13 f = .opposed ↔ Opposed check_11e05a88ce23_13 f :=
  opposed_iff _ _
example : probes check_11e05a88ce23_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十八条（节选）　不能及时清运的，应当采用密闭式防尘网进行遮盖。
条件义务
-/
def check_11e05a88ce23_18 : Clause := .duty "不能及时清运的" "" "采用密闭式防尘网进行遮盖"
theorem rule_11e05a88ce23_18 (f : Key → Fact) :
    evaluate check_11e05a88ce23_18 f = .opposed ↔ Opposed check_11e05a88ce23_18 f :=
  opposed_iff _ _
example : probes check_11e05a88ce23_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十四条（节选）　民办学校不按规定预留专项风险资金的，市、区教育行政部门应当责令限期改正。
条件义务
-/
def check_039f9bb9df6c_34 : Clause := .duty "民办学校不按规定预留专项风险资金的" "市、区教育行政部门" "责令限期改正"
theorem rule_039f9bb9df6c_34 (f : Key → Fact) :
    evaluate check_039f9bb9df6c_34 f = .opposed ↔ Opposed check_039f9bb9df6c_34 f :=
  opposed_iff _ _
example : probes check_039f9bb9df6c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十一条（节选）　市、区、镇人民政府应当将包括消防安全布局、消防站、消防供水、消防通信、消防车通道、消防装备等消防规划内容纳入国土空间规划，并负责组织实施。
并列义务
-/
def check_bb1b3e249e94_11 : Clause := .both "市、区、镇人民政府" "将包括消防安全布局、消防站、消防供水、消防通信、消防车通道、消防装备等消防规划内容纳入国土空间规划" "负责组织实施"
theorem rule_bb1b3e249e94_11 (f : Key → Fact) :
    evaluate check_bb1b3e249e94_11 f = .opposed ↔ Opposed check_bb1b3e249e94_11 f :=
  opposed_iff _ _
example : probes check_bb1b3e249e94_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十八条（节选）　志愿消防队组织队员参加灭火救援、联勤训练活动的，所在单位应当予以支持。
条件义务
-/
def check_bb1b3e249e94_28 : Clause := .duty "志愿消防队组织队员参加灭火救援、联勤训练活动的" "所在单位" "予以支持"
theorem rule_bb1b3e249e94_28 (f : Key → Fact) :
    evaluate check_bb1b3e249e94_28 f = .opposed ↔ Opposed check_bb1b3e249e94_28 f :=
  opposed_iff _ _
example : probes check_bb1b3e249e94_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十五条（节选）　区级湾长、镇（街道）级湾长发现上一级有关行政管理部门不履行或者不依法履行海湾管理保护职责的，应当及时向上一级湾长报告。
条件义务
-/
def check_cf4085c03796_15 : Clause := .duty "区级湾长、镇（街道）级湾长发现上一级有关行政管理部门不履行或者不依法履行海湾管理保护职责的" "" "及时向上一级湾长报告"
theorem rule_cf4085c03796_15 (f : Key → Fact) :
    evaluate check_cf4085c03796_15 f = .opposed ↔ Opposed check_cf4085c03796_15 f :=
  opposed_iff _ _
example : probes check_cf4085c03796_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第九条（节选）　未成年人燃放烟花爆竹的，应当由监护人或者其委托的其他完全民事行为能力人陪同看护。
条件义务
-/
def check_5e25d388b7e0_9 : Clause := .duty "未成年人燃放烟花爆竹的" "" "由监护人或者其委托的其他完全民事行为能力人陪同看护"
theorem rule_5e25d388b7e0_9 (f : Key → Fact) :
    evaluate check_5e25d388b7e0_9 f = .opposed ↔ Opposed check_5e25d388b7e0_9 f :=
  opposed_iff _ _
example : probes check_5e25d388b7e0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第十三条（节选）　经由道路运输烟花爆竹的，应当依法取得公安部门的许可。
条件义务
-/
def check_5e25d388b7e0_13 : Clause := .duty "经由道路运输烟花爆竹的" "" "依法取得公安部门的许可"
theorem rule_5e25d388b7e0_13 (f : Key → Fact) :
    evaluate check_5e25d388b7e0_13 f = .opposed ↔ Opposed check_5e25d388b7e0_13 f :=
  opposed_iff _ _
example : probes check_5e25d388b7e0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第九条（节选）　个人从事瓶装燃气经营活动的，应当遵守国家和省的有关规定。
条件义务
-/
def check_a85441047056_9 : Clause := .duty "个人从事瓶装燃气经营活动的" "" "遵守国家和省的有关规定"
theorem rule_a85441047056_9 (f : Key → Fact) :
    evaluate check_a85441047056_9 f = .opposed ↔ Opposed check_a85441047056_9 f :=
  opposed_iff _ _
example : probes check_a85441047056_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第二十八条（节选）　险情严重需要实行人员疏散、封锁交通、切断电源、断绝火源的，公安、供电等有关部门应当予以协助。
条件义务
-/
def check_a85441047056_28 : Clause := .duty "险情严重需要实行人员疏散、封锁交通、切断电源、断绝火源的" "公安、供电等有关部门" "予以协助"
theorem rule_a85441047056_28 (f : Key → Fact) :
    evaluate check_a85441047056_28 f = .opposed ↔ Opposed check_a85441047056_28 f :=
  opposed_iff _ _
example : probes check_a85441047056_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第五条（节选）　居（村）民委员会应当将生活垃圾分类纳入村规民约，并协助街道办事处、镇人民政府做好本辖区内的生活垃圾分类管理工作。
并列义务
-/
def check_3275fa3ccb9d_5 : Clause := .both "居（村）民委员会" "将生活垃圾分类纳入村规民约" "协助街道办事处、镇人民政府做好本辖区内的生活垃圾分类管理工作"
theorem rule_3275fa3ccb9d_5 (f : Key → Fact) :
    evaluate check_3275fa3ccb9d_5 f = .opposed ↔ Opposed check_3275fa3ccb9d_5 f :=
  opposed_iff _ _
example : probes check_3275fa3ccb9d_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二十八条（节选）　环境卫生行政主管部门应当对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估。
并列义务
-/
def check_3275fa3ccb9d_28 : Clause := .both "环境卫生行政主管部门" "对生活垃圾的组成、性质、产量等进行常规性调查" "对生活垃圾分类情况进行定期评估"
theorem rule_3275fa3ccb9d_28 (f : Key → Fact) :
    evaluate check_3275fa3ccb9d_28 f = .opposed ↔ Opposed check_3275fa3ccb9d_28 f :=
  opposed_iff _ _
example : probes check_3275fa3ccb9d_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第十条（节选）　已在本市销售电动自行车的，应当在本办法颁布后15个工作日内提出申请。
条件义务
-/
def check_c6156c519629_10 : Clause := .duty "已在本市销售电动自行车的" "" "在本办法颁布后15个工作日内提出申请"
theorem rule_c6156c519629_10 (f : Key → Fact) :
    evaluate check_c6156c519629_10 f = .opposed ↔ Opposed check_c6156c519629_10 f :=
  opposed_iff _ _
example : probes check_c6156c519629_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第八条（节选）　市、区人民政府应当设立病媒生物预防控制专项经费，并将其列入年度财政预算。
并列义务
-/
def check_8d2962a991d6_8 : Clause := .both "市、区人民政府" "设立病媒生物预防控制专项经费" "将其列入年度财政预算"
theorem rule_8d2962a991d6_8 (f : Key → Fact) :
    evaluate check_8d2962a991d6_8 f = .opposed ↔ Opposed check_8d2962a991d6_8 f :=
  opposed_iff _ _
example : probes check_8d2962a991d6_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第六条（节选）　因城市建设确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_55762765ede7_6 : Clause := .duty "因城市建设确需变更的" "" "按照原审批程序报批"
theorem rule_55762765ede7_6 (f : Key → Fact) :
    evaluate check_55762765ede7_6 f = .opposed ↔ Opposed check_55762765ede7_6 f :=
  opposed_iff _ _
example : probes check_55762765ede7_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第九条（节选）　因棚户区改造需要拆除社区居委会服务场所的，应当在改造规划中按照本办法第七条规定的标准安排就地配建。
条件义务
-/
def check_55762765ede7_9 : Clause := .duty "因棚户区改造需要拆除社区居委会服务场所的" "" "在改造规划中按照本办法第七条规定的标准安排就地配建"
theorem rule_55762765ede7_9 (f : Key → Fact) :
    evaluate check_55762765ede7_9 f = .opposed ↔ Opposed check_55762765ede7_9 f :=
  opposed_iff _ _
example : probes check_55762765ede7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十四条（节选）　未经规划核实或者未通过规划核实的，建设单位不得组织竣工验收。
条件禁止
-/
def check_55762765ede7_14 : Clause := .ban "未经规划核实或者未通过规划核实的" "建设单位" "组织竣工验收"
theorem rule_55762765ede7_14 (f : Key → Fact) :
    evaluate check_55762765ede7_14 f = .opposed ↔ Opposed check_55762765ede7_14 f :=
  opposed_iff _ _
example : probes check_55762765ede7_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第三条（节选）　市、区人民政府应当将美舍河保护管理纳入国民经济和社会发展规划，并将美舍河保护管理经费纳入本级政府财政预算。
并列义务
-/
def check_c31ffc7ce71c_3 : Clause := .both "市、区人民政府" "将美舍河保护管理纳入国民经济和社会发展规划" "将美舍河保护管理经费纳入本级政府财政预算"
theorem rule_c31ffc7ce71c_3 (f : Key → Fact) :
    evaluate check_c31ffc7ce71c_3 f = .opposed ↔ Opposed check_c31ffc7ce71c_3 f :=
  opposed_iff _ _
example : probes check_c31ffc7ce71c_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第十三条（节选）　凡施工现场未设置建设工程规划公示牌的，城管执法部门和主城区以外的镇人民政府应当启动防控和查处机制。
条件义务
-/
def check_8ed4966f512e_13 : Clause := .duty "凡施工现场未设置建设工程规划公示牌的" "城管执法部门和主城区以外的镇人民政府" "启动防控和查处机制"
theorem rule_8ed4966f512e_13 (f : Key → Fact) :
    evaluate check_8ed4966f512e_13 f = .opposed ↔ Opposed check_8ed4966f512e_13 f :=
  opposed_iff _ _
example : probes check_8ed4966f512e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十二条（节选）　无法实施原址保护的，应当严格执行法律、法规有关规定。
条件义务
-/
def check_b695aa2c037e_12 : Clause := .duty "无法实施原址保护的" "" "严格执行法律、法规有关规定"
theorem rule_b695aa2c037e_12 (f : Key → Fact) :
    evaluate check_b695aa2c037e_12 f = .opposed ↔ Opposed check_b695aa2c037e_12 f :=
  opposed_iff _ _
example : probes check_b695aa2c037e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十七条（节选）　革命历史文化遗存出现坍塌、损毁、灭失等重大安全隐患的，退役军人事务、旅游和文化等相关主管部门应当及时组织保护责任人开展抢救性保护和修缮、修复。
条件义务
-/
def check_b695aa2c037e_17 : Clause := .duty "革命历史文化遗存出现坍塌、损毁、灭失等重大安全隐患的" "退役军人事务、旅游和文化等相关主管部门" "及时组织保护责任人开展抢救性保护和修缮、修复"
theorem rule_b695aa2c037e_17 (f : Key → Fact) :
    evaluate check_b695aa2c037e_17 f = .opposed ↔ Opposed check_b695aa2c037e_17 f :=
  opposed_iff _ _
example : probes check_b695aa2c037e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
