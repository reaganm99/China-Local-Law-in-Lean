import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第二十九条（节选）　规划许可证书的办理程序、时限及规划许可附件的内容、格式按照国家和省人民政府的有关规定执行。
按明文援引核对办理
-/
def check_63e4f5ba690c_29 : Rule :=
  ⟨"规划许可证书的办理程序、时限及规划许可附件的内容、格式", "按照", "国家和省人民政府的有关规定", "执行", .direct⟩
theorem rule_63e4f5ba690c_29 (e : Evidence) :
    review check_63e4f5ba690c_29 e = success check_63e4f5ba690c_29.mode ↔
    e.scope check_63e4f5ba690c_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_63e4f5ba690c_29.authority = .yes ∧ e.version check_63e4f5ba690c_29.authority = .yes ∧
    route check_63e4f5ba690c_29 e = .yes ∧ e.performed check_63e4f5ba690c_29.act = .yes ∧
    e.conformity check_63e4f5ba690c_29.authority check_63e4f5ba690c_29.act = .yes :=
  success_iff check_63e4f5ba690c_29 e
example : tests check_63e4f5ba690c_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十三条（节选）　需要有关部门批准、核准或以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发建设项目选址意见书，具体依据有关规定执行。
按明文援引核对办理
-/
def check_63e4f5ba690c_33 : Rule :=
  ⟨"需要有关部门批准、核准或以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发建设项目选址意见书，具体", "依据", "有关规定", "执行", .direct⟩
theorem rule_63e4f5ba690c_33 (e : Evidence) :
    review check_63e4f5ba690c_33 e = success check_63e4f5ba690c_33.mode ↔
    e.scope check_63e4f5ba690c_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_63e4f5ba690c_33.authority = .yes ∧ e.version check_63e4f5ba690c_33.authority = .yes ∧
    route check_63e4f5ba690c_33 e = .yes ∧ e.performed check_63e4f5ba690c_33.act = .yes ∧
    e.conformity check_63e4f5ba690c_33.authority check_63e4f5ba690c_33.act = .yes :=
  success_iff check_63e4f5ba690c_33 e
example : tests check_63e4f5ba690c_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第四十九条（节选）　兰州新区、兰州高新技术开发区依照本条例的规定执行。
按明文援引核对办理
-/
def check_5e104a6dae02_49 : Rule :=
  ⟨"兰州新区、兰州高新技术开发区", "依照", "本条例的规定", "执行", .direct⟩
theorem rule_5e104a6dae02_49 (e : Evidence) :
    review check_5e104a6dae02_49 e = success check_5e104a6dae02_49.mode ↔
    e.scope check_5e104a6dae02_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5e104a6dae02_49.authority = .yes ∧ e.version check_5e104a6dae02_49.authority = .yes ∧
    route check_5e104a6dae02_49 e = .yes ∧ e.performed check_5e104a6dae02_49.act = .yes ∧
    e.conformity check_5e104a6dae02_49.authority check_5e104a6dae02_49.act = .yes :=
  success_iff check_5e104a6dae02_49 e
example : tests check_5e104a6dae02_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十七条（节选）　开发区因开发建设征地涉及的拆迁、补偿和安置工作，由开发区管委会协同市房屋拆迁管理机构按照有关规定办理。
按明文援引核对办理
-/
def check_b0d80e4bd7f5_17 : Rule :=
  ⟨"开发区因开发建设征地涉及的拆迁、补偿和安置工作，由开发区管委会协同市房屋拆迁管理机构", "按照", "有关规定", "办理", .direct⟩
theorem rule_b0d80e4bd7f5_17 (e : Evidence) :
    review check_b0d80e4bd7f5_17 e = success check_b0d80e4bd7f5_17.mode ↔
    e.scope check_b0d80e4bd7f5_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0d80e4bd7f5_17.authority = .yes ∧ e.version check_b0d80e4bd7f5_17.authority = .yes ∧
    route check_b0d80e4bd7f5_17 e = .yes ∧ e.performed check_b0d80e4bd7f5_17.act = .yes ∧
    e.conformity check_b0d80e4bd7f5_17.authority check_b0d80e4bd7f5_17.act = .yes :=
  success_iff check_b0d80e4bd7f5_17 e
example : tests check_b0d80e4bd7f5_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
