import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二十五条（节选）　县级以上人民政府应当采取措施促进经营性人力资源服务机构发展，
明示途径核对
-/
def check_be873c80843f_25 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "促进经营性人力资源服务机构发展"⟩
theorem rule_be873c80843f_25 (e : Evidence) :
    review check_be873c80843f_25 e = .met ↔ fulfilled check_be873c80843f_25 e :=
  met_iff check_be873c80843f_25 e
example : tests check_be873c80843f_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十条（节选）　专项工作评议会议前，自治区人民代表大会常务委员会主任会议应当根据评议内容，组成调研组调研。
遵照依据核对
-/
def check_015693da6be6_10 : Rule := ⟨"专项工作评议会议前，自治区人民代表大会常务委员会主任会议", .source, "根据", "评议内容", "组成调研组调研"⟩
theorem rule_015693da6be6_10 (e : Evidence) :
    review check_015693da6be6_10 e = .met ↔ fulfilled check_015693da6be6_10 e :=
  met_iff check_015693da6be6_10 e
example : tests check_015693da6be6_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十二条（节选）　执法检查组在执法检查过程中，发现的违法问题和有关单位、个人反映的具体问题，应当依照法定程序办理，
遵照依据核对
-/
def check_f30a440b444a_12 : Rule := ⟨"执法检查组在执法检查过程中，发现的违法问题和有关单位、个人反映的具体问题，", .source, "依照", "法定程序", "办理"⟩
theorem rule_f30a440b444a_12 (e : Evidence) :
    review check_f30a440b444a_12 e = .met ↔ fulfilled check_f30a440b444a_12 e :=
  met_iff check_f30a440b444a_12 e
example : tests check_f30a440b444a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第十七条（节选）　掌握国家秘密的国家工作人员应当按照规定报告个人持有的属于国家秘密的文件、资料和其他物品的情况以及涉及国家安全的事项。
遵照依据核对
-/
def check_2e27e3878e01_17 : Rule := ⟨"掌握国家秘密的国家工作人员", .source, "按照", "规定", "报告个人持有的属于国家秘密的文件、资料和其他物品的情况以及涉及国家安全的事项"⟩
theorem rule_2e27e3878e01_17 (e : Evidence) :
    review check_2e27e3878e01_17 e = .met ↔ fulfilled check_2e27e3878e01_17 e :=
  met_iff check_2e27e3878e01_17 e
example : tests check_2e27e3878e01_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第十四条（节选）　受托方运输、利用、处置工业固体废物，应当依照有关法律法规的规定和合同约定履行污染防治要求，
遵照依据核对
-/
def check_8ec04bb8721f_14 : Rule := ⟨"受托方运输、利用、处置工业固体废物，", .source, "依照", "有关法律法规的规定和合同约定", "履行污染防治要求"⟩
theorem rule_8ec04bb8721f_14 (e : Evidence) :
    review check_8ec04bb8721f_14 e = .met ↔ fulfilled check_8ec04bb8721f_14 e :=
  met_iff check_8ec04bb8721f_14 e
example : tests check_8ec04bb8721f_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第七条（节选）　自治区应当采取措施，扫除藏族公民中的中青年的藏文文盲。
明示途径核对
-/
def check_530fdc978db8_7 : Rule := ⟨"自治区", .means, "采取", "措施", "扫除藏族公民中的中青年的藏文文盲"⟩
theorem rule_530fdc978db8_7 (e : Evidence) :
    review check_530fdc978db8_7 e = .met ↔ fulfilled check_530fdc978db8_7 e :=
  met_iff check_530fdc978db8_7 e
example : tests check_530fdc978db8_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十条（节选）　教科书的编写、审定及出版应当按照国家和自治区有关规定执行。
遵照依据核对
-/
def check_b7c3d480147a_40 : Rule := ⟨"教科书的编写、审定及出版", .source, "按照", "国家和自治区有关规定", "执行"⟩
theorem rule_b7c3d480147a_40 (e : Evidence) :
    review check_b7c3d480147a_40 e = .met ↔ fulfilled check_b7c3d480147a_40 e :=
  met_iff check_b7c3d480147a_40 e
example : tests check_b7c3d480147a_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十六条（节选）　县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_0dd80e945d31_26 : Rule := ⟨"县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_0dd80e945d31_26 (e : Evidence) :
    review check_0dd80e945d31_26 e = .met ↔ fulfilled check_0dd80e945d31_26 e :=
  met_iff check_0dd80e945d31_26 e
example : tests check_0dd80e945d31_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十七条（节选）　成员资格终止的，农牧民专业合作社应当按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额；
遵照依据核对
-/
def check_d65b11640eb8_17 : Rule := ⟨"成员资格终止的，农牧民专业合作社", .source, "按照", "章程规定的方式和期限", "退还记载在该成员账户内的出资额和公积金份额"⟩
theorem rule_d65b11640eb8_17 (e : Evidence) :
    review check_d65b11640eb8_17 e = .met ↔ fulfilled check_d65b11640eb8_17 e :=
  met_iff check_d65b11640eb8_17 e
example : tests check_d65b11640eb8_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第八条（节选）　人大常委会应当根据本行政区域实际，围绕关系稳定发展生态强边工作大局和群众切身利益、社会普遍关注的重大问题，
遵照依据核对
-/
def check_f88e84215aea_8 : Rule := ⟨"人大常委会", .source, "根据", "本行政区域实际", "围绕关系稳定发展生态强边工作大局和群众切身利益、社会普遍关注的重大问题"⟩
theorem rule_f88e84215aea_8 (e : Evidence) :
    review check_f88e84215aea_8 e = .met ↔ fulfilled check_f88e84215aea_8 e :=
  met_iff check_f88e84215aea_8 e
example : tests check_f88e84215aea_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第五条（节选）　负有国防教育职责的部门在全民国防教育日，应当采取多种形式组织开展国防教育活动。
明示途径核对
-/
def check_0d8d622ac03a_5 : Rule := ⟨"负有国防教育职责的部门在全民国防教育日，", .means, "采取", "多种形式", "组织开展国防教育活动"⟩
theorem rule_0d8d622ac03a_5 (e : Evidence) :
    review check_0d8d622ac03a_5 e = .met ↔ fulfilled check_0d8d622ac03a_5 e :=
  met_iff check_0d8d622ac03a_5 e
example : tests check_0d8d622ac03a_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第五条（节选）　学校和其他教育机构应当根据国家和本自治区的有关规定，自主进行教师管理工作。
遵照依据核对
-/
def check_6ebbc5830e5a_5 : Rule := ⟨"学校和其他教育机构", .source, "根据", "国家和本自治区的有关规定", "自主进行教师管理工作"⟩
theorem rule_6ebbc5830e5a_5 (e : Evidence) :
    review check_6ebbc5830e5a_5 e = .met ↔ fulfilled check_6ebbc5830e5a_5 e :=
  met_iff check_6ebbc5830e5a_5 e
example : tests check_6ebbc5830e5a_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十三条（节选）　未成年人家庭聘请的家政服务人员应当按照合同约定履行照护义务，
遵照依据核对
-/
def check_4bf38e4a815f_43 : Rule := ⟨"未成年人家庭聘请的家政服务人员", .source, "按照", "合同约定", "履行照护义务"⟩
theorem rule_4bf38e4a815f_43 (e : Evidence) :
    review check_4bf38e4a815f_43 e = .met ↔ fulfilled check_4bf38e4a815f_43 e :=
  met_iff check_4bf38e4a815f_43 e
example : tests check_4bf38e4a815f_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十五条（节选）　各级各类档案馆（室）对档案进行计算机数字化的，应当采取安全措施，确保档案信息安全。
明示途径核对
-/
def check_2baa97a9bbce_35 : Rule := ⟨"各级各类档案馆（室）对档案进行计算机数字化的，", .means, "采取", "安全措施", "确保档案信息安全"⟩
theorem rule_2baa97a9bbce_35 (e : Evidence) :
    review check_2baa97a9bbce_35 e = .met ↔ fulfilled check_2baa97a9bbce_35 e :=
  met_iff check_2baa97a9bbce_35 e
example : tests check_2baa97a9bbce_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十四条（节选）　国有林场应当根据生态区位、资源禀赋、生态建设需要等因素，科学确定发展目标和任务，
遵照依据核对
-/
def check_e48b5233847f_34 : Rule := ⟨"国有林场", .source, "根据", "生态区位、资源禀赋、生态建设需要等因素", "科学确定发展目标和任务"⟩
theorem rule_e48b5233847f_34 (e : Evidence) :
    review check_e48b5233847f_34 e = .met ↔ fulfilled check_e48b5233847f_34 e :=
  met_iff check_e48b5233847f_34 e
example : tests check_e48b5233847f_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十三条（节选）　国家机关、人民团体、企业事业单位、民办非企业单位等用人单位，应当按照不低于本单位在职职工总数1.5%的比例安排残疾人就业。
遵照依据核对
-/
def check_1dfd55235607_33 : Rule := ⟨"国家机关、人民团体、企业事业单位、民办非企业单位等用人单位，", .source, "按照", "不低于本单位在职职工总数1.5%的比例", "安排残疾人就业"⟩
theorem rule_1dfd55235607_33 (e : Evidence) :
    review check_1dfd55235607_33 e = .met ↔ fulfilled check_1dfd55235607_33 e :=
  met_iff check_1dfd55235607_33 e
example : tests check_1dfd55235607_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十六条（节选）　文化、广播电影电视、新闻出版等有关行政部门和单位，应当通过广播、报刊、影视、网络等形式，宣传残疾人事业、残疾人自强模范和扶残助残先进事迹，
明示途径核对
-/
def check_1dfd55235607_46 : Rule := ⟨"文化、广播电影电视、新闻出版等有关行政部门和单位，", .means, "通过", "广播、报刊、影视、网络等形式", "宣传残疾人事业、残疾人自强模范和扶残助残先进事迹"⟩
theorem rule_1dfd55235607_46 (e : Evidence) :
    review check_1dfd55235607_46 e = .met ↔ fulfilled check_1dfd55235607_46 e :=
  met_iff check_1dfd55235607_46 e
example : tests check_1dfd55235607_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十条（节选）　水土保持规划应当与土地利用总体规划、水资源规划、城乡规划和环境保护规划等相协调。
协调关系核对
-/
def check_e236ca883642_10 : Rule := ⟨"水土保持规划", .relation, "与", "土地利用总体规划、水资源规划、城乡规划和环境保护规划等", "相协调"⟩
theorem rule_e236ca883642_10 (e : Evidence) :
    review check_e236ca883642_10 e = .met ↔ fulfilled check_e236ca883642_10 e :=
  met_iff check_e236ca883642_10 e
example : tests check_e236ca883642_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十一条（节选）　矿山各产尘作业点，必须采取综合防尘措施，控制粉尘危害，
明示途径核对
-/
def check_6dd67b2d6b66_21 : Rule := ⟨"矿山各产尘作业点，", .means, "采取", "综合防尘措施", "控制粉尘危害"⟩
theorem rule_6dd67b2d6b66_21 (e : Evidence) :
    review check_6dd67b2d6b66_21 e = .met ↔ fulfilled check_6dd67b2d6b66_21 e :=
  met_iff check_6dd67b2d6b66_21 e
example : tests check_6dd67b2d6b66_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第九条（节选）　有关机关或单位应当按主管机关规定的时限将协商结果报告主管机关。
遵照依据核对
-/
def check_c081b77cdcfa_9 : Rule := ⟨"有关机关或单位", .source, "按", "主管机关规定的时限将协商结果", "报告主管机关"⟩
theorem rule_c081b77cdcfa_9 (e : Evidence) :
    review check_c081b77cdcfa_9 e = .met ↔ fulfilled check_c081b77cdcfa_9 e :=
  met_iff check_c081b77cdcfa_9 e
example : tests check_c081b77cdcfa_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三十五条（节选）　重大工程建设可能造成生态和地质环境影响的，建设单位应当根据工程沿线生态和地质环境敏感脆弱区域状况，制定沿线生态和地质环境监测方案，
遵照依据核对
-/
def check_ded72bf6e466_35 : Rule := ⟨"重大工程建设可能造成生态和地质环境影响的，建设单位", .source, "根据", "工程沿线生态和地质环境敏感脆弱区域状况", "制定沿线生态和地质环境监测方案"⟩
theorem rule_ded72bf6e466_35 (e : Evidence) :
    review check_ded72bf6e466_35 e = .met ↔ fulfilled check_ded72bf6e466_35 e :=
  met_iff check_ded72bf6e466_35 e
example : tests check_ded72bf6e466_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第三十八条（节选）　图书馆、文化馆、博物馆、科技馆、展览馆等公共文化机构和非物质文化遗产学术研究机构、保护机构以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示。
遵照依据核对
-/
def check_2f78473c90f6_38 : Rule := ⟨"图书馆、文化馆、博物馆、科技馆、展览馆等公共文化机构和非物质文化遗产学术研究机构、保护机构以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .source, "根据", "各自业务范围", "开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示"⟩
theorem rule_2f78473c90f6_38 (e : Evidence) :
    review check_2f78473c90f6_38 e = .met ↔ fulfilled check_2f78473c90f6_38 e :=
  met_iff check_2f78473c90f6_38 e
example : tests check_2f78473c90f6_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第八条（节选）　布达拉宫文化遗产的保护管理经费和维修资金，应当按照国家法律法规的有关规定，专款专用，
遵照依据核对
-/
def check_bc75d3aab00d_8 : Rule := ⟨"布达拉宫文化遗产的保护管理经费和维修资金，", .source, "按照", "国家法律法规的有关规定", "专款专用"⟩
theorem rule_bc75d3aab00d_8 (e : Evidence) :
    review check_bc75d3aab00d_8 e = .met ↔ fulfilled check_bc75d3aab00d_8 e :=
  met_iff check_bc75d3aab00d_8 e
example : tests check_bc75d3aab00d_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十一条（节选）　建筑工程造价，应当根据施工条件、工程技术要求和市场供求变化等因素确定。
遵照依据核对
-/
def check_06ac4c5cfcec_31 : Rule := ⟨"建筑工程造价，", .source, "根据", "施工条件、工程技术要求和市场供求变化等因素", "确定"⟩
theorem rule_06ac4c5cfcec_31 (e : Evidence) :
    review check_06ac4c5cfcec_31 e = .met ↔ fulfilled check_06ac4c5cfcec_31 e :=
  met_iff check_06ac4c5cfcec_31 e
example : tests check_06ac4c5cfcec_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第十二条（节选）　抗旱预案的内容应当根据抗旱工作的实际需要，适时进行调整修改。
遵照依据核对
-/
def check_cc96109000b4_12 : Rule := ⟨"抗旱预案的内容", .source, "根据", "抗旱工作的实际需要", "适时进行调整修改"⟩
theorem rule_cc96109000b4_12 (e : Evidence) :
    review check_cc96109000b4_12 e = .met ↔ fulfilled check_cc96109000b4_12 e :=
  met_iff check_cc96109000b4_12 e
example : tests check_cc96109000b4_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十一条（节选）　重点旅游城镇的新区规划和旧区改造，其建筑规模和风格应当与当地特色、历史风貌和周围景观相协调。
协调关系核对
-/
def check_88912db05c36_31 : Rule := ⟨"重点旅游城镇的新区规划和旧区改造，其建筑规模和风格", .relation, "与", "当地特色、历史风貌和周围景观", "相协调"⟩
theorem rule_88912db05c36_31 (e : Evidence) :
    review check_88912db05c36_31 e = .met ↔ fulfilled check_88912db05c36_31 e :=
  met_iff check_88912db05c36_31 e
example : tests check_88912db05c36_31 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十九条（节选）　用于气象业务和服务的无线电频率占用费应当按国家有关规定执行。
遵照依据核对
-/
def check_dab0a617fa17_19 : Rule := ⟨"用于气象业务和服务的无线电频率占用费", .source, "按", "国家有关规定", "执行"⟩
theorem rule_dab0a617fa17_19 (e : Evidence) :
    review check_dab0a617fa17_19 e = .met ↔ fulfilled check_dab0a617fa17_19 e :=
  met_iff check_dab0a617fa17_19 e
example : tests check_dab0a617fa17_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十三条（节选）　国民经济和社会发展规划以及城市总体规划的编制、重大建设项目的布局，应当与当地水资源条件和防洪要求相适应，
适应关系核对
-/
def check_f40b13485c62_23 : Rule := ⟨"国民经济和社会发展规划以及城市总体规划的编制、重大建设项目的布局，", .relation, "与", "当地水资源条件和防洪要求", "相适应"⟩
theorem rule_f40b13485c62_23 (e : Evidence) :
    review check_f40b13485c62_23 e = .met ↔ fulfilled check_f40b13485c62_23 e :=
  met_iff check_f40b13485c62_23 e
example : tests check_f40b13485c62_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十七条（节选）　自治区人民政府应当按照国务院的规定，削减和控制本行政区域的重点水污染物排放总量；
遵照依据核对
-/
def check_1b3607fc53e0_17 : Rule := ⟨"自治区人民政府", .source, "按照", "国务院的规定", "削减和控制本行政区域的重点水污染物排放总量"⟩
theorem rule_1b3607fc53e0_17 (e : Evidence) :
    review check_1b3607fc53e0_17 e = .met ↔ fulfilled check_1b3607fc53e0_17 e :=
  met_iff check_1b3607fc53e0_17 e
example : tests check_1b3607fc53e0_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十二条（节选）　立法建议项目应当采用书面形式，主要内容包括立法项目的名称，
明示途径核对
-/
def check_53969ad9ee78_12 : Rule := ⟨"立法建议项目", .means, "采用", "书面形式", "主要内容包括立法项目的名称"⟩
theorem rule_53969ad9ee78_12 (e : Evidence) :
    review check_53969ad9ee78_12 e = .met ↔ fulfilled check_53969ad9ee78_12 e :=
  met_iff check_53969ad9ee78_12 e
example : tests check_53969ad9ee78_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十七条（节选）　自治区人民政府年度立法计划应当与自治区人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_53969ad9ee78_17 : Rule := ⟨"自治区人民政府年度立法计划", .relation, "与", "自治区人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_53969ad9ee78_17 (e : Evidence) :
    review check_53969ad9ee78_17 e = .met ↔ fulfilled check_53969ad9ee78_17 e :=
  met_iff check_53969ad9ee78_17 e
example : tests check_53969ad9ee78_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第八条（节选）　自治区通信主管部门、县级以上人民政府及其有关部门、电信业务经营者、新闻媒体等，应当通过多种形式，宣传普及通信设施建设与保护法律法规、政策措施以及通信设施安全、电磁辐射等知识，
明示途径核对
-/
def check_6c815ebee569_8 : Rule := ⟨"自治区通信主管部门、县级以上人民政府及其有关部门、电信业务经营者、新闻媒体等，", .means, "通过", "多种形式", "宣传普及通信设施建设与保护法律法规、政策措施以及通信设施安全、电磁辐射等知识"⟩
theorem rule_6c815ebee569_8 (e : Evidence) :
    review check_6c815ebee569_8 e = .met ↔ fulfilled check_6c815ebee569_8 e :=
  met_iff check_6c815ebee569_8 e
example : tests check_6c815ebee569_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十二条（节选）　通信设施建设应当与当地自然环境、城乡建设风貌相协调，
协调关系核对
-/
def check_6c815ebee569_12 : Rule := ⟨"通信设施建设", .relation, "与", "当地自然环境、城乡建设风貌", "相协调"⟩
theorem rule_6c815ebee569_12 (e : Evidence) :
    review check_6c815ebee569_12 e = .met ↔ fulfilled check_6c815ebee569_12 e :=
  met_iff check_6c815ebee569_12 e
example : tests check_6c815ebee569_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第二十条（节选）　邮政企业向用户提供普遍服务，应当按照邮政普遍服务标准执行。
遵照依据核对
-/
def check_0d2d1d5d9e34_20 : Rule := ⟨"邮政企业向用户提供普遍服务，", .source, "按照", "邮政普遍服务标准", "执行"⟩
theorem rule_0d2d1d5d9e34_20 (e : Evidence) :
    review check_0d2d1d5d9e34_20 e = .met ↔ fulfilled check_0d2d1d5d9e34_20 e :=
  met_iff check_0d2d1d5d9e34_20 e
example : tests check_0d2d1d5d9e34_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十三条（节选）　有关单位布设高压输电线路、通信线路、有线广播线路或使用干扰性电气设备、腐蚀性设备时，必须采取必要的措施，符合保护相关地区内原有电信设施的技术安全标准。
明示途径核对
-/
def check_c351da1cef2c_33 : Rule := ⟨"有关单位布设高压输电线路、通信线路、有线广播线路或使用干扰性电气设备、腐蚀性设备时，", .means, "采取", "必要的措施", "符合保护相关地区内原有电信设施的技术安全标准"⟩
theorem rule_c351da1cef2c_33 (e : Evidence) :
    review check_c351da1cef2c_33 e = .met ↔ fulfilled check_c351da1cef2c_33 e :=
  met_iff check_c351da1cef2c_33 e
example : tests check_c351da1cef2c_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第六条（节选）　县级以上人民代表大会常务委员会预算审查监督工作应当与国有资产监督工作相结合，
结合关系核对
-/
def check_fff913ea8e78_6 : Rule := ⟨"县级以上人民代表大会常务委员会预算审查监督工作", .relation, "与", "国有资产监督工作", "相结合"⟩
theorem rule_fff913ea8e78_6 (e : Evidence) :
    review check_fff913ea8e78_6 e = .met ↔ fulfilled check_fff913ea8e78_6 e :=
  met_iff check_fff913ea8e78_6 e
example : tests check_fff913ea8e78_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三十二条（节选）　县级以上人民代表大会常务委员会应当结合本级人民代表大会财政经济委员会的审查结果报告，对预算调整方案进行审查，
结合情形核对
-/
def check_fff913ea8e78_32 : Rule := ⟨"县级以上人民代表大会常务委员会", .circumstance, "结合", "本级人民代表大会财政经济委员会的审查结果报告", "对预算调整方案进行审查"⟩
theorem rule_fff913ea8e78_32 (e : Evidence) :
    review check_fff913ea8e78_32 e = .met ↔ fulfilled check_fff913ea8e78_32 e :=
  met_iff check_fff913ea8e78_32 e
example : tests check_fff913ea8e78_32 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
