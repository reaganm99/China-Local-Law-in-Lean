import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十六条（节选）　郑州新郑国际机场应当利用第五航权，吸引、鼓励国外航空公司执飞郑州新郑国际机场，在平等互利的基础上允许外国航空公司承载经郑州至第三国的客货业务。
义务限定核对·行为方式
-/
def check_47349151b751_36 : Rule :=
  ⟨"郑州新郑国际机场应当", .means, "利用第五航权，吸引、鼓励国外航空公司执飞郑州新郑国际机场，在平等互利的基础上允许外国航空公司承载经郑州至第三国的客货业务"⟩
theorem rule_47349151b751_36 (e : Evidence) :
    (review check_47349151b751_36 e = .matched ↔
      e.scope check_47349151b751_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_47349151b751_36.conduct = .yes ∧ e.qualification check_47349151b751_36.aspect check_47349151b751_36.conduct = .yes) ∧
    (review check_47349151b751_36 e = .wrongQualification ↔
      e.scope check_47349151b751_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_47349151b751_36.conduct = .yes ∧ e.qualification check_47349151b751_36.aspect check_47349151b751_36.conduct = .no) :=
  outcomes check_47349151b751_36 e
example : tests check_47349151b751_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十五条（节选）　新闻媒体应当通过广播、电视、报刊、杂志和其他互联网媒体，宣传中小微企业发展促进的相关法律法规、政策措施和先进典型，弘扬诚实信用和契约精神，对损害中小微企业合法权益的行为进行监督，营造良好的中小微企业发展氛围。
义务限定核对·行为方式
-/
def check_5c94361fb9ef_45 : Rule :=
  ⟨"新闻媒体应当", .means, "通过广播、电视、报刊、杂志和其他互联网媒体，宣传中小微企业发展促进的相关法律法规、政策措施和先进典型，弘扬诚实信用和契约精神，对损害中小微企业合法权益的行为进行监督，营造良好的中小微企业发展氛围"⟩
theorem rule_5c94361fb9ef_45 (e : Evidence) :
    (review check_5c94361fb9ef_45 e = .matched ↔
      e.scope check_5c94361fb9ef_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c94361fb9ef_45.conduct = .yes ∧ e.qualification check_5c94361fb9ef_45.aspect check_5c94361fb9ef_45.conduct = .yes) ∧
    (review check_5c94361fb9ef_45 e = .wrongQualification ↔
      e.scope check_5c94361fb9ef_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c94361fb9ef_45.conduct = .yes ∧ e.qualification check_5c94361fb9ef_45.aspect check_5c94361fb9ef_45.conduct = .no) :=
  outcomes check_5c94361fb9ef_45 e
example : tests check_5c94361fb9ef_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第三条（节选）　促进乡村振兴应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设。
义务限定核对·原则要求
-/
def check_5f8b6588fa94_3 : Rule :=
  ⟨"促进乡村振兴应当", .principle, "坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设"⟩
theorem rule_5f8b6588fa94_3 (e : Evidence) :
    (review check_5f8b6588fa94_3 e = .matched ↔
      e.scope check_5f8b6588fa94_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f8b6588fa94_3.conduct = .yes ∧ e.qualification check_5f8b6588fa94_3.aspect check_5f8b6588fa94_3.conduct = .yes) ∧
    (review check_5f8b6588fa94_3 e = .wrongQualification ↔
      e.scope check_5f8b6588fa94_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f8b6588fa94_3.conduct = .yes ∧ e.qualification check_5f8b6588fa94_3.aspect check_5f8b6588fa94_3.conduct = .no) :=
  outcomes check_5f8b6588fa94_3 e
example : tests check_5f8b6588fa94_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第五条（节选）　促进乡村振兴应当坚持政府主导、统筹规划、绿色发展、注重特色、分类推进、全社会共同参与。
义务限定核对·原则要求
-/
def check_5f8b6588fa94_5 : Rule :=
  ⟨"促进乡村振兴应当", .principle, "坚持政府主导、统筹规划、绿色发展、注重特色、分类推进、全社会共同参与"⟩
theorem rule_5f8b6588fa94_5 (e : Evidence) :
    (review check_5f8b6588fa94_5 e = .matched ↔
      e.scope check_5f8b6588fa94_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f8b6588fa94_5.conduct = .yes ∧ e.qualification check_5f8b6588fa94_5.aspect check_5f8b6588fa94_5.conduct = .yes) ∧
    (review check_5f8b6588fa94_5 e = .wrongQualification ↔
      e.scope check_5f8b6588fa94_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f8b6588fa94_5.conduct = .yes ∧ e.qualification check_5f8b6588fa94_5.aspect check_5f8b6588fa94_5.conduct = .no) :=
  outcomes check_5f8b6588fa94_5 e
example : tests check_5f8b6588fa94_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二条（节选）　在本省行政区域内从事产品生产、销售活动，必须遵守本条例。
义务限定核对·依据或标准
-/
def check_b58a1ca4ad30_2 : Rule :=
  ⟨"在本省行政区域内从事产品生产、销售活动，必须", .basis, "遵守本条例"⟩
theorem rule_b58a1ca4ad30_2 (e : Evidence) :
    (review check_b58a1ca4ad30_2 e = .matched ↔
      e.scope check_b58a1ca4ad30_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_b58a1ca4ad30_2.conduct = .yes ∧ e.qualification check_b58a1ca4ad30_2.aspect check_b58a1ca4ad30_2.conduct = .yes) ∧
    (review check_b58a1ca4ad30_2 e = .wrongQualification ↔
      e.scope check_b58a1ca4ad30_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_b58a1ca4ad30_2.conduct = .yes ∧ e.qualification check_b58a1ca4ad30_2.aspect check_b58a1ca4ad30_2.conduct = .no) :=
  outcomes check_b58a1ca4ad30_2 e
example : tests check_b58a1ca4ad30_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第七条（节选）　省人大常委会代表资格审查委员会组成人员的人选，必须在省人大常委会组成人员中提名。
义务限定核对·时间地点或场合
-/
def check_a3d9d05d8c08_7 : Rule :=
  ⟨"省人大常委会代表资格审查委员会组成人员的人选，必须", .occasion, "在省人大常委会组成人员中提名"⟩
theorem rule_a3d9d05d8c08_7 (e : Evidence) :
    (review check_a3d9d05d8c08_7 e = .matched ↔
      e.scope check_a3d9d05d8c08_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d9d05d8c08_7.conduct = .yes ∧ e.qualification check_a3d9d05d8c08_7.aspect check_a3d9d05d8c08_7.conduct = .yes) ∧
    (review check_a3d9d05d8c08_7 e = .wrongQualification ↔
      e.scope check_a3d9d05d8c08_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d9d05d8c08_7.conduct = .yes ∧ e.qualification check_a3d9d05d8c08_7.aspect check_a3d9d05d8c08_7.conduct = .no) :=
  outcomes check_a3d9d05d8c08_7 e
example : tests check_a3d9d05d8c08_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第八条（节选）　省人民代表大会各专门委员会组成人员的人选，必须在省人民代表大会代表中提名。
义务限定核对·时间地点或场合
-/
def check_a3d9d05d8c08_8 : Rule :=
  ⟨"省人民代表大会各专门委员会组成人员的人选，必须", .occasion, "在省人民代表大会代表中提名"⟩
theorem rule_a3d9d05d8c08_8 (e : Evidence) :
    (review check_a3d9d05d8c08_8 e = .matched ↔
      e.scope check_a3d9d05d8c08_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d9d05d8c08_8.conduct = .yes ∧ e.qualification check_a3d9d05d8c08_8.aspect check_a3d9d05d8c08_8.conduct = .yes) ∧
    (review check_a3d9d05d8c08_8 e = .wrongQualification ↔
      e.scope check_a3d9d05d8c08_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d9d05d8c08_8.conduct = .yes ∧ e.qualification check_a3d9d05d8c08_8.aspect check_a3d9d05d8c08_8.conduct = .no) :=
  outcomes check_a3d9d05d8c08_8 e
example : tests check_a3d9d05d8c08_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十一条（节选）　特定问题调查委员会组成人员的人选，必须在省人大常委会组成人员和其他省人民代表大会代表中提名。
义务限定核对·时间地点或场合
-/
def check_a3d9d05d8c08_11 : Rule :=
  ⟨"特定问题调查委员会组成人员的人选，必须", .occasion, "在省人大常委会组成人员和其他省人民代表大会代表中提名"⟩
theorem rule_a3d9d05d8c08_11 (e : Evidence) :
    (review check_a3d9d05d8c08_11 e = .matched ↔
      e.scope check_a3d9d05d8c08_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d9d05d8c08_11.conduct = .yes ∧ e.qualification check_a3d9d05d8c08_11.aspect check_a3d9d05d8c08_11.conduct = .yes) ∧
    (review check_a3d9d05d8c08_11 e = .wrongQualification ↔
      e.scope check_a3d9d05d8c08_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d9d05d8c08_11.conduct = .yes ∧ e.qualification check_a3d9d05d8c08_11.aspect check_a3d9d05d8c08_11.conduct = .no) :=
  outcomes check_a3d9d05d8c08_11 e
example : tests check_a3d9d05d8c08_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第二十三条（节选）　在工资集体协商会议召开五个工作日前，协商双方应当向对方提供协商方案以及与协商方案相关的信息和资料。
义务限定核对·接收方
-/
def check_1cd99d1303c2_23 : Rule :=
  ⟨"在工资集体协商会议召开五个工作日前，协商双方应当", .recipient, "向对方提供协商方案以及与协商方案相关的信息和资料"⟩
theorem rule_1cd99d1303c2_23 (e : Evidence) :
    (review check_1cd99d1303c2_23 e = .matched ↔
      e.scope check_1cd99d1303c2_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cd99d1303c2_23.conduct = .yes ∧ e.qualification check_1cd99d1303c2_23.aspect check_1cd99d1303c2_23.conduct = .yes) ∧
    (review check_1cd99d1303c2_23 e = .wrongQualification ↔
      e.scope check_1cd99d1303c2_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cd99d1303c2_23.conduct = .yes ∧ e.qualification check_1cd99d1303c2_23.aspect check_1cd99d1303c2_23.conduct = .no) :=
  outcomes check_1cd99d1303c2_23 e
example : tests check_1cd99d1303c2_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第二十五条（节选）　每次集体协商会议均应当由协商双方共同确定一名非协商代表担任记录员。
义务限定核对·实施方
-/
def check_1cd99d1303c2_25 : Rule :=
  ⟨"每次集体协商会议均应当", .executor, "由协商双方共同确定一名非协商代表担任记录员"⟩
theorem rule_1cd99d1303c2_25 (e : Evidence) :
    (review check_1cd99d1303c2_25 e = .matched ↔
      e.scope check_1cd99d1303c2_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cd99d1303c2_25.conduct = .yes ∧ e.qualification check_1cd99d1303c2_25.aspect check_1cd99d1303c2_25.conduct = .yes) ∧
    (review check_1cd99d1303c2_25 e = .wrongQualification ↔
      e.scope check_1cd99d1303c2_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cd99d1303c2_25.conduct = .yes ∧ e.qualification check_1cd99d1303c2_25.aspect check_1cd99d1303c2_25.conduct = .no) :=
  outcomes check_1cd99d1303c2_25 e
example : tests check_1cd99d1303c2_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三十一条（节选）　期满前两个月内，双方应当依照本条例规定的程序重新协商签订工资专项集体合同。
义务限定核对·依据或标准
-/
def check_1cd99d1303c2_31 : Rule :=
  ⟨"期满前两个月内，双方应当", .basis, "依照本条例规定的程序重新协商签订工资专项集体合同"⟩
theorem rule_1cd99d1303c2_31 (e : Evidence) :
    (review check_1cd99d1303c2_31 e = .matched ↔
      e.scope check_1cd99d1303c2_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cd99d1303c2_31.conduct = .yes ∧ e.qualification check_1cd99d1303c2_31.aspect check_1cd99d1303c2_31.conduct = .yes) ∧
    (review check_1cd99d1303c2_31 e = .wrongQualification ↔
      e.scope check_1cd99d1303c2_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_1cd99d1303c2_31.conduct = .yes ∧ e.qualification check_1cd99d1303c2_31.aspect check_1cd99d1303c2_31.conduct = .no) :=
  outcomes check_1cd99d1303c2_31 e
example : tests check_1cd99d1303c2_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十六条（节选）　发展规划实施情况应当作为衡量各地区、各部门依法履职情况的重要参考。
义务限定核对·用途限定
-/
def check_d8803f276de1_36 : Rule :=
  ⟨"发展规划实施情况应当", .purpose, "作为衡量各地区、各部门依法履职情况的重要参考"⟩
theorem rule_d8803f276de1_36 (e : Evidence) :
    (review check_d8803f276de1_36 e = .matched ↔
      e.scope check_d8803f276de1_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8803f276de1_36.conduct = .yes ∧ e.qualification check_d8803f276de1_36.aspect check_d8803f276de1_36.conduct = .yes) ∧
    (review check_d8803f276de1_36 e = .wrongQualification ↔
      e.scope check_d8803f276de1_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8803f276de1_36.conduct = .yes ∧ e.qualification check_d8803f276de1_36.aspect check_d8803f276de1_36.conduct = .no) :=
  outcomes check_d8803f276de1_36 e
example : tests check_d8803f276de1_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十九条（节选）　信教公民的集体宗教活动，一般应当在依法登记的宗教活动场所内举行。
义务限定核对·时间地点或场合
-/
def check_8ac7202f8442_39 : Rule :=
  ⟨"信教公民的集体宗教活动，一般应当", .occasion, "在依法登记的宗教活动场所内举行"⟩
theorem rule_8ac7202f8442_39 (e : Evidence) :
    (review check_8ac7202f8442_39 e = .matched ↔
      e.scope check_8ac7202f8442_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_8ac7202f8442_39.conduct = .yes ∧ e.qualification check_8ac7202f8442_39.aspect check_8ac7202f8442_39.conduct = .yes) ∧
    (review check_8ac7202f8442_39 e = .wrongQualification ↔
      e.scope check_8ac7202f8442_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_8ac7202f8442_39.conduct = .yes ∧ e.qualification check_8ac7202f8442_39.aspect check_8ac7202f8442_39.conduct = .no) :=
  outcomes check_8ac7202f8442_39 e
example : tests check_8ac7202f8442_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十六条（节选）　专题询问应当坚持问题导向，增强针对性、实效性，积极回应社会关切。
义务限定核对·原则要求
-/
def check_139da42093eb_56 : Rule :=
  ⟨"专题询问应当", .principle, "坚持问题导向，增强针对性、实效性，积极回应社会关切"⟩
theorem rule_139da42093eb_56 (e : Evidence) :
    (review check_139da42093eb_56 e = .matched ↔
      e.scope check_139da42093eb_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_139da42093eb_56.conduct = .yes ∧ e.qualification check_139da42093eb_56.aspect check_139da42093eb_56.conduct = .yes) ∧
    (review check_139da42093eb_56 e = .wrongQualification ↔
      e.scope check_139da42093eb_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_139da42093eb_56.conduct = .yes ∧ e.qualification check_139da42093eb_56.aspect check_139da42093eb_56.conduct = .no) :=
  outcomes check_139da42093eb_56 e
example : tests check_139da42093eb_56 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十三条（节选）　县级以上人民政府和社会应当采取康复措施，帮助残疾人恢复或者补偿功能，增强其参与社会生活的能力。
义务限定核对·行为方式
-/
def check_69a281abd2c7_13 : Rule :=
  ⟨"县级以上人民政府和社会应当", .means, "采取康复措施，帮助残疾人恢复或者补偿功能，增强其参与社会生活的能力"⟩
theorem rule_69a281abd2c7_13 (e : Evidence) :
    (review check_69a281abd2c7_13 e = .matched ↔
      e.scope check_69a281abd2c7_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_69a281abd2c7_13.conduct = .yes ∧ e.qualification check_69a281abd2c7_13.aspect check_69a281abd2c7_13.conduct = .yes) ∧
    (review check_69a281abd2c7_13 e = .wrongQualification ↔
      e.scope check_69a281abd2c7_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_69a281abd2c7_13.conduct = .yes ∧ e.qualification check_69a281abd2c7_13.aspect check_69a281abd2c7_13.conduct = .no) :=
  outcomes check_69a281abd2c7_13 e
example : tests check_69a281abd2c7_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十六条（节选）　调入方应对调入种子除纯度之外的质量指标进行复检，有异议的应当在调入种子到达后第二日起两个发芽周期内提出。
义务限定核对·时间地点或场合
-/
def check_58f859f8a158_16 : Rule :=
  ⟨"调入方应对调入种子除纯度之外的质量指标进行复检，有异议的应当", .occasion, "在调入种子到达后第二日起两个发芽周期内提出"⟩
theorem rule_58f859f8a158_16 (e : Evidence) :
    (review check_58f859f8a158_16 e = .matched ↔
      e.scope check_58f859f8a158_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_58f859f8a158_16.conduct = .yes ∧ e.qualification check_58f859f8a158_16.aspect check_58f859f8a158_16.conduct = .yes) ∧
    (review check_58f859f8a158_16 e = .wrongQualification ↔
      e.scope check_58f859f8a158_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_58f859f8a158_16.conduct = .yes ∧ e.qualification check_58f859f8a158_16.aspect check_58f859f8a158_16.conduct = .no) :=
  outcomes check_58f859f8a158_16 e
example : tests check_58f859f8a158_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第十六条（节选）　县级以上人民政府及其有关部门对自主创业者应当依法放宽市场准入限制，简化企业注册程序，提供方便高效服务。
义务限定核对·依据或标准
-/
def check_c4e74e50d9c5_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门对自主创业者应当", .basis, "依法放宽市场准入限制，简化企业注册程序，提供方便高效服务"⟩
theorem rule_c4e74e50d9c5_16 (e : Evidence) :
    (review check_c4e74e50d9c5_16 e = .matched ↔
      e.scope check_c4e74e50d9c5_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4e74e50d9c5_16.conduct = .yes ∧ e.qualification check_c4e74e50d9c5_16.aspect check_c4e74e50d9c5_16.conduct = .yes) ∧
    (review check_c4e74e50d9c5_16 e = .wrongQualification ↔
      e.scope check_c4e74e50d9c5_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4e74e50d9c5_16.conduct = .yes ∧ e.qualification check_c4e74e50d9c5_16.aspect check_c4e74e50d9c5_16.conduct = .no) :=
  outcomes check_c4e74e50d9c5_16 e
example : tests check_c4e74e50d9c5_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十九条（节选）　工会组织合并、分立、撤销、解散，其经费和财产应当在上一级工会主持下进行清理和审计。
义务限定核对·时间地点或场合
-/
def check_7ed7c9915be5_39 : Rule :=
  ⟨"工会组织合并、分立、撤销、解散，其经费和财产应当", .occasion, "在上一级工会主持下进行清理和审计"⟩
theorem rule_7ed7c9915be5_39 (e : Evidence) :
    (review check_7ed7c9915be5_39 e = .matched ↔
      e.scope check_7ed7c9915be5_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ed7c9915be5_39.conduct = .yes ∧ e.qualification check_7ed7c9915be5_39.aspect check_7ed7c9915be5_39.conduct = .yes) ∧
    (review check_7ed7c9915be5_39 e = .wrongQualification ↔
      e.scope check_7ed7c9915be5_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ed7c9915be5_39.conduct = .yes ∧ e.qualification check_7ed7c9915be5_39.aspect check_7ed7c9915be5_39.conduct = .no) :=
  outcomes check_7ed7c9915be5_39 e
example : tests check_7ed7c9915be5_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十八条（节选）　广播电台、电视台、有线广播电视站应当按照批准的办台宗旨和节目设置范围开办节目。
义务限定核对·依据或标准
-/
def check_ea0cb3dc4372_28 : Rule :=
  ⟨"广播电台、电视台、有线广播电视站应当", .basis, "按照批准的办台宗旨和节目设置范围开办节目"⟩
theorem rule_ea0cb3dc4372_28 (e : Evidence) :
    (review check_ea0cb3dc4372_28 e = .matched ↔
      e.scope check_ea0cb3dc4372_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea0cb3dc4372_28.conduct = .yes ∧ e.qualification check_ea0cb3dc4372_28.aspect check_ea0cb3dc4372_28.conduct = .yes) ∧
    (review check_ea0cb3dc4372_28 e = .wrongQualification ↔
      e.scope check_ea0cb3dc4372_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea0cb3dc4372_28.conduct = .yes ∧ e.qualification check_ea0cb3dc4372_28.aspect check_ea0cb3dc4372_28.conduct = .no) :=
  outcomes check_ea0cb3dc4372_28 e
example : tests check_ea0cb3dc4372_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第四十条（节选）　教育电视台应当按照国务院广播电视行政部门和国务院教育行政部门联合颁发的有关规定播放教学节目。
义务限定核对·依据或标准
-/
def check_ea0cb3dc4372_40 : Rule :=
  ⟨"教育电视台应当", .basis, "按照国务院广播电视行政部门和国务院教育行政部门联合颁发的有关规定播放教学节目"⟩
theorem rule_ea0cb3dc4372_40 (e : Evidence) :
    (review check_ea0cb3dc4372_40 e = .matched ↔
      e.scope check_ea0cb3dc4372_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea0cb3dc4372_40.conduct = .yes ∧ e.qualification check_ea0cb3dc4372_40.aspect check_ea0cb3dc4372_40.conduct = .yes) ∧
    (review check_ea0cb3dc4372_40 e = .wrongQualification ↔
      e.scope check_ea0cb3dc4372_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_ea0cb3dc4372_40.conduct = .yes ∧ e.qualification check_ea0cb3dc4372_40.aspect check_ea0cb3dc4372_40.conduct = .no) :=
  outcomes check_ea0cb3dc4372_40 e
example : tests check_ea0cb3dc4372_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十四条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照国家和本省有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
义务限定核对·依据或标准
-/
def check_fdb00678f43a_24 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "参照国家和本省有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作"⟩
theorem rule_fdb00678f43a_24 (e : Evidence) :
    (review check_fdb00678f43a_24 e = .matched ↔
      e.scope check_fdb00678f43a_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_fdb00678f43a_24.conduct = .yes ∧ e.qualification check_fdb00678f43a_24.aspect check_fdb00678f43a_24.conduct = .yes) ∧
    (review check_fdb00678f43a_24 e = .wrongQualification ↔
      e.scope check_fdb00678f43a_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_fdb00678f43a_24.conduct = .yes ∧ e.qualification check_fdb00678f43a_24.aspect check_fdb00678f43a_24.conduct = .no) :=
  outcomes check_fdb00678f43a_24 e
example : tests check_fdb00678f43a_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十三条（节选）　高等院校、社会科学研究机构、公务员培训机构和国有企业等应当按照社会科学普及规划，组建专职或者兼职的社会科学普及队伍。
义务限定核对·依据或标准
-/
def check_6dc7fcfb8e83_33 : Rule :=
  ⟨"高等院校、社会科学研究机构、公务员培训机构和国有企业等应当", .basis, "按照社会科学普及规划，组建专职或者兼职的社会科学普及队伍"⟩
theorem rule_6dc7fcfb8e83_33 (e : Evidence) :
    (review check_6dc7fcfb8e83_33 e = .matched ↔
      e.scope check_6dc7fcfb8e83_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_6dc7fcfb8e83_33.conduct = .yes ∧ e.qualification check_6dc7fcfb8e83_33.aspect check_6dc7fcfb8e83_33.conduct = .yes) ∧
    (review check_6dc7fcfb8e83_33 e = .wrongQualification ↔
      e.scope check_6dc7fcfb8e83_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_6dc7fcfb8e83_33.conduct = .yes ∧ e.qualification check_6dc7fcfb8e83_33.aspect check_6dc7fcfb8e83_33.conduct = .no) :=
  outcomes check_6dc7fcfb8e83_33 e
example : tests check_6dc7fcfb8e83_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第四条（节选）　科普工作应当坚持群众性、社会性和经常性，结合实际，因地制宜，采取多种形式。
义务限定核对·原则要求
-/
def check_0f80bf35f19a_4 : Rule :=
  ⟨"科普工作应当", .principle, "坚持群众性、社会性和经常性，结合实际，因地制宜，采取多种形式"⟩
theorem rule_0f80bf35f19a_4 (e : Evidence) :
    (review check_0f80bf35f19a_4 e = .matched ↔
      e.scope check_0f80bf35f19a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_0f80bf35f19a_4.conduct = .yes ∧ e.qualification check_0f80bf35f19a_4.aspect check_0f80bf35f19a_4.conduct = .yes) ∧
    (review check_0f80bf35f19a_4 e = .wrongQualification ↔
      e.scope check_0f80bf35f19a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_0f80bf35f19a_4.conduct = .yes ∧ e.qualification check_0f80bf35f19a_4.aspect check_0f80bf35f19a_4.conduct = .no) :=
  outcomes check_0f80bf35f19a_4 e
example : tests check_0f80bf35f19a_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第五条（节选）　河南省科学院应当坚持体制机制创新，重塑科技研发体系、成果转化体系和支撑服务体系，发展成为贯通产学研用的科研实体，具有国际视野的开放创新平台，集聚一流创新团队的人才中心。
义务限定核对·原则要求
-/
def check_beedab703199_5 : Rule :=
  ⟨"河南省科学院应当", .principle, "坚持体制机制创新，重塑科技研发体系、成果转化体系和支撑服务体系，发展成为贯通产学研用的科研实体，具有国际视野的开放创新平台，集聚一流创新团队的人才中心"⟩
theorem rule_beedab703199_5 (e : Evidence) :
    (review check_beedab703199_5 e = .matched ↔
      e.scope check_beedab703199_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_5.conduct = .yes ∧ e.qualification check_beedab703199_5.aspect check_beedab703199_5.conduct = .yes) ∧
    (review check_beedab703199_5 e = .wrongQualification ↔
      e.scope check_beedab703199_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_5.conduct = .yes ∧ e.qualification check_beedab703199_5.aspect check_beedab703199_5.conduct = .no) :=
  outcomes check_beedab703199_5 e
example : tests check_beedab703199_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第三十条（节选）　河南省科学院应当利用财政资金，引导创业投资基金、政府投资基金、信贷资金以及各类社会资金投入，接受社会各界捐赠，推动发展资金来源多元化。
义务限定核对·行为方式
-/
def check_beedab703199_30 : Rule :=
  ⟨"河南省科学院应当", .means, "利用财政资金，引导创业投资基金、政府投资基金、信贷资金以及各类社会资金投入，接受社会各界捐赠，推动发展资金来源多元化"⟩
theorem rule_beedab703199_30 (e : Evidence) :
    (review check_beedab703199_30 e = .matched ↔
      e.scope check_beedab703199_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_30.conduct = .yes ∧ e.qualification check_beedab703199_30.aspect check_beedab703199_30.conduct = .yes) ∧
    (review check_beedab703199_30 e = .wrongQualification ↔
      e.scope check_beedab703199_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_30.conduct = .yes ∧ e.qualification check_beedab703199_30.aspect check_beedab703199_30.conduct = .no) :=
  outcomes check_beedab703199_30 e
example : tests check_beedab703199_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第三十一条（节选）　河南省科学院应当根据科研活动规律创新项目管理方式，按照不同的项目类型,实行揭榜挂帅制、赛马制，项目考核里程碑制，科研项目经费包干制等项目管理方式。
义务限定核对·依据或标准
-/
def check_beedab703199_31 : Rule :=
  ⟨"河南省科学院应当", .basis, "根据科研活动规律创新项目管理方式，按照不同的项目类型,实行揭榜挂帅制、赛马制，项目考核里程碑制，科研项目经费包干制等项目管理方式"⟩
theorem rule_beedab703199_31 (e : Evidence) :
    (review check_beedab703199_31 e = .matched ↔
      e.scope check_beedab703199_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_31.conduct = .yes ∧ e.qualification check_beedab703199_31.aspect check_beedab703199_31.conduct = .yes) ∧
    (review check_beedab703199_31 e = .wrongQualification ↔
      e.scope check_beedab703199_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_31.conduct = .yes ∧ e.qualification check_beedab703199_31.aspect check_beedab703199_31.conduct = .no) :=
  outcomes check_beedab703199_31 e
example : tests check_beedab703199_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第三十三条（节选）　河南省科学院应当坚持和加强党的领导，建立健全党的组织及其工作体系，在章程中明确党组织的职责，确保体制机制创新和科技工作始终坚持正确的政治方向。
义务限定核对·原则要求
-/
def check_beedab703199_33 : Rule :=
  ⟨"河南省科学院应当", .principle, "坚持和加强党的领导，建立健全党的组织及其工作体系，在章程中明确党组织的职责，确保体制机制创新和科技工作始终坚持正确的政治方向"⟩
theorem rule_beedab703199_33 (e : Evidence) :
    (review check_beedab703199_33 e = .matched ↔
      e.scope check_beedab703199_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_33.conduct = .yes ∧ e.qualification check_beedab703199_33.aspect check_beedab703199_33.conduct = .yes) ∧
    (review check_beedab703199_33 e = .wrongQualification ↔
      e.scope check_beedab703199_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_beedab703199_33.conduct = .yes ∧ e.qualification check_beedab703199_33.aspect check_beedab703199_33.conduct = .no) :=
  outcomes check_beedab703199_33 e
example : tests check_beedab703199_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第三条（节选）　保障粮食安全应当践行大农业观、大食物观，全方位、多途径开发食物资源，构建多元化食物供给体系，持续满足人民群众和社会生产的需求。
义务限定核对·原则要求
-/
def check_0ff8642d12ef_3 : Rule :=
  ⟨"保障粮食安全应当", .principle, "践行大农业观、大食物观，全方位、多途径开发食物资源，构建多元化食物供给体系，持续满足人民群众和社会生产的需求"⟩
theorem rule_0ff8642d12ef_3 (e : Evidence) :
    (review check_0ff8642d12ef_3 e = .matched ↔
      e.scope check_0ff8642d12ef_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ff8642d12ef_3.conduct = .yes ∧ e.qualification check_0ff8642d12ef_3.aspect check_0ff8642d12ef_3.conduct = .yes) ∧
    (review check_0ff8642d12ef_3 e = .wrongQualification ↔
      e.scope check_0ff8642d12ef_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ff8642d12ef_3.conduct = .yes ∧ e.qualification check_0ff8642d12ef_3.aspect check_0ff8642d12ef_3.conduct = .no) :=
  outcomes check_0ff8642d12ef_3 e
example : tests check_0ff8642d12ef_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第三条（节选）　露天矿山综合治理和生态修复应当坚持科学规划、源头控制，分类管理、系统修复，依法监管、绿色发展和谁开发谁保护、谁破坏谁治理的原则，实现生态、经济、社会效益相统一。
义务限定核对·原则要求
-/
def check_b8bf1e4c36dc_3 : Rule :=
  ⟨"露天矿山综合治理和生态修复应当", .principle, "坚持科学规划、源头控制，分类管理、系统修复，依法监管、绿色发展和谁开发谁保护、谁破坏谁治理的原则，实现生态、经济、社会效益相统一"⟩
theorem rule_b8bf1e4c36dc_3 (e : Evidence) :
    (review check_b8bf1e4c36dc_3 e = .matched ↔
      e.scope check_b8bf1e4c36dc_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8bf1e4c36dc_3.conduct = .yes ∧ e.qualification check_b8bf1e4c36dc_3.aspect check_b8bf1e4c36dc_3.conduct = .yes) ∧
    (review check_b8bf1e4c36dc_3 e = .wrongQualification ↔
      e.scope check_b8bf1e4c36dc_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8bf1e4c36dc_3.conduct = .yes ∧ e.qualification check_b8bf1e4c36dc_3.aspect check_b8bf1e4c36dc_3.conduct = .no) :=
  outcomes check_b8bf1e4c36dc_3 e
example : tests check_b8bf1e4c36dc_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十二条（节选）　小作坊应当在生产经营场所显著位置悬挂或者张贴登记证、营业执照、从业人员有效健康证明。
义务限定核对·时间地点或场合
-/
def check_a3d89c95c867_22 : Rule :=
  ⟨"小作坊应当", .occasion, "在生产经营场所显著位置悬挂或者张贴登记证、营业执照、从业人员有效健康证明"⟩
theorem rule_a3d89c95c867_22 (e : Evidence) :
    (review check_a3d89c95c867_22 e = .matched ↔
      e.scope check_a3d89c95c867_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d89c95c867_22.conduct = .yes ∧ e.qualification check_a3d89c95c867_22.aspect check_a3d89c95c867_22.conduct = .yes) ∧
    (review check_a3d89c95c867_22 e = .wrongQualification ↔
      e.scope check_a3d89c95c867_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d89c95c867_22.conduct = .yes ∧ e.qualification check_a3d89c95c867_22.aspect check_a3d89c95c867_22.conduct = .no) :=
  outcomes check_a3d89c95c867_22 e
example : tests check_a3d89c95c867_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十九条（节选）　小经营店应当在生产经营场所显著位置悬挂或者张贴登记证、营业执照、接触直接入口食品从业人员有效健康证明。
义务限定核对·时间地点或场合
-/
def check_a3d89c95c867_29 : Rule :=
  ⟨"小经营店应当", .occasion, "在生产经营场所显著位置悬挂或者张贴登记证、营业执照、接触直接入口食品从业人员有效健康证明"⟩
theorem rule_a3d89c95c867_29 (e : Evidence) :
    (review check_a3d89c95c867_29 e = .matched ↔
      e.scope check_a3d89c95c867_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d89c95c867_29.conduct = .yes ∧ e.qualification check_a3d89c95c867_29.aspect check_a3d89c95c867_29.conduct = .yes) ∧
    (review check_a3d89c95c867_29 e = .wrongQualification ↔
      e.scope check_a3d89c95c867_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3d89c95c867_29.conduct = .yes ∧ e.qualification check_a3d89c95c867_29.aspect check_a3d89c95c867_29.conduct = .no) :=
  outcomes check_a3d89c95c867_29 e
example : tests check_a3d89c95c867_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
