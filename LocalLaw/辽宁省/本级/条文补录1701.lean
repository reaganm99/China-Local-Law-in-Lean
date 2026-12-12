import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第十三条（节选）　省人民政府及沿海经济带的各市人民政府应当加强对沿海经济带产业发展的宏观调控与布局，
加强工作
-/
def check_0021bdbda01c_13 : Rule := ⟨"省人民政府及沿海经济带的各市人民政府", .strengthen, "对沿海经济带产业发展的宏观调控与布局"⟩
theorem rule_0021bdbda01c_13 (e : Evidence) :
    review check_0021bdbda01c_13 e = .missing ↔ gap check_0021bdbda01c_13 e :=
  gap_iff check_0021bdbda01c_13 e
example : tests check_0021bdbda01c_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第二十三条（节选）　学校应当组织教师至少每两年进行一次身体健康检查，
组织活动
-/
def check_97cce4475a5f_23 : Rule := ⟨"学校", .organize, "教师至少每两年进行一次身体健康检查"⟩
theorem rule_97cce4475a5f_23 (e : Evidence) :
    review check_97cce4475a5f_23 e = .missing ↔ gap check_97cce4475a5f_23 e :=
  gap_iff check_97cce4475a5f_23 e
example : tests check_97cce4475a5f_23 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第二十九条（节选）　省、市、县人民政府应当加强对历史文化名镇名村、传统村落以及民居、古树名木、历史建筑、地名文化和乡村风貌等保护，
加强工作
-/
def check_eb0bbe4c8b6d_29 : Rule := ⟨"省、市、县人民政府", .strengthen, "对历史文化名镇名村、传统村落以及民居、古树名木、历史建筑、地名文化和乡村风貌等保护"⟩
theorem rule_eb0bbe4c8b6d_29 (e : Evidence) :
    review check_eb0bbe4c8b6d_29 e = .missing ↔ gap check_eb0bbe4c8b6d_29 e :=
  gap_iff check_eb0bbe4c8b6d_29 e
example : tests check_eb0bbe4c8b6d_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第三十三条（节选）　省、市、县人民政府及有关部门应当加强农村住房建设管理和服务，
加强工作
-/
def check_eb0bbe4c8b6d_33 : Rule := ⟨"省、市、县人民政府及有关部门", .strengthen, "农村住房建设管理和服务"⟩
theorem rule_eb0bbe4c8b6d_33 (e : Evidence) :
    review check_eb0bbe4c8b6d_33 e = .missing ↔ gap check_eb0bbe4c8b6d_33 e :=
  gap_iff check_eb0bbe4c8b6d_33 e
example : tests check_eb0bbe4c8b6d_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第六条（节选）　行业协会、商会等社会组织应当加强行业自律，
加强工作
-/
def check_53e4e1419acc_6 : Rule := ⟨"行业协会、商会等社会组织", .strengthen, "行业自律"⟩
theorem rule_53e4e1419acc_6 (e : Evidence) :
    review check_53e4e1419acc_6 e = .missing ↔ gap check_53e4e1419acc_6 e :=
  gap_iff check_53e4e1419acc_6 e
example : tests check_53e4e1419acc_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十八条（节选）　各级机关和有关部门、单位应当加强对优化营商环境的宣传，
加强工作
-/
def check_40647c718fb4_48 : Rule := ⟨"各级机关和有关部门、单位", .strengthen, "对优化营商环境的宣传"⟩
theorem rule_40647c718fb4_48 (e : Evidence) :
    review check_40647c718fb4_48 e = .missing ↔ gap check_40647c718fb4_48 e :=
  gap_iff check_40647c718fb4_48 e
example : tests check_40647c718fb4_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十三条（节选）　省、市、县人民政府及其有关部门应当加强企业家队伍培育，
加强工作
-/
def check_40647c718fb4_53 : Rule := ⟨"省、市、县人民政府及其有关部门", .strengthen, "企业家队伍培育"⟩
theorem rule_40647c718fb4_53 (e : Evidence) :
    review check_40647c718fb4_53 e = .missing ↔ gap check_40647c718fb4_53 e :=
  gap_iff check_40647c718fb4_53 e
example : tests check_40647c718fb4_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十八条（节选）　政府有关部门应当加强对出租车、饭店、宾馆以及旅游市场等对外窗口服务行业管理，
加强工作
-/
def check_40647c718fb4_58 : Rule := ⟨"政府有关部门", .strengthen, "对出租车、饭店、宾馆以及旅游市场等对外窗口服务行业管理"⟩
theorem rule_40647c718fb4_58 (e : Evidence) :
    review check_40647c718fb4_58 e = .missing ↔ gap check_40647c718fb4_58 e :=
  gap_iff check_40647c718fb4_58 e
example : tests check_40647c718fb4_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第五条（节选）　省、市、县人民政府应当加强对全民健身工作的领导，
加强工作
-/
def check_8524f5f043c9_5 : Rule := ⟨"省、市、县人民政府", .strengthen, "对全民健身工作的领导"⟩
theorem rule_8524f5f043c9_5 (e : Evidence) :
    review check_8524f5f043c9_5 e = .missing ↔ gap check_8524f5f043c9_5 e :=
  gap_iff check_8524f5f043c9_5 e
example : tests check_8524f5f043c9_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第十三条（节选）　国家机关、企业事业单位、社会团体和其他组织应当组织本单位人员每天定时开展工间（前）操和业余健身活动。
组织活动
-/
def check_8524f5f043c9_13 : Rule := ⟨"国家机关、企业事业单位、社会团体和其他组织", .organize, "本单位人员每天定时开展工间（前）操和业余健身活动"⟩
theorem rule_8524f5f043c9_13 (e : Evidence) :
    review check_8524f5f043c9_13 e = .missing ↔ gap check_8524f5f043c9_13 e :=
  gap_iff check_8524f5f043c9_13 e
example : tests check_8524f5f043c9_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十六条（节选）　省、市、县人民政府负责妇女儿童工作的机构应当组织公安、民政、司法行政、教育行政等有关部门会同人民法院、人民检察院和工会、共产主义青年团、妇女联合会、残疾人联合会等有关群团组织，
组织活动
-/
def check_d7cc887e46a1_16 : Rule := ⟨"省、市、县人民政府负责妇女儿童工作的机构", .organize, "公安、民政、司法行政、教育行政等有关部门会同人民法院、人民检察院和工会、共产主义青年团、妇女联合会、残疾人联合会等有关群团组织"⟩
theorem rule_d7cc887e46a1_16 (e : Evidence) :
    review check_d7cc887e46a1_16 e = .missing ↔ gap check_d7cc887e46a1_16 e :=
  gap_iff check_d7cc887e46a1_16 e
example : tests check_d7cc887e46a1_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第六条（节选）　省、市、县人民政府应当加强反走私综合治理宣传教育工作，
加强工作
-/
def check_cbac84cf4eac_6 : Rule := ⟨"省、市、县人民政府", .strengthen, "反走私综合治理宣传教育工作"⟩
theorem rule_cbac84cf4eac_6 (e : Evidence) :
    review check_cbac84cf4eac_6 e = .missing ↔ gap check_cbac84cf4eac_6 e :=
  gap_iff check_cbac84cf4eac_6 e
example : tests check_cbac84cf4eac_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第九条（节选）　学校应当开展生活垃圾分类以及其他固体废物污染环境防治知识普及和教育。
开展活动
-/
def check_4ccffeecb6d9_9 : Rule := ⟨"学校", .conduct, "生活垃圾分类以及其他固体废物污染环境防治知识普及和教育"⟩
theorem rule_4ccffeecb6d9_9 (e : Evidence) :
    review check_4ccffeecb6d9_9 e = .missing ↔ gap check_4ccffeecb6d9_9 e :=
  gap_iff check_4ccffeecb6d9_9 e
example : tests check_4ccffeecb6d9_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十九条（节选）　省、市、县人民政府有关部门应当加强对生活垃圾填埋场和焚烧厂的监督管理。
加强工作
-/
def check_4ccffeecb6d9_29 : Rule := ⟨"省、市、县人民政府有关部门", .strengthen, "对生活垃圾填埋场和焚烧厂的监督管理"⟩
theorem rule_4ccffeecb6d9_29 (e : Evidence) :
    review check_4ccffeecb6d9_29 e = .missing ↔ gap check_4ccffeecb6d9_29 e :=
  gap_iff check_4ccffeecb6d9_29 e
example : tests check_4ccffeecb6d9_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十八条（节选）　省、市、县人民政府及其有关部门应当组织建立健全塑料污染治理体系，
组织活动
-/
def check_4ccffeecb6d9_48 : Rule := ⟨"省、市、县人民政府及其有关部门", .organize, "建立健全塑料污染治理体系"⟩
theorem rule_4ccffeecb6d9_48 (e : Evidence) :
    review check_4ccffeecb6d9_48 e = .missing ↔ gap check_4ccffeecb6d9_48 e :=
  gap_iff check_4ccffeecb6d9_48 e
example : tests check_4ccffeecb6d9_48 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第九条（节选）　省、市、县人民政府及其有关部门应当组织开展多种形式的宣传活动，
组织开展活动
-/
def check_94644be9d427_9 : Rule := ⟨"省、市、县人民政府及其有关部门", .organizeConduct, "多种形式的宣传活动"⟩
theorem rule_94644be9d427_9 (e : Evidence) :
    review check_94644be9d427_9 e = .missing ↔ gap check_94644be9d427_9 e :=
  gap_iff check_94644be9d427_9 e
example : tests check_94644be9d427_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三十七条（节选）　城镇绿化行政主管部门和镇人民政府应当加强城镇绿化资源调查，
加强工作
-/
def check_6dc80aa549da_37 : Rule := ⟨"城镇绿化行政主管部门和镇人民政府", .strengthen, "城镇绿化资源调查"⟩
theorem rule_6dc80aa549da_37 (e : Evidence) :
    review check_6dc80aa549da_37 e = .missing ↔ gap check_6dc80aa549da_37 e :=
  gap_iff check_6dc80aa549da_37 e
example : tests check_6dc80aa549da_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第五条（节选）　省和水源所在地的市、县人民政府应当加强本行政区域内水源保护工作的统一领导，
加强工作
-/
def check_0d76753d5ac8_5 : Rule := ⟨"省和水源所在地的市、县人民政府", .strengthen, "本行政区域内水源保护工作的统一领导"⟩
theorem rule_0d76753d5ac8_5 (e : Evidence) :
    review check_0d76753d5ac8_5 e = .missing ↔ gap check_0d76753d5ac8_5 e :=
  gap_iff check_0d76753d5ac8_5 e
example : tests check_0d76753d5ac8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十三条（节选）　二级保护区及准保护区所在地的市、县人民政府应当加强城乡环境综合整治，
加强工作
-/
def check_0d76753d5ac8_13 : Rule := ⟨"二级保护区及准保护区所在地的市、县人民政府", .strengthen, "城乡环境综合整治"⟩
theorem rule_0d76753d5ac8_13 (e : Evidence) :
    review check_0d76753d5ac8_13 e = .missing ↔ gap check_0d76753d5ac8_13 e :=
  gap_iff check_0d76753d5ac8_13 e
example : tests check_0d76753d5ac8_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十四条（节选）　省、市人民政府应当加强应用场景建设总体规划，
加强工作
-/
def check_7cf02a14d973_44 : Rule := ⟨"省、市人民政府", .strengthen, "应用场景建设总体规划"⟩
theorem rule_7cf02a14d973_44 (e : Evidence) :
    review check_7cf02a14d973_44 e = .missing ↔ gap check_7cf02a14d973_44 e :=
  gap_iff check_7cf02a14d973_44 e
example : tests check_7cf02a14d973_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十条（节选）　居民委员会、村民委员会应当加强对居民、村民的宣传教育工作，
加强工作
-/
def check_c35d5f74b45e_50 : Rule := ⟨"居民委员会、村民委员会", .strengthen, "对居民、村民的宣传教育工作"⟩
theorem rule_c35d5f74b45e_50 (e : Evidence) :
    review check_c35d5f74b45e_50 e = .missing ↔ gap check_c35d5f74b45e_50 e :=
  gap_iff check_c35d5f74b45e_50 e
example : tests check_c35d5f74b45e_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十条（节选）　宗教事务部门应当加强对互联网宗教信息服务的日常指导、监督、检查，
加强工作
-/
def check_882c7199b59d_30 : Rule := ⟨"宗教事务部门", .strengthen, "对互联网宗教信息服务的日常指导、监督、检查"⟩
theorem rule_882c7199b59d_30 (e : Evidence) :
    review check_882c7199b59d_30 e = .missing ↔ gap check_882c7199b59d_30 e :=
  gap_iff check_882c7199b59d_30 e
example : tests check_882c7199b59d_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十七条（节选）　自然资源主管部门应当加强信息化建设，
加强工作
-/
def check_95eea9813571_27 : Rule := ⟨"自然资源主管部门", .strengthen, "信息化建设"⟩
theorem rule_95eea9813571_27 (e : Evidence) :
    review check_95eea9813571_27 e = .missing ↔ gap check_95eea9813571_27 e :=
  gap_iff check_95eea9813571_27 e
example : tests check_95eea9813571_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十三条（节选）　省、市、县人民政府监察机关应当加强对城乡规划主管部门及其他有关部门遵守和执行城乡规划法律、法规情况的检查；
加强工作
-/
def check_13dc0411ae5a_43 : Rule := ⟨"省、市、县人民政府监察机关", .strengthen, "对城乡规划主管部门及其他有关部门遵守和执行城乡规划法律、法规情况的检查"⟩
theorem rule_13dc0411ae5a_43 (e : Evidence) :
    review check_13dc0411ae5a_43 e = .missing ↔ gap check_13dc0411ae5a_43 e :=
  gap_iff check_13dc0411ae5a_43 e
example : tests check_13dc0411ae5a_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第七条（节选）　教育行政部门和学校应当加强男女平等教育；
加强工作
-/
def check_41c4ef9adeeb_7 : Rule := ⟨"教育行政部门和学校", .strengthen, "男女平等教育"⟩
theorem rule_41c4ef9adeeb_7 (e : Evidence) :
    review check_41c4ef9adeeb_7 e = .missing ↔ gap check_41c4ef9adeeb_7 e :=
  gap_iff check_41c4ef9adeeb_7 e
example : tests check_41c4ef9adeeb_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十三条（节选）　省、市、县人民政府应当加强公办幼儿园和托儿所的建设，
加强工作
-/
def check_af323d6bc0c2_13 : Rule := ⟨"省、市、县人民政府", .strengthen, "公办幼儿园和托儿所的建设"⟩
theorem rule_af323d6bc0c2_13 (e : Evidence) :
    review check_af323d6bc0c2_13 e = .missing ↔ gap check_af323d6bc0c2_13 e :=
  gap_iff check_af323d6bc0c2_13 e
example : tests check_af323d6bc0c2_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第四条（节选）　财政、审计等部门应当加强对残疾人事业各项资金使用情况的监督。
加强工作
-/
def check_2bc7a145b9b5_4 : Rule := ⟨"财政、审计等部门", .strengthen, "对残疾人事业各项资金使用情况的监督"⟩
theorem rule_2bc7a145b9b5_4 (e : Evidence) :
    review check_2bc7a145b9b5_4 e = .missing ↔ gap check_2bc7a145b9b5_4 e :=
  gap_iff check_2bc7a145b9b5_4 e
example : tests check_2bc7a145b9b5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十九条（节选）　省、市体育部门应当加强民族体育队伍和体育设施建设，
加强工作
-/
def check_4d8ffbd0de34_29 : Rule := ⟨"省、市体育部门", .strengthen, "民族体育队伍和体育设施建设"⟩
theorem rule_4d8ffbd0de34_29 (e : Evidence) :
    review check_4d8ffbd0de34_29 e = .missing ↔ gap check_4d8ffbd0de34_29 e :=
  gap_iff check_4d8ffbd0de34_29 e
example : tests check_4d8ffbd0de34_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三条（节选）　矿山企业必须加强安全管理，
加强工作
-/
def check_8b7aaf407bf8_3 : Rule := ⟨"矿山企业", .strengthen, "安全管理"⟩
theorem rule_8b7aaf407bf8_3 (e : Evidence) :
    review check_8b7aaf407bf8_3 e = .missing ↔ gap check_8b7aaf407bf8_3 e :=
  gap_iff check_8b7aaf407bf8_3 e
example : tests check_8b7aaf407bf8_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第十八条（节选）　中介组织应当加强对从业人员的教育、培训和管理，
加强工作
-/
def check_08781e342b86_18 : Rule := ⟨"中介组织", .strengthen, "对从业人员的教育、培训和管理"⟩
theorem rule_08781e342b86_18 (e : Evidence) :
    review check_08781e342b86_18 e = .missing ↔ gap check_08781e342b86_18 e :=
  gap_iff check_08781e342b86_18 e
example : tests check_08781e342b86_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十六条（节选）　开发区所在地市、县人民政府应当加强对开发区债务的举借、使用和管理情况的监督。
加强工作
-/
def check_520b224087ac_26 : Rule := ⟨"开发区所在地市、县人民政府", .strengthen, "对开发区债务的举借、使用和管理情况的监督"⟩
theorem rule_520b224087ac_26 (e : Evidence) :
    review check_520b224087ac_26 e = .missing ↔ gap check_520b224087ac_26 e :=
  gap_iff check_520b224087ac_26 e
example : tests check_520b224087ac_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十五条（节选）　省、市、县人民政府应当加强气象观测站等监测设施的建设和维护管理，
加强工作
-/
def check_bb2b6795256d_15 : Rule := ⟨"省、市、县人民政府", .strengthen, "气象观测站等监测设施的建设和维护管理"⟩
theorem rule_bb2b6795256d_15 (e : Evidence) :
    review check_bb2b6795256d_15 e = .missing ↔ gap check_bb2b6795256d_15 e :=
  gap_iff check_bb2b6795256d_15 e
example : tests check_bb2b6795256d_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十一条（节选）　省、市、县人民政府及其有关部门应当加强农村偏远地区气象灾害预警信息传播设施建设和运行保障，
加强工作
-/
def check_bb2b6795256d_21 : Rule := ⟨"省、市、县人民政府及其有关部门", .strengthen, "农村偏远地区气象灾害预警信息传播设施建设和运行保障"⟩
theorem rule_bb2b6795256d_21 (e : Evidence) :
    review check_bb2b6795256d_21 e = .missing ↔ gap check_bb2b6795256d_21 e :=
  gap_iff check_bb2b6795256d_21 e
example : tests check_bb2b6795256d_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十六条（节选）　水行政主管部门应当开展水土保持日常监督检查，
开展活动
-/
def check_f7223c0aa50d_36 : Rule := ⟨"水行政主管部门", .conduct, "水土保持日常监督检查"⟩
theorem rule_f7223c0aa50d_36 (e : Evidence) :
    review check_f7223c0aa50d_36 e = .missing ↔ gap check_f7223c0aa50d_36 e :=
  gap_iff check_f7223c0aa50d_36 e
example : tests check_f7223c0aa50d_36 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第五条（节选）　省、市、县人民政府应当加强水文现代化设施建设和水文队伍建设，
加强工作
-/
def check_5448d1d67fce_5 : Rule := ⟨"省、市、县人民政府", .strengthen, "水文现代化设施建设和水文队伍建设"⟩
theorem rule_5448d1d67fce_5 (e : Evidence) :
    review check_5448d1d67fce_5 e = .missing ↔ gap check_5448d1d67fce_5 e :=
  gap_iff check_5448d1d67fce_5 e
example : tests check_5448d1d67fce_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第七条（节选）　省、市、县人民政府及其有关部门应当加强河道保护、整治和利用的宣传教育，
加强工作
-/
def check_5f86fcfe0080_7 : Rule := ⟨"省、市、县人民政府及其有关部门", .strengthen, "河道保护、整治和利用的宣传教育"⟩
theorem rule_5f86fcfe0080_7 (e : Evidence) :
    review check_5f86fcfe0080_7 e = .missing ↔ gap check_5f86fcfe0080_7 e :=
  gap_iff check_5f86fcfe0080_7 e
example : tests check_5f86fcfe0080_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第十八条（节选）　省、市、县、乡人民政府及有关部门应当加强工矿企业污染治理、城镇生活污水处理、畜禽养殖治理、乡村垃圾治理等，
加强工作
-/
def check_a4039624d036_18 : Rule := ⟨"省、市、县、乡人民政府及有关部门", .strengthen, "工矿企业污染治理、城镇生活污水处理、畜禽养殖治理、乡村垃圾治理等"⟩
theorem rule_a4039624d036_18 (e : Evidence) :
    review check_a4039624d036_18 e = .missing ↔ gap check_a4039624d036_18 e :=
  gap_iff check_a4039624d036_18 e
example : tests check_a4039624d036_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十二条（节选）　公安、民政、农业农村、人力资源社会保障、司法行政等部门应当加强对流动人口、进城务工人员、农村留守人员、失业人员等开展有针对性的法治宣传教育，
加强工作
-/
def check_5723ff26baf8_22 : Rule := ⟨"公安、民政、农业农村、人力资源社会保障、司法行政等部门", .strengthen, "对流动人口、进城务工人员、农村留守人员、失业人员等开展有针对性的法治宣传教育"⟩
theorem rule_5723ff26baf8_22 (e : Evidence) :
    review check_5723ff26baf8_22 e = .missing ↔ gap check_5723ff26baf8_22 e :=
  gap_iff check_5723ff26baf8_22 e
example : tests check_5723ff26baf8_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第六条（节选）　省、市、县人民政府及其自然资源、新闻出版、教育、网信等有关部门应当加强对国家版图意识的宣传教育，
加强工作
-/
def check_fa85c2912a87_6 : Rule := ⟨"省、市、县人民政府及其自然资源、新闻出版、教育、网信等有关部门", .strengthen, "对国家版图意识的宣传教育"⟩
theorem rule_fa85c2912a87_6 (e : Evidence) :
    review check_fa85c2912a87_6 e = .missing ↔ gap check_fa85c2912a87_6 e :=
  gap_iff check_fa85c2912a87_6 e
example : tests check_fa85c2912a87_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十九条（节选）　消防行业组织应当加强行业自律，
加强工作
-/
def check_7de84bb45287_39 : Rule := ⟨"消防行业组织", .strengthen, "行业自律"⟩
theorem rule_7de84bb45287_39 (e : Evidence) :
    review check_7de84bb45287_39 e = .missing ↔ gap check_7de84bb45287_39 e :=
  gap_iff check_7de84bb45287_39 e
example : tests check_7de84bb45287_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五十九条（节选）　省、市、县人民政府有关部门应当加强消防安全信用监管，
加强工作
-/
def check_7de84bb45287_59 : Rule := ⟨"省、市、县人民政府有关部门", .strengthen, "消防安全信用监管"⟩
theorem rule_7de84bb45287_59 (e : Evidence) :
    review check_7de84bb45287_59 e = .missing ↔ gap check_7de84bb45287_59 e :=
  gap_iff check_7de84bb45287_59 e
example : tests check_7de84bb45287_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十六条（节选）　省、市、县人民政府应当加强湿地保护队伍建设，
加强工作
-/
def check_bf7631348d3d_36 : Rule := ⟨"省、市、县人民政府", .strengthen, "湿地保护队伍建设"⟩
theorem rule_bf7631348d3d_36 (e : Evidence) :
    review check_bf7631348d3d_36 e = .missing ↔ gap check_bf7631348d3d_36 e :=
  gap_iff check_bf7631348d3d_36 e
example : tests check_bf7631348d3d_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第六条（节选）　省、市、县人民政府及其有关部门应当组织开展生活饮用水卫生安全宣传教育，
组织开展活动
-/
def check_cbdfd8f27e8b_6 : Rule := ⟨"省、市、县人民政府及其有关部门", .organizeConduct, "生活饮用水卫生安全宣传教育"⟩
theorem rule_cbdfd8f27e8b_6 (e : Evidence) :
    review check_cbdfd8f27e8b_6 e = .missing ↔ gap check_cbdfd8f27e8b_6 e :=
  gap_iff check_cbdfd8f27e8b_6 e
example : tests check_cbdfd8f27e8b_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十六条（节选）　住房城乡建设、自然资源等部门应当加强行政审批公正监管，
加强工作
-/
def check_6eb7027b236e_16 : Rule := ⟨"住房城乡建设、自然资源等部门", .strengthen, "行政审批公正监管"⟩
theorem rule_6eb7027b236e_16 (e : Evidence) :
    review check_6eb7027b236e_16 e = .missing ↔ gap check_6eb7027b236e_16 e :=
  gap_iff check_6eb7027b236e_16 e
example : tests check_6eb7027b236e_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十七条（节选）　各级自然资源主管部门应当加强对选（洗）矿厂的监督管理，
加强工作
-/
def check_4d35f96b8c0c_37 : Rule := ⟨"各级自然资源主管部门", .strengthen, "对选（洗）矿厂的监督管理"⟩
theorem rule_4d35f96b8c0c_37 (e : Evidence) :
    review check_4d35f96b8c0c_37 e = .missing ↔ gap check_4d35f96b8c0c_37 e :=
  gap_iff check_4d35f96b8c0c_37 e
example : tests check_4d35f96b8c0c_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十七条（节选）　矿山企业应当加强尾矿、废石、废水的综合利用，
加强工作
-/
def check_df5549b40c7b_27 : Rule := ⟨"矿山企业", .strengthen, "尾矿、废石、废水的综合利用"⟩
theorem rule_df5549b40c7b_27 (e : Evidence) :
    review check_df5549b40c7b_27 e = .missing ↔ gap check_df5549b40c7b_27 e :=
  gap_iff check_df5549b40c7b_27 e
example : tests check_df5549b40c7b_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十一条（节选）　住房城乡建设、农业农村等部门应当加强对农村民用建筑节能技术的指导和服务，
加强工作
-/
def check_bed2fa4b6c06_31 : Rule := ⟨"住房城乡建设、农业农村等部门", .strengthen, "对农村民用建筑节能技术的指导和服务"⟩
theorem rule_bed2fa4b6c06_31 (e : Evidence) :
    review check_bed2fa4b6c06_31 e = .missing ↔ gap check_bed2fa4b6c06_31 e :=
  gap_iff check_bed2fa4b6c06_31 e
example : tests check_bed2fa4b6c06_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第八条（节选）　居民委员会、村民委员会应当组织开展老年人信息登记，
组织开展活动
-/
def check_02b3454c6206_8 : Rule := ⟨"居民委员会、村民委员会", .organizeConduct, "老年人信息登记"⟩
theorem rule_02b3454c6206_8 (e : Evidence) :
    review check_02b3454c6206_8 e = .missing ↔ gap check_02b3454c6206_8 e :=
  gap_iff check_02b3454c6206_8 e
example : tests check_02b3454c6206_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十七条（节选）　省、市、县人民政府民政部门应当加强对养老机构的监督和管理。
加强工作
-/
def check_02b3454c6206_27 : Rule := ⟨"省、市、县人民政府民政部门", .strengthen, "对养老机构的监督和管理"⟩
theorem rule_02b3454c6206_27 (e : Evidence) :
    review check_02b3454c6206_27 e = .missing ↔ gap check_02b3454c6206_27 e :=
  gap_iff check_02b3454c6206_27 e
example : tests check_02b3454c6206_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十七条（节选）　省、市、县人民政府及其市场监督管理等有关部门应当加强监督管理，
加强工作
-/
def check_02b3454c6206_37 : Rule := ⟨"省、市、县人民政府及其市场监督管理等有关部门", .strengthen, "监督管理"⟩
theorem rule_02b3454c6206_37 (e : Evidence) :
    review check_02b3454c6206_37 e = .missing ↔ gap check_02b3454c6206_37 e :=
  gap_iff check_02b3454c6206_37 e
example : tests check_02b3454c6206_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第五十条（节选）　各级人民政府及其文化和旅游、体育等部门以及居民委员会、村民委员会、老年人组织应当组织开展适合老年人的群众性文化、体育、旅游、娱乐活动，
组织开展活动
-/
def check_02b3454c6206_50 : Rule := ⟨"各级人民政府及其文化和旅游、体育等部门以及居民委员会、村民委员会、老年人组织", .organizeConduct, "适合老年人的群众性文化、体育、旅游、娱乐活动"⟩
theorem rule_02b3454c6206_50 (e : Evidence) :
    review check_02b3454c6206_50 e = .missing ↔ gap check_02b3454c6206_50 e :=
  gap_iff check_02b3454c6206_50 e
example : tests check_02b3454c6206_50 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十四条（节选）　职业学校应当加强生产性实习实训，
加强工作
-/
def check_b0b24fbeb586_44 : Rule := ⟨"职业学校", .strengthen, "生产性实习实训"⟩
theorem rule_b0b24fbeb586_44 (e : Evidence) :
    review check_b0b24fbeb586_44 e = .missing ↔ gap check_b0b24fbeb586_44 e :=
  gap_iff check_b0b24fbeb586_44 e
example : tests check_b0b24fbeb586_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第七条（节选）　省、市、县人民政府应当加强节约用水宣传教育，
加强工作
-/
def check_cb89febb3c18_7 : Rule := ⟨"省、市、县人民政府", .strengthen, "节约用水宣传教育"⟩
theorem rule_cb89febb3c18_7 (e : Evidence) :
    review check_cb89febb3c18_7 e = .missing ↔ gap check_cb89febb3c18_7 e :=
  gap_iff check_cb89febb3c18_7 e
example : tests check_cb89febb3c18_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十七条（节选）　省、市、县人民政府应当加强农业灌溉机井的管理，
加强工作
-/
def check_cb89febb3c18_17 : Rule := ⟨"省、市、县人民政府", .strengthen, "农业灌溉机井的管理"⟩
theorem rule_cb89febb3c18_17 (e : Evidence) :
    review check_cb89febb3c18_17 e = .missing ↔ gap check_cb89febb3c18_17 e :=
  gap_iff check_cb89febb3c18_17 e
example : tests check_cb89febb3c18_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十九条（节选）　省、市、县人民政府应当组织水行政主管部门和住房城乡建设、发展改革、工业和信息化、农业等部门，
组织活动
-/
def check_cb89febb3c18_29 : Rule := ⟨"省、市、县人民政府", .organize, "水行政主管部门和住房城乡建设、发展改革、工业和信息化、农业等部门"⟩
theorem rule_cb89febb3c18_29 (e : Evidence) :
    review check_cb89febb3c18_29 e = .missing ↔ gap check_cb89febb3c18_29 e :=
  gap_iff check_cb89febb3c18_29 e
example : tests check_cb89febb3c18_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第八条（节选）　省人民政府应当组织编制全省统一的中介服务事项清单，
组织活动
-/
def check_01a393f85d34_8 : Rule := ⟨"省人民政府", .organize, "编制全省统一的中介服务事项清单"⟩
theorem rule_01a393f85d34_8 (e : Evidence) :
    review check_01a393f85d34_8 e = .missing ↔ gap check_01a393f85d34_8 e :=
  gap_iff check_01a393f85d34_8 e
example : tests check_01a393f85d34_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第七条（节选）　省和边境、沿海地区市、县人民政府和相关部门应当加强边防相关法律法规普法宣传教育，
加强工作
-/
def check_3f707828146f_7 : Rule := ⟨"省和边境、沿海地区市、县人民政府和相关部门", .strengthen, "边防相关法律法规普法宣传教育"⟩
theorem rule_3f707828146f_7 (e : Evidence) :
    review check_3f707828146f_7 e = .missing ↔ gap check_3f707828146f_7 e :=
  gap_iff check_3f707828146f_7 e
example : tests check_3f707828146f_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第九条（节选）　铁路运输企业应当加强对铁路沿线环境安全的管理，
加强工作
-/
def check_6c13638bc8ac_9 : Rule := ⟨"铁路运输企业", .strengthen, "对铁路沿线环境安全的管理"⟩
theorem rule_6c13638bc8ac_9 (e : Evidence) :
    review check_6c13638bc8ac_9 e = .missing ↔ gap check_6c13638bc8ac_9 e :=
  gap_iff check_6c13638bc8ac_9 e
example : tests check_6c13638bc8ac_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十四条（节选）　沙化土地所在地区的各级人民政府应当组织实施防沙治沙、退耕还林还草、三北防护林、天然林保护、草原沙化防治、草原植被恢复与建设、小流域综合治理、扶贫开发、农业综合开发、生态移民等重点工程和项目，
组织实施事项
-/
def check_d260a09f575a_24 : Rule := ⟨"沙化土地所在地区的各级人民政府", .organizeImplement, "防沙治沙、退耕还林还草、三北防护林、天然林保护、草原沙化防治、草原植被恢复与建设、小流域综合治理、扶贫开发、农业综合开发、生态移民等重点工程和项目"⟩
theorem rule_d260a09f575a_24 (e : Evidence) :
    review check_d260a09f575a_24 e = .missing ↔ gap check_d260a09f575a_24 e :=
  gap_iff check_d260a09f575a_24 e
example : tests check_d260a09f575a_24 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第八条（节选）　网络信息管理部门应当加强金融舆情监测和舆论引导，
加强工作
-/
def check_319c27a2b260_8 : Rule := ⟨"网络信息管理部门", .strengthen, "金融舆情监测和舆论引导"⟩
theorem rule_319c27a2b260_8 (e : Evidence) :
    review check_319c27a2b260_8 e = .missing ↔ gap check_319c27a2b260_8 e :=
  gap_iff check_319c27a2b260_8 e
example : tests check_319c27a2b260_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第五条（节选）　省、市、县人民政府应当组织开展防震减灾知识宣传教育、应急救助知识的普及和地震应急救援演练工作，
组织开展活动
-/
def check_9b485d3d8e26_5 : Rule := ⟨"省、市、县人民政府", .organizeConduct, "防震减灾知识宣传教育、应急救助知识的普及和地震应急救援演练工作"⟩
theorem rule_9b485d3d8e26_5 (e : Evidence) :
    review check_9b485d3d8e26_5 e = .missing ↔ gap check_9b485d3d8e26_5 e :=
  gap_iff check_9b485d3d8e26_5 e
example : tests check_9b485d3d8e26_5 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第十六条（节选）　省、市、县人民政府及其地震工作主管部门应当加强强震动监测设施的建设，
加强工作
-/
def check_9b485d3d8e26_16 : Rule := ⟨"省、市、县人民政府及其地震工作主管部门", .strengthen, "强震动监测设施的建设"⟩
theorem rule_9b485d3d8e26_16 (e : Evidence) :
    review check_9b485d3d8e26_16 e = .missing ↔ gap check_9b485d3d8e26_16 e :=
  gap_iff check_9b485d3d8e26_16 e
example : tests check_9b485d3d8e26_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十一条（节选）　省、市、县人民政府应当加强农村地区建设工程的抗震设防管理，
加强工作
-/
def check_9b485d3d8e26_21 : Rule := ⟨"省、市、县人民政府", .strengthen, "农村地区建设工程的抗震设防管理"⟩
theorem rule_9b485d3d8e26_21 (e : Evidence) :
    review check_9b485d3d8e26_21 e = .missing ↔ gap check_9b485d3d8e26_21 e :=
  gap_iff check_9b485d3d8e26_21 e
example : tests check_9b485d3d8e26_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十四条（节选）　省、市、县人民政府应当组织住房和城乡建设、地震、教育等有关部门，
组织活动
-/
def check_9b485d3d8e26_24 : Rule := ⟨"省、市、县人民政府", .organize, "住房和城乡建设、地震、教育等有关部门"⟩
theorem rule_9b485d3d8e26_24 (e : Evidence) :
    review check_9b485d3d8e26_24 e = .missing ↔ gap check_9b485d3d8e26_24 e :=
  gap_iff check_9b485d3d8e26_24 e
example : tests check_9b485d3d8e26_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十条（节选）　省、市、县人民政府应当加强对食品小作坊、小餐饮、小食杂店、食品摊贩的服务和统一规划，
加强工作
-/
def check_7eb974fe22eb_60 : Rule := ⟨"省、市、县人民政府", .strengthen, "对食品小作坊、小餐饮、小食杂店、食品摊贩的服务和统一规划"⟩
theorem rule_7eb974fe22eb_60 (e : Evidence) :
    review check_7eb974fe22eb_60 e = .missing ↔ gap check_7eb974fe22eb_60 e :=
  gap_iff check_7eb974fe22eb_60 e
example : tests check_7eb974fe22eb_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第九条（节选）　省高速公路管理部门应当加强对高速公路养护的监督管理，
加强工作
-/
def check_8f1a263e830b_9 : Rule := ⟨"省高速公路管理部门", .strengthen, "对高速公路养护的监督管理"⟩
theorem rule_8f1a263e830b_9 (e : Evidence) :
    review check_8f1a263e830b_9 e = .missing ↔ gap check_8f1a263e830b_9 e :=
  gap_iff check_8f1a263e830b_9 e
example : tests check_8f1a263e830b_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第十九条（节选）　省、市、县人民政府应当加强黑土地周边环境治理，
加强工作
-/
def check_84b33b841b09_19 : Rule := ⟨"省、市、县人民政府", .strengthen, "黑土地周边环境治理"⟩
theorem rule_84b33b841b09_19 (e : Evidence) :
    review check_84b33b841b09_19 e = .missing ↔ gap check_84b33b841b09_19 e :=
  gap_iff check_84b33b841b09_19 e
example : tests check_84b33b841b09_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
