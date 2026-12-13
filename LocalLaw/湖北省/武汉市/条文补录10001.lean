import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十条（节选）　城市涉水桥、立体交叉桥、高架桥等桥梁应当按照国家规定的相应城市桥梁最高荷载等级规划设计。
义务限定核对·依据或标准
-/
def check_3bfa5491c2b0_10 : Rule :=
  ⟨"城市涉水桥、立体交叉桥、高架桥等桥梁应当", .basis, "按照国家规定的相应城市桥梁最高荷载等级规划设计"⟩
theorem rule_3bfa5491c2b0_10 (e : Evidence) :
    (review check_3bfa5491c2b0_10 e = .matched ↔
      e.scope check_3bfa5491c2b0_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_3bfa5491c2b0_10.conduct = .yes ∧ e.qualification check_3bfa5491c2b0_10.aspect check_3bfa5491c2b0_10.conduct = .yes) ∧
    (review check_3bfa5491c2b0_10 e = .wrongQualification ↔
      e.scope check_3bfa5491c2b0_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_3bfa5491c2b0_10.conduct = .yes ∧ e.qualification check_3bfa5491c2b0_10.aspect check_3bfa5491c2b0_10.conduct = .no) :=
  outcomes check_3bfa5491c2b0_10 e
example : tests check_3bfa5491c2b0_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第十一条（节选）　基本生态控制线应当依据城市总体规划、土地利用总体规划和生态框架保护规划，按照全市生态框架结构和各类生态要素的保护要求划定。
义务限定核对·依据或标准
-/
def check_2d0221cc7fc0_11 : Rule :=
  ⟨"基本生态控制线应当", .basis, "依据城市总体规划、土地利用总体规划和生态框架保护规划，按照全市生态框架结构和各类生态要素的保护要求划定"⟩
theorem rule_2d0221cc7fc0_11 (e : Evidence) :
    (review check_2d0221cc7fc0_11 e = .matched ↔
      e.scope check_2d0221cc7fc0_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_2d0221cc7fc0_11.conduct = .yes ∧ e.qualification check_2d0221cc7fc0_11.aspect check_2d0221cc7fc0_11.conduct = .yes) ∧
    (review check_2d0221cc7fc0_11 e = .wrongQualification ↔
      e.scope check_2d0221cc7fc0_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_2d0221cc7fc0_11.conduct = .yes ∧ e.qualification check_2d0221cc7fc0_11.aspect check_2d0221cc7fc0_11.conduct = .no) :=
  outcomes check_2d0221cc7fc0_11 e
example : tests check_2d0221cc7fc0_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三条（节选）　发展循环经济应当在技术可行、经济合理、节约资源、保护环境、保证产品质量的前提下，按照减量化优先的原则实施。
义务限定核对·时间地点或场合
-/
def check_f13be06f7fe1_3 : Rule :=
  ⟨"发展循环经济应当", .occasion, "在技术可行、经济合理、节约资源、保护环境、保证产品质量的前提下，按照减量化优先的原则实施"⟩
theorem rule_f13be06f7fe1_3 (e : Evidence) :
    (review check_f13be06f7fe1_3 e = .matched ↔
      e.scope check_f13be06f7fe1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_f13be06f7fe1_3.conduct = .yes ∧ e.qualification check_f13be06f7fe1_3.aspect check_f13be06f7fe1_3.conduct = .yes) ∧
    (review check_f13be06f7fe1_3 e = .wrongQualification ↔
      e.scope check_f13be06f7fe1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_f13be06f7fe1_3.conduct = .yes ∧ e.qualification check_f13be06f7fe1_3.aspect check_f13be06f7fe1_3.conduct = .no) :=
  outcomes check_f13be06f7fe1_3 e
example : tests check_f13be06f7fe1_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第二十九条（节选）　驾驶员应当向乘客出具通行费发票。
义务限定核对·接收方
-/
def check_4def67cc9945_29 : Rule :=
  ⟨"驾驶员应当", .recipient, "向乘客出具通行费发票"⟩
theorem rule_4def67cc9945_29 (e : Evidence) :
    (review check_4def67cc9945_29 e = .matched ↔
      e.scope check_4def67cc9945_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_4def67cc9945_29.conduct = .yes ∧ e.qualification check_4def67cc9945_29.aspect check_4def67cc9945_29.conduct = .yes) ∧
    (review check_4def67cc9945_29 e = .wrongQualification ↔
      e.scope check_4def67cc9945_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_4def67cc9945_29.conduct = .yes ∧ e.qualification check_4def67cc9945_29.aspect check_4def67cc9945_29.conduct = .no) :=
  outcomes check_4def67cc9945_29 e
example : tests check_4def67cc9945_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第七条（节选）　上级工会经审会应当对下级工会经审会的审计工作进行业务指导和督促检查。
义务限定核对·所涉对象
-/
def check_c6bac84f89d1_7 : Rule :=
  ⟨"上级工会经审会应当", .target, "对下级工会经审会的审计工作进行业务指导和督促检查"⟩
theorem rule_c6bac84f89d1_7 (e : Evidence) :
    (review check_c6bac84f89d1_7 e = .matched ↔
      e.scope check_c6bac84f89d1_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_c6bac84f89d1_7.conduct = .yes ∧ e.qualification check_c6bac84f89d1_7.aspect check_c6bac84f89d1_7.conduct = .yes) ∧
    (review check_c6bac84f89d1_7 e = .wrongQualification ↔
      e.scope check_c6bac84f89d1_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_c6bac84f89d1_7.conduct = .yes ∧ e.qualification check_c6bac84f89d1_7.aspect check_c6bac84f89d1_7.conduct = .no) :=
  outcomes check_c6bac84f89d1_7 e
example : tests check_c6bac84f89d1_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十三条（节选）　工会经审会应当按照同级工会和上级经审会的要求，结合实际情况，制订年度审计工作计划。
义务限定核对·依据或标准
-/
def check_c6bac84f89d1_33 : Rule :=
  ⟨"工会经审会应当", .basis, "按照同级工会和上级经审会的要求，结合实际情况，制订年度审计工作计划"⟩
theorem rule_c6bac84f89d1_33 (e : Evidence) :
    (review check_c6bac84f89d1_33 e = .matched ↔
      e.scope check_c6bac84f89d1_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_c6bac84f89d1_33.conduct = .yes ∧ e.qualification check_c6bac84f89d1_33.aspect check_c6bac84f89d1_33.conduct = .yes) ∧
    (review check_c6bac84f89d1_33 e = .wrongQualification ↔
      e.scope check_c6bac84f89d1_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_c6bac84f89d1_33.conduct = .yes ∧ e.qualification check_c6bac84f89d1_33.aspect check_c6bac84f89d1_33.conduct = .no) :=
  outcomes check_c6bac84f89d1_33 e
example : tests check_c6bac84f89d1_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十三条（节选）　技术经纪人在经纪活动中应当将定约机会和交易情况如实提供给当事人各方，真实反映当事人各方的履约能力、知识产权情况，按照法律、法规规定或者约定为当事人保守商业秘密。
义务限定核对·处置对象
-/
def check_95c40482375e_13 : Rule :=
  ⟨"技术经纪人在经纪活动中应当", .subjectMatter, "将定约机会和交易情况如实提供给当事人各方，真实反映当事人各方的履约能力、知识产权情况，按照法律、法规规定或者约定为当事人保守商业秘密"⟩
theorem rule_95c40482375e_13 (e : Evidence) :
    (review check_95c40482375e_13 e = .matched ↔
      e.scope check_95c40482375e_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_95c40482375e_13.conduct = .yes ∧ e.qualification check_95c40482375e_13.aspect check_95c40482375e_13.conduct = .yes) ∧
    (review check_95c40482375e_13 e = .wrongQualification ↔
      e.scope check_95c40482375e_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_95c40482375e_13.conduct = .yes ∧ e.qualification check_95c40482375e_13.aspect check_95c40482375e_13.conduct = .no) :=
  outcomes check_95c40482375e_13 e
example : tests check_95c40482375e_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第七条（节选）　驾车出行应当遵守道路交通安全管理法律、法规。
义务限定核对·依据或标准
-/
def check_5d0326d43d71_7 : Rule :=
  ⟨"驾车出行应当", .basis, "遵守道路交通安全管理法律、法规"⟩
theorem rule_5d0326d43d71_7 (e : Evidence) :
    (review check_5d0326d43d71_7 e = .matched ↔
      e.scope check_5d0326d43d71_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d0326d43d71_7.conduct = .yes ∧ e.qualification check_5d0326d43d71_7.aspect check_5d0326d43d71_7.conduct = .yes) ∧
    (review check_5d0326d43d71_7 e = .wrongQualification ↔
      e.scope check_5d0326d43d71_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d0326d43d71_7.conduct = .yes ∧ e.qualification check_5d0326d43d71_7.aspect check_5d0326d43d71_7.conduct = .no) :=
  outcomes check_5d0326d43d71_7 e
example : tests check_5d0326d43d71_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
