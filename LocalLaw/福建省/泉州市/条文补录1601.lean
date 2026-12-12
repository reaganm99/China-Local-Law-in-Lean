import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第六条（节选）　市、遗产点所在县（市、区）人民政府应当建立泉州世界遗产保护管理协调机制，
建立或设立事项
-/
def check_706626cb4662_6 : Rule := ⟨.establish, "市、遗产点所在县（市、区）人民政府", "泉州世界遗产保护管理协调机制"⟩
theorem rule_706626cb4662_6 (e : Evidence) :
    review check_706626cb4662_6 e = .missing ↔ gap check_706626cb4662_6 e :=
  gap_iff check_706626cb4662_6 e
example : tests check_706626cb4662_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第七条（节选）　市、遗产点所在县（市、区）人民政府应当将泉州世界遗产保护管理所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_706626cb4662_7 : Rule := ⟨.includeIn "本级财政预算", "市、遗产点所在县（市、区）人民政府", "泉州世界遗产保护管理所需经费"⟩
theorem rule_706626cb4662_7 (e : Evidence) :
    review check_706626cb4662_7 e = .missing ↔ gap check_706626cb4662_7 e :=
  gap_iff check_706626cb4662_7 e
example : tests check_706626cb4662_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全技术、土地、人力资源、数据、资本等各类资源要素公平配置机制，
建立与健全事项
-/
def check_57af5347c9e1_10 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "技术、土地、人力资源、数据、资本等各类资源要素公平配置机制"⟩
theorem rule_57af5347c9e1_10 (e : Evidence) :
    review check_57af5347c9e1_10 e = .missing ↔ gap check_57af5347c9e1_10 e :=
  gap_iff check_57af5347c9e1_10 e
example : tests check_57af5347c9e1_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当健全华人华侨、台港澳同胞和在外泉州籍企业家联系服务机制，
健全或完善事项
-/
def check_57af5347c9e1_17 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "华人华侨、台港澳同胞和在外泉州籍企业家联系服务机制"⟩
theorem rule_57af5347c9e1_17 (e : Evidence) :
    review check_57af5347c9e1_17 e = .missing ↔ gap check_57af5347c9e1_17 e :=
  gap_iff check_57af5347c9e1_17 e
example : tests check_57af5347c9e1_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其地方金融管理、财政等有关部门应当健全政府资金引导、社会资本参与的覆盖产业投资、创业投资的政府投资基金体系，
健全或完善事项
-/
def check_57af5347c9e1_36 : Rule := ⟨.improve, "市、县（市、区）人民政府及其地方金融管理、财政等有关部门", "政府资金引导、社会资本参与的覆盖产业投资、创业投资的政府投资基金体系"⟩
theorem rule_57af5347c9e1_36 (e : Evidence) :
    review check_57af5347c9e1_36 e = .missing ↔ gap check_57af5347c9e1_36 e :=
  gap_iff check_57af5347c9e1_36 e
example : tests check_57af5347c9e1_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当建立常态化跨县域交流机制，
建立或设立事项
-/
def check_57af5347c9e1_38 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "常态化跨县域交流机制"⟩
theorem rule_57af5347c9e1_38 (e : Evidence) :
    review check_57af5347c9e1_38 e = .missing ↔ gap check_57af5347c9e1_38 e :=
  gap_iff check_57af5347c9e1_38 e
example : tests check_57af5347c9e1_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其有关部门应当完善政企常态化沟通交流和问题解决机制，
健全或完善事项
-/
def check_57af5347c9e1_45 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "政企常态化沟通交流和问题解决机制"⟩
theorem rule_57af5347c9e1_45 (e : Evidence) :
    review check_57af5347c9e1_45 e = .missing ↔ gap check_57af5347c9e1_45 e :=
  gap_iff check_57af5347c9e1_45 e
example : tests check_57af5347c9e1_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十七条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全惠企政策兑现机制，
建立与健全事项
-/
def check_57af5347c9e1_47 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "惠企政策兑现机制"⟩
theorem rule_57af5347c9e1_47 (e : Evidence) :
    review check_57af5347c9e1_47 e = .missing ↔ gap check_57af5347c9e1_47 e :=
  gap_iff check_57af5347c9e1_47 e
example : tests check_57af5347c9e1_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第五十条（节选）　公安、市场监督管理、网信等有关部门应当建立健全涉企侵权快速协同响应机制，
建立与健全事项
-/
def check_57af5347c9e1_50 : Rule := ⟨.both, "公安、市场监督管理、网信等有关部门", "涉企侵权快速协同响应机制"⟩
theorem rule_57af5347c9e1_50 (e : Evidence) :
    review check_57af5347c9e1_50 e = .missing ↔ gap check_57af5347c9e1_50 e :=
  gap_iff check_57af5347c9e1_50 e
example : tests check_57af5347c9e1_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第五十二条（节选）　市、县（市、区）人民政府及其有关部门应当健全企业救治与退出机制，
健全或完善事项
-/
def check_57af5347c9e1_52 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "企业救治与退出机制"⟩
theorem rule_57af5347c9e1_52 (e : Evidence) :
    review check_57af5347c9e1_52 e = .missing ↔ gap check_57af5347c9e1_52 e :=
  gap_iff check_57af5347c9e1_52 e
example : tests check_57af5347c9e1_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当建立健全国家工作人员担当作为激励机制，
建立与健全事项
-/
def check_57af5347c9e1_53 : Rule := ⟨.both, "市、县（市、区）人民政府", "国家工作人员担当作为激励机制"⟩
theorem rule_57af5347c9e1_53 (e : Evidence) :
    review check_57af5347c9e1_53 e = .missing ↔ gap check_57af5347c9e1_53 e :=
  gap_iff check_57af5347c9e1_53 e
example : tests check_57af5347c9e1_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当建立健全监督、评估机制，
建立与健全事项
-/
def check_57af5347c9e1_55 : Rule := ⟨.both, "市、县（市、区）人民政府", "监督、评估机制"⟩
theorem rule_57af5347c9e1_55 (e : Evidence) :
    review check_57af5347c9e1_55 e = .missing ↔ gap check_57af5347c9e1_55 e :=
  gap_iff check_57af5347c9e1_55 e
example : tests check_57af5347c9e1_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第七条（节选）　市、县（市、区）人民政府应当将华侨历史遗存保护所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_498a603c3610_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "华侨历史遗存保护所需经费"⟩
theorem rule_498a603c3610_7 (e : Evidence) :
    review check_498a603c3610_7 e = .missing ↔ gap check_498a603c3610_7 e :=
  gap_iff check_498a603c3610_7 e
example : tests check_498a603c3610_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当将华侨历史遗存的保护利用纳入宣传教育、文化旅游、乡村振兴等规划，
纳入或列入事项
-/
def check_498a603c3610_24 : Rule := ⟨.includeIn "宣传教育、文化旅游、乡村振兴等规划", "市、县（市、区）人民政府及其有关部门", "华侨历史遗存的保护利用"⟩
theorem rule_498a603c3610_24 (e : Evidence) :
    review check_498a603c3610_24 e = .missing ↔ gap check_498a603c3610_24 e :=
  gap_iff check_498a603c3610_24 e
example : tests check_498a603c3610_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立历史文化名城保护的资金保障机制，
建立或设立事项
-/
def check_5233eeaf1b03_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "历史文化名城保护的资金保障机制"⟩
theorem rule_5233eeaf1b03_6 (e : Evidence) :
    review check_5233eeaf1b03_6 e = .missing ↔ gap check_5233eeaf1b03_6 e :=
  gap_iff check_5233eeaf1b03_6 e
example : tests check_5233eeaf1b03_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当将孤独症儿童关爱服务工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_1cb202aeb7f6_22 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "孤独症儿童关爱服务工作所需经费"⟩
theorem rule_1cb202aeb7f6_22 (e : Evidence) :
    review check_1cb202aeb7f6_22 e = .missing ↔ gap check_1cb202aeb7f6_22 e :=
  gap_iff check_1cb202aeb7f6_22 e
example : tests check_1cb202aeb7f6_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第四条（节选）　市、区人民政府应当将内沟河保护管理纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e0bd56d29013_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "内沟河保护管理"⟩
theorem rule_e0bd56d29013_4 (e : Evidence) :
    review check_e0bd56d29013_4 e = .missing ↔ gap check_e0bd56d29013_4 e :=
  gap_iff check_e0bd56d29013_4 e
example : tests check_e0bd56d29013_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十五条（节选）　市、区内沟河行政主管部门、管理责任单位应当制定内沟河防洪排涝应急预案。
制定文件
-/
def check_e0bd56d29013_25 : Rule := ⟨.formulate, "市、区内沟河行政主管部门、管理责任单位", "内沟河防洪排涝应急预案"⟩
theorem rule_e0bd56d29013_25 (e : Evidence) :
    review check_e0bd56d29013_25 e = .missing ↔ gap check_e0bd56d29013_25 e :=
  gap_iff check_e0bd56d29013_25 e
example : tests check_e0bd56d29013_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当完善文化旅游公共服务体系，
健全或完善事项
-/
def check_046eb2027b2f_29 : Rule := ⟨.improve, "市、县（市、区）人民政府", "文化旅游公共服务体系"⟩
theorem rule_046eb2027b2f_29 (e : Evidence) :
    review check_046eb2027b2f_29 e = .missing ↔ gap check_046eb2027b2f_29 e :=
  gap_iff check_046eb2027b2f_29 e
example : tests check_046eb2027b2f_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第三十条（节选）　市、县（市、区）人民政府应当完善文化旅游信息共享和发布机制，
健全或完善事项
-/
def check_046eb2027b2f_30 : Rule := ⟨.improve, "市、县（市、区）人民政府", "文化旅游信息共享和发布机制"⟩
theorem rule_046eb2027b2f_30 (e : Evidence) :
    review check_046eb2027b2f_30 e = .missing ↔ gap check_046eb2027b2f_30 e :=
  gap_iff check_046eb2027b2f_30 e
example : tests check_046eb2027b2f_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将晋江、洛阳江流域水生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4a1070bdf27d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "晋江、洛阳江流域水生态环境保护工作"⟩
theorem rule_4a1070bdf27d_4 (e : Evidence) :
    review check_4a1070bdf27d_4 e = .missing ↔ gap check_4a1070bdf27d_4 e :=
  gap_iff check_4a1070bdf27d_4 e
example : tests check_4a1070bdf27d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第五条（节选）　街道办事处（乡镇人民政府）应当将停车纳入网格化管理，
纳入或列入事项
-/
def check_e27151783690_5 : Rule := ⟨.includeIn "网格化管理", "街道办事处（乡镇人民政府）", "停车"⟩
theorem rule_e27151783690_5 (e : Evidence) :
    review check_e27151783690_5 e = .missing ↔ gap check_e27151783690_5 e :=
  gap_iff check_e27151783690_5 e
example : tests check_e27151783690_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第三十六条（节选）　政府举办的大型活动，公安机关交通管理部门应当制定机动车停放及疏导方案；
制定文件
-/
def check_e27151783690_36 : Rule := ⟨.formulate, "政府举办的大型活动，公安机关交通管理部门", "机动车停放及疏导方案"⟩
theorem rule_e27151783690_36 (e : Evidence) :
    review check_e27151783690_36 e = .missing ↔ gap check_e27151783690_36 e :=
  gap_iff check_e27151783690_36 e
example : tests check_e27151783690_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四条（节选）　市、县（市、区）人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c3f7e276aea0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "社会信用体系建设"⟩
theorem rule_c3f7e276aea0_4 (e : Evidence) :
    review check_c3f7e276aea0_4 e = .missing ↔ gap check_c3f7e276aea0_4 e :=
  gap_iff check_c3f7e276aea0_4 e
example : tests check_c3f7e276aea0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
