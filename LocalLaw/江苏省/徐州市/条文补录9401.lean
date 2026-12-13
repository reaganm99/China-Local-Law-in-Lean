import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三十四条（节选）　市人民代表大会修改、废止其制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_c2deb917b3d7_34 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_c2deb917b3d7_34 (e : Evidence) :
    review check_c2deb917b3d7_34 e = success check_c2deb917b3d7_34.mode ↔
    e.scope check_c2deb917b3d7_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c2deb917b3d7_34.authority = .yes ∧ e.version check_c2deb917b3d7_34.authority = .yes ∧
    route check_c2deb917b3d7_34 e = .yes ∧ e.performed check_c2deb917b3d7_34.act = .yes ∧
    e.conformity check_c2deb917b3d7_34.authority check_c2deb917b3d7_34.act = .yes :=
  success_iff check_c2deb917b3d7_34 e
example : tests check_c2deb917b3d7_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第三十一条（节选）　专属网格服务管理工作纳入城乡网格化服务管理体系，由网格所在单位负责，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_82a0736ffbda_31 : Rule :=
  ⟨"专属网格服务管理工作纳入城乡网格化服务管理体系，由网格所在单位负责，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_82a0736ffbda_31 (e : Evidence) :
    review check_82a0736ffbda_31 e = success check_82a0736ffbda_31.mode ↔
    e.scope check_82a0736ffbda_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_82a0736ffbda_31.authority = .yes ∧ e.version check_82a0736ffbda_31.authority = .yes ∧
    route check_82a0736ffbda_31 e = .yes ∧ e.performed check_82a0736ffbda_31.act = .yes ∧
    e.conformity check_82a0736ffbda_31.authority check_82a0736ffbda_31.act = .yes :=
  success_iff check_82a0736ffbda_31 e
example : tests check_82a0736ffbda_31 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第九条（节选）　城市总体规划、镇总体规划和村庄规划，根据《中华人民共和国城乡规划法》、《江苏省城乡规划条例》的规定制定、修改和备案。
按明文援引核对办理
-/
def check_759c76a728db_9 : Rule :=
  ⟨"城市总体规划、镇总体规划和村庄规划，", "根据", "《中华人民共和国城乡规划法》、《江苏省城乡规划条例》的规定", "制定、修改和备案", .direct⟩
theorem rule_759c76a728db_9 (e : Evidence) :
    review check_759c76a728db_9 e = success check_759c76a728db_9.mode ↔
    e.scope check_759c76a728db_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_759c76a728db_9.authority = .yes ∧ e.version check_759c76a728db_9.authority = .yes ∧
    route check_759c76a728db_9 e = .yes ∧ e.performed check_759c76a728db_9.act = .yes ∧
    e.conformity check_759c76a728db_9.authority check_759c76a728db_9.act = .yes :=
  success_iff check_759c76a728db_9 e
example : tests check_759c76a728db_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第八条（节选）　规划主管部门确定建设工程项目规划条件、核发建设工程规划许可证，应当按照第七条的规定执行。
按明文援引核对办理
-/
def check_8d4a2f4ec2d1_8 : Rule :=
  ⟨"规划主管部门确定建设工程项目规划条件、核发建设工程规划许可证，应当", "按照", "第七条的规定", "执行", .direct⟩
theorem rule_8d4a2f4ec2d1_8 (e : Evidence) :
    review check_8d4a2f4ec2d1_8 e = success check_8d4a2f4ec2d1_8.mode ↔
    e.scope check_8d4a2f4ec2d1_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8d4a2f4ec2d1_8.authority = .yes ∧ e.version check_8d4a2f4ec2d1_8.authority = .yes ∧
    route check_8d4a2f4ec2d1_8 e = .yes ∧ e.performed check_8d4a2f4ec2d1_8.act = .yes ∧
    e.conformity check_8d4a2f4ec2d1_8.authority check_8d4a2f4ec2d1_8.act = .yes :=
  success_iff check_8d4a2f4ec2d1_8 e
example : tests check_8d4a2f4ec2d1_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第九条（节选）　以填埋、建设等方式占用重点绿地范围内水体的，按照本条例有关占用重点绿地的规定执行。
按明文援引核对办理
-/
def check_5cc5a206a9e2_9 : Rule :=
  ⟨"以填埋、建设等方式占用重点绿地范围内水体的，", "按照", "本条例有关占用重点绿地的规定", "执行", .direct⟩
theorem rule_5cc5a206a9e2_9 (e : Evidence) :
    review check_5cc5a206a9e2_9 e = success check_5cc5a206a9e2_9.mode ↔
    e.scope check_5cc5a206a9e2_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5cc5a206a9e2_9.authority = .yes ∧ e.version check_5cc5a206a9e2_9.authority = .yes ∧
    route check_5cc5a206a9e2_9 e = .yes ∧ e.performed check_5cc5a206a9e2_9.act = .yes ∧
    e.conformity check_5cc5a206a9e2_9.authority check_5cc5a206a9e2_9.act = .yes :=
  success_iff check_5cc5a206a9e2_9 e
example : tests check_5cc5a206a9e2_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十一条（节选）　建设乡村教师周转宿舍，按照规定将符合条件的教师纳入当地住房保障范围。
按明文援引核对办理
-/
def check_66676db82969_21 : Rule :=
  ⟨"建设乡村教师周转宿舍，", "按照", "规定", "将符合条件的教师纳入当地住房保障范围", .direct⟩
theorem rule_66676db82969_21 (e : Evidence) :
    review check_66676db82969_21 e = success check_66676db82969_21.mode ↔
    e.scope check_66676db82969_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_66676db82969_21.authority = .yes ∧ e.version check_66676db82969_21.authority = .yes ∧
    route check_66676db82969_21 e = .yes ∧ e.performed check_66676db82969_21.act = .yes ∧
    e.conformity check_66676db82969_21.authority check_66676db82969_21.act = .yes :=
  success_iff check_66676db82969_21 e
example : tests check_66676db82969_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十五条（节选）　山林范围内由城市绿化行政管理部门管理的城市绿地，由城市绿化行政管理部门依照有关法律、法规和本条例的有关规定管理。
按明文援引核对办理
-/
def check_3c4888a1fbf9_25 : Rule :=
  ⟨"山林范围内由城市绿化行政管理部门管理的城市绿地，由城市绿化行政管理部门", "依照", "有关法律、法规和本条例的有关规定", "管理", .direct⟩
theorem rule_3c4888a1fbf9_25 (e : Evidence) :
    review check_3c4888a1fbf9_25 e = success check_3c4888a1fbf9_25.mode ↔
    e.scope check_3c4888a1fbf9_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3c4888a1fbf9_25.authority = .yes ∧ e.version check_3c4888a1fbf9_25.authority = .yes ∧
    route check_3c4888a1fbf9_25 e = .yes ∧ e.performed check_3c4888a1fbf9_25.act = .yes ∧
    e.conformity check_3c4888a1fbf9_25.authority check_3c4888a1fbf9_25.act = .yes :=
  success_iff check_3c4888a1fbf9_25 e
example : tests check_3c4888a1fbf9_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第三十四条（节选）　经营快递业务的企业应当依法建立并执行快件收寄验视制度，并按照规定作出验视标识。
按明文援引核对办理
-/
def check_6d93102ff9e3_34 : Rule :=
  ⟨"经营快递业务的企业应当依法建立并执行快件收寄验视制度，并", "按照", "规定", "作出验视标识", .direct⟩
theorem rule_6d93102ff9e3_34 (e : Evidence) :
    review check_6d93102ff9e3_34 e = success check_6d93102ff9e3_34.mode ↔
    e.scope check_6d93102ff9e3_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6d93102ff9e3_34.authority = .yes ∧ e.version check_6d93102ff9e3_34.authority = .yes ∧
    route check_6d93102ff9e3_34 e = .yes ∧ e.performed check_6d93102ff9e3_34.act = .yes ∧
    e.conformity check_6d93102ff9e3_34.authority check_6d93102ff9e3_34.act = .yes :=
  success_iff check_6d93102ff9e3_34 e
example : tests check_6d93102ff9e3_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第十条（节选）　重大事项档案材料的收集范围，由市档案主管部门根据规定确定。
按明文援引核对办理
-/
def check_e55ba3290d47_10 : Rule :=
  ⟨"重大事项档案材料的收集范围，由市档案主管部门", "根据", "规定", "确定", .direct⟩
theorem rule_e55ba3290d47_10 (e : Evidence) :
    review check_e55ba3290d47_10 e = success check_e55ba3290d47_10.mode ↔
    e.scope check_e55ba3290d47_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e55ba3290d47_10.authority = .yes ∧ e.version check_e55ba3290d47_10.authority = .yes ∧
    route check_e55ba3290d47_10 e = .yes ∧ e.performed check_e55ba3290d47_10.act = .yes ∧
    e.conformity check_e55ba3290d47_10.authority check_e55ba3290d47_10.act = .yes :=
  success_iff check_e55ba3290d47_10 e
example : tests check_e55ba3290d47_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第五条（节选）　残疾评定和残疾人证的申领、管理按照有关规定执行。
按明文援引核对办理
-/
def check_77dfcd2e29d2_5 : Rule :=
  ⟨"残疾评定和残疾人证的申领、管理", "按照", "有关规定", "执行", .direct⟩
theorem rule_77dfcd2e29d2_5 (e : Evidence) :
    review check_77dfcd2e29d2_5 e = success check_77dfcd2e29d2_5.mode ↔
    e.scope check_77dfcd2e29d2_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77dfcd2e29d2_5.authority = .yes ∧ e.version check_77dfcd2e29d2_5.authority = .yes ∧
    route check_77dfcd2e29d2_5 e = .yes ∧ e.performed check_77dfcd2e29d2_5.act = .yes ∧
    e.conformity check_77dfcd2e29d2_5.authority check_77dfcd2e29d2_5.act = .yes :=
  success_iff check_77dfcd2e29d2_5 e
example : tests check_77dfcd2e29d2_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
