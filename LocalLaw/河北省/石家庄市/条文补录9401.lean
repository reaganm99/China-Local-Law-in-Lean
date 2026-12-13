import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十二条（节选）　高等院校、科研院所的职务科技成果转化、转让后，由单位对科技成果完成人、科技成果转化重要贡献人员按照规定给予奖励。
按明文援引核对办理
-/
def check_39923fbda589_32 : Rule :=
  ⟨"高等院校、科研院所的职务科技成果转化、转让后，由单位对科技成果完成人、科技成果转化重要贡献人员", "按照", "规定", "给予奖励", .direct⟩
theorem rule_39923fbda589_32 (e : Evidence) :
    review check_39923fbda589_32 e = success check_39923fbda589_32.mode ↔
    e.scope check_39923fbda589_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39923fbda589_32.authority = .yes ∧ e.version check_39923fbda589_32.authority = .yes ∧
    route check_39923fbda589_32 e = .yes ∧ e.performed check_39923fbda589_32.act = .yes ∧
    e.conformity check_39923fbda589_32.authority check_39923fbda589_32.act = .yes :=
  success_iff check_39923fbda589_32 e
example : tests check_39923fbda589_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五十一条（节选）　村民在乡、村庄规划区内集体土地上申请新宅基地建设住宅，或在自己原有宅基地上建设住宅的，按照《河北省城乡规划条例》有关规定办理。
按明文援引核对办理
-/
def check_c9f8eb2faa87_51 : Rule :=
  ⟨"村民在乡、村庄规划区内集体土地上申请新宅基地建设住宅，或在自己原有宅基地上建设住宅的，", "按照", "《河北省城乡规划条例》有关规定", "办理", .direct⟩
theorem rule_c9f8eb2faa87_51 (e : Evidence) :
    review check_c9f8eb2faa87_51 e = success check_c9f8eb2faa87_51.mode ↔
    e.scope check_c9f8eb2faa87_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c9f8eb2faa87_51.authority = .yes ∧ e.version check_c9f8eb2faa87_51.authority = .yes ∧
    route check_c9f8eb2faa87_51 e = .yes ∧ e.performed check_c9f8eb2faa87_51.act = .yes ∧
    e.conformity check_c9f8eb2faa87_51.authority check_c9f8eb2faa87_51.act = .yes :=
  success_iff check_c9f8eb2faa87_51 e
example : tests check_c9f8eb2faa87_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十三条（节选）　纳入城市更新计划的项目，按照有关规定享受行政事业性收费、政府性基金减免，相关纳税人依法享受税收优惠政策。
按明文援引核对办理
-/
def check_f15c3b689913_33 : Rule :=
  ⟨"纳入城市更新计划的项目，", "按照", "有关规定", "享受行政事业性收费、政府性基金减免，相关纳税人依法享受税收优惠政策", .direct⟩
theorem rule_f15c3b689913_33 (e : Evidence) :
    review check_f15c3b689913_33 e = success check_f15c3b689913_33.mode ↔
    e.scope check_f15c3b689913_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f15c3b689913_33.authority = .yes ∧ e.version check_f15c3b689913_33.authority = .yes ∧
    route check_f15c3b689913_33 e = .yes ∧ e.performed check_f15c3b689913_33.act = .yes ∧
    e.conformity check_f15c3b689913_33.authority check_f15c3b689913_33.act = .yes :=
  success_iff check_f15c3b689913_33 e
example : tests check_f15c3b689913_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第十四条（节选）　工会主席、副主席的工资福利等待遇，按照国家和河北省有关规定执行。
按明文援引核对办理
-/
def check_43637c5b48e4_14 : Rule :=
  ⟨"工会主席、副主席的工资福利等待遇，", "按照", "国家和河北省有关规定", "执行", .direct⟩
theorem rule_43637c5b48e4_14 (e : Evidence) :
    review check_43637c5b48e4_14 e = success check_43637c5b48e4_14.mode ↔
    e.scope check_43637c5b48e4_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43637c5b48e4_14.authority = .yes ∧ e.version check_43637c5b48e4_14.authority = .yes ∧
    route check_43637c5b48e4_14 e = .yes ∧ e.performed check_43637c5b48e4_14.act = .yes ∧
    e.conformity check_43637c5b48e4_14.authority check_43637c5b48e4_14.act = .yes :=
  success_iff check_43637c5b48e4_14 e
example : tests check_43637c5b48e4_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十八条（节选）　实行股份合作制的集体企业，职工大会或者职工代表大会与股东大会依照有关规定行使各自职权。
按明文援引核对办理
-/
def check_43637c5b48e4_28 : Rule :=
  ⟨"实行股份合作制的集体企业，职工大会或者职工代表大会与股东大会", "依照", "有关规定", "行使各自职权", .direct⟩
theorem rule_43637c5b48e4_28 (e : Evidence) :
    review check_43637c5b48e4_28 e = success check_43637c5b48e4_28.mode ↔
    e.scope check_43637c5b48e4_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43637c5b48e4_28.authority = .yes ∧ e.version check_43637c5b48e4_28.authority = .yes ∧
    route check_43637c5b48e4_28 e = .yes ∧ e.performed check_43637c5b48e4_28.act = .yes ∧
    e.conformity check_43637c5b48e4_28.authority check_43637c5b48e4_28.act = .yes :=
  success_iff check_43637c5b48e4_28 e
example : tests check_43637c5b48e4_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十一条（节选）　董事会、监事会中职工代表的产生，依照公司法有关规定执行。
按明文援引核对办理
-/
def check_43637c5b48e4_31 : Rule :=
  ⟨"董事会、监事会中职工代表的产生，", "依照", "公司法有关规定", "执行", .direct⟩
theorem rule_43637c5b48e4_31 (e : Evidence) :
    review check_43637c5b48e4_31 e = success check_43637c5b48e4_31.mode ↔
    e.scope check_43637c5b48e4_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43637c5b48e4_31.authority = .yes ∧ e.version check_43637c5b48e4_31.authority = .yes ∧
    route check_43637c5b48e4_31 e = .yes ∧ e.performed check_43637c5b48e4_31.act = .yes ∧
    e.conformity check_43637c5b48e4_31.authority check_43637c5b48e4_31.act = .yes :=
  success_iff check_43637c5b48e4_31 e
example : tests check_43637c5b48e4_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
