import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第七条（节选）　具体办法由市人民政府发展改革部门负责制定。
办理管理主体
-/
def check_a219ed69cdee_7 : Rule := ⟨"具体办法", "市人民政府发展改革部门", .administer, "负责制定", false, false⟩
theorem rule_a219ed69cdee_7 (e : Evidence) :
    review check_a219ed69cdee_7 e = .missing ↔ gap check_a219ed69cdee_7 e :=
  gap_iff check_a219ed69cdee_7 e
example : tests check_a219ed69cdee_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十条（节选）　具体办法由市人民政府政务服务主管部门制定并向社会公布。
制定编制主体
-/
def check_a219ed69cdee_20 : Rule := ⟨"具体办法", "市人民政府政务服务主管部门", .prepare, "制定并向社会公布", false, false⟩
theorem rule_a219ed69cdee_20 (e : Evidence) :
    review check_a219ed69cdee_20 e = .missing ↔ gap check_a219ed69cdee_20 e :=
  gap_iff check_a219ed69cdee_20 e
example : tests check_a219ed69cdee_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第十条（节选）　市人民政府主导举办的重大会展活动，由举办部门编制计划和预算，
制定编制主体
-/
def check_f2fc287c1390_10 : Rule := ⟨"市人民政府主导举办的重大会展活动，", "举办部门", .prepare, "编制计划和预算", false, false⟩
theorem rule_f2fc287c1390_10 (e : Evidence) :
    review check_f2fc287c1390_10 e = .missing ↔ gap check_f2fc287c1390_10 e :=
  gap_iff check_f2fc287c1390_10 e
example : tests check_f2fc287c1390_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十条（节选）　新建住宅小区内的供热设施（包括供热管道、换热系统和用热计量装置），由供热企业负责投资建设、维护和管理。
办理管理主体
-/
def check_b895a1a5951d_10 : Rule := ⟨"新建住宅小区内的供热设施（包括供热管道、换热系统和用热计量装置），", "供热企业", .administer, "负责投资建设、维护和管理", false, false⟩
theorem rule_b895a1a5951d_10 (e : Evidence) :
    review check_b895a1a5951d_10 e = .missing ↔ gap check_b895a1a5951d_10 e :=
  gap_iff check_b895a1a5951d_10 e
example : tests check_b895a1a5951d_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十六条（节选）　对低收入困难家庭和其他需要特殊照顾的家庭，由市、县（市、区）人民政府制定热费补贴办法。
制定编制主体
-/
def check_b895a1a5951d_16 : Rule := ⟨"对低收入困难家庭和其他需要特殊照顾的家庭，", "市、县（市、区）人民政府", .prepare, "制定热费补贴办法", false, false⟩
theorem rule_b895a1a5951d_16 (e : Evidence) :
    review check_b895a1a5951d_16 e = .missing ↔ gap check_b895a1a5951d_16 e :=
  gap_iff check_b895a1a5951d_16 e
example : tests check_b895a1a5951d_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_644c50a64345_43 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_644c50a64345_43 (e : Evidence) :
    review check_644c50a64345_43 e = .missing ↔ gap check_644c50a64345_43 e :=
  gap_iff check_644c50a64345_43 e
example : tests check_644c50a64345_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十九条（节选）　保护对象跨镇、街道的，所涉及镇人民政府、街道办事处均为保护责任人，保护工作由县（市、区）人民政府保护主管部门负责协调；
办理管理主体
-/
def check_25ca18dd5896_19 : Rule := ⟨"保护对象跨镇、街道的，所涉及镇人民政府、街道办事处均为保护责任人，保护工作", "县（市、区）人民政府保护主管部门", .administer, "负责协调", false, false⟩
theorem rule_25ca18dd5896_19 (e : Evidence) :
    review check_25ca18dd5896_19 e = .missing ↔ gap check_25ca18dd5896_19 e :=
  gap_iff check_25ca18dd5896_19 e
example : tests check_25ca18dd5896_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第八条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_5ff8c5397f83_8 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5ff8c5397f83_8 (e : Evidence) :
    review check_5ff8c5397f83_8 e = .missing ↔ gap check_5ff8c5397f83_8 e :=
  gap_iff check_5ff8c5397f83_8 e
example : tests check_5ff8c5397f83_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第九条（节选）　尚未核定公布为文物保护单位的一般不可移动文物，由县（市、区）人民政府文化和旅游部门登记公布，
办理管理主体
-/
def check_5ff8c5397f83_9 : Rule := ⟨"尚未核定公布为文物保护单位的一般不可移动文物，", "县（市、区）人民政府文化和旅游部门", .administer, "登记公布", false, false⟩
theorem rule_5ff8c5397f83_9 (e : Evidence) :
    review check_5ff8c5397f83_9 e = .missing ↔ gap check_5ff8c5397f83_9 e :=
  gap_iff check_5ff8c5397f83_9 e
example : tests check_5ff8c5397f83_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十七条（节选）　建设工程施工现场的消防安全工作由施工单位负责。
办理管理主体
-/
def check_7e65bc0b89c6_27 : Rule := ⟨"建设工程施工现场的消防安全工作", "施工单位", .administer, "负责", false, false⟩
theorem rule_7e65bc0b89c6_27 (e : Evidence) :
    review check_7e65bc0b89c6_27 e = .missing ↔ gap check_7e65bc0b89c6_27 e :=
  gap_iff check_7e65bc0b89c6_27 e
example : tests check_7e65bc0b89c6_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第二十二条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_979647aa11db_22 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_979647aa11db_22 (e : Evidence) :
    review check_979647aa11db_22 e = .missing ↔ gap check_979647aa11db_22 e :=
  gap_iff check_979647aa11db_22 e
example : tests check_979647aa11db_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第四十二条（节选）　物业管理委员会由街道办事处、镇人民政府负责组织成立，
办理管理主体
-/
def check_979647aa11db_42 : Rule := ⟨"物业管理委员会", "街道办事处、镇人民政府", .administer, "负责组织成立", false, false⟩
theorem rule_979647aa11db_42 (e : Evidence) :
    review check_979647aa11db_42 e = .missing ↔ gap check_979647aa11db_42 e :=
  gap_iff check_979647aa11db_42 e
example : tests check_979647aa11db_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十一条（节选）　具体管理办法由市人民政府制定。
制定编制主体
-/
def check_3b38080ff161_51 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3b38080ff161_51 (e : Evidence) :
    review check_3b38080ff161_51 e = .missing ↔ gap check_3b38080ff161_51 e :=
  gap_iff check_3b38080ff161_51 e
example : tests check_3b38080ff161_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十四条（节选）　具体标准由青州市人民政府制定并公布。
制定编制主体
-/
def check_b4d17d614b45_24 : Rule := ⟨"具体标准", "青州市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_b4d17d614b45_24 (e : Evidence) :
    review check_b4d17d614b45_24 e = .missing ↔ gap check_b4d17d614b45_24 e :=
  gap_iff check_b4d17d614b45_24 e
example : tests check_b4d17d614b45_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
