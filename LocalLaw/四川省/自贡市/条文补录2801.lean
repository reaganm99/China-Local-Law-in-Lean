import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十四条（节选）　市、县级人民政府应当统筹规划本辖区内红色文化品牌建设，
统筹职责核对
-/
def check_336cf44b95eb_44 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "规划本辖区内红色文化品牌建设"⟩
theorem rule_336cf44b95eb_44 (e : Evidence) :
    review check_336cf44b95eb_44 e = .met ↔ fulfilled check_336cf44b95eb_44 e :=
  met_iff check_336cf44b95eb_44 e
example : tests check_336cf44b95eb_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十四条（节选）　市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见。
听取职责核对
-/
def check_ae10cae5e257_14 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见"⟩
theorem rule_ae10cae5e257_14 (e : Evidence) :
    review check_ae10cae5e257_14 e = .met ↔ fulfilled check_ae10cae5e257_14 e :=
  met_iff check_ae10cae5e257_14 e
example : tests check_ae10cae5e257_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第三十六条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_ae10cae5e257_36 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_ae10cae5e257_36 (e : Evidence) :
    review check_ae10cae5e257_36 e = .met ↔ fulfilled check_ae10cae5e257_36 e :=
  met_iff check_ae10cae5e257_36 e
example : tests check_ae10cae5e257_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十一条（节选）　法制委员会审议地方性法规案时，应当邀请有关的专门委员会、常务委员会工作机构的成员列席会议，
邀请职责核对
-/
def check_ae10cae5e257_41 : Rule := ⟨"法制委员会审议地方性法规案时，", .procedure, "邀请", "有关的专门委员会、常务委员会工作机构的成员列席会议"⟩
theorem rule_ae10cae5e257_41 (e : Evidence) :
    review check_ae10cae5e257_41 e = .met ↔ fulfilled check_ae10cae5e257_41 e :=
  met_iff check_ae10cae5e257_41 e
example : tests check_ae10cae5e257_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第八条（节选）　行业主管部门应当加强对中介服务机构以及从业人员的监管，
加强工作力度核对
-/
def check_998a481e4706_8 : Rule := ⟨"行业主管部门", .strengthen, "加强", "对中介服务机构以及从业人员的监管"⟩
theorem rule_998a481e4706_8 (e : Evidence) :
    review check_998a481e4706_8 e = .met ↔ fulfilled check_998a481e4706_8 e :=
  met_iff check_998a481e4706_8 e
example : tests check_998a481e4706_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第八条（节选）　市、县级人民政府应当组织开展彩灯文化资源调查。
组织开展职责核对
-/
def check_0c4a4018ba94_8 : Rule := ⟨"市、县级人民政府", .combined, "组织开展", "彩灯文化资源调查"⟩
theorem rule_0c4a4018ba94_8 (e : Evidence) :
    review check_0c4a4018ba94_8 e = .met ↔ fulfilled check_0c4a4018ba94_8 e :=
  met_iff check_0c4a4018ba94_8 e
example : tests check_0c4a4018ba94_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十五条（节选）　市、县级人民政府应当支持彩灯产业融入自贡国家文化出口基地和国家对外文化贸易基地建设，
支持职责核对
-/
def check_0c4a4018ba94_25 : Rule := ⟨"市、县级人民政府", .assistance, "支持", "彩灯产业融入自贡国家文化出口基地和国家对外文化贸易基地建设"⟩
theorem rule_0c4a4018ba94_25 (e : Evidence) :
    review check_0c4a4018ba94_25 e = .met ↔ fulfilled check_0c4a4018ba94_25 e :=
  met_iff check_0c4a4018ba94_25 e
example : tests check_0c4a4018ba94_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第四条（节选）　户外广告和招牌设置应当统筹规划、规范设置、安全美观、节能环保，
统筹职责核对
-/
def check_fc82d0858a7d_4 : Rule := ⟨"户外广告和招牌设置", .coordination, "统筹", "规划、规范设置、安全美观、节能环保"⟩
theorem rule_fc82d0858a7d_4 (e : Evidence) :
    review check_fc82d0858a7d_4 e = .met ↔ fulfilled check_fc82d0858a7d_4 e :=
  met_iff check_fc82d0858a7d_4 e
example : tests check_fc82d0858a7d_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第三条（节选）　畜禽养殖污染防治应当统筹考虑生态环境保护和畜禽养殖业发展需要，
统筹职责核对
-/
def check_a80637c54d00_3 : Rule := ⟨"畜禽养殖污染防治", .coordination, "统筹", "考虑生态环境保护和畜禽养殖业发展需要"⟩
theorem rule_a80637c54d00_3 (e : Evidence) :
    review check_a80637c54d00_3 e = .met ↔ fulfilled check_a80637c54d00_3 e :=
  met_iff check_a80637c54d00_3 e
example : tests check_a80637c54d00_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
