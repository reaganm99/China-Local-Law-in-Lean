import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十二条（节选）　专门委员会中不是常务委员会委员的组成人员，根据市人民代表大会常务委员会会议的需要，可以列席会议，
可选议事与提交程序
-/
def check_64dc60b689b6_12 : Rule := ⟨"专门委员会中不是常务委员会委员的组成人员，根据市人民代表大会常务委员会会议的需要，", none, none, .convene, "列席", "会议"⟩
theorem rule_64dc60b689b6_12 (e : Evidence) (c : Claim) :
    review check_64dc60b689b6_12 e c = .supported ↔ supported check_64dc60b689b6_12 e c :=
  supported_iff check_64dc60b689b6_12 e c
example : tests check_64dc60b689b6_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十四条（节选）　对不清楚的问题可以组织调查，
可选组织及规划
-/
def check_64dc60b689b6_14 : Rule := ⟨"对不清楚的问题", none, none, .organization, "组织", "调查"⟩
theorem rule_64dc60b689b6_14 (e : Evidence) (c : Claim) :
    review check_64dc60b689b6_14 e c = .supported ↔ supported check_64dc60b689b6_14 e c :=
  supported_iff check_64dc60b689b6_14 e c
example : tests check_64dc60b689b6_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十五条（节选）　必要时主任可以委托副主任召集。
可选委托、授权及邀请
-/
def check_f5f90def05f0_15 : Rule := ⟨"必要时主任", none, none, .entrust, "委托", "副主任召集"⟩
theorem rule_f5f90def05f0_15 (e : Evidence) (c : Claim) :
    review check_f5f90def05f0_15 e c = .supported ↔ supported check_f5f90def05f0_15 e c :=
  supported_iff check_f5f90def05f0_15 e c
example : tests check_f5f90def05f0_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十六条（节选）　市人民代表大会会议期间，代表十人以上联名可以书面提出对市人民政府及其所属各工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案。
可选申请及提议
-/
def check_f5f90def05f0_46 : Rule := ⟨"市人民代表大会会议期间，代表十人以上联名", none, some "书面", .request, "提出", "对市人民政府及其所属各工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案"⟩
theorem rule_f5f90def05f0_46 (e : Evidence) (c : Claim) :
    review check_f5f90def05f0_46 e c = .supported ↔ supported check_f5f90def05f0_46 e c :=
  supported_iff check_f5f90def05f0_46 e c
example : tests check_f5f90def05f0_46 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十条（节选）　代表对所提建议、批评和意见的答复不满意的，可以提出意见，
可选申请及提议
-/
def check_f5f90def05f0_50 : Rule := ⟨"代表对所提建议、批评和意见的答复不满意的，", none, none, .request, "提出", "意见"⟩
theorem rule_f5f90def05f0_50 (e : Evidence) (c : Claim) :
    review check_f5f90def05f0_50 e c = .supported ↔ supported check_f5f90def05f0_50 e c :=
  supported_iff check_f5f90def05f0_50 e c
example : tests check_f5f90def05f0_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十六条（节选）　市人民代表大会常务委员会可以组织市人民代表大会代表对国民经济和社会发展计划执行情况进行视察、检查，
可选组织及规划
-/
def check_23b58d4111ba_16 : Rule := ⟨"市人民代表大会常务委员会", none, none, .organization, "组织", "市人民代表大会代表对国民经济和社会发展计划执行情况进行视察、检查"⟩
theorem rule_23b58d4111ba_16 (e : Evidence) (c : Claim) :
    review check_23b58d4111ba_16 e c = .supported ↔ supported check_23b58d4111ba_16 e c :=
  supported_iff check_23b58d4111ba_16 e c
example : tests check_23b58d4111ba_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十四条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_e18200e5f990_14 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_e18200e5f990_14 (e : Evidence) (c : Claim) :
    review check_e18200e5f990_14 e c = .supported ↔ supported check_e18200e5f990_14 e c :=
  supported_iff check_e18200e5f990_14 e c
example : tests check_e18200e5f990_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人大代表参加。
可选委托、授权及邀请
-/
def check_e18200e5f990_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人大代表参加"⟩
theorem rule_e18200e5f990_15 (e : Evidence) (c : Claim) :
    review check_e18200e5f990_15 e c = .supported ↔ supported check_e18200e5f990_15 e c :=
  supported_iff check_e18200e5f990_15 e c
example : tests check_e18200e5f990_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e18200e5f990_20 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e18200e5f990_20 (e : Evidence) (c : Claim) :
    review check_e18200e5f990_20 e c = .supported ↔ supported check_e18200e5f990_20 e c :=
  supported_iff check_e18200e5f990_20 e c
example : tests check_e18200e5f990_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四十二条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e18200e5f990_42 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e18200e5f990_42 (e : Evidence) (c : Claim) :
    review check_e18200e5f990_42 e c = .supported ↔ supported check_e18200e5f990_42 e c :=
  supported_iff check_e18200e5f990_42 e c
example : tests check_e18200e5f990_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十六条（节选）　承担文明行为促进工作职责的有关部门和单位，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_043e2d3e4340_16 : Rule := ⟨"承担文明行为促进工作职责的有关部门和单位，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_043e2d3e4340_16 (e : Evidence) (c : Claim) :
    review check_043e2d3e4340_16 e c = .supported ↔ supported check_043e2d3e4340_16 e c :=
  supported_iff check_043e2d3e4340_16 e c
example : tests check_043e2d3e4340_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十四条（节选）　国家机关、企业（事业）单位和社会团体经审批获准的公务活动，可以委托旅行社安排交通、住宿、餐饮、会务等事项。
可选委托、授权及邀请
-/
def check_ef06595ad1cd_34 : Rule := ⟨"国家机关、企业（事业）单位和社会团体经审批获准的公务活动，", none, none, .entrust, "委托", "旅行社安排交通、住宿、餐饮、会务等事项"⟩
theorem rule_ef06595ad1cd_34 (e : Evidence) (c : Claim) :
    review check_ef06595ad1cd_34 e c = .supported ↔ supported check_ef06595ad1cd_34 e c :=
  supported_iff check_ef06595ad1cd_34 e c
example : tests check_ef06595ad1cd_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十六条（节选）　单位和公民持合法身份证明，可以利用综合档案馆和专业档案馆已经开放的档案。
可选办理方式
-/
def check_b19f1ba95a1e_26 : Rule := ⟨"单位和公民持合法身份证明，", none, none, .method, "利用", "综合档案馆和专业档案馆已经开放的档案"⟩
theorem rule_b19f1ba95a1e_26 (e : Evidence) (c : Claim) :
    review check_b19f1ba95a1e_26 e c = .supported ↔ supported check_b19f1ba95a1e_26 e c :=
  supported_iff check_b19f1ba95a1e_26 e c
example : tests check_b19f1ba95a1e_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十二条（节选）　国家机关、企事业单位、社会团体和其他组织可以根据实际情况设立爱国卫生工作组织，
可选组织及规划
-/
def check_331f7a43daa4_12 : Rule := ⟨"国家机关、企事业单位、社会团体和其他组织", none, some "根据实际情况", .organization, "设立", "爱国卫生工作组织"⟩
theorem rule_331f7a43daa4_12 (e : Evidence) (c : Claim) :
    review check_331f7a43daa4_12 e c = .supported ↔ supported check_331f7a43daa4_12 e c :=
  supported_iff check_331f7a43daa4_12 e c
example : tests check_331f7a43daa4_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十三条（节选）　市、县（市）区爱卫办可以根据工作需要，聘任专（兼）职爱国卫生监督员，
可选办理方式
-/
def check_331f7a43daa4_33 : Rule := ⟨"市、县（市）区爱卫办", none, some "根据工作需要", .method, "聘任", "专（兼）职爱国卫生监督员"⟩
theorem rule_331f7a43daa4_33 (e : Evidence) (c : Claim) :
    review check_331f7a43daa4_33 e c = .supported ↔ supported check_331f7a43daa4_33 e c :=
  supported_iff check_331f7a43daa4_33 e c
example : tests check_331f7a43daa4_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第七条（节选）　企业、事业单位，乡(镇)、街道可以根据需要建立科协的基层组织。
可选组织及规划
-/
def check_5f03ad9ae78d_7 : Rule := ⟨"企业、事业单位，乡(镇)、街道", none, some "根据需要", .organization, "建立", "科协的基层组织"⟩
theorem rule_5f03ad9ae78d_7 (e : Evidence) (c : Claim) :
    review check_5f03ad9ae78d_7 e c = .supported ↔ supported check_5f03ad9ae78d_7 e c :=
  supported_iff check_5f03ad9ae78d_7 e c
example : tests check_5f03ad9ae78d_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
