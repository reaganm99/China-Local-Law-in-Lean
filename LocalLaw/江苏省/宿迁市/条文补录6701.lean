import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十八条（节选）　建设、勘察、设计、施工、监理、检测等单位应当明确相应责任人，
同一记录办理事项核对
-/
def check_0bdce701464a_18 : Rule :=
  ⟨"建设、勘察、设计、施工、监理、检测等单位应当", false, .actSpecify, "相应责任人"⟩
theorem rule_0bdce701464a_18 (e : Evidence) :
    review check_0bdce701464a_18 e = .matched ↔ backed check_0bdce701464a_18 e :=
  matched_iff check_0bdce701464a_18 e
example : tests check_0bdce701464a_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第六十九条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
同一记录可选事项核对
-/
def check_293e5007a7be_69 : Rule :=
  ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以", true, .actCarryOut, "立法协商"⟩
theorem rule_293e5007a7be_69 (e : Evidence) :
    review check_293e5007a7be_69 e = .matched ↔ backed check_293e5007a7be_69 e :=
  matched_iff check_293e5007a7be_69 e
example : tests check_293e5007a7be_69 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第二十三条（节选）　古黄河、马陵河、西民便河的市、县、乡河湖长应当履行法律、法规以及国家、省规定的水环境保护相关职责。
同一记录办理事项核对
-/
def check_5dc8c9ed18b2_23 : Rule :=
  ⟨"古黄河、马陵河、西民便河的市、县、乡河湖长应当", false, .actFulfill, "法律、法规以及国家、省规定的水环境保护相关职责"⟩
theorem rule_5dc8c9ed18b2_23 (e : Evidence) :
    review check_5dc8c9ed18b2_23 e = .matched ↔ backed check_5dc8c9ed18b2_23 e :=
  matched_iff check_5dc8c9ed18b2_23 e
example : tests check_5dc8c9ed18b2_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第二十七条（节选）　管线工程设计单位编制设计文件时应当调查管线工程范围内的管线现状，
同一记录办理事项核对
-/
def check_2321b96cf4fd_27 : Rule :=
  ⟨"管线工程设计单位编制设计文件时应当", false, .actInvestigate, "管线工程范围内的管线现状"⟩
theorem rule_2321b96cf4fd_27 (e : Evidence) :
    review check_2321b96cf4fd_27 e = .matched ↔ backed check_2321b96cf4fd_27 e :=
  matched_iff check_2321b96cf4fd_27 e
example : tests check_2321b96cf4fd_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十四条（节选）　管线行业主管部门应当履行管线安全监管职责，
同一记录办理事项核对
-/
def check_2321b96cf4fd_34 : Rule :=
  ⟨"管线行业主管部门应当", false, .actFulfill, "管线安全监管职责"⟩
theorem rule_2321b96cf4fd_34 (e : Evidence) :
    review check_2321b96cf4fd_34 e = .matched ↔ backed check_2321b96cf4fd_34 e :=
  matched_iff check_2321b96cf4fd_34 e
example : tests check_2321b96cf4fd_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十八条（节选）　建设工程项目应当安排配套绿化用地，
同一记录办理事项核对
-/
def check_bd5ad874cf01_18 : Rule :=
  ⟨"建设工程项目应当", false, .actArrange, "配套绿化用地"⟩
theorem rule_bd5ad874cf01_18 (e : Evidence) :
    review check_bd5ad874cf01_18 e = .matched ↔ backed check_bd5ad874cf01_18 e :=
  matched_iff check_bd5ad874cf01_18 e
example : tests check_bd5ad874cf01_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十一条（节选）　生产经营单位对存在的重大安全风险，应当制定专项管控方案，
同一记录办理事项核对
-/
def check_e7605cb52c4c_21 : Rule :=
  ⟨"生产经营单位对存在的重大安全风险，应当", false, .actMake, "专项管控方案"⟩
theorem rule_e7605cb52c4c_21 (e : Evidence) :
    review check_e7605cb52c4c_21 e = .matched ↔ backed check_e7605cb52c4c_21 e :=
  matched_iff check_e7605cb52c4c_21 e
example : tests check_e7605cb52c4c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第八条（节选）　编制户外广告设施设置规划和制定店招标牌设置方案，应当采取听证会、论证会、座谈会等形式听取专家和社会公众的意见。
同一记录办理事项核对
-/
def check_7efeecd3398a_8 : Rule :=
  ⟨"编制户外广告设施设置规划和制定店招标牌设置方案，应当", false, .actTake, "听证会、论证会、座谈会等形式听取专家和社会公众的意见"⟩
theorem rule_7efeecd3398a_8 (e : Evidence) :
    review check_7efeecd3398a_8 e = .matched ↔ backed check_7efeecd3398a_8 e :=
  matched_iff check_7efeecd3398a_8 e
example : tests check_7efeecd3398a_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第五条（节选）　生活垃圾分类管理应当遵循政府主导、全民参与、城乡统筹、因地制宜、简便易行的原则，
同一记录办理事项核对
-/
def check_3d363891cc18_5 : Rule :=
  ⟨"生活垃圾分类管理应当", false, .actFollow, "政府主导、全民参与、城乡统筹、因地制宜、简便易行的原则"⟩
theorem rule_3d363891cc18_5 (e : Evidence) :
    review check_3d363891cc18_5 e = .matched ↔ backed check_3d363891cc18_5 e :=
  matched_iff check_3d363891cc18_5 e
example : tests check_3d363891cc18_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第三条（节选）　窨井盖安全管理应当遵循以人为本、依法治理、权责统一、社会参与的原则。
同一记录办理事项核对
-/
def check_80136d626bf8_3 : Rule :=
  ⟨"窨井盖安全管理应当", false, .actFollow, "以人为本、依法治理、权责统一、社会参与的原则"⟩
theorem rule_80136d626bf8_3 (e : Evidence) :
    review check_80136d626bf8_3 e = .matched ↔ backed check_80136d626bf8_3 e :=
  matched_iff check_80136d626bf8_3 e
example : tests check_80136d626bf8_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
