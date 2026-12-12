import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第六条（节选）　市、县（市、区）人民政府以及有关部门应当开展全民健身宣传与教育，普及健身知识，倡导健康理念。
并列三项任务
-/
def check_c7284fbcbe79_6 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "开展全民健身宣传与教育", "普及健身知识", ["倡导健康理念"]⟩
theorem rule_c7284fbcbe79_6 (x : Record) :
    review check_c7284fbcbe79_6 x = .missing ↔ gap check_c7284fbcbe79_6 x :=
  missing_iff check_c7284fbcbe79_6 x
example : tests check_c7284fbcbe79_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十二条（节选）　市、县（市、区）人民政府应当促进全民健身与全民健康深度融合，鼓励开展体医结合的健康服务与疾病管理，发挥全民健身在健康促进、疾病预防和康复等方面的作用。
并列三项任务
-/
def check_c7284fbcbe79_12 : Rule := ⟨"市、县（市、区）人民政府", "促进全民健身与全民健康深度融合", "鼓励开展体医结合的健康服务与疾病管理", ["发挥全民健身在健康促进、疾病预防和康复等方面的作用"]⟩
theorem rule_c7284fbcbe79_12 (x : Record) :
    review check_c7284fbcbe79_12 x = .missing ↔ gap check_c7284fbcbe79_12 x :=
  missing_iff check_c7284fbcbe79_12 x
example : tests check_c7284fbcbe79_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强智慧体育建设，运用互联网等现代信息技术提供健身指导、赛事活动等综合服务，提高全民健身公共服务的智能化、信息化、数字化水平。
并列三项任务
-/
def check_c7284fbcbe79_13 : Rule := ⟨"市、县（市、区）人民政府", "加强智慧体育建设", "运用互联网等现代信息技术提供健身指导、赛事活动等综合服务", ["提高全民健身公共服务的智能化、信息化、数字化水平"]⟩
theorem rule_c7284fbcbe79_13 (x : Record) :
    review check_c7284fbcbe79_13 x = .missing ↔ gap check_c7284fbcbe79_13 x :=
  missing_iff check_c7284fbcbe79_13 x
example : tests check_c7284fbcbe79_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强对农村体育工作的领导，发挥村民委员会和基层体育组织的作用，开展适合农村、具有地方特色的体育活动。
并列三项任务
-/
def check_c7284fbcbe79_16 : Rule := ⟨"市、县（市、区）人民政府", "加强对农村体育工作的领导", "发挥村民委员会和基层体育组织的作用", ["开展适合农村、具有地方特色的体育活动"]⟩
theorem rule_c7284fbcbe79_16 (x : Record) :
    review check_c7284fbcbe79_16 x = .missing ↔ gap check_c7284fbcbe79_16 x :=
  missing_iff check_c7284fbcbe79_16 x
example : tests check_c7284fbcbe79_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立由教育、体育等部门组成的青少年和学校体育工作协作机制，促进体教融合。
并列两项任务
-/
def check_c7284fbcbe79_24 : Rule := ⟨"市、县（市、区）人民政府", "建立由教育、体育等部门组成的青少年和学校体育工作协作机制", "促进体教融合", []⟩
theorem rule_c7284fbcbe79_24 (x : Record) :
    review check_c7284fbcbe79_24 x = .missing ↔ gap check_c7284fbcbe79_24 x :=
  missing_iff check_c7284fbcbe79_24 x
example : tests check_c7284fbcbe79_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十五条（节选）　市、县（市、区）人民政府教育、体育行政部门应当推动青少年和学校体育活动的开展和普及，组织、引导青少年参加体育活动。
并列两项任务
-/
def check_c7284fbcbe79_25 : Rule := ⟨"市、县（市、区）人民政府教育、体育行政部门", "推动青少年和学校体育活动的开展和普及", "组织、引导青少年参加体育活动", []⟩
theorem rule_c7284fbcbe79_25 (x : Record) :
    review check_c7284fbcbe79_25 x = .missing ↔ gap check_c7284fbcbe79_25 x :=
  missing_iff check_c7284fbcbe79_25 x
example : tests check_c7284fbcbe79_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十一条（节选）　市、县（市、区）人民政府教育行政部门应当加强体育运动学校学生的文化教育，推动体育运动学校与中小学校共建、联办。
并列两项任务
-/
def check_c7284fbcbe79_31 : Rule := ⟨"市、县（市、区）人民政府教育行政部门", "加强体育运动学校学生的文化教育", "推动体育运动学校与中小学校共建、联办", []⟩
theorem rule_c7284fbcbe79_31 (x : Record) :
    review check_c7284fbcbe79_31 x = .missing ↔ gap check_c7284fbcbe79_31 x :=
  missing_iff check_c7284fbcbe79_31 x
example : tests check_c7284fbcbe79_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十条（节选）　市、县（市、区）人民政府应当鼓励运动员、各类体育组织等开展对外体育交往，参与国际、国内体育比赛。
并列两项任务
-/
def check_c7284fbcbe79_40 : Rule := ⟨"市、县（市、区）人民政府", "鼓励运动员、各类体育组织等开展对外体育交往", "参与国际、国内体育比赛", []⟩
theorem rule_c7284fbcbe79_40 (x : Record) :
    review check_c7284fbcbe79_40 x = .missing ↔ gap check_c7284fbcbe79_40 x :=
  missing_iff check_c7284fbcbe79_40 x
example : tests check_c7284fbcbe79_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立政府相关部门合作的体育产业发展工作机制，统筹协调体育产业与文化、康养、信息技术等相关产业融合发展，促进体育旅游、体育传媒、体育会展、体育广告、体育影视等业态发展。
并列三项任务
-/
def check_c7284fbcbe79_44 : Rule := ⟨"市、县（市、区）人民政府", "建立政府相关部门合作的体育产业发展工作机制", "统筹协调体育产业与文化、康养、信息技术等相关产业融合发展", ["促进体育旅游、体育传媒、体育会展、体育广告、体育影视等业态发展"]⟩
theorem rule_c7284fbcbe79_44 (x : Record) :
    review check_c7284fbcbe79_44 x = .missing ↔ gap check_c7284fbcbe79_44 x :=
  missing_iff check_c7284fbcbe79_44 x
example : tests check_c7284fbcbe79_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十七条（节选）　市、县（市、区）人民政府相关部门应当支持体育用品生产企业引进资金、技术和管理经验，支持体育用品生产企业研发、创新，引导体育用品制造业发展。
并列三项任务
-/
def check_c7284fbcbe79_47 : Rule := ⟨"市、县（市、区）人民政府相关部门", "支持体育用品生产企业引进资金、技术和管理经验", "支持体育用品生产企业研发、创新", ["引导体育用品制造业发展"]⟩
theorem rule_c7284fbcbe79_47 (x : Record) :
    review check_c7284fbcbe79_47 x = .missing ↔ gap check_c7284fbcbe79_47 x :=
  missing_iff check_c7284fbcbe79_47 x
example : tests check_c7284fbcbe79_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十三条（节选）　市、县（市、区）人民政府有关部门应当定期组织专利中介服务机构向金融机构推荐有市场前景的专利技术项目，引导金融机构对专利技术项目给予信贷支持。
并列两项任务
-/
def check_1a7ec86dc159_13 : Rule := ⟨"市、县（市、区）人民政府有关部门", "定期组织专利中介服务机构向金融机构推荐有市场前景的专利技术项目", "引导金融机构对专利技术项目给予信贷支持", []⟩
theorem rule_1a7ec86dc159_13 (x : Record) :
    review check_1a7ec86dc159_13 x = .missing ↔ gap check_1a7ec86dc159_13 x :=
  missing_iff check_1a7ec86dc159_13 x
example : tests check_1a7ec86dc159_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对文化产业发展工作的领导，建立促进文化产业发展协调制度,协调解决本行政区域内促进文化产业发展中的重大问题。
并列两项任务
-/
def check_d51a232df57c_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对文化产业发展工作的领导", "建立促进文化产业发展协调制度,协调解决本行政区域内促进文化产业发展中的重大问题", []⟩
theorem rule_d51a232df57c_5 (x : Record) :
    review check_d51a232df57c_5 x = .missing ↔ gap check_d51a232df57c_5 x :=
  missing_iff check_d51a232df57c_5 x
example : tests check_d51a232df57c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十四条（节选）　市、县（市、区）人民政府应当编制地方特色文化产业目录，整合地方特色文化资源，推动地方特色文化产业群建设。
并列三项任务
-/
def check_d51a232df57c_14 : Rule := ⟨"市、县（市、区）人民政府", "编制地方特色文化产业目录", "整合地方特色文化资源", ["推动地方特色文化产业群建设"]⟩
theorem rule_d51a232df57c_14 (x : Record) :
    review check_d51a232df57c_14 x = .missing ↔ gap check_d51a232df57c_14 x :=
  missing_iff check_d51a232df57c_14 x
example : tests check_d51a232df57c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十六条（节选）　文化行政部门、文化行业协会和文化企业应当加强对文化产业从业人员的培训，提高从业人员素质。
并列两项任务
-/
def check_d51a232df57c_26 : Rule := ⟨"文化行政部门、文化行业协会和文化企业", "加强对文化产业从业人员的培训", "提高从业人员素质", []⟩
theorem rule_d51a232df57c_26 (x : Record) :
    review check_d51a232df57c_26 x = .missing ↔ gap check_d51a232df57c_26 x :=
  missing_iff check_d51a232df57c_26 x
example : tests check_d51a232df57c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强对文化产业知识产权的宣传，提供知识产权公共服务，完善知识产权行政执法与司法保护机制。
并列三项任务
-/
def check_d51a232df57c_31 : Rule := ⟨"市、县（市、区）人民政府", "加强对文化产业知识产权的宣传", "提供知识产权公共服务", ["完善知识产权行政执法与司法保护机制"]⟩
theorem rule_d51a232df57c_31 (x : Record) :
    review check_d51a232df57c_31 x = .missing ↔ gap check_d51a232df57c_31 x :=
  missing_iff check_d51a232df57c_31 x
example : tests check_d51a232df57c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当重点支持优势文化企业，发展一批拥有自主知识产权和文化创新能力、核心竞争力强的大型文化产业集团。
并列两项任务
-/
def check_d51a232df57c_34 : Rule := ⟨"市、县（市、区）人民政府", "重点支持优势文化企业", "发展一批拥有自主知识产权和文化创新能力、核心竞争力强的大型文化产业集团", []⟩
theorem rule_d51a232df57c_34 (x : Record) :
    review check_d51a232df57c_34 x = .missing ↔ gap check_d51a232df57c_34 x :=
  missing_iff check_d51a232df57c_34 x
example : tests check_d51a232df57c_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强对文化市场的监督管理，查处违法行为，维护文化市场秩序。
并列三项任务
-/
def check_d51a232df57c_39 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强对文化市场的监督管理", "查处违法行为", ["维护文化市场秩序"]⟩
theorem rule_d51a232df57c_39 (x : Record) :
    review check_d51a232df57c_39 x = .missing ↔ gap check_d51a232df57c_39 x :=
  missing_iff check_d51a232df57c_39 x
example : tests check_d51a232df57c_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十条（节选）　市、县（市、区）人民政府应当加强文化设施建设，引导非公有制资本投资文化设施建设，支持文化企业新建、改建、扩建文化设施。
并列三项任务
-/
def check_d51a232df57c_40 : Rule := ⟨"市、县（市、区）人民政府", "加强文化设施建设", "引导非公有制资本投资文化设施建设", ["支持文化企业新建、改建、扩建文化设施"]⟩
theorem rule_d51a232df57c_40 (x : Record) :
    review check_d51a232df57c_40 x = .missing ↔ gap check_d51a232df57c_40 x :=
  missing_iff check_d51a232df57c_40 x
example : tests check_d51a232df57c_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当支持文化行业协会拓展对外文化交流合作渠道，培育外向型骨干文化企业和对外文化中介机构，开展对外文化贸易。
并列三项任务
-/
def check_d51a232df57c_43 : Rule := ⟨"市、县（市、区）人民政府", "支持文化行业协会拓展对外文化交流合作渠道", "培育外向型骨干文化企业和对外文化中介机构", ["开展对外文化贸易"]⟩
theorem rule_d51a232df57c_43 (x : Record) :
    review check_d51a232df57c_43 x = .missing ↔ gap check_d51a232df57c_43 x :=
  missing_iff check_d51a232df57c_43 x
example : tests check_d51a232df57c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强科技服务业人才的培养和引进，建立科技服务人才交流与合作平台，支持拓展业务范围。
并列三项任务
-/
def check_c37173d4ef99_9 : Rule := ⟨"市、县（市、区）人民政府", "加强科技服务业人才的培养和引进", "建立科技服务人才交流与合作平台", ["支持拓展业务范围"]⟩
theorem rule_c37173d4ef99_9 (x : Record) :
    review check_c37173d4ef99_9 x = .missing ↔ gap check_c37173d4ef99_9 x :=
  missing_iff check_c37173d4ef99_9 x
example : tests check_c37173d4ef99_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十一条（节选）　科技服务业行业协会应当建立行业自律制度，加强统计工作，扩大服务范围和影响，提高服务质量和水平。
并列四项任务
-/
def check_c37173d4ef99_11 : Rule := ⟨"科技服务业行业协会", "建立行业自律制度", "加强统计工作", ["扩大服务范围和影响", "提高服务质量和水平"]⟩
theorem rule_c37173d4ef99_11 (x : Record) :
    review check_c37173d4ef99_11 x = .missing ↔ gap check_c37173d4ef99_11 x :=
  missing_iff check_c37173d4ef99_11 x
example : tests check_c37173d4ef99_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第六条（节选）　养犬相关行业协会、动物保护组织等社会团体应当制定行业规范，开展养犬宣传教育、培训服务，协助相关部门做好养犬管理工作。
并列三项任务
-/
def check_8d9d6755b5dc_6 : Rule := ⟨"养犬相关行业协会、动物保护组织等社会团体", "制定行业规范", "开展养犬宣传教育、培训服务", ["协助相关部门做好养犬管理工作"]⟩
theorem rule_8d9d6755b5dc_6 (x : Record) :
    review check_8d9d6755b5dc_6 x = .missing ↔ gap check_8d9d6755b5dc_6 x :=
  missing_iff check_8d9d6755b5dc_6 x
example : tests check_8d9d6755b5dc_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十条（节选）　市、县（市、区）人民政府应当建立部门协调联动、社会共同参与的养犬综合管理工作机制，协调解决养犬管理工作中的重大问题。
并列两项任务
-/
def check_8d9d6755b5dc_40 : Rule := ⟨"市、县（市、区）人民政府", "建立部门协调联动、社会共同参与的养犬综合管理工作机制", "协调解决养犬管理工作中的重大问题", []⟩
theorem rule_8d9d6755b5dc_40 (x : Record) :
    review check_8d9d6755b5dc_40 x = .missing ↔ gap check_8d9d6755b5dc_40 x :=
  missing_iff check_8d9d6755b5dc_40 x
example : tests check_8d9d6755b5dc_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十三条（节选）　市、县（市、区）人民政府应当鼓励和扶持发展资源节约型农业，推广采用提高农业资源利用效率的技术和方法，促进农业资源的综合利用。
并列三项任务
-/
def check_6b77e4da44fc_13 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和扶持发展资源节约型农业", "推广采用提高农业资源利用效率的技术和方法", ["促进农业资源的综合利用"]⟩
theorem rule_6b77e4da44fc_13 (x : Record) :
    review check_6b77e4da44fc_13 x = .missing ↔ gap check_6b77e4da44fc_13 x :=
  missing_iff check_6b77e4da44fc_13 x
example : tests check_6b77e4da44fc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第六条（节选）　乡（镇）人民政府应当建立农村自建房协管员制度，做好日常巡查工作。
并列两项任务
-/
def check_76cfd516c917_6 : Rule := ⟨"乡（镇）人民政府", "建立农村自建房协管员制度", "做好日常巡查工作", []⟩
theorem rule_76cfd516c917_6 (x : Record) :
    review check_76cfd516c917_6 x = .missing ↔ gap check_76cfd516c917_6 x :=
  missing_iff check_76cfd516c917_6 x
example : tests check_76cfd516c917_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第六条（节选）　卫生健康主管部门、红十字会、市急救中心等有关部门、组织应当积极开展医疗急救培训，普及急救知识。
并列两项任务
-/
def check_02613bc8e383_6 : Rule := ⟨"卫生健康主管部门、红十字会、市急救中心等有关部门、组织", "积极开展医疗急救培训", "普及急救知识", []⟩
theorem rule_02613bc8e383_6 (x : Record) :
    review check_02613bc8e383_6 x = .missing ↔ gap check_02613bc8e383_6 x :=
  missing_iff check_02613bc8e383_6 x
example : tests check_02613bc8e383_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第七条（节选）　市、县（市、区）人民政府应当采取扶持、委托、购买服务等多种方式，引导和促进社会力量参与医疗急救事业。
并列两项任务
-/
def check_02613bc8e383_7 : Rule := ⟨"市、县（市、区）人民政府", "采取扶持、委托、购买服务等多种方式", "引导和促进社会力量参与医疗急救事业", []⟩
theorem rule_02613bc8e383_7 (x : Record) :
    review check_02613bc8e383_7 x = .missing ↔ gap check_02613bc8e383_7 x :=
  missing_iff check_02613bc8e383_7 x
example : tests check_02613bc8e383_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十条（节选）　市、县（市、区）人民政府应当制定扶持政策，鼓励支持企业、事业单位、社会团体和公民等社会力量依法利用具有历史文化内涵和属性的古建筑、名人故居、工业遗产、红色遗址、近现代建筑等设立博物馆。
并列两项任务
-/
def check_d61fdf7a08d0_10 : Rule := ⟨"市、县（市、区）人民政府", "制定扶持政策", "鼓励支持企业、事业单位、社会团体和公民等社会力量依法利用具有历史文化内涵和属性的古建筑、名人故居、工业遗产、红色遗址、近现代建筑等设立博物馆", []⟩
theorem rule_d61fdf7a08d0_10 (x : Record) :
    review check_d61fdf7a08d0_10 x = .missing ↔ gap check_d61fdf7a08d0_10 x :=
  missing_iff check_d61fdf7a08d0_10 x
example : tests check_d61fdf7a08d0_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立保护发展项目库，统筹历史文化名城、名镇、名村、历史文化街区和其他各类历史文化资源的开发利用。
并列两项任务
-/
def check_0484d56bea63_37 : Rule := ⟨"市、县（市、区）人民政府", "建立保护发展项目库", "统筹历史文化名城、名镇、名村、历史文化街区和其他各类历史文化资源的开发利用", []⟩
theorem rule_0484d56bea63_37 (x : Record) :
    review check_0484d56bea63_37 x = .missing ↔ gap check_0484d56bea63_37 x :=
  missing_iff check_0484d56bea63_37 x
example : tests check_0484d56bea63_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第十七条（节选）　市、县（市）人民政府应当加强城乡建设档案保护利用设施建设，建立城乡建设档案数据信息动态管理系统。
并列两项任务
-/
def check_3241ce50f9c9_17 : Rule := ⟨"市、县（市）人民政府", "加强城乡建设档案保护利用设施建设", "建立城乡建设档案数据信息动态管理系统", []⟩
theorem rule_3241ce50f9c9_17 (x : Record) :
    review check_3241ce50f9c9_17 x = .missing ↔ gap check_3241ce50f9c9_17 x :=
  missing_iff check_3241ce50f9c9_17 x
example : tests check_3241ce50f9c9_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城乡环境卫生工作的领导，保障城乡环境卫生设施管理所需经费，提高公共服务能力。
并列三项任务
-/
def check_a40f2a7cf73e_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对城乡环境卫生工作的领导", "保障城乡环境卫生设施管理所需经费", ["提高公共服务能力"]⟩
theorem rule_a40f2a7cf73e_4 (x : Record) :
    review check_a40f2a7cf73e_4 x = .missing ↔ gap check_a40f2a7cf73e_4 x :=
  missing_iff check_a40f2a7cf73e_4 x
example : tests check_a40f2a7cf73e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强农村垃圾收集、转运设施和公共厕所建设，改善农村人居环境，促进农村生活垃圾分类和资源化利用。
并列三项任务
-/
def check_a40f2a7cf73e_15 : Rule := ⟨"市、县（市、区）人民政府", "加强农村垃圾收集、转运设施和公共厕所建设", "改善农村人居环境", ["促进农村生活垃圾分类和资源化利用"]⟩
theorem rule_a40f2a7cf73e_15 (x : Record) :
    review check_a40f2a7cf73e_15 x = .missing ↔ gap check_a40f2a7cf73e_15 x :=
  missing_iff check_a40f2a7cf73e_15 x
example : tests check_a40f2a7cf73e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强农村社区交通运输、卫生医疗、环境整治、邮政快递等基础设施建设，建立运行、维护机制。
并列两项任务
-/
def check_d8e921adfebe_15 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强农村社区交通运输、卫生医疗、环境整治、邮政快递等基础设施建设", "建立运行、维护机制", []⟩
theorem rule_d8e921adfebe_15 (x : Record) :
    review check_d8e921adfebe_15 x = .missing ↔ gap check_d8e921adfebe_15 x :=
  missing_iff check_d8e921adfebe_15 x
example : tests check_d8e921adfebe_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十六条（节选）　市、县（市、区）人民政府应当采取新建、改（扩）建、购买、租赁、项目配套和整合共享等方式，统筹推进城乡社区综合服务设施建设。
并列两项任务
-/
def check_d8e921adfebe_16 : Rule := ⟨"市、县（市、区）人民政府", "采取新建、改（扩）建、购买、租赁、项目配套和整合共享等方式", "统筹推进城乡社区综合服务设施建设", []⟩
theorem rule_d8e921adfebe_16 (x : Record) :
    review check_d8e921adfebe_16 x = .missing ↔ gap check_d8e921adfebe_16 x :=
  missing_iff check_d8e921adfebe_16 x
example : tests check_d8e921adfebe_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十七条（节选）　司法行政等有关部门应当指导居（村）民委员会建立社区人民调解组织网络、社区法律顾问和社区工作者学法等制度，指导居（村）民委员会建立社区专业人员数据资料库，引导人民调解员、法律专业工作者、社会工作者、心理咨询师等专业人员在物业纠纷、家庭纠纷、邻里纠纷、信访投诉等领域开展形式多样的矛盾纠纷排查和化解活动。
并列三项任务
-/
def check_d8e921adfebe_27 : Rule := ⟨"司法行政等有关部门", "指导居（村）民委员会建立社区人民调解组织网络、社区法律顾问和社区工作者学法等制度", "指导居（村）民委员会建立社区专业人员数据资料库", ["引导人民调解员、法律专业工作者、社会工作者、心理咨询师等专业人员在物业纠纷、家庭纠纷、邻里纠纷、信访投诉等领域开展形式多样的矛盾纠纷排查和化解活动"]⟩
theorem rule_d8e921adfebe_27 (x : Record) :
    review check_d8e921adfebe_27 x = .missing ↔ gap check_d8e921adfebe_27 x :=
  missing_iff check_d8e921adfebe_27 x
example : tests check_d8e921adfebe_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当组织落实民法典等法律法规中有关特别法人制度，探索建立城乡社区治理财政预算直接拨付居（村）民委员会管理使用的具体制度。
并列两项任务
-/
def check_d8e921adfebe_43 : Rule := ⟨"市、县（市、区）人民政府", "组织落实民法典等法律法规中有关特别法人制度", "探索建立城乡社区治理财政预算直接拨付居（村）民委员会管理使用的具体制度", []⟩
theorem rule_d8e921adfebe_43 (x : Record) :
    review check_d8e921adfebe_43 x = .missing ↔ gap check_d8e921adfebe_43 x :=
  missing_iff check_d8e921adfebe_43 x
example : tests check_d8e921adfebe_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十四条（节选）　供热行政主管部门、供热单位应当设立和公开供热投诉服务电话，实行二十四小时人员值班。
并列两项任务
-/
def check_0d7fe684ef23_34 : Rule := ⟨"供热行政主管部门、供热单位", "设立和公开供热投诉服务电话", "实行二十四小时人员值班", []⟩
theorem rule_0d7fe684ef23_34 (x : Record) :
    review check_0d7fe684ef23_34 x = .missing ↔ gap check_0d7fe684ef23_34 x :=
  missing_iff check_0d7fe684ef23_34 x
example : tests check_0d7fe684ef23_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四十一条（节选）　政府应当推进综合管廊标准化建设，实行统一的设计、建设施工标准和技术规范，提高综合管廊的工程质量和安全水平；
并列三项任务
-/
def check_95e8e9156565_41 : Rule := ⟨"政府", "推进综合管廊标准化建设", "实行统一的设计、建设施工标准和技术规范", ["提高综合管廊的工程质量和安全水平"]⟩
theorem rule_95e8e9156565_41 (x : Record) :
    review check_95e8e9156565_41 x = .missing ↔ gap check_95e8e9156565_41 x :=
  missing_iff check_95e8e9156565_41 x
example : tests check_95e8e9156565_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强绿化科学知识、法律法规的宣传，提高公民履行绿化义务和保护绿化成果的意识。
并列两项任务
-/
def check_c2ddfae5d921_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强绿化科学知识、法律法规的宣传", "提高公民履行绿化义务和保护绿化成果的意识", []⟩
theorem rule_c2ddfae5d921_8 (x : Record) :
    review check_c2ddfae5d921_8 x = .missing ↔ gap check_c2ddfae5d921_8 x :=
  missing_iff check_c2ddfae5d921_8 x
example : tests check_c2ddfae5d921_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第五条（节选）　市、县（市）人民政府应当加强对城市节约用水工作的管理，开展城市节约用水宣传教育，提高公民的节约用水意识。
并列三项任务
-/
def check_eb9b05a7743c_5 : Rule := ⟨"市、县（市）人民政府", "加强对城市节约用水工作的管理", "开展城市节约用水宣传教育", ["提高公民的节约用水意识"]⟩
theorem rule_eb9b05a7743c_5 (x : Record) :
    review check_eb9b05a7743c_5 x = .missing ↔ gap check_eb9b05a7743c_5 x :=
  missing_iff check_eb9b05a7743c_5 x
example : tests check_eb9b05a7743c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第二十一条（节选）　市、县（市）人民政府应当制定对污水、中水、雨水和矿井水等非常规水资源开发利用项目的扶持政策，鼓励非常规水资源的开发、利用。
并列两项任务
-/
def check_eb9b05a7743c_21 : Rule := ⟨"市、县（市）人民政府", "制定对污水、中水、雨水和矿井水等非常规水资源开发利用项目的扶持政策", "鼓励非常规水资源的开发、利用", []⟩
theorem rule_eb9b05a7743c_21 (x : Record) :
    review check_eb9b05a7743c_21 x = .missing ↔ gap check_eb9b05a7743c_21 x :=
  missing_iff check_eb9b05a7743c_21 x
example : tests check_eb9b05a7743c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强培育数字经济新产业、新业态和新模式，推动云计算、大数据、物联网、工业互联网、区块链、人工智能、虚拟现实和增强现实等重点产业发展，引导和支持数字经济产业聚集区建设。
并列三项任务
-/
def check_6f42d9794473_13 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强培育数字经济新产业、新业态和新模式", "推动云计算、大数据、物联网、工业互联网、区块链、人工智能、虚拟现实和增强现实等重点产业发展", ["引导和支持数字经济产业聚集区建设"]⟩
theorem rule_6f42d9794473_13 (x : Record) :
    review check_6f42d9794473_13 x = .missing ↔ gap check_6f42d9794473_13 x :=
  missing_iff check_6f42d9794473_13 x
example : tests check_6f42d9794473_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当促进数字技术和服务业深度融合，提高公共卫生、医疗、养老、抚幼、就业、旅游、文体等民生领域的数字化水平。
并列两项任务
-/
def check_6f42d9794473_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "促进数字技术和服务业深度融合", "提高公共卫生、医疗、养老、抚幼、就业、旅游、文体等民生领域的数字化水平", []⟩
theorem rule_6f42d9794473_17 (x : Record) :
    review check_6f42d9794473_17 x = .missing ↔ gap check_6f42d9794473_17 x :=
  missing_iff check_6f42d9794473_17 x
example : tests check_6f42d9794473_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当加强大数据发展应用相关法律、法规以及数据安全、数字技术等知识的宣传、教育和培训，提高全社会促进大数据发展的意识和能力。
并列两项任务
-/
def check_6f42d9794473_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强大数据发展应用相关法律、法规以及数据安全、数字技术等知识的宣传、教育和培训", "提高全社会促进大数据发展的意识和能力", []⟩
theorem rule_6f42d9794473_24 (x : Record) :
    review check_6f42d9794473_24 x = .missing ↔ gap check_6f42d9794473_24 x :=
  missing_iff check_6f42d9794473_24 x
example : tests check_6f42d9794473_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当鼓励和支持大气污染防治的科学技术研究，推广先进实用的大气污染防治技术和装备。
并列两项任务
-/
def check_a835eea91058_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "鼓励和支持大气污染防治的科学技术研究", "推广先进实用的大气污染防治技术和装备", []⟩
theorem rule_a835eea91058_7 (x : Record) :
    review check_a835eea91058_7 x = .missing ↔ gap check_a835eea91058_7 x :=
  missing_iff check_a835eea91058_7 x
example : tests check_a835eea91058_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立大气污染网格化监管制度，明确网格管理对象、管理标准和责任人。
并列两项任务
-/
def check_a835eea91058_10 : Rule := ⟨"市、县（市、区）人民政府", "建立大气污染网格化监管制度", "明确网格管理对象、管理标准和责任人", []⟩
theorem rule_a835eea91058_10 (x : Record) :
    review check_a835eea91058_10 x = .missing ↔ gap check_a835eea91058_10 x :=
  missing_iff check_a835eea91058_10 x
example : tests check_a835eea91058_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十八条（节选）　市人民政府应当制定能源结构调整规划，确定燃煤总量控制目标，制定削减燃煤和清洁能源改造计划。
并列三项任务
-/
def check_a835eea91058_28 : Rule := ⟨"市人民政府", "制定能源结构调整规划", "确定燃煤总量控制目标", ["制定削减燃煤和清洁能源改造计划"]⟩
theorem rule_a835eea91058_28 (x : Record) :
    review check_a835eea91058_28 x = .missing ↔ gap check_a835eea91058_28 x :=
  missing_iff check_a835eea91058_28 x
example : tests check_a835eea91058_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当引导公民文明、绿色祭祀，加强对祭祀活动的监督管理，确定焚烧祭祀品的时间和地点。
并列三项任务
-/
def check_a835eea91058_32 : Rule := ⟨"市、县（市、区）人民政府", "引导公民文明、绿色祭祀", "加强对祭祀活动的监督管理", ["确定焚烧祭祀品的时间和地点"]⟩
theorem rule_a835eea91058_32 (x : Record) :
    review check_a835eea91058_32 x = .missing ↔ gap check_a835eea91058_32 x :=
  missing_iff check_a835eea91058_32 x
example : tests check_a835eea91058_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三十一条（节选）　为师生提供餐饮服务的学校应当建立健全食品安全管理制度，安排专门人员负责学校食品安全管理工作。
并列两项任务
-/
def check_be0e44880a10_31 : Rule := ⟨"为师生提供餐饮服务的学校", "建立健全食品安全管理制度", "安排专门人员负责学校食品安全管理工作", []⟩
theorem rule_be0e44880a10_31 (x : Record) :
    review check_be0e44880a10_31 x = .missing ↔ gap check_be0e44880a10_31 x :=
  missing_iff check_be0e44880a10_31 x
example : tests check_be0e44880a10_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第七条（节选）　新闻、出版、文化、教育等部门应当加强市容和环境卫生法律、法规和科学知识的宣传教育，提高公民维护市容和环境卫生的自觉性。
并列两项任务
-/
def check_978e1ca95937_7 : Rule := ⟨"新闻、出版、文化、教育等部门", "加强市容和环境卫生法律、法规和科学知识的宣传教育", "提高公民维护市容和环境卫生的自觉性", []⟩
theorem rule_978e1ca95937_7 (x : Record) :
    review check_978e1ca95937_7 x = .missing ↔ gap check_978e1ca95937_7 x :=
  missing_iff check_978e1ca95937_7 x
example : tests check_978e1ca95937_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十条（节选）　市、县（市、区）人民政府、精神文明建设工作机构及有关部门应当指导、支持窗口服务单位、行业协会、村民委员会、居民委员会、住宅小区等依法制定服务规范、自律章程、村规民约、业主公约等自律自治规范，推动文明建设有序开展。
并列两项任务
-/
def check_d817394c7037_20 : Rule := ⟨"市、县（市、区）人民政府、精神文明建设工作机构及有关部门", "指导、支持窗口服务单位、行业协会、村民委员会、居民委员会、住宅小区等依法制定服务规范、自律章程、村规民约、业主公约等自律自治规范", "推动文明建设有序开展", []⟩
theorem rule_d817394c7037_20 (x : Record) :
    review check_d817394c7037_20 x = .missing ↔ gap check_d817394c7037_20 x :=
  missing_iff check_d817394c7037_20 x
example : tests check_d817394c7037_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十四条（节选）　市、区人民政府应当组织在晋阳湖保护区内科学造林种草，提高植被覆盖率。
并列两项任务
-/
def check_d7d3b02e592c_24 : Rule := ⟨"市、区人民政府", "组织在晋阳湖保护区内科学造林种草", "提高植被覆盖率", []⟩
theorem rule_d7d3b02e592c_24 (x : Record) :
    review check_d7d3b02e592c_24 x = .missing ↔ gap check_d7d3b02e592c_24 x :=
  missing_iff check_d7d3b02e592c_24 x
example : tests check_d7d3b02e592c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十五条（节选）　市、区人民政府应当建立水环境保护长效机制，实施水生生物生态修复工程，改善晋阳湖水质，提高晋阳湖水体的自净能力。
并列四项任务
-/
def check_d7d3b02e592c_25 : Rule := ⟨"市、区人民政府", "建立水环境保护长效机制", "实施水生生物生态修复工程", ["改善晋阳湖水质", "提高晋阳湖水体的自净能力"]⟩
theorem rule_d7d3b02e592c_25 (x : Record) :
    review check_d7d3b02e592c_25 x = .missing ↔ gap check_d7d3b02e592c_25 x :=
  missing_iff check_d7d3b02e592c_25 x
example : tests check_d7d3b02e592c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第六条（节选）　市、县（市、区）人民政府应当优化城市功能和布局规划，推广智能交通管理，实施公交优先战略，引导公众低碳、环保出行。
并列四项任务
-/
def check_6ba9e0822b7a_6 : Rule := ⟨"市、县（市、区）人民政府", "优化城市功能和布局规划", "推广智能交通管理", ["实施公交优先战略", "引导公众低碳、环保出行"]⟩
theorem rule_6ba9e0822b7a_6 (x : Record) :
    review check_6ba9e0822b7a_6 x = .missing ↔ gap check_6ba9e0822b7a_6 x :=
  missing_iff check_6ba9e0822b7a_6 x
example : tests check_6ba9e0822b7a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十一条（节选）　市发展改革、工业和信息化、公安、生态环境、交通运输等部门应当建立机动车和非道路移动机械所有人、机动车和非道路移动机械检验机构、维修单位管理信息数据库，实行红黑名单与联合奖惩制度。
并列两项任务
-/
def check_6ba9e0822b7a_31 : Rule := ⟨"市发展改革、工业和信息化、公安、生态环境、交通运输等部门", "建立机动车和非道路移动机械所有人、机动车和非道路移动机械检验机构、维修单位管理信息数据库", "实行红黑名单与联合奖惩制度", []⟩
theorem rule_6ba9e0822b7a_31 (x : Record) :
    review check_6ba9e0822b7a_31 x = .missing ↔ gap check_6ba9e0822b7a_31 x :=
  missing_iff check_6ba9e0822b7a_31 x
example : tests check_6ba9e0822b7a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第八条（节选）　市、县（市、区）、乡（镇）人民政府应当组织开展森林防火宣传教育，普及森林防火知识，提高全社会森林防火意识，督促森林、林木、林地的经营单位和个人对职工进行森林防火培训，做好森林火灾预防工作。
并列五项任务
-/
def check_79e935a19015_8 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", "组织开展森林防火宣传教育", "普及森林防火知识", ["提高全社会森林防火意识", "督促森林、林木、林地的经营单位和个人对职工进行森林防火培训", "做好森林火灾预防工作"]⟩
theorem rule_79e935a19015_8 (x : Record) :
    review check_79e935a19015_8 x = .missing ↔ gap check_79e935a19015_8 x :=
  missing_iff check_79e935a19015_8 x
example : tests check_79e935a19015_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全残疾人统计调查和报告制度，加强相关信息采集、分析和动态监测。
并列两项任务
-/
def check_5adcd3d18e69_10 : Rule := ⟨"市、县（市、区）人民政府", "建立健全残疾人统计调查和报告制度", "加强相关信息采集、分析和动态监测", []⟩
theorem rule_5adcd3d18e69_10 (x : Record) :
    review check_5adcd3d18e69_10 x = .missing ↔ gap check_5adcd3d18e69_10 x :=
  missing_iff check_5adcd3d18e69_10 x
example : tests check_5adcd3d18e69_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十三条（节选）　市、县（市、区）人民政府应当扶持残疾人辅助技术和辅助器具的研发、生产和推广，建立残疾人辅助器具供应网络。
并列两项任务
-/
def check_5adcd3d18e69_13 : Rule := ⟨"市、县（市、区）人民政府", "扶持残疾人辅助技术和辅助器具的研发、生产和推广", "建立残疾人辅助器具供应网络", []⟩
theorem rule_5adcd3d18e69_13 (x : Record) :
    review check_5adcd3d18e69_13 x = .missing ↔ gap check_5adcd3d18e69_13 x :=
  missing_iff check_5adcd3d18e69_13 x
example : tests check_5adcd3d18e69_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第七条（节选）　律师及公证、司法鉴定等行业协会应当协助、配合法律援助机构开展法律援助工作，支持、监督相关人员依法办理法律援助案件。
并列两项任务
-/
def check_7b021c09fea8_7 : Rule := ⟨"律师及公证、司法鉴定等行业协会", "协助、配合法律援助机构开展法律援助工作", "支持、监督相关人员依法办理法律援助案件", []⟩
theorem rule_7b021c09fea8_7 (x : Record) :
    review check_7b021c09fea8_7 x = .missing ↔ gap check_7b021c09fea8_7 x :=
  missing_iff check_7b021c09fea8_7 x
example : tests check_7b021c09fea8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当保障海绵城市建设资金投入，统筹安排海绵城市建设资金；
并列两项任务
-/
def check_1364724a2e98_24 : Rule := ⟨"市、县（市、区）人民政府", "保障海绵城市建设资金投入", "统筹安排海绵城市建设资金", []⟩
theorem rule_1364724a2e98_24 (x : Record) :
    review check_1364724a2e98_24 x = .missing ↔ gap check_1364724a2e98_24 x :=
  missing_iff check_1364724a2e98_24 x
example : tests check_1364724a2e98_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市投资、建设、运营管理。
并列两项任务
-/
def check_1364724a2e98_25 : Rule := ⟨"市、县（市、区）人民政府", "建立多元化海绵城市建设投融资机制", "鼓励吸引社会资本参与海绵城市投资、建设、运营管理", []⟩
theorem rule_1364724a2e98_25 (x : Record) :
    review check_1364724a2e98_25 x = .missing ↔ gap check_1364724a2e98_25 x :=
  missing_iff check_1364724a2e98_25 x
example : tests check_1364724a2e98_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织有关部门采取多种形式普及献血科学知识，开展献血宣传和动员。
并列两项任务
-/
def check_0d1e46b165a9_10 : Rule := ⟨"市、县（市、区）人民政府", "组织有关部门采取多种形式普及献血科学知识", "开展献血宣传和动员", []⟩
theorem rule_0d1e46b165a9_10 (x : Record) :
    review check_0d1e46b165a9_10 x = .missing ↔ gap check_0d1e46b165a9_10 x :=
  missing_iff check_0d1e46b165a9_10 x
example : tests check_0d1e46b165a9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立临床用血应急保障机制，制定临床用血应急预案，保障临床用血需要。
并列三项任务
-/
def check_0d1e46b165a9_34 : Rule := ⟨"市、县（市、区）人民政府", "建立临床用血应急保障机制", "制定临床用血应急预案", ["保障临床用血需要"]⟩
theorem rule_0d1e46b165a9_34 (x : Record) :
    review check_0d1e46b165a9_34 x = .missing ↔ gap check_0d1e46b165a9_34 x :=
  missing_iff check_0d1e46b165a9_34 x
example : tests check_0d1e46b165a9_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第九条（节选）　业主委员会、物业服务企业应当开展生活垃圾分类宣传工作，引导居民分类投放生活垃圾。
并列两项任务
-/
def check_785c70d9d9af_9 : Rule := ⟨"业主委员会、物业服务企业", "开展生活垃圾分类宣传工作", "引导居民分类投放生活垃圾", []⟩
theorem rule_785c70d9d9af_9 (x : Record) :
    review check_785c70d9d9af_9 x = .missing ↔ gap check_785c70d9d9af_9 x :=
  missing_iff check_785c70d9d9af_9 x
example : tests check_785c70d9d9af_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，制定激励措施，引导、鼓励单位和个人在生产生活中减少生活垃圾的产生。
并列三项任务
-/
def check_785c70d9d9af_16 : Rule := ⟨"市、县（市、区）人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", "制定激励措施", ["引导、鼓励单位和个人在生产生活中减少生活垃圾的产生"]⟩
theorem rule_785c70d9d9af_16 (x : Record) :
    review check_785c70d9d9af_16 x = .missing ↔ gap check_785c70d9d9af_16 x :=
  missing_iff check_785c70d9d9af_16 x
example : tests check_785c70d9d9af_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第三十条（节选）　公安机关交通管理、工商行政管理、质量技术监督管理等部门应当建立联合执法机制，依法查处电动自行车生产、销售、登记、道路通行等方面的违法行为。
并列两项任务
-/
def check_034014c7c57e_30 : Rule := ⟨"公安机关交通管理、工商行政管理、质量技术监督管理等部门", "建立联合执法机制", "依法查处电动自行车生产、销售、登记、道路通行等方面的违法行为", []⟩
theorem rule_034014c7c57e_30 (x : Record) :
    review check_034014c7c57e_30 x = .missing ↔ gap check_034014c7c57e_30 x :=
  missing_iff check_034014c7c57e_30 x
example : tests check_034014c7c57e_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第三十一条（节选）　公安机关交通管理、工商行政管理、质量技术监督管理等部门应当公布投诉举报电话，及时处理有关投诉举报事项。
并列两项任务
-/
def check_034014c7c57e_31 : Rule := ⟨"公安机关交通管理、工商行政管理、质量技术监督管理等部门", "公布投诉举报电话", "及时处理有关投诉举报事项", []⟩
theorem rule_034014c7c57e_31 (x : Record) :
    review check_034014c7c57e_31 x = .missing ↔ gap check_034014c7c57e_31 x :=
  missing_iff check_034014c7c57e_31 x
example : tests check_034014c7c57e_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十一条（节选）　工业和信息化、市场监督管理等部门应当采取措施，推进在用电梯机房、井道、轿厢内移动通信信号覆盖。
并列两项任务
-/
def check_efcbc5125ba5_11 : Rule := ⟨"工业和信息化、市场监督管理等部门", "采取措施", "推进在用电梯机房、井道、轿厢内移动通信信号覆盖", []⟩
theorem rule_efcbc5125ba5_11 (x : Record) :
    review check_efcbc5125ba5_11 x = .missing ↔ gap check_efcbc5125ba5_11 x :=
  missing_iff check_efcbc5125ba5_11 x
example : tests check_efcbc5125ba5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当采取措施，建立并逐步扩大科技进步基金。
并列两项任务
-/
def check_7aa0757f96b2_23 : Rule := ⟨"市、县（市、区）人民政府", "采取措施", "建立并逐步扩大科技进步基金", []⟩
theorem rule_7aa0757f96b2_23 (x : Record) :
    review check_7aa0757f96b2_23 x = .missing ↔ gap check_7aa0757f96b2_23 x :=
  missing_iff check_7aa0757f96b2_23 x
example : tests check_7aa0757f96b2_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其相关部门应当制定具体措施，支持发展科技风险投资。
并列两项任务
-/
def check_4bca7d91571b_34 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "制定具体措施", "支持发展科技风险投资", []⟩
theorem rule_4bca7d91571b_34 (x : Record) :
    review check_4bca7d91571b_34 x = .missing ↔ gap check_4bca7d91571b_34 x :=
  missing_iff check_4bca7d91571b_34 x
example : tests check_4bca7d91571b_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其相关部门应当定期组织从事科技风险投资服务的中介服务机构向金融机构和其他市场主体推荐市场前景好的科技风险投资项目，引导金融机构和其他市场主体对科技风险投资项目给予支持。
并列两项任务
-/
def check_4bca7d91571b_37 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "定期组织从事科技风险投资服务的中介服务机构向金融机构和其他市场主体推荐市场前景好的科技风险投资项目", "引导金融机构和其他市场主体对科技风险投资项目给予支持", []⟩
theorem rule_4bca7d91571b_37 (x : Record) :
    review check_4bca7d91571b_37 x = .missing ↔ gap check_4bca7d91571b_37 x :=
  missing_iff check_4bca7d91571b_37 x
example : tests check_4bca7d91571b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十二条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位以及其他教育培训机构应当加强在职人员教育培训，提高在职人员素质。
并列两项任务
-/
def check_13ee6d05dd8e_12 : Rule := ⟨"国家机关、社会团体、企业事业单位、民办非企业单位以及其他教育培训机构", "加强在职人员教育培训", "提高在职人员素质", []⟩
theorem rule_13ee6d05dd8e_12 (x : Record) :
    review check_13ee6d05dd8e_12 x = .missing ↔ gap check_13ee6d05dd8e_12 x :=
  missing_iff check_13ee6d05dd8e_12 x
example : tests check_13ee6d05dd8e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十四条（节选）　县（市、区）人民政府应当加强县（市、区）、乡镇、村成人文化技术学校建设，推进农村成人教育培训工作。
并列两项任务
-/
def check_13ee6d05dd8e_14 : Rule := ⟨"县（市、区）人民政府", "加强县（市、区）、乡镇、村成人文化技术学校建设", "推进农村成人教育培训工作", []⟩
theorem rule_13ee6d05dd8e_14 (x : Record) :
    review check_13ee6d05dd8e_14 x = .missing ↔ gap check_13ee6d05dd8e_14 x :=
  missing_iff check_13ee6d05dd8e_14 x
example : tests check_13ee6d05dd8e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十五条（节选）　幼儿园、中小学校应当制定教学规划，设置绿色文化课程，培育和提高儿童及青少年的生态文明理念、生态环境和环境道德观念。
并列三项任务
-/
def check_85861e3d6f3a_35 : Rule := ⟨"幼儿园、中小学校", "制定教学规划", "设置绿色文化课程", ["培育和提高儿童及青少年的生态文明理念、生态环境和环境道德观念"]⟩
theorem rule_85861e3d6f3a_35 (x : Record) :
    review check_85861e3d6f3a_35 x = .missing ↔ gap check_85861e3d6f3a_35 x :=
  missing_iff check_85861e3d6f3a_35 x
example : tests check_85861e3d6f3a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十八条（节选）　市、县（市、区）人民政府、开发区管理委员会、市政府有关部门应当建立促进绿色转型目标责任制，明确不同机构、岗位工作人员在促进绿色转型工作中的责任。
并列两项任务
-/
def check_85861e3d6f3a_38 : Rule := ⟨"市、县（市、区）人民政府、开发区管理委员会、市政府有关部门", "建立促进绿色转型目标责任制", "明确不同机构、岗位工作人员在促进绿色转型工作中的责任", []⟩
theorem rule_85861e3d6f3a_38 (x : Record) :
    review check_85861e3d6f3a_38 x = .missing ↔ gap check_85861e3d6f3a_38 x :=
  missing_iff check_85861e3d6f3a_38 x
example : tests check_85861e3d6f3a_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十七条（节选）　市、县(市、区)人民政府应当加强老年人才资源的开发，支持和鼓励老年人利用知识和技术参与科技开发和应用、从事经营和生产活动、兴办社会公益事业等。
并列两项任务
-/
def check_8a3ff8ccc4bd_27 : Rule := ⟨"市、县(市、区)人民政府", "加强老年人才资源的开发", "支持和鼓励老年人利用知识和技术参与科技开发和应用、从事经营和生产活动、兴办社会公益事业等", []⟩
theorem rule_8a3ff8ccc4bd_27 (x : Record) :
    review check_8a3ff8ccc4bd_27 x = .missing ↔ gap check_8a3ff8ccc4bd_27 x :=
  missing_iff check_8a3ff8ccc4bd_27 x
example : tests check_8a3ff8ccc4bd_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当建立部门协调联动、社会共同参与的道路交通综合治理机制，推进文明交通综合治理工作。
并列两项任务
-/
def check_58a46af76686_54 : Rule := ⟨"市、县（市、区）人民政府", "建立部门协调联动、社会共同参与的道路交通综合治理机制", "推进文明交通综合治理工作", []⟩
theorem rule_58a46af76686_54 (x : Record) :
    review check_58a46af76686_54 x = .missing ↔ gap check_58a46af76686_54 x :=
  missing_iff check_58a46af76686_54 x
example : tests check_58a46af76686_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第九条（节选）　市、县（市、区）气象主管机构应当加强雷电和雷电灾害的监测、预报和预警系统建设，提高雷电预报预警的准确性、时效性。
并列两项任务
-/
def check_16545f4b3045_9 : Rule := ⟨"市、县（市、区）气象主管机构", "加强雷电和雷电灾害的监测、预报和预警系统建设", "提高雷电预报预警的准确性、时效性", []⟩
theorem rule_16545f4b3045_9 (x : Record) :
    review check_16545f4b3045_9 x = .missing ↔ gap check_16545f4b3045_9 x :=
  missing_iff check_16545f4b3045_9 x
example : tests check_16545f4b3045_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
