import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五十二条（节选）　水表应当由具有法定资质的计量检测机构检验合格，并按照周期进行检定。
并列行为核对
-/
def check_dd076b7da067_52 : Rule := ⟨"水表", "由具有法定资质的计量检测机构检验合格", .none, "按照周期进行检定"⟩
theorem rule_dd076b7da067_52 (e : Evidence) :
    review check_dd076b7da067_52 e = .met ↔ fulfilled check_dd076b7da067_52 e :=
  met_iff check_dd076b7da067_52 e
example : tests check_dd076b7da067_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五十九条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具体征求意见情况。
并列行为核对
-/
def check_4bcc27febdad_59 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具体征求意见情况"⟩
theorem rule_4bcc27febdad_59 (e : Evidence) :
    review check_4bcc27febdad_59 e = .met ↔ fulfilled check_4bcc27febdad_59 e :=
  met_iff check_4bcc27febdad_59 e
example : tests check_4bcc27febdad_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第九条（节选）　外埠房地产开发企业在我市从事房地产开发经营，必须到市房产、工商行政管理部门审核登记，并接受监督管理。
并列行为核对
-/
def check_8b7e46a3ca14_9 : Rule := ⟨"外埠房地产开发企业在我市从事房地产开发经营，", "到市房产、工商行政管理部门审核登记", .none, "接受监督管理"⟩
theorem rule_8b7e46a3ca14_9 (e : Evidence) :
    review check_8b7e46a3ca14_9 e = .met ↔ fulfilled check_8b7e46a3ca14_9 e :=
  met_iff check_8b7e46a3ca14_9 e
example : tests check_8b7e46a3ca14_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十五条（节选）　在城市的公共绿地内开设商业、服务摊点的，应当持市场监督管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的规定。
并列行为核对
-/
def check_fb6ea4ccd338_25 : Rule := ⟨"在城市的公共绿地内开设商业、服务摊点的，", "持市场监督管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动", .none, "遵守公共绿地和市场监督管理的规定"⟩
theorem rule_fb6ea4ccd338_25 (e : Evidence) :
    review check_fb6ea4ccd338_25 e = .met ↔ fulfilled check_fb6ea4ccd338_25 e :=
  met_iff check_fb6ea4ccd338_25 e
example : tests check_fb6ea4ccd338_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十三条（节选）　从事石材加工等活动，应当设置封闭车间，并采取洒水、喷淋等防尘措施，
并列行为核对
-/
def check_c5a1cc5473a8_33 : Rule := ⟨"从事石材加工等活动，", "设置封闭车间", .none, "采取洒水、喷淋等防尘措施"⟩
theorem rule_c5a1cc5473a8_33 (e : Evidence) :
    review check_c5a1cc5473a8_33 e = .met ↔ fulfilled check_c5a1cc5473a8_33 e :=
  met_iff check_c5a1cc5473a8_33 e
example : tests check_c5a1cc5473a8_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十六条（节选）　承担市政设施的勘察、设计、施工、监理单位，应当具有相应的资质等级，并严格执行国家和自治区相关技术规范和标准。
并列行为核对
-/
def check_2adbdcce9b70_16 : Rule := ⟨"承担市政设施的勘察、设计、施工、监理单位，", "具有相应的资质等级", .none, "严格执行国家和自治区相关技术规范和标准"⟩
theorem rule_2adbdcce9b70_16 (e : Evidence) :
    review check_2adbdcce9b70_16 e = .met ↔ fulfilled check_2adbdcce9b70_16 e :=
  met_iff check_2adbdcce9b70_16 e
example : tests check_2adbdcce9b70_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十三条（节选）　在城市桥涵上应当设置载重、限高等标志，并符合有关技术标准，
并列行为核对
-/
def check_2adbdcce9b70_43 : Rule := ⟨"在城市桥涵上", "设置载重、限高等标志", .none, "符合有关技术标准"⟩
theorem rule_2adbdcce9b70_43 (e : Evidence) :
    review check_2adbdcce9b70_43 e = .met ↔ fulfilled check_2adbdcce9b70_43 e :=
  met_iff check_2adbdcce9b70_43 e
example : tests check_2adbdcce9b70_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第六十二条（节选）　因事故造成城市照明设施损坏的，应当保护事故现场，防止事故扩大，并立即通知养护、维修单位进行抢修。
并列时效核对
-/
def check_2adbdcce9b70_62 : Rule := ⟨"因事故造成城市照明设施损坏的，", "保护事故现场，防止事故扩大", .timing "立即", "通知养护、维修单位进行抢修"⟩
theorem rule_2adbdcce9b70_62 (e : Evidence) :
    review check_2adbdcce9b70_62 e = .met ↔ fulfilled check_2adbdcce9b70_62 e :=
  met_iff check_2adbdcce9b70_62 e
example : tests check_2adbdcce9b70_62 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十四条（节选）　市、旗县区人民政府应当积极发展托育、学前教育事业，办好婴幼儿照护服务机构、幼儿园，支持并监督社会组织和个人依法兴办母婴室、婴幼儿照护服务机构、幼儿园。
并列行为核对
-/
def check_99d6c6655cee_34 : Rule := ⟨"市、旗县区人民政府", "积极发展托育、学前教育事业，办好婴幼儿照护服务机构、幼儿园，支持", .none, "监督社会组织和个人依法兴办母婴室、婴幼儿照护服务机构、幼儿园"⟩
theorem rule_99d6c6655cee_34 (e : Evidence) :
    review check_99d6c6655cee_34 e = .met ↔ fulfilled check_99d6c6655cee_34 e :=
  met_iff check_99d6c6655cee_34 e
example : tests check_99d6c6655cee_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第二十五条（节选）　财政资金扶持建设的水土保持工程竣工后，水行政主管部门应当按照国家和自治区有关技术规范组织验收，并设立标志，
并列行为核对
-/
def check_c36a0377ffda_25 : Rule := ⟨"财政资金扶持建设的水土保持工程竣工后，水行政主管部门", "按照国家和自治区有关技术规范组织验收", .none, "设立标志"⟩
theorem rule_c36a0377ffda_25 (e : Evidence) :
    review check_c36a0377ffda_25 e = .met ↔ fulfilled check_c36a0377ffda_25 e :=
  met_iff check_c36a0377ffda_25 e
example : tests check_c36a0377ffda_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十二条（节选）　河道整治工程项目的勘察、设计、施工、监理单位和人员，应当具有相应资质和执业资格，并遵守国家和自治区有关技术规范和标准。
并列行为核对
-/
def check_882f73f9d970_12 : Rule := ⟨"河道整治工程项目的勘察、设计、施工、监理单位和人员，", "具有相应资质和执业资格", .none, "遵守国家和自治区有关技术规范和标准"⟩
theorem rule_882f73f9d970_12 (e : Evidence) :
    review check_882f73f9d970_12 e = .met ↔ fulfilled check_882f73f9d970_12 e :=
  met_iff check_882f73f9d970_12 e
example : tests check_882f73f9d970_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十四条（节选）　在蓄滞洪区内建设非防洪建设项目，应当就洪水对建设项目可能产生的影响和建设项目对防洪可能产生的影响作出评价，编制洪水影响评价报告，按照国家、自治区相关要求提出并落实防御措施。
并列行为核对
-/
def check_882f73f9d970_24 : Rule := ⟨"在蓄滞洪区内建设非防洪建设项目，", "就洪水对建设项目可能产生的影响和建设项目对防洪可能产生的影响作出评价，编制洪水影响评价报告，按照国家、自治区相关要求提出", .none, "落实防御措施"⟩
theorem rule_882f73f9d970_24 (e : Evidence) :
    review check_882f73f9d970_24 e = .met ↔ fulfilled check_882f73f9d970_24 e :=
  met_iff check_882f73f9d970_24 e
example : tests check_882f73f9d970_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十条（节选）　市、旗县区人民政府燃气主管部门应当会同应急管理等有关部门和消防救援机构制定燃气事故应急预案，并定期组织演练，
并列时效核对
-/
def check_7ab5320e6888_30 : Rule := ⟨"市、旗县区人民政府燃气主管部门", "会同应急管理等有关部门和消防救援机构制定燃气事故应急预案", .timing "定期", "组织演练"⟩
theorem rule_7ab5320e6888_30 (e : Evidence) :
    review check_7ab5320e6888_30 e = .met ↔ fulfilled check_7ab5320e6888_30 e :=
  met_iff check_7ab5320e6888_30 e
example : tests check_7ab5320e6888_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第二十条（节选）　业主委员会任期届满六十日前，应当组织召开业主大会会议进行业主委员会换届选举，并通知物业项目所在地旗县区人民政府物业行政主管部门和苏木乡镇人民政府、街道办事处派代表参加。
并列行为核对
-/
def check_e2279b50fbf3_20 : Rule := ⟨"业主委员会任期届满六十日前，", "组织召开业主大会会议进行业主委员会换届选举", .none, "通知物业项目所在地旗县区人民政府物业行政主管部门和苏木乡镇人民政府、街道办事处派代表参加"⟩
theorem rule_e2279b50fbf3_20 (e : Evidence) :
    review check_e2279b50fbf3_20 e = .met ↔ fulfilled check_e2279b50fbf3_20 e :=
  met_iff check_e2279b50fbf3_20 e
example : tests check_e2279b50fbf3_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
