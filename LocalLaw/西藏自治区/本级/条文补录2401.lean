import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十三条（节选）　自治区人大常委会任免的国家机关工作人员，受警告、记过、记大过、降级处分的，原提请人应当报自治区人大常委会备案。
登记备案要求
-/
def check_6075cdd2f89f_23 : Rule := ⟨"自治区人大常委会任免的国家机关工作人员，受警告、记过、记大过、降级处分的，原提请人", none, "报自治区人大常委会", none, .register, "备案", ""⟩
theorem rule_6075cdd2f89f_23 (e : Evidence) :
    review check_6075cdd2f89f_23 e = .missing ↔ gap check_6075cdd2f89f_23 e :=
  gap_iff check_6075cdd2f89f_23 e
example : tests check_6075cdd2f89f_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第二十八条（节选）　记录应当载明主要的鉴定方法和过程，
登记备案要求
-/
def check_81acc089d611_28 : Rule := ⟨"记录", none, "", none, .register, "载明", "主要的鉴定方法和过程"⟩
theorem rule_81acc089d611_28 (e : Evidence) :
    review check_81acc089d611_28 e = .missing ↔ gap check_81acc089d611_28 e :=
  gap_iff check_81acc089d611_28 e
example : tests check_81acc089d611_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三十六条（节选）　多人参加司法鉴定，对鉴定意见有不同意见的，应当在司法鉴定意见书上注明。
登记备案要求
-/
def check_81acc089d611_36 : Rule := ⟨"多人参加司法鉴定，对鉴定意见有不同意见的，", none, "在司法鉴定意见书上", none, .register, "注明", ""⟩
theorem rule_81acc089d611_36 (e : Evidence) :
    review check_81acc089d611_36 e = .missing ↔ gap check_81acc089d611_36 e :=
  gap_iff check_81acc089d611_36 e
example : tests check_81acc089d611_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十一条（节选）　生产经营单位应当按照国家有关规定将本单位重大危险源及相应的安全措施、应急措施报所在地应急管理部门和有关部门备案；
登记备案要求
-/
def check_c565314c7ae0_21 : Rule := ⟨"生产经营单位", none, "按照国家有关规定将本单位重大危险源及相应的安全措施、应急措施报所在地应急管理部门和有关部门", none, .register, "备案", ""⟩
theorem rule_c565314c7ae0_21 (e : Evidence) :
    review check_c565314c7ae0_21 e = .missing ↔ gap check_c565314c7ae0_21 e :=
  gap_iff check_c565314c7ae0_21 e
example : tests check_c565314c7ae0_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十七条（节选）　宗教活动场所提供宗教服务，应当公开服务项目，
公示公开要求
-/
def check_72b689561d53_57 : Rule := ⟨"宗教活动场所提供宗教服务，", none, "", none, .publish, "公开", "服务项目"⟩
theorem rule_72b689561d53_57 (e : Evidence) :
    review check_72b689561d53_57 e = .missing ↔ gap check_72b689561d53_57 e :=
  gap_iff check_72b689561d53_57 e
example : tests check_72b689561d53_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十一条（节选）　宗教教职人员依法参加社会保险，宗教团体、宗教院校、宗教活动场所应当按照规定为其办理社会保险登记。
登记备案要求
-/
def check_72b689561d53_61 : Rule := ⟨"宗教教职人员依法参加社会保险，宗教团体、宗教院校、宗教活动场所", none, "按照规定为其办理社会保险", none, .register, "登记", ""⟩
theorem rule_72b689561d53_61 (e : Evidence) :
    review check_72b689561d53_61 e = .missing ↔ gap check_72b689561d53_61 e :=
  gap_iff check_72b689561d53_61 e
example : tests check_72b689561d53_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十条（节选）　利用财政资金设立的研究开发机构、高等院校应当向其主管部门提交科技成果转化情况年度报告，
报告报送要求
-/
def check_62a7c8aac3fc_20 : Rule := ⟨"利用财政资金设立的研究开发机构、高等院校", none, "向其主管部门", none, .report, "提交", "科技成果转化情况年度报告"⟩
theorem rule_62a7c8aac3fc_20 (e : Evidence) :
    review check_62a7c8aac3fc_20 e = .missing ↔ gap check_62a7c8aac3fc_20 e :=
  gap_iff check_62a7c8aac3fc_20 e
example : tests check_62a7c8aac3fc_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十一条（节选）　选民名单应当在选举日的二十日之前公布，
公示公开要求
-/
def check_758e72528b0c_31 : Rule := ⟨"选民名单", none, "在选举日的二十日之前", none, .publish, "公布", ""⟩
theorem rule_758e72528b0c_31 (e : Evidence) :
    review check_758e72528b0c_31 e = .missing ↔ gap check_758e72528b0c_31 e :=
  gap_iff check_758e72528b0c_31 e
example : tests check_758e72528b0c_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十二条（节选）　各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院等依照法定权限和程序制定的规范性文件，应当按照规定报送备案。
登记备案要求
-/
def check_f88e84215aea_42 : Rule := ⟨"各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院等依照法定权限和程序制定的规范性文件，", none, "按照规定报送", none, .register, "备案", ""⟩
theorem rule_f88e84215aea_42 (e : Evidence) :
    review check_f88e84215aea_42 e = .missing ↔ gap check_f88e84215aea_42 e :=
  gap_iff check_f88e84215aea_42 e
example : tests check_f88e84215aea_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十九条（节选）　人大常委会行使监督职权的情况，应当向本级人大报告，
报告报送要求
-/
def check_f88e84215aea_49 : Rule := ⟨"人大常委会行使监督职权的情况，", none, "向本级人大", none, .report, "报告", ""⟩
theorem rule_f88e84215aea_49 (e : Evidence) :
    review check_f88e84215aea_49 e = .missing ↔ gap check_f88e84215aea_49 e :=
  gap_iff check_f88e84215aea_49 e
example : tests check_f88e84215aea_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十八条（节选）　申请采伐许可证，应当提交有关采伐的地点、林种、树种、面积、蓄积、方式、更新措施和林木权属等相关材料。
报告报送要求
-/
def check_e48b5233847f_38 : Rule := ⟨"申请采伐许可证，", none, "", none, .report, "提交", "有关采伐的地点、林种、树种、面积、蓄积、方式、更新措施和林木权属等相关材料"⟩
theorem rule_e48b5233847f_38 (e : Evidence) :
    review check_e48b5233847f_38 e = .missing ↔ gap check_e48b5233847f_38 e :=
  gap_iff check_e48b5233847f_38 e
example : tests check_e48b5233847f_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十六条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_e48b5233847f_46 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_e48b5233847f_46 (e : Evidence) :
    review check_e48b5233847f_46 e = .missing ↔ gap check_e48b5233847f_46 e :=
  gap_iff check_e48b5233847f_46 e
example : tests check_e48b5233847f_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十九条（节选）　取得植物新品种权的农作物、林木、草品种，在生产经营推广时，应当向自治区人民政府农业农村、林业和草原主管部门备案，
登记备案要求
-/
def check_ff32757226c4_19 : Rule := ⟨"取得植物新品种权的农作物、林木、草品种，在生产经营推广时，", none, "向自治区人民政府农业农村、林业和草原主管部门", none, .register, "备案", ""⟩
theorem rule_ff32757226c4_19 (e : Evidence) :
    review check_ff32757226c4_19 e = .missing ↔ gap check_ff32757226c4_19 e :=
  gap_iff check_ff32757226c4_19 e
example : tests check_ff32757226c4_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二十三条（节选）　县级以上人民政府统计机构和有关部门制发的统计调查表，应当列明填报说明和指标解释。
登记备案要求
-/
def check_e43192586c54_23 : Rule := ⟨"县级以上人民政府统计机构和有关部门制发的统计调查表，", none, "", none, .register, "列明", "填报说明和指标解释"⟩
theorem rule_e43192586c54_23 (e : Evidence) :
    review check_e43192586c54_23 e = .missing ↔ gap check_e43192586c54_23 e :=
  gap_iff check_e43192586c54_23 e
example : tests check_e43192586c54_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十三条（节选）　应当发给离退休人员的各种费用，
文件送达要求
-/
def check_d526e8aaf9ea_13 : Rule := ⟨"", none, "", none, .deliver, "发给", "离退休人员的各种费用"⟩
theorem rule_d526e8aaf9ea_13 (e : Evidence) :
    review check_d526e8aaf9ea_13 e = .missing ↔ gap check_d526e8aaf9ea_13 e :=
  gap_iff check_d526e8aaf9ea_13 e
example : tests check_d526e8aaf9ea_13 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十四条（节选）　兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所经营单位，应当向所在地县级人民政府文化行政主管部门备案。
登记备案要求
-/
def check_b62d991f8e76_14 : Rule := ⟨"兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所经营单位，", none, "向所在地县级人民政府文化行政主管部门", none, .register, "备案", ""⟩
theorem rule_b62d991f8e76_14 (e : Evidence) :
    review check_b62d991f8e76_14 e = .missing ↔ gap check_b62d991f8e76_14 e :=
  gap_iff check_b62d991f8e76_14 e
example : tests check_b62d991f8e76_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第五十二条（节选）　行政机关、监察机关、司法机关依法没收的文物应当登记造册，
登记备案要求
-/
def check_51bd77633b37_52 : Rule := ⟨"行政机关、监察机关、司法机关依法没收的文物", none, "", none, .register, "登记", "造册"⟩
theorem rule_51bd77633b37_52 (e : Evidence) :
    review check_51bd77633b37_52 e = .missing ↔ gap check_51bd77633b37_52 e :=
  gap_iff check_51bd77633b37_52 e
example : tests check_51bd77633b37_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十二条（节选）　村民选举委员会应当将选举结果报乡、民族乡、镇人民政府和县(市、区)民政部门备案。
登记备案要求
-/
def check_86caae73d734_32 : Rule := ⟨"村民选举委员会", none, "将选举结果报乡、民族乡、镇人民政府和县(市、区)民政部门", none, .register, "备案", ""⟩
theorem rule_86caae73d734_32 (e : Evidence) :
    review check_86caae73d734_32 e = .missing ↔ gap check_86caae73d734_32 e :=
  gap_iff check_86caae73d734_32 e
example : tests check_86caae73d734_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第九条（节选）　依法划定的民用机场规划用地保护区域、净空保护区域和电磁环境保护区域应当向社会公布。
公示公开要求
-/
def check_655d09f74285_9 : Rule := ⟨"依法划定的民用机场规划用地保护区域、净空保护区域和电磁环境保护区域", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_655d09f74285_9 (e : Evidence) :
    review check_655d09f74285_9 e = .missing ↔ gap check_655d09f74285_9 e :=
  gap_iff check_655d09f74285_9 e
example : tests check_655d09f74285_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十一条（节选）　自治区水污染物排放标准应当报国务院生态环境主管部门备案。
登记备案要求
-/
def check_1b3607fc53e0_11 : Rule := ⟨"自治区水污染物排放标准", none, "报国务院生态环境主管部门", none, .register, "备案", ""⟩
theorem rule_1b3607fc53e0_11 (e : Evidence) :
    review check_1b3607fc53e0_11 e = .missing ↔ gap check_1b3607fc53e0_11 e :=
  gap_iff check_1b3607fc53e0_11 e
example : tests check_1b3607fc53e0_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十八条（节选）　专职消防队组建后，应当报请当地人民政府消防救援机构验收，
报告报送要求
-/
def check_a62c00e7ea04_28 : Rule := ⟨"专职消防队组建后，", none, "", none, .report, "报请", "当地人民政府消防救援机构验收"⟩
theorem rule_a62c00e7ea04_28 (e : Evidence) :
    review check_a62c00e7ea04_28 e = .missing ↔ gap check_a62c00e7ea04_28 e :=
  gap_iff check_a62c00e7ea04_28 e
example : tests check_a62c00e7ea04_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十八条（节选）　法规草案的起草单位应当主动向有关的专门委员会和常务委员会工作机构报告起草工作情况。
报告报送要求
-/
def check_53969ad9ee78_18 : Rule := ⟨"法规草案的起草单位", some "主动", "向有关的专门委员会和常务委员会工作机构", none, .report, "报告", "起草工作情况"⟩
theorem rule_53969ad9ee78_18 (e : Evidence) :
    review check_53969ad9ee78_18 e = .missing ↔ gap check_53969ad9ee78_18 e :=
  gap_iff check_53969ad9ee78_18 e
example : tests check_53969ad9ee78_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十六条（节选）　对来源于中华人民共和国境外的上述信息，应当通知有关机构采取技术措施和其他必要措施阻断传播。
通知告知要求
-/
def check_40f5add89353_16 : Rule := ⟨"对来源于中华人民共和国境外的上述信息，", none, "", none, .notify, "通知", "有关机构采取技术措施和其他必要措施阻断传播"⟩
theorem rule_40f5add89353_16 (e : Evidence) :
    review check_40f5add89353_16 e = .missing ↔ gap check_40f5add89353_16 e :=
  gap_iff check_40f5add89353_16 e
example : tests check_40f5add89353_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第三十条（节选）　职工代表大会的决议、决定、办法、方案以及职工代表提案的落实和办理情况，应当向下一次职工代表大会报告。
报告报送要求
-/
def check_573444d651a1_30 : Rule := ⟨"职工代表大会的决议、决定、办法、方案以及职工代表提案的落实和办理情况，", none, "向下一次职工代表大会", none, .report, "报告", ""⟩
theorem rule_573444d651a1_30 (e : Evidence) :
    review check_573444d651a1_30 e = .missing ↔ gap check_573444d651a1_30 e :=
  gap_iff check_573444d651a1_30 e
example : tests check_573444d651a1_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二十六条（节选）　县级以上人民政府工作部门制定的行政规范性文件，应当于发布之日起十五日内报本级人民政府和上一级行政主管部门备案；
登记备案要求
-/
def check_d6e4d08b4c84_26 : Rule := ⟨"县级以上人民政府工作部门制定的行政规范性文件，", none, "于发布之日起十五日内报本级人民政府和上一级行政主管部门", none, .register, "备案", ""⟩
theorem rule_d6e4d08b4c84_26 (e : Evidence) :
    review check_d6e4d08b4c84_26 e = .missing ↔ gap check_d6e4d08b4c84_26 e :=
  gap_iff check_d6e4d08b4c84_26 e
example : tests check_d6e4d08b4c84_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
