import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第三十四条（节选）　本条例施行后，国家、自治区新出台的学校规模和学校生均校园用地面积定额标准高于本条例规定的，应当按照国家、自治区的规定执行。
按明文援引核对办理
-/
def check_b0480dd66ff8_34 : Rule :=
  ⟨"本条例施行后，国家、自治区新出台的学校规模和学校生均校园用地面积定额标准高于本条例规定的，应当", "按照", "国家、自治区的规定", "执行", .direct⟩
theorem rule_b0480dd66ff8_34 (e : Evidence) :
    review check_b0480dd66ff8_34 e = success check_b0480dd66ff8_34.mode ↔
    e.scope check_b0480dd66ff8_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0480dd66ff8_34.authority = .yes ∧ e.version check_b0480dd66ff8_34.authority = .yes ∧
    route check_b0480dd66ff8_34 e = .yes ∧ e.performed check_b0480dd66ff8_34.act = .yes ∧
    e.conformity check_b0480dd66ff8_34.authority check_b0480dd66ff8_34.act = .yes :=
  success_iff check_b0480dd66ff8_34 e
example : tests check_b0480dd66ff8_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十二条（节选）　村民住宅建设按照城乡规划等有关法律、法规规定办理审批手续。
按明文援引核对办理
-/
def check_594d0714b7a3_22 : Rule :=
  ⟨"村民住宅建设", "按照", "城乡规划等有关法律、法规规定", "办理审批手续", .direct⟩
theorem rule_594d0714b7a3_22 (e : Evidence) :
    review check_594d0714b7a3_22 e = success check_594d0714b7a3_22.mode ↔
    e.scope check_594d0714b7a3_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_594d0714b7a3_22.authority = .yes ∧ e.version check_594d0714b7a3_22.authority = .yes ∧
    route check_594d0714b7a3_22 e = .yes ∧ e.performed check_594d0714b7a3_22.act = .yes ∧
    e.conformity check_594d0714b7a3_22.authority check_594d0714b7a3_22.act = .yes :=
  success_iff check_594d0714b7a3_22 e
example : tests check_594d0714b7a3_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十二条（节选）　在经济技术开发区设立企业的组织和个人，可以以专利权、非专利技术等可以用货币估价并可以依法转让的无形资产作为注册资本出资，由投资各方按照公司法的规定办理。
按明文援引核对办理
-/
def check_be165f0c0486_22 : Rule :=
  ⟨"在经济技术开发区设立企业的组织和个人，可以以专利权、非专利技术等可以用货币估价并可以依法转让的无形资产作为注册资本出资，由投资各方", "按照", "公司法的规定", "办理", .direct⟩
theorem rule_be165f0c0486_22 (e : Evidence) :
    review check_be165f0c0486_22 e = success check_be165f0c0486_22.mode ↔
    e.scope check_be165f0c0486_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_be165f0c0486_22.authority = .yes ∧ e.version check_be165f0c0486_22.authority = .yes ∧
    route check_be165f0c0486_22 e = .yes ∧ e.performed check_be165f0c0486_22.act = .yes ∧
    e.conformity check_be165f0c0486_22.authority check_be165f0c0486_22.act = .yes :=
  success_iff check_be165f0c0486_22 e
example : tests check_be165f0c0486_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
