import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十一条（节选）　职工方协商代表的罢免、补选，依照本条例第十四条规定执行。
按明文援引核对办理
-/
def check_450c1c9ee4cc_41 : Rule :=
  ⟨"职工方协商代表的罢免、补选，", "依照", "本条例第十四条规定", "执行", .direct⟩
theorem rule_450c1c9ee4cc_41 (e : Evidence) :
    review check_450c1c9ee4cc_41 e = success check_450c1c9ee4cc_41.mode ↔
    e.scope check_450c1c9ee4cc_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_450c1c9ee4cc_41.authority = .yes ∧ e.version check_450c1c9ee4cc_41.authority = .yes ∧
    route check_450c1c9ee4cc_41 e = .yes ∧ e.performed check_450c1c9ee4cc_41.act = .yes ∧
    e.conformity check_450c1c9ee4cc_41.authority check_450c1c9ee4cc_41.act = .yes :=
  success_iff check_450c1c9ee4cc_41 e
example : tests check_450c1c9ee4cc_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十七条（节选）　本行政区域内，事业单位实行职工代表大会制度或者职工大会制度，事业单位的校务、院务、所务等事务公开活动，实行企业化管理的事业单位开展工资集体协商、签订工资专项集体合同，民办非企业单位的民主管理活动，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_450c1c9ee4cc_67 : Rule :=
  ⟨"本行政区域内，事业单位实行职工代表大会制度或者职工大会制度，事业单位的校务、院务、所务等事务公开活动，实行企业化管理的事业单位开展工资集体协商、签订工资专项集体合同，民办非企业单位的民主管理活动，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_450c1c9ee4cc_67 (e : Evidence) :
    review check_450c1c9ee4cc_67 e = success check_450c1c9ee4cc_67.mode ↔
    e.scope check_450c1c9ee4cc_67.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_450c1c9ee4cc_67.authority = .yes ∧ e.version check_450c1c9ee4cc_67.authority = .yes ∧
    route check_450c1c9ee4cc_67 e = .yes ∧ e.performed check_450c1c9ee4cc_67.act = .yes ∧
    e.conformity check_450c1c9ee4cc_67.authority check_450c1c9ee4cc_67.act = .yes :=
  success_iff check_450c1c9ee4cc_67 e
example : tests check_450c1c9ee4cc_67 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十八条（节选）　市、区县人民政府及其部门公开信息，应当按照政府信息公开条例的规定，通过政府网站或者便于公众知晓的方式公开。
按明文援引核对办理
-/
def check_a29dac7b1305_18 : Rule :=
  ⟨"市、区县人民政府及其部门公开信息，应当", "按照", "政府信息公开条例的规定", "通过政府网站或者便于公众知晓的方式公开", .direct⟩
theorem rule_a29dac7b1305_18 (e : Evidence) :
    review check_a29dac7b1305_18 e = success check_a29dac7b1305_18.mode ↔
    e.scope check_a29dac7b1305_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a29dac7b1305_18.authority = .yes ∧ e.version check_a29dac7b1305_18.authority = .yes ∧
    route check_a29dac7b1305_18 e = .yes ∧ e.performed check_a29dac7b1305_18.act = .yes ∧
    e.conformity check_a29dac7b1305_18.authority check_a29dac7b1305_18.act = .yes :=
  success_iff check_a29dac7b1305_18 e
example : tests check_a29dac7b1305_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第十八条（节选）　非地下管线建设工程对毗邻地下管线有影响的，建设单位应当依照前款规定组织会商、会签。
按明文援引核对办理
-/
def check_c7fd25d443ef_18 : Rule :=
  ⟨"非地下管线建设工程对毗邻地下管线有影响的，建设单位应当", "依照", "前款规定", "组织会商、会签", .direct⟩
theorem rule_c7fd25d443ef_18 (e : Evidence) :
    review check_c7fd25d443ef_18 e = success check_c7fd25d443ef_18.mode ↔
    e.scope check_c7fd25d443ef_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c7fd25d443ef_18.authority = .yes ∧ e.version check_c7fd25d443ef_18.authority = .yes ∧
    route check_c7fd25d443ef_18 e = .yes ∧ e.performed check_c7fd25d443ef_18.act = .yes ∧
    e.conformity check_c7fd25d443ef_18.authority check_c7fd25d443ef_18.act = .yes :=
  success_iff check_c7fd25d443ef_18 e
example : tests check_c7fd25d443ef_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第六条（节选）　镇人民政府、街道办事处按照有关规定负责本辖区内城乡建设档案的归档、保管、利用等工作。
按明文援引核对办理
-/
def check_acc2d22a4989_6 : Rule :=
  ⟨"镇人民政府、街道办事处", "按照", "有关规定", "负责本辖区内城乡建设档案的归档、保管、利用等工作", .direct⟩
theorem rule_acc2d22a4989_6 (e : Evidence) :
    review check_acc2d22a4989_6 e = success check_acc2d22a4989_6.mode ↔
    e.scope check_acc2d22a4989_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_acc2d22a4989_6.authority = .yes ∧ e.version check_acc2d22a4989_6.authority = .yes ∧
    route check_acc2d22a4989_6 e = .yes ∧ e.performed check_acc2d22a4989_6.act = .yes ∧
    e.conformity check_acc2d22a4989_6.authority check_acc2d22a4989_6.act = .yes :=
  success_iff check_acc2d22a4989_6 e
example : tests check_acc2d22a4989_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十八条（节选）　本条例第六条第三款规定的部门和单位管理的专业建设工程，建设单位应当按照本行业档案管理规定向本行业主管部门移交档案。
按明文援引核对办理
-/
def check_acc2d22a4989_18 : Rule :=
  ⟨"本条例第六条第三款规定的部门和单位管理的专业建设工程，建设单位应当", "按照", "本行业档案管理规定", "向本行业主管部门移交档案", .direct⟩
theorem rule_acc2d22a4989_18 (e : Evidence) :
    review check_acc2d22a4989_18 e = success check_acc2d22a4989_18.mode ↔
    e.scope check_acc2d22a4989_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_acc2d22a4989_18.authority = .yes ∧ e.version check_acc2d22a4989_18.authority = .yes ∧
    route check_acc2d22a4989_18 e = .yes ∧ e.performed check_acc2d22a4989_18.act = .yes ∧
    e.conformity check_acc2d22a4989_18.authority check_acc2d22a4989_18.act = .yes :=
  success_iff check_acc2d22a4989_18 e
example : tests check_acc2d22a4989_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十九条（节选）　本条例第六条第三款规定的部门和单位形成或者接收的城乡建设档案，应当按照本行业档案管理规定进行管理、利用。
按明文援引核对办理
-/
def check_acc2d22a4989_19 : Rule :=
  ⟨"本条例第六条第三款规定的部门和单位形成或者接收的城乡建设档案，应当", "按照", "本行业档案管理规定", "进行管理、利用", .direct⟩
theorem rule_acc2d22a4989_19 (e : Evidence) :
    review check_acc2d22a4989_19 e = success check_acc2d22a4989_19.mode ↔
    e.scope check_acc2d22a4989_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_acc2d22a4989_19.authority = .yes ∧ e.version check_acc2d22a4989_19.authority = .yes ∧
    route check_acc2d22a4989_19 e = .yes ∧ e.performed check_acc2d22a4989_19.act = .yes ∧
    e.conformity check_acc2d22a4989_19.authority check_acc2d22a4989_19.act = .yes :=
  success_iff check_acc2d22a4989_19 e
example : tests check_acc2d22a4989_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第七条（节选）　城市、县城、镇总体规划、控制性详细规划、专项规划和风景名胜区规划的编制、审批、备案以及修改，依照城乡规划等相关法律、法规的规定执行。
按明文援引核对办理
-/
def check_06f1855bafa6_7 : Rule :=
  ⟨"城市、县城、镇总体规划、控制性详细规划、专项规划和风景名胜区规划的编制、审批、备案以及修改，", "依照", "城乡规划等相关法律、法规的规定", "执行", .direct⟩
theorem rule_06f1855bafa6_7 (e : Evidence) :
    review check_06f1855bafa6_7 e = success check_06f1855bafa6_7.mode ↔
    e.scope check_06f1855bafa6_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_06f1855bafa6_7.authority = .yes ∧ e.version check_06f1855bafa6_7.authority = .yes ∧
    route check_06f1855bafa6_7 e = .yes ∧ e.performed check_06f1855bafa6_7.act = .yes ∧
    e.conformity check_06f1855bafa6_7.authority check_06f1855bafa6_7.act = .yes :=
  success_iff check_06f1855bafa6_7 e
example : tests check_06f1855bafa6_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第八条（节选）　油气企业施工作业，凡有可能危及公用设施安全或者可能造成环境污染的，应当按照国家有关规定采取相应的预防或者保护措施。
按明文援引核对办理
-/
def check_cf3ea7570375_8 : Rule :=
  ⟨"油气企业施工作业，凡有可能危及公用设施安全或者可能造成环境污染的，应当", "按照", "国家有关规定", "采取相应的预防或者保护措施", .direct⟩
theorem rule_cf3ea7570375_8 (e : Evidence) :
    review check_cf3ea7570375_8 e = success check_cf3ea7570375_8.mode ↔
    e.scope check_cf3ea7570375_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cf3ea7570375_8.authority = .yes ∧ e.version check_cf3ea7570375_8.authority = .yes ∧
    route check_cf3ea7570375_8 e = .yes ∧ e.performed check_cf3ea7570375_8.act = .yes ∧
    e.conformity check_cf3ea7570375_8.authority check_cf3ea7570375_8.act = .yes :=
  success_iff check_cf3ea7570375_8 e
example : tests check_cf3ea7570375_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第十五条（节选）　人民法院、人民检察院、行政复议机关、行政执法监督机构对办案和监督中发现的问题，可以运用司法建议书、检察建议书、行政复议意见书、执法监督意见书等形式，及时提出意见建议，相关单位应当按照规定及时办理。
按明文援引核对办理
-/
def check_20d9fd2edc59_15 : Rule :=
  ⟨"人民法院、人民检察院、行政复议机关、行政执法监督机构对办案和监督中发现的问题，可以运用司法建议书、检察建议书、行政复议意见书、执法监督意见书等形式，及时提出意见建议，相关单位应当", "按照", "规定", "及时办理", .direct⟩
theorem rule_20d9fd2edc59_15 (e : Evidence) :
    review check_20d9fd2edc59_15 e = success check_20d9fd2edc59_15.mode ↔
    e.scope check_20d9fd2edc59_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_20d9fd2edc59_15.authority = .yes ∧ e.version check_20d9fd2edc59_15.authority = .yes ∧
    route check_20d9fd2edc59_15 e = .yes ∧ e.performed check_20d9fd2edc59_15.act = .yes ∧
    e.conformity check_20d9fd2edc59_15.authority check_20d9fd2edc59_15.act = .yes :=
  success_iff check_20d9fd2edc59_15 e
example : tests check_20d9fd2edc59_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
