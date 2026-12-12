import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第十七条（节选）　历史文化街区、历史文化名镇、历史文化名村、传统村落保护规划应当依法划定保护范围，包括核心保护范围和建设控制地带，并纳入历史文化保护线。
并列行为核对
-/
def check_336cf44b95eb_17 : Rule := ⟨"历史文化街区、历史文化名镇、历史文化名村、传统村落保护规划", "依法划定保护范围，包括核心保护范围和建设控制地带", .none, "纳入历史文化保护线"⟩
theorem rule_336cf44b95eb_17 (e : Evidence) :
    review check_336cf44b95eb_17 e = .met ↔ fulfilled check_336cf44b95eb_17 e :=
  met_iff check_336cf44b95eb_17 e
example : tests check_336cf44b95eb_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十六条（节选）　常务委员会制定立法规划和年度立法计划应当加强与省人民代表大会常务委员会法制工作机构的沟通，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_ae10cae5e257_16 : Rule := ⟨"常务委员会制定立法规划和年度立法计划", "加强与省人民代表大会常务委员会法制工作机构的沟通", .none, "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_ae10cae5e257_16 (e : Evidence) :
    review check_ae10cae5e257_16 e = .met ↔ fulfilled check_ae10cae5e257_16 e :=
  met_iff check_ae10cae5e257_16 e
example : tests check_ae10cae5e257_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十九条（节选）　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面的意见，并按照有关规定，
并列行为核对
-/
def check_ae10cae5e257_19 : Rule := ⟨"起草地方性法规草案", "加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面的意见", .none, "按照有关规定"⟩
theorem rule_ae10cae5e257_19 (e : Evidence) :
    review check_ae10cae5e257_19 e = .met ↔ fulfilled check_ae10cae5e257_19 e :=
  met_iff check_ae10cae5e257_19 e
example : tests check_ae10cae5e257_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供相关的论证、听证、评估报告、条文依据等必要的参阅资料。
并列行为核对
-/
def check_ae10cae5e257_20 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供相关的论证、听证、评估报告、条文依据等必要的参阅资料"⟩
theorem rule_ae10cae5e257_20 (e : Evidence) :
    review check_ae10cae5e257_20 e = .met ↔ fulfilled check_ae10cae5e257_20 e :=
  met_iff check_ae10cae5e257_20 e
example : tests check_ae10cae5e257_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第十二条（节选）　经依法批准建立的自然保护地应当标明范围和界限，设立界标、保护标志，并向社会公告。
并列公开核对
-/
def check_270f8c71081a_12 : Rule := ⟨"经依法批准建立的自然保护地", "标明范围和界限，设立界标、保护标志", .audience "向社会", "公告"⟩
theorem rule_270f8c71081a_12 (e : Evidence) :
    review check_270f8c71081a_12 e = .met ↔ fulfilled check_270f8c71081a_12 e :=
  met_iff check_270f8c71081a_12 e
example : tests check_270f8c71081a_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十五条（节选）　召开业主大会会议，业主委员会应当在会议召开十五日前通知全体业主并报告物业所在地街道办事处、乡镇人民政府、居民委员会、村民委员会，
并列行为核对
-/
def check_7e556fc8ed1b_15 : Rule := ⟨"召开业主大会会议，业主委员会", "在会议召开十五日前通知全体业主", .none, "报告物业所在地街道办事处、乡镇人民政府、居民委员会、村民委员会"⟩
theorem rule_7e556fc8ed1b_15 (e : Evidence) :
    review check_7e556fc8ed1b_15 e = .met ↔ fulfilled check_7e556fc8ed1b_15 e :=
  met_iff check_7e556fc8ed1b_15 e
example : tests check_7e556fc8ed1b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十二条（节选）　散养户应当配备相应的养殖废弃物收集、贮存等设施，并确保其正常运行。
并列行为核对
-/
def check_a80637c54d00_12 : Rule := ⟨"散养户", "配备相应的养殖废弃物收集、贮存等设施", .none, "确保其正常运行"⟩
theorem rule_a80637c54d00_12 (e : Evidence) :
    review check_a80637c54d00_12 e = .met ↔ fulfilled check_a80637c54d00_12 e :=
  met_iff check_a80637c54d00_12 e
example : tests check_a80637c54d00_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
