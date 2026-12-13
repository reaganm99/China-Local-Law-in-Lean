import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十条（节选）　申请人通过线上申请的，不动产登记机构应当参照本条规定履行告知义务，并及时告知申请人受理结果。
按参照援引核对办理
-/
def check_6aed884532a2_10 : Rule :=
  ⟨"申请人通过线上申请的，不动产登记机构应当", "参照", "本条规定", "履行告知义务，并及时告知申请人受理结果", .analogous⟩
theorem rule_6aed884532a2_10 (e : Evidence) :
    review check_6aed884532a2_10 e = success check_6aed884532a2_10.mode ↔
    e.scope check_6aed884532a2_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6aed884532a2_10.authority = .yes ∧ e.version check_6aed884532a2_10.authority = .yes ∧
    route check_6aed884532a2_10 e = .yes ∧ e.performed check_6aed884532a2_10.act = .yes ∧
    e.conformity check_6aed884532a2_10.authority check_6aed884532a2_10.act = .yes :=
  success_iff check_6aed884532a2_10 e
example : tests check_6aed884532a2_10 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第十七条（节选）　基本养老保险基金不足支付时，按照有关规定由财政资金弥补。
按明文援引核对办理
-/
def check_4f0a86bc985c_17 : Rule :=
  ⟨"基本养老保险基金不足支付时，", "按照", "有关规定", "由财政资金弥补", .direct⟩
theorem rule_4f0a86bc985c_17 (e : Evidence) :
    review check_4f0a86bc985c_17 e = success check_4f0a86bc985c_17.mode ↔
    e.scope check_4f0a86bc985c_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4f0a86bc985c_17.authority = .yes ∧ e.version check_4f0a86bc985c_17.authority = .yes ∧
    route check_4f0a86bc985c_17 e = .yes ∧ e.performed check_4f0a86bc985c_17.act = .yes ∧
    e.conformity check_4f0a86bc985c_17.authority check_4f0a86bc985c_17.act = .yes :=
  success_iff check_4f0a86bc985c_17 e
example : tests check_4f0a86bc985c_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三十条（节选）　承租人按照有关规定享受基本公共服务和便利。
按明文援引核对办理
-/
def check_607d4feb01b4_30 : Rule :=
  ⟨"承租人", "按照", "有关规定", "享受基本公共服务和便利", .direct⟩
theorem rule_607d4feb01b4_30 (e : Evidence) :
    review check_607d4feb01b4_30 e = success check_607d4feb01b4_30.mode ↔
    e.scope check_607d4feb01b4_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_607d4feb01b4_30.authority = .yes ∧ e.version check_607d4feb01b4_30.authority = .yes ∧
    route check_607d4feb01b4_30 e = .yes ∧ e.performed check_607d4feb01b4_30.act = .yes ∧
    e.conformity check_607d4feb01b4_30.authority check_607d4feb01b4_30.act = .yes :=
  success_iff check_607d4feb01b4_30 e
example : tests check_607d4feb01b4_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第三条（节选）　民用机场、铁路车站的控制吸烟工作按照国家有关规定执行。
按明文援引核对办理
-/
def check_c7120acc21f7_3 : Rule :=
  ⟨"民用机场、铁路车站的控制吸烟工作", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_c7120acc21f7_3 (e : Evidence) :
    review check_c7120acc21f7_3 e = success check_c7120acc21f7_3.mode ↔
    e.scope check_c7120acc21f7_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c7120acc21f7_3.authority = .yes ∧ e.version check_c7120acc21f7_3.authority = .yes ∧
    route check_c7120acc21f7_3 e = .yes ∧ e.performed check_c7120acc21f7_3.act = .yes ∧
    e.conformity check_c7120acc21f7_3.authority check_c7120acc21f7_3.act = .yes :=
  success_iff check_c7120acc21f7_3 e
example : tests check_c7120acc21f7_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第八十四条（节选）　乡、镇人民政府管辖区域调整为街道办事处的，由所在地街道办事处参照本条例有关规定行使乡、镇人民政府对城乡规划的监督管理职责。
按参照援引核对办理
-/
def check_61601bbe5521_84 : Rule :=
  ⟨"乡、镇人民政府管辖区域调整为街道办事处的，由所在地街道办事处", "参照", "本条例有关规定", "行使乡、镇人民政府对城乡规划的监督管理职责", .analogous⟩
theorem rule_61601bbe5521_84 (e : Evidence) :
    review check_61601bbe5521_84 e = success check_61601bbe5521_84.mode ↔
    e.scope check_61601bbe5521_84.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61601bbe5521_84.authority = .yes ∧ e.version check_61601bbe5521_84.authority = .yes ∧
    route check_61601bbe5521_84 e = .yes ∧ e.performed check_61601bbe5521_84.act = .yes ∧
    e.conformity check_61601bbe5521_84.authority check_61601bbe5521_84.act = .yes :=
  success_iff check_61601bbe5521_84 e
example : tests check_61601bbe5521_84 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十四条（节选）　公有房屋所有权人申请办理产权登记或变更、注销登记手续，应按照有关规定提交房屋产籍资料原件。
按明文援引核对办理
-/
def check_412aa4014a8c_14 : Rule :=
  ⟨"公有房屋所有权人申请办理产权登记或变更、注销登记手续，应", "按照", "有关规定", "提交房屋产籍资料原件", .direct⟩
theorem rule_412aa4014a8c_14 (e : Evidence) :
    review check_412aa4014a8c_14 e = success check_412aa4014a8c_14.mode ↔
    e.scope check_412aa4014a8c_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_412aa4014a8c_14.authority = .yes ∧ e.version check_412aa4014a8c_14.authority = .yes ∧
    route check_412aa4014a8c_14 e = .yes ∧ e.performed check_412aa4014a8c_14.act = .yes ∧
    e.conformity check_412aa4014a8c_14.authority check_412aa4014a8c_14.act = .yes :=
  success_iff check_412aa4014a8c_14 e
example : tests check_412aa4014a8c_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十七条（节选）　国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，依照《中华人民共和国全民所有制工业企业法》的规定行使职权。
按明文援引核对办理
-/
def check_f4fa7755f77a_27 : Rule :=
  ⟨"国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，", "依照", "《中华人民共和国全民所有制工业企业法》的规定", "行使职权", .direct⟩
theorem rule_f4fa7755f77a_27 (e : Evidence) :
    review check_f4fa7755f77a_27 e = success check_f4fa7755f77a_27.mode ↔
    e.scope check_f4fa7755f77a_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f4fa7755f77a_27.authority = .yes ∧ e.version check_f4fa7755f77a_27.authority = .yes ∧
    route check_f4fa7755f77a_27 e = .yes ∧ e.performed check_f4fa7755f77a_27.act = .yes ∧
    e.conformity check_f4fa7755f77a_27.authority check_f4fa7755f77a_27.act = .yes :=
  success_iff check_f4fa7755f77a_27 e
example : tests check_f4fa7755f77a_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十八条（节选）　农村企业用房、公共设施用房、公益事业用房以及集中新建的农村房屋等，应当在有关部门的指导和监督下，按照国家相关法律、法规规定进行建设和验收。
按明文援引核对办理
-/
def check_46296775661d_38 : Rule :=
  ⟨"农村企业用房、公共设施用房、公益事业用房以及集中新建的农村房屋等，应当在有关部门的指导和监督下，", "按照", "国家相关法律、法规规定", "进行建设和验收", .direct⟩
theorem rule_46296775661d_38 (e : Evidence) :
    review check_46296775661d_38 e = success check_46296775661d_38.mode ↔
    e.scope check_46296775661d_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_46296775661d_38.authority = .yes ∧ e.version check_46296775661d_38.authority = .yes ∧
    route check_46296775661d_38 e = .yes ∧ e.performed check_46296775661d_38.act = .yes ∧
    e.conformity check_46296775661d_38.authority check_46296775661d_38.act = .yes :=
  success_iff check_46296775661d_38 e
example : tests check_46296775661d_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二十条（节选）　采矿权申请人办理采矿登记手续，领取《采矿许可证》，应按照有关规定缴纳采矿登记费。
按明文援引核对办理
-/
def check_6360480652f7_20 : Rule :=
  ⟨"采矿权申请人办理采矿登记手续，领取《采矿许可证》，应", "按照", "有关规定", "缴纳采矿登记费", .direct⟩
theorem rule_6360480652f7_20 (e : Evidence) :
    review check_6360480652f7_20 e = success check_6360480652f7_20.mode ↔
    e.scope check_6360480652f7_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6360480652f7_20.authority = .yes ∧ e.version check_6360480652f7_20.authority = .yes ∧
    route check_6360480652f7_20 e = .yes ∧ e.performed check_6360480652f7_20.act = .yes ∧
    e.conformity check_6360480652f7_20.authority check_6360480652f7_20.act = .yes :=
  success_iff check_6360480652f7_20 e
example : tests check_6360480652f7_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
