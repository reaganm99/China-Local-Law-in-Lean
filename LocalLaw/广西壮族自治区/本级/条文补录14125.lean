import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十八条（节选）　体育经营价格，除依照《中华人民共和国价格法》的规定实行政府指导价或者政府定价外，实行市场调节价。
按明文援引核对办理
-/
def check_97341722720b_18 : Rule :=
  ⟨"体育经营价格，除", "依照", "《中华人民共和国价格法》的规定", "实行政府指导价或者政府定价外，实行市场调节价", .direct⟩
theorem rule_97341722720b_18 (e : Evidence) :
    review check_97341722720b_18 e = success check_97341722720b_18.mode ↔
    e.scope check_97341722720b_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_97341722720b_18.authority = .yes ∧ e.version check_97341722720b_18.authority = .yes ∧
    route check_97341722720b_18 e = .yes ∧ e.performed check_97341722720b_18.act = .yes ∧
    e.conformity check_97341722720b_18.authority check_97341722720b_18.act = .yes :=
  success_iff check_97341722720b_18 e
example : tests check_97341722720b_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十九条（节选）　开发利用农村可再生能源，经有关主管部门认定属于国家可再生能源产业发展指导目录的项目或者属于自主创新产品目录的项目，县级以上人民政府及其有关部门按照国家和自治区的有关规定，在资金、信贷、税收、引进利用外资等方面优先给予扶持。
按明文援引核对办理
-/
def check_42a2ead5104d_29 : Rule :=
  ⟨"开发利用农村可再生能源，经有关主管部门认定属于国家可再生能源产业发展指导目录的项目或者属于自主创新产品目录的项目，县级以上人民政府及其有关部门", "按照", "国家和自治区的有关规定", "在资金、信贷、税收、引进利用外资等方面优先给予扶持", .direct⟩
theorem rule_42a2ead5104d_29 (e : Evidence) :
    review check_42a2ead5104d_29 e = success check_42a2ead5104d_29.mode ↔
    e.scope check_42a2ead5104d_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_42a2ead5104d_29.authority = .yes ∧ e.version check_42a2ead5104d_29.authority = .yes ∧
    route check_42a2ead5104d_29 e = .yes ∧ e.performed check_42a2ead5104d_29.act = .yes ∧
    e.conformity check_42a2ead5104d_29.authority check_42a2ead5104d_29.act = .yes :=
  success_iff check_42a2ead5104d_29 e
example : tests check_42a2ead5104d_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第五条（节选）　交通、水利、电力、测绘等有关行政主管部门按照法律、法规的规定，在各自职权范围内对有关工程勘察设计实施监督管理。
按明文援引核对办理
-/
def check_992dd5d68951_5 : Rule :=
  ⟨"交通、水利、电力、测绘等有关行政主管部门", "按照", "法律、法规的规定", "在各自职权范围内对有关工程勘察设计实施监督管理", .direct⟩
theorem rule_992dd5d68951_5 (e : Evidence) :
    review check_992dd5d68951_5 e = success check_992dd5d68951_5.mode ↔
    e.scope check_992dd5d68951_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_992dd5d68951_5.authority = .yes ∧ e.version check_992dd5d68951_5.authority = .yes ∧
    route check_992dd5d68951_5 e = .yes ∧ e.performed check_992dd5d68951_5.act = .yes ∧
    e.conformity check_992dd5d68951_5.authority check_992dd5d68951_5.act = .yes :=
  success_iff check_992dd5d68951_5 e
example : tests check_992dd5d68951_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十九条（节选）　扶贫对象经认定脱贫后，按照国家和自治区有关规定在一定时期内继续享受扶贫开发政策扶持。
按明文援引核对办理
-/
def check_cc06983fe49c_39 : Rule :=
  ⟨"扶贫对象经认定脱贫后，", "按照", "国家和自治区有关规定", "在一定时期内继续享受扶贫开发政策扶持", .direct⟩
theorem rule_cc06983fe49c_39 (e : Evidence) :
    review check_cc06983fe49c_39 e = success check_cc06983fe49c_39.mode ↔
    e.scope check_cc06983fe49c_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cc06983fe49c_39.authority = .yes ∧ e.version check_cc06983fe49c_39.authority = .yes ∧
    route check_cc06983fe49c_39 e = .yes ∧ e.performed check_cc06983fe49c_39.act = .yes ∧
    e.conformity check_cc06983fe49c_39.authority check_cc06983fe49c_39.act = .yes :=
  success_iff check_cc06983fe49c_39 e
example : tests check_cc06983fe49c_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十条（节选）　经修改的海洋功能区划按照前款规定向社会公布。
按明文援引核对办理
-/
def check_ed6d36e39005_10 : Rule :=
  ⟨"经修改的海洋功能区划", "按照", "前款规定", "向社会公布", .direct⟩
theorem rule_ed6d36e39005_10 (e : Evidence) :
    review check_ed6d36e39005_10 e = success check_ed6d36e39005_10.mode ↔
    e.scope check_ed6d36e39005_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ed6d36e39005_10.authority = .yes ∧ e.version check_ed6d36e39005_10.authority = .yes ∧
    route check_ed6d36e39005_10 e = .yes ∧ e.performed check_ed6d36e39005_10.act = .yes ∧
    e.conformity check_ed6d36e39005_10.authority check_ed6d36e39005_10.act = .yes :=
  success_iff check_ed6d36e39005_10 e
example : tests check_ed6d36e39005_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
