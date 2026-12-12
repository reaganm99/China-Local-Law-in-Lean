import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十一条（节选）　新开放口岸或者扩大开放口岸的，由市口岸服务部门提请市人民政府按照国家有关规定报国务院审批。
单类引用要求核对
-/
def check_762eb46939fe_11 : Rule :=
  ⟨"新开放口岸或者扩大开放口岸的，由市口岸服务部门提请市人民政府", "按照国家有关规定", .national, none, "报国务院审批"⟩
theorem rule_762eb46939fe_11 (e : Evidence) :
    review check_762eb46939fe_11 e = .conforms ↔ aligned check_762eb46939fe_11 e :=
  aligned_iff check_762eb46939fe_11 e
example : tests check_762eb46939fe_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第三十九条（节选）　江豚、胭脂鱼、松江鲈等国家重点保护的其他珍稀、濒危水生野生动物，按照相关法律、法规的规定实施保护管理。
两类引用要求核对
-/
def check_33c7f98e845e_39 : Rule :=
  ⟨"江豚、胭脂鱼、松江鲈等国家重点保护的其他珍稀、濒危水生野生动物，", "按照相关法律、法规的规定", .laws, (some .regulations), "实施保护管理"⟩
theorem rule_33c7f98e845e_39 (e : Evidence) :
    review check_33c7f98e845e_39 e = .conforms ↔ aligned check_33c7f98e845e_39 e :=
  aligned_iff check_33c7f98e845e_39 e
example : tests check_33c7f98e845e_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十三条（节选）　本市建立推进乡村振兴激励机制，对在乡村振兴促进工作中作出显著贡献的单位和个人，按照国家和本市有关规定给予褒扬和奖励。
两类引用要求核对
-/
def check_94f4eb59eabd_63 : Rule :=
  ⟨"本市建立推进乡村振兴激励机制，对在乡村振兴促进工作中作出显著贡献的单位和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予褒扬和奖励"⟩
theorem rule_94f4eb59eabd_63 (e : Evidence) :
    review check_94f4eb59eabd_63 e = .conforms ↔ aligned check_94f4eb59eabd_63 e :=
  aligned_iff check_94f4eb59eabd_63 e
example : tests check_94f4eb59eabd_63 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十三条（节选）　质量技术监督部门根据国家和本市有关规定组织实施产品质量监督抽查，并定期公布监督抽查结果。
两类引用要求核对
-/
def check_2515c7d45b79_23 : Rule :=
  ⟨"质量技术监督部门", "根据国家和本市有关规定", .national, (some .municipal), "组织实施产品质量监督抽查，并定期公布监督抽查结果"⟩
theorem rule_2515c7d45b79_23 (e : Evidence) :
    review check_2515c7d45b79_23 e = .conforms ↔ aligned check_2515c7d45b79_23 e :=
  aligned_iff check_2515c7d45b79_23 e
example : tests check_2515c7d45b79_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十六条（节选）　本市居民与香港特别行政区居民、澳门特别行政区居民、台湾地区居民、外国人结婚后的生育政策，按照国家有关规定执行。
单类引用要求核对
-/
def check_638d23623fa4_26 : Rule :=
  ⟨"本市居民与香港特别行政区居民、澳门特别行政区居民、台湾地区居民、外国人结婚后的生育政策，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_638d23623fa4_26 (e : Evidence) :
    review check_638d23623fa4_26 e = .conforms ↔ aligned check_638d23623fa4_26 e :=
  aligned_iff check_638d23623fa4_26 e
example : tests check_638d23623fa4_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十一条（节选）　依法生育子女的妇女，按照国家和本市的规定，享受生育保险待遇。
两类引用要求核对
-/
def check_638d23623fa4_41 : Rule :=
  ⟨"依法生育子女的妇女，", "按照国家和本市的规定", .national, (some .municipal), "享受生育保险待遇"⟩
theorem rule_638d23623fa4_41 (e : Evidence) :
    review check_638d23623fa4_41 e = .conforms ↔ aligned check_638d23623fa4_41 e :=
  aligned_iff check_638d23623fa4_41 e
example : tests check_638d23623fa4_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十三条（节选）　依法生育子女的公民，按照本市有关规定报销子女入托儿所、幼儿园的部分托费和管理费。
单类引用要求核对
-/
def check_638d23623fa4_43 : Rule :=
  ⟨"依法生育子女的公民，", "按照本市有关规定", .municipal, none, "报销子女入托儿所、幼儿园的部分托费和管理费"⟩
theorem rule_638d23623fa4_43 (e : Evidence) :
    review check_638d23623fa4_43 e = .conforms ↔ aligned check_638d23623fa4_43 e :=
  aligned_iff check_638d23623fa4_43 e
example : tests check_638d23623fa4_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十六条（节选）　鼓励本市各级国家机关开展优秀人民建议评选并予以表扬，对具有重要价值的建议，按照国家和本市有关规定予以奖励，奖励经费纳入相关工作经费。
两类引用要求核对
-/
def check_0235666387e4_16 : Rule :=
  ⟨"鼓励本市各级国家机关开展优秀人民建议评选并予以表扬，对具有重要价值的建议，", "按照国家和本市有关规定", .national, (some .municipal), "予以奖励，奖励经费纳入相关工作经费"⟩
theorem rule_0235666387e4_16 (e : Evidence) :
    review check_0235666387e4_16 e = .conforms ↔ aligned check_0235666387e4_16 e :=
  aligned_iff check_0235666387e4_16 e
example : tests check_0235666387e4_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十三条（节选）　商业办公、旅馆、厂房、仓储、科研教育等非居住存量房屋改建为保障性租赁住房的，按照国家和本市有关规定实施。
两类引用要求核对
-/
def check_c9246deba8e8_33 : Rule :=
  ⟨"商业办公、旅馆、厂房、仓储、科研教育等非居住存量房屋改建为保障性租赁住房的，", "按照国家和本市有关规定", .national, (some .municipal), "实施"⟩
theorem rule_c9246deba8e8_33 (e : Evidence) :
    review check_c9246deba8e8_33 e = .conforms ↔ aligned check_c9246deba8e8_33 e :=
  aligned_iff check_c9246deba8e8_33 e
example : tests check_c9246deba8e8_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十七条（节选）　试训运动员依照本市有关规定，享受社会保险、就医等方面保障。
单类引用要求核对
-/
def check_5ebc768aea75_27 : Rule :=
  ⟨"试训运动员", "依照本市有关规定", .municipal, none, "享受社会保险、就医等方面保障"⟩
theorem rule_5ebc768aea75_27 (e : Evidence) :
    review check_5ebc768aea75_27 e = .conforms ↔ aligned check_5ebc768aea75_27 e :=
  aligned_iff check_5ebc768aea75_27 e
example : tests check_5ebc768aea75_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十三条（节选）　非居民电力用户对征收差别电价提出异议的，由市电力运行主管部门按照本市有关规定协调处理。
单类引用要求核对
-/
def check_bcdf40d25b74_23 : Rule :=
  ⟨"非居民电力用户对征收差别电价提出异议的，由市电力运行主管部门", "按照本市有关规定", .municipal, none, "协调处理"⟩
theorem rule_bcdf40d25b74_23 (e : Evidence) :
    review check_bcdf40d25b74_23 e = .conforms ↔ aligned check_bcdf40d25b74_23 e :=
  aligned_iff check_bcdf40d25b74_23 e
example : tests check_bcdf40d25b74_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十九条（节选）　在研发机构、高等院校及其所属的具有独立法人资格单位担任领导职务的科技人员，是科技成果的主要完成人或者对科技成果转化做出重要贡献的，按照国家有关规定获得转化收益，并实行公开公示制度。
单类引用要求核对
-/
def check_b064a02fb8d5_39 : Rule :=
  ⟨"在研发机构、高等院校及其所属的具有独立法人资格单位担任领导职务的科技人员，是科技成果的主要完成人或者对科技成果转化做出重要贡献的，", "按照国家有关规定", .national, none, "获得转化收益，并实行公开公示制度"⟩
theorem rule_b064a02fb8d5_39 (e : Evidence) :
    review check_b064a02fb8d5_39 e = .conforms ↔ aligned check_b064a02fb8d5_39 e :=
  aligned_iff check_b064a02fb8d5_39 e
example : tests check_b064a02fb8d5_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十四条（节选）　市人民政府与江苏省、浙江省人民政府按照国家规定，联合制定示范区企业投资项目核准目录。
单类引用要求核对
-/
def check_5179785fa92b_24 : Rule :=
  ⟨"市人民政府与江苏省、浙江省人民政府", "按照国家规定", .national, none, "联合制定示范区企业投资项目核准目录"⟩
theorem rule_5179785fa92b_24 (e : Evidence) :
    review check_5179785fa92b_24 e = .conforms ↔ aligned check_5179785fa92b_24 e :=
  aligned_iff check_5179785fa92b_24 e
example : tests check_5179785fa92b_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第八条（节选）　对工作中表现突出、有显著成绩或者作出突出贡献的辅警，按照国家和本市有关规定给予表彰奖励。
两类引用要求核对
-/
def check_69c4d6e20a33_8 : Rule :=
  ⟨"对工作中表现突出、有显著成绩或者作出突出贡献的辅警，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰奖励"⟩
theorem rule_69c4d6e20a33_8 (e : Evidence) :
    review check_69c4d6e20a33_8 e = .conforms ↔ aligned check_69c4d6e20a33_8 e :=
  aligned_iff check_69c4d6e20a33_8 e
example : tests check_69c4d6e20a33_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十二条（节选）　对辅警因工作需要延长工作时间的，按照国家和本市有关规定，给予相应报酬或者安排补休。
两类引用要求核对
-/
def check_69c4d6e20a33_32 : Rule :=
  ⟨"对辅警因工作需要延长工作时间的，", "按照国家和本市有关规定", .national, (some .municipal), "给予相应报酬或者安排补休"⟩
theorem rule_69c4d6e20a33_32 (e : Evidence) :
    review check_69c4d6e20a33_32 e = .conforms ↔ aligned check_69c4d6e20a33_32 e :=
  aligned_iff check_69c4d6e20a33_32 e
example : tests check_69c4d6e20a33_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十八条（节选）　本市收费公路实行联网收费，按照国家和本市相关规定建设、运行、维护电子不停车收费系统，保证系统处于良好的技术状态，为通行车辆及人员提供优质服务。
两类引用要求核对
-/
def check_a738fb39af4d_58 : Rule :=
  ⟨"本市收费公路实行联网收费，", "按照国家和本市相关规定", .national, (some .municipal), "建设、运行、维护电子不停车收费系统，保证系统处于良好的技术状态，为通行车辆及人员提供优质服务"⟩
theorem rule_a738fb39af4d_58 (e : Evidence) :
    review check_a738fb39af4d_58 e = .conforms ↔ aligned check_a738fb39af4d_58 e :=
  aligned_iff check_a738fb39af4d_58 e
example : tests check_a738fb39af4d_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十六条（节选）　在公路上开展智能网联汽车道路测试等活动的，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_a738fb39af4d_76 : Rule :=
  ⟨"在公路上开展智能网联汽车道路测试等活动的，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_a738fb39af4d_76 (e : Evidence) :
    review check_a738fb39af4d_76 e = .conforms ↔ aligned check_a738fb39af4d_76 e :=
  aligned_iff check_a738fb39af4d_76 e
example : tests check_a738fb39af4d_76 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第七十五条（节选）　本市按照国家有关规定，实施养老护理员职业技能等级认定，建立统一的养老护理员技能等级序列。
单类引用要求核对
-/
def check_47edc0560861_75 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "实施养老护理员职业技能等级认定，建立统一的养老护理员技能等级序列"⟩
theorem rule_47edc0560861_75 (e : Evidence) :
    review check_47edc0560861_75 e = .conforms ↔ aligned check_47edc0560861_75 e :=
  aligned_iff check_47edc0560861_75 e
example : tests check_47edc0560861_75 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第二十七条（节选）　在农村集体产权制度改革中，因农村集体资产权利人名称变更、资产确权和变更等情形发生的相关税费，按照国家有关规定予以减免。
单类引用要求核对
-/
def check_9bb66f7a66d1_27 : Rule :=
  ⟨"在农村集体产权制度改革中，因农村集体资产权利人名称变更、资产确权和变更等情形发生的相关税费，", "按照国家有关规定", .national, none, "予以减免"⟩
theorem rule_9bb66f7a66d1_27 (e : Evidence) :
    review check_9bb66f7a66d1_27 e = .conforms ↔ aligned check_9bb66f7a66d1_27 e :=
  aligned_iff check_9bb66f7a66d1_27 e
example : tests check_9bb66f7a66d1_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第十五条（节选）　市场管理组织根据国家和本市的有关规定，管理市场内的交易活动。
两类引用要求核对
-/
def check_d51453dc2516_15 : Rule :=
  ⟨"市场管理组织", "根据国家和本市的有关规定", .national, (some .municipal), "管理市场内的交易活动"⟩
theorem rule_d51453dc2516_15 (e : Evidence) :
    review check_d51453dc2516_15 e = .conforms ↔ aligned check_d51453dc2516_15 e :=
  aligned_iff check_d51453dc2516_15 e
example : tests check_d51453dc2516_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第十八条（节选）　举办全国性或者地方性出版物展销活动，应当按照国家有关规定，向上级出版主管部门备案。
单类引用要求核对
-/
def check_d51453dc2516_18 : Rule :=
  ⟨"举办全国性或者地方性出版物展销活动，应当", "按照国家有关规定", .national, none, "向上级出版主管部门备案"⟩
theorem rule_d51453dc2516_18 (e : Evidence) :
    review check_d51453dc2516_18 e = .conforms ↔ aligned check_d51453dc2516_18 e :=
  aligned_iff check_d51453dc2516_18 e
example : tests check_d51453dc2516_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十五条（节选）　经营者从事车辆租赁服务，应当按照法律、法规的有关规定，与用户签订租赁合同。
两类引用要求核对
-/
def check_b73823c17155_35 : Rule :=
  ⟨"经营者从事车辆租赁服务，应当", "按照法律、法规的有关规定", .laws, (some .regulations), "与用户签订租赁合同"⟩
theorem rule_b73823c17155_35 (e : Evidence) :
    review check_b73823c17155_35 e = .conforms ↔ aligned check_b73823c17155_35 e :=
  aligned_iff check_b73823c17155_35 e
example : tests check_b73823c17155_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十八条（节选）　集体合同按照有关法律、法规的规定签订。
两类引用要求核对
-/
def check_0c5515efa38c_18 : Rule :=
  ⟨"集体合同", "按照有关法律、法规的规定", .laws, (some .regulations), "签订"⟩
theorem rule_0c5515efa38c_18 (e : Evidence) :
    review check_0c5515efa38c_18 e = .conforms ↔ aligned check_0c5515efa38c_18 e :=
  aligned_iff check_0c5515efa38c_18 e
example : tests check_0c5515efa38c_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二条（节选）　中国公民在国外定居的认定，按照国家有关规定执行。
单类引用要求核对
-/
def check_16b1c498444e_2 : Rule :=
  ⟨"中国公民在国外定居的认定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_16b1c498444e_2 (e : Evidence) :
    review check_16b1c498444e_2 e = .conforms ↔ aligned check_16b1c498444e_2 e :=
  aligned_iff check_16b1c498444e_2 e
example : tests check_16b1c498444e_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十二条（节选）　华侨在本市就业的，可持本人的有效护照等证明材料，办理参加社会保险各项手续，按照国家和本市有关规定参保、缴费。
两类引用要求核对
-/
def check_16b1c498444e_12 : Rule :=
  ⟨"华侨在本市就业的，可持本人的有效护照等证明材料，办理参加社会保险各项手续，", "按照国家和本市有关规定", .national, (some .municipal), "参保、缴费"⟩
theorem rule_16b1c498444e_12 (e : Evidence) :
    review check_16b1c498444e_12 e = .conforms ↔ aligned check_16b1c498444e_12 e :=
  aligned_iff check_16b1c498444e_12 e
example : tests check_16b1c498444e_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十五条（节选）　华侨可以按照国家和本市的有关规定在本市购买自住商品房，房产登记发证机构应当依法登记发证。
两类引用要求核对
-/
def check_16b1c498444e_15 : Rule :=
  ⟨"华侨可以", "按照国家和本市的有关规定", .national, (some .municipal), "在本市购买自住商品房，房产登记发证机构应当依法登记发证"⟩
theorem rule_16b1c498444e_15 (e : Evidence) :
    review check_16b1c498444e_15 e = .conforms ↔ aligned check_16b1c498444e_15 e :=
  aligned_iff check_16b1c498444e_15 e
example : tests check_16b1c498444e_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第五十四条（节选）　本市历史文化名镇名村的保护，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_2fb566997ab1_54 : Rule :=
  ⟨"本市历史文化名镇名村的保护，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_2fb566997ab1_54 (e : Evidence) :
    review check_2fb566997ab1_54 e = .conforms ↔ aligned check_2fb566997ab1_54 e :=
  aligned_iff check_2fb566997ab1_54 e
example : tests check_2fb566997ab1_54 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十四条（节选）　本市按照国家规定，实行能源消耗、建设用地、用水等资源总量和强度双控管理制度，并逐步推行碳排放总量和强度双控管理制度。
单类引用要求核对
-/
def check_0805a830aefd_14 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "实行能源消耗、建设用地、用水等资源总量和强度双控管理制度，并逐步推行碳排放总量和强度双控管理制度"⟩
theorem rule_0805a830aefd_14 (e : Evidence) :
    review check_0805a830aefd_14 e = .conforms ↔ aligned check_0805a830aefd_14 e :=
  aligned_iff check_0805a830aefd_14 e
example : tests check_0805a830aefd_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十九条（节选）　市发展改革、经济信息化、生态环境、住房城乡建设管理、交通、市场监管等部门根据国家和本市规定，制定企业绿色转型相关评价要求、评价标准和绿色项目认定条件、认定标准，作为相关企业和项目获得财税支持、享受投融资优惠等方面的参考。
两类引用要求核对
-/
def check_0805a830aefd_49 : Rule :=
  ⟨"市发展改革、经济信息化、生态环境、住房城乡建设管理、交通、市场监管等部门", "根据国家和本市规定", .national, (some .municipal), "制定企业绿色转型相关评价要求、评价标准和绿色项目认定条件、认定标准，作为相关企业和项目获得财税支持、享受投融资优惠等方面的参考"⟩
theorem rule_0805a830aefd_49 (e : Evidence) :
    review check_0805a830aefd_49 e = .conforms ↔ aligned check_0805a830aefd_49 e :=
  aligned_iff check_0805a830aefd_49 e
example : tests check_0805a830aefd_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十一条（节选）　市人民政府审核同意后按照国家有关规定报国务院审批。
单类引用要求核对
-/
def check_ca0bdcdcb82c_11 : Rule :=
  ⟨"市人民政府审核同意后", "按照国家有关规定", .national, none, "报国务院审批"⟩
theorem rule_ca0bdcdcb82c_11 (e : Evidence) :
    review check_ca0bdcdcb82c_11 e = .conforms ↔ aligned check_ca0bdcdcb82c_11 e :=
  aligned_iff check_ca0bdcdcb82c_11 e
example : tests check_ca0bdcdcb82c_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十二条（节选）　对在学前教育与托育服务工作中做出突出贡献的个人和组织，按照国家和本市规定予以表彰和奖励。
两类引用要求核对
-/
def check_c1af9d7fab8a_12 : Rule :=
  ⟨"对在学前教育与托育服务工作中做出突出贡献的个人和组织，", "按照国家和本市规定", .national, (some .municipal), "予以表彰和奖励"⟩
theorem rule_c1af9d7fab8a_12 (e : Evidence) :
    review check_c1af9d7fab8a_12 e = .conforms ↔ aligned check_c1af9d7fab8a_12 e :=
  aligned_iff check_c1af9d7fab8a_12 e
example : tests check_c1af9d7fab8a_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十一条（节选）　使用有线电视，按照本市有关规定，享受付费优惠。
单类引用要求核对
-/
def check_c1af9d7fab8a_51 : Rule :=
  ⟨"使用有线电视，", "按照本市有关规定", .municipal, none, "享受付费优惠"⟩
theorem rule_c1af9d7fab8a_51 (e : Evidence) :
    review check_c1af9d7fab8a_51 e = .conforms ↔ aligned check_c1af9d7fab8a_51 e :=
  aligned_iff check_c1af9d7fab8a_51 e
example : tests check_c1af9d7fab8a_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二十条（节选）　本市按照国家规定，对于严重危及生产安全的工艺、设备实行淘汰制度。
单类引用要求核对
-/
def check_52431c4bad2c_20 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "对于严重危及生产安全的工艺、设备实行淘汰制度"⟩
theorem rule_52431c4bad2c_20 (e : Evidence) :
    review check_52431c4bad2c_20 e = .conforms ↔ aligned check_52431c4bad2c_20 e :=
  aligned_iff check_52431c4bad2c_20 e
example : tests check_52431c4bad2c_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十一条（节选）　本市工伤保险基金按照国家和本市的有关规定将工伤预防费列入下一年度工伤保险基金支出预算，用于工伤预防的宣传、培训等。
两类引用要求核对
-/
def check_52431c4bad2c_61 : Rule :=
  ⟨"本市工伤保险基金", "按照国家和本市的有关规定", .national, (some .municipal), "将工伤预防费列入下一年度工伤保险基金支出预算，用于工伤预防的宣传、培训等"⟩
theorem rule_52431c4bad2c_61 (e : Evidence) :
    review check_52431c4bad2c_61 e = .conforms ↔ aligned check_52431c4bad2c_61 e :=
  aligned_iff check_52431c4bad2c_61 e
example : tests check_52431c4bad2c_61 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十三条（节选）　宗教团体、宗教活动场所可以按照国家有关规定，开展以自养为主要目的的经营活动。
单类引用要求核对
-/
def check_d24e8c610dab_43 : Rule :=
  ⟨"宗教团体、宗教活动场所可以", "按照国家有关规定", .national, none, "开展以自养为主要目的的经营活动"⟩
theorem rule_d24e8c610dab_43 (e : Evidence) :
    review check_d24e8c610dab_43 e = .conforms ↔ aligned check_d24e8c610dab_43 e :=
  aligned_iff check_d24e8c610dab_43 e
example : tests check_d24e8c610dab_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十五条（节选）　本市未成年犯管教机构和未成年人强制性教育机构按照本市有关规定负责组织实施义务教育的教育教学活动。
单类引用要求核对
-/
def check_3cfef4b3db1f_15 : Rule :=
  ⟨"本市未成年犯管教机构和未成年人强制性教育机构", "按照本市有关规定", .municipal, none, "负责组织实施义务教育的教育教学活动"⟩
theorem rule_3cfef4b3db1f_15 (e : Evidence) :
    review check_3cfef4b3db1f_15 e = .conforms ↔ aligned check_3cfef4b3db1f_15 e :=
  aligned_iff check_3cfef4b3db1f_15 e
example : tests check_3cfef4b3db1f_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二条（节选）　本市各级人民代表大会代表依照法律规定选举产生，是本市各级国家权力机关组成人员。
单类引用要求核对
-/
def check_862463fa6200_2 : Rule :=
  ⟨"本市各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生，是本市各级国家权力机关组成人员"⟩
theorem rule_862463fa6200_2 (e : Evidence) :
    review check_862463fa6200_2 e = .conforms ↔ aligned check_862463fa6200_2 e :=
  aligned_iff check_862463fa6200_2 e
example : tests check_862463fa6200_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十八条（节选）　农民专业合作社整车运输列入国家《鲜活农产品品种目录》鲜活农产品的车辆，按照国家有关规定，享受道路通行费优惠。
单类引用要求核对
-/
def check_e04cbaf9dbe2_38 : Rule :=
  ⟨"农民专业合作社整车运输列入国家《鲜活农产品品种目录》鲜活农产品的车辆，", "按照国家有关规定", .national, none, "享受道路通行费优惠"⟩
theorem rule_e04cbaf9dbe2_38 (e : Evidence) :
    review check_e04cbaf9dbe2_38 e = .conforms ↔ aligned check_e04cbaf9dbe2_38 e :=
  aligned_iff check_e04cbaf9dbe2_38 e
example : tests check_e04cbaf9dbe2_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十二条（节选）　在本市就业的华侨，其社会保险的登记、缴费、申领、中止、终止、支付、清算等，按照国家和本市有关规定办理。
两类引用要求核对
-/
def check_ddbce27c6e02_12 : Rule :=
  ⟨"在本市就业的华侨，其社会保险的登记、缴费、申领、中止、终止、支付、清算等，", "按照国家和本市有关规定", .national, (some .municipal), "办理"⟩
theorem rule_ddbce27c6e02_12 (e : Evidence) :
    review check_ddbce27c6e02_12 e = .conforms ↔ aligned check_ddbce27c6e02_12 e :=
  aligned_iff check_ddbce27c6e02_12 e
example : tests check_ddbce27c6e02_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第七条（节选）　本市按照国家规定，实行教师资格认定制度。
单类引用要求核对
-/
def check_338df1f281c2_7 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "实行教师资格认定制度"⟩
theorem rule_338df1f281c2_7 (e : Evidence) :
    review check_338df1f281c2_7 e = .conforms ↔ aligned check_338df1f281c2_7 e :=
  aligned_iff check_338df1f281c2_7 e
example : tests check_338df1f281c2_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第二十一条（节选）　社会力量所办学校教师的待遇，由举办者按照国家的规定予以保障。
单类引用要求核对
-/
def check_338df1f281c2_21 : Rule :=
  ⟨"社会力量所办学校教师的待遇，由举办者", "按照国家的规定", .national, none, "予以保障"⟩
theorem rule_338df1f281c2_21 (e : Evidence) :
    review check_338df1f281c2_21 e = .conforms ↔ aligned check_338df1f281c2_21 e :=
  aligned_iff check_338df1f281c2_21 e
example : tests check_338df1f281c2_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第二十四条（节选）　残疾儿童、学生接受学前教育、义务教育、高中阶段教育，依照本市有关规定，享受相应的免费待遇。
单类引用要求核对
-/
def check_017a46b6a220_24 : Rule :=
  ⟨"残疾儿童、学生接受学前教育、义务教育、高中阶段教育，", "依照本市有关规定", .municipal, none, "享受相应的免费待遇"⟩
theorem rule_017a46b6a220_24 (e : Evidence) :
    review check_017a46b6a220_24 e = .conforms ↔ aligned check_017a46b6a220_24 e :=
  aligned_iff check_017a46b6a220_24 e
example : tests check_017a46b6a220_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三条（节选）　具体分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_65cd11a7a5ee_3 : Rule :=
  ⟨"具体分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_65cd11a7a5ee_3 (e : Evidence) :
    review check_65cd11a7a5ee_3 e = .conforms ↔ aligned check_65cd11a7a5ee_3 e :=
  aligned_iff check_65cd11a7a5ee_3 e
example : tests check_65cd11a7a5ee_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十七条（节选）　审计机关按照国家和本市有关规定，对国家机关和依法属于审计机关审计监督对象的其他单位的主要负责人，在任职期间对本地区、本部门或者本单位的财政收支、财务收支以及有关经济活动应负经济责任的履行情况，进行审计监督。
两类引用要求核对
-/
def check_6bc15019d46f_17 : Rule :=
  ⟨"审计机关", "按照国家和本市有关规定", .national, (some .municipal), "对国家机关和依法属于审计机关审计监督对象的其他单位的主要负责人，在任职期间对本地区、本部门或者本单位的财政收支、财务收支以及有关经济活动应负经济责任的履行情况，进行审计监督"⟩
theorem rule_6bc15019d46f_17 (e : Evidence) :
    review check_6bc15019d46f_17 e = .conforms ↔ aligned check_6bc15019d46f_17 e :=
  aligned_iff check_6bc15019d46f_17 e
example : tests check_6bc15019d46f_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第十三条（节选）　民族贸易企业和民族用品定点生产企业按照国家规定享受优惠待遇。
单类引用要求核对
-/
def check_6ff44c957235_13 : Rule :=
  ⟨"民族贸易企业和民族用品定点生产企业", "按照国家规定", .national, none, "享受优惠待遇"⟩
theorem rule_6ff44c957235_13 (e : Evidence) :
    review check_6ff44c957235_13 e = .conforms ↔ aligned check_6ff44c957235_13 e :=
  aligned_iff check_6ff44c957235_13 e
example : tests check_6ff44c957235_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十六条（节选）　少数民族公民参加本民族的重大节日活动，其假期和待遇按照国家有关规定执行。
单类引用要求核对
-/
def check_6ff44c957235_26 : Rule :=
  ⟨"少数民族公民参加本民族的重大节日活动，其假期和待遇", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_6ff44c957235_26 (e : Evidence) :
    review check_6ff44c957235_26 e = .conforms ↔ aligned check_6ff44c957235_26 e :=
  aligned_iff check_6ff44c957235_26 e
example : tests check_6ff44c957235_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第二十条（节选）　本市根据国家有关规定完善失业保险制度，依法确保失业人员的基本生活，发挥失业保险预防失业、促进就业的功能。
单类引用要求核对
-/
def check_cec54cbf2876_20 : Rule :=
  ⟨"本市", "根据国家有关规定", .national, none, "完善失业保险制度，依法确保失业人员的基本生活，发挥失业保险预防失业、促进就业的功能"⟩
theorem rule_cec54cbf2876_20 (e : Evidence) :
    review check_cec54cbf2876_20 e = .conforms ↔ aligned check_cec54cbf2876_20 e :=
  aligned_iff check_cec54cbf2876_20 e
example : tests check_cec54cbf2876_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五条（节选）　工会践行全过程人民民主重要理念，依照法律规定通过职工代表大会（职工大会）或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
单类引用要求核对
-/
def check_104aa92e6ec7_5 : Rule :=
  ⟨"工会践行全过程人民民主重要理念，", "依照法律规定", .laws, none, "通过职工代表大会（职工大会）或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督"⟩
theorem rule_104aa92e6ec7_5 (e : Evidence) :
    review check_104aa92e6ec7_5 e = .conforms ↔ aligned check_104aa92e6ec7_5 e :=
  aligned_iff check_104aa92e6ec7_5 e
example : tests check_104aa92e6ec7_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十九条（节选）　其他企业、事业单位的工会委员会，依照法律规定组织职工采取与本单位相适应的形式参与民主管理。
单类引用要求核对
-/
def check_104aa92e6ec7_19 : Rule :=
  ⟨"其他企业、事业单位的工会委员会，", "依照法律规定", .laws, none, "组织职工采取与本单位相适应的形式参与民主管理"⟩
theorem rule_104aa92e6ec7_19 (e : Evidence) :
    review check_104aa92e6ec7_19 e = .conforms ↔ aligned check_104aa92e6ec7_19 e :=
  aligned_iff check_104aa92e6ec7_19 e
example : tests check_104aa92e6ec7_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十七条（节选）　工会依照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督。
单类引用要求核对
-/
def check_104aa92e6ec7_27 : Rule :=
  ⟨"工会", "依照国家规定", .national, none, "对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督"⟩
theorem rule_104aa92e6ec7_27 (e : Evidence) :
    review check_104aa92e6ec7_27 e = .conforms ↔ aligned check_104aa92e6ec7_27 e :=
  aligned_iff check_104aa92e6ec7_27 e
example : tests check_104aa92e6ec7_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十二条（节选）　社区文化活动中心应当按照国家和本市有关规定开设体育健身活动场地，配置体育健身设施。
两类引用要求核对
-/
def check_35b03af98b37_22 : Rule :=
  ⟨"社区文化活动中心应当", "按照国家和本市有关规定", .national, (some .municipal), "开设体育健身活动场地，配置体育健身设施"⟩
theorem rule_35b03af98b37_22 (e : Evidence) :
    review check_35b03af98b37_22 e = .conforms ↔ aligned check_35b03af98b37_22 e :=
  aligned_iff check_35b03af98b37_22 e
example : tests check_35b03af98b37_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十九条（节选）　建设工程合同对建设工程质量责任采用质量保证金方式的，使用财政资金的建设工程应当按照国家有关规定，将质量保证金预留在财政部门或者发包单位。
单类引用要求核对
-/
def check_0520e5e1d2ae_39 : Rule :=
  ⟨"建设工程合同对建设工程质量责任采用质量保证金方式的，使用财政资金的建设工程应当", "按照国家有关规定", .national, none, "将质量保证金预留在财政部门或者发包单位"⟩
theorem rule_0520e5e1d2ae_39 (e : Evidence) :
    review check_0520e5e1d2ae_39 e = .conforms ↔ aligned check_0520e5e1d2ae_39 e :=
  aligned_iff check_0520e5e1d2ae_39 e
example : tests check_0520e5e1d2ae_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第五十条（节选）　本市按照国家有关规定开展建设领域稽查工作，对建设行政管理部门、其他有关部门贯彻执行法律、法规、规章、标准及相关政策的情况进行监督检查。
单类引用要求核对
-/
def check_0520e5e1d2ae_50 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "开展建设领域稽查工作，对建设行政管理部门、其他有关部门贯彻执行法律、法规、规章、标准及相关政策的情况进行监督检查"⟩
theorem rule_0520e5e1d2ae_50 (e : Evidence) :
    review check_0520e5e1d2ae_50 e = .conforms ↔ aligned check_0520e5e1d2ae_50 e :=
  aligned_iff check_0520e5e1d2ae_50 e
example : tests check_0520e5e1d2ae_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十四条（节选）　被执行人住所地、财产所在地不在本市的，按照有关法律的规定执行。
单类引用要求核对
-/
def check_901fbde0c448_24 : Rule :=
  ⟨"被执行人住所地、财产所在地不在本市的，", "按照有关法律的规定", .laws, none, "执行"⟩
theorem rule_901fbde0c448_24 (e : Evidence) :
    review check_901fbde0c448_24 e = .conforms ↔ aligned check_901fbde0c448_24 e :=
  aligned_iff check_901fbde0c448_24 e
example : tests check_901fbde0c448_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十七条（节选）　本市仲裁机构根据国家有关规定，研究运用仲裁等多种争端解决机制和国际实践，为防范化解我国企业海外投资争议提供相关服务。
单类引用要求核对
-/
def check_901fbde0c448_37 : Rule :=
  ⟨"本市仲裁机构", "根据国家有关规定", .national, none, "研究运用仲裁等多种争端解决机制和国际实践，为防范化解我国企业海外投资争议提供相关服务"⟩
theorem rule_901fbde0c448_37 (e : Evidence) :
    review check_901fbde0c448_37 e = .conforms ↔ aligned check_901fbde0c448_37 e :=
  aligned_iff check_901fbde0c448_37 e
example : tests check_901fbde0c448_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十四条（节选）　本市按照国家规定将固体废物循环利用产品纳入绿色产品管理体系，实施统一的认证、标识管理，并建立推广应用机制。
单类引用要求核对
-/
def check_041a6a6c507b_34 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "将固体废物循环利用产品纳入绿色产品管理体系，实施统一的认证、标识管理，并建立推广应用机制"⟩
theorem rule_041a6a6c507b_34 (e : Evidence) :
    review check_041a6a6c507b_34 e = .conforms ↔ aligned check_041a6a6c507b_34 e :=
  aligned_iff check_041a6a6c507b_34 e
example : tests check_041a6a6c507b_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五十四条（节选）　水污染防治、大气污染防治和土壤污染防治等，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_041a6a6c507b_54 : Rule :=
  ⟨"水污染防治、大气污染防治和土壤污染防治等，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_041a6a6c507b_54 (e : Evidence) :
    review check_041a6a6c507b_54 e = .conforms ↔ aligned check_041a6a6c507b_54 e :=
  aligned_iff check_041a6a6c507b_54 e
example : tests check_041a6a6c507b_54 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十一条（节选）　本市支持推进残疾人家庭无障碍改造、老年人家庭适老化改造工作，对符合条件的，按照本市有关规定给予适当补贴。
单类引用要求核对
-/
def check_8ffd735b1987_31 : Rule :=
  ⟨"本市支持推进残疾人家庭无障碍改造、老年人家庭适老化改造工作，对符合条件的，", "按照本市有关规定", .municipal, none, "给予适当补贴"⟩
theorem rule_8ffd735b1987_31 (e : Evidence) :
    review check_8ffd735b1987_31 e = .conforms ↔ aligned check_8ffd735b1987_31 e :=
  aligned_iff check_8ffd735b1987_31 e
example : tests check_8ffd735b1987_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十七条（节选）　本市根据国家规定，对受邀参加进口博览会的境外展客商等人员，在来华邀请、出入境边防检查和停居留等方面，提供相应的便利化服务；
单类引用要求核对
-/
def check_ef47906d77e0_17 : Rule :=
  ⟨"本市", "根据国家规定", .national, none, "对受邀参加进口博览会的境外展客商等人员，在来华邀请、出入境边防检查和停居留等方面，提供相应的便利化服务"⟩
theorem rule_ef47906d77e0_17 (e : Evidence) :
    review check_ef47906d77e0_17 e = .conforms ↔ aligned check_ef47906d77e0_17 e :=
  aligned_iff check_ef47906d77e0_17 e
example : tests check_ef47906d77e0_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十一条（节选）　对保护未成年人有显著成绩的组织和个人，按照国家和本市有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_c997d5bb5253_11 : Rule :=
  ⟨"对保护未成年人有显著成绩的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰和奖励"⟩
theorem rule_c997d5bb5253_11 (e : Evidence) :
    review check_c997d5bb5253_11 e = .conforms ↔ aligned check_c997d5bb5253_11 e :=
  aligned_iff check_c997d5bb5253_11 e
example : tests check_c997d5bb5253_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第二十八条（节选）　民兵、预备役部队训练基地的建设，纳入市和区、县建设规划，按照本市有关规定，配备工作人员，并落实建设、维护等工作经费。
单类引用要求核对
-/
def check_23c078f79e1b_28 : Rule :=
  ⟨"民兵、预备役部队训练基地的建设，纳入市和区、县建设规划，", "按照本市有关规定", .municipal, none, "配备工作人员，并落实建设、维护等工作经费"⟩
theorem rule_23c078f79e1b_28 (e : Evidence) :
    review check_23c078f79e1b_28 e = .conforms ↔ aligned check_23c078f79e1b_28 e :=
  aligned_iff check_23c078f79e1b_28 e
example : tests check_23c078f79e1b_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十三条（节选）　本市支持民营资本服务经济社会发展，按照国家规定，完善资本行为制度规则，依法规范和引导民营资本健康发展，维护社会主义市场经济秩序和社会公共利益。
单类引用要求核对
-/
def check_c452535b2b0c_53 : Rule :=
  ⟨"本市支持民营资本服务经济社会发展，", "按照国家规定", .national, none, "完善资本行为制度规则，依法规范和引导民营资本健康发展，维护社会主义市场经济秩序和社会公共利益"⟩
theorem rule_c452535b2b0c_53 (e : Evidence) :
    review check_c452535b2b0c_53 e = .conforms ↔ aligned check_c452535b2b0c_53 e :=
  aligned_iff check_c452535b2b0c_53 e
example : tests check_c452535b2b0c_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第四十条（节选）　其他民防工程由投资者或者使用单位按照国家和本市的有关规定负责维护管理，并接受市或者区民防办的监督检查。
两类引用要求核对
-/
def check_aca421d320bd_40 : Rule :=
  ⟨"其他民防工程由投资者或者使用单位", "按照国家和本市的有关规定", .national, (some .municipal), "负责维护管理，并接受市或者区民防办的监督检查"⟩
theorem rule_aca421d320bd_40 (e : Evidence) :
    review check_aca421d320bd_40 e = .conforms ↔ aligned check_aca421d320bd_40 e :=
  aligned_iff check_aca421d320bd_40 e
example : tests check_aca421d320bd_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十五条（节选）　本市水路运输经营者和石油、煤炭、冶金、商业、供销、外贸、林业、电力、化工、水产、环卫等部门，应当按照国家规定及时、准确地向水路运输行政管理部门报送水路运输统计表。
单类引用要求核对
-/
def check_8e8be50d9280_15 : Rule :=
  ⟨"本市水路运输经营者和石油、煤炭、冶金、商业、供销、外贸、林业、电力、化工、水产、环卫等部门，应当", "按照国家规定", .national, none, "及时、准确地向水路运输行政管理部门报送水路运输统计表"⟩
theorem rule_8e8be50d9280_15 (e : Evidence) :
    review check_8e8be50d9280_15 e = .conforms ↔ aligned check_8e8be50d9280_15 e :=
  aligned_iff check_8e8be50d9280_15 e
example : tests check_8e8be50d9280_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十七条（节选）　其他水路货物运输单据，由市水路运输行政管理部门或者市航务处根据国家有关规定统一印制、发放和管理。
单类引用要求核对
-/
def check_8e8be50d9280_27 : Rule :=
  ⟨"其他水路货物运输单据，由市水路运输行政管理部门或者市航务处", "根据国家有关规定", .national, none, "统一印制、发放和管理"⟩
theorem rule_8e8be50d9280_27 (e : Evidence) :
    review check_8e8be50d9280_27 e = .conforms ↔ aligned check_8e8be50d9280_27 e :=
  aligned_iff check_8e8be50d9280_27 e
example : tests check_8e8be50d9280_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十七条（节选）　河道整治需要占用的土地，由土地行政管理部门按照国家和本市的有关规定调剂解决。
两类引用要求核对
-/
def check_b15b03ef2e8b_17 : Rule :=
  ⟨"河道整治需要占用的土地，由土地行政管理部门", "按照国家和本市的有关规定", .national, (some .municipal), "调剂解决"⟩
theorem rule_b15b03ef2e8b_17 (e : Evidence) :
    review check_b15b03ef2e8b_17 e = .conforms ↔ aligned check_b15b03ef2e8b_17 e :=
  aligned_iff check_b15b03ef2e8b_17 e
example : tests check_b15b03ef2e8b_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十四条（节选）　河道管理范围内的土地确权，由土地行政管理部门按照国家和本市的有关规定予以办理。
两类引用要求核对
-/
def check_b15b03ef2e8b_24 : Rule :=
  ⟨"河道管理范围内的土地确权，由土地行政管理部门", "按照国家和本市的有关规定", .national, (some .municipal), "予以办理"⟩
theorem rule_b15b03ef2e8b_24 (e : Evidence) :
    review check_b15b03ef2e8b_24 e = .conforms ↔ aligned check_b15b03ef2e8b_24 e :=
  aligned_iff check_b15b03ef2e8b_24 e
example : tests check_b15b03ef2e8b_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十七条（节选）　各级人民政府按照国家有关规定设立的水利建设基金，应当主要用于防洪和河道整治。
单类引用要求核对
-/
def check_b15b03ef2e8b_37 : Rule :=
  ⟨"各级人民政府", "按照国家有关规定", .national, none, "设立的水利建设基金，应当主要用于防洪和河道整治"⟩
theorem rule_b15b03ef2e8b_37 (e : Evidence) :
    review check_b15b03ef2e8b_37 e = .conforms ↔ aligned check_b15b03ef2e8b_37 e :=
  aligned_iff check_b15b03ef2e8b_37 e
example : tests check_b15b03ef2e8b_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十三条（节选）　国家综合性消防救援队、专职消防队承担火灾扑救工作，并依照国家规定承担重大灾害事故和其他以抢救人员生命为主的应急救援工作。
单类引用要求核对
-/
def check_7fa2c991aff9_53 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队承担火灾扑救工作，并", "依照国家规定", .national, none, "承担重大灾害事故和其他以抢救人员生命为主的应急救援工作"⟩
theorem rule_7fa2c991aff9_53 (e : Evidence) :
    review check_7fa2c991aff9_53 e = .conforms ↔ aligned check_7fa2c991aff9_53 e :=
  aligned_iff check_7fa2c991aff9_53 e
example : tests check_7fa2c991aff9_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十四条（节选）　人员密集场所和高层公共建筑的产权单位或者受其委托管理的单位，按照国家和本市有关规定组建志愿消防队，落实人员、器材装备、值班备勤室等。
两类引用要求核对
-/
def check_7fa2c991aff9_54 : Rule :=
  ⟨"人员密集场所和高层公共建筑的产权单位或者受其委托管理的单位，", "按照国家和本市有关规定", .national, (some .municipal), "组建志愿消防队，落实人员、器材装备、值班备勤室等"⟩
theorem rule_7fa2c991aff9_54 (e : Evidence) :
    review check_7fa2c991aff9_54 e = .conforms ↔ aligned check_7fa2c991aff9_54 e :=
  aligned_iff check_7fa2c991aff9_54 e
example : tests check_7fa2c991aff9_54 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十四条（节选）　对在学前教育、义务教育、高中教育（含中等职业教育）和普通高等教育阶段就读的最低生活保障家庭成员、最低生活保障边缘家庭成员、特困人员以及不能入学接受义务教育的残疾儿童，按照国家和本市有关规定，采取减免相关费用、发放助学金、给予生活补助、安排勤工助学、送教上门等方式给予相应的教育救助，保障其基本学习、生活需求。
两类引用要求核对
-/
def check_f63336d1b683_24 : Rule :=
  ⟨"对在学前教育、义务教育、高中教育（含中等职业教育）和普通高等教育阶段就读的最低生活保障家庭成员、最低生活保障边缘家庭成员、特困人员以及不能入学接受义务教育的残疾儿童，", "按照国家和本市有关规定", .national, (some .municipal), "采取减免相关费用、发放助学金、给予生活补助、安排勤工助学、送教上门等方式给予相应的教育救助，保障其基本学习、生活需求"⟩
theorem rule_f63336d1b683_24 (e : Evidence) :
    review check_f63336d1b683_24 e = .conforms ↔ aligned check_f63336d1b683_24 e :=
  aligned_iff check_f63336d1b683_24 e
example : tests check_f63336d1b683_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十九条（节选）　自然灾害受灾人员和流浪乞讨人员的救助，按照国家有关规定办理。
单类引用要求核对
-/
def check_f63336d1b683_39 : Rule :=
  ⟨"自然灾害受灾人员和流浪乞讨人员的救助，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_f63336d1b683_39 (e : Evidence) :
    review check_f63336d1b683_39 e = .conforms ↔ aligned check_f63336d1b683_39 e :=
  aligned_iff check_f63336d1b683_39 e
example : tests check_f63336d1b683_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十七条（节选）　本市鼓励高等院校、科研机构、种子企业、技术推广部门等单位和个人依照国家有关规定收集引进相关种质资源，并向种质资源保护单位提交种质材料。
单类引用要求核对
-/
def check_9e25e61ea8fc_17 : Rule :=
  ⟨"本市鼓励高等院校、科研机构、种子企业、技术推广部门等单位和个人", "依照国家有关规定", .national, none, "收集引进相关种质资源，并向种质资源保护单位提交种质材料"⟩
theorem rule_9e25e61ea8fc_17 (e : Evidence) :
    review check_9e25e61ea8fc_17 e = .conforms ↔ aligned check_9e25e61ea8fc_17 e :=
  aligned_iff check_9e25e61ea8fc_17 e
example : tests check_9e25e61ea8fc_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十条（节选）　在开发区内进行投资，投资者应按照国家和本市的规定办理申请和审批手续。
两类引用要求核对
-/
def check_7e9c7fa3b794_10 : Rule :=
  ⟨"在开发区内进行投资，投资者应", "按照国家和本市的规定", .national, (some .municipal), "办理申请和审批手续"⟩
theorem rule_7e9c7fa3b794_10 (e : Evidence) :
    review check_7e9c7fa3b794_10 e = .conforms ↔ aligned check_7e9c7fa3b794_10 e :=
  aligned_iff check_7e9c7fa3b794_10 e
example : tests check_7e9c7fa3b794_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第四条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象应当按照国家和本市的规定，真实、准确、完整、及时地提供统计调查和统计检查所需的资料和证明。
两类引用要求核对
-/
def check_09241ef1afe9_4 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象应当", "按照国家和本市的规定", .national, (some .municipal), "真实、准确、完整、及时地提供统计调查和统计检查所需的资料和证明"⟩
theorem rule_09241ef1afe9_4 (e : Evidence) :
    review check_09241ef1afe9_4 e = .conforms ↔ aligned check_09241ef1afe9_4 e :=
  aligned_iff check_09241ef1afe9_4 e
example : tests check_09241ef1afe9_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十条（节选）　本市对在统计工作中作出突出贡献或者对检举统计违法行为有功的单位和个人，按照国家和本市的有关规定，给予表彰、奖励。
两类引用要求核对
-/
def check_09241ef1afe9_10 : Rule :=
  ⟨"本市对在统计工作中作出突出贡献或者对检举统计违法行为有功的单位和个人，", "按照国家和本市的有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_09241ef1afe9_10 (e : Evidence) :
    review check_09241ef1afe9_10 e = .conforms ↔ aligned check_09241ef1afe9_10 e :=
  aligned_iff check_09241ef1afe9_10 e
example : tests check_09241ef1afe9_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十六条（节选）　青年见习基地及其见习学员、带教人员，按照本市有关规定享受补贴。
单类引用要求核对
-/
def check_e2b9ecad8a81_66 : Rule :=
  ⟨"青年见习基地及其见习学员、带教人员，", "按照本市有关规定", .municipal, none, "享受补贴"⟩
theorem rule_e2b9ecad8a81_66 (e : Evidence) :
    review check_e2b9ecad8a81_66 e = .conforms ↔ aligned check_e2b9ecad8a81_66 e :=
  aligned_iff check_e2b9ecad8a81_66 e
example : tests check_e2b9ecad8a81_66 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十条（节选）　企事业单位决定改制、合并、分立、搬迁、停产、解散、申请破产等重大问题，应当依照法律的规定，通过职工代表大会审议或者其他形式听取职工的意见和建议。
单类引用要求核对
-/
def check_2e3e8cbd58a1_10 : Rule :=
  ⟨"企事业单位决定改制、合并、分立、搬迁、停产、解散、申请破产等重大问题，应当", "依照法律的规定", .laws, none, "通过职工代表大会审议或者其他形式听取职工的意见和建议"⟩
theorem rule_2e3e8cbd58a1_10 (e : Evidence) :
    review check_2e3e8cbd58a1_10 e = .conforms ↔ aligned check_2e3e8cbd58a1_10 e :=
  aligned_iff check_2e3e8cbd58a1_10 e
example : tests check_2e3e8cbd58a1_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十二条（节选）　船舶污染事故的调查处理及损害赔偿，按照国家有关规定执行。
单类引用要求核对
-/
def check_9a97b3fe4cc8_42 : Rule :=
  ⟨"船舶污染事故的调查处理及损害赔偿，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9a97b3fe4cc8_42 (e : Evidence) :
    review check_9a97b3fe4cc8_42 e = .conforms ↔ aligned check_9a97b3fe4cc8_42 e :=
  aligned_iff check_9a97b3fe4cc8_42 e
example : tests check_9a97b3fe4cc8_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十一条（节选）　本市按照国家规定实施用水总量和强度控制制度。
单类引用要求核对
-/
def check_00e95d6e8d64_11 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "实施用水总量和强度控制制度"⟩
theorem rule_00e95d6e8d64_11 (e : Evidence) :
    review check_00e95d6e8d64_11 e = .conforms ↔ aligned check_00e95d6e8d64_11 e :=
  aligned_iff check_00e95d6e8d64_11 e
example : tests check_00e95d6e8d64_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十六条（节选）　市、区水务部门根据国家有关规定，建立重点监控用水单位名录，并每年向社会公布。
单类引用要求核对
-/
def check_00e95d6e8d64_16 : Rule :=
  ⟨"市、区水务部门", "根据国家有关规定", .national, none, "建立重点监控用水单位名录，并每年向社会公布"⟩
theorem rule_00e95d6e8d64_16 (e : Evidence) :
    review check_00e95d6e8d64_16 e = .conforms ↔ aligned check_00e95d6e8d64_16 e :=
  aligned_iff check_00e95d6e8d64_16 e
example : tests check_00e95d6e8d64_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十七条（节选）　本市按照国家有关规定，对节水潜力大、使用面广的用水产品实行水效标识管理。
单类引用要求核对
-/
def check_00e95d6e8d64_17 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "对节水潜力大、使用面广的用水产品实行水效标识管理"⟩
theorem rule_00e95d6e8d64_17 (e : Evidence) :
    review check_00e95d6e8d64_17 e = .conforms ↔ aligned check_00e95d6e8d64_17 e :=
  aligned_iff check_00e95d6e8d64_17 e
example : tests check_00e95d6e8d64_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十八条（节选）　本市按照国家规定实行节水责任制和节水考核评价制度，将节水目标完成情况纳入落实水资源管理制度考核范围。
单类引用要求核对
-/
def check_00e95d6e8d64_38 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "实行节水责任制和节水考核评价制度，将节水目标完成情况纳入落实水资源管理制度考核范围"⟩
theorem rule_00e95d6e8d64_38 (e : Evidence) :
    review check_00e95d6e8d64_38 e = .conforms ↔ aligned check_00e95d6e8d64_38 e :=
  aligned_iff check_00e95d6e8d64_38 e
example : tests check_00e95d6e8d64_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第五十九条（节选）　企业开发节能新技术、进口节能研发用品、购置节能专用设备，按照国家规定享受税收优惠政策。
单类引用要求核对
-/
def check_0ed908e1adff_59 : Rule :=
  ⟨"企业开发节能新技术、进口节能研发用品、购置节能专用设备，", "按照国家规定", .national, none, "享受税收优惠政策"⟩
theorem rule_0ed908e1adff_59 (e : Evidence) :
    review check_0ed908e1adff_59 e = .conforms ↔ aligned check_0ed908e1adff_59 e :=
  aligned_iff check_0ed908e1adff_59 e
example : tests check_0ed908e1adff_59 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十二条（节选）　登记管理机关按照国家和本市有关规定做好行业协会商会信用信息管理工作，记录行业协会商会的信用信息，并按照有关规定做好信用信息共享、公开工作。
两类引用要求核对
-/
def check_3795c534d58a_42 : Rule :=
  ⟨"登记管理机关", "按照国家和本市有关规定", .national, (some .municipal), "做好行业协会商会信用信息管理工作，记录行业协会商会的信用信息，并按照有关规定做好信用信息共享、公开工作"⟩
theorem rule_3795c534d58a_42 (e : Evidence) :
    review check_3795c534d58a_42 e = .conforms ↔ aligned check_3795c534d58a_42 e :=
  aligned_iff check_3795c534d58a_42 e
example : tests check_3795c534d58a_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二十条（节选）　街道办事处的行政事业经费和办公用房，由区人民政府按照国家和本市有关规定予以保障。
两类引用要求核对
-/
def check_bc3d8a37042e_20 : Rule :=
  ⟨"街道办事处的行政事业经费和办公用房，由区人民政府", "按照国家和本市有关规定", .national, (some .municipal), "予以保障"⟩
theorem rule_bc3d8a37042e_20 (e : Evidence) :
    review check_bc3d8a37042e_20 e = .conforms ↔ aligned check_bc3d8a37042e_20 e :=
  aligned_iff check_bc3d8a37042e_20 e
example : tests check_bc3d8a37042e_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第七条（节选）　国家法定计量单位的名称、符号按照国家有关规定执行。
单类引用要求核对
-/
def check_65e3201e740e_7 : Rule :=
  ⟨"国家法定计量单位的名称、符号", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_65e3201e740e_7 (e : Evidence) :
    review check_65e3201e740e_7 e = .conforms ↔ aligned check_65e3201e740e_7 e :=
  aligned_iff check_65e3201e740e_7 e
example : tests check_65e3201e740e_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第九条（节选）　进出口商品，出版古籍和文学书籍及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_65e3201e740e_9 : Rule :=
  ⟨"进出口商品，出版古籍和文学书籍及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_65e3201e740e_9 (e : Evidence) :
    review check_65e3201e740e_9 e = .conforms ↔ aligned check_65e3201e740e_9 e :=
  aligned_iff check_65e3201e740e_9 e
example : tests check_65e3201e740e_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十二条（节选）　计量器具制造企业以及定量包装商品生产企业建立的本企业最高等级的计量标准器具的管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_65e3201e740e_12 : Rule :=
  ⟨"计量器具制造企业以及定量包装商品生产企业建立的本企业最高等级的计量标准器具的管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_65e3201e740e_12 (e : Evidence) :
    review check_65e3201e740e_12 e = .conforms ↔ aligned check_65e3201e740e_12 e :=
  aligned_iff check_65e3201e740e_12 e
example : tests check_65e3201e740e_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十九条（节选）　本市道路运输车辆应当按照国家和本市的规定悬挂和使用与其运输经营业务相符合的营运标志。
两类引用要求核对
-/
def check_2306ce51d710_19 : Rule :=
  ⟨"本市道路运输车辆应当", "按照国家和本市的规定", .national, (some .municipal), "悬挂和使用与其运输经营业务相符合的营运标志"⟩
theorem rule_2306ce51d710_19 (e : Evidence) :
    review check_2306ce51d710_19 e = .conforms ↔ aligned check_2306ce51d710_19 e :=
  aligned_iff check_2306ce51d710_19 e
example : tests check_2306ce51d710_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十四条（节选）　负责铁路道口管理的区交通管理部门或者铁路运输企业应当按照国家规定，设置警示标志以及其他安全防护设施，并加强日常巡查和监督工作，确保铁路运输安全。
单类引用要求核对
-/
def check_3e5067337c17_24 : Rule :=
  ⟨"负责铁路道口管理的区交通管理部门或者铁路运输企业应当", "按照国家规定", .national, none, "设置警示标志以及其他安全防护设施，并加强日常巡查和监督工作，确保铁路运输安全"⟩
theorem rule_3e5067337c17_24 (e : Evidence) :
    review check_3e5067337c17_24 e = .conforms ↔ aligned check_3e5067337c17_24 e :=
  aligned_iff check_3e5067337c17_24 e
example : tests check_3e5067337c17_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第四十五条（节选）　铁路交通事故的应急救援和调查处理，依照国家有关规定执行。
单类引用要求核对
-/
def check_3e5067337c17_45 : Rule :=
  ⟨"铁路交通事故的应急救援和调查处理，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_3e5067337c17_45 (e : Evidence) :
    review check_3e5067337c17_45 e = .conforms ↔ aligned check_3e5067337c17_45 e :=
  aligned_iff check_3e5067337c17_45 e
example : tests check_3e5067337c17_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第十六条（节选）　音像制品出版选题计划的审批和音像制品内容的审核，按照国家有关规定执行。
单类引用要求核对
-/
def check_1b77d9107148_16 : Rule :=
  ⟨"音像制品出版选题计划的审批和音像制品内容的审核，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1b77d9107148_16 (e : Evidence) :
    review check_1b77d9107148_16 e = .conforms ↔ aligned check_1b77d9107148_16 e :=
  aligned_iff check_1b77d9107148_16 e
example : tests check_1b77d9107148_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十一条（节选）　从事食品和食用农产品贮存、运输服务的经营者，应当依法办理备案或者按照国家规定办理许可。
单类引用要求核对
-/
def check_aabc3adf7d85_21 : Rule :=
  ⟨"从事食品和食用农产品贮存、运输服务的经营者，应当依法办理备案或者", "按照国家规定", .national, none, "办理许可"⟩
theorem rule_aabc3adf7d85_21 (e : Evidence) :
    review check_aabc3adf7d85_21 e = .conforms ↔ aligned check_aabc3adf7d85_21 e :=
  aligned_iff check_aabc3adf7d85_21 e
example : tests check_aabc3adf7d85_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十一条（节选）　属于市人民政府重点支持、依托高等学校成立的教学和科学研究机构，高等学校应当在对外业务活动、经费管理、人事管理、招生以及人才培养等方面，按照国家和本市规定，给予其相对独立的自主权。
两类引用要求核对
-/
def check_5afeaa5b644d_21 : Rule :=
  ⟨"属于市人民政府重点支持、依托高等学校成立的教学和科学研究机构，高等学校应当在对外业务活动、经费管理、人事管理、招生以及人才培养等方面，", "按照国家和本市规定", .national, (some .municipal), "给予其相对独立的自主权"⟩
theorem rule_5afeaa5b644d_21 (e : Evidence) :
    review check_5afeaa5b644d_21 e = .conforms ↔ aligned check_5afeaa5b644d_21 e :=
  aligned_iff check_5afeaa5b644d_21 e
example : tests check_5afeaa5b644d_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十一条（节选）　对吸收与创新作出重大贡献的企业经营者、项目负责人和科技人员，企业应当在吸收与创新产品取得的收益中提取一定比例给予奖励，或者按照国家和本市有关规定将奖励额折算为股份或者出资比例，由受奖励人分享收益。
两类引用要求核对
-/
def check_c7d5c65f8696_21 : Rule :=
  ⟨"对吸收与创新作出重大贡献的企业经营者、项目负责人和科技人员，企业应当在吸收与创新产品取得的收益中提取一定比例给予奖励，或者", "按照国家和本市有关规定", .national, (some .municipal), "将奖励额折算为股份或者出资比例，由受奖励人分享收益"⟩
theorem rule_c7d5c65f8696_21 (e : Evidence) :
    review check_c7d5c65f8696_21 e = .conforms ↔ aligned check_c7d5c65f8696_21 e :=
  aligned_iff check_c7d5c65f8696_21 e
example : tests check_c7d5c65f8696_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十六条（节选）　骗取其他优惠待遇的，依照有关法律、法规的规定处理。
两类引用要求核对
-/
def check_c7d5c65f8696_26 : Rule :=
  ⟨"骗取其他优惠待遇的，", "依照有关法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_c7d5c65f8696_26 (e : Evidence) :
    review check_c7d5c65f8696_26 e = .conforms ↔ aligned check_c7d5c65f8696_26 e :=
  aligned_iff check_c7d5c65f8696_26 e
example : tests check_c7d5c65f8696_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十八条（节选）　注册在洋山特殊综合保税区内的企业，在洋山特殊综合保税区内提供交通运输服务、装卸搬运服务和仓储服务等取得的收入，按照国家规定免征增值税。
单类引用要求核对
-/
def check_cfdad18b2283_18 : Rule :=
  ⟨"注册在洋山特殊综合保税区内的企业，在洋山特殊综合保税区内提供交通运输服务、装卸搬运服务和仓储服务等取得的收入，", "按照国家规定", .national, none, "免征增值税"⟩
theorem rule_cfdad18b2283_18 (e : Evidence) :
    review check_cfdad18b2283_18 e = .conforms ↔ aligned check_cfdad18b2283_18 e :=
  aligned_iff check_cfdad18b2283_18 e
example : tests check_cfdad18b2283_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十一条（节选）　根据国家规定，实施跨境货物贸易、服务贸易和新型国际贸易结算便利化措施，临港新片区内商业银行在充分了解客户和业务并开展尽职审查的基础上，对区内符合条件的企业实行凭收付款指令直接办理贸易外汇收支业务。
单类引用要求核对
-/
def check_cfdad18b2283_21 : Rule :=
  ⟨"", "根据国家规定", .national, none, "实施跨境货物贸易、服务贸易和新型国际贸易结算便利化措施，临港新片区内商业银行在充分了解客户和业务并开展尽职审查的基础上，对区内符合条件的企业实行凭收付款指令直接办理贸易外汇收支业务"⟩
theorem rule_cfdad18b2283_21 (e : Evidence) :
    review check_cfdad18b2283_21 e = .conforms ↔ aligned check_cfdad18b2283_21 e :=
  aligned_iff check_cfdad18b2283_21 e
example : tests check_cfdad18b2283_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十四条（节选）　自贸试验区发展跨境技术交易服务，推动技术产权证券化交易模式创新，支持境外机构按照国家有关规定参与技术产权数字化产品投资交易；
单类引用要求核对
-/
def check_61edc11408c6_34 : Rule :=
  ⟨"自贸试验区发展跨境技术交易服务，推动技术产权证券化交易模式创新，支持境外机构", "按照国家有关规定", .national, none, "参与技术产权数字化产品投资交易"⟩
theorem rule_61edc11408c6_34 (e : Evidence) :
    review check_61edc11408c6_34 e = .conforms ↔ aligned check_61edc11408c6_34 e :=
  aligned_iff check_61edc11408c6_34 e
example : tests check_61edc11408c6_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十六条（节选）　人力资源社会保障部门支持自贸试验区内符合规定的用人单位、社会培训评价组织等按照国家和本市相关规定，开展职业技能等级认定、专项职业能力考核。
两类引用要求核对
-/
def check_61edc11408c6_36 : Rule :=
  ⟨"人力资源社会保障部门支持自贸试验区内符合规定的用人单位、社会培训评价组织等", "按照国家和本市相关规定", .national, (some .municipal), "开展职业技能等级认定、专项职业能力考核"⟩
theorem rule_61edc11408c6_36 (e : Evidence) :
    review check_61edc11408c6_36 e = .conforms ↔ aligned check_61edc11408c6_36 e :=
  aligned_iff check_61edc11408c6_36 e
example : tests check_61edc11408c6_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
