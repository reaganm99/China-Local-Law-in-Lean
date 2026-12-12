import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十六条（节选）　市、遗产点所在县（市、区）人民政府及其有关主管部门应当加强对泉州世界遗产保护区划内业态的引导，
加强工作
-/
def check_706626cb4662_26 : Rule := ⟨"市、遗产点所在县（市、区）人民政府及其有关主管部门", .strengthen, "对泉州世界遗产保护区划内业态的引导"⟩
theorem rule_706626cb4662_26 (e : Evidence) :
    review check_706626cb4662_26 e = .missing ↔ gap check_706626cb4662_26 e :=
  gap_iff check_706626cb4662_26 e
example : tests check_706626cb4662_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十八条（节选）　市、遗产点所在县（市、区）文化和旅游主管部门应当加强对讲解员、志愿者、导游的培训，
加强工作
-/
def check_706626cb4662_28 : Rule := ⟨"市、遗产点所在县（市、区）文化和旅游主管部门", .strengthen, "对讲解员、志愿者、导游的培训"⟩
theorem rule_706626cb4662_28 (e : Evidence) :
    review check_706626cb4662_28 e = .missing ↔ gap check_706626cb4662_28 e :=
  gap_iff check_706626cb4662_28 e
example : tests check_706626cb4662_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十六条（节选）　市、县（市、区）人民政府及其有关部门应当加强监管标准化、规范化建设，
加强工作
-/
def check_57af5347c9e1_46 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "监管标准化、规范化建设"⟩
theorem rule_57af5347c9e1_46 (e : Evidence) :
    review check_57af5347c9e1_46 e = .missing ↔ gap check_57af5347c9e1_46 e :=
  gap_iff check_57af5347c9e1_46 e
example : tests check_57af5347c9e1_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强对华侨历史遗存保护的宣传介绍，
加强工作
-/
def check_498a603c3610_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对华侨历史遗存保护的宣传介绍"⟩
theorem rule_498a603c3610_25 (e : Evidence) :
    review check_498a603c3610_25 e = .missing ↔ gap check_498a603c3610_25 e :=
  gap_iff check_498a603c3610_25 e
example : tests check_498a603c3610_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十八条（节选）　国有的博物馆、纪念馆、档案馆、图书馆等收藏、研究机构应当开展华侨历史遗存专题展览、公益讲座、媒体宣传等活动。
开展活动
-/
def check_498a603c3610_28 : Rule := ⟨"国有的博物馆、纪念馆、档案馆、图书馆等收藏、研究机构", .conduct, "华侨历史遗存专题展览、公益讲座、媒体宣传等活动"⟩
theorem rule_498a603c3610_28 (e : Evidence) :
    review check_498a603c3610_28 e = .missing ↔ gap check_498a603c3610_28 e :=
  gap_iff check_498a603c3610_28 e
example : tests check_498a603c3610_28 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强历史文化名城保护规划实施情况的监督检查，
加强工作
-/
def check_5233eeaf1b03_12 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "历史文化名城保护规划实施情况的监督检查"⟩
theorem rule_5233eeaf1b03_12 (e : Evidence) :
    review check_5233eeaf1b03_12 e = .missing ↔ gap check_5233eeaf1b03_12 e :=
  gap_iff check_5233eeaf1b03_12 e
example : tests check_5233eeaf1b03_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加强历史文化名城的活态保护，
加强工作
-/
def check_5233eeaf1b03_36 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "历史文化名城的活态保护"⟩
theorem rule_5233eeaf1b03_36 (e : Evidence) :
    review check_5233eeaf1b03_36 e = .missing ↔ gap check_5233eeaf1b03_36 e :=
  gap_iff check_5233eeaf1b03_36 e
example : tests check_5233eeaf1b03_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对孤独症儿童关爱服务工作的领导，
加强工作
-/
def check_1cb202aeb7f6_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对孤独症儿童关爱服务工作的领导"⟩
theorem rule_1cb202aeb7f6_4 (e : Evidence) :
    review check_1cb202aeb7f6_4 e = .missing ↔ gap check_1cb202aeb7f6_4 e :=
  gap_iff check_1cb202aeb7f6_4 e
example : tests check_1cb202aeb7f6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第八条（节选）　市、县（市、区）人民政府以及有关部门应当加强孤独症儿童关爱服务的宣传教育，
加强工作
-/
def check_1cb202aeb7f6_8 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .strengthen, "孤独症儿童关爱服务的宣传教育"⟩
theorem rule_1cb202aeb7f6_8 (e : Evidence) :
    review check_1cb202aeb7f6_8 e = .missing ↔ gap check_1cb202aeb7f6_8 e :=
  gap_iff check_1cb202aeb7f6_8 e
example : tests check_1cb202aeb7f6_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十二条（节选）　市、区人民政府应当组织实施内沟河水环境综合治理，
组织实施事项
-/
def check_e0bd56d29013_12 : Rule := ⟨"市、区人民政府", .organizeImplement, "内沟河水环境综合治理"⟩
theorem rule_e0bd56d29013_12 (e : Evidence) :
    review check_e0bd56d29013_12 e = .missing ↔ gap check_e0bd56d29013_12 e :=
  gap_iff check_e0bd56d29013_12 e
example : tests check_e0bd56d29013_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对文化旅游发展工作的组织和领导，
加强工作
-/
def check_046eb2027b2f_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对文化旅游发展工作的组织和领导"⟩
theorem rule_046eb2027b2f_4 (e : Evidence) :
    review check_046eb2027b2f_4 e = .missing ↔ gap check_046eb2027b2f_4 e :=
  gap_iff check_046eb2027b2f_4 e
example : tests check_046eb2027b2f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十五条（节选）　文化旅游、工业和信息化等主管部门应当加强对工业文化旅游的组织指导和宣传推广，
加强工作
-/
def check_046eb2027b2f_15 : Rule := ⟨"文化旅游、工业和信息化等主管部门", .strengthen, "对工业文化旅游的组织指导和宣传推广"⟩
theorem rule_046eb2027b2f_15 (e : Evidence) :
    review check_046eb2027b2f_15 e = .missing ↔ gap check_046eb2027b2f_15 e :=
  gap_iff check_046eb2027b2f_15 e
example : tests check_046eb2027b2f_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织编制城镇污水处理设施及其配套管网建设规划，
组织活动
-/
def check_4a1070bdf27d_21 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制城镇污水处理设施及其配套管网建设规划"⟩
theorem rule_4a1070bdf27d_21 (e : Evidence) :
    review check_4a1070bdf27d_21 e = .missing ↔ gap check_4a1070bdf27d_21 e :=
  gap_iff check_4a1070bdf27d_21 e
example : tests check_4a1070bdf27d_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强对流域水产养殖的管理，
加强工作
-/
def check_4a1070bdf27d_24 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对流域水产养殖的管理"⟩
theorem rule_4a1070bdf27d_24 (e : Evidence) :
    review check_4a1070bdf27d_24 e = .missing ↔ gap check_4a1070bdf27d_24 e :=
  gap_iff check_4a1070bdf27d_24 e
example : tests check_4a1070bdf27d_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强社会信用体系建设宣传，
加强工作
-/
def check_c3f7e276aea0_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "社会信用体系建设宣传"⟩
theorem rule_c3f7e276aea0_7 (e : Evidence) :
    review check_c3f7e276aea0_7 e = .missing ↔ gap check_c3f7e276aea0_7 e :=
  gap_iff check_c3f7e276aea0_7 e
example : tests check_c3f7e276aea0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十一条（节选）　人民法院、人民检察院应当加强司法公信建设，
加强工作
-/
def check_c3f7e276aea0_31 : Rule := ⟨"人民法院、人民检察院", .strengthen, "司法公信建设"⟩
theorem rule_c3f7e276aea0_31 (e : Evidence) :
    review check_c3f7e276aea0_31 e = .missing ↔ gap check_c3f7e276aea0_31 e :=
  gap_iff check_c3f7e276aea0_31 e
example : tests check_c3f7e276aea0_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
