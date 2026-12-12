import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十八条（节选）　自贸试验区应当实施促进投资和贸易、金融发展和人才集聚的有关税收激励政策，并按照国家规定进行税收政策试点。
并列行为核对
-/
def check_15853e7aa7af_28 : Rule := ⟨"自贸试验区", "实施促进投资和贸易、金融发展和人才集聚的有关税收激励政策", .none, "按照国家规定进行税收政策试点"⟩
theorem rule_15853e7aa7af_28 (e : Evidence) :
    review check_15853e7aa7af_28 e = .met ↔ fulfilled check_15853e7aa7af_28 e :=
  met_iff check_15853e7aa7af_28 e
example : tests check_15853e7aa7af_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十二条（节选）　人大街道工委组织开展常务委员会交办的监督工作，应当贴近民生、突出重点，综合运用多种监督方式，并加强跟踪监督，
并列行为核对
-/
def check_7fc7232fd51f_12 : Rule := ⟨"人大街道工委组织开展常务委员会交办的监督工作，", "贴近民生、突出重点，综合运用多种监督方式", .none, "加强跟踪监督"⟩
theorem rule_7fc7232fd51f_12 (e : Evidence) :
    review check_7fc7232fd51f_12 e = .met ↔ fulfilled check_7fc7232fd51f_12 e :=
  met_iff check_7fc7232fd51f_12 e
example : tests check_7fc7232fd51f_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十八条（节选）　各级人民政府及其部门为了公共利益需要，依法征收企业的房屋及其他不动产的，应当依照法律、法规规定的程序进行，并给予安置和补偿。
并列行为核对
-/
def check_ee848b5b04cf_18 : Rule := ⟨"各级人民政府及其部门为了公共利益需要，依法征收企业的房屋及其他不动产的，", "依照法律、法规规定的程序进行", .none, "给予安置和补偿"⟩
theorem rule_ee848b5b04cf_18 (e : Evidence) :
    review check_ee848b5b04cf_18 e = .met ↔ fulfilled check_ee848b5b04cf_18 e :=
  met_iff check_ee848b5b04cf_18 e
example : tests check_ee848b5b04cf_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三十一条（节选）　供电企业对受理的符合供电条件的用电申请，应当依据国家有关规定、电网专项规划、用电需求和供电条件等因素，遵循安全、可靠、经济、合理的原则，拟订供电方案，并在规定的期限内与用电申请人签署协议，
并列行为核对
-/
def check_ee428110763c_31 : Rule := ⟨"供电企业对受理的符合供电条件的用电申请，", "依据国家有关规定、电网专项规划、用电需求和供电条件等因素，遵循安全、可靠、经济、合理的原则，拟订供电方案", .none, "在规定的期限内与用电申请人签署协议"⟩
theorem rule_ee428110763c_31 (e : Evidence) :
    review check_ee428110763c_31 e = .met ↔ fulfilled check_ee428110763c_31 e :=
  met_iff check_ee428110763c_31 e
example : tests check_ee428110763c_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十八条（节选）　省海上搜救中心应当组织定期搜集、整理和更新海上搜救资源信息数据并按照规定保存，
并列行为核对
-/
def check_336f6937fc80_18 : Rule := ⟨"省海上搜救中心", "组织定期搜集、整理和更新海上搜救资源信息数据", .none, "按照规定保存"⟩
theorem rule_336f6937fc80_18 (e : Evidence) :
    review check_336f6937fc80_18 e = .met ↔ fulfilled check_336f6937fc80_18 e :=
  met_iff check_336f6937fc80_18 e
example : tests check_336f6937fc80_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十三条（节选）　自公路两侧边沟外缘起算，高速公路八十米范围内广告标牌设施的位置，应当由省人民政府交通主管部门统一规划，并按照有关规定设置。
并列行为核对
-/
def check_98c9515980b5_23 : Rule := ⟨"自公路两侧边沟外缘起算，高速公路八十米范围内广告标牌设施的位置，", "由省人民政府交通主管部门统一规划", .none, "按照有关规定设置"⟩
theorem rule_98c9515980b5_23 (e : Evidence) :
    review check_98c9515980b5_23 e = .met ↔ fulfilled check_98c9515980b5_23 e :=
  met_iff check_98c9515980b5_23 e
example : tests check_98c9515980b5_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十九条（节选）　收费站必须悬挂省人民政府交通主管部门统一监制的收费站站牌、标牌，并公布审批机关、收费单位、收费标准、收费起止年限、监督电话等内容。
并列行为核对
-/
def check_98c9515980b5_39 : Rule := ⟨"收费站", "悬挂省人民政府交通主管部门统一监制的收费站站牌、标牌", .none, "公布审批机关、收费单位、收费标准、收费起止年限、监督电话等内容"⟩
theorem rule_98c9515980b5_39 (e : Evidence) :
    review check_98c9515980b5_39 e = .met ↔ fulfilled check_98c9515980b5_39 e :=
  met_iff check_98c9515980b5_39 e
example : tests check_98c9515980b5_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第二十条（节选）　改建、迁移农村供水工程公共设施设备，应当征得供水单位同意，并采取措施确保正常供水。
并列行为核对
-/
def check_941dbcbe1aaf_20 : Rule := ⟨"改建、迁移农村供水工程公共设施设备，", "征得供水单位同意", .none, "采取措施确保正常供水"⟩
theorem rule_941dbcbe1aaf_20 (e : Evidence) :
    review check_941dbcbe1aaf_20 e = .met ↔ fulfilled check_941dbcbe1aaf_20 e :=
  met_iff check_941dbcbe1aaf_20 e
example : tests check_941dbcbe1aaf_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第十条（节选）　从事化妆品生产应当依法取得化妆品生产许可，并在许可的范围内组织生产。
并列行为核对
-/
def check_da649505dfcc_10 : Rule := ⟨"从事化妆品生产", "依法取得化妆品生产许可", .none, "在许可的范围内组织生产"⟩
theorem rule_da649505dfcc_10 (e : Evidence) :
    review check_da649505dfcc_10 e = .met ↔ fulfilled check_da649505dfcc_10 e :=
  met_iff check_da649505dfcc_10 e
example : tests check_da649505dfcc_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第十四条（节选）　对因保护不力造成历史文化价值受到严重影响的省历史文化名城以及历史文化名镇、历史文化名村、历史文化街区、历史地段，批准机关应当将其列入濒危名单，予以公布，并督促所在地地级以上市、县级人民政府限期采取补救措施，
并列行为核对
-/
def check_4d2c208bd80d_14 : Rule := ⟨"对因保护不力造成历史文化价值受到严重影响的省历史文化名城以及历史文化名镇、历史文化名村、历史文化街区、历史地段，批准机关", "将其列入濒危名单，予以公布", .none, "督促所在地地级以上市、县级人民政府限期采取补救措施"⟩
theorem rule_4d2c208bd80d_14 (e : Evidence) :
    review check_4d2c208bd80d_14 e = .met ↔ fulfilled check_4d2c208bd80d_14 e :=
  met_iff check_4d2c208bd80d_14 e
example : tests check_4d2c208bd80d_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第四十条（节选）　乡镇人民政府每年应当将本级代表建议、批评和意见的办理情况向乡镇人民代表大会主席团报告，并将报告印发次年召开的人民代表大会会议。
并列行为核对
-/
def check_80a74871a5b7_40 : Rule := ⟨"乡镇人民政府每年", "将本级代表建议、批评和意见的办理情况向乡镇人民代表大会主席团报告", .none, "将报告印发次年召开的人民代表大会会议"⟩
theorem rule_80a74871a5b7_40 (e : Evidence) :
    review check_80a74871a5b7_40 e = .met ↔ fulfilled check_80a74871a5b7_40 e :=
  met_iff check_80a74871a5b7_40 e
example : tests check_80a74871a5b7_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十三条（节选）　人民代表大会常务委员会审议人事任免案时，提请机关的正职领导人应当到会作人事任免案说明，并派人听取审议意见，
并列行为核对
-/
def check_a81b6e60a31f_13 : Rule := ⟨"人民代表大会常务委员会审议人事任免案时，提请机关的正职领导人", "到会作人事任免案说明", .none, "派人听取审议意见"⟩
theorem rule_a81b6e60a31f_13 (e : Evidence) :
    review check_a81b6e60a31f_13 e = .met ↔ fulfilled check_a81b6e60a31f_13 e :=
  met_iff check_a81b6e60a31f_13 e
example : tests check_a81b6e60a31f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十二条（节选）　转让预售的商品房项目的，受让方应当享有原预售人对预购人享有的权利，并承担原预售人对预购人所承担的义务。
并列行为核对
-/
def check_104061040fa4_12 : Rule := ⟨"转让预售的商品房项目的，受让方", "享有原预售人对预购人享有的权利", .none, "承担原预售人对预购人所承担的义务"⟩
theorem rule_104061040fa4_12 (e : Evidence) :
    review check_104061040fa4_12 e = .met ↔ fulfilled check_104061040fa4_12 e :=
  met_iff check_104061040fa4_12 e
example : tests check_104061040fa4_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十八条（节选）　预售人委托房地产中介机构代理销售的，应当委托有资格的中介机构代理并出具委托书，
并列行为核对
-/
def check_104061040fa4_18 : Rule := ⟨"预售人委托房地产中介机构代理销售的，", "委托有资格的中介机构代理", .none, "出具委托书"⟩
theorem rule_104061040fa4_18 (e : Evidence) :
    review check_104061040fa4_18 e = .met ↔ fulfilled check_104061040fa4_18 e :=
  met_iff check_104061040fa4_18 e
example : tests check_104061040fa4_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十二条（节选）　征地补偿安置协议签订期限内，个别确实难以达成协议的，县级以上人民政府应当在申请征收土地时如实说明，并做好风险化解工作。
并列行为核对
-/
def check_1495b88b4382_32 : Rule := ⟨"征地补偿安置协议签订期限内，个别确实难以达成协议的，县级以上人民政府", "在申请征收土地时如实说明", .none, "做好风险化解工作"⟩
theorem rule_1495b88b4382_32 (e : Evidence) :
    review check_1495b88b4382_32 e = .met ↔ fulfilled check_1495b88b4382_32 e :=
  met_iff check_1495b88b4382_32 e
example : tests check_1495b88b4382_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第六条（节选）　承担地方志工作任务的国家机关、社会团体、企业事业组织，应当按照所在地人民政府地方志工作规划开展地方志工作，确定机构和人员，接受地方志工作机构的业务指导和监督检查，并对其管理单位的地方志工作进行组织协调与督促检查。
并列行为核对
-/
def check_86e00acbdc40_6 : Rule := ⟨"承担地方志工作任务的国家机关、社会团体、企业事业组织，", "按照所在地人民政府地方志工作规划开展地方志工作，确定机构和人员，接受地方志工作机构的业务指导和监督检查", .none, "对其管理单位的地方志工作进行组织协调与督促检查"⟩
theorem rule_86e00acbdc40_6 (e : Evidence) :
    review check_86e00acbdc40_6 e = .met ↔ fulfilled check_86e00acbdc40_6 e :=
  met_iff check_86e00acbdc40_6 e
example : tests check_86e00acbdc40_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十八条（节选）　向省人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a9ef6a47ad76_28 : Rule := ⟨"向省人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a9ef6a47ad76_28 (e : Evidence) :
    review check_a9ef6a47ad76_28 e = .met ↔ fulfilled check_a9ef6a47ad76_28 e :=
  met_iff check_a9ef6a47ad76_28 e
example : tests check_a9ef6a47ad76_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十一条（节选）　各类专项规划的内容应当相互衔接、符合总体规划，并纳入控制性详细规划。
并列行为核对
-/
def check_af315c3996bd_21 : Rule := ⟨"各类专项规划的内容", "相互衔接、符合总体规划", .none, "纳入控制性详细规划"⟩
theorem rule_af315c3996bd_21 (e : Evidence) :
    review check_af315c3996bd_21 e = .met ↔ fulfilled check_af315c3996bd_21 e :=
  met_iff check_af315c3996bd_21 e
example : tests check_af315c3996bd_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第五十五条（节选）　控制性详细规划应当明确历史文化保护区和历史建筑保护的具体要求，并落实到规划控制指标。
并列行为核对
-/
def check_af315c3996bd_55 : Rule := ⟨"控制性详细规划", "明确历史文化保护区和历史建筑保护的具体要求", .none, "落实到规划控制指标"⟩
theorem rule_af315c3996bd_55 (e : Evidence) :
    review check_af315c3996bd_55 e = .met ↔ fulfilled check_af315c3996bd_55 e :=
  met_iff check_af315c3996bd_55 e
example : tests check_af315c3996bd_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十七条（节选）　控制性详细规划应当将自然风貌的保护要求落实到规划控制指标，并提出保护和恢复自然风貌的措施；
并列行为核对
-/
def check_af315c3996bd_67 : Rule := ⟨"控制性详细规划", "将自然风貌的保护要求落实到规划控制指标", .none, "提出保护和恢复自然风貌的措施"⟩
theorem rule_af315c3996bd_67 (e : Evidence) :
    review check_af315c3996bd_67 e = .met ↔ fulfilled check_af315c3996bd_67 e :=
  met_iff check_af315c3996bd_67 e
example : tests check_af315c3996bd_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十七条（节选）　承租人因使用不当，造成房屋损坏的，应当负责修缮并且支付由此产生的费用。
并列行为核对
-/
def check_82befb60cb79_17 : Rule := ⟨"承租人因使用不当，造成房屋损坏的，", "负责修缮", .none, "支付由此产生的费用"⟩
theorem rule_82befb60cb79_17 (e : Evidence) :
    review check_82befb60cb79_17 e = .met ↔ fulfilled check_82befb60cb79_17 e :=
  met_iff check_82befb60cb79_17 e
example : tests check_82befb60cb79_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第三十二条（节选）　在本省销售的新车，应当符合注册登记地现行执行的国家机动车大气污染物排放标准中相应阶段排放限值，并在耐久性期限内稳定达标。
并列行为核对
-/
def check_2365ca7868c5_32 : Rule := ⟨"在本省销售的新车，", "符合注册登记地现行执行的国家机动车大气污染物排放标准中相应阶段排放限值", .none, "在耐久性期限内稳定达标"⟩
theorem rule_2365ca7868c5_32 (e : Evidence) :
    review check_2365ca7868c5_32 e = .met ↔ fulfilled check_2365ca7868c5_32 e :=
  met_iff check_2365ca7868c5_32 e
example : tests check_2365ca7868c5_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十一条（节选）　用人单位破产、解散的，管理人、清算组应当通知参保地社会保险费征收机构和社会保险经办机构，并依法清偿失业保险费及滞纳金。
并列依据核对
-/
def check_9a248f14b8e5_11 : Rule := ⟨"用人单位破产、解散的，管理人、清算组", "通知参保地社会保险费征收机构和社会保险经办机构", .legalBasis "依法", "清偿失业保险费及滞纳金"⟩
theorem rule_9a248f14b8e5_11 (e : Evidence) :
    review check_9a248f14b8e5_11 e = .met ↔ fulfilled check_9a248f14b8e5_11 e :=
  met_iff check_9a248f14b8e5_11 e
example : tests check_9a248f14b8e5_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第三十二条（节选）　为安全生产工作和职业卫生提供服务的机构开展安全生产检测、检验、认证、评价、评估、教育培训、咨询等活动，应当依法取得相应的资质，并对其作出的结果负责。
并列行为核对
-/
def check_030df7071791_32 : Rule := ⟨"为安全生产工作和职业卫生提供服务的机构开展安全生产检测、检验、认证、评价、评估、教育培训、咨询等活动，", "依法取得相应的资质", .none, "对其作出的结果负责"⟩
theorem rule_030df7071791_32 (e : Evidence) :
    review check_030df7071791_32 e = .met ↔ fulfilled check_030df7071791_32 e :=
  met_iff check_030df7071791_32 e
example : tests check_030df7071791_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十一条（节选）　安全生产监督管理部门和其他监管部门应当设立专门的值班室和值班电话，实行二十四小时值班制度，并向社会公布值班电话，
并列公开核对
-/
def check_030df7071791_41 : Rule := ⟨"安全生产监督管理部门和其他监管部门", "设立专门的值班室和值班电话，实行二十四小时值班制度", .audience "向社会", "公布值班电话"⟩
theorem rule_030df7071791_41 (e : Evidence) :
    review check_030df7071791_41 e = .met ↔ fulfilled check_030df7071791_41 e :=
  met_iff check_030df7071791_41 e
example : tests check_030df7071791_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十七条（节选）　妇女联合会、工会、共产主义青年团、残疾人联合会应当发挥基层维权站点、维权热线和网络等维权平台的作用，为家庭暴力受害人提供法律、婚姻、家庭、心理等方面的咨询，并受理有关家庭暴力的投诉。
并列行为核对
-/
def check_ba712d508c39_37 : Rule := ⟨"妇女联合会、工会、共产主义青年团、残疾人联合会", "发挥基层维权站点、维权热线和网络等维权平台的作用，为家庭暴力受害人提供法律、婚姻、家庭、心理等方面的咨询", .none, "受理有关家庭暴力的投诉"⟩
theorem rule_ba712d508c39_37 (e : Evidence) :
    review check_ba712d508c39_37 e = .met ↔ fulfilled check_ba712d508c39_37 e :=
  met_iff check_ba712d508c39_37 e
example : tests check_ba712d508c39_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十二条（节选）　临时庇护场所应当依法及时接收家庭暴力受害人，根据性别、年龄实行分类分区救助，妥善安排食宿等临时救助服务并做好隐私保护工作；
并列行为核对
-/
def check_ba712d508c39_42 : Rule := ⟨"临时庇护场所", "依法及时接收家庭暴力受害人，根据性别、年龄实行分类分区救助，妥善安排食宿等临时救助服务", .none, "做好隐私保护工作"⟩
theorem rule_ba712d508c39_42 (e : Evidence) :
    review check_ba712d508c39_42 e = .met ↔ fulfilled check_ba712d508c39_42 e :=
  met_iff check_ba712d508c39_42 e
example : tests check_ba712d508c39_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十一条（节选）　各级人民代表大会的代表中，应当保证有适当数量的妇女代表，并按照国家规定，
并列行为核对
-/
def check_085a7ebd5578_11 : Rule := ⟨"各级人民代表大会的代表中，", "保证有适当数量的妇女代表", .none, "按照国家规定"⟩
theorem rule_085a7ebd5578_11 (e : Evidence) :
    review check_085a7ebd5578_11 e = .met ↔ fulfilled check_085a7ebd5578_11 e :=
  met_iff check_085a7ebd5578_11 e
example : tests check_085a7ebd5578_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十二条（节选）　律师事务所变更组织形式的，应当依法处理业务衔接、人员安排、资产处置、债务承担等事务，并对章程、合伙协议作出相应修改，
并列行为核对
-/
def check_3f7309f9e04f_12 : Rule := ⟨"律师事务所变更组织形式的，", "依法处理业务衔接、人员安排、资产处置、债务承担等事务", .none, "对章程、合伙协议作出相应修改"⟩
theorem rule_3f7309f9e04f_12 (e : Evidence) :
    review check_3f7309f9e04f_12 e = .met ↔ fulfilled check_3f7309f9e04f_12 e :=
  met_iff check_3f7309f9e04f_12 e
example : tests check_3f7309f9e04f_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十条（节选）　村务档案管理应当遵照法律、法规有关规定执行，并做到真实、准确、完整、规范。
并列行为核对
-/
def check_232e4e643036_40 : Rule := ⟨"村务档案管理", "遵照法律、法规有关规定执行", .none, "做到真实、准确、完整、规范"⟩
theorem rule_232e4e643036_40 (e : Evidence) :
    review check_232e4e643036_40 e = .met ↔ fulfilled check_232e4e643036_40 e :=
  met_iff check_232e4e643036_40 e
example : tests check_232e4e643036_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十五条（节选）　编制土地利用总体规划、城乡规划等规划，应当充分考虑水资源综合规划、专业规划确定的主要目标，并统筹安排水工程建设用地。
并列行为核对
-/
def check_f60d1610963a_15 : Rule := ⟨"编制土地利用总体规划、城乡规划等规划，", "充分考虑水资源综合规划、专业规划确定的主要目标", .none, "统筹安排水工程建设用地"⟩
theorem rule_f60d1610963a_15 (e : Evidence) :
    review check_f60d1610963a_15 e = .met ↔ fulfilled check_f60d1610963a_15 e :=
  met_iff check_f60d1610963a_15 e
example : tests check_f60d1610963a_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十九条（节选）　市场、商场的商品交易存在以量值作为结算依据的，其主办者应当在显著位置设置无偿使用的符合要求的公平秤、公平尺等计量器具，组织市场、商场内经营者使用的计量器具的周期送检工作，并配合计量行政主管部门做好计量监督管理工作。
并列行为核对
-/
def check_ee598fe0c04e_29 : Rule := ⟨"市场、商场的商品交易存在以量值作为结算依据的，其主办者", "在显著位置设置无偿使用的符合要求的公平秤、公平尺等计量器具，组织市场、商场内经营者使用的计量器具的周期送检工作", .none, "配合计量行政主管部门做好计量监督管理工作"⟩
theorem rule_ee598fe0c04e_29 (e : Evidence) :
    review check_ee598fe0c04e_29 e = .met ↔ fulfilled check_ee598fe0c04e_29 e :=
  met_iff check_ee598fe0c04e_29 e
example : tests check_ee598fe0c04e_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当广泛宣传报道规划纲要及其实施情况，并配合有关单位依法公开相关信息。
并列行为核对
-/
def check_7ac62ae1d96d_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", "广泛宣传报道规划纲要及其实施情况", .none, "配合有关单位依法公开相关信息"⟩
theorem rule_7ac62ae1d96d_7 (e : Evidence) :
    review check_7ac62ae1d96d_7 e = .met ↔ fulfilled check_7ac62ae1d96d_7 e :=
  met_iff check_7ac62ae1d96d_7 e
example : tests check_7ac62ae1d96d_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十四条（节选）　在有清真饮食习惯的少数民族人口较多的城市，当地人民政府应当统筹规划并支持兴办必要的清真饮食服务行业。
并列行为核对
-/
def check_6476eff2df5f_24 : Rule := ⟨"在有清真饮食习惯的少数民族人口较多的城市，当地人民政府", "统筹规划", .none, "支持兴办必要的清真饮食服务行业"⟩
theorem rule_6476eff2df5f_24 (e : Evidence) :
    review check_6476eff2df5f_24 e = .met ↔ fulfilled check_6476eff2df5f_24 e :=
  met_iff check_6476eff2df5f_24 e
example : tests check_6476eff2df5f_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第九条（节选）　无线电主管部门依法采取招标、拍卖方式实施无线电频率使用许可的，应当统筹兼顾社会和经济效益，合理规定并向社会公布招标、拍卖的准入条件、拍卖底价、竞标拍卖规则和方式。
并列公开核对
-/
def check_ef99b9ac4dbb_9 : Rule := ⟨"无线电主管部门依法采取招标、拍卖方式实施无线电频率使用许可的，", "统筹兼顾社会和经济效益，合理规定", .audience "向社会", "公布招标、拍卖的准入条件、拍卖底价、竞标拍卖规则和方式"⟩
theorem rule_ef99b9ac4dbb_9 (e : Evidence) :
    review check_ef99b9ac4dbb_9 e = .met ↔ fulfilled check_ef99b9ac4dbb_9 e :=
  met_iff check_ef99b9ac4dbb_9 e
example : tests check_ef99b9ac4dbb_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十五条（节选）　无线电主管部门应当会同发展改革、自然资源、生态环境等有关部门，根据全省无线电管理技术设施建设规划，明确固定无线电监测台（站）的布局和保护要求，并依法纳入当地国土空间规划。
并列依据核对
-/
def check_ef99b9ac4dbb_25 : Rule := ⟨"无线电主管部门", "会同发展改革、自然资源、生态环境等有关部门，根据全省无线电管理技术设施建设规划，明确固定无线电监测台（站）的布局和保护要求", .legalBasis "依法", "纳入当地国土空间规划"⟩
theorem rule_ef99b9ac4dbb_25 (e : Evidence) :
    review check_ef99b9ac4dbb_25 e = .met ↔ fulfilled check_ef99b9ac4dbb_25 e :=
  met_iff check_ef99b9ac4dbb_25 e
example : tests check_ef99b9ac4dbb_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十四条（节选）　文艺、体育和特种工艺等单位根据国家有关规定招收未成年人的，应当采取有效措施，保护其身心健康，并保证其完成义务教育。
并列行为核对
-/
def check_a2efe1393b67_34 : Rule := ⟨"文艺、体育和特种工艺等单位根据国家有关规定招收未成年人的，", "采取有效措施，保护其身心健康", .none, "保证其完成义务教育"⟩
theorem rule_a2efe1393b67_34 (e : Evidence) :
    review check_a2efe1393b67_34 e = .met ↔ fulfilled check_a2efe1393b67_34 e :=
  met_iff check_a2efe1393b67_34 e
example : tests check_a2efe1393b67_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第五条（节选）　对新车提前执行国家阶段性机动车排放标准的，省人民政府应当提前向社会公告并采取措施保障相配套的车用燃料的供应，
并列行为核对
-/
def check_648788fd1c7e_5 : Rule := ⟨"对新车提前执行国家阶段性机动车排放标准的，省人民政府", "提前向社会公告", .none, "采取措施保障相配套的车用燃料的供应"⟩
theorem rule_648788fd1c7e_5 (e : Evidence) :
    review check_648788fd1c7e_5 e = .met ↔ fulfilled check_648788fd1c7e_5 e :=
  met_iff check_648788fd1c7e_5 e
example : tests check_648788fd1c7e_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第二十三条（节选）　瓶装气体销售单位应当销售取得气瓶充装许可的单位充装的瓶装气体，并对其销售的瓶装气体质量依法承担责任，
并列行为核对
-/
def check_77abbe477540_23 : Rule := ⟨"瓶装气体销售单位", "销售取得气瓶充装许可的单位充装的瓶装气体", .none, "对其销售的瓶装气体质量依法承担责任"⟩
theorem rule_77abbe477540_23 (e : Evidence) :
    review check_77abbe477540_23 e = .met ↔ fulfilled check_77abbe477540_23 e :=
  met_iff check_77abbe477540_23 e
example : tests check_77abbe477540_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第六条（节选）　单位和个人对其生产建设活动的水土保持工作负责，应当采取有效措施预防和治理水土流失，并依法承担补偿、赔偿责任。
并列依据核对
-/
def check_ffbf3ebc24fb_6 : Rule := ⟨"单位和个人对其生产建设活动的水土保持工作负责，", "采取有效措施预防和治理水土流失", .legalBasis "依法", "承担补偿、赔偿责任"⟩
theorem rule_ffbf3ebc24fb_6 (e : Evidence) :
    review check_ffbf3ebc24fb_6 e = .met ↔ fulfilled check_ffbf3ebc24fb_6 e :=
  met_iff check_ffbf3ebc24fb_6 e
example : tests check_ffbf3ebc24fb_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三十三条（节选）　在水土流失重点预防区和重点治理区，上一级人民政府应当对下一级人民政府水土流失防治目标、任务的完成情况进行考核，并将考核结果纳入被考核人民政府主要负责人综合考核评价内容，
并列行为核对
-/
def check_ffbf3ebc24fb_33 : Rule := ⟨"在水土流失重点预防区和重点治理区，上一级人民政府", "对下一级人民政府水土流失防治目标、任务的完成情况进行考核", .none, "将考核结果纳入被考核人民政府主要负责人综合考核评价内容"⟩
theorem rule_ffbf3ebc24fb_33 (e : Evidence) :
    review check_ffbf3ebc24fb_33 e = .met ↔ fulfilled check_ffbf3ebc24fb_33 e :=
  met_iff check_ffbf3ebc24fb_33 e
example : tests check_ffbf3ebc24fb_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十一条（节选）　开发利用河口滩涂，应当向有管辖权的水行政主管部门提出申请，并提交可行性研究报告。
并列行为核对
-/
def check_1097b28602ee_11 : Rule := ⟨"开发利用河口滩涂，", "向有管辖权的水行政主管部门提出申请", .none, "提交可行性研究报告"⟩
theorem rule_1097b28602ee_11 (e : Evidence) :
    review check_1097b28602ee_11 e = .met ↔ fulfilled check_1097b28602ee_11 e :=
  met_iff check_1097b28602ee_11 e
example : tests check_1097b28602ee_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十四条（节选）　省河长制办公室应当制定幸福河湖评价体系，组织开展评价工作，建立幸福河湖名录并实行动态管理。
并列行为核对
-/
def check_acca8ae37184_14 : Rule := ⟨"省河长制办公室", "制定幸福河湖评价体系，组织开展评价工作，建立幸福河湖名录", .none, "实行动态管理"⟩
theorem rule_acca8ae37184_14 (e : Evidence) :
    review check_acca8ae37184_14 e = .met ↔ fulfilled check_acca8ae37184_14 e :=
  met_iff check_acca8ae37184_14 e
example : tests check_acca8ae37184_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第十七条（节选）　河道采砂投标人应当按照招标文件的要求编制并提交投标文件。
并列行为核对
-/
def check_bdb86caab565_17 : Rule := ⟨"河道采砂投标人", "按照招标文件的要求编制", .none, "提交投标文件"⟩
theorem rule_bdb86caab565_17 (e : Evidence) :
    review check_bdb86caab565_17 e = .met ↔ fulfilled check_bdb86caab565_17 e :=
  met_iff check_bdb86caab565_17 e
example : tests check_bdb86caab565_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十九条（节选）　从事测绘活动的单位，应当依法取得测绘行政主管部门颁发的相应等级的测绘资质证书，并在资质等级许可的范围内从事测绘活动。
并列行为核对
-/
def check_ba3a17fc959b_19 : Rule := ⟨"从事测绘活动的单位，", "依法取得测绘行政主管部门颁发的相应等级的测绘资质证书", .none, "在资质等级许可的范围内从事测绘活动"⟩
theorem rule_ba3a17fc959b_19 (e : Evidence) :
    review check_ba3a17fc959b_19 e = .met ↔ fulfilled check_ba3a17fc959b_19 e :=
  met_iff check_ba3a17fc959b_19 e
example : tests check_ba3a17fc959b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第四十二条（节选）　建设永久性测量标志的单位，应当对测量标志设立明显的标记，并向当地测绘行政主管部门备案。
并列行为核对
-/
def check_ba3a17fc959b_42 : Rule := ⟨"建设永久性测量标志的单位，", "对测量标志设立明显的标记", .none, "向当地测绘行政主管部门备案"⟩
theorem rule_ba3a17fc959b_42 (e : Evidence) :
    review check_ba3a17fc959b_42 e = .met ↔ fulfilled check_ba3a17fc959b_42 e :=
  met_iff check_ba3a17fc959b_42 e
example : tests check_ba3a17fc959b_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第四条（节选）　海域使用必须符合海洋功能区划，并实行统一规划，
并列行为核对
-/
def check_fc170a2f30e4_4 : Rule := ⟨"海域使用", "符合海洋功能区划", .none, "实行统一规划"⟩
theorem rule_fc170a2f30e4_4 (e : Evidence) :
    review check_fc170a2f30e4_4 e = .met ↔ fulfilled check_fc170a2f30e4_4 e :=
  met_iff check_fc170a2f30e4_4 e
example : tests check_fc170a2f30e4_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十四条（节选）　暂扣的工具应当妥善保存，并在当事人接受处理后立即返还；
并列行为核对
-/
def check_fc170a2f30e4_34 : Rule := ⟨"暂扣的工具", "妥善保存", .none, "在当事人接受处理后立即返还"⟩
theorem rule_fc170a2f30e4_34 (e : Evidence) :
    review check_fc170a2f30e4_34 e = .met ↔ fulfilled check_fc170a2f30e4_34 e :=
  met_iff check_fc170a2f30e4_34 e
example : tests check_fc170a2f30e4_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十条（节选）　合作区应当根据国家、省、深圳市产业发展政策提出产业发展重点，建立项目管理、评价制度，实施动态管理，并向社会公布。
并列公开核对
-/
def check_4b047e1ff6a9_20 : Rule := ⟨"合作区", "根据国家、省、深圳市产业发展政策提出产业发展重点，建立项目管理、评价制度，实施动态管理", .audience "向社会", "公布"⟩
theorem rule_4b047e1ff6a9_20 (e : Evidence) :
    review check_4b047e1ff6a9_20 e = .met ↔ fulfilled check_4b047e1ff6a9_20 e :=
  met_iff check_4b047e1ff6a9_20 e
example : tests check_4b047e1ff6a9_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第六条（节选）　编制港口规划应当组织专家论证，并依法进行环境影响评价。
并列依据核对
-/
def check_5cb5fa1f73a2_6 : Rule := ⟨"编制港口规划", "组织专家论证", .legalBasis "依法", "进行环境影响评价"⟩
theorem rule_5cb5fa1f73a2_6 (e : Evidence) :
    review check_5cb5fa1f73a2_6 e = .met ↔ fulfilled check_5cb5fa1f73a2_6 e :=
  met_iff check_5cb5fa1f73a2_6 e
example : tests check_5cb5fa1f73a2_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十四条（节选）　建立湿地自然保护区、湿地公园，设立湿地保护小区，应当征求当地居民和利益关联方的意见，并组织评估论证。
并列行为核对
-/
def check_282842e0aa2d_24 : Rule := ⟨"建立湿地自然保护区、湿地公园，设立湿地保护小区，", "征求当地居民和利益关联方的意见", .none, "组织评估论证"⟩
theorem rule_282842e0aa2d_24 (e : Evidence) :
    review check_282842e0aa2d_24 e = .met ↔ fulfilled check_282842e0aa2d_24 e :=
  met_iff check_282842e0aa2d_24 e
example : tests check_282842e0aa2d_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十九条（节选）　召开业主大会会议，应当于会议召开十五日前将会议时间、地点、议题和议程在物业管理区域的显著位置公告，并书面通知全体业主。
并列方式核对
-/
def check_ed8512bba398_19 : Rule := ⟨"召开业主大会会议，", "于会议召开十五日前将会议时间、地点、议题和议程在物业管理区域的显著位置公告", .form "书面", "通知全体业主"⟩
theorem rule_ed8512bba398_19 (e : Evidence) :
    review check_ed8512bba398_19 e = .met ↔ fulfilled check_ed8512bba398_19 e :=
  met_iff check_ed8512bba398_19 e
example : tests check_ed8512bba398_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第四十八条（节选）　物业管理区域内，供水、供电、供气、通信、有线电视等单位应当服务到最终用户，并向最终用户收取有关费用。
并列行为核对
-/
def check_ed8512bba398_48 : Rule := ⟨"物业管理区域内，供水、供电、供气、通信、有线电视等单位", "服务到最终用户", .none, "向最终用户收取有关费用"⟩
theorem rule_ed8512bba398_48 (e : Evidence) :
    review check_ed8512bba398_48 e = .met ↔ fulfilled check_ed8512bba398_48 e :=
  met_iff check_ed8512bba398_48 e
example : tests check_ed8512bba398_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十二条（节选）　从事特种设备活动的单位，应当按照国家有关规定聘用取得相应资格的人员从事特种设备的安全管理、作业、检验、检测工作，并对其进行安全教育和技能培训。
并列行为核对
-/
def check_ecbb29321be5_12 : Rule := ⟨"从事特种设备活动的单位，", "按照国家有关规定聘用取得相应资格的人员从事特种设备的安全管理、作业、检验、检测工作", .none, "对其进行安全教育和技能培训"⟩
theorem rule_ecbb29321be5_12 (e : Evidence) :
    review check_ecbb29321be5_12 e = .met ↔ fulfilled check_ecbb29321be5_12 e :=
  met_iff check_ecbb29321be5_12 e
example : tests check_ecbb29321be5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第三十五条（节选）　特种设备检验、检测机构和检验、检测人员应当按照有关安全技术规范、标准和经核准的检验、检测范围，独立进行检验、检测工作，客观、公正、及时地出具检验、检测和鉴定报告，并对检验、检测结果和鉴定结论负责。
并列行为核对
-/
def check_ecbb29321be5_35 : Rule := ⟨"特种设备检验、检测机构和检验、检测人员", "按照有关安全技术规范、标准和经核准的检验、检测范围，独立进行检验、检测工作，客观、公正、及时地出具检验、检测和鉴定报告", .none, "对检验、检测结果和鉴定结论负责"⟩
theorem rule_ecbb29321be5_35 (e : Evidence) :
    review check_ecbb29321be5_35 e = .met ↔ fulfilled check_ecbb29321be5_35 e :=
  met_iff check_ecbb29321be5_35 e
example : tests check_ecbb29321be5_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十八条（节选）　受委托的机构应当对修复工程内容的落实、设施的建设和运行、污染物排放及其生态环境影响、风险防范措施的落实等情况进行全过程监理，在修复完工时出具环境监理报告，并对报告负责。
并列行为核对
-/
def check_64dad8361302_18 : Rule := ⟨"受委托的机构", "对修复工程内容的落实、设施的建设和运行、污染物排放及其生态环境影响、风险防范措施的落实等情况进行全过程监理，在修复完工时出具环境监理报告", .none, "对报告负责"⟩
theorem rule_64dad8361302_18 (e : Evidence) :
    review check_64dad8361302_18 e = .met ↔ fulfilled check_64dad8361302_18 e :=
  met_iff check_64dad8361302_18 e
example : tests check_64dad8361302_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十四条（节选）　参与救灾的志愿者组织和志愿者应当到受灾地区人民政府设立的志愿服务机构登记报到，并在当地人民政府及其指定的志愿者组织的统一指挥和协调下，
并列行为核对
-/
def check_2602c837660d_14 : Rule := ⟨"参与救灾的志愿者组织和志愿者", "到受灾地区人民政府设立的志愿服务机构登记报到", .none, "在当地人民政府及其指定的志愿者组织的统一指挥和协调下"⟩
theorem rule_2602c837660d_14 (e : Evidence) :
    review check_2602c837660d_14 e = .met ↔ fulfilled check_2602c837660d_14 e :=
  met_iff check_2602c837660d_14 e
example : tests check_2602c837660d_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第二十一条（节选）　开展专项监督应当按照对监督事项立项、制定监督工作方案并组织实施、向本级人民政府报告监督结果等程序进行。
并列行为核对
-/
def check_c63a87e21e80_21 : Rule := ⟨"开展专项监督", "按照对监督事项立项、制定监督工作方案", .none, "组织实施、向本级人民政府报告监督结果等程序进行"⟩
theorem rule_c63a87e21e80_21 (e : Evidence) :
    review check_c63a87e21e80_21 e = .met ↔ fulfilled check_c63a87e21e80_21 e :=
  met_iff check_c63a87e21e80_21 e
example : tests check_c63a87e21e80_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十七条（节选）　行政执法主体应当根据本地区经济社会发展实际，依法细化和量化本单位行政处罚、行政许可、行政强制、行政征收等的裁量标准，明确适用条件和决定程序，并向社会公开。
并列公开核对
-/
def check_42a641fe546f_17 : Rule := ⟨"行政执法主体", "根据本地区经济社会发展实际，依法细化和量化本单位行政处罚、行政许可、行政强制、行政征收等的裁量标准，明确适用条件和决定程序", .audience "向社会", "公开"⟩
theorem rule_42a641fe546f_17 (e : Evidence) :
    review check_42a641fe546f_17 e = .met ↔ fulfilled check_42a641fe546f_17 e :=
  met_iff check_42a641fe546f_17 e
example : tests check_42a641fe546f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十条（节选）　托运危险货物的应当委托具有道路危险货物运输资质的企业承运，并向承运人提供与托运危险货物一致的安全技术说明书和安全标签。
并列行为核对
-/
def check_853061e5b1f4_20 : Rule := ⟨"托运危险货物的", "委托具有道路危险货物运输资质的企业承运", .none, "向承运人提供与托运危险货物一致的安全技术说明书和安全标签"⟩
theorem rule_853061e5b1f4_20 (e : Evidence) :
    review check_853061e5b1f4_20 e = .met ↔ fulfilled check_853061e5b1f4_20 e :=
  met_iff check_853061e5b1f4_20 e
example : tests check_853061e5b1f4_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十一条（节选）　餐饮服务提供者应当加强食品原料控制，建立进货查验记录制度，并保存相关凭证。
并列行为核对
-/
def check_325032f06bc0_31 : Rule := ⟨"餐饮服务提供者", "加强食品原料控制，建立进货查验记录制度", .none, "保存相关凭证"⟩
theorem rule_325032f06bc0_31 (e : Evidence) :
    review check_325032f06bc0_31 e = .met ↔ fulfilled check_325032f06bc0_31 e :=
  met_iff check_325032f06bc0_31 e
example : tests check_325032f06bc0_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第二十三条（节选）　从事地震安全性评价工作的单位应当具备相应的资质，向评价项目所在地地震工作主管部门备案并接受其管理和监督。
并列行为核对
-/
def check_eb38f7e91d65_23 : Rule := ⟨"从事地震安全性评价工作的单位", "具备相应的资质，向评价项目所在地地震工作主管部门备案", .none, "接受其管理和监督"⟩
theorem rule_eb38f7e91d65_23 (e : Evidence) :
    review check_eb38f7e91d65_23 e = .met ↔ fulfilled check_eb38f7e91d65_23 e :=
  met_iff check_eb38f7e91d65_23 e
example : tests check_eb38f7e91d65_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第十八条（节选）　委托方对委托生产的食品安全承担法律责任，受托方应当查验委托方的营业执照等相关证明文件，并按照食品安全标准组织生产。
并列行为核对
-/
def check_963e732d8d37_18 : Rule := ⟨"委托方对委托生产的食品安全承担法律责任，受托方", "查验委托方的营业执照等相关证明文件", .none, "按照食品安全标准组织生产"⟩
theorem rule_963e732d8d37_18 (e : Evidence) :
    review check_963e732d8d37_18 e = .met ↔ fulfilled check_963e732d8d37_18 e :=
  met_iff check_963e732d8d37_18 e
example : tests check_963e732d8d37_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十一条（节选）　生产保健食品、特殊医学用途配方食品、婴幼儿配方食品和其他专供特定人群的主辅食品的企业，应当按照良好生产规范的要求建立与所生产食品相适应的生产质量管理体系，每年对该体系的运行情况进行自查，保证其有效运行，并向所在地县级人民政府食品安全监督管理部门提交自查报告。
并列行为核对
-/
def check_963e732d8d37_21 : Rule := ⟨"生产保健食品、特殊医学用途配方食品、婴幼儿配方食品和其他专供特定人群的主辅食品的企业，", "按照良好生产规范的要求建立与所生产食品相适应的生产质量管理体系，每年对该体系的运行情况进行自查，保证其有效运行", .none, "向所在地县级人民政府食品安全监督管理部门提交自查报告"⟩
theorem rule_963e732d8d37_21 (e : Evidence) :
    review check_963e732d8d37_21 e = .met ↔ fulfilled check_963e732d8d37_21 e :=
  met_iff check_963e732d8d37_21 e
example : tests check_963e732d8d37_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十九条（节选）　食品安全风险消除后应当解除控制措施并向社会公布。
并列公开核对
-/
def check_963e732d8d37_49 : Rule := ⟨"食品安全风险消除后", "解除控制措施", .audience "向社会", "公布"⟩
theorem rule_963e732d8d37_49 (e : Evidence) :
    review check_963e732d8d37_49 e = .met ↔ fulfilled check_963e732d8d37_49 e :=
  met_iff check_963e732d8d37_49 e
example : tests check_963e732d8d37_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会团体及其他社会组织应当积极创造条件，提供见习岗位，并向县级以上人民政府人力资源和社会保障主管部门报送见习岗位信息。
并列行为核对
-/
def check_ba9d2c273243_32 : Rule := ⟨"国家机关、企业事业单位、社会团体及其他社会组织", "积极创造条件，提供见习岗位", .none, "向县级以上人民政府人力资源和社会保障主管部门报送见习岗位信息"⟩
theorem rule_ba9d2c273243_32 (e : Evidence) :
    review check_ba9d2c273243_32 e = .met ↔ fulfilled check_ba9d2c273243_32 e :=
  met_iff check_ba9d2c273243_32 e
example : tests check_ba9d2c273243_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
