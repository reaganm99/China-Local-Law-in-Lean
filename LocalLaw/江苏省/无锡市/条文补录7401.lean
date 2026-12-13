import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十八条（节选）　不动产登记资料按照档案管理相关规定进行归档管理。
明列依据与办理记录核对
-/
def check_adf5ac18c003_58 : Rule :=
  ⟨"不动产登记资料", .record, .rule, "按照档案管理相关规定", "进行归档管理"⟩
theorem rule_adf5ac18c003_58 (e : Evidence) :
    review check_adf5ac18c003_58 e = .matched ↔ confirmed check_adf5ac18c003_58 e :=
  matched_iff check_adf5ac18c003_58 e
example : tests check_adf5ac18c003_58 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第四条（节选）　发展改革、科技、财政、人力资源社会保障、自然资源规划、生态环境、交通运输、农业农村、商务、行政审批、市场监管、地方金融监管、教育、统计、税务等部门按照各自职责，共同做好中小企业转型发展工作。
明列依据与办理记录核对
-/
def check_f3e718aa6b43_4 : Rule :=
  ⟨"发展改革、科技、财政、人力资源社会保障、自然资源规划、生态环境、交通运输、农业农村、商务、行政审批、市场监管、地方金融监管、教育、统计、税务等部门", .record, .division, "按照各自职责", "共同做好中小企业转型发展工作"⟩
theorem rule_f3e718aa6b43_4 (e : Evidence) :
    review check_f3e718aa6b43_4 e = .matched ↔ confirmed check_f3e718aa6b43_4 e :=
  matched_iff check_f3e718aa6b43_4 e
example : tests check_f3e718aa6b43_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十二条（节选）　高层次创新创业团队和人才在本市自主创业的，按照规定给予资助。
明列依据与办理记录核对
-/
def check_f3e718aa6b43_12 : Rule :=
  ⟨"高层次创新创业团队和人才在本市自主创业的，", .record, .rule, "按照规定", "给予资助"⟩
theorem rule_f3e718aa6b43_12 (e : Evidence) :
    review check_f3e718aa6b43_12 e = .matched ↔ confirmed check_f3e718aa6b43_12 e :=
  matched_iff check_f3e718aa6b43_12 e
example : tests check_f3e718aa6b43_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第二条（节选）　客运出租汽车是指按照乘客要求提供运送服务，
明列依据与办理记录核对
-/
def check_75b813b18933_2 : Rule :=
  ⟨"客运出租汽车是指", .record, .requirement, "按照乘客要求", "提供运送服务"⟩
theorem rule_75b813b18933_2 (e : Evidence) :
    review check_75b813b18933_2 e = .matched ↔ confirmed check_75b813b18933_2 e :=
  matched_iff check_75b813b18933_2 e
example : tests check_75b813b18933_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十九条（节选）　由建设单位、产权单位或者使用单位负责管理的城市照明设施，应当按照市、县级市城市照明管理机构的要求，保证正常启闭。
明列依据与办理记录核对
-/
def check_40e31bcb6950_39 : Rule :=
  ⟨"由建设单位、产权单位或者使用单位负责管理的城市照明设施，", .duty, .requirement, "按照市、县级市城市照明管理机构的要求", "保证正常启闭"⟩
theorem rule_40e31bcb6950_39 (e : Evidence) :
    review check_40e31bcb6950_39 e = .matched ↔ confirmed check_40e31bcb6950_39 e :=
  matched_iff check_40e31bcb6950_39 e
example : tests check_40e31bcb6950_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第四十条（节选）　城市规划区内的古树名木保护和管理，按照有关规定执行。
明列依据与办理记录核对
-/
def check_de93a6ce8d7a_40 : Rule :=
  ⟨"城市规划区内的古树名木保护和管理，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_de93a6ce8d7a_40 (e : Evidence) :
    review check_de93a6ce8d7a_40 e = .matched ↔ confirmed check_de93a6ce8d7a_40 e :=
  matched_iff check_de93a6ce8d7a_40 e
example : tests check_de93a6ce8d7a_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十四条（节选）　建设工程质量检测机构接受建设单位的委托，按照规定对涉及结构安全的项目进行抽样检测，
明列依据与办理记录核对
-/
def check_baea46f1855e_34 : Rule :=
  ⟨"建设工程质量检测机构接受建设单位的委托，", .record, .rule, "按照规定", "对涉及结构安全的项目进行抽样检测"⟩
theorem rule_baea46f1855e_34 (e : Evidence) :
    review check_baea46f1855e_34 e = .matched ↔ confirmed check_baea46f1855e_34 e :=
  matched_iff check_baea46f1855e_34 e
example : tests check_baea46f1855e_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第十一条（节选）　兼职督学因参加教育督导工作产生的交通、食宿、劳务等费用，按照规定纳入教育督导经费列支。
明列依据与办理记录核对
-/
def check_a851c0dc8868_11 : Rule :=
  ⟨"兼职督学因参加教育督导工作产生的交通、食宿、劳务等费用，", .record, .rule, "按照规定", "纳入教育督导经费列支"⟩
theorem rule_a851c0dc8868_11 (e : Evidence) :
    review check_a851c0dc8868_11 e = .matched ↔ confirmed check_a851c0dc8868_11 e :=
  matched_iff check_a851c0dc8868_11 e
example : tests check_a851c0dc8868_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第七条（节选）　旅游行业组织依照法律、法规和章程的规定，制定行业经营规范和服务标准，
明列依据与办理记录核对
-/
def check_59f5b49100cd_7 : Rule :=
  ⟨"旅游行业组织", .record, .rule, "依照法律、法规和章程的规定", "制定行业经营规范和服务标准"⟩
theorem rule_59f5b49100cd_7 (e : Evidence) :
    review check_59f5b49100cd_7 e = .matched ↔ confirmed check_59f5b49100cd_7 e :=
  matched_iff check_59f5b49100cd_7 e
example : tests check_59f5b49100cd_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十五条（节选）　档案行政管理部门对进馆单位的档案工作实行年度评估，按照规定对档案综合管理情况进行检查和指导。
明列依据与办理记录核对
-/
def check_494774c1e335_15 : Rule :=
  ⟨"档案行政管理部门对进馆单位的档案工作实行年度评估，", .record, .rule, "按照规定", "对档案综合管理情况进行检查和指导"⟩
theorem rule_494774c1e335_15 (e : Evidence) :
    review check_494774c1e335_15 e = .matched ↔ confirmed check_494774c1e335_15 e :=
  matched_iff check_494774c1e335_15 e
example : tests check_494774c1e335_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第三十五条（节选）　符合条件的残疾人集中就业单位、残疾人辅助性就业机构以及残疾人从事个体经营活动的，按照国家、省、市规定享受税收优惠、社会保险补贴、小额信贷扶持以及用电、用水、用气价格优惠等生产经营方面的扶持政策。
明列依据与办理记录核对
-/
def check_cd04728146cd_35 : Rule :=
  ⟨"符合条件的残疾人集中就业单位、残疾人辅助性就业机构以及残疾人从事个体经营活动的，", .record, .rule, "按照国家、省、市规定", "享受税收优惠、社会保险补贴、小额信贷扶持以及用电、用水、用气价格优惠等生产经营方面的扶持政策"⟩
theorem rule_cd04728146cd_35 (e : Evidence) :
    review check_cd04728146cd_35 e = .matched ↔ confirmed check_cd04728146cd_35 e :=
  matched_iff check_cd04728146cd_35 e
example : tests check_cd04728146cd_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十九条（节选）　饮用水水源保护区和准保护区的范围按照法定程序确定和调整。
明列依据与办理记录核对
-/
def check_163d6b0a7b41_39 : Rule :=
  ⟨"饮用水水源保护区和准保护区的范围", .record, .process, "按照法定程序", "确定和调整"⟩
theorem rule_163d6b0a7b41_39 (e : Evidence) :
    review check_163d6b0a7b41_39 e = .matched ↔ confirmed check_163d6b0a7b41_39 e :=
  matched_iff check_163d6b0a7b41_39 e
example : tests check_163d6b0a7b41_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十二条（节选）　湿地自然保护区、湿地公园、湿地保护小区的设立、调整和管理，按照国家和省、市有关规定执行。
明列依据与办理记录核对
-/
def check_11af47361a40_22 : Rule :=
  ⟨"湿地自然保护区、湿地公园、湿地保护小区的设立、调整和管理，", .record, .rule, "按照国家和省、市有关规定", "执行"⟩
theorem rule_11af47361a40_22 (e : Evidence) :
    review check_11af47361a40_22 e = .matched ↔ confirmed check_11af47361a40_22 e :=
  matched_iff check_11af47361a40_22 e
example : tests check_11af47361a40_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十六条（节选）　市、县级市人民政府根据生活垃圾分类管理实际，制定实施方案；
实际情况和需要核对
-/
def check_9e42d22ba14c_16 : Rule :=
  ⟨"市、县级市人民政府", .record, .circumstance, "根据生活垃圾分类管理实际", "制定实施方案"⟩
theorem rule_9e42d22ba14c_16 (e : Evidence) :
    review check_9e42d22ba14c_16 e = .matched ↔ confirmed check_9e42d22ba14c_16 e :=
  matched_iff check_9e42d22ba14c_16 e
example : tests check_9e42d22ba14c_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
