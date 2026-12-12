import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第十七条（节选）　遇有重要发现的，由省人民政府文物行政部门及时报国务院文物行政部门处理。
办理管理主体
-/
def check_110a8015eabd_17 : Rule := ⟨"遇有重要发现的，", "省人民政府文物行政部门及时报国务院文物行政部门", .administer, "处理", false, false⟩
theorem rule_110a8015eabd_17 (e : Evidence) :
    review check_110a8015eabd_17 e = .missing ↔ gap check_110a8015eabd_17 e :=
  gap_iff check_110a8015eabd_17 e
example : tests check_110a8015eabd_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十二条（节选）　主席团、乡镇人民政府提出的议案，由主席团决定提交本级人民代表大会审议。
决定审批主体
-/
def check_adb475454362_12 : Rule := ⟨"主席团、乡镇人民政府提出的议案，", "主席团决定提交本级人民代表大会", .decide, "审议", false, false⟩
theorem rule_adb475454362_12 (e : Evidence) :
    review check_adb475454362_12 e = .missing ↔ gap check_adb475454362_12 e :=
  gap_iff check_adb475454362_12 e
example : tests check_adb475454362_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第十三条（节选）　闭会期间提出的代表建议、批评和意见，由省人大常委会代表工作机构受理。
办理管理主体
-/
def check_4a7ff8c618e2_13 : Rule := ⟨"闭会期间提出的代表建议、批评和意见，", "省人大常委会代表工作机构", .administer, "受理", false, false⟩
theorem rule_4a7ff8c618e2_13 (e : Evidence) :
    review check_4a7ff8c618e2_13 e = .missing ↔ gap check_4a7ff8c618e2_13 e :=
  gap_iff check_4a7ff8c618e2_13 e
example : tests check_4a7ff8c618e2_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十二条（节选）　常务委员会会议审议人事任免案后，对拟任免人选是否提请常务委员会会议表决，由主任会议决定。
决定审批主体
-/
def check_ed6cacded8fd_22 : Rule := ⟨"常务委员会会议审议人事任免案后，对拟任免人选是否提请常务委员会会议表决，", "主任会议", .decide, "决定", false, false⟩
theorem rule_ed6cacded8fd_22 (e : Evidence) :
    review check_ed6cacded8fd_22 e = .missing ↔ gap check_ed6cacded8fd_22 e :=
  gap_iff check_ed6cacded8fd_22 e
example : tests check_ed6cacded8fd_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十五条（节选）　常务委员会任命的国家机关工作人员，由常务委员会颁发任命书。
办理管理主体
-/
def check_ed6cacded8fd_25 : Rule := ⟨"常务委员会任命的国家机关工作人员，", "常务委员会", .administer, "颁发任命书", false, false⟩
theorem rule_ed6cacded8fd_25 (e : Evidence) :
    review check_ed6cacded8fd_25 e = .missing ↔ gap check_ed6cacded8fd_25 e :=
  gap_iff check_ed6cacded8fd_25 e
example : tests check_ed6cacded8fd_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十七条（节选）　本办法第二十六条规定的任命人员以及决定代理的人员和任命的省人民代表大会专门委员会副主任委员、委员，由主任会议组织在常务委员会会议上进行宪法宣誓。
组织实施主体
-/
def check_ed6cacded8fd_27 : Rule := ⟨"本办法第二十六条规定的任命人员以及决定代理的人员和任命的省人民代表大会专门委员会副主任委员、委员，", "主任会议", .organize, "组织在常务委员会会议上进行宪法宣誓", false, false⟩
theorem rule_ed6cacded8fd_27 (e : Evidence) :
    review check_ed6cacded8fd_27 e = .missing ↔ gap check_ed6cacded8fd_27 e :=
  gap_iff check_ed6cacded8fd_27 e
example : tests check_ed6cacded8fd_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十九条（节选）　本办法由省人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_ed6cacded8fd_29 : Rule := ⟨"本办法", "省人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_ed6cacded8fd_29 (e : Evidence) :
    review check_ed6cacded8fd_29 e = .missing ↔ gap check_ed6cacded8fd_29 e :=
  gap_iff check_ed6cacded8fd_29 e
example : tests check_ed6cacded8fd_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第二十九条（节选）　具体奖励办法由省人民检察院制定。
制定编制主体
-/
def check_8d9f8ee866f8_29 : Rule := ⟨"具体奖励办法", "省人民检察院", .prepare, "制定", false, false⟩
theorem rule_8d9f8ee866f8_29 (e : Evidence) :
    review check_8d9f8ee866f8_29 e = .missing ↔ gap check_8d9f8ee866f8_29 e :=
  gap_iff check_8d9f8ee866f8_29 e
example : tests check_8d9f8ee866f8_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第八条（节选）　初审后，由省人大法制委员会和省人大常委会法制工作委员会负责。
办理管理主体
-/
def check_1d20e7b2c661_8 : Rule := ⟨"初审后，", "省人大法制委员会和省人大常委会法制工作委员会", .administer, "负责", false, false⟩
theorem rule_1d20e7b2c661_8 (e : Evidence) :
    review check_1d20e7b2c661_8 e = .missing ↔ gap check_1d20e7b2c661_8 e :=
  gap_iff check_1d20e7b2c661_8 e
example : tests check_1d20e7b2c661_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十七条（节选）　本规定的实施细则由省人民代表大会监察和司法委员会制订，
制定编制主体
-/
def check_65abac0ec069_27 : Rule := ⟨"本规定的实施细则", "省人民代表大会监察和司法委员会", .prepare, "制订", false, false⟩
theorem rule_65abac0ec069_27 (e : Evidence) :
    review check_65abac0ec069_27 e = .missing ↔ gap check_65abac0ec069_27 e :=
  gap_iff check_65abac0ec069_27 e
example : tests check_65abac0ec069_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第八条（节选）　重大事项议题需要调整的，由省人民代表大会常务委员会主任会议决定。
决定审批主体
-/
def check_f9c78d68042c_8 : Rule := ⟨"重大事项议题需要调整的，", "省人民代表大会常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_f9c78d68042c_8 (e : Evidence) :
    review check_f9c78d68042c_8 e = .missing ↔ gap check_f9c78d68042c_8 e :=
  gap_iff check_f9c78d68042c_8 e
example : tests check_f9c78d68042c_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十九条（节选）　主任会议提出的议案，由常务委员会会议审议。
决定审批主体
-/
def check_f3694bfb8133_19 : Rule := ⟨"主任会议提出的议案，", "常务委员会会议", .decide, "审议", false, false⟩
theorem rule_f3694bfb8133_19 (e : Evidence) :
    review check_f3694bfb8133_19 e = .missing ↔ gap check_f3694bfb8133_19 e :=
  gap_iff check_f3694bfb8133_19 e
example : tests check_f3694bfb8133_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十条（节选）　报请批准的地方性法规，由法制工作委员会审查并提出审查报告；
决定审批主体
-/
def check_f3694bfb8133_20 : Rule := ⟨"报请批准的地方性法规，", "法制工作委员会", .decide, "审查并提出审查报告", false, false⟩
theorem rule_f3694bfb8133_20 (e : Evidence) :
    review check_f3694bfb8133_20 e = .missing ↔ gap check_f3694bfb8133_20 e :=
  gap_iff check_f3694bfb8133_20 e
example : tests check_f3694bfb8133_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十八条（节选）　经过审议的议案，由主任会议决定提交常务委员会全体会议表决。
决定审批主体
-/
def check_f3694bfb8133_28 : Rule := ⟨"经过审议的议案，", "主任会议", .decide, "决定提交常务委员会全体会议表决", false, false⟩
theorem rule_f3694bfb8133_28 (e : Evidence) :
    review check_f3694bfb8133_28 e = .missing ↔ gap check_f3694bfb8133_28 e :=
  gap_iff check_f3694bfb8133_28 e
example : tests check_f3694bfb8133_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五条（节选）　会议召开的日期和地点由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_e331197abdc3_5 : Rule := ⟨"会议召开的日期和地点", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_e331197abdc3_5 (e : Evidence) :
    review check_e331197abdc3_5 e = .missing ↔ gap check_e331197abdc3_5 e :=
  gap_iff check_e331197abdc3_5 e
example : tests check_e331197abdc3_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十六条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_e331197abdc3_26 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_e331197abdc3_26 (e : Evidence) :
    review check_e331197abdc3_26 e = .missing ↔ gap check_e331197abdc3_26 e :=
  gap_iff check_e331197abdc3_26 e
example : tests check_e331197abdc3_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十八条（节选）　省人民代表大会会议选举办法，由省人民代表大会常务委员会提出草案，
制定编制主体
-/
def check_e331197abdc3_48 : Rule := ⟨"省人民代表大会会议选举办法，", "省人民代表大会常务委员会", .prepare, "提出草案", false, false⟩
theorem rule_e331197abdc3_48 (e : Evidence) :
    review check_e331197abdc3_48 e = .missing ↔ gap check_e331197abdc3_48 e :=
  gap_iff check_e331197abdc3_48 e
example : tests check_e331197abdc3_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十七条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_e331197abdc3_67 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_e331197abdc3_67 (e : Evidence) :
    review check_e331197abdc3_67 e = .missing ↔ gap check_e331197abdc3_67 e :=
  gap_iff check_e331197abdc3_67 e
example : tests check_e331197abdc3_67 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十九条（节选）　在省人民代表大会闭会期间，由省人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_e331197abdc3_69 : Rule := ⟨"在省人民代表大会闭会期间，", "省人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_e331197abdc3_69 (e : Evidence) :
    review check_e331197abdc3_69 e = .missing ↔ gap check_e331197abdc3_69 e :=
  gap_iff check_e331197abdc3_69 e
example : tests check_e331197abdc3_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第三十五条（节选）　企业方协商代表由行业、区域企业代表组织确定。
决定审批主体
-/
def check_2e375e61cdda_35 : Rule := ⟨"企业方协商代表", "行业、区域企业代表组织", .decide, "确定", false, false⟩
theorem rule_2e375e61cdda_35 (e : Evidence) :
    review check_2e375e61cdda_35 e = .missing ↔ gap check_2e375e61cdda_35 e :=
  gap_iff check_2e375e61cdda_35 e
example : tests check_2e375e61cdda_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十条（节选）　由县级以上人民政府组织对区域内节能、水土保持、压覆重要矿产资源、地质灾害危险性、地震安全性、气候可行性、考古、规划水资源等事项进行统一评估。
组织实施主体
-/
def check_cf896130120c_30 : Rule := ⟨"", "县级以上人民政府", .organize, "组织对区域内节能、水土保持、压覆重要矿产资源、地质灾害危险性、地震安全性、气候可行性、考古、规划水资源等事项进行统一评估", false, false⟩
theorem rule_cf896130120c_30 (e : Evidence) :
    review check_cf896130120c_30 e = .missing ↔ gap check_cf896130120c_30 e :=
  gap_iff check_cf896130120c_30 e
example : tests check_cf896130120c_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十一条（节选）　临时占用国家投资建设的公共体育设施开展非体育活动，在十日以内的，由本级人民政府体育行政主管部门批准；
决定审批主体
-/
def check_d0ae82183e88_21 : Rule := ⟨"临时占用国家投资建设的公共体育设施开展非体育活动，在十日以内的，", "本级人民政府体育行政主管部门", .decide, "批准", false, false⟩
theorem rule_d0ae82183e88_21 (e : Evidence) :
    review check_d0ae82183e88_21 e = .missing ↔ gap check_d0ae82183e88_21 e :=
  gap_iff check_d0ae82183e88_21 e
example : tests check_d0ae82183e88_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第二十九条（节选）　举办大型全民健身活动需占用道路、医疗、无线电频率等社会公共资源的，由承办者向交通运输、卫生健康、工业和信息化等部门提出申请，
制定编制主体
-/
def check_0ddd2fef7141_29 : Rule := ⟨"举办大型全民健身活动需占用道路、医疗、无线电频率等社会公共资源的，", "承办者向交通运输、卫生健康、工业和信息化等部门", .prepare, "提出申请", false, false⟩
theorem rule_0ddd2fef7141_29 (e : Evidence) :
    review check_0ddd2fef7141_29 e = .missing ↔ gap check_0ddd2fef7141_29 e :=
  gap_iff check_0ddd2fef7141_29 e
example : tests check_0ddd2fef7141_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十七条（节选）　淘汰、报废的农业机械由设区的市、县（市、区）人民政府农业机械安全监理机构办理注销手续。
办理管理主体
-/
def check_f7dd40b06231_37 : Rule := ⟨"淘汰、报废的农业机械", "设区的市、县（市、区）人民政府农业机械安全监理机构", .administer, "办理注销手续", false, false⟩
theorem rule_f7dd40b06231_37 (e : Evidence) :
    review check_f7dd40b06231_37 e = .missing ↔ gap check_f7dd40b06231_37 e :=
  gap_iff check_f7dd40b06231_37 e
example : tests check_f7dd40b06231_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十八条（节选）　在道路外发生的农业机械事故，由县级以上人民政府农业机械安全监理机构处理。
办理管理主体
-/
def check_f7dd40b06231_38 : Rule := ⟨"在道路外发生的农业机械事故，", "县级以上人民政府农业机械安全监理机构", .administer, "处理", false, false⟩
theorem rule_f7dd40b06231_38 (e : Evidence) :
    review check_f7dd40b06231_38 e = .missing ↔ gap check_f7dd40b06231_38 e :=
  gap_iff check_f7dd40b06231_38 e
example : tests check_f7dd40b06231_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第六十四条（节选）　房屋出租人将危房、违法建筑、超过许可期限的临时建筑出租给农民工居住的，由县级以上人民政府住房和城乡建设等行政部门依法处理；
办理管理主体
-/
def check_452f45bcf5e9_64 : Rule := ⟨"房屋出租人将危房、违法建筑、超过许可期限的临时建筑出租给农民工居住的，", "县级以上人民政府住房和城乡建设等行政部门", .administer, "处理", true, false⟩
theorem rule_452f45bcf5e9_64 (e : Evidence) :
    review check_452f45bcf5e9_64 e = .missing ↔ gap check_452f45bcf5e9_64 e :=
  gap_iff check_452f45bcf5e9_64 e
example : tests check_452f45bcf5e9_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第二十七条（节选）　用人单位不按国家和本省有关规定办理社会保险登记、申报的，由县级以上人民政府劳动和社会保障行政部门责令限期改正；
责令改正主体
-/
def check_d625ad9909b8_27 : Rule := ⟨"用人单位不按国家和本省有关规定办理社会保险登记、申报的，", "县级以上人民政府劳动和社会保障行政部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_d625ad9909b8_27 (e : Evidence) :
    review check_d625ad9909b8_27 e = .missing ↔ gap check_d625ad9909b8_27 e :=
  gap_iff check_d625ad9909b8_27 e
example : tests check_d625ad9909b8_27 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第九条（节选）　配套工程的管理范围和保护范围由受水区设区的市人民政府组织划定并公告实施，
组织实施主体
-/
def check_2d3df403292f_9 : Rule := ⟨"配套工程的管理范围和保护范围", "受水区设区的市人民政府", .organize, "组织划定并公告实施", false, false⟩
theorem rule_2d3df403292f_9 (e : Evidence) :
    review check_2d3df403292f_9 e = .missing ↔ gap check_2d3df403292f_9 e :=
  gap_iff check_2d3df403292f_9 e
example : tests check_2d3df403292f_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十五条（节选）　需要调整年度水量调度计划的，由受水区设区的市人民政府报省人民政府水行政主管部门批准。
决定审批主体
-/
def check_2d3df403292f_25 : Rule := ⟨"需要调整年度水量调度计划的，", "受水区设区的市人民政府报省人民政府水行政主管部门", .decide, "批准", false, false⟩
theorem rule_2d3df403292f_25 (e : Evidence) :
    review check_2d3df403292f_25 e = .missing ↔ gap check_2d3df403292f_25 e :=
  gap_iff check_2d3df403292f_25 e
example : tests check_2d3df403292f_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二十三条（节选）　选举结束后，选民名单以选区为单位整理汇总，由县级人民代表大会常务委员会和乡级人民代表大会主席团负责保管。
办理管理主体
-/
def check_8cc259167bfe_23 : Rule := ⟨"选举结束后，选民名单以选区为单位整理汇总，", "县级人民代表大会常务委员会和乡级人民代表大会主席团", .administer, "负责保管", false, false⟩
theorem rule_8cc259167bfe_23 (e : Evidence) :
    review check_8cc259167bfe_23 e = .missing ↔ gap check_8cc259167bfe_23 e :=
  gap_iff check_8cc259167bfe_23 e
example : tests check_8cc259167bfe_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第三十条（节选）　重大和复杂案件，由省级工商行政管理部门认定。
决定审批主体
-/
def check_6cd6b81ec9d7_30 : Rule := ⟨"重大和复杂案件，", "省级工商行政管理部门", .decide, "认定", false, false⟩
theorem rule_6cd6b81ec9d7_30 (e : Evidence) :
    review check_6cd6b81ec9d7_30 e = .missing ↔ gap check_6cd6b81ec9d7_30 e :=
  gap_iff check_6cd6b81ec9d7_30 e
example : tests check_6cd6b81ec9d7_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第三十五条（节选）　本办法由省人大常委会代表工作部门负责解释。
办理管理主体
-/
def check_595d2e57a812_35 : Rule := ⟨"本办法", "省人大常委会代表工作部门", .administer, "负责解释", false, false⟩
theorem rule_595d2e57a812_35 (e : Evidence) :
    review check_595d2e57a812_35 e = .missing ↔ gap check_595d2e57a812_35 e :=
  gap_iff check_595d2e57a812_35 e
example : tests check_595d2e57a812_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十一条（节选）　省国土空间总体规划由省人民政府组织编制，
组织实施主体
-/
def check_ee9f3207d4c1_11 : Rule := ⟨"省国土空间总体规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_ee9f3207d4c1_11 (e : Evidence) :
    review check_ee9f3207d4c1_11 e = .missing ↔ gap check_ee9f3207d4c1_11 e :=
  gap_iff check_ee9f3207d4c1_11 e
example : tests check_ee9f3207d4c1_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十七条（节选）　根据经济社会发展确需调整的，由省人民代表大会常务委员会法制工作委员会提出意见，
制定编制主体
-/
def check_acb76ce5812d_17 : Rule := ⟨"根据经济社会发展确需调整的，", "省人民代表大会常务委员会法制工作委员会", .prepare, "提出意见", false, false⟩
theorem rule_acb76ce5812d_17 (e : Evidence) :
    review check_acb76ce5812d_17 e = .missing ↔ gap check_acb76ce5812d_17 e :=
  gap_iff check_acb76ce5812d_17 e
example : tests check_acb76ce5812d_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十五条（节选）　省人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_acb76ce5812d_35 : Rule := ⟨"省人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_acb76ce5812d_35 (e : Evidence) :
    review check_acb76ce5812d_35 e = .missing ↔ gap check_acb76ce5812d_35 e :=
  gap_iff check_acb76ce5812d_35 e
example : tests check_acb76ce5812d_35 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十四条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_acb76ce5812d_54 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_acb76ce5812d_54 (e : Evidence) :
    review check_acb76ce5812d_54 e = .missing ↔ gap check_acb76ce5812d_54 e :=
  gap_iff check_acb76ce5812d_54 e
example : tests check_acb76ce5812d_54 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十七条（节选）　省人民代表大会常务委员会法制工作委员会对报请批准的地方性法规进行初步审查，提出审查意见的报告，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_acb76ce5812d_57 : Rule := ⟨"省人民代表大会常务委员会法制工作委员会对报请批准的地方性法规进行初步审查，提出审查意见的报告，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_acb76ce5812d_57 (e : Evidence) :
    review check_acb76ce5812d_57 e = .missing ↔ gap check_acb76ce5812d_57 e :=
  gap_iff check_acb76ce5812d_57 e
example : tests check_acb76ce5812d_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十五条（节选）　省人民代表大会常务委员会法制工作委员会会同有关部门研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_acb76ce5812d_65 : Rule := ⟨"省人民代表大会常务委员会法制工作委员会会同有关部门研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_acb76ce5812d_65 (e : Evidence) :
    review check_acb76ce5812d_65 e = .missing ↔ gap check_acb76ce5812d_65 e :=
  gap_iff check_acb76ce5812d_65 e
example : tests check_acb76ce5812d_65 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第二十二条（节选）　法律、行政法规规定和国务院授权省人民政府监督管理的其他组织，由省地方金融监管机构依法制定分类监管目录，
制定编制主体
-/
def check_62e00ae2e86d_22 : Rule := ⟨"法律、行政法规规定和国务院授权省人民政府监督管理的其他组织，", "省地方金融监管机构", .prepare, "制定分类监管目录", true, false⟩
theorem rule_62e00ae2e86d_22 (e : Evidence) :
    review check_62e00ae2e86d_22 e = .missing ↔ gap check_62e00ae2e86d_22 e :=
  gap_iff check_62e00ae2e86d_22 e
example : tests check_62e00ae2e86d_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第四条（节选）　地热矿产资源补偿费的征收标准和使用管理办法由省人民政府制定。
制定编制主体
-/
def check_a3371e1abf57_4 : Rule := ⟨"地热矿产资源补偿费的征收标准和使用管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_a3371e1abf57_4 (e : Evidence) :
    review check_a3371e1abf57_4 e = .missing ↔ gap check_a3371e1abf57_4 e :=
  gap_iff check_a3371e1abf57_4 e
example : tests check_a3371e1abf57_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十三条（节选）　其他城市的总体规划由城市人民政府报省人民政府审批。
决定审批主体
-/
def check_0713ee63705a_13 : Rule := ⟨"其他城市的总体规划", "城市人民政府报省人民政府", .decide, "审批", false, false⟩
theorem rule_0713ee63705a_13 (e : Evidence) :
    review check_0713ee63705a_13 e = .missing ↔ gap check_0713ee63705a_13 e :=
  gap_iff check_0713ee63705a_13 e
example : tests check_0713ee63705a_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十三条（节选）　城乡规划督察员制度的具体办法由省人民政府制定。
制定编制主体
-/
def check_0713ee63705a_73 : Rule := ⟨"城乡规划督察员制度的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_0713ee63705a_73 (e : Evidence) :
    review check_0713ee63705a_73 e = .missing ↔ gap check_0713ee63705a_73 e :=
  gap_iff check_0713ee63705a_73 e
example : tests check_0713ee63705a_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八十五条（节选）　编制城乡总体规划的具体要求由省人民政府城乡规划主管部门制定。
制定编制主体
-/
def check_0713ee63705a_85 : Rule := ⟨"编制城乡总体规划的具体要求", "省人民政府城乡规划主管部门", .prepare, "制定", false, false⟩
theorem rule_0713ee63705a_85 (e : Evidence) :
    review check_0713ee63705a_85 e = .missing ↔ gap check_0713ee63705a_85 e :=
  gap_iff check_0713ee63705a_85 e
example : tests check_0713ee63705a_85 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第八条（节选）　居住区实行物业管理的，由物业服务企业负责；
办理管理主体
-/
def check_204ded70c591_8 : Rule := ⟨"居住区实行物业管理的，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_204ded70c591_8 (e : Evidence) :
    review check_204ded70c591_8 e = .missing ↔ gap check_204ded70c591_8 e :=
  gap_iff check_204ded70c591_8 e
example : tests check_204ded70c591_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第二十九条（节选）　小型、微型企业等规模较小的生产经营单位的操作岗位和生产安全事故隐患排查治理方面的安全生产标准化内容，由省人民政府制定。
制定编制主体
-/
def check_16c5d607e5bb_29 : Rule := ⟨"小型、微型企业等规模较小的生产经营单位的操作岗位和生产安全事故隐患排查治理方面的安全生产标准化内容，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_16c5d607e5bb_29 (e : Evidence) :
    review check_16c5d607e5bb_29 e = .missing ↔ gap check_16c5d607e5bb_29 e :=
  gap_iff check_16c5d607e5bb_29 e
example : tests check_16c5d607e5bb_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第十八条（节选）　具体办法由省宗教事务部门规定。
制定编制主体
-/
def check_111af4b3a8ea_18 : Rule := ⟨"具体办法", "省宗教事务部门", .prepare, "规定", false, false⟩
theorem rule_111af4b3a8ea_18 (e : Evidence) :
    review check_111af4b3a8ea_18 e = .missing ↔ gap check_111af4b3a8ea_18 e :=
  gap_iff check_111af4b3a8ea_18 e
example : tests check_111af4b3a8ea_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十五条（节选）　常务委员会对本级人民政府报送备案的规范性文件的审查意见与其上一级人民政府意见不一致时，由上一级人民代表大会常务委员会依法审查处理。
决定审批主体
-/
def check_8d5e0ad5b425_45 : Rule := ⟨"常务委员会对本级人民政府报送备案的规范性文件的审查意见与其上一级人民政府意见不一致时，", "上一级人民代表大会常务委员会", .decide, "审查处理", true, false⟩
theorem rule_8d5e0ad5b425_45 (e : Evidence) :
    review check_8d5e0ad5b425_45 e = .missing ↔ gap check_8d5e0ad5b425_45 e :=
  gap_iff check_8d5e0ad5b425_45 e
example : tests check_8d5e0ad5b425_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十条（节选）　专题调研和专题询问由常务委员会工作机构组织。
组织实施主体
-/
def check_8d5e0ad5b425_50 : Rule := ⟨"专题调研和专题询问", "常务委员会工作机构", .organize, "组织", false, false⟩
theorem rule_8d5e0ad5b425_50 (e : Evidence) :
    review check_8d5e0ad5b425_50 e = .missing ↔ gap check_8d5e0ad5b425_50 e :=
  gap_iff check_8d5e0ad5b425_50 e
example : tests check_8d5e0ad5b425_50 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十五条（节选）　具体发放标准与办法由省人民政府规定。
制定编制主体
-/
def check_5f2a07c0d2c5_15 : Rule := ⟨"具体发放标准与办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_5f2a07c0d2c5_15 (e : Evidence) :
    review check_5f2a07c0d2c5_15 e = .missing ↔ gap check_5f2a07c0d2c5_15 e :=
  gap_iff check_5f2a07c0d2c5_15 e
example : tests check_5f2a07c0d2c5_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十一条（节选）　规模小的学校和小学教学点的教师，由中心学校统一组织考核。
组织实施主体
-/
def check_63b1c111e238_21 : Rule := ⟨"规模小的学校和小学教学点的教师，", "中心学校", .organize, "统一组织考核", false, false⟩
theorem rule_63b1c111e238_21 (e : Evidence) :
    review check_63b1c111e238_21 e = .missing ↔ gap check_63b1c111e238_21 e :=
  gap_iff check_63b1c111e238_21 e
example : tests check_63b1c111e238_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十一条（节选）　其他学校和教育机构中有突出贡献的教师，适当提高退休费比例，具体标准和审批办法由省教育行政部门和省人事行政部门制定。
制定编制主体
-/
def check_63b1c111e238_31 : Rule := ⟨"其他学校和教育机构中有突出贡献的教师，适当提高退休费比例，具体标准和审批办法", "省教育行政部门和省人事行政部门", .prepare, "制定", false, false⟩
theorem rule_63b1c111e238_31 (e : Evidence) :
    review check_63b1c111e238_31 e = .missing ↔ gap check_63b1c111e238_31 e :=
  gap_iff check_63b1c111e238_31 e
example : tests check_63b1c111e238_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第四十四条（节选）　本办法具体应用中的问题由省人民政府教育行政部门负责解释。
办理管理主体
-/
def check_63b1c111e238_44 : Rule := ⟨"本办法具体应用中的问题", "省人民政府教育行政部门", .administer, "负责解释", false, false⟩
theorem rule_63b1c111e238_44 (e : Evidence) :
    review check_63b1c111e238_44 e = .missing ↔ gap check_63b1c111e238_44 e :=
  gap_iff check_63b1c111e238_44 e
example : tests check_63b1c111e238_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十七条（节选）　需要拆近的，拆迁费用由文物保护单位所在地县级以上人民政府协调解决。
组织实施主体
-/
def check_b2b559d2d279_17 : Rule := ⟨"需要拆近的，拆迁费用", "文物保护单位所在地县级以上人民政府", .organize, "协调解决", false, false⟩
theorem rule_b2b559d2d279_17 (e : Evidence) :
    review check_b2b559d2d279_17 e = .missing ↔ gap check_b2b559d2d279_17 e :=
  gap_iff check_b2b559d2d279_17 e
example : tests check_b2b559d2d279_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第三十条（节选）　地下文物面临破坏危险，需要进行抢救性发掘的，由省人民政府文物行政主管部门组织发掘，
组织实施主体
-/
def check_b2b559d2d279_30 : Rule := ⟨"地下文物面临破坏危险，需要进行抢救性发掘的，", "省人民政府文物行政主管部门", .organize, "组织发掘", false, false⟩
theorem rule_b2b559d2d279_30 (e : Evidence) :
    review check_b2b559d2d279_30 e = .missing ↔ gap check_b2b559d2d279_30 e :=
  gap_iff check_b2b559d2d279_30 e
example : tests check_b2b559d2d279_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第二十九条（节选）　残疾人参加自学考试、远程教育和成人高等教育并完成大专以上学业，取得国家承认学历的毕业证书的，由户籍所在地县（市、区）人民政府给予奖励。
办理管理主体
-/
def check_cfdf99c13294_29 : Rule := ⟨"残疾人参加自学考试、远程教育和成人高等教育并完成大专以上学业，取得国家承认学历的毕业证书的，", "户籍所在地县（市、区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_cfdf99c13294_29 (e : Evidence) :
    review check_cfdf99c13294_29 e = .missing ↔ gap check_cfdf99c13294_29 e :=
  gap_iff check_cfdf99c13294_29 e
example : tests check_cfdf99c13294_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第十条（节选）　开发、利用、节约、保护水资源和防治水害的专业规划，由县级以上人民政府有关部门编制，
制定编制主体
-/
def check_68cbbe0d7045_10 : Rule := ⟨"开发、利用、节约、保护水资源和防治水害的专业规划，", "县级以上人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_68cbbe0d7045_10 (e : Evidence) :
    review check_68cbbe0d7045_10 e = .missing ↔ gap check_68cbbe0d7045_10 e :=
  gap_iff check_68cbbe0d7045_10 e
example : tests check_68cbbe0d7045_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第四条（节选）　矿山安全工作由劳动行政主管部门负责统一监督，
办理管理主体
-/
def check_c27ae4528192_4 : Rule := ⟨"矿山安全工作", "劳动行政主管部门", .administer, "负责统一监督", false, false⟩
theorem rule_c27ae4528192_4 (e : Evidence) :
    review check_c27ae4528192_4 e = .missing ↔ gap check_c27ae4528192_4 e :=
  gap_iff check_c27ae4528192_4 e
example : tests check_c27ae4528192_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十八条（节选）　省管理的河道和跨设区市河流的治导线，由有关河系管理机构拟定，
制定编制主体
-/
def check_b1dc87ef592f_18 : Rule := ⟨"省管理的河道和跨设区市河流的治导线，", "有关河系管理机构", .prepare, "拟定", false, false⟩
theorem rule_b1dc87ef592f_18 (e : Evidence) :
    review check_b1dc87ef592f_18 e = .missing ↔ gap check_b1dc87ef592f_18 e :=
  gap_iff check_b1dc87ef592f_18 e
example : tests check_b1dc87ef592f_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十五条（节选）　对侵犯防汛通信频率的，由有关部门依法处理，
办理管理主体
-/
def check_b1dc87ef592f_35 : Rule := ⟨"对侵犯防汛通信频率的，", "有关部门", .administer, "处理", true, false⟩
theorem rule_b1dc87ef592f_35 (e : Evidence) :
    review check_b1dc87ef592f_35 e = .missing ↔ gap check_b1dc87ef592f_35 e :=
  gap_iff check_b1dc87ef592f_35 e
example : tests check_b1dc87ef592f_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十六条（节选）　小型水库由设区市防汛指挥机构批准，
决定审批主体
-/
def check_b1dc87ef592f_36 : Rule := ⟨"小型水库", "设区市防汛指挥机构", .decide, "批准", false, false⟩
theorem rule_b1dc87ef592f_36 (e : Evidence) :
    review check_b1dc87ef592f_36 e = .missing ↔ gap check_b1dc87ef592f_36 e :=
  gap_iff check_b1dc87ef592f_36 e
example : tests check_b1dc87ef592f_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十八条（节选）　消耗、毁损无法归还的，由有管辖权的人民政府组织有关部门和受益地区依照国家和本省的有关规定给予适当补偿。
组织实施主体
-/
def check_b1dc87ef592f_38 : Rule := ⟨"消耗、毁损无法归还的，", "有管辖权的人民政府", .organize, "组织有关部门和受益地区依照国家和本省的有关规定给予适当补偿", false, false⟩
theorem rule_b1dc87ef592f_38 (e : Evidence) :
    review check_b1dc87ef592f_38 e = .missing ↔ gap check_b1dc87ef592f_38 e :=
  gap_iff check_b1dc87ef592f_38 e
example : tests check_b1dc87ef592f_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第五十一条（节选）　本办法具体应用中的问题，由省人民政府水行政主管部门负责解释。
办理管理主体
-/
def check_b1dc87ef592f_51 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府水行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_b1dc87ef592f_51 (e : Evidence) :
    review check_b1dc87ef592f_51 e = .missing ↔ gap check_b1dc87ef592f_51 e :=
  gap_iff check_b1dc87ef592f_51 e
example : tests check_b1dc87ef592f_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e
原文节选
第三条（节选）　各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时向宪法宣誓，宣誓仪式由任命机关组织。
组织实施主体
-/
def check_c8db9eda92ee_3 : Rule := ⟨"各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时向宪法宣誓，宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_c8db9eda92ee_3 (e : Evidence) :
    review check_c8db9eda92ee_3 e = .missing ↔ gap check_c8db9eda92ee_3 e :=
  gap_iff check_c8db9eda92ee_3 e
example : tests check_c8db9eda92ee_3 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第十五条（节选）　技术合同认定登记机构由省人民政府科学技术行政部门确认并予以公告。
决定审批主体
-/
def check_e3ca36c8df5f_15 : Rule := ⟨"技术合同认定登记机构", "省人民政府科学技术行政部门", .decide, "确认并予以公告", false, false⟩
theorem rule_e3ca36c8df5f_15 (e : Evidence) :
    review check_e3ca36c8df5f_15 e = .missing ↔ gap check_e3ca36c8df5f_15 e :=
  gap_iff check_e3ca36c8df5f_15 e
example : tests check_e3ca36c8df5f_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第三十二条（节选）　村民委员会成员的选举结果，由村民选举委员会报乡级村民委员会换届选举领导机构和县级人民政府民政部门备案。
办理管理主体
-/
def check_861609c9625e_32 : Rule := ⟨"村民委员会成员的选举结果，", "村民选举委员会报乡级村民委员会换届选举领导机构和县级人民政府民政部门", .administer, "备案", false, false⟩
theorem rule_861609c9625e_32 (e : Evidence) :
    review check_861609c9625e_32 e = .missing ↔ gap check_861609c9625e_32 e :=
  gap_iff check_861609c9625e_32 e
example : tests check_861609c9625e_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第七条（节选）　村镇规划由乡级人民政府依据国家有关标准和本省有关技术规范组织编制。
制定编制主体
-/
def check_b963c3a0416f_7 : Rule := ⟨"村镇规划", "乡级人民政府依据国家有关标准和本省有关技术规范组织", .prepare, "编制", false, false⟩
theorem rule_b963c3a0416f_7 (e : Evidence) :
    review check_b963c3a0416f_7 e = .missing ↔ gap check_b963c3a0416f_7 e :=
  gap_iff check_b963c3a0416f_7 e
example : tests check_b963c3a0416f_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十条（节选）　乡(镇)域规划和集镇建设规划须经乡级人民代表大会审查同意，由乡级人民政府报县级人民政府批准。
决定审批主体
-/
def check_b963c3a0416f_10 : Rule := ⟨"乡(镇)域规划和集镇建设规划须经乡级人民代表大会审查同意，", "乡级人民政府报县级人民政府", .decide, "批准", false, false⟩
theorem rule_b963c3a0416f_10 (e : Evidence) :
    review check_b963c3a0416f_10 e = .missing ↔ gap check_b963c3a0416f_10 e :=
  gap_iff check_b963c3a0416f_10 e
example : tests check_b963c3a0416f_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十六条（节选）　兴建村镇企业、公共设施、公益事业，使用原有宅基地、村内空闲地的，由乡级人民政府审核，
决定审批主体
-/
def check_b963c3a0416f_16 : Rule := ⟨"兴建村镇企业、公共设施、公益事业，使用原有宅基地、村内空闲地的，", "乡级人民政府", .decide, "审核", false, false⟩
theorem rule_b963c3a0416f_16 (e : Evidence) :
    review check_b963c3a0416f_16 e = .missing ↔ gap check_b963c3a0416f_16 e :=
  gap_iff check_b963c3a0416f_16 e
example : tests check_b963c3a0416f_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第三十一条（节选）　房屋产权证书由县级人民政府颁发。
办理管理主体
-/
def check_b963c3a0416f_31 : Rule := ⟨"房屋产权证书", "县级人民政府", .administer, "颁发", false, false⟩
theorem rule_b963c3a0416f_31 (e : Evidence) :
    review check_b963c3a0416f_31 e = .missing ↔ gap check_b963c3a0416f_31 e :=
  gap_iff check_b963c3a0416f_31 e
example : tests check_b963c3a0416f_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十六条（节选）　村集体财务的审计工作，由农经管理机构负责。
办理管理主体
-/
def check_59bcded3f42a_36 : Rule := ⟨"村集体财务的审计工作，", "农经管理机构", .administer, "负责", false, false⟩
theorem rule_59bcded3f42a_36 (e : Evidence) :
    review check_59bcded3f42a_36 e = .missing ↔ gap check_59bcded3f42a_36 e :=
  gap_iff check_59bcded3f42a_36 e
example : tests check_59bcded3f42a_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十七条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_78aeaaba71f9_17 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_78aeaaba71f9_17 (e : Evidence) :
    review check_78aeaaba71f9_17 e = .missing ↔ gap check_78aeaaba71f9_17 e :=
  gap_iff check_78aeaaba71f9_17 e
example : tests check_78aeaaba71f9_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十七条（节选）　预备役部队的编组，按照国家有关规定，由被赋予编组任务的单位负责落实，
办理管理主体
-/
def check_7b8bcce6671f_17 : Rule := ⟨"预备役部队的编组，按照国家有关规定，", "被赋予编组任务的单位", .administer, "负责落实", false, false⟩
theorem rule_7b8bcce6671f_17 (e : Evidence) :
    review check_7b8bcce6671f_17 e = .missing ↔ gap check_7b8bcce6671f_17 e :=
  gap_iff check_7b8bcce6671f_17 e
example : tests check_7b8bcce6671f_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十六条（节选）　经测评达到节能标准要求的民用建筑，由县级以上人民政府建设主管部门颁发相应的节能建筑标识和证书，
办理管理主体
-/
def check_b8f215997880_16 : Rule := ⟨"经测评达到节能标准要求的民用建筑，", "县级以上人民政府建设主管部门", .administer, "颁发相应的节能建筑标识和证书", false, false⟩
theorem rule_b8f215997880_16 (e : Evidence) :
    review check_b8f215997880_16 e = .missing ↔ gap check_b8f215997880_16 e :=
  gap_iff check_b8f215997880_16 e
example : tests check_b8f215997880_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十四条（节选）　具体分担比例由本级人民政府确定。
决定审批主体
-/
def check_b8f215997880_34 : Rule := ⟨"具体分担比例", "本级人民政府", .decide, "确定", false, false⟩
theorem rule_b8f215997880_34 (e : Evidence) :
    review check_b8f215997880_34 e = .missing ↔ gap check_b8f215997880_34 e :=
  gap_iff check_b8f215997880_34 e
example : tests check_b8f215997880_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十四条（节选）　气候资源探测资料汇交办法由省人民政府制定。
制定编制主体
-/
def check_bae668b900a5_14 : Rule := ⟨"气候资源探测资料汇交办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_bae668b900a5_14 (e : Evidence) :
    review check_bae668b900a5_14 e = .missing ↔ gap check_bae668b900a5_14 e :=
  gap_iff check_bae668b900a5_14 e
example : tests check_bae668b900a5_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十一条（节选）　其他一般水文测站的设立和调整，由省人民政府水行政主管部门批准，
决定审批主体
-/
def check_27b0267123e0_11 : Rule := ⟨"其他一般水文测站的设立和调整，", "省人民政府水行政主管部门", .decide, "批准", false, false⟩
theorem rule_27b0267123e0_11 (e : Evidence) :
    review check_27b0267123e0_11 e = .missing ↔ gap check_27b0267123e0_11 e :=
  gap_iff check_27b0267123e0_11 e
example : tests check_27b0267123e0_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十四条（节选）　饮用水水源保护区的划定，由设区的市、县（市、区）人民政府提出划定方案，
制定编制主体
-/
def check_2fc163dd2369_14 : Rule := ⟨"饮用水水源保护区的划定，", "设区的市、县（市、区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_2fc163dd2369_14 (e : Evidence) :
    review check_2fc163dd2369_14 e = .missing ↔ gap check_2fc163dd2369_14 e :=
  gap_iff check_2fc163dd2369_14 e
example : tests check_2fc163dd2369_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第二十七条（节选）　申请人就同一事项向两个以上有管辖权的法律援助机构提出申请的，由最先收到申请的法律援助机构受理。
办理管理主体
-/
def check_78fa0e06bc4f_27 : Rule := ⟨"申请人就同一事项向两个以上有管辖权的法律援助机构提出申请的，", "最先收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_78fa0e06bc4f_27 (e : Evidence) :
    review check_78fa0e06bc4f_27 e = .missing ↔ gap check_78fa0e06bc4f_27 e :=
  gap_iff check_78fa0e06bc4f_27 e
example : tests check_78fa0e06bc4f_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第二十四条（节选）　经省人民政府发展改革主管部门审批、核准的港口工程建设项目，其初步设计文件由省人民政府交通运输主管部门审批。
决定审批主体
-/
def check_eec7fa385f1c_24 : Rule := ⟨"经省人民政府发展改革主管部门审批、核准的港口工程建设项目，其初步设计文件", "省人民政府交通运输主管部门", .decide, "审批", false, false⟩
theorem rule_eec7fa385f1c_24 (e : Evidence) :
    review check_eec7fa385f1c_24 e = .missing ↔ gap check_eec7fa385f1c_24 e :=
  gap_iff check_eec7fa385f1c_24 e
example : tests check_eec7fa385f1c_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十条（节选）　所需费用由建设单位承担。
办理管理主体
-/
def check_a9ba5b68939c_20 : Rule := ⟨"所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_a9ba5b68939c_20 (e : Evidence) :
    review check_a9ba5b68939c_20 e = .missing ↔ gap check_a9ba5b68939c_20 e :=
  gap_iff check_a9ba5b68939c_20 e
example : tests check_a9ba5b68939c_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第二十条（节选）　在城市中心城区采取地下敷设方式建设电力线路，需要采用沟道、管道的，由属地人民政府组织统筹规划建设。
组织实施主体
-/
def check_7cba8fe9d43a_20 : Rule := ⟨"在城市中心城区采取地下敷设方式建设电力线路，需要采用沟道、管道的，", "属地人民政府", .organize, "组织统筹规划建设", false, false⟩
theorem rule_7cba8fe9d43a_20 (e : Evidence) :
    review check_7cba8fe9d43a_20 e = .missing ↔ gap check_7cba8fe9d43a_20 e :=
  gap_iff check_7cba8fe9d43a_20 e
example : tests check_7cba8fe9d43a_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十一条（节选）　电动自行车登记上牌不收取费用，所需经费由设区的市、县（市）财政保障。
办理管理主体
-/
def check_5929cc01053f_21 : Rule := ⟨"电动自行车登记上牌不收取费用，所需经费", "设区的市、县（市）财政", .administer, "保障", false, false⟩
theorem rule_5929cc01053f_21 (e : Evidence) :
    review check_5929cc01053f_21 e = .missing ↔ gap check_5929cc01053f_21 e :=
  gap_iff check_5929cc01053f_21 e
example : tests check_5929cc01053f_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第八条（节选）　全省矿产资源勘查的年度计划，由省地质矿产主管部门与省计划部门共同组织编制，
制定编制主体
-/
def check_b5e7776a47e1_8 : Rule := ⟨"全省矿产资源勘查的年度计划，", "省地质矿产主管部门与省计划部门共同组织", .prepare, "编制", false, false⟩
theorem rule_b5e7776a47e1_8 (e : Evidence) :
    review check_b5e7776a47e1_8 e = .missing ↔ gap check_b5e7776a47e1_8 e :=
  gap_iff check_b5e7776a47e1_8 e
example : tests check_b5e7776a47e1_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第五十条（节选）　第四十八条规定的行政处罚，由县级以上人民政府工商行政管理部门决定。
决定审批主体
-/
def check_b5e7776a47e1_50 : Rule := ⟨"第四十八条规定的行政处罚，", "县级以上人民政府工商行政管理部门", .decide, "决定", false, false⟩
theorem rule_b5e7776a47e1_50 (e : Evidence) :
    review check_b5e7776a47e1_50 e = .missing ↔ gap check_b5e7776a47e1_50 e :=
  gap_iff check_b5e7776a47e1_50 e
example : tests check_b5e7776a47e1_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第六条（节选）　对在绿化工作中作出显著成绩的单位和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_9227b2ae6c0c_6 : Rule := ⟨"对在绿化工作中作出显著成绩的单位和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_9227b2ae6c0c_6 (e : Evidence) :
    review check_9227b2ae6c0c_6 e = .missing ↔ gap check_9227b2ae6c0c_6 e :=
  gap_iff check_9227b2ae6c0c_6 e
example : tests check_9227b2ae6c0c_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第四十二条（节选）　属于集体所有的，由本集体经济组织负责；
办理管理主体
-/
def check_9227b2ae6c0c_42 : Rule := ⟨"属于集体所有的，", "本集体经济组织", .administer, "负责", false, false⟩
theorem rule_9227b2ae6c0c_42 (e : Evidence) :
    review check_9227b2ae6c0c_42 e = .missing ↔ gap check_9227b2ae6c0c_42 e :=
  gap_iff check_9227b2ae6c0c_42 e
example : tests check_9227b2ae6c0c_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五十条（节选）　退役军人凭退役军人优待证等有效证件在本省行政区域内享受公共交通、文化和旅游等优待，具体办法由省人民政府制定。
制定编制主体
-/
def check_9542cafb405c_50 : Rule := ⟨"退役军人凭退役军人优待证等有效证件在本省行政区域内享受公共交通、文化和旅游等优待，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_9542cafb405c_50 (e : Evidence) :
    review check_9542cafb405c_50 e = .missing ↔ gap check_9542cafb405c_50 e :=
  gap_iff check_9542cafb405c_50 e
example : tests check_9542cafb405c_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十五条（节选）　国家级、省级风景名胜区重大建设项目选址方案，由省人民政府林业草原主管部门核准。
决定审批主体
-/
def check_f177ee929501_25 : Rule := ⟨"国家级、省级风景名胜区重大建设项目选址方案，", "省人民政府林业草原主管部门", .decide, "核准", false, false⟩
theorem rule_f177ee929501_25 (e : Evidence) :
    review check_f177ee929501_25 e = .missing ↔ gap check_f177ee929501_25 e :=
  gap_iff check_f177ee929501_25 e
example : tests check_f177ee929501_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三条（节选）　小作坊、小餐饮、小摊点等的具体认定标准和登记、备案管理办法，由省人民政府市场监督管理部门制定，
制定编制主体
-/
def check_aa22771d1c87_3 : Rule := ⟨"小作坊、小餐饮、小摊点等的具体认定标准和登记、备案管理办法，", "省人民政府市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_aa22771d1c87_3 (e : Evidence) :
    review check_aa22771d1c87_3 e = .missing ↔ gap check_aa22771d1c87_3 e :=
  gap_iff check_aa22771d1c87_3 e
example : tests check_aa22771d1c87_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第十一条（节选）　因地质条件等特殊情况确需调整安全保护区范围的，由运营单位提出方案，
制定编制主体
-/
def check_0c61d0d66c1f_11 : Rule := ⟨"因地质条件等特殊情况确需调整安全保护区范围的，", "运营单位", .prepare, "提出方案", false, false⟩
theorem rule_0c61d0d66c1f_11 (e : Evidence) :
    review check_0c61d0d66c1f_11 e = .missing ↔ gap check_0c61d0d66c1f_11 e :=
  gap_iff check_0c61d0d66c1f_11 e
example : tests check_0c61d0d66c1f_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
