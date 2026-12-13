import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第三条（节选）　本条例所称专业技术人员继续教育（以下简称继续教育），是指对在职专业技术人员进行知识、技能的补充、更新、拓展，促使其完善知识结构，提高综合素质，开发创造思维，增强创新能力的教育。
地方用语在完整释义下的个案归类
-/
def check_580fd4d878e2_3 : Rule :=
  ⟨"专业技术人员继续教育（以下简称继续教育）", "对在职专业技术人员进行知识、技能的补充、更新、拓展，促使其完善知识结构，提高综合素质，开发创造思维，增强创新能力的教育"⟩
theorem rule_580fd4d878e2_3 (e : Review) :
    assess check_580fd4d878e2_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_580fd4d878e2_3.term = .yes ∧
      ((e.description check_580fd4d878e2_3.meaning = .yes ∧ e.usage check_580fd4d878e2_3.term = .no) ∨
       (e.description check_580fd4d878e2_3.meaning = .no ∧ e.usage check_580fd4d878e2_3.term = .yes)) :=
  conflict_iff check_580fd4d878e2_3 e
example : tests check_580fd4d878e2_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二条（节选）　本条例所称人才市场，是指人才中介服务机构从事中介服务、人事代理、用人单位招聘人才、个人应聘以及政府部门监督管理和提供公共服务等活动的总称。
地方用语在完整释义下的个案归类
-/
def check_16809ba9a83b_2 : Rule :=
  ⟨"人才市场", "人才中介服务机构从事中介服务、人事代理、用人单位招聘人才、个人应聘以及政府部门监督管理和提供公共服务等活动的总称"⟩
theorem rule_16809ba9a83b_2 (e : Review) :
    assess check_16809ba9a83b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16809ba9a83b_2.term = .yes ∧
      ((e.description check_16809ba9a83b_2.meaning = .yes ∧ e.usage check_16809ba9a83b_2.term = .no) ∨
       (e.description check_16809ba9a83b_2.meaning = .no ∧ e.usage check_16809ba9a83b_2.term = .yes)) :=
  conflict_iff check_16809ba9a83b_2 e
example : tests check_16809ba9a83b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第六条（节选）　本条例所称人才中介服务机构，是指通过提供信息、场地等形式为人才和用人单位服务的机构。
地方用语在完整释义下的个案归类
-/
def check_16809ba9a83b_6 : Rule :=
  ⟨"人才中介服务机构", "通过提供信息、场地等形式为人才和用人单位服务的机构"⟩
theorem rule_16809ba9a83b_6 (e : Review) :
    assess check_16809ba9a83b_6 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16809ba9a83b_6.term = .yes ∧
      ((e.description check_16809ba9a83b_6.meaning = .yes ∧ e.usage check_16809ba9a83b_6.term = .no) ∨
       (e.description check_16809ba9a83b_6.meaning = .no ∧ e.usage check_16809ba9a83b_6.term = .yes)) :=
  conflict_iff check_16809ba9a83b_6 e
example : tests check_16809ba9a83b_6 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第五十二条（节选）　本条例所称重要用户是指一旦发生停电事故可能造成重大社会影响或者人身财产损失的电力用户。
地方用语在完整释义下的个案归类
-/
def check_83a6481c4672_52 : Rule :=
  ⟨"重要用户", "一旦发生停电事故可能造成重大社会影响或者人身财产损失的电力用户"⟩
theorem rule_83a6481c4672_52 (e : Review) :
    assess check_83a6481c4672_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83a6481c4672_52.term = .yes ∧
      ((e.description check_83a6481c4672_52.meaning = .yes ∧ e.usage check_83a6481c4672_52.term = .no) ∨
       (e.description check_83a6481c4672_52.meaning = .no ∧ e.usage check_83a6481c4672_52.term = .yes)) :=
  conflict_iff check_83a6481c4672_52 e
example : tests check_83a6481c4672_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第三条（节选）　本条例所称公安机关警务辅助人员（以下简称辅警），是指面向社会招聘、为公安机关警务活动提供辅助工作的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_d35b3c504bec_3 : Rule :=
  ⟨"公安机关警务辅助人员（以下简称辅警）", "面向社会招聘、为公安机关警务活动提供辅助工作的非人民警察身份人员"⟩
theorem rule_d35b3c504bec_3 (e : Review) :
    assess check_d35b3c504bec_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d35b3c504bec_3.term = .yes ∧
      ((e.description check_d35b3c504bec_3.meaning = .yes ∧ e.usage check_d35b3c504bec_3.term = .no) ∨
       (e.description check_d35b3c504bec_3.meaning = .no ∧ e.usage check_d35b3c504bec_3.term = .yes)) :=
  conflict_iff check_d35b3c504bec_3 e
example : tests check_d35b3c504bec_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十二条（节选）　本条例所称农业机械事故，是指农业机械在田间、作业场区作业、停放或者转移等过程中，造成人身伤亡、机械毁损和其他财产损失的事件。
地方用语在完整释义下的个案归类
-/
def check_d56eaefacec4_22 : Rule :=
  ⟨"农业机械事故", "农业机械在田间、作业场区作业、停放或者转移等过程中，造成人身伤亡、机械毁损和其他财产损失的事件"⟩
theorem rule_d56eaefacec4_22 (e : Review) :
    assess check_d56eaefacec4_22 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d56eaefacec4_22.term = .yes ∧
      ((e.description check_d56eaefacec4_22.meaning = .yes ∧ e.usage check_d56eaefacec4_22.term = .no) ∨
       (e.description check_d56eaefacec4_22.meaning = .no ∧ e.usage check_d56eaefacec4_22.term = .yes)) :=
  conflict_iff check_d56eaefacec4_22 e
example : tests check_d56eaefacec4_22 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第三条（节选）　本条例所称办案机关是指办理刑事案件的公安机关、人民检察院和人民法院。
地方用语在完整释义下的个案归类
-/
def check_9a9de5683408_3 : Rule :=
  ⟨"办案机关", "办理刑事案件的公安机关、人民检察院和人民法院"⟩
theorem rule_9a9de5683408_3 (e : Review) :
    assess check_9a9de5683408_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9a9de5683408_3.term = .yes ∧
      ((e.description check_9a9de5683408_3.meaning = .yes ∧ e.usage check_9a9de5683408_3.term = .no) ∨
       (e.description check_9a9de5683408_3.meaning = .no ∧ e.usage check_9a9de5683408_3.term = .yes)) :=
  conflict_iff check_9a9de5683408_3 e
example : tests check_9a9de5683408_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二条（节选）　本条例所称中医，是指中医中药、中西医结合医和回族医药。
地方用语在完整释义下的个案归类
-/
def check_b10012f1c9bd_2 : Rule :=
  ⟨"中医", "中医中药、中西医结合医和回族医药"⟩
theorem rule_b10012f1c9bd_2 (e : Review) :
    assess check_b10012f1c9bd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b10012f1c9bd_2.term = .yes ∧
      ((e.description check_b10012f1c9bd_2.meaning = .yes ∧ e.usage check_b10012f1c9bd_2.term = .no) ∨
       (e.description check_b10012f1c9bd_2.meaning = .no ∧ e.usage check_b10012f1c9bd_2.term = .yes)) :=
  conflict_iff check_b10012f1c9bd_2 e
example : tests check_b10012f1c9bd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二条（节选）　本办法所称农业技术推广，是指通过试验、示范、宣传、培训、指导以及咨询服务等方式，把农业技术普及应用于农业生产产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_70da0b228b39_2 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、宣传、培训、指导以及咨询服务等方式，把农业技术普及应用于农业生产产前、产中、产后全过程的活动"⟩
theorem rule_70da0b228b39_2 (e : Review) :
    assess check_70da0b228b39_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_70da0b228b39_2.term = .yes ∧
      ((e.description check_70da0b228b39_2.meaning = .yes ∧ e.usage check_70da0b228b39_2.term = .no) ∨
       (e.description check_70da0b228b39_2.meaning = .no ∧ e.usage check_70da0b228b39_2.term = .yes)) :=
  conflict_iff check_70da0b228b39_2 e
example : tests check_70da0b228b39_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三条（节选）　本办法所称农业投入品，是指在农产品生产过程中使用或者添加的物质，包括肥料、农药、兽药、饲料和饲料添加剂、农用薄膜等。
地方用语在完整释义下的个案归类
-/
def check_06422e514f3a_3 : Rule :=
  ⟨"农业投入品", "在农产品生产过程中使用或者添加的物质，包括肥料、农药、兽药、饲料和饲料添加剂、农用薄膜等"⟩
theorem rule_06422e514f3a_3 (e : Review) :
    assess check_06422e514f3a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_06422e514f3a_3.term = .yes ∧
      ((e.description check_06422e514f3a_3.meaning = .yes ∧ e.usage check_06422e514f3a_3.term = .no) ∨
       (e.description check_06422e514f3a_3.meaning = .no ∧ e.usage check_06422e514f3a_3.term = .yes)) :=
  conflict_iff check_06422e514f3a_3 e
example : tests check_06422e514f3a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三条（节选）　本条例所称抗旱防汛，是指采取工程措施以及其他措施，防治、抗御干旱和洪涝、凌汛灾害，减轻灾害造成的损失，保障人民生命、财产安全的活动。
地方用语在完整释义下的个案归类
-/
def check_d4cfe08f06ad_3 : Rule :=
  ⟨"抗旱防汛", "采取工程措施以及其他措施，防治、抗御干旱和洪涝、凌汛灾害，减轻灾害造成的损失，保障人民生命、财产安全的活动"⟩
theorem rule_d4cfe08f06ad_3 (e : Review) :
    assess check_d4cfe08f06ad_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4cfe08f06ad_3.term = .yes ∧
      ((e.description check_d4cfe08f06ad_3.meaning = .yes ∧ e.usage check_d4cfe08f06ad_3.term = .no) ∨
       (e.description check_d4cfe08f06ad_3.meaning = .no ∧ e.usage check_d4cfe08f06ad_3.term = .yes)) :=
  conflict_iff check_d4cfe08f06ad_3 e
example : tests check_d4cfe08f06ad_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第二条（节选）　本条例所称散装水泥，是指不用包装，直接通过专用设备出厂、运输、贮存和使用的水泥。
地方用语在完整释义下的个案归类
-/
def check_d29709da019b_2 : Rule :=
  ⟨"散装水泥", "不用包装，直接通过专用设备出厂、运输、贮存和使用的水泥"⟩
theorem rule_d29709da019b_2 (e : Review) :
    assess check_d29709da019b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d29709da019b_2.term = .yes ∧
      ((e.description check_d29709da019b_2.meaning = .yes ∧ e.usage check_d29709da019b_2.term = .no) ∨
       (e.description check_d29709da019b_2.meaning = .no ∧ e.usage check_d29709da019b_2.term = .yes)) :=
  conflict_iff check_d29709da019b_2 e
example : tests check_d29709da019b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三条（节选）　本条例所称气象灾害，是指天气、气候灾害及其次生、衍生灾害。
地方用语在完整释义下的个案归类
-/
def check_3041c040a94d_3 : Rule :=
  ⟨"气象灾害", "天气、气候灾害及其次生、衍生灾害"⟩
theorem rule_3041c040a94d_3 (e : Review) :
    assess check_3041c040a94d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3041c040a94d_3.term = .yes ∧
      ((e.description check_3041c040a94d_3.meaning = .yes ∧ e.usage check_3041c040a94d_3.term = .no) ∨
       (e.description check_3041c040a94d_3.meaning = .no ∧ e.usage check_3041c040a94d_3.term = .yes)) :=
  conflict_iff check_3041c040a94d_3 e
example : tests check_3041c040a94d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第三条（节选）　本条例所称污染物，是指由于生产经营活动排放进入环境，影响环境正常组成、导致环境性质发生变化，直接或者间接有害于生物和人类的物质。
地方用语在完整释义下的个案归类
-/
def check_bed5e5192b3f_3 : Rule :=
  ⟨"污染物", "由于生产经营活动排放进入环境，影响环境正常组成、导致环境性质发生变化，直接或者间接有害于生物和人类的物质"⟩
theorem rule_bed5e5192b3f_3 (e : Review) :
    assess check_bed5e5192b3f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bed5e5192b3f_3.term = .yes ∧
      ((e.description check_bed5e5192b3f_3.meaning = .yes ∧ e.usage check_bed5e5192b3f_3.term = .no) ∨
       (e.description check_bed5e5192b3f_3.meaning = .no ∧ e.usage check_bed5e5192b3f_3.term = .yes)) :=
  conflict_iff check_bed5e5192b3f_3 e
example : tests check_bed5e5192b3f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二条（节选）　本条例所称清真食品，是指按照回族等少数民族的传统清真饮食习惯生产、加工、储运、销售（以下称生产、经营）的动物源性及其衍生物食品。
地方用语在完整释义下的个案归类
-/
def check_90ce0cc03161_2 : Rule :=
  ⟨"清真食品", "按照回族等少数民族的传统清真饮食习惯生产、加工、储运、销售（以下称生产、经营）的动物源性及其衍生物食品"⟩
theorem rule_90ce0cc03161_2 (e : Review) :
    assess check_90ce0cc03161_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_90ce0cc03161_2.term = .yes ∧
      ((e.description check_90ce0cc03161_2.meaning = .yes ∧ e.usage check_90ce0cc03161_2.term = .no) ∨
       (e.description check_90ce0cc03161_2.meaning = .no ∧ e.usage check_90ce0cc03161_2.term = .yes)) :=
  conflict_iff check_90ce0cc03161_2 e
example : tests check_90ce0cc03161_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第三条（节选）　本条例所称生态保护红线，是指在生态空间范围内具有特殊重要生态功能、必须强制性严格保护的区域。
地方用语在完整释义下的个案归类
-/
def check_b3316b2921b1_3 : Rule :=
  ⟨"生态保护红线", "在生态空间范围内具有特殊重要生态功能、必须强制性严格保护的区域"⟩
theorem rule_b3316b2921b1_3 (e : Review) :
    assess check_b3316b2921b1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b3316b2921b1_3.term = .yes ∧
      ((e.description check_b3316b2921b1_3.meaning = .yes ∧ e.usage check_b3316b2921b1_3.term = .no) ∨
       (e.description check_b3316b2921b1_3.meaning = .no ∧ e.usage check_b3316b2921b1_3.term = .yes)) :=
  conflict_iff check_b3316b2921b1_3 e
example : tests check_b3316b2921b1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第三条（节选）　本条例所称生态环境教育，是指以生态环境保护意识、生态道德、生态环境法治、生态环境科普知识为主要内容，培养生态环境保护技能、树立生态价值观的教育活动。
地方用语在完整释义下的个案归类
-/
def check_7edd445f21b1_3 : Rule :=
  ⟨"生态环境教育", "以生态环境保护意识、生态道德、生态环境法治、生态环境科普知识为主要内容，培养生态环境保护技能、树立生态价值观的教育活动"⟩
theorem rule_7edd445f21b1_3 (e : Review) :
    assess check_7edd445f21b1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7edd445f21b1_3.term = .yes ∧
      ((e.description check_7edd445f21b1_3.meaning = .yes ∧ e.usage check_7edd445f21b1_3.term = .no) ∨
       (e.description check_7edd445f21b1_3.meaning = .no ∧ e.usage check_7edd445f21b1_3.term = .yes)) :=
  conflict_iff check_7edd445f21b1_3 e
example : tests check_7edd445f21b1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三条（节选）　本条例所称畜禽，是指人工饲养的猪、牛、羊、鸡、鸭、鹅等家畜和家禽。
地方用语在完整释义下的个案归类
-/
def check_1c587638c036_3 : Rule :=
  ⟨"畜禽", "人工饲养的猪、牛、羊、鸡、鸭、鹅等家畜和家禽"⟩
theorem rule_1c587638c036_3 (e : Review) :
    assess check_1c587638c036_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1c587638c036_3.term = .yes ∧
      ((e.description check_1c587638c036_3.meaning = .yes ∧ e.usage check_1c587638c036_3.term = .no) ∨
       (e.description check_1c587638c036_3.meaning = .no ∧ e.usage check_1c587638c036_3.term = .yes)) :=
  conflict_iff check_1c587638c036_3 e
example : tests check_1c587638c036_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三条（节选）　本条例所称贺兰山东麓葡萄酒产区（以下简称产区），是指国家认定的贺兰山东麓葡萄酒地理标志产品保护产地范围。
地方用语在完整释义下的个案归类
-/
def check_c53e3c463fea_3 : Rule :=
  ⟨"贺兰山东麓葡萄酒产区（以下简称产区）", "国家认定的贺兰山东麓葡萄酒地理标志产品保护产地范围"⟩
theorem rule_c53e3c463fea_3 (e : Review) :
    assess check_c53e3c463fea_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c53e3c463fea_3.term = .yes ∧
      ((e.description check_c53e3c463fea_3.meaning = .yes ∧ e.usage check_c53e3c463fea_3.term = .no) ∨
       (e.description check_c53e3c463fea_3.meaning = .no ∧ e.usage check_c53e3c463fea_3.term = .yes)) :=
  conflict_iff check_c53e3c463fea_3 e
example : tests check_c53e3c463fea_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
